"
I am a search in Spotter or in a page of Pulse: a text, the sources to ask, and the results they found.

`StSpotterModel` creates me and processes me in a worker. I ask each source concerned by the text, one after the other. The sources give me their results (`addCandidate:in:`) and their total (`onAmountChanged:in:`), and I pass them on to the window at once. When I end, the window receives `searchEnded:`.

I keep one collection of `StSpotterCandidate` for each source: `entries` answers the results source after source, even when the sources add them in turn.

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
		'candidatesBySource'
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

{ #category : 'adding' }
StSpotterSearch >> addCandidate: anEntry in: aSource [

	| candidate |
	candidate := StSpotterCandidate entry: anEntry source: aSource.
	(candidatesBySource at: aSource ifAbsentPut: [ OrderedCollection new ]) add: candidate.
	spotterPresenter updateResultList: candidate
]

{ #category : 'accessing' }
StSpotterSearch >> entries [
	"The results of the first source, then the ones of the following sources."

	^ candidatesBySource values asArray flatCollect: [ :candidates | candidates collect: [ :each | each entry ] as: Array ]
]

{ #category : 'initialization' }
StSpotterSearch >> findAll [
	"Search all the results, not only the first ones of each source."

	findsAll := true
]

{ #category : 'initialization' }
StSpotterSearch >> initialize [

	super initialize.
	candidatesBySource := OrderedDictionary new.
	finished := false.
	terminated := false.
	findsAll := false
]

{ #category : 'testing' }
StSpotterSearch >> isFinished [

	^ finished
]

{ #category : 'private - factory' }
StSpotterSearch >> newContext [

	^ StSpotterContext new
		  receiver: self;
		  text: self searchText;
		  search: self searchText;
		  yourself
]

{ #category : 'adding' }
StSpotterSearch >> onAmountChanged: anInteger in: aSource [

	anInteger > 0 ifTrue: [ spotterPresenter updateResultSource: aSource amount: anInteger ]
]

{ #category : 'processing' }
StSpotterSearch >> process [

	| context |
	spotterPresenter startNewProcess.

	finished := false.
	context := self newContext.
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
