"
I hold the settings of the Pulse processors: the default limit of items and the default limit of nested items.
`StSpotterPragmaBasedProcessor` is a deprecated alias for me.
"
Class {
	#name : 'StPulsePragmaBasedProcessor',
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
StPulsePragmaBasedProcessor class >> defaultItemsLimit [

	^ DefaultItemsLimit ifNil: [ DefaultItemsLimit := 25 ]
]

{ #category : 'accessing - defaults' }
StPulsePragmaBasedProcessor class >> defaultItemsLimit: aValue [

	DefaultItemsLimit := aValue
]

{ #category : 'accessing - defaults' }
StPulsePragmaBasedProcessor class >> defaultNestedItemsLimit [

	^ DefaultNestedItemsLimit ifNil: [ DefaultNestedItemsLimit := 2000 ]
]

{ #category : 'accessing - defaults' }
StPulsePragmaBasedProcessor class >> defaultNestedItemsLimit: aValue [

	DefaultNestedItemsLimit := aValue
]

{ #category : 'class initialization' }
StPulsePragmaBasedProcessor class >> initialize [
	"StSpotterPragmaBasedProcessor is the former name of this class."

	self deprecatedAliases: #( #StSpotterPragmaBasedProcessor )
]

{ #category : 'settings' }
StPulsePragmaBasedProcessor class >> settingsOn: aBuilder [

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
StPulsePragmaBasedProcessor >> allFilteredCandidates [
	^ allFilteredCandidates ifNil: [ allFilteredCandidates := OrderedCollection new ]
]

{ #category : 'displaying' }
StPulsePragmaBasedProcessor >> displayStringOn: stream [
	stream 
		nextPutAll: 'Processor: ';
		nextPutAll: self title asString
]

{ #category : 'private' }
StPulsePragmaBasedProcessor >> doFilterInContext: aSearchContext [
	"override this method to:
	- add items to the stream
	- return all found items at the end"
	self subclassResponsibility
]

{ #category : 'private' }
StPulsePragmaBasedProcessor >> filterInContext: aSearchContext [

	running := true.
	aSearchContext stream 
		performSymbol: #processorStarted: 
		withArguments: { self }.
	
	self prepareProcessorInContext: aSearchContext.
	(self shouldFilterInContext: aSearchContext) ifTrue: [
		allFilteredCandidates := self doFilterInContext: aSearchContext ].
	aSearchContext stream 
		performSymbol: #onAmountChanged:in: 
		withArguments: { self allFilteredCandidates size . self }.
		
	running := false.
	aSearchContext stream 
		performSymbol: #processorEnded: 
		withArguments: { self }.

]

{ #category : 'initialization' }
StPulsePragmaBasedProcessor >> initialize [ 

	super initialize.
	running := false
]

{ #category : 'key-bindings' }
StPulsePragmaBasedProcessor >> installKeymappingsOn: aMorph [

	self flag: #TODO. "This should be used?"
	"self keyBinding
		ifNotNil: [ | keyCombination |
			keyCombination := self keyBinding asKeyCombination.
			aMorph 
				bindKeyCombination: keyCombination 
				ofProcessor: self 
				toAction: [ aMorph onKeyProcessor: self ] ]"
]

{ #category : 'key-bindings' }
StPulsePragmaBasedProcessor >> installKeymappingsOn: aPresenter onExecution: aBlock [

]

{ #category : 'testing' }
StPulsePragmaBasedProcessor >> isRelevantForQuery: categoryQueryPrefix [
	| trimmedProcessorTitle |
	trimmedProcessorTitle := self title asLowercase 
										copyReplaceAll: String space
										with: ''.
	^ trimmedProcessorTitle beginsWith: categoryQueryPrefix
]

{ #category : 'testing' }
StPulsePragmaBasedProcessor >> isRunning [ 
	
	^ running
]

{ #category : 'key-bindings' }
StPulsePragmaBasedProcessor >> keyBinding [

	^ nil
]

{ #category : 'accessing' }
StPulsePragmaBasedProcessor >> order [
	"Return assigned order used to arrange categories in the Pulse UI"
	^ order
]

{ #category : 'accessing' }
StPulsePragmaBasedProcessor >> order: aNumber [
	"Assign to processor its order to arrange categories within the Pulse UI"
	order := aNumber
]

{ #category : 'private' }
StPulsePragmaBasedProcessor >> prepareProcessorInContext: aContext [
	allFilteredCandidates := nil
]

{ #category : 'testing' }
StPulsePragmaBasedProcessor >> shouldFilterInContext: aSearchContext [
	^ aSearchContext isNotEmpty 
		or: [ self wantsToDisplayOnEmptyQuery ]
]

{ #category : 'accessing' }
StPulsePragmaBasedProcessor >> stop [
	
	running := false
]

{ #category : 'accessing' }
StPulsePragmaBasedProcessor >> title [
	self subclassResponsibility
]

{ #category : 'accessing' }
StPulsePragmaBasedProcessor >> wantsToDisplayOnEmptyQuery [
	^ true
]

{ #category : 'private' }
StPulsePragmaBasedProcessor >> withItemsLimit: aLimit do: aBlock [
	^ aBlock value
]
