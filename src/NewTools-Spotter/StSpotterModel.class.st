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
		'queryStartedAction',
		'queryEndedAction',
		'scheduler',
		'queryRequestTime',
		'processors',
		'activeQuery'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instance creation' }
StSpotterModel class >> delayBeforeQuery [

	^ 500 milliSeconds 
]

{ #category : 'processing' }
StSpotterModel >> addNextEntriesOf: aProcessor thenDo: aBlock [
	"Continue the search of aProcessor, unless another query replaced the one the user is looking at."

	| query |
	query := activeQuery ifNil: [ ^ self ].
	self schedule: [
		mutex critical: [
			(query == activeQuery and: [ query isFinished ]) ifTrue: [
				aProcessor addNextEntries.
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

{ #category : 'private - announcing' }
StSpotterModel >> announceQueryStarted: ann [

	queryStartedAction ifNil: [ ^ self ].
	queryStartedAction value
]

{ #category : 'processing' }
StSpotterModel >> connectQuery: aQuery [

	aQuery announcer
		when: StSpotterCandidatesAmountChanged send: #announceAmountChanged: to: self;
		when: StSpotterQueryStarted send: #announceQueryStarted: to: self;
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
StSpotterModel >> defaultProcessors [

	^ (StSpotterProcessor allEnabledSubclasses 
		collect: [ :each | each new ])
		sort: #order ascending 
]

{ #category : 'processing' }
StSpotterModel >> doProcessSearch: aString on: spotter [

	self pushQuery: (StSpotterQuery newSearch: aString on: spotter)
]

{ #category : 'initialization' }
StSpotterModel >> initialize [

	super initialize.
	
	scheduler := TKTWorkerPool new.
	scheduler poolMaxSize: 5.
	scheduler start.
	
	mutex := Mutex new
]

{ #category : 'testing' }
StSpotterModel >> isFree [ 

  ^ scheduler isFree
]

{ #category : 'private - queries' }
StSpotterModel >> processSearch: aString on: spotter [

	queryRequestTime := Time now.
	
	[ self class delayBeforeQuery wait. 
		((self class delayBeforeQuery + queryRequestTime) <= Time now)
			ifTrue: [ self doProcessSearch: aString on: spotter ] ] fork.	
]

{ #category : 'accessing' }
StSpotterModel >> processors [

	^ processors ifNil: [ processors := self defaultProcessors ]
]

{ #category : 'accessing' }
StSpotterModel >> processors: aCollection [

	processors := aCollection
]

{ #category : 'processing' }
StSpotterModel >> pushQuery: aQuery [

	self schedule: [
		mutex critical: [
			self deactivateQuery.
			aQuery processors: (self processors sorted: #order ascending).
			activeQuery := aQuery.
			self connectQuery: aQuery.
			aQuery process ] ]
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

{ #category : 'accessing - query' }
StSpotterModel >> startProcessingOn: spotter [

	self doProcessSearch: '' on: spotter. 

]

{ #category : 'processing' }
StSpotterModel >> stopProcessing [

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

{ #category : 'events' }
StSpotterModel >> whenQueryStartedDo: aBlock [

	queryStartedAction := aBlock
]
