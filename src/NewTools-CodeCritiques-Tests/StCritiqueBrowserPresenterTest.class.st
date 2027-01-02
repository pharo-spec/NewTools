"
A StCritiqueBrowserTest is a test class for testing the behaivor of StCritiqueBrowserPresenter
"
Class {
	#name : 'StCritiqueBrowserPresenterTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'critiqueBrowser',
		'rules'
	],
	#category : 'NewTools-CodeCritiques-Tests',
	#package : 'NewTools-CodeCritiques-Tests'
}

{ #category : 'initialization' }
StCritiqueBrowserPresenterTest >> classToTest [

	^ StCritiqueBrowserPresenter
]

{ #category : 'running' }
StCritiqueBrowserPresenterTest >> setUp [

	super setUp.
	critiqueBrowser := StCritiqueBrowserPresenter new.
	rules := (ReRuleManager visibleRuleClasses collect: [ :aClass | 
		          aClass new ]) sorted: [ :a :b | a name < b name ].
]

{ #category : 'initialization' }
StCritiqueBrowserPresenterTest >> testBrowseRule [

	| windowBrowser singleRule |
	singleRule := rules first.
	critiqueBrowser rules: rules.
	critiqueBrowser rulesModel selectItem: singleRule.
	windowBrowser := critiqueBrowser browseRule.
	self assert: windowBrowser class equals: ClyFullBrowserMorph.
	windowBrowser close.
	
]

{ #category : 'tests' }
StCritiqueBrowserPresenterTest >> testCritiqueListIsOwnedByTheBrowser [

	self assert: critiqueBrowser critiqueModel owner identicalTo: critiqueBrowser
]

{ #category : 'tests' }
StCritiqueBrowserPresenterTest >> testCritiqueListUsesTheBrowserApplication [

	self assert: critiqueBrowser critiqueModel application identicalTo: critiqueBrowser application
]

{ #category : 'initialization' }
StCritiqueBrowserPresenterTest >> testInitializePresenters [

	self
		assert: critiqueBrowser rulesModel class
		equals: SpTreeTablePresenter.
	self
		assert: critiqueBrowser sourceCodeModel class
		equals: SpCodePresenter.
	self
		assert: critiqueBrowser toolbarModel class
		equals: StCritiqueToolbarPresenter.
	self
		assert: critiqueBrowser critiquesModel class
		equals: SpListPresenter
]

{ #category : 'initialization' }
StCritiqueBrowserPresenterTest >> testOpen [

	| window |
	window := self classToTest open.
	self assert: window isBuilt.
	window close
]

{ #category : 'tests' }
StCritiqueBrowserPresenterTest >> testUseTheApplicationOfTheTools [

	| application |
	application := StPharoApplication new.
	SpToolCurrentApplication value: application during: [ self assert: StCritiqueBrowserPresenter new application identicalTo: application ]
]
