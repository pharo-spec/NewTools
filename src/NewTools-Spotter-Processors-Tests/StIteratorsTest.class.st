Class {
	#name : 'StIteratorsTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectedCollectionIsFiltered [

	| it |
	it := ((StCollectionIterator on: #(1 2 3)) 
		collect: [ :e | e * 2 ])
		select: [:e | e even].
	self assertCollection: (it next: 3) hasSameElements: #(2 4 6).

]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionIsFiltered [

	| it |

	it := (StCollectionIterator on: #(1 2 3)) select: [:e | e even].

	self assertCollection: (it next: 3) hasSameElements: #(2).

]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionReturnsTheCollection [

	| it |
	it := StCollectionIterator on: #(1 2 3).
	self assertCollection: (it next:3) hasSameElements: #(1 2 3)
]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionReturnsTheFirstValue [

	| it |

	it := StCollectionIterator on: #(1 2 3).
	self assert: (it next) equals: 1
]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionReturnsTheFirstValueAndSecondValue [

	| it |

	it := StCollectionIterator on: #(1 2 3).
	self assert: (it next) equals: 1.
	self assert: (it next) equals: 2	
]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionWithCollectReturnsCorrectFirstValue [

	| it |
	it := (StCollectionIterator on: #(1 2 3)) collect: [:e | e * 3].
	self assert: (it next) equals: 3.

]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionWithCollectReturnsCorrectValues [

	| it |
	it := (StCollectionIterator on: #(1 2 3)) collect: [:e | e * 3].
	self assertCollection: (it next: 3) hasSameElements: #(3 6 9).

]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionWithTwoCollectReturnsCorrectFirstValue [

	| it |
	it := ((StCollectionIterator on: #(1 2 3)) collect: [:e | e * 3]) collect: [:e | e * 2].
	self assert: it next equals: 6.

]

{ #category : 'tests' }
StIteratorsTest >> testIteratorOnACollectionWithTwoCollectReturnsCorrectValues [
	| it |
	
	it := ((StCollectionIterator on: #(1 2 3)) collect: [:e | e * 3]) collect: [:e | e * 2].
	self assertCollection: (it next: 3) hasSameElements: #(6 12 18).

]

{ #category : 'tests' }
StIteratorsTest >> testNonDuplicatesRemoveDuplicates [

	| it |
	
	it := (StCollectionIterator on: #(1 1)) asWithoutDuplicates.
	self assert: (it next:1) equals: #(1) asOrderedCollection
]

{ #category : 'tests' }
StIteratorsTest >> testNonDuplicatesRemoveDuplicatesResetReturnsWithoutDuplicates [

	| it |
	
	it := (StCollectionIterator on: #(1 1 2 2 3 3)) asWithoutDuplicates.
	self assert: (it next:3) equals: #(1 2 3) asOrderedCollection.
	
	it reset. 
	
	self assert: (it next:3) equals: #(1 2 3) asOrderedCollection 
]

{ #category : 'tests' }
StIteratorsTest >> testNonDuplicatesRemoveDuplicatesWithThree [
	| it |
	
	it := (StCollectionIterator on: #(1 1 2 2 3 3)) asWithoutDuplicates.
	self assert: (it next:3) equals: #(1 2 3) asOrderedCollection 
]

{ #category : 'tests' }
StIteratorsTest >> testSubstringFilterDoesNotFetchTwiceIfTheFilterIsARefinementOfPreviousText [

	| it |
	it := (StGeneratorBlockIterator on: [ :x | x value: '1bbb'; value:'11bbb1'; error ]) substringFilter: 'b'.
	it next.
	it substringFilter: 'bb'.
	
	self assert: it next equals: '1bbb'
]

{ #category : 'tests' }
StIteratorsTest >> testSubstringFilterReturnsValidResults [

	| it |
	it := (StCollectionIterator on: { 'xxxaaa'. 'xxxbbb'. 'xxxccc' }) substringFilter: 'b'.
	self assert: it next equals: 'xxxbbb'
]

{ #category : 'tests' }
StIteratorsTest >> testSubstringFilterReturnsValidResultsWithTheSameFilter [
	| it |

	it := (StCollectionIterator on: { 'aaa'. 'xxxbbb'. 'ccc' }) substringFilter: 'b'.
	it substringFilter: 'b'.
	
	self assert: it next equals: 'xxxbbb'
]
