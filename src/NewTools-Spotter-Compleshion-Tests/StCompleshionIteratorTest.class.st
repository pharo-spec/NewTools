Class {
	#name : 'StCompleshionIteratorTest',
	#superclass : 'TestCase',
	#instVars : [
		'source'
	],
	#category : 'NewTools-Spotter-Compleshion-Tests',
	#package : 'NewTools-Spotter-Compleshion-Tests'
}

{ #category : 'helpers' }
StCompleshionIteratorTest >> namesFor: aString [

	source filteringText: aString.
	^ source nextEntries collect: [ :each | each content name asString ]
]

{ #category : 'running' }
StCompleshionIteratorTest >> setUp [

	super setUp.
	source := StCompleshionIterator new
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testExactNameComesFirst [

	self assert: (self namesFor: 'Collection') first equals: 'Collection'
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testFindClassFromItsWordsInAnyOrder [

	self assert: ((self namesFor: 'Store Disk') includes: 'DiskStore')
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testFindMistypedClass [

	self assert: (self namesFor: 'OrderdCollection') first equals: 'OrderedCollection'
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testFirstPageDoesNotStartTheFollowingFetchers [

	| started fetcher |
	started := false.
	fetcher := CoFetcherSequence new.
	fetcher add: (StCompleshionNamesFetcher
		 names: [ #( 'Bag' 'BagTest' 'Bags' ) ]
		 entryClass: CoGlobalEntry
		 filter: (StCompleshionWordsFilter filterString: 'Bag')).
	fetcher add: (StCompleshionNamesFetcher
		 names: [
			 started := true.
			 #( 'Bag' ) ]
		 entryClass: CoGlobalEntry
		 filter: (StCompleshionWordsFilter filterString: 'Bag')).
	self assert: (fetcher next: 2) size equals: 2.
	self deny: started
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testNamesWithTheCaseOfTheTextComeFirst [
	"ValueHolder also begins with value."

	source filteringText: 'value'.

	self assert: source nextEntries first content selector equals: #value
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testNextEntriesAnswersAPage [

	source filteringText: 'test'.
	self assert: source nextEntries size equals: StCompleshionIterator pageSize
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testNextEntriesIsEmptyAtTheEnd [

	source filteringText: 'zzqqxxyy'.
	self assertEmpty: source nextEntries.
	self assertEmpty: source nextEntries
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testNextEntriesResumesWhereItStopped [

	| pages expected |
	source filteringText: 'printOn'.
	pages := source nextEntries asArray , source nextEntries asArray.
	source filteringText: 'printOn'.
	expected := source next: StCompleshionIterator pageSize * 2.
	self assertCollection: (pages collect: [ :each | each content ]) equals: (expected asArray collect: [ :each | each content ])
]

{ #category : 'tests' }
StCompleshionIteratorTest >> testNoEntryIsAnsweredTwice [

	| contents |
	source filteringText: 'OrderdCollection'.
	contents := OrderedCollection new.
	[ source atEnd ] whileFalse: [ contents add: source next content ].
	self assert: contents asSet size equals: contents size
]
