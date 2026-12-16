Class {
	#name : 'StPulseTest',
	#superclass : 'TestCase',
	#instVars : [
		'pulse'
	],
	#category : 'NewTools-Pulse-Tests',
	#package : 'NewTools-Pulse-Tests'
}

{ #category : 'running' }
StPulseTest >> setUp [
	
	super setUp.
	pulse := StPulse new
]

{ #category : 'running' }
StPulseTest >> tearDown [
	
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

{ #category : 'running' }
StPulseTest >> testHistoryIsWellInitialized [

	StPulse reset.
	self 
		shouldnt: [ StPulse historize: (StClassEntry on: self class)  ]
		raise: Error 
	
]

{ #category : 'tests' }
StPulseTest >> testNextCandidatesFollowTheFirstOnes [

	| model first next |
	model := StPulseModel new.
	first := model candidatesFor: 'printOn' inContext: pulse environmentContext.
	next := model nextCandidates.
	self assert: next size equals: StCompleshionSource pageSize.
	self denyCollection: next includesAny: first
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

{ #category : 'running' }
StPulseTest >> testSearchingAllTypeOfCandidates [

	| window candidates |	
	[ 
		window := pulse open.
		candidates := pulse model candidatesFor: 'Test' inContext: pulse environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'class'.
		
		candidates := pulse model candidatesFor: 'test' inContext: pulse environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'method'.
		
		candidates := pulse model candidatesFor: 'NewTools' inContext: pulse environmentContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'package'.
		
		candidates := pulse model candidatesFor: '' inContext: pulse windowsContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'window'.
		
		candidates := pulse model candidatesFor: '' inContext: pulse toolsContext.
		self assert: (candidates atWrap: 1) categoryLabel equals: 'menu'	
	] ensure: [ window close ]
]

{ #category : 'running' }
StPulseTest >> testSearchingCandidates [

	| window candidates |
	[ 
		window := pulse open.
		candidates := pulse model candidatesFor: 'Test' inContext: pulse environmentContext.
		self assert: candidates size equals: StCompleshionSource pageSize.	
	] ensure: [ window close ]
]

{ #category : 'running' }
StPulseTest >> testSearchingInexistentCandidate [

	| window candidates |
	[ 
		window := pulse open.
		candidates := pulse model candidatesFor: 'ClassThatDoesntExist' inContext: pulse environmentContext.
		self assert: candidates size equals: 0.	
	] ensure: [ window close ]
]

{ #category : 'tests' }
StPulseTest >> testSearchingMistypedClassFindsIt [

	| candidates |
	candidates := StPulseModel new candidatesFor: 'OrderdCollection' inContext: StPulseSearchContext searchEnvironment.
	self assert: candidates first content equals: OrderedCollection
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
