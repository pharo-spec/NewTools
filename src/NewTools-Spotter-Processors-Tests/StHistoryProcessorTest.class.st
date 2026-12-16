Class {
	#name : 'StHistoryProcessorTest',
	#superclass : 'StAbstractProcessorTest',
	#instVars : [
		'firstValue',
		'secondValue',
		'savedHistory'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'tests' }
StHistoryProcessorTest >> processor [

	^ StHistoryProcessor new
]

{ #category : 'running' }
StHistoryProcessorTest >> setUp [

	super setUp.
	savedHistory := StSpotter history asArray.
	StSpotter resetHistory.
	firstValue := StClassEntry on: self class.
	secondValue := StClassEntry on: StWindowsProcessorTest.
	StSpotter new historize: firstValue.
	StSpotter new historize: secondValue
]

{ #category : 'running' }
StHistoryProcessorTest >> tearDown [

	StSpotter resetHistory.
	savedHistory reverseDo: [ :each | StSpotter historize: each ].
	super tearDown
]

{ #category : 'tests' }
StHistoryProcessorTest >> testEmptyQueryShowsResults [

	self runForText: ''.
	self assertResultsIncludes: self class.

]

{ #category : 'tests' }
StHistoryProcessorTest >> testLookingHistoryQueryShowsResults [

	self runForText: 'sthistory'.
	self assertResultsIncludes: self class.

]

{ #category : 'tests' }
StHistoryProcessorTest >> testLookingSubstringShowsResults [

	self runForText: 'windowspro'.
	self denyResultsIncludes: self class.
	self assertResultsIncludes: StWindowsProcessorTest
]
