"
I am a debugger extension that helps create a method that raised a debugger with a DNU, allowing to choose some parameters such as the class or trait and the protocol of the new method. 
Choosing another package than the one of the class or trait makes the new method an extension of that package.
"
Class {
	#name : 'StDebuggerMethodImplementorPresenter',
	#superclass : 'SpPresenter',
	#traits : 'TStDebuggerExtension',
	#classTraits : 'TStDebuggerExtension classTrait',
	#instVars : [
		'exception',
		'description',
		'classesAndTraits',
		'createMethodButton',
		'choosePackageButton',
		'protocolInput',
		'protocolNames',
		'classProtocolNames'
	],
	#category : 'NewTools-Debugger-View',
	#package : 'NewTools-Debugger',
	#tag : 'View'
}

{ #category : 'testing' }
StDebuggerMethodImplementorPresenter class >> acceptsPredicate: aStDebuggerContextPredicate [

	^ aStDebuggerContextPredicate isContextDoesNotUnderstand or: [
		  aStDebuggerContextPredicate
			  isContextSubclassResponsibilityException ]
]

{ #category : 'debugger extension' }
StDebuggerMethodImplementorPresenter class >> showInDebugger [

	^ showDebuggerExtension ifNil: [ showDebuggerExtension := true ]
]

{ #category : 'accessing' }
StDebuggerMethodImplementorPresenter class >> systemProtocolNames [
	"The names of the protocols of all classes, extension protocols excluded, the most used first."

	| names |
	names := Bag new.
	self environment allClassesAndTraitsDo: [ :each |
		each protocols , each classSide protocols do: [ :protocol | protocol isExtensionProtocol ifFalse: [ names add: protocol name ] ] ].
	^ names sortedCounts collect: [ :association | association value ]
]

{ #category : 'private - actions' }
StDebuggerMethodImplementorPresenter >> addProtocolsFrom: aClassOrTrait [
	"The protocols of the class or trait and its superclasses come first, then all the other protocols of the system, the most used first."

	| protocols |
	aClassOrTrait ifNil: [ ^ self ].

	protocols := aClassOrTrait isTrait
		 ifTrue: [ aClassOrTrait protocols ]
		 ifFalse: [
			(aClassOrTrait withAllSuperclasses copyWithoutAll: ({
				Object. ProtoObject. Class. Behavior. ClassDescription.
				Object class. ProtoObject class } copyWithout: aClassOrTrait)) flatCollect: #protocols ].
	classProtocolNames := (protocols collect: [ :each | each name ] as: Set) asArray sort.
	protocolNames := classProtocolNames , (self class systemProtocolNames reject: [ :each | classProtocolNames includes: each ])
]

{ #category : 'actions' }
StDebuggerMethodImplementorPresenter >> choosePackage [
	"Ask for a package with the search dialog the system browser uses to choose the package of a method; its extension protocol goes in the protocol field."

	| chosenPackage |
	chosenPackage := [
		(StBrowserSearchPresenter newApplication: self application) searchConfiguring: [ :presenter :dialog |
			dialog title: 'Choose package for method'.
			presenter
				items: (self packageOrganizer packages sorted: #name ascending);
				rememberSearchAs: #package ] ]
			on: CmCommandAborted
			do: [ ^ self ].
	self extendPackage: chosenPackage
]

{ #category : 'accessing' }
StDebuggerMethodImplementorPresenter >> classProtocolNames [
	"The protocol names of the selected class or trait and of its superclasses, the first ones the protocol field proposes."

	^ classProtocolNames
]

{ #category : 'accessing' }
StDebuggerMethodImplementorPresenter >> classesAndTraits [

	^ classesAndTraits
]

{ #category : 'debugger extension' }
StDebuggerMethodImplementorPresenter >> debuggerExtensionToolName [

	^ 'Create method'
]

{ #category : 'layout' }
StDebuggerMethodImplementorPresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: 'Problem' expand: false fill: false padding: 5; 
		  add: description height: (2 * self class toolbarHeight);
		  add: 'Class or Trait' expand: false fill: false padding: 5; 
		  add: (SpBoxLayout newLeftToRight
				   add: classesAndTraits expand: true fill: true padding: 5;
				   yourself) height: (self class toolbarHeight);
		  add: 'Protocol' expand: false fill: false padding: 5; 
		  add: (SpBoxLayout newLeftToRight
				   spacing: 3;
				   add: protocolInput expand: true fill: true padding: 5;
				   add: choosePackageButton expand: false;
				   yourself) height: (self class toolbarHeight);
		add: SpBoxLayout newLeftToRight height: 10;		
		add: (SpPanedLayout newLeftToRight
					positionOfSlider:  60 percent;
					add: SpBoxLayout newLeftToRight;
				   add: createMethodButton;
				   yourself) height: (self class toolbarHeight);					
		  yourself
]

{ #category : 'actions' }
StDebuggerMethodImplementorPresenter >> extendPackage: aPackage [
	"Make the new method an extension of aPackage, unless it is the package of the class or trait."

	protocolInput text: (aPackage = classesAndTraits selectedItem package
			 ifTrue: [ '' ]
			 ifFalse: [ '*' , aPackage name ])
]

{ #category : 'actions' }
StDebuggerMethodImplementorPresenter >> implementMethod [
	| classOrTrait methodImplementor |
	
	classOrTrait := classesAndTraits selectedItem.
	
	methodImplementor := (StDebuggerMethodImplementor forSession: self debugger session).
	methodImplementor targetClassOrTrait: classOrTrait.
	methodImplementor protocol: self protocol.
   methodImplementor implementMissingMethod.

	self debugger selectTopContext
]

{ #category : 'initialization' }
StDebuggerMethodImplementorPresenter >> initializePresenters [
	
	description := self newText.
	description beWrapWord.
	description beNotEditable.
	description text: exception description.

	protocolNames := #().
	classProtocolNames := #().
	protocolInput := self newTextInput.
	protocolInput placeholder: 'accessing, or *Package for an extension'.
	protocolInput entryCompletion: self protocolEntryCompletion.

	choosePackageButton := self newButton
		addStyle: 'small';
		icon: (self iconNamed: #package);
		help: 'Choose a package: the method becomes an extension of it';
		action: [ self choosePackage ].
		
	classesAndTraits := self newDropList.
	classesAndTraits 
		display: [ :item | item name ];
		displayIcon: [ :item | self iconNamed: item systemIconName ];
		whenSelectedItemChangedDo: [ :item | self addProtocolsFrom: item ].
			
	createMethodButton := self newButton
		icon: (self iconNamed: #add);
		label: 'Create method';
		action: [ self implementMethod ]
]

{ #category : 'actions' }
StDebuggerMethodImplementorPresenter >> protocol [
	"nil when the field is empty: the method is then left unclassified."

	^ protocolInput text trimBoth ifEmpty: [ nil ]
]

{ #category : 'initialization' }
StDebuggerMethodImplementorPresenter >> protocolEntryCompletion [
	"Complete with the protocols of the selected class or trait and of its superclasses, extension protocols included."

	^ EntryCompletion new
		  dataSourceBlock: [ :text | protocolNames ];
		  filterBlock: [ :each :text | each asLowercase includesSubstring: text asLowercase ];
		  yourself
]

{ #category : 'accessing' }
StDebuggerMethodImplementorPresenter >> protocolInput [

	^ protocolInput
]

{ #category : 'accessing' }
StDebuggerMethodImplementorPresenter >> protocolNames [
	"The protocol names the protocol field proposes: those of the selected class or trait first, then all the others of the system."

	^ protocolNames
]

{ #category : 'accessing - model' }
StDebuggerMethodImplementorPresenter >> setModelBeforeInitialization: aStDebugger [

	debugger := aStDebugger.
	exception := debugger exception 
]

{ #category : 'initialization' }
StDebuggerMethodImplementorPresenter >> updatePresenter [
	| traits receiverClass items |
	
	items := OrderedCollection new.
	traits := OrderedCollection new.
	receiverClass := exception receiver class.
	
	receiverClass withAllSuperclassesDo: [ :aClass |
		traits addAll: aClass allTraits.
		items add: aClass ].
	items addAll: traits.
	classesAndTraits items: items
]
