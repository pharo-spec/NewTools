Class {
	#name : 'StSpotterModelTest',
	#superclass : 'StSpotterBaseTest',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSpotterModelTest >> testEntriesStayGroupedBySource [

	| list history windows |
	list := StSpotterCandidatesList new.
	history := StHistorySource new.
	windows := StWindowsSource new.
	list
		addCandidate: 1 in: history;
		addCandidate: 2 in: windows;
		addCandidate: 3 in: history.

	self assertCollection: list entries equals: #( 1 3 2 )
]

{ #category : 'tests' }
StSpotterModelTest >> testOnlyTheLastSearchRemains [

	| model spotter |
	self skipOnPharoCITestingEnvironment.
	spotter := StSpotter new.
	model := spotter model.

	[ #( 'p' 'pr' 'pri' 'print' ) do: [ :each | model processSearch: each on: spotter ].
	self waitUntilEnded: model.

	self assert: model isSearchFinished.
	self assert: model activeSearch searchText equals: 'print' ] ensure: [ model stopProcessing ]
]

{ #category : 'tests' }
StSpotterModelTest >> testStoppedSourceEndsItsSearch [

	| source context |
	source := StWindowsSource new.
	context := StSpotterContext new
		           candidates: StSpotterCandidatesList new;
		           text: '';
		           search: '';
		           yourself.
	source searchInContext: context.
	source stop.

	source executeSearch.

	self assertEmpty: context candidates
]
