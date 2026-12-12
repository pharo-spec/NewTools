Class {
	#name : 'StSpotterTest',
	#superclass : 'TestCase',
	#instVars : [
		'spotter'
	],
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'running' }
StSpotterTest >> setUp [
	
	super setUp.
	spotter := StSpotter new
]

{ #category : 'running' }
StSpotterTest >> tearDown [
	
	spotter := nil.
	super tearDown
]

{ #category : 'running' }
StSpotterTest >> testDefaultKeyboardFocus [

	| window |
	[ 
		window := spotter open.
		self
			assert: spotter defaultKeyboardFocus
			equals: spotter listPresenter
	 ] ensure: [ window close ]
]

{ #category : 'running' }
StSpotterTest >> testHistoryIsWellInitialized [

	StSpotter reset.
	self 
		shouldnt: [ StSpotter historize: (StClassEntry on: self class)  ]
		raise: Error 
	
]

{ #category : 'tests - paginator' }
StSpotterTest >> testPaginatorIsOwnedBySpotter [

	self assert: spotter paginator owner identicalTo: spotter
]

{ #category : 'tests - paginator' }
StSpotterTest >> testPaginatorShowsOnePage [

	self assert: spotter paginator visiblePages equals: 1
]

{ #category : 'tests - paginator' }
StSpotterTest >> testPaginatorUsesTheSpotterApplication [

	self assert: spotter paginator application identicalTo: spotter application
]

{ #category : 'running' }
StSpotterTest >> testSearchingAllTypeOfCandidates [

	| window candidates |	
	[ 
		window := spotter open.
		candidates := spotter model candidatesFor: 'Test' inContext: spotter environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'class'.
		
		candidates := spotter model candidatesFor: 'test' inContext: spotter environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'method'.
		
		candidates := spotter model candidatesFor: 'NewTools' inContext: spotter environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'package'.
		
		candidates := spotter model candidatesFor: '' inContext: spotter windowsContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'window'.
		
		candidates := spotter model candidatesFor: '' inContext: spotter toolsContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'menu'	
	] ensure: [ window close ]
]

{ #category : 'running' }
StSpotterTest >> testSearchingCandidates [

	| window candidates |
	[ 
		window := spotter open.
		candidates := spotter model candidatesFor: 'Test' inContext: spotter environmentContext.
		self assert: candidates size equals: 25.	
	] ensure: [ window close ]
]

{ #category : 'running' }
StSpotterTest >> testSearchingInexistentCandidate [

	| window candidates |
	[ 
		window := spotter open.
		candidates := spotter model candidatesFor: 'ClassThatDoesntExist' inContext: spotter environmentContext.
		self assert: candidates size equals: 0.	
	] ensure: [ window close ]
]

{ #category : 'running' }
StSpotterTest >> testSmoke [

	| window |
	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [  window := StSpotter open ] ] raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ SpWindowForceOpenNonModal during: [ window := StSpotter openWithTextOnEnvironment: '1' ] ] 
		raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [ window := StSpotter openWithTextOnWindows: '2' ] ]
		raise: Error ] ensure: [ window close ].

	[ self shouldnt: [ 
		SpWindowForceOpenNonModal during: [ window := StSpotter openWithTextOnCommands: '3' ] ] 
		raise: Error ] ensure: [ window close ]
]
