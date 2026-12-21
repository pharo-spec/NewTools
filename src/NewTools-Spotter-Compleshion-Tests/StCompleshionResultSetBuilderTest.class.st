Class {
	#name : 'StCompleshionResultSetBuilderTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Compleshion-Tests',
	#package : 'NewTools-Spotter-Compleshion-Tests'
}

{ #category : 'private' }
StCompleshionResultSetBuilderTest >> namesFor: aString [

	^ ((self resultsFor: aString) next: 20) collect: [ :each | each content name asString ]
]

{ #category : 'private' }
StCompleshionResultSetBuilderTest >> resultsFor: aString [

	^ StSourceResults on: (StCompleshionResultSetBuilder new
		   text: aString;
		   build)
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testExactNameComesFirst [

	self assert: (self namesFor: 'Collection') first equals: 'Collection'
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testFindClassFromItsWordsInAnyOrder [

	self assert: ((self namesFor: 'Store Disk') includes: 'DiskStore')
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testFindMistypedClass [

	self assert: (self namesFor: 'OrderdCollection') first equals: 'OrderedCollection'
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testNamesBeginningWithTheTextAreSorted [

	| set |
	set := StCompleshionResultSet fetcher: (CoCollectionFetcher onCollection:
		        (#( 'Bags' 'bagging' 'BagTest' 'Bag' ) collect: [ :each | CoGlobalEntry contents: each node: nil ])).
	set filter: (CoCaseInsensitiveBeginsWithFilter filterString: 'Bag').
	self assert: ((set first: 10) collect: [ :each | each contents ] as: Array) equals: #( 'Bag' 'BagTest' 'Bags' 'bagging' )
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testNamesFetcherReadsOnlyWhatIsAsked [

	| fetcher read |
	read := 0.
	fetcher := StCompleshionNamesFetcher
		           names: [
			           Generator on: [ :generator |
				           1 to: 1000 do: [ :each |
					           read := read + 1.
					           generator yield: 'SmallBag' , each printString ] ] ]
		           entryClass: CoGlobalEntry
		           filter: (StCompleshionWordsFilter text: 'Bag').
	self assert: (fetcher next: 20) size equals: 20.
	self assert: read < 30
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testNamesWithTheCaseOfTheTextComeFirst [
	"ValueHolder also begins with value."

	self assert: ((self resultsFor: 'value') next: 1) first content selector equals: #value
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testNoEntryIsAnsweredTwice [

	| contents |
	contents := ((self resultsFor: 'OrderdCollection') next: 1000) collect: [ :each | each content ].
	self assert: contents asSet size equals: contents size
]

{ #category : 'tests' }
StCompleshionResultSetBuilderTest >> testUnknownNameHasNoResult [

	self assert: (self resultsFor: 'zzqqxxyy') atEnd
]
