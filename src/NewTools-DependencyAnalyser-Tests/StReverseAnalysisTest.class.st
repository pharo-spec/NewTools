"
I test `StReverseAnalysis`, the reverse analysis of the packages of a relation graph
"
Class {
	#name : 'StReverseAnalysisTest',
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
StReverseAnalysisTest >> dependantPackageName [

	^ 'StReverseAnalysisTest-Dependant'
]

{ #category : 'accessing' }
StReverseAnalysisTest >> rootPackageNames [

	^ analysis rootPackages collect: [ :package | package packageName ]
]

{ #category : 'running' }
StReverseAnalysisTest >> setUp [

	super setUp.
	classFactory := ClassFactoryForTestCase environment: self class environment.
	targetClass := classFactory make: [ :builder | builder package: self targetPackageName ].
	dependantClass := classFactory make: [ :builder | builder package: self dependantPackageName ].
	classFactory silentlyCompile: 'target ^ ' , targetClass name in: dependantClass.
	analysis := StReverseAnalysis onRelationGraph: ((StPackageRelationGraph onPackagesNamed: { self dependantPackageName })
			             build;
			             yourself)
]

{ #category : 'accessing' }
StReverseAnalysisTest >> targetPackageName [

	^ 'StReverseAnalysisTest-Target'
]

{ #category : 'running' }
StReverseAnalysisTest >> tearDown [

	classFactory cleanUp.
	super tearDown
]

{ #category : 'tests' }
StReverseAnalysisTest >> testResetComputesTheDependenciesAgain [

	dependantClass removeSelector: #target.

	analysis reset.

	self deny: (self rootPackageNames includes: self targetPackageName)
]

{ #category : 'tests' }
StReverseAnalysisTest >> testRootPackagesAreTheDependencies [

	self assert: (self rootPackageNames includes: self targetPackageName).
	self deny: (self rootPackageNames includes: self dependantPackageName)
]

{ #category : 'tests' }
StReverseAnalysisTest >> testSummaryCountsTheRootPackages [

	self assert: analysis summary equals: 'Analysis of ' , analysis rootPackages size printString , ' package(s)'
]

{ #category : 'tests' }
StReverseAnalysisTest >> testUsersOfARootComeFromTheRelationGraph [

	| target |
	target := analysis rootPackages detect: [ :package | package packageName = self targetPackageName ].

	self assert: ((analysis relationGraph usersOf: target) collect: [ :package | package packageName ] as: Array) equals: { self dependantPackageName }
]
