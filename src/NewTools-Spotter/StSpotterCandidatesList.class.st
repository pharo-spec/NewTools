"
I keep the results of a `StSpotterSearch`, one collection of `StSpotterCandidate` for each source. `entries` answers them source after source, even when the sources add their results in turn.

The sources fill me (`addCandidate:in:`, `onAmountChanged:in:`), and I announce it to the search and to its model.
"
Class {
	#name : 'StSpotterCandidatesList',
	#superclass : 'Object',
	#instVars : [
		'announcer',
		'candidatesBySource'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'adding' }
StSpotterCandidatesList >> addCandidate: anEntry in: aSource [

	| candidate |
	candidate := StSpotterCandidate entry: anEntry source: aSource.
	(candidatesBySource at: aSource ifAbsentPut: [ OrderedCollection new ]) add: candidate.
	self announcer announce: (StSpotterCandidateAdded new
			 candidate: candidate;
			 category: aSource;
			 yourself)
]

{ #category : 'accessing' }
StSpotterCandidatesList >> announcer [
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : 'accessing' }
StSpotterCandidatesList >> entries [
	"The results of the first source, then the ones of the following sources."

	^ candidatesBySource values asArray flatCollect: [ :candidates | candidates collect: [ :each | each entry ] as: Array ]
]

{ #category : 'initialization' }
StSpotterCandidatesList >> initialize [

	super initialize.
	candidatesBySource := OrderedDictionary new
]

{ #category : 'testing' }
StSpotterCandidatesList >> isEmpty [

	^ candidatesBySource isEmpty
]

{ #category : 'stream handling' }
StSpotterCandidatesList >> onAmountChanged: anInteger in: aSource [
	"Amount must be non-negative"
	"If amount is not positive there is no need to do anything"
	
	anInteger <= 0 ifTrue: [ ^ self ].
	self announcer announce: (StSpotterCandidatesAmountChanged new 
		amount: anInteger; 
		category: aSource; 
		yourself)
]
