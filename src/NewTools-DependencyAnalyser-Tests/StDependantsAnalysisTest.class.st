"
I test `StDependantsAnalysis`, the analysis of the packages depending on some packages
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
	self assert: (analysis rootPackages collect: [ :package | package packageName ]) equals: { self targetPackageName }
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
StDependantsAnalysisTest >> testRootPackagesComeFromTheRelationGraph [

	self assert: analysis rootPackages size equals: 1.
	self assert: analysis rootPackages first identicalTo: (analysis relationGraph packageAt: self targetPackageName)
]

{ #category : 'tests' }
StDependantsAnalysisTest >> testUsersOfThePackageAreItsDependants [

	self assert: ((analysis relationGraph usersOf: analysis rootPackages first) collect: [ :package | package packageName ] as: Array) equals: { self dependantPackageName }
]
