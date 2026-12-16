"
I run the searches of a window, or of a page of it, with my `sources`: all the enabled ones by default (Spotter), or given ones (`sources:`, a page of Pulse).

`processSearch:on:` is the entry point: it waits for a pause in the typing, then `processSearchNow:on:` runs a `StSpotterSearch` in a worker. `processFullSearchNow:on:` searches all the results instead of the first ones. Only one search is active: starting another one interrupts it.

The window must understand `startNewProcess`, `updateResultList:` (one result was found) and `searchEnded:`.
`stopProcessing` must be sent when the window closes.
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

{ #category : 'processing' }
StSpotterModel >> activateSearch: aSearch [
	"Interrupt the current search. From now on, aSearch is the one the user waits for."

	self deactivateSearch.
	aSearch sources: (self sources sorted: #order ascending).
	self connectSearch: aSearch.
	activeSearch := aSearch
]

{ #category : 'accessing' }
StSpotterModel >> activeSearch [

	^ activeSearch
]

{ #category : 'processing' }
StSpotterModel >> addNextEntriesOf: aSource thenDo: aBlock [

	self addNextEntriesOfAll: { aSource } thenDo: aBlock
]

{ #category : 'processing' }
StSpotterModel >> addNextEntriesOfAll: someSources thenDo: aBlock [
	"Continue the search of someSources, unless another search replaced the one the user is looking at."

	| search |
	search := activeSearch ifNil: [ ^ self ].
	search isFinished ifFalse: [ ^ self ].
	self schedule: [
		mutex critical: [
			search == activeSearch ifTrue: [
				someSources do: [ :each | each addNextEntries ].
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
StSpotterModel >> processFullSearchNow: aString on: aPresenter [
	"Search all the results, instead of the first ones."

	self startSearch: ((StSpotterSearch newSearch: aString on: aPresenter)
			 findAll;
			 yourself)
]

{ #category : 'private - queries' }
StSpotterModel >> processSearch: aString on: aSpotter [
	"Each letter typed comes here: search when the typing pauses."

	searchDelay afterPauseDo: [ self processSearchNow: aString on: aSpotter ]
]

{ #category : 'processing' }
StSpotterModel >> processSearchNow: aString on: aPresenter [

	self startSearch: (StSpotterSearch newSearch: aString on: aPresenter)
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
StSpotterModel >> startSearch: aSearch [

	searchDelay cancel.
	self activateSearch: aSearch.
	self schedule: [ mutex critical: [ aSearch == activeSearch ifTrue: [ aSearch process ] ] ]
]

{ #category : 'processing' }
StSpotterModel >> stopProcessing [

	self stopSearch.
	scheduler stop
]

{ #category : 'processing' }
StSpotterModel >> stopSearch [
	"The model can search again afterwards."

	searchDelay cancel.
	self deactivateSearch
]

{ #category : 'events' }
StSpotterModel >> whenAmountChangedDo: aBlock [

	amountChangedAction := aBlock
]
