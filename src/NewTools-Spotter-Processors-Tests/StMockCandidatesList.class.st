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

{ #category : 'adding' }
StMockCandidatesList >> addAllCandidates: aCollection in: aSource [

	results removeAll.
	results addAll: aCollection
]

{ #category : 'adding' }
StMockCandidatesList >> addCandidate: anEntry in: aSource [

	results add: anEntry 
	
	
]

{ #category : 'adding' }
StMockCandidatesList >> addObject: anObject inSource: aSource [

	results add: anObject
]

{ #category : 'adding' }
StMockCandidatesList >> addObjects: aCollection inSource: aSource [

	results addAll: aCollection
]

{ #category : 'initialization' }
StMockCandidatesList >> initialize [ 
	
	super initialize.
	results := OrderedCollection new
]

{ #category : 'adding' }
StMockCandidatesList >> onAmountChanged: aQuantity in: source [

	totalResults := aQuantity
]

{ #category : 'accessing' }
StMockCandidatesList >> reset [
	
	results removeAll.
	totalResults := 0.
]

{ #category : 'accessing' }
StMockCandidatesList >> results [
	^ results
]
