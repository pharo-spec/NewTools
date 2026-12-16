"
A search in Spotter.
A search iterates all defined `relevantSources` to retrieve the `results`.
To produce a result, it takes the `searchText` and `process` it.
"
Class {
	#name : 'StSpotterSearch',
	#superclass : 'Object',
	#instVars : [
		'candidatesList',
		'candidateLinks',
		'searchText',
		'finished',
		'spotterPresenter',
		'sources',
		'terminated',
		'findsAll'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instance creation' }
StSpotterSearch class >> new [

	self error: 'Use #newSearch:on:'
]

{ #category : 'instance creation' }
StSpotterSearch class >> newSearch: aString on: spotter [

	^ super new 
		spotter: spotter;
		searchText: aString;
		yourself
]

{ #category : 'accessing' }
StSpotterSearch >> announcer [

	^ self candidatesList announcer
]

{ #category : 'private' }
StSpotterSearch >> candidateAdded: ann [

	candidateLinks add: ann candidateLink.
	spotterPresenter updateResultList: ann candidateLink
	
]

{ #category : 'accessing' }
StSpotterSearch >> candidatesList [

	^ candidatesList
]

{ #category : 'initialization' }
StSpotterSearch >> findAll [
	"Search all the results, not only the first ones of each source."

	findsAll := true
]

{ #category : 'initialization' }
StSpotterSearch >> initialize [

	super initialize.
	self initializeCandidatesList.
	finished := false.
	terminated := false.
	findsAll := false.
	candidateLinks := Set new
]

{ #category : 'initialization' }
StSpotterSearch >> initializeCandidatesList [

	candidatesList := StSpotterCandidatesList new.
	candidatesList announcer when: StSpotterCandidateAdded send: #candidateAdded: to: self
]

{ #category : 'testing' }
StSpotterSearch >> isFinished [

	^ finished
]

{ #category : 'accessing' }
StSpotterSearch >> links [

	^ candidateLinks
]

{ #category : 'private - factory' }
StSpotterSearch >> newContextFor: aCandidatesList text: aString [

	^ StSpotterContext new
		candidates: aCandidatesList;
		text: aString;
		search: aString;
		yourself
]

{ #category : 'processing' }
StSpotterSearch >> process [

	| context |
	spotterPresenter startNewProcess.

	finished := false.
	context := self newContextFor: candidatesList text: self searchText.
	(self relevantSourcesFor: context query) do: [ :each |
		terminated ifFalse: [
			findsAll
				ifTrue: [ each filterAllInContext: context ]
				ifFalse: [ each filterInContext: context ] ] ].
	finished := true.
	spotterPresenter searchEnded: self
]

{ #category : 'private' }
StSpotterSearch >> relevantSourcesFor: aQuery [

	aQuery hasAnyCategory ifFalse: [ ^ self sources ].
	^ self sources select: [ :each | each isRelevantForQuery: aQuery ]
]

{ #category : 'accessing' }
StSpotterSearch >> results [

	^ self links collect: [ :each | each value ]
]

{ #category : 'accessing' }
StSpotterSearch >> searchText [

	^ searchText
]

{ #category : 'accessing' }
StSpotterSearch >> searchText: aString [

	searchText := aString
]

{ #category : 'accessing' }
StSpotterSearch >> sources [

	^ sources
]

{ #category : 'accessing' }
StSpotterSearch >> sources: aCollection [

	sources := aCollection
]

{ #category : 'accessing' }
StSpotterSearch >> spotter: aSpotterPresenter [

 spotterPresenter := aSpotterPresenter
]

{ #category : 'processing' }
StSpotterSearch >> terminate [

	terminated := true.
	self sources do: [ :each | each stop ]
]
