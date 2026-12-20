Class {
	#name : 'StMockCandidatesList',
	#superclass : 'Object',
	#instVars : [
		'results',
		'totalResults'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'initialization' }
StMockCandidatesList >> initialize [ 
	
	super initialize.
	results := OrderedCollection new
]

{ #category : 'accessing' }
StMockCandidatesList >> results [
	^ results
]

{ #category : 'spotter' }
StMockCandidatesList >> searchEnded: aSearch [

	
]

{ #category : 'spotter' }
StMockCandidatesList >> startNewProcess [

	
]

{ #category : 'accessing' }
StMockCandidatesList >> totalResults [

	^ totalResults
]

{ #category : 'spotter' }
StMockCandidatesList >> updateResultList: aCandidate [

	results add: aCandidate entry
]

{ #category : 'spotter' }
StMockCandidatesList >> updateResultSource: aSource amount: anInteger [

	totalResults := anInteger
]
