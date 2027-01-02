Class {
	#name : 'StWindowsSourceTest',
	#superclass : 'StAbstractSourceTest',
	#instVars : [
		'backWindow1',
		'backWindow2',
		'topMostWindow'
	],
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'accessing' }
StWindowsSourceTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'running' }
StWindowsSourceTest >> setUp [

	super setUp.
	backWindow1 := StandardWindow new title: 'backWindow1'; openInWorld; yourself.
	backWindow2 := StandardWindow new title: 'backWindow2'; openInWorld; yourself.
	topMostWindow := StandardWindow new title: 'topMostWindow'; openInWorld; yourself.		
	
]

{ #category : 'tests' }
StWindowsSourceTest >> source [

	^ StWindowsSource new
]

{ #category : 'running' }
StWindowsSourceTest >> tearDown [

	{backWindow1. backWindow2. topMostWindow} 
		do:[:e | e ifNotNil: [ e close ]].

	super tearDown.	
]

{ #category : 'tests' }
StWindowsSourceTest >> testBackWindowsAreFind [

	self runForText: 'back'.
	self assertResultsIncludes: backWindow1.
	self assertResultsIncludes: backWindow2.	
]

{ #category : 'tests' }
StWindowsSourceTest >> testBackWindowsAreFindWhenUsingSubstring [

	self runForText: 'wind'.
	self assertResultsIncludes: backWindow1.
	self assertResultsIncludes: backWindow2.	
]

{ #category : 'tests' }
StWindowsSourceTest >> testBackWindowsAreShown [

	self runForText: ''.
	self assertResultsIncludes: backWindow1.
	self assertResultsIncludes: backWindow2.	
]

{ #category : 'tests' }
StWindowsSourceTest >> testEmptyQueryShowsResults [

	self runForText: ''.
	self assertResultsIncludes: backWindow1
]

{ #category : 'tests' }
StWindowsSourceTest >> testTopMostWindowIsNotShown [

	self runForText: ''.
	self denyResultsIncludes: topMostWindow
]

{ #category : 'tests' }
StWindowsSourceTest >> testWindowOpenedAfterASearchIsFound [

	| lateWindow |
	self runForText: 'window'.
	lateWindow := StandardWindow new
		              title: 'lateWindow';
		              yourself.
	[
		lateWindow openInWorld.
		topMostWindow comeToFront.
		self rerunWithText: 'lateWindow'.
		self assertResultsIncludes: lateWindow ] ensure: [ lateWindow close ]
]
