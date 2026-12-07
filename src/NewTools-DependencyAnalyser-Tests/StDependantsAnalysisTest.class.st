"
I test `StDependantsAnalysis`, the analysis of the packages depending on some packages.

## Responsibility:

- Check that the dependants are found among the candidate packages, and only there.
- Check that the analysed packages come from the relation graph, so that the dependencies of the dependants point to them.
- Check that a reset computes the dependants again.

The tests do not depend on the packages of the image. Each test creates three packages with a `ClassFactoryForTestCase`: a target package, a dependant package whose class references the class of the target, and another package without dependency to the target. They are removed after the test. The analysis searches among the dependant and the other package only, to stay fast.

## Variables

### Instance variables

- **analysis** (`StDependantsAnalysis`): the analysis under test, on the target package.
- **classFactory** (`ClassFactoryForTestCase`): creates the packages and classes of the test and removes them.
- **targetClass** (`Class`): the class of the target package.
- **dependantClass** (`Class`): the class of the dependant package, referencing `targetClass`.
"
Class {
	#name : 'StDependantsAnalysisTest',
	#superclass : 'TestCase',
	#instVars : [
		'analysis',
		'classFactory',
		'targetClass',
		'dependantClass'
	],
	#category : 'NewTools-DependencyAnalyser-Tests-Core',
	#package : 'NewTools-DependencyAnalyser-Tests',
	#tag : 'Core'
}

{ #category : 'accessing' }
StDependantsAnalysisTest >> dependantPackageName [

	^ 'StDependantsAnalysisTest-Dependant'
]

{ #category : 'accessing' }
StDependantsAnalysisTest >> otherPackageName [

	^ 'StDependantsAnalysisTest-Other'
]

{ #category : 'running' }
StDependantsAnalysisTest >> setUp [

	super setUp.
	classFactory := ClassFactoryForTestCase environment: self class environment.
	targetClass := classFactory make: [ :builder | builder package: self targetPackageName ].
	dependantClass := classFactory make: [ :builder | builder package: self dependantPackageName ].
	classFactory make: [ :builder | builder package: self otherPackageName ].
	classFactory silentlyCompile: 'target ^ ' , targetClass name in: dependantClass.
	analysis := StDependantsAnalysis onPackagesNamed: { self targetPackageName } among: {
		            self dependantPackageName.
		            self otherPackageName }
]

{ #category : 'accessing' }
StDependantsAnalysisTest >> targetPackageName [

	^ 'StDependantsAnalysisTest-Target'
]

{ #category : 'running' }
StDependantsAnalysisTest >> tearDown [

	classFactory cleanUp.
	super tearDown
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testDependantsAreFoundAmongTheCandidates [

	self assert: analysis dependantNames asArray equals: { self dependantPackageName }
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testPackageNamesAreStrings [

	analysis := StDependantsAnalysis onPackagesNamed: { self targetPackageName asSymbol } among: #(  ).

	self assert: analysis packageNames equals: { self targetPackageName }.
	self assert: analysis packageNames first class equals: ByteString
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testPackageWithoutDependantsIsStillAnalysed [

	analysis := StDependantsAnalysis onPackagesNamed: { self targetPackageName } among: { self otherPackageName }.

	self assertEmpty: analysis dependantNames.
	self assert: (analysis packages collect: [ :package | package packageName ]) equals: { self targetPackageName }
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testPackagesComeFromTheRelationGraph [

	self assert: analysis packages size equals: 1.
	self assert: analysis packages first identicalTo: (analysis relationGraph packageAt: self targetPackageName)
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testResetComputesTheDependantsAgain [

	| relationGraph |
	relationGraph := analysis relationGraph.

	analysis reset.

	self deny: analysis relationGraph identicalTo: relationGraph.
	self assert: analysis dependantNames asArray equals: { self dependantPackageName }
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testUsersOfThePackageAreItsDependants [

	self assert: ((analysis relationGraph usersOf: analysis packages first) collect: [ :package | package packageName ] as: Array) equals: { self dependantPackageName }
]
