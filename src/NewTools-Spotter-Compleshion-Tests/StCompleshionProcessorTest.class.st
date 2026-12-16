"
I test what `StCompleshionProcessor` finds and in which order. setUp enables typo tolerance and turns off the abbreviations of the code editor, to check that Spotter does not depend on them.
"
Class {
	#name : 'StCompleshionProcessorTest',
	#superclass : 'StAbstractProcessorTest',
	#instVars : [
		'toleranceRate',
		'editorAbbreviations'
	],
	#category : 'NewTools-Spotter-Compleshion-Tests',
	#package : 'NewTools-Spotter-Compleshion-Tests'
}

{ #category : 'private' }
StCompleshionProcessorTest >> firstResultFor: aString [

	self runForText: aString.
	^ candidates results first content
]

{ #category : 'accessing' }
StCompleshionProcessorTest >> processor [

	^ StCompleshionProcessor new
]

{ #category : 'running' }
StCompleshionProcessorTest >> setUp [

	super setUp.
	toleranceRate := CoToleranceBin rate.
	toleranceRate isZero ifTrue: [ CoToleranceBin enable ].
	editorAbbreviations := CoSubsequenceBin abbreviationMatchingEnabled.
	CoSubsequenceBin abbreviationMatchingEnabled: false
]

{ #category : 'running' }
StCompleshionProcessorTest >> tearDown [

	toleranceRate isZero ifTrue: [ CoToleranceBin disable ].
	CoSubsequenceBin abbreviationMatchingEnabled: editorAbbreviations.
	super tearDown
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testAbbreviationIsFoundWhenEnabledInTheEditor [

	CoSubsequenceBin abbreviationMatchingEnabled: true.
	self assert: (self firstResultFor: 'OrdCol') equals: OrderedCollection
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testAddNextEntriesShowsMoreResults [

	self runForText: 'printOn'.
	self assertQuantityOfResults: processor maxResults.
	processor addNextEntries.
	self assertQuantityOfResults: processor maxResults + StCompleshionSource pageSize
]

{ #category : 'tests - categories' }
StCompleshionProcessorTest >> testCategoryCanBeAbbreviated [

	self runForText: '#c Collection'.
	self assertResultsIncludes: Collection.
	self assert: (candidates results allSatisfy: [ :each | each content isClassOrTrait ])
]

{ #category : 'tests - categories' }
StCompleshionProcessorTest >> testChangingTheCategoryChangesTheResults [

	self runForText: '#Classes Kernel'.
	self denyResultsIncludes: Object package.
	self rerunWithText: '#Packages Kernel'.
	self assertResultsIncludes: Object package
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testClassIsNotFoundAfterChangingText [

	self runForText: 'stcompleshionprocess'.
	self assertResultsIncludes: StCompleshionProcessor.
	self rerunWithText: 'orderedcollection'.
	self denyResultsIncludes: StCompleshionProcessor
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testExactNameComesFirst [

	self assert: (self firstResultFor: 'Collection') equals: Collection
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testExactNameInCapitalsComesFirst [

	self assert: (self firstResultFor: 'STON') equals: STON
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindClassAfterAddingText [

	self runForText: 'stco'.
	self rerunWithText: 'stcompleshionprocess'.
	self assertResultsIncludes: StCompleshionProcessor
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindClassWhateverTheCase [

	self runForText: 'stcompleshionprocessortest'.
	self assertResultsIncludes: self class
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindImplementorOfSelector [

	self runForText: 'yourself'.
	self assertResultsIncludes: Object >> #yourself
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindMethod [

	self runForText: 'testFindMethod'.
	self assertResultsIncludes: self class >> #testFindMethod
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindMethodOfAClass [

	self runForText: 'StCompleshionProcessorTest >> #testFindMethod'.
	self assertResultsIncludes: self class >> #testFindMethod.
	self assert: (candidates results allSatisfy: [ :each | each content methodClass = self class ])
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testFindPackage [

	self runForText: 'newtools-spotter-compleshion-tests'.
	self assertResultsIncludes: self class package
]

{ #category : 'tests - categories' }
StCompleshionProcessorTest >> testFindPackageInItsCategory [

	self runForText: '#Packages newtools-spotter-compleshion-tests'.
	self assertResultsIncludes: self class package
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testIndexFindsTheSameImplementorsAsTheDirectLookup [

	| source direct |
	source := StCompleshionSource new.
	direct := source implementorsOf: #printOn:.
	StCompleshionSource directLookupLimit timesRepeat: [ source implementorsOf: #printOn: ].
	self assertCollection: (source implementorsOf: #printOn:) hasSameElements: direct
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testLowercaseTokenFavoursSelectors [

	self assert: (self firstResultFor: 'collect') selector equals: #collect:
]

{ #category : 'tests - categories' }
StCompleshionProcessorTest >> testPackageIsNotFoundInAnotherCategory [

	self runForText: '#Classes newtools-spotter-compleshion-tests'.
	self denyResultsIncludes: self class package
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testPopularTextGivesTheMaximumNumberOfResults [

	#( 'test' 'Test' ) do: [ :each |
		self runForText: each.
		self assertQuantityOfResults: processor maxResults ]
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testResultsAreUnique [

	| found |
	self runForText: 'OrderedColl'.
	found := candidates results collect: [ :each | each content ].
	self assert: found asSet size equals: found size
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testSameQueryTwiceGivesTheSameResults [

	| firstResults |
	self runForText: 'OrderedColl'.
	firstResults := candidates results collect: [ :each | each content ].
	self rerunWithText: 'OrderedColl'.
	self assertCollection: (candidates results collect: [ :each | each content ]) equals: firstResults
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testTypoFindsTheClass [

	self assert: (self firstResultFor: 'OrderdCollection') equals: OrderedCollection
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testTypoIsFoundInTheSelectedCategoryOnly [

	self runForText: '#Packages OrderdCollection'.
	self denyResultsIncludes: OrderedCollection
]

{ #category : 'tests' }
StCompleshionProcessorTest >> testUppercaseTokenFavoursClasses [

	self assert: (self firstResultFor: 'Collect') isClassOrTrait
]
