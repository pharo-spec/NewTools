Class {
	#name : 'StAbstractSourceTest',
	#superclass : 'TestCase',
	#instVars : [
		'candidates',
		'source',
		'search'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'testing' }
StAbstractSourceTest class >> isAbstract [ 

	^ self == StAbstractSourceTest
]

{ #category : 'asserting' }
StAbstractSourceTest >> assertQuantityOfResults: anInteger [ 
	
	self assert: candidates results size equals: anInteger
]

{ #category : 'asserting' }
StAbstractSourceTest >> assertResultsIncludes: anElement [ 
	
	self assert: ((candidates results collect: [:each | each content]) includes: anElement)
]

{ #category : 'asserting' }
StAbstractSourceTest >> denyResultsIncludes: anElement [ 

	self deny: ((candidates results collect: [:each | each content]) includes: anElement )
]

{ #category : 'running' }
StAbstractSourceTest >> newSearch: aString [

	candidates := StMockCandidatesList new.
	^ (StSpotterSearch newSearch: aString on: candidates)
		  sources: { source };
		  yourself
]

{ #category : 'running' }
StAbstractSourceTest >> rerunWithText: aString [
	"Search again with the same source, as a window does when its text changes."

	search := self newSearch: aString.
	search process
]

{ #category : 'running' }
StAbstractSourceTest >> runAllForText: aString [
	"Search all the results, as Find all does."

	source := self source.
	search := self newSearch: aString.
	search
		findAll;
		process
]

{ #category : 'running' }
StAbstractSourceTest >> runForText: aString [

	source := self source.
	self rerunWithText: aString
]

{ #category : 'tests' }
StAbstractSourceTest >> source [

	^ self subclassResponsibility 
]

{ #category : 'tests' }
StAbstractSourceTest >> testSearchingInvalidTextDoesNotReturnResult [

	self runForText: 'assdsadasdsada'.
	self assert: candidates results isEmpty
]
