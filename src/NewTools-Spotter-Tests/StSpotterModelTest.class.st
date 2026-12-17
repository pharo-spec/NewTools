Class {
	#name : 'StSpotterModelTest',
	#superclass : 'StSpotterBaseTest',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSpotterModelTest >> testEntriesStayGroupedBySource [

	| search history windows |
	search := StSpotterSearch newSearch: '' on: StSpotter new.
	history := StHistorySource new.
	windows := StWindowsSource new.
	search
		addCandidate: 1 in: history;
		addCandidate: 2 in: windows;
		addCandidate: 3 in: history.

	self assertCollection: search entries equals: #( 1 3 2 )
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

	| source search |
	source := StWindowsSource new.
	search := StSpotterSearch newSearch: '' on: StSpotter new.
	source searchInContext: search newContext.
	source stop.

	source executeSearch.

	self assertEmpty: search entries
]
