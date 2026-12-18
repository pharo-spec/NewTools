"
A presenter to display a group of results.
Each source define a group. 
Each group has a list of children (instances of *StSpotterCandidateListPresenter). 

"
Class {
	#name : 'StSpotterHeaderPresenter',
	#superclass : 'StSpotterBasePresenter',
	#instVars : [
		'model',
		'candidatePresentersList',
		'labelPresenter',
		'diveButtonPresenter',
		'diveInAction',
		'finalAmount',
		'amountLabelPresenter',
		'helpLabelPresenter',
		'order',
		'diveOutAction',
		'nested',
		'category'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'actions' }
StSpotterHeaderPresenter >> activateOn: spotterPresenter [

	self doDive
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> addCandidate: aCandidate inSpotter: spotterPresenter [

	candidatePresentersList add: (spotterPresenter newSpotterCandidatePresenter: aCandidate).
	self updateAmount
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> category [
	"The name that selects this section in the search text: Implementors for #Implementors."

	^ category ifNil: [ (self model title copyWithout: Character space) asSymbol ]
]

{ #category : 'private - actions' }
StSpotterHeaderPresenter >> diveIn [

	diveInAction ifNil: [ ^ self ].
	diveInAction cull: self
]

{ #category : 'private - actions' }
StSpotterHeaderPresenter >> diveOut [

	diveOutAction ifNil: [ ^ self ].
	diveOutAction cull: self
]

{ #category : 'actions' }
StSpotterHeaderPresenter >> doDive [

	nested 
		ifTrue: [ self diveOut ]
		ifFalse: [ self diveIn ]
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> entry [
	"What identifies my row, to select it again when the list is updated."

	^ self model
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> finalAmount [

	^ finalAmount
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> finalAmount: aNumber [

	finalAmount := aNumber
]

{ #category : 'testing' }
StSpotterHeaderPresenter >> includesEntry: anEntry [

	^ candidatePresentersList anySatisfy: [ :each | each entry = anEntry ]
]

{ #category : 'initialization' }
StSpotterHeaderPresenter >> initialize [

	candidatePresentersList := OrderedCollection new.
	nested := false.
	super initialize
]

{ #category : 'initialization' }
StSpotterHeaderPresenter >> initializePresenters [

	self layout: (SpBoxLayout newLeftToRight
		borderWidth: 5;
		spacing: 5;
		vAlignCenter;
		add: (labelPresenter := self newLabel) expand: false;
		add: (amountLabelPresenter := self newLabel) expand: false;
		add: (helpLabelPresenter := self newLabel) expand: false;
		addLast: (diveButtonPresenter := self newImage) expand: false; 
		yourself).

	self addStyle: 'stSpotterHeader'.
	amountLabelPresenter addStyle: 'dim'.
	helpLabelPresenter addStyle: 'dim'.
	helpLabelPresenter addStyle: 'shortcut'.
	diveButtonPresenter image: (self application iconNamed: #smallForward).
	diveButtonPresenter eventHandler
		whenMouseDownDo: [ :event | 
			event isPrimaryButton ifTrue: [ self doDive ] ].
]

{ #category : 'testing' }
StSpotterHeaderPresenter >> isHeader [

	^ true
]

{ #category : 'testing' }
StSpotterHeaderPresenter >> matchesText: aString [

	^ false
]

{ #category : 'accessing - model' }
StSpotterHeaderPresenter >> model [

	^ model
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> nested: aBoolean [

	nested = aBoolean ifTrue: [ ^ self ].

	nested := aBoolean.
	diveButtonPresenter image: (self application iconNamed: (nested 
		ifTrue: [ #smallBack ]
		ifFalse: [ #smallForward ]))
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> order [

	^ order ifNil: [ self model order ]
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> prepareAsClasses [

	category := self model classesTag.
	labelPresenter label: self model labelForClasses.
	helpLabelPresenter label: (self model keyBindingForClasses acceptVisitor: OSPlatform current shortcutPrinter).
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> prepareAsImplementors [

	order := self model order + 1.
	category := self model implementorsTag.
	labelPresenter label: self model labelForImplementors.
	helpLabelPresenter label: (self model keyBindingForImplementors acceptVisitor: OSPlatform current shortcutPrinter).
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> prepareAsPackages [

	order := self model order + 2.
	category := self model packagesTag.
	labelPresenter label: self model labelForPackages.
	helpLabelPresenter label: (self model keyBindingForPackages acceptVisitor: OSPlatform current shortcutPrinter).
]

{ #category : 'accessing - model' }
StSpotterHeaderPresenter >> setModelBeforeInitialization: aSource [

	model := aSource
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> type: aClass [

	 aClass prepareUnifiedHeaderDescriptionFor: self
]

{ #category : 'private - updating' }
StSpotterHeaderPresenter >> updateAmount [

	amountLabelPresenter label: ('{1}/{2}' format: { 
		candidatePresentersList size. 
		self finalAmount ifNil: [ '...' ] })
]

{ #category : 'initialization' }
StSpotterHeaderPresenter >> updatePresenter [

	labelPresenter label: '#', self model title.
	helpLabelPresenter label: (self model keyBinding 
		ifNotNil: [ :binding | binding asString ]
		ifNil: [ '' ])
]

{ #category : 'events' }
StSpotterHeaderPresenter >> whenDiveInDo: aBlock [

	diveInAction := aBlock
]

{ #category : 'events' }
StSpotterHeaderPresenter >> whenDiveOutDo: aBlock [

	diveOutAction := aBlock
]

{ #category : 'accessing' }
StSpotterHeaderPresenter >> withCandidates [

	^ { self } , candidatePresentersList
]
