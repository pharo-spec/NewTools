Class {
	#name : 'StSpotterResultSetTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'tests' }
StSpotterResultSetTest >> testEmptyTextKeepsEverything [

	self assert: ((StSpotterResultSet on: #( 'Bag' 'Set' )) first: 10) asArray equals: #( 'Bag' 'Set' )
]

{ #category : 'tests' }
StSpotterResultSetTest >> testKeepsTheElementsContainingTheText [
	"Anywhere, whatever the case, and in the same order."

	| resultSet |
	resultSet := StSpotterResultSet on: #( 'WeakSet' 'Bag' 'Settings' 'asset' ) matching: 'set'.
	self assert: (resultSet first: 10) asArray equals: #( 'WeakSet' 'Settings' 'asset' ).
	self deny: resultSet hasMoreElements
]

{ #category : 'tests' }
StSpotterResultSetTest >> testWithoutConverterAResultIsItsOwnEntry [

	self assertCollection: ((StSpotterResultSet on: #( 'Bag' )) entriesFor: 'Bag') hasSameElements: #( 'Bag' )
]
