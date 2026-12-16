"
A query (a search) for Spotter.
A query iterates all defined `relevantSources` to retrieve the `results`.
To produce a result, it takes the `searchText` and `process` it.
"
Class {
	#name : 'StSpotterQuery',
	#superclass : 'Object',
	#instVars : [
		'candidatesList',
		'candidateLinks',
		'searchText',
		'finished',
		'spotterPresenter',
		'sources'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instance creation' }
StSpotterQuery class >> new [

	self error: 'Use #newSearch:on:'
]

{ #category : 'instance creation' }
StSpotterQuery class >> newSearch: aString on: spotter [

	^ super new 
		spotter: spotter;
		searchText: aString;
		yourself
]

{ #category : 'accessing' }
StSpotterQuery >> announcer [

	^ self candidatesList announcer
]

{ #category : 'private' }
StSpotterQuery >> candidateAdded: ann [

	candidateLinks add: ann candidateLink.
	spotterPresenter updateResultList: ann candidateLink
	
]

{ #category : 'accessing' }
StSpotterQuery >> candidatesList [

	^ candidatesList
]

{ #category : 'initialization' }
StSpotterQuery >> initialize [

	super initialize.
	self initializeCandidatesList.
	finished := false.	
	candidateLinks := Set new
]

{ #category : 'initialization' }
StSpotterQuery >> initializeCandidatesList [

	candidatesList := StSpotterCandidatesList new.
	candidatesList announcer
		when: StSpotterCandidateAdded send: #candidateAdded: to: self;
		when: StSpotterQueryEnded send: #queryEnded: to: self
]

{ #category : 'testing' }
StSpotterQuery >> isFinished [

	^ finished
]

{ #category : 'accessing' }
StSpotterQuery >> links [

	^ candidateLinks
]

{ #category : 'private - factory' }
StSpotterQuery >> newContextFor: aStream text: aString [

	^ StSpotterContext new
		stream: aStream;
		text: aString;
		search: aString;
		yourself
]

{ #category : 'private - factory' }
StSpotterQuery >> newStreamFor: candidates [

	^ StSpotterStream new
		onAddedSelector: #addCandidate:in:;
		receiver: candidates;
		yourself
]

{ #category : 'processing' }
StSpotterQuery >> notifyEnded: aContext [

	self announcer announce: StSpotterQueryEnded new
]

{ #category : 'processing' }
StSpotterQuery >> process [

	| context |
	spotterPresenter startNewProcess.

	finished := false.
	context := self newContextFor: (self newStreamFor: candidatesList) text: self searchText.
	(self relevantSourcesFor: context query) do: [ :each | each filterInContext: context ].
	finished := true.
	self notifyEnded: context
]

{ #category : 'events' }
StSpotterQuery >> queryEnded: aStSpotterQueryEnded [ 

	spotterPresenter flushPendingUpdates
]

{ #category : 'private' }
StSpotterQuery >> relevantSourcesFor: aQuery [

	aQuery hasAnyCategory ifFalse: [ ^ self sources ].
	^ self sources select: [ :each | each isRelevantForQuery: aQuery ]
]

{ #category : 'accessing' }
StSpotterQuery >> results [

	^ self links collect: [ :each | each value ]
]

{ #category : 'accessing' }
StSpotterQuery >> searchText [

	^ searchText
]

{ #category : 'accessing' }
StSpotterQuery >> searchText: aString [

	searchText := aString
]

{ #category : 'accessing' }
StSpotterQuery >> sources [

	^ sources
]

{ #category : 'accessing' }
StSpotterQuery >> sources: aCollection [

	sources := aCollection
]

{ #category : 'accessing' }
StSpotterQuery >> spotter: aSpotterPresenter [

 spotterPresenter := aSpotterPresenter
]

{ #category : 'accessing' }
StSpotterQuery >> terminate [

	self sources do: [ :each | each stop ]
]
