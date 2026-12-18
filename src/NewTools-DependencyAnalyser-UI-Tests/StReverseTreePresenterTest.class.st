"
I test `StReverseTreePresenter`, the tree of the users of some packages, at the presenter level, without opening it. I show it on a `StDependantsAnalysis`, the analysis of the packages depending on some packages
"
Class {
	#name : 'StReverseTreePresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'presenter',
		'classFactory',
		'targetClass',
		'dependantClass'
	],
	#category : 'NewTools-DependencyAnalyser-UI-Tests-Core',
	#package : 'NewTools-DependencyAnalyser-UI-Tests',
	#tag : 'Core'
}

{ #category : 'accessing' }
StReverseTreePresenterTest >> dependantPackageName [

	^ 'StReverseTreePresenterTest-Dependant'
]

{ #category : 'accessing' }
StReverseTreePresenterTest >> otherPackageName [

	^ 'StReverseTreePresenterTest-Other'
]

{ #category : 'running' }
StReverseTreePresenterTest >> setUp [

	super setUp.
	classFactory := ClassFactoryForTestCase environment: self class environment.
	targetClass := classFactory make: [ :builder | builder package: self targetPackageName ].
	dependantClass := classFactory make: [ :builder | builder package: self dependantPackageName ].
	classFactory make: [ :builder | builder package: self otherPackageName ].
	classFactory silentlyCompile: 'target ^ ' , targetClass name in: dependantClass.
	presenter := StReverseTreePresenter on: (StDependantsAnalysis onPackagesNamed: { self targetPackageName } among: {
		              self dependantPackageName.
		              self otherPackageName })
]

{ #category : 'accessing' }
StReverseTreePresenterTest >> targetPackageName [

	^ 'StReverseTreePresenterTest-Target'
]

{ #category : 'running' }
StReverseTreePresenterTest >> tearDown [

	classFactory cleanUp.
	super tearDown
]

{ #category : 'tests' }
StReverseTreePresenterTest >> testChildrenOfADependantAreItsDependencies [

	| dependencyNodes |
	dependencyNodes := presenter tree roots first buildChildren first buildChildren.

	self assert: dependencyNodes size equals: 1.
	self assert: dependencyNodes first content theClass identicalTo: dependantClass
]

{ #category : 'tests' }
StReverseTreePresenterTest >> testChildrenOfARootAreItsDependants [

	self assert: (presenter tree roots first buildChildren collect: [ :node | node label ] as: Array) equals: { self dependantPackageName }
]

{ #category : 'tests' }
StReverseTreePresenterTest >> testRootsAreTheAnalysedPackages [

	self assert: (presenter tree roots collect: [ :node | node content packageName ] as: Array) equals: { self targetPackageName }
]

{ #category : 'tests' }
StReverseTreePresenterTest >> testWindowTitleNamesTheAnalysedPackages [

	self assert: presenter windowTitle equals: 'Dependants of ' , self targetPackageName
]
