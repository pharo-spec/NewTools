"
A model to process queries (to be used with StSpotter).
The main method is `StSpotterModel>>processSearch:on:` (is the entry point to any query).

To process searches the spotter model will use a worker pool to schedule a `StSpotterQuery`, which is the actual responsible of processing it.
"
Class {
	#name : 'StSpotterModel',
	#superclass : 'Object',
	#instVars : [
		'amountChangedAction',
		'mutex',
		'queryEndedAction',
		'scheduler',
		'activeQuery',
		'searchDelay',
		'sources'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterModel >> activeQuery [

	^ activeQuery
]

{ #category : 'processing' }
StSpotterModel >> addNextEntriesOf: aSource thenDo: aBlock [
	"Continue the search of aSource, unless another query replaced the one the user is looking at."

	| query |
	query := activeQuery ifNil: [ ^ self ].
	self schedule: [
		mutex critical: [
			(query == activeQuery and: [ query isFinished ]) ifTrue: [
				aSource addNextEntries.
				aBlock value ] ] ]
]

{ #category : 'private - announcing' }
StSpotterModel >> announceAmountChanged: ann [

	amountChangedAction ifNil: [ ^ self ].
	amountChangedAction 
		value: ann category 
		value: ann amount
]

{ #category : 'private - announcing' }
StSpotterModel >> announceQueryEnded: ann [

	queryEndedAction ifNil: [ ^ self ].
	queryEndedAction value
]

{ #category : 'processing' }
StSpotterModel >> connectQuery: aQuery [

	aQuery announcer
		when: StSpotterCandidatesAmountChanged send: #announceAmountChanged: to: self;
		when: StSpotterQueryEnded send: #announceQueryEnded: to: self
]

{ #category : 'processing' }
StSpotterModel >> deactivateQuery [
	"Stop the current query, and ignore what it still announces."

	activeQuery ifNil: [ ^ self ].
	activeQuery terminate.
	activeQuery announcer unsubscribe: self
]

{ #category : 'private' }
StSpotterModel >> defaultSources [

	^ (StSpotterSource allEnabledSubclasses 
		collect: [ :each | each new ])
		sort: #order ascending 
]

{ #category : 'initialization' }
StSpotterModel >> initialize [

	super initialize.
	scheduler := TKTWorkerPool new.
	scheduler poolMaxSize: 5.
	scheduler start.
	searchDelay := StSearchDelay new.
	mutex := Mutex new
]

{ #category : 'testing' }
StSpotterModel >> isFree [ 

  ^ scheduler isFree
]

{ #category : 'testing' }
StSpotterModel >> isSearchFinished [

	^ activeQuery isNil or: [ activeQuery isFinished ]
]

{ #category : 'processing' }
StSpotterModel >> processQuery: aQuery [

	self deactivateQuery.
	aQuery sources: (self sources sorted: #order ascending).
	activeQuery := aQuery.
	self connectQuery: aQuery.
	aQuery process
]

{ #category : 'private - queries' }
StSpotterModel >> processSearch: aString on: aSpotter [
	"Each letter typed comes here: search when the typing pauses."

	searchDelay afterPauseDo: [ self processSearchNow: aString on: aSpotter ]
]

{ #category : 'private - queries' }
StSpotterModel >> processSearchNow: aString on: aSpotter [

	| query |
	searchDelay cancel.
	query := StSpotterQuery newSearch: aString on: aSpotter.
	self schedule: [ mutex critical: [ self processQuery: query ] ]
]

{ #category : 'accessing' }
StSpotterModel >> schedule: aBlock [

	scheduler purge.
	scheduler schedule: [
		aBlock 
			on: Error 
			fork: [ :e | e pass ] ]
]

{ #category : 'private' }
StSpotterModel >> scheduler [

	^ scheduler
]

{ #category : 'accessing' }
StSpotterModel >> sources [

	^ sources ifNil: [ sources := self defaultSources ]
]

{ #category : 'accessing' }
StSpotterModel >> sources: aCollection [

	sources := aCollection
]

{ #category : 'processing' }
StSpotterModel >> stopProcessing [

	searchDelay cancel.
	self deactivateQuery.
	scheduler stop
]

{ #category : 'events' }
StSpotterModel >> whenAmountChangedDo: aBlock [

	amountChangedAction := aBlock
]

{ #category : 'events' }
StSpotterModel >> whenQueryEndedDo: aBlock [

	queryEndedAction := aBlock
]
