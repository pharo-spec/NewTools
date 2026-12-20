Class {
	#name : 'StIteratorResultSetTest',
	#superclass : 'TestCase',
	#instVars : [
		'resultSet'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'running' }
StIteratorResultSetTest >> setUp [

	super setUp.
	resultSet := StIteratorResultSet on: (StCollectionIterator on: (1 to: 5))
]

{ #category : 'tests' }
StIteratorResultSetTest >> testFetchAllFindsAllTheElements [

	resultSet fetchAll.
	self assert: resultSet results asArray equals: #( 1 2 3 4 5 ).
	self deny: resultSet hasMoreElements
]

{ #category : 'tests' }
StIteratorResultSetTest >> testFirstAnswersOnlyWhatIsAsked [

	self assert: (resultSet first: 2) asArray equals: #( 1 2 ).
	self assert: resultSet hasMoreElements
]

{ #category : 'tests' }
StIteratorResultSetTest >> testFirstKeepsTheElementsAlreadyAnswered [

	resultSet first: 2.
	self assert: (resultSet first: 4) asArray equals: #( 1 2 3 4 )
]

{ #category : 'tests' }
StIteratorResultSetTest >> testFirstWithMoreThanTheElementsAnswersThemAll [

	self assert: (resultSet first: 10) asArray equals: #( 1 2 3 4 5 ).
	self deny: resultSet hasMoreElements
]
