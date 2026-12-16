Class {
	#name : 'StSpotterModelTest',
	#superclass : 'StSpotterBaseTest',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSpotterModelTest >> testAnnounceQueryEndedIsSentOnce [
	| model count |

	self skipOnPharoCITestingEnvironment.

	count := 0.
	(model := StSpotterModel new)
		whenQueryEndedDo: [ count := count + 1 ].

	[ 
		model processSearch: 'Object' on: StSpotter new.
	] fork.
	
	self waitUntilEnded: model.
	
	self assert: count equals: 1.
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
	self assert: model activeQuery searchText equals: 'print' ] ensure: [ model stopProcessing ]
]

{ #category : 'tests' }
StSpotterModelTest >> testStoppedSourceEndsItsSearch [

	| source context |
	source := StWindowsSource new.
	context := StSpotterContext new
		           stream: (StSpotterStream new
				            onAddedSelector: #addCandidate:in:;
				            receiver: StSpotterCandidatesList new;
				            yourself);
		           text: '';
		           search: '';
		           yourself.
	source searchInContext: context.
	source stop.

	source executeQuery.

	self assertEmpty: context stream receiver
]
