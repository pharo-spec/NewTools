Class {
	#name : 'StSendersSourceTest',
	#superclass : 'StAbstractSourceTest',
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'accessing' }
StSendersSourceTest >> source [

	^ StSendersSource new
]

{ #category : 'tests' }
StSendersSourceTest >> testFindAllWithoutTheCategoryGivesNoSender [

	self runAllForText: 'asOrderedCollection'.
	self assertQuantityOfResults: 0
]

{ #category : 'tests' }
StSendersSourceTest >> testFindSendersInTheirCategory [

	self runAllForText: '#Senders runAllForText:'.
	self assertResultsIncludes: self class >> #testFindSendersInTheirCategory
]

{ #category : 'tests' }
StSendersSourceTest >> testNextEntriesFollowTheFirstOnes [

	| first |
	self runForText: '#s printOn:'.
	self assertQuantityOfResults: source maxResults.
	first := candidates results copy.
	search addNextEntriesOf: source.
	self assertQuantityOfResults: source maxResults * 2.
	self assertCollection: (candidates results first: source maxResults) equals: first
]

{ #category : 'tests' }
StSendersSourceTest >> testSearchingInvalidTextInTheirCategoryFindsNothing [

	self runForText: '#Senders assdsadasdsada'.
	self assertQuantityOfResults: 0
]
