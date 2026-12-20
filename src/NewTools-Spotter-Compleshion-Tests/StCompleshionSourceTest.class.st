"
I test what `StCompleshionSource` finds and in which order. setUp enables typo tolerance and turns off the abbreviations of the code editor, to check that Spotter does not depend on them.
"
Class {
	#name : 'StCompleshionSourceTest',
	#superclass : 'StAbstractSourceTest',
	#instVars : [
		'editorAbbreviations',
		'abbreviations',
		'typos',
		'editorTypos'
	],
	#category : 'NewTools-Spotter-Compleshion-Tests',
	#package : 'NewTools-Spotter-Compleshion-Tests'
}

{ #category : 'private' }
StCompleshionSourceTest >> firstResultFor: aString [

	self runForText: aString.
	^ candidates results first content
]

{ #category : 'private' }
StCompleshionSourceTest >> namesOf: aCollection matching: aString [

	| resultSet |
	resultSet := StCompleshionResultSet fetcher:
		             (CoCollectionFetcher onCollection: (aCollection collect: [ :each | CoGlobalEntry contents: each node: nil ])).
	resultSet filter: (CoCaseInsensitiveBeginsWithFilter filterString: aString).
	^ (resultSet first: 10) collect: [ :each | each contents ] as: Array
]

{ #category : 'running' }
StCompleshionSourceTest >> setUp [

	super setUp.
	editorTypos := CoToleranceBin enabled.
	editorAbbreviations := CoSubsequenceBin abbreviationMatchingEnabled.
	abbreviations := StCompleshionResultSet abbreviationsEnabled.
	typos := StCompleshionResultSet typosEnabled.
	StCompleshionResultSet abbreviationsEnabled: true.
	StCompleshionResultSet typosEnabled: true
]

{ #category : 'accessing' }
StCompleshionSourceTest >> source [

	^ StCompleshionSource new
]

{ #category : 'running' }
StCompleshionSourceTest >> tearDown [

	CoToleranceBin enabled: editorTypos.
	CoSubsequenceBin abbreviationMatchingEnabled: editorAbbreviations.
	StCompleshionResultSet abbreviationsEnabled: abbreviations.
	StCompleshionResultSet typosEnabled: typos.
	super tearDown
]

{ #category : 'tests - settings' }
StCompleshionSourceTest >> testAbbreviationsAndTyposAreFoundByDefault [
	"nil is the value before anyone changes the setting. tearDown restores it."

	StCompleshionResultSet abbreviationsEnabled: nil.
	StCompleshionResultSet typosEnabled: nil.

	self assert: StCompleshionResultSet abbreviationsEnabled.
	self assert: StCompleshionResultSet typosEnabled
]

{ #category : 'tests - settings' }
StCompleshionSourceTest >> testAbbreviationsCanBeDisabled [
	"On the result set only: the source also finds OrdCol from its words."

	self assert: (self namesOf: #( OrderedCollection ) matching: 'OrdCol') equals: #( OrderedCollection ).

	StCompleshionResultSet abbreviationsEnabled: false.
	self assertEmpty: (self namesOf: #( OrderedCollection ) matching: 'OrdCol')
]

{ #category : 'tests' }
StCompleshionSourceTest >> testAddNextEntriesShowsMoreResults [

	self runForText: 'printOn'.
	self assertQuantityOfResults: source maxResults.
	search addNextEntriesOf: source.
	self assertQuantityOfResults: source maxResults * 2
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

	| converter direct |
	converter := StCompleshionConverter new.
	direct := converter implementorsOf: #printOn:.
	StCompleshionConverter directLookupLimit timesRepeat: [ converter implementorsOf: #printOn: ].
	self assertCollection: (converter implementorsOf: #printOn:) hasSameElements: direct
]

{ #category : 'tests' }
StCompleshionSourceTest >> testLowercaseTokenFavoursSelectors [

	self assert: (self firstResultFor: 'collect') selector equals: #collect:
]

{ #category : 'tests' }
StCompleshionSourceTest >> testMaxResultsCanBeChanged [

	self
		assert: (StCompleshionSource new
			 maxResults: 7;
			 maxResults)
		equals: 7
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
	self assert: firstCandidates results size equals: source maxResults * 2.
	firstCandidates results do: [ :each | self assert: each content isCompiledMethod ]
]

{ #category : 'tests - settings' }
StCompleshionSourceTest >> testSettingsOfTheEditorDoNotChangeTheResults [

	CoSubsequenceBin abbreviationMatchingEnabled: false.
	CoToleranceBin disable.

	self assert: (self firstResultFor: 'OrdCol') equals: OrderedCollection.
	self assert: (self firstResultFor: 'OrderdCollection') equals: OrderedCollection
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

{ #category : 'tests - settings' }
StCompleshionSourceTest >> testTyposCanBeDisabled [
	"Without abbreviations too: they also accept a missing letter."

	StCompleshionResultSet abbreviationsEnabled: false.
	StCompleshionResultSet typosEnabled: false.
	self runForText: '#Classes OrderdCollection'.
	self denyResultsIncludes: OrderedCollection
]

{ #category : 'tests' }
StCompleshionSourceTest >> testUppercaseTokenFavoursClasses [

	self assert: (self firstResultFor: 'Collect') isClassOrTrait
]
