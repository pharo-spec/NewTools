Class {
	#name : 'StHistorySourceTest',
	#superclass : 'StAbstractSourceTest',
	#instVars : [
		'firstValue',
		'secondValue',
		'savedHistory'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'running' }
StHistorySourceTest >> setUp [

	super setUp.
	savedHistory := StSpotter history asArray.
	StSpotter resetHistory.
	firstValue := StClassEntry on: self class.
	secondValue := StClassEntry on: StWindowsSourceTest.
	StSpotter new historize: firstValue.
	StSpotter new historize: secondValue
]

{ #category : 'tests' }
StHistorySourceTest >> source [

	^ StHistorySource new
]

{ #category : 'running' }
StHistorySourceTest >> tearDown [

	StSpotter resetHistory.
	savedHistory reverseDo: [ :each | StSpotter historize: each ].
	super tearDown
]

{ #category : 'tests' }
StHistorySourceTest >> testEmptyQueryShowsResults [

	self runForText: ''.
	self assertResultsIncludes: self class.

]

{ #category : 'tests' }
StHistorySourceTest >> testLookingHistoryQueryShowsResults [

	self runForText: 'sthistory'.
	self assertResultsIncludes: self class.

]

{ #category : 'tests' }
StHistorySourceTest >> testLookingSubstringShowsResults [

	self runForText: 'windowssou'.
	self denyResultsIncludes: self class.
	self assertResultsIncludes: StWindowsSourceTest
]
