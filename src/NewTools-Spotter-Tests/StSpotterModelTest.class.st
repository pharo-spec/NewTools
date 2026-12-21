Class {
	#name : 'StSpotterModelTest',
	#superclass : 'StSpotterBaseTest',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSpotterModelTest >> testEntriesStayGroupedBySource [
	"The next page of the first source comes before the results of the second one."

	| search senders implementors first |
	senders := StSendersSource new.
	implementors := StCompleshionSource new.
	search := (StSpotterSearch newSearch: '#Senders #Implementors printOn:' on: StSpotter new)
		          sources: {
			          senders.
			          implementors };
		          yourself.
	search process.
	first := search entries.
	self assert: first size equals: senders maxResults + implementors maxResults.

	search addNextEntriesOf: senders.

	self assert: search entries size equals: first size + senders maxResults.
	self assert: (search entries last: implementors maxResults) equals: (first last: implementors maxResults)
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
