"
I test `StDependantsTreePresenter`, the tree of the packages depending on some packages, at the presenter level, without opening it.

## Responsibility:

- Check that the roots of the tree are the analysed packages, their children their dependants, and the children of a dependant its dependencies to the analysed package.
- Check the window title.

The tests do not depend on the packages of the image. Each test creates three packages with a `ClassFactoryForTestCase`: a target package, a dependant package whose class references the class of the target, and another package without dependency to the target. They are removed after the test.

## Variables

### Instance variables

- **presenter** (`StDependantsTreePresenter`): the presenter under test, on the analysis of the target package.
- **classFactory** (`ClassFactoryForTestCase`): creates the packages and classes of the test and removes them.
- **targetClass** (`Class`): the class of the target package.
- **dependantClass** (`Class`): the class of the dependant package, referencing `targetClass`.
"
Class {
	#name : 'StDependantsTreePresenterTest',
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
StDependantsTreePresenterTest >> dependantPackageName [

	^ 'StDependantsTreePresenterTest-Dependant'
]

{ #category : 'accessing' }
StDependantsTreePresenterTest >> otherPackageName [

	^ 'StDependantsTreePresenterTest-Other'
]

{ #category : 'running' }
StDependantsTreePresenterTest >> setUp [

	super setUp.
	classFactory := ClassFactoryForTestCase environment: self class environment.
	targetClass := classFactory make: [ :builder | builder package: self targetPackageName ].
	dependantClass := classFactory make: [ :builder | builder package: self dependantPackageName ].
	classFactory make: [ :builder | builder package: self otherPackageName ].
	classFactory silentlyCompile: 'target ^ ' , targetClass name in: dependantClass.
	presenter := StDependantsTreePresenter on: (StDependantsAnalysis onPackagesNamed: { self targetPackageName } among: {
		              self dependantPackageName.
		              self otherPackageName })
]

{ #category : 'accessing' }
StDependantsTreePresenterTest >> targetPackageName [

	^ 'StDependantsTreePresenterTest-Target'
]

{ #category : 'running' }
StDependantsTreePresenterTest >> tearDown [

	classFactory cleanUp.
	super tearDown
]

{ #category : 'tests' }
StDependantsTreePresenterTest >> testChildrenOfADependantAreItsDependencies [

	| dependencyNodes |
	dependencyNodes := presenter tree roots first buildChildren first buildChildren.

	self assert: dependencyNodes size equals: 1.
	self assert: dependencyNodes first content theClass identicalTo: dependantClass
]

{ #category : 'tests' }
StDependantsTreePresenterTest >> testChildrenOfARootAreItsDependants [

	self assert: (presenter tree roots first buildChildren collect: [ :node | node label ] as: Array) equals: { self dependantPackageName }
]

{ #category : 'tests' }
StDependantsTreePresenterTest >> testRootsAreTheAnalysedPackages [

	self assert: (presenter tree roots collect: [ :node | node content packageName ] as: Array) equals: { self targetPackageName }
]

{ #category : 'tests' }
StDependantsTreePresenterTest >> testWindowTitleNamesTheAnalysedPackages [

	self assert: presenter windowTitle equals: 'Dependants of ' , self targetPackageName
]
