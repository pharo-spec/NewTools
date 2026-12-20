Class {
	#name : 'StEntryTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StEntryTest >> testClassMatchesItsName [

	self assert: ((StClassEntry on: OrderedCollection) matchesFilter: 'orderedcoll')
]

{ #category : 'tests' }
StEntryTest >> testClassMatchesItsPackage [

	self assert: ((StClassEntry on: OrderedCollection) matchesFilter: OrderedCollection package name)
]

{ #category : 'tests' }
StEntryTest >> testEmptyFilterMatchesEverything [

	self assert: ((StClassEntry on: Point) matchesFilter: '')
]

{ #category : 'tests' }
StEntryTest >> testEntryMatchesItsKind [

	self assert: ((StMethodEntry on: Point >> #x) matchesFilter: 'method')
]

{ #category : 'tests' }
StEntryTest >> testEveryWordMustBeFound [

	self deny: ((StClassEntry on: Point) matchesFilter: 'point zzqq')
]

{ #category : 'tests' }
StEntryTest >> testMethodMatchesItsClassAndPackage [

	| entry |
	entry := StMethodEntry on: Point >> #x.
	self assert: (entry matchesFilter: 'Point').
	self assert: (entry matchesFilter: Point package name)
]

{ #category : 'tests' }
StEntryTest >> testWordsCanBeFoundInDifferentTerms [

	self assert: ((StClassEntry on: Point) matchesFilter: 'point ' , Point package name asLowercase)
]
