Class {
	#name : 'StEntryTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'private' }
StEntryTest >> pointPackageLabel [

	^ '[{1}]' format: { Point package name }
]

{ #category : 'tests' }
StEntryTest >> testClassMatchesItsName [

	self assert: ((StClassEntry on: OrderedCollection) matchesFilter: 'orderedcoll')
]

{ #category : 'tests' }
StEntryTest >> testClassMatchesItsPackage [

	self assert: ((StClassEntry on: OrderedCollection) matchesFilter: OrderedCollection package name)
]

{ #category : 'tests - context' }
StEntryTest >> testClassShowsItsPackage [

	self assert: (StClassEntry on: Point) contextLabel equals: self pointPackageLabel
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

{ #category : 'tests - context' }
StEntryTest >> testHistoryOfAClassShowsItsPackage [

	self assert: (StClassEntry on: Point) asHistoryEntry contextLabel equals: self pointPackageLabel
]

{ #category : 'tests - context' }
StEntryTest >> testHistoryOfAMethodShowsItsPackage [

	self assert: (StMethodEntry on: Point >> #x) asHistoryEntry contextLabel equals: self pointPackageLabel
]

{ #category : 'tests' }
StEntryTest >> testMethodMatchesItsClassAndPackage [

	| entry |
	entry := StMethodEntry on: Point >> #x.
	self assert: (entry matchesFilter: 'Point').
	self assert: (entry matchesFilter: Point package name)
]

{ #category : 'tests - context' }
StEntryTest >> testMethodShowsItsPackage [

	self assert: (StMethodEntry on: Point >> #x) contextLabel equals: self pointPackageLabel
]

{ #category : 'tests - context' }
StEntryTest >> testPackageShowsNoContext [

	self assert: (StPackageEntry on: Point package) contextLabel equals: ''
]

{ #category : 'tests' }
StEntryTest >> testWordsCanBeFoundInDifferentTerms [

	self assert: ((StClassEntry on: Point) matchesFilter: 'point ' , Point package name asLowercase)
]
