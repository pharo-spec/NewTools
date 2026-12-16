Class {
	#name : 'StAbstractSourceTest',
	#superclass : 'TestCase',
	#instVars : [
		'text',
		'candidates',
		'context',
		'stream',
		'source'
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

{ #category : 'testing' }
StAbstractSourceTest >> rerunWithText: aText [ 
	
	text := aText.
	context search: aText.
	context text: aText.
	candidates reset.
	source filterInContext: context
]

{ #category : 'tests' }
StAbstractSourceTest >> runForText: aText [

	candidates := StMockCandidatesList new.
	text := aText.
	stream := StMockSpotterStream new
		receiver: candidates;
		yourself.

	context:= StSpotterContext new 
		stream: stream;
		text: text;
		search: text;
		yourself.

	source := self source.
			
	source filterInContext: context.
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
