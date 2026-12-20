"
I test what `StCompleshionSource` finds and in which order. setUp enables typo tolerance and turns off the abbreviations of the code editor, to check that Spotter does not depend on them.
"
Class {
	#name : 'StCompleshionSourceTest',
	#superclass : 'StAbstractSourceTest',
	#instVars : [
		'toleranceRate',
		'editorAbbreviations'
	],
	#category : 'NewTools-Spotter-Compleshion-Tests',
	#package : 'NewTools-Spotter-Compleshion-Tests'
}

{ #category : 'private' }
StCompleshionSourceTest >> firstResultFor: aString [

	self runForText: aString.
	^ candidates results first content
]

{ #category : 'running' }
StCompleshionSourceTest >> setUp [

	super setUp.
	toleranceRate := CoToleranceBin rate.
	toleranceRate isZero ifTrue: [ CoToleranceBin enable ].
	editorAbbreviations := CoSubsequenceBin abbreviationMatchingEnabled.
	CoSubsequenceBin abbreviationMatchingEnabled: false
]

{ #category : 'accessing' }
StCompleshionSourceTest >> source [

	^ StCompleshionSource new
]

{ #category : 'running' }
StCompleshionSourceTest >> tearDown [

	toleranceRate isZero ifTrue: [ CoToleranceBin disable ].
	CoSubsequenceBin abbreviationMatchingEnabled: editorAbbreviations.
	super tearDown
]

{ #category : 'tests' }
StCompleshionSourceTest >> testAbbreviationIsFoundWhenEnabledInTheEditor [

	CoSubsequenceBin abbreviationMatchingEnabled: true.
	self assert: (self firstResultFor: 'OrdCol') equals: OrderedCollection
]

{ #category : 'tests' }
StCompleshionSourceTest >> testAddNextEntriesShowsMoreResults [

	self runForText: 'printOn'.
	self assertQuantityOfResults: source maxResults.
	search addNextEntriesOf: source.
	self assertQuantityOfResults: source maxResults + StCompleshionIterator pageSize
]

{ #category : 'tests - categories' }
StCompleshionSourceTest >> testCategoryCanBeAbbreviated [

	self runForText: '#c Collection'.
	self assertResultsIncludes: Collection.
	self assert: (candidates results allSatisfy: [ :each | each content isClassOrTrait ])
]

{ #category : 'tests - categories' }
StCompleshionSourceTest >> testChangingTheCategoryChangesTheResults [

	self runForText: '#Classes Kernel'.
	self denyResultsIncludes: Object package.
	self rerunWithText: '#Packages Kernel'.
	self assertResultsIncludes: Object package
]

{ #category : 'tests' }
StCompleshionSourceTest >> testClassIsNotFoundAfterChangingText [

	self runForText: 'stcompleshionsour'.
	self assertResultsIncludes: StCompleshionSource.
	self rerunWithText: 'orderedcollection'.
	self denyResultsIncludes: StCompleshionSource
]

{ #category : 'tests' }
StCompleshionSourceTest >> testExactNameComesFirst [

	self assert: (self firstResultFor: 'Collection') equals: Collection
]

{ #category : 'tests' }
StCompleshionSourceTest >> testExactNameInCapitalsComesFirst [

	self assert: (self firstResultFor: 'STON') equals: STON
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindClassAfterAddingText [

	self runForText: 'stco'.
	self rerunWithText: 'stcompleshionsour'.
	self assertResultsIncludes: StCompleshionSource
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindClassWhateverTheCase [

	self runForText: 'stcompleshionsourcetest'.
	self assertResultsIncludes: self class
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindImplementorOfSelector [

	self runForText: 'yourself'.
	self assertResultsIncludes: Object >> #yourself
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindMethod [

	self runForText: 'testFindMethod'.
	self assertResultsIncludes: self class >> #testFindMethod
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindMethodOfAClass [

	self runForText: 'StCompleshionSourceTest >> #testFindMethod'.
	self assertResultsIncludes: self class >> #testFindMethod.
	self assert: (candidates results allSatisfy: [ :each | each content methodClass = self class ])
]

{ #category : 'tests' }
StCompleshionSourceTest >> testFindPackage [

	self runForText: 'newtools-spotter-compleshion-tests'.
	self assertResultsIncludes: self class package
]

{ #category : 'tests - categories' }
StCompleshionSourceTest >> testFindPackageInItsCategory [

	self runForText: '#Packages newtools-spotter-compleshion-tests'.
	self assertResultsIncludes: self class package
]

{ #category : 'tests' }
StCompleshionSourceTest >> testIndexFindsTheSameImplementorsAsTheDirectLookup [

	| iterator direct |
	iterator := StCompleshionIterator new.
	direct := iterator implementorsOf: #printOn:.
	StCompleshionIterator directLookupLimit timesRepeat: [ iterator implementorsOf: #printOn: ].
	self assertCollection: (iterator implementorsOf: #printOn:) hasSameElements: direct
]

{ #category : 'tests' }
StCompleshionSourceTest >> testLowercaseTokenFavoursSelectors [

	self assert: (self firstResultFor: 'collect') selector equals: #collect:
]

{ #category : 'tests - categories' }
StCompleshionSourceTest >> testPackageIsNotFoundInAnotherCategory [

	self runForText: '#Classes newtools-spotter-compleshion-tests'.
	self denyResultsIncludes: self class package
]

{ #category : 'tests' }
StCompleshionSourceTest >> testPopularTextGivesTheMaximumNumberOfResults [

	#( 'test' 'Test' ) do: [ :each |
		self runForText: each.
		self assertQuantityOfResults: source maxResults ]
]

{ #category : 'tests' }
StCompleshionSourceTest >> testResultsAreUnique [

	| found |
	self runForText: 'OrderedColl'.
	found := candidates results collect: [ :each | each content ].
	self assert: found asSet size equals: found size
]

{ #category : 'tests' }
StCompleshionSourceTest >> testSameQueryTwiceGivesTheSameResults [

	| firstResults |
	self runForText: 'OrderedColl'.
	firstResults := candidates results collect: [ :each | each content ].
	self rerunWithText: 'OrderedColl'.
	self assertCollection: (candidates results collect: [ :each | each content ]) equals: firstResults
]

{ #category : 'tests' }
StCompleshionSourceTest >> testSearchesSharingTheSourceAreIndependent [

	| firstSearch firstCandidates |
	self runForText: '#Implementors printOn'.
	firstSearch := search.
	firstCandidates := candidates.
	self rerunWithText: '#Classes Collection'.
	firstSearch addNextEntriesOf: source.
	self assert: firstCandidates results size equals: source maxResults + StCompleshionIterator pageSize.
	firstCandidates results do: [ :each | self assert: each content isCompiledMethod ]
]

{ #category : 'tests' }
StCompleshionSourceTest >> testTypoFindsTheClass [

	self assert: (self firstResultFor: 'OrderdCollection') equals: OrderedCollection
]

{ #category : 'tests' }
StCompleshionSourceTest >> testTypoIsFoundInTheSelectedCategoryOnly [

	self runForText: '#Packages OrderdCollection'.
	self denyResultsIncludes: OrderedCollection
]

{ #category : 'tests' }
StCompleshionSourceTest >> testUppercaseTokenFavoursClasses [

	self assert: (self firstResultFor: 'Collect') isClassOrTrait
]
