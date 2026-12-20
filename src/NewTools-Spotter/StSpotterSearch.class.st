"
I am a search in Spotter or in a page of Pulse: a text, the sources to ask, and the results they found.

`StSpotterModel` creates me and processes me in a worker. I ask each source concerned by the text for its results (`StSpotterSource>>resultSetFor:`), one after the other, and I keep them in a `StSourceResults` for each source: the sources hold nothing about me. I pass the results on to the window at once (`updateResultList:`), and the total of a source when it has no more (`updateResultSource:amount:`). When I end, the window receives `searchEnded:`.

`addNextEntriesOf:` continues where I stopped, for any source.

`entries` answers the results source after source, even when their pages come in turn. A result already shown does not move, and is shown once.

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
		'query',
		'resultsBySource'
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

	| results |
	results := resultsBySource at: aSource.
	[ terminated or: [ results atEnd ] ] whileFalse: [ self addNext: self fullSearchPageSize entriesOf: aSource ]
]

{ #category : 'private' }
StSpotterSearch >> addNext: anInteger entriesOf: aSource [
	"Let the other processes run before each result, so that a search can be interrupted."

	| results |
	results := resultsBySource at: aSource.
	(results next: anInteger) do: [ :each |
		Processor yield.
		terminated ifTrue: [ ^ self ].
		spotterPresenter updateResultList: (StSpotterCandidate entry: each source: aSource) ].
	(results atEnd and: [ results entries isNotEmpty ]) ifTrue: [
		spotterPresenter updateResultSource: aSource amount: results entries size ]
]

{ #category : 'adding' }
StSpotterSearch >> addNextEntriesOf: aSource [
	"Show the following results of aSource: none when it has no more, or when the text does not concern it."

	(resultsBySource includesKey: aSource) ifTrue: [ self addNext: aSource maxResults entriesOf: aSource ]
]

{ #category : 'accessing' }
StSpotterSearch >> entries [
	"The results of the first source, then the ones of the following sources."

	^ resultsBySource values asArray flatCollect: [ :each | each entries ]
]

{ #category : 'initialization' }
StSpotterSearch >> findAll [
	"Search all the results, not only the first ones of each source."

	findsAll := true
]

{ #category : 'private' }
StSpotterSearch >> fullSearchPageSize [

	^ 200
]

{ #category : 'initialization' }
StSpotterSearch >> initialize [

	super initialize.
	resultsBySource := OrderedDictionary new.
	finished := false.
	terminated := false.
	findsAll := false
]

{ #category : 'testing' }
StSpotterSearch >> isFinished [

	^ finished
]

{ #category : 'processing' }
StSpotterSearch >> process [

	spotterPresenter startNewProcess.
	finished := false.
	self relevantSources do: [ :each |
		terminated ifFalse: [
			resultsBySource at: each put: (StSourceResults on: (each resultSetFor: self query)).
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
