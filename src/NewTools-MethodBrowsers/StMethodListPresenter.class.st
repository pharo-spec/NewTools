"
I am a presenter listing messages. 

I am used by more complexe browsers such as MessageBrowser or VersionBrowser.
	
 
Internal Representation and Key Implementation Points.
--------------------

    Instance Variables
	cachedHierarchy:		<aDictionary>	 	A cache keeping info about the level of a class in the list.
	listModel:				<aListPresenter>	A list presenter to show all the messages.
	model:						<aTool>				A model grouping generic methods for managing packages/classes/groups/methods from a browser
	topologySort:			<aBoolean>		 	A boolean to know if we should use a topology sort or not.

"
Class {
	#name : 'StMethodListPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'cachedHierarchy',
		'topologySort',
		'listPresenter',
		'scopes',
		'allMessages',
		'visitedScopes'
	],
	#category : 'NewTools-MethodBrowsers-Base',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Base'
}

{ #category : 'layout' }
StMethodListPresenter class >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		add: #listPresenter;
		yourself
]

{ #category : 'private - scopes' }
StMethodListPresenter >> allScopes [

	^ OrderedCollection new
		add: self browserEnvironment;
		addAll: self packageEnvironments;
		addAll: self classesEnvironments;		
		addAll: self compositeEnvironments;
		yourself
]

{ #category : 'private - scopes' }
StMethodListPresenter >> browserEnvironment [

	^ RBBrowserEnvironment default label: 'current image'
]

{ #category : 'private - browsing context' }
StMethodListPresenter >> browsingGroup [
	"Answer the group hosting the receiver, if any; nil when not hosted in a group.
	 The group is the browsing context: opening a browser in it reuses it as a tab."

	^ self owner ifNotNil: [ :aBrowser | aBrowser browsingGroup ]
]

{ #category : 'sorting' }
StMethodListPresenter >> buildHierarchyForMessages: messages [

	| result classes |
	self topologicSort ifFalse: [
			result := OrderedIdentityDictionary new.
			messages do: [ :m | result at: m put: {  } ].
			^ result ].

	result := OrderedDictionary new.
	classes := (messages collect: [ :each | each methodClass ]) asSet.
	messages do: [ :message |
			| level class |
			class := message methodClass.
			level := OrderedCollection new.
			class allSuperclassesDo: [ :superClass | (classes includes: superClass) ifTrue: [ level addFirst: superClass ] ].
			level addLast: class.
			level addLast: message selector.
			result at: message put: level ].
	^ result
]

{ #category : 'testing' }
StMethodListPresenter >> cacheHierarchyForClasses: aCollection [
	cachedHierarchy := self buildHierarchyForMessages: aCollection.
]

{ #category : 'private - scopes' }
StMethodListPresenter >> classEnvironmentFor: aClass [
	"Answer a <RBClassEnvironment> for aClass"

	^ RBBrowserEnvironment default forClasses: { aClass }


]

{ #category : 'private - scopes' }
StMethodListPresenter >> classHierarchyEnvironmentFor: aClass [
	"Answer a <RBClassEnvironment> for aClass"

	^ RBBrowserEnvironment default forClassHierarchy: aClass


]

{ #category : 'private - scopes' }
StMethodListPresenter >> classHierarchyEnvironments [
	"Answer a <Collection> of <RBClassEnvironment> for the receiver's selected classes"
	
	^ self visitedScopes 
		select: [ : anObject | anObject isClass ]
		thenCollect: [ : aClass | self classHierarchyEnvironmentFor: aClass  ]
]

{ #category : 'private' }
StMethodListPresenter >> classHierarchyOf: aCompiledMethod [
	"Answer a <Collection> of superclasses of aCompiledMethod method class"

	^ RBClassHierarchyEnvironment class: aCompiledMethod methodClass
]

{ #category : 'private' }
StMethodListPresenter >> classOf: aCompiledMethod [
	"Answer the <Class> of aCompiledMethod"

	^ aCompiledMethod methodClass
]

{ #category : 'private - scopes' }
StMethodListPresenter >> classesEnvironments [
	"Answer a <Collection> of <RBClassEnvironment> for the receiver's selected classes"
	
	^ self visitedScopes 
		select: [ : anObject | anObject isClass ]
		thenCollect: [ : aClass | self classEnvironmentFor: aClass  ]
]

{ #category : 'private - scopes' }
StMethodListPresenter >> compositeEnvironments [

	^ self visitedScopes reject: [ : anObject | anObject isClass or: [ anObject isPackage ] ]


]

{ #category : 'transmission' }
StMethodListPresenter >> defaultOutputPort [

	^ self outputSelectionPort
]

{ #category : 'private - scopes' }
StMethodListPresenter >> defaultScopes [
	"Private - Answer scopes from both the caller class and the currently selected method"

	^ self newVisitedScopesForMethod: self selectedMethod
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseHistory [

	| browserClass packageName repositoriesWithPackage repository |
	packageName := self selectedMethod package name.
	repositoriesWithPackage := IceRepository registry select: [ :repo | repo includesPackageNamed: packageName ].

	repositoriesWithPackage ifEmpty: [
			self application inform: 'No repositories include package ' , packageName.
			^ self ].

	repository := repositoriesWithPackage size > 1
		              ifTrue: [
				              SpSelectDialog new
					              application: self application;
					              title: 'Choose a repository';
					              message: 'Please select the repository for package ' , packageName;
					              items: repositoriesWithPackage;
					              display: [ :each | each name ];
					              openModal ]
		              ifFalse: [ repositoriesWithPackage anyOne ].

	repository ifNil: [ ^ self ].

	self flag: #pharoTodo.
	browserClass := #IceTipVersionHistoryBrowser asClassInEnvironment: self class environment.
	(browserClass onRepository: repository method: self selectedMethod) open
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseImplementors [

	self openMethodBrowser: (StMethodBrowser newImplementorsOfAllBrowser: self selectedMethodSelectors)
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseMethod [
		
	self systemNavigation browse: self selectedMethod
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseSenders [

	self openMethodBrowser: (StMethodBrowser newSendersOfAllBrowser: self selectedMethodSelectors)
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseUsers [

	self openMethodBrowser: (StMethodBrowser newReferencesToClassBrowser: self selectedMethod methodClass)
]

{ #category : 'private - actions' }
StMethodListPresenter >> doBrowseVersions [
	
	self systemNavigation browseVersionsOf: self selectedMethod
]

{ #category : 'private - actions' }
StMethodListPresenter >> doCopy [

	| text |
	text := (self selectedMethods collect: #displayString) joinUsing: String cr.
	Clipboard clipboardText: text.
	self application inform: 'Copied methods:' , String cr , text
]

{ #category : 'private - actions' }
StMethodListPresenter >> doInspectMethod [
	
	self systemNavigation inspect: self selectedMethod
]

{ #category : 'private - actions' }
StMethodListPresenter >> doRunTests [

	| testMethods |
	testMethods := self methods select: [ :each | each isTestMethod ].

	testMethods ifEmpty: [
			self application inform: 'No test found in the list.'.
			^ self ].
	testMethods do: [ :m | self executeTestFor: m debug: false ]
]

{ #category : 'execution' }
StMethodListPresenter >> executeTestFor: aMethod debug: shouldDebug [

	| selector testClasses suite result |
	aMethod ifNil: [ ^ self ].

	selector := aMethod selector.

	testClasses := aMethod methodClass isAbstract
		               ifTrue: [ aMethod methodClass allSubclasses ]
		               ifFalse: [ { aMethod methodClass } ].

	suite := TestSuite named: selector.

	testClasses do: [ :each | suite addTests: (each suiteForSelector: selector) tests ].

	result := shouldDebug
		          ifTrue: [ suite debug ]
		          ifFalse: [ suite run ].
	result updateResultsInHistory.

	self application inform: result printString.

	listPresenter updateItemsKeepingSelection: listPresenter items
]

{ #category : 'initialization' }
StMethodListPresenter >> handleTestResultChanged: anAnnouncement [

	self defer: [ listPresenter updateItemsKeepingSelection: listPresenter items ]
]

{ #category : 'initialization' }
StMethodListPresenter >> initialize [

	super initialize.
	topologySort := true.
	allMessages := Set empty.
	self registerToTestAnnouncements
]

{ #category : 'initialization' }
StMethodListPresenter >> initializePresenters [

	listPresenter := self newEasyColumnView.
	listPresenter beMultipleSelection.
	listPresenter
		addColumn: (SpColumnViewColumn new
				 title: 'Location';
				 bind: [ :p :item | p label: (self locationOf: item) ];
				 yourself);
		addColumn: (StTestIconColumnView new
				 executeBlock: [ :method | self executeTestFor: method debug: true ];
				 cellPresenterClass: StTestIconCellPresenter;
				 width: 20;
				 yourself);
		addColumn: (SpColumnViewColumn new
				 title: 'Selector';
				 sortFunction: #selector ascending;
				 bind: [ :labelPresenter :item |
						 labelPresenter label: (self selectorOf: item).
						 labelPresenter displayStrikethrough: [ item isDeprecated ] ];
				 yourself);
		addColumn: (SpColumnViewColumn new
				 title: 'Package';
				 sortFunction: [ :item | self packageNameOf: item ] ascending;
				 bind: [ :p :item | p label: (self packageNameOf: item) ];
				 yourself);
		beResizable.

	listPresenter outputActivationPort transmitDo: [ :aMethod | self doBrowseMethod ].
	listPresenter actions: self methodListActions
]

{ #category : 'private' }
StMethodListPresenter >> isClassComment: anItem [
	"The items are methods, or the ring definitions that a search in class comments answers"

	^ anItem isRingObject and: [ anItem isComment ]
]

{ #category : 'accessing' }
StMethodListPresenter >> listPresenter [

	^ listPresenter
]

{ #category : 'accessing' }
StMethodListPresenter >> locationOf: anItem [

	^ String streamContents: [ :aStream |
			  | level |
			  level := cachedHierarchy at: anItem ifAbsent: [ #(  ) ].
			  3 to: level size do: [ :i | aStream << '    ' ].
			  aStream << (self methodClassNameForItem: anItem) << ' ('.
			  anItem isFromTrait ifTrue: [
					  aStream
						  << anItem compiledMethod origin name;
						  space ].
			  aStream << (self protocolNameForItem: anItem) << ')' ]
]

{ #category : 'private' }
StMethodListPresenter >> methodClassNameForItem: anItem [
	^ anItem methodClass ifNotNil: [ :class | class name ] ifNil: [ '' ]
]

{ #category : 'private' }
StMethodListPresenter >> methodListActions [

	^ CmCommandGroup forSpec
		  beRoot;
		  register: ((CmCommandGroup forSpecNamed: 'View')
				   beDisplayedAsGroup;
				   register: (StMethodBrowseFullCommand forSpecContext: self);
				   register: (StInspectMethodCommand forSpecContext: self);
				   register: (StRunMethodTestCommand forSpecContext: self);
				   register: (StDismissMethodsCommand forSpecContext: self);
				   yourself);
		  register: ((CmCommandGroup forSpecNamed: 'Navigation')
				   beDisplayedAsGroup;
				   register: (StMessageSendersCommand forSpecContext: self);
				   register: (StImplementorsCommand forSpecContext: self);
				   register: (StClassReferencesCommand forSpecContext: self);
				   register: (StMethodVersionsCommand forSpecContext: self);
				   yourself);
		  register: ((CmCommandGroup forSpecNamed: 'Debugging')
				   beDisplayedAsGroup;
				   register: (StAddBreakpointOnMethodCommand forSpecContext: self);
				   yourself);
		  register: ((CmCommandGroup forSpecNamed: 'Refactoring')
				   beDisplayedAsGroup;
				   register: (StRenameSelectedMethodCommand forSpecContext: self);
				   yourself);
		
		  register: ((CmCommandGroup forSpecNamed: 'CRITICAL')
				   beDisplayedAsGroup;
				   register: (StRemoveMethodsCommand forSpecContext: self);
				   yourself);
		  yourself
]

{ #category : 'accessing' }
StMethodListPresenter >> methods [

	^ listPresenter items
]

{ #category : 'accessing' }
StMethodListPresenter >> methods: aCollection [

	self cacheHierarchyForClasses: aCollection.
	listPresenter items:
		(cachedHierarchy keys asSortedCollection: [ :method :otherMethod | self should: method havePriorityOver: otherMethod ]) asOrderedCollection.
	allMessages := listPresenter items.


]

{ #category : 'private - scopes' }
StMethodListPresenter >> newVisitedScopesForMethod: aCompiledMethod [
	"Create a set of scopes from both the caller class and the selected method"

	| newScopeSet |

	newScopeSet := Set new.
	aCompiledMethod ifNil: [ ^ newScopeSet ].

	newScopeSet
		add: (self packageOf: aCompiledMethod);
		add: (self classOf: aCompiledMethod);
		add: (self classHierarchyOf: aCompiledMethod).

	newScopeSet addAll: ScopesManager availableScopes.
	^ newScopeSet
]

{ #category : 'accessing' }
StMethodListPresenter >> numberOfElements [

	^ listPresenter listSize
]

{ #category : 'private - browsing context' }
StMethodListPresenter >> openMethodBrowser: aMethodBrowser [
	"Open aMethodBrowser allowing the caller to decide the browsing context: if the
	 receiver is hosted in a group, open as a tab of that group (same browsing context),
	 otherwise open in a new window (new browsing context)."

	aMethodBrowser ifNil: [ ^ nil ].
	^ self browsingGroup
		  ifNil: [ StMethodBrowserGroup openNewBrowser: aMethodBrowser ]
		  ifNotNil: [ :browsingContext | browsingContext addBrowser: aMethodBrowser ]
]

{ #category : 'transmission' }
StMethodListPresenter >> outputActivationPort [

	^ (SpActivationPort newPresenter: self)
		delegateTo: [ listPresenter ];
		yourself
]

{ #category : 'transmission' }
StMethodListPresenter >> outputSelectionPort [

	^ (SpSelectionPort newPresenter: self)
		delegateTo: [ listPresenter ];
		yourself
]

{ #category : 'private - scopes' }
StMethodListPresenter >> packageEnvironmentFor: aPackage [
	"Answer a <RBPackageEnvironment> for the selected packages"

	^ RBBrowserEnvironment default forPackages: { aPackage }


]

{ #category : 'private - scopes' }
StMethodListPresenter >> packageEnvironments [
	"Answer a <Collection> of <RBPackageEnvironment> for the receiver's selected packages"

	^ self visitedScopes 
		select: [ : anObject | anObject isPackage ]
		thenCollect: [ : aPackage | self packageEnvironmentFor: aPackage ]


]

{ #category : 'private' }
StMethodListPresenter >> packageNameForItem: anItem [
	^ anItem package ifNil: [ '' ] ifNotNil: [ :package | package name ]
]

{ #category : 'private' }
StMethodListPresenter >> packageNameOf: anItem [
	"Answer a <String> matching anItem"

	^ '[' , (self packageNameForItem: anItem) , ']'
]

{ #category : 'private' }
StMethodListPresenter >> packageOf: aCompiledMethod [
	"Answer the <Package> of aCompiledMethod"

	^ self packageOrganizer packageOf: aCompiledMethod methodClass
]

{ #category : 'private' }
StMethodListPresenter >> protocolNameForItem: anItem [

	^ anItem protocolName ifNil: [ '' ]
]

{ #category : 'initialization' }
StMethodListPresenter >> registerToTestAnnouncements [

	TestCase historyAnnouncer weak when: TestSuiteEnded send: #handleTestResultChanged: to: self
]

{ #category : 'private - scopes' }
StMethodListPresenter >> scopes [
	"Answer a <Collection> of the receiver's message list scopes"
	
	^ scopes
		ifNil: [ scopes := self allScopes ]
]

{ #category : 'selecting' }
StMethodListPresenter >> selectIndex: anInteger [

	listPresenter selectIndex: anInteger
]

{ #category : 'selecting' }
StMethodListPresenter >> selectedIndex [

	^ listPresenter selection selectedIndex
]

{ #category : 'accessing' }
StMethodListPresenter >> selectedMethod [

	^ listPresenter selection selectedItem
]

{ #category : 'api - accessing' }
StMethodListPresenter >> selectedMethodSelectors [

	^ self selectedMethods collect: [ :method | method selector ]
]

{ #category : 'api - accessing' }
StMethodListPresenter >> selectedMethods [

	^ listPresenter selection selectedItems
]

{ #category : 'api - accessing' }
StMethodListPresenter >> selectionIncludesClassComment [

	^ self selectedMethods anySatisfy: [ :each | self isClassComment: each ]
]

{ #category : 'accessing' }
StMethodListPresenter >> selectorOf: anItem [

	^ anItem selector
]

{ #category : 'accessing - model' }
StMethodListPresenter >> setModelBeforeInitialization: aMethod [
]

{ #category : 'sorting' }
StMethodListPresenter >> should: aMethodDefinition havePriorityOver: anotherMethodDefinition [

	| hierarchyA hierarchyB minSize answer |
	hierarchyA := cachedHierarchy at: aMethodDefinition ifAbsent: [ #(  ) ].
	hierarchyB := cachedHierarchy at: anotherMethodDefinition ifAbsent: [ #(  ) ].

	minSize := (hierarchyA size min: hierarchyB size) - 1.

	1 to: minSize do: [ :i |
		answer ifNil: [
			(hierarchyA at: i) == (hierarchyB at: i) ifFalse: [ answer := (hierarchyA at: i) name < (hierarchyB at: i) name ] ] ].

	^ answer ifNil: [ hierarchyA size <= hierarchyB size ]
]

{ #category : 'api' }
StMethodListPresenter >> sortingBlock: aBlock [

	listPresenter sortingBlock: aBlock
]

{ #category : 'private - scopes' }
StMethodListPresenter >> switchScopeTo: aRBBrowserEnvironment [
	"Private - Callback to scope selection from the user"

	| scoped source |
	source := (owner allMethods ifNil: [ allMessages ]) ifEmpty: [ allMessages ].
	scoped := aRBBrowserEnvironment selectMessagesFrom: source.
	self methods: (source select: [ :m | scoped includes: m ]).

]

{ #category : 'accessing' }
StMethodListPresenter >> topologicSort [

	^ topologySort
]

{ #category : 'accessing' }
StMethodListPresenter >> topologicSort: anObject [

	topologySort := anObject
]

{ #category : 'api - selection' }
StMethodListPresenter >> unselectAll [

	listPresenter selection unselectAll
]

{ #category : 'private - scopes' }
StMethodListPresenter >> updateVisitedScopesForMethod: aCompiledMethod [

	visitedScopes := self newVisitedScopesForMethod: aCompiledMethod
]

{ #category : 'private - scopes' }
StMethodListPresenter >> visitedScopes [
	"Answer a <Collection> of <Scopes> which has been selected in the receiver"
	
	^ visitedScopes
		ifNil: [ visitedScopes := self defaultScopes ]
]

{ #category : 'api - events' }
StMethodListPresenter >> whenModelChangedDo: aBlock [
	listPresenter whenModelChangedDo: aBlock
]

{ #category : 'api - events' }
StMethodListPresenter >> whenSelectedDo: aBlock [

	listPresenter whenSelectedDo: aBlock
]

{ #category : 'api - events' }
StMethodListPresenter >> whenSelectionChangedDo: aBlock [

	listPresenter whenSelectionChangedDo: aBlock
]
