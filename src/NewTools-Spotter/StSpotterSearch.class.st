"
I am a search in Spotter or in a page of Pulse: a text, the sources to ask, and the results they found.

`StSpotterModel` creates me and processes me in a worker. I ask each source concerned by the text for its results (`StSpotterSource>>resultSetFor:`), one after the other, and I keep them: the sources hold nothing about me. I pass the results on to the window at once (`updateResultList:`), and the total of a source when it has no more (`updateResultSource:amount:`). When I end, the window receives `searchEnded:`.

`addNextEntriesOf:` continues where I stopped, for any source.

I keep one collection of `StSpotterCandidate` for each source: `entries` answers the results source after source, even when their pages come in turn. A result already shown does not move, and is shown once.

A search is used once: another text is another search. `terminate` interrupts me.
"
Class {
	#name : 'StSpotterSearch',
	#superclass : 'Object',
	#instVars : [
		'searchText',
		'finished',
		'spotterPresenter',
		'sources',
		'terminated',
		'findsAll',
		'candidatesBySource',
		'query',
		'resultSets'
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

{ #category : 'private' }
StSpotterSearch >> addAllEntriesOf: aSource [
	"Page by page, so that terminate can interrupt me."

	| resultSet |
	resultSet := resultSets at: aSource.
	[ terminated not and: [ resultSet hasMoreElements ] ] whileTrue: [ self addNext: self fullSearchPageSize entriesOf: aSource ]
]

{ #category : 'adding' }
StSpotterSearch >> addCandidate: anEntry in: aSource [

	| candidate |
	candidate := StSpotterCandidate entry: anEntry source: aSource.
	(candidatesBySource at: aSource ifAbsentPut: [ OrderedCollection new ]) add: candidate.
	spotterPresenter updateResultList: candidate
]

{ #category : 'private' }
StSpotterSearch >> addNext: anInteger entriesOf: aSource [
	"A result set may put a new result before others already shown: keep only the ones not shown yet, so that nothing moves.
	Let the other processes run before each result, so that a search can be interrupted."

	| resultSet shown |
	resultSet := resultSets at: aSource.
	shown := IdentitySet withAll: (self entriesOf: aSource).
	(resultSet first: shown size + anInteger) do: [ :each |
		(shown includes: each) ifFalse: [
			Processor yield.
			terminated ifTrue: [ ^ self ].
			self addCandidate: each in: aSource ] ].
	resultSet hasMoreElements ifFalse: [ self onAmountChanged: (self entriesOf: aSource) size in: aSource ]
]

{ #category : 'adding' }
StSpotterSearch >> addNextEntriesOf: aSource [
	"Show the following results of aSource: none when it has no more, or when the text does not concern it."

	resultSets at: aSource ifPresent: [ :resultSet | self addNext: aSource maxResults entriesOf: aSource ]
]

{ #category : 'accessing' }
StSpotterSearch >> entries [
	"The results of the first source, then the ones of the following sources."

	^ candidatesBySource keys asArray flatCollect: [ :each | self entriesOf: each ]
]

{ #category : 'accessing' }
StSpotterSearch >> entriesOf: aSource [

	^ (candidatesBySource at: aSource ifAbsent: [ #(  ) ]) collect: [ :each | each entry ] as: Array
]

{ #category : 'initialization' }
StSpotterSearch >> findAll [
	"Search all the results, not only the first ones of each source."

	findsAll := true
]

{ #category : 'private' }
StSpotterSearch >> fullSearchPageSize [
	"Larger than a page of the window: looking for the new results in each page has a cost."

	^ 200
]

{ #category : 'initialization' }
StSpotterSearch >> initialize [

	super initialize.
	candidatesBySource := OrderedDictionary new.
	resultSets := IdentityDictionary new.
	finished := false.
	terminated := false.
	findsAll := false
]

{ #category : 'testing' }
StSpotterSearch >> isFinished [

	^ finished
]

{ #category : 'adding' }
StSpotterSearch >> onAmountChanged: anInteger in: aSource [

	anInteger > 0 ifTrue: [ spotterPresenter updateResultSource: aSource amount: anInteger ]
]

{ #category : 'processing' }
StSpotterSearch >> process [

	spotterPresenter startNewProcess.
	finished := false.
	self relevantSources do: [ :each |
		terminated ifFalse: [
			resultSets at: each put: (each resultSetFor: self query).
			self addNextEntriesOf: each.
			findsAll ifTrue: [ self addAllEntriesOf: each ] ] ].
	finished := true.
	spotterPresenter searchEnded: self
]

{ #category : 'accessing' }
StSpotterSearch >> query [
	"What the user typed: the text and the selected categories."

	^ query ifNil: [ query := StQuery from: searchText ]
]

{ #category : 'private' }
StSpotterSearch >> relevantSources [

	^ self sources select: [ :each | each isRelevantForQuery: self query ]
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

	terminated := true
]
