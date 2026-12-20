Class {
	#name : 'StSpotterTest',
	#superclass : 'StSpotterBaseTest',
	#instVars : [
		'spotter'
	],
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'helpers' }
StSpotterTest >> implementorsHeader [

	^ (spotter newSpotterHeaderPresenter: StCompleshionSource new)
		  type: StMethodEntry;
		  yourself
]

{ #category : 'running' }
StSpotterTest >> setUp [
	
	super setUp.
	spotter := StSpotter new
]

{ #category : 'tests' }
StSpotterTest >> testDefaultSearchStringIsSelectedWhenInsertsSelectionOptionEnabled [

	| searchText |
	spotter := StSpotter newWithText: 'Test'.
	searchText := spotter searchText.
	
	self assert: searchText selectedText equals: 'Test'.
]

{ #category : 'tests' }
StSpotterTest >> testDiveInHeaderSelectsItsCategory [

	spotter searchText text: 'printOn'.

	self implementorsHeader diveIn.

	self assert: spotter searchText text equals: '#Implementors printOn'
]

{ #category : 'tests' }
StSpotterTest >> testDiveInPackagesHeaderSelectsItsCategory [

	| candidate |
	candidate := StSpotterCandidate entry: (StPackageEntry on: Object package) source: StCompleshionSource new.
	spotter searchText text: 'Kernel'.

	(candidate entry headerCategoryForUnifiedSource: candidate on: spotter) diveIn.

	self assert: spotter searchText text equals: '#Packages Kernel'
]

{ #category : 'tests' }
StSpotterTest >> testDiveOutHeaderRemovesItsCategory [

	spotter searchText text: '#Implementors printOn'.

	self implementorsHeader diveOut.

	self assert: spotter searchText text equals: 'printOn'
]

{ #category : 'tests' }
StSpotterTest >> testOpenSpotterRefreshesPreviewOnce [

	| count |
	"I need to skip it because this CI seems to not run it properly"
	self skipOnPharoCITestingEnvironment.

	count := 0.
	spotter previewContainer whenChildrenAddedDo: [ :ann | 
		count := count + 1 ].

	spotter searchText text: 'Obj'.
	spotter open.
	self waitUntilEnded: spotter model.
	20 timesRepeat: [ self waitUntilUIRedrawed ].
	spotter window close.

	self assert: count equals: 1
]

{ #category : 'tests' }
StSpotterTest >> testSearchingString [

	spotter searchText text: 'Test'.
	self assert: spotter searchingString equals: 'Test'.
	
	spotter searchText text: '#Classes Test'.
	self assert: spotter searchingString equals: 'Test'.
	
	spotter searchText text: '#Classes #Implementors Test'.
	self assert: spotter searchingString equals: 'Test'.
	
	spotter searchText text: '#Classes Test #Implementors'.
	self assert: spotter searchingString equals: 'Test'.
	
	spotter searchText text: '#Classes Test a thing #Implementors'.
	self assert: spotter searchingString equals: 'Test a thing'.
]

{ #category : 'tests' }
StSpotterTest >> testToggleCategoryKeepsTheText [

	spotter searchText text: 'printOn'.
	spotter toggleCategory: #Implementors.
	self assert: spotter searchText text equals: '#Implementors printOn'.
	spotter toggleCategory: #Implementors.
	self assert: spotter searchText text equals: 'printOn'
]
