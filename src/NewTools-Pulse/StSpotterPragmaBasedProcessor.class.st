Class {
	#name : 'StSpotterPragmaBasedProcessor',
	#superclass : 'Object',
	#instVars : [
		'allFilteredCandidates',
		'order',
		'running'
	],
	#classVars : [
		'DefaultItemsLimit',
		'DefaultNestedItemsLimit'
	],
	#category : 'NewTools-Pulse-Processors',
	#package : 'NewTools-Pulse',
	#tag : 'Processors'
}

{ #category : 'accessing - defaults' }
StSpotterPragmaBasedProcessor class >> defaultItemsLimit [

	^ DefaultItemsLimit ifNil: [ DefaultItemsLimit := 25 ]
]

{ #category : 'accessing - defaults' }
StSpotterPragmaBasedProcessor class >> defaultItemsLimit: aValue [

	DefaultItemsLimit := aValue
]

{ #category : 'accessing - defaults' }
StSpotterPragmaBasedProcessor class >> defaultNestedItemsLimit [

	^ DefaultNestedItemsLimit ifNil: [ DefaultNestedItemsLimit := 2000 ]
]

{ #category : 'accessing - defaults' }
StSpotterPragmaBasedProcessor class >> defaultNestedItemsLimit: aValue [

	DefaultNestedItemsLimit := aValue
]

{ #category : 'settings' }
StSpotterPragmaBasedProcessor class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder setting: #defaultItemsLimit)
		target: self;
		parentName: #pulse;
		label: 'Number of results per category';
		defaultValue: 25;
		order: 100;
		description: 'Number of results per category to show in Pulse'.

	(aBuilder setting: #defaultNestedItemsLimit)
		target: self;
		parentName: #pulse;
		label: 'Number of nested results per category';
		defaultValue: 2000;
		order: 101;
		description: 'Number of total results per of category to show in Pulse'
]

{ #category : 'public' }
StSpotterPragmaBasedProcessor >> allFilteredCandidates [
	^ allFilteredCandidates ifNil: [ allFilteredCandidates := OrderedCollection new ]
]

{ #category : 'displaying' }
StSpotterPragmaBasedProcessor >> displayStringOn: stream [
	stream 
		nextPutAll: 'Processor: ';
		nextPutAll: self title asString
]

{ #category : 'private' }
StSpotterPragmaBasedProcessor >> doContinueFilterInContext: aSpotterContext [
	^ aSpotterContext doContinueFilterForProcessor: self
]

{ #category : 'private' }
StSpotterPragmaBasedProcessor >> doFilterInContext: aSpotterContext [
	"override this method to:
	- add items to the stream
	- return all found items at the end"
	self subclassResponsibility
]

{ #category : 'private' }
StSpotterPragmaBasedProcessor >> filterInContext: aSpotterContext [

	running := true.
	aSpotterContext stream 
		performSymbol: #processorStarted: 
		withArguments: { self }.
	
	self prepareProcessorInContext: aSpotterContext.
	(self shouldFilterInContext: aSpotterContext) ifTrue: [
		allFilteredCandidates := self doFilterInContext: aSpotterContext ].
	aSpotterContext stream 
		performSymbol: #onAmountChanged:in: 
		withArguments: { self allFilteredCandidates size . self }.
		
	running := false.
	aSpotterContext stream 
		performSymbol: #processorEnded: 
		withArguments: { self }.

]

{ #category : 'initialization' }
StSpotterPragmaBasedProcessor >> initialize [ 

	super initialize.
	running := false
]

{ #category : 'key-bindings' }
StSpotterPragmaBasedProcessor >> installKeymappingsOn: aSpotterMorph [

	self flag: #TODO. "This should be used?"
	"self keyBinding
		ifNotNil: [ | keyCombination |
			keyCombination := self keyBinding asKeyCombination.
			aGTSpotterMorph 
				bindKeyCombination: keyCombination 
				ofProcessor: self 
				toAction: [ aGTSpotterMorph onKeyProcessor: self ] ]"
]

{ #category : 'key-bindings' }
StSpotterPragmaBasedProcessor >> installKeymappingsOn: aPresenter onExecution: aBlock [

]

{ #category : 'testing' }
StSpotterPragmaBasedProcessor >> isRelevantForQuery: categoryQueryPrefix [
	| trimmedProcessorTitle |
	trimmedProcessorTitle := self title asLowercase 
										copyReplaceAll: String space
										with: ''.
	^ trimmedProcessorTitle beginsWith: categoryQueryPrefix
]

{ #category : 'testing' }
StSpotterPragmaBasedProcessor >> isRunning [ 
	
	^ running
]

{ #category : 'key-bindings' }
StSpotterPragmaBasedProcessor >> keyBinding [

	^ nil
]

{ #category : 'accessing' }
StSpotterPragmaBasedProcessor >> order [
	"Return assigned spotter order used to arrange categories in spotter UI"
	^ order
]

{ #category : 'accessing' }
StSpotterPragmaBasedProcessor >> order: aNumber [
	"Assign to processor its spotter order to arrange categories
	within spotter ui"
	order := aNumber
]

{ #category : 'private' }
StSpotterPragmaBasedProcessor >> prepareProcessorInContext: aContext [
	allFilteredCandidates := nil
]

{ #category : 'testing' }
StSpotterPragmaBasedProcessor >> shouldFilterInContext: aSpotterContext [
	^ aSpotterContext isNotEmpty 
		or: [ self wantsToDisplayOnEmptyQuery ]
]

{ #category : 'accessing' }
StSpotterPragmaBasedProcessor >> stop [
	
	running := false
]

{ #category : 'accessing' }
StSpotterPragmaBasedProcessor >> title [
	self subclassResponsibility
]

{ #category : 'accessing' }
StSpotterPragmaBasedProcessor >> wantsToDisplayOnEmptyQuery [
	^ true
]

{ #category : 'private' }
StSpotterPragmaBasedProcessor >> withItemsLimit: aLimit do: aBlock [
	^ aBlock value
]
