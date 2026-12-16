"
A model to process searches (to be used with StSpotter).
The main method is `StSpotterModel>>processSearch:on:` (is the entry point to any search).

To process searches the spotter model will use a worker pool to schedule a `StSpotterSearch`, which is the actual responsible of processing it.
"
Class {
	#name : 'StSpotterModel',
	#superclass : 'Object',
	#instVars : [
		'amountChangedAction',
		'mutex',
		'scheduler',
		'searchDelay',
		'sources',
		'activeSearch'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterModel >> activeSearch [

	^ activeSearch
]

{ #category : 'processing' }
StSpotterModel >> addNextEntriesOf: aSource thenDo: aBlock [
	"Continue the search of aSource, unless another search replaced the one the user is looking at."

	| search |
	search := activeSearch ifNil: [ ^ self ].
	self schedule: [
		mutex critical: [
			(search == activeSearch and: [ search isFinished ]) ifTrue: [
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

{ #category : 'processing' }
StSpotterModel >> connectSearch: aSearch [

	aSearch announcer when: StSpotterCandidatesAmountChanged send: #announceAmountChanged: to: self
]

{ #category : 'processing' }
StSpotterModel >> deactivateSearch [
	"Stop the current search, and ignore what it still announces."

	activeSearch ifNil: [ ^ self ].
	activeSearch terminate.
	activeSearch announcer unsubscribe: self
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

	^ activeSearch isNil or: [ activeSearch isFinished ]
]

{ #category : 'processing' }
StSpotterModel >> processSearch: aSearch [

	self deactivateSearch.
	aSearch sources: (self sources sorted: #order ascending).
	activeSearch := aSearch.
	self connectSearch: aSearch.
	aSearch process
]

{ #category : 'private - queries' }
StSpotterModel >> processSearch: aString on: aSpotter [
	"Each letter typed comes here: search when the typing pauses."

	searchDelay afterPauseDo: [ self processSearchNow: aString on: aSpotter ]
]

{ #category : 'private - queries' }
StSpotterModel >> processSearchNow: aString on: aSpotter [

	| search |
	searchDelay cancel.
	search := StSpotterSearch newSearch: aString on: aSpotter.
	self schedule: [ mutex critical: [ self processSearch: search ] ]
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
	self deactivateSearch.
	scheduler stop
]

{ #category : 'events' }
StSpotterModel >> whenAmountChangedDo: aBlock [

	amountChangedAction := aBlock
]
