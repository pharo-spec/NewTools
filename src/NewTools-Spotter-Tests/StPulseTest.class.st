Class {
	#name : 'StPulseTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'pulse'
	],
	#category : 'NewTools-Spotter-Tests-Pulse',
	#package : 'NewTools-Spotter-Tests',
	#tag : 'Pulse'
}

{ #category : 'accessing' }
StPulseTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'private' }
StPulseTest >> candidatesFor: aString in: aPage [

	^ (self search: aString in: aPage) entries
]

{ #category : 'private' }
StPulseTest >> entriesOn: someClasses [

	^ someClasses collect: [ :each | StClassEntry on: each ] as: OrderedCollection
]

{ #category : 'private' }
StPulseTest >> newSearch: aString from: someSources [

	^ (StSpotterSearch newSearch: aString on: pulse)
		  sources: someSources;
		  yourself
]

{ #category : 'private' }
StPulseTest >> search: aString in: aPage [
	"A search run here instead of in the worker of the page."

	^ (self newSearch: aString from: aPage newSources)
		  process;
		  yourself
]

{ #category : 'running' }
StPulseTest >> setUp [
	
	super setUp.
	pulse := StPulse new
]

{ #category : 'running' }
StPulseTest >> tearDown [

	pulse paginator pages do: [ :each | each stopProcessing ].
	pulse := nil.
	super tearDown
]

{ #category : 'running' }
StPulseTest >> testDefaultKeyboardFocus [

	| window |
	[ 
		window := pulse open.
		self
			assert: pulse defaultKeyboardFocus
			equals: pulse listPresenter
	 ] ensure: [ window close ]
]

{ #category : 'tests' }
StPulseTest >> testEachPageHasItsModel [

	self deny: pulse environmentContext model identicalTo: pulse windowsContext model.
	self
		assertCollection: (pulse windowsContext model sources collect: [ :each | each class ])
		hasSameElements: { StWindowsSource }
]

{ #category : 'tests - filter' }
StPulseTest >> testEmptyFilterShowsAllTheEntries [

	pulse updateResultListWith: (self entriesOn: {
		 Point.
		 Rectangle }).
	pulse filterPresenter text: 'rect'.
	pulse filterPresenter text: ''.

	self assert: pulse listPresenter items size equals: 2
]

{ #category : 'tests - filter' }
StPulseTest >> testFilterAppliesToTheNextResults [

	| entries |
	entries := self entriesOn: {
		           Point.
		           StPulse }.
	pulse updateResultListWith: entries copy.
	pulse filterPresenter text: 'pulse'.
	entries add: (StClassEntry on: StPulseTest).
	pulse extendResultListWith: entries.

	self assert: (pulse listPresenter items collect: [ :each | each content ] as: Array) equals: {
		StPulse.
		StPulseTest }
]

{ #category : 'tests - filter' }
StPulseTest >> testFilterKeepsTheMatchingEntries [

	pulse updateResultListWith: (self entriesOn: {
		 Point.
		 Rectangle }).
	pulse filterPresenter text: 'rect'.

	self assert: (pulse listPresenter items collect: [ :each | each content ] as: Array) equals: { Rectangle }
]

{ #category : 'tests - filter' }
StPulseTest >> testFilterKeepsTheSelectedEntry [

	pulse updateResultListWith: (self entriesOn: {
		 Point.
		 StPulseTest.
		 StPulse }).
	pulse listPresenter selectIndex: 3.
	pulse filterPresenter text: 'pulse'.

	self assert: pulse listPresenter selectedItem content equals: StPulse
]

{ #category : 'tests' }
StPulseTest >> testFullSearchFindsMoreThanAPage [

	| search |
	search := self newSearch: 'printOn' from: pulse environmentContext newSources.
	search
		findAll;
		process.
	self assert: search entries size > StCompleshionSource new maxResults
]

{ #category : 'running' }
StPulseTest >> testHistoryIsWellInitialized [

	StPulse reset.
	self 
		shouldnt: [ StPulse historize: (StClassEntry on: self class)  ]
		raise: Error 
	
]

{ #category : 'tests' }
StPulseTest >> testNextCandidatesFollowTheFirstOnes [

	| search first all |
	search := self search: 'printOn' in: pulse environmentContext.
	first := search entries.
	search sources do: [ :each | search addNextEntriesOf: each ].
	all := search entries.
	self assert: all size equals: first size * 2.
	self assert: (all first: first size) equals: first
]

{ #category : 'tests - pages' }
StPulseTest >> testNextPageNotLoadedIsSelectedWhenItArrives [

	| entries |
	entries := self entriesOn: (Object withAllSubclasses first: 45).
	pulse updateResultListWith: (entries first: pulse pageSize).
	pulse showNextPage.
	pulse extendResultListWith: entries.

	self assert: pulse listPresenter selectedIndex equals: pulse pageSize + 1
]

{ #category : 'tests - pages' }
StPulseTest >> testNextPageSelectsItsFirstResult [

	pulse updateResultListWith: (self entriesOn: (Object withAllSubclasses first: 45)).
	pulse listPresenter selectIndex: 5.
	pulse showNextPage.

	self assert: pulse listPresenter selectedIndex equals: pulse pageSize + 1
]

{ #category : 'tests - pages' }
StPulseTest >> testPageHasTwentyFiveResults [

	self assert: pulse pageSize equals: 25
]

{ #category : 'tests - paginator' }
StPulseTest >> testPaginatorIsOwnedByPulse [

	self assert: pulse paginator owner identicalTo: pulse
]

{ #category : 'tests - paginator' }
StPulseTest >> testPaginatorShowsOnePage [

	self assert: pulse paginator visiblePages equals: 1
]

{ #category : 'tests - paginator' }
StPulseTest >> testPaginatorUsesThePulseApplication [

	self assert: pulse paginator application identicalTo: pulse application
]

{ #category : 'tests - pages' }
StPulseTest >> testPreviousPageSelectsItsFirstResult [

	pulse updateResultListWith: (self entriesOn: (Object withAllSubclasses first: pulse pageSize * 3)).
	pulse listPresenter selectIndex: pulse pageSize * 2 + 3.
	pulse showPreviousPage.

	self assert: pulse listPresenter selectedIndex equals: pulse pageSize + 1
]

{ #category : 'tests - pages' }
StPulseTest >> testPreviousPageStopsAtTheFirstResult [

	pulse updateResultListWith: (self entriesOn: (Object withAllSubclasses first: 45)).
	pulse listPresenter selectIndex: 3.
	pulse showPreviousPage.

	self assert: pulse listPresenter selectedIndex equals: 1
]

{ #category : 'running' }
StPulseTest >> testSearchingAllTypeOfCandidates [

	| otherWindow window candidates |
	[
		otherWindow := SpLabelPresenter new open.
		window := pulse open.
		candidates := self candidatesFor: 'Test' in: pulse environmentContext.
		self assert: candidates first categoryLabel equals: 'class'.

		candidates := self candidatesFor: 'test' in: pulse environmentContext.
		self assert: candidates first categoryLabel equals: 'method'.

		candidates := self candidatesFor: 'NewTools' in: pulse environmentContext.
		self assert: candidates first categoryLabel equals: 'package'.

		candidates := self candidatesFor: '' in: pulse windowsContext.
		self assert: candidates first categoryLabel equals: 'window'.

		candidates := self candidatesFor: '' in: pulse toolsContext.
		self assert: candidates first categoryLabel equals: 'menu' ] ensure: [
		window close.
		otherWindow close ]
]

{ #category : 'tests' }
StPulseTest >> testSearchingCandidates [

	self assert: (self candidatesFor: 'Test' in: pulse environmentContext) size equals: pulse pageSize
]

{ #category : 'running' }
StPulseTest >> testSearchingInexistentCandidate [

	self assertEmpty: (self candidatesFor: 'ClassThatDoesntExist' in: pulse environmentContext)
]

{ #category : 'tests' }
StPulseTest >> testSearchingMistypedClassFindsIt [

	self
		assert: (self candidatesFor: 'OrderdCollection' in: pulse environmentContext) first content
		equals: OrderedCollection
]

{ #category : 'running' }
StPulseTest >> testSmoke [

	| window |
	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [  window := StPulse open ] ] raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ SpWindowForceOpenNonModal during: [ window := StPulse openWithTextOnEnvironment: '1' ] ] 
		raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [ window := StPulse openWithTextOnWindows: '2' ] ]
		raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [ window := StPulse openWithTextOnCommands: '3' ] ] 
		raise: Error ] ensure: [ window close ]
]

{ #category : 'tests' }
StPulseTest >> testSourcesFillTheSameList [

	| search labels |
	search := self newSearch: 'Browser' from: {
			          StCompleshionSource new.
			          StWorldMenuSource new }.
	search process.
	labels := search entries collect: [ :each | each categoryLabel ].
	self assert: (labels includes: 'menu').
	self assert: (labels includes: 'class')
]

{ #category : 'tests - pages' }
StPulseTest >> testSourcesGiveAPageOfPulse [

	pulse paginator pages do: [ :page | page newSources do: [ :each | self assert: each maxResults equals: pulse pageSize ] ]
]

{ #category : 'tests' }
StPulseTest >> testTerminatedSearchFindsNothing [

	| search |
	search := self newSearch: 'printOn' from: pulse environmentContext newSources.
	search
		terminate;
		process.
	self assertEmpty: search entries
]

{ #category : 'tests' }
StPulseTest >> testToggleCategoryKeepsTheText [

	pulse searchPresenter text: 'Kernel'.
	pulse toggleCategory: #Packages.
	self assert: pulse searchPresenter text equals: '#Packages Kernel'.
	pulse toggleCategory: #Packages.
	self assert: pulse searchPresenter text equals: 'Kernel'
]
