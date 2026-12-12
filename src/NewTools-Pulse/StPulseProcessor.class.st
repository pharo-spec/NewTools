"
I am the superclass of the processors that produce the results shown by Pulse.
I handle the lifecycle of a query: I am created from a `StPulseContext`, I store the results and the filter, and I notify when the query finishes so the Pulse UI can show it correctly.

The filter is divided in two instance variables. The #filter contains the whole iterator that will be used. As some of the parts of the decorator require to be notified when the filtering text changes, there is a collection of filters that require this.

My subclasses should implement #newTextFilteringSource to return the filtering iterator to use, or #newSource if the iterator building is more complex (see `StUnifiedProcessor`).
They can also override #configureFilter to extend the configuration of the source when the query changes.

`StSpotterProcessor` is a deprecated alias for me.
"
Class {
	#name : 'StPulseProcessor',
	#superclass : 'Object',
	#instVars : [
		'order',
		'filter',
		'results',
		'query',
		'running',
		'textFilteringIterators'
	],
	#classInstVars : [
		'enabled'
	],
	#category : 'NewTools-Pulse-Processors',
	#package : 'NewTools-Pulse',
	#tag : 'Processors'
}

{ #category : 'accessing' }
StPulseProcessor class >> allConcreteSubclasses [
	
	^ self allSubclasses reject: [ :e | e isAbstract ]
]

{ #category : 'default-settings' }
StPulseProcessor class >> defaultEnabled [

	^ self subclassResponsibility 
]

{ #category : 'settings' }
StPulseProcessor class >> enabled [ 

	^ enabled ifNil: [ self defaultEnabled ]
]

{ #category : 'settings' }
StPulseProcessor class >> enabled: aValue [

	enabled := aValue
]

{ #category : 'class initialization' }
StPulseProcessor class >> initialize [
	"StSpotterProcessor is the former name of this class. Processors of other projects still inherit from it."

	self deprecatedAliases: #( #StSpotterProcessor )
]

{ #category : 'testing' }
StPulseProcessor class >> isAbstract [ 

	^ self == StPulseProcessor 
]

{ #category : 'testing' }
StPulseProcessor class >> isEnabled [

	self isAbstract
		ifTrue: [ ^ false ].
	^ enabled ifNil: [ self defaultEnabled ] ifNotNil: [ enabled ]
]

{ #category : 'accessing' }
StPulseProcessor class >> order [
	
	^ self subclassResponsibility 
]

{ #category : 'accessing' }
StPulseProcessor class >> title [
	
	^ self subclassResponsibility 
]

{ #category : 'spotter-api' }
StPulseProcessor >> allFilteredCandidates [

	| result |
	self configureFilter  .
	result := OrderedCollection new.
	[ self filter atEnd or: [ result size > StPulsePragmaBasedProcessor defaultNestedItemsLimit ]] whileFalse: [ result add: self filter next ].
	^ result
]

{ #category : 'filtering' }
StPulseProcessor >> configureFilter [

	self ensureFilter.
	textFilteringIterators do: [ :each | 
		each filteringText: self query searchingText ]
]

{ #category : 'filtering' }
StPulseProcessor >> ensureFilter [

	^ filter ifNil: [
		filter := self newSource ]
]

{ #category : 'filtering' }
StPulseProcessor >> executeFullQuery [

	(self query isSearchEmpty and: [ self showForEmptyQuery not ]) 
		ifTrue: [ ^ self ].
	
	self configureFilter.
	
	results := OrderedCollection new.
	[ self isRunning and: [ self filter atEnd ] ] 
		whileFalse: [
			self filter next ifNotNil: [ :aResult | 
				self query addResult: aResult.
				results add: aResult ] ].

	(results size = self maxResults)
		ifTrue: [ ^ self ].

	self query informAllResultAmount: results size
]

{ #category : 'filtering' }
StPulseProcessor >> executeQuery [

	(self query isSearchEmpty and: [ self showForEmptyQuery not ]) 
		ifTrue: [ ^ self ].
	
	self configureFilter.
	
	results := OrderedCollection new.
	[ self isRunning and: [ self filter atEnd or: [ results size = self maxResults ] ] ] 
		whileFalse: [
			self filter next ifNotNil: [ :aResult | 
				self query addResult: aResult.
				results add: aResult ] ].

	(results size = self maxResults)
		ifTrue: [ ^ self ].

	self query informAllResultAmount: results size
]

{ #category : 'filtering' }
StPulseProcessor >> filter [ 
	
	^ filter ifNil: [ self ensureFilter ]
]

{ #category : 'spotter-api' }
StPulseProcessor >> filterAllInContext: aSpotterContext [ 

	self notifyStarted: aSpotterContext.
	self query updateFromContext: aSpotterContext.
	self executeFullQuery.
	self notifyEnded: aSpotterContext.
]

{ #category : 'spotter-api' }
StPulseProcessor >> filterInContext: aSpotterContext [ 

	self notifyStarted: aSpotterContext.
	self query updateFromContext: aSpotterContext.
	self executeQuery.
	self notifyEnded: aSpotterContext.
]

{ #category : 'initialization' }
StPulseProcessor >> initialize [

	super initialize.
	running := false.
]

{ #category : 'key-bindings' }
StPulseProcessor >> installKeymappingsOn: aPresenter [ 
	"Nothing to do"
]

{ #category : 'key-bindings' }
StPulseProcessor >> installKeymappingsOn: aPresenter onExecution: aBlock [

	self installKeymappingsOn: aPresenter
]

{ #category : 'spotter-api' }
StPulseProcessor >> isRelevantForQuery: categoryQueryPrefix [

	^ (self title asLowercase copyReplaceAll: String space with: '')
			beginsWith: categoryQueryPrefix
]

{ #category : 'spotter-api' }
StPulseProcessor >> isRunning [ 

	^ running
]

{ #category : 'accessing' }
StPulseProcessor >> itemName [

	^ [ :anItem | anItem asString ]
]

{ #category : 'key-bindings' }
StPulseProcessor >> keyBinding [ 
	^ nil
]

{ #category : 'configuration' }
StPulseProcessor >> maxResults [

	^ StPulsePragmaBasedProcessor defaultItemsLimit
]

{ #category : 'filtering' }
StPulseProcessor >> newSource [

	| source |
	source := self newTextFilteringSource.

	textFilteringIterators := OrderedCollection new.
	textFilteringIterators add: source.
	
	^ source
	
]

{ #category : 'filtering' }
StPulseProcessor >> newTextFilteringSource [

	self subclassResponsibility 
]

{ #category : 'events' }
StPulseProcessor >> notifyEnded: aSpotterContext [

	running := false.
	aSpotterContext stream 
		performSymbol: #processorEnded: 
		withArguments: { self }.

]

{ #category : 'events' }
StPulseProcessor >> notifyStarted: aSpotterContext [

	running := true.
	aSpotterContext stream 
		performSymbol: #processorStarted: 
		withArguments: { self }.

]

{ #category : 'accessing' }
StPulseProcessor >> order [

	^ order ifNil: [ self class order ]
]

{ #category : 'accessing' }
StPulseProcessor >> order: aNumber [

	^ order
]

{ #category : 'accessing' }
StPulseProcessor >> query [

	^ query ifNil: [ 
		query := StQuery new 
			processor: self; 
			yourself ]
]

{ #category : 'accessing' }
StPulseProcessor >> query: aQuery [

	query := aQuery
]

{ #category : 'filtering' }
StPulseProcessor >> render: anEntry [
		
	^ anEntry render
]

{ #category : 'configuration' }
StPulseProcessor >> showForEmptyQuery [

	^ false
]

{ #category : 'filtering' }
StPulseProcessor >> stop [

	running := false
]

{ #category : 'accessing' }
StPulseProcessor >> title [

	^ self class title
]
