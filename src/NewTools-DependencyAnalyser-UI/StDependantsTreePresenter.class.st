"
I show the packages of the image that depend on some packages, and why they depend on them.

The roots of my tree are the analysed packages. Their children are their dependants, and the children of a dependant are its dependencies to the analysed package: references, inheritance, extensions... Selecting a node selects it in the browser next to me.

I reuse the reverse analysis of my superclass, but on the dependants of a `StDependantsAnalysis` instead of the packages of an existing relation graph.

## Life cycle

1. `StPackageDependantsPresenter class>>#onPackagesNamed:` creates me on a `StDependantsAnalysis`.
2. My refresh button sends `#reset` to the analysis and rebuilds my tree.

## Variables

### Instance variables

- **analysis** (`StDependantsAnalysis`): the analysis I show. I ask it for the relation graph instead of using the one of my superclass.
"
Class {
	#name : 'StDependantsTreePresenter',
	#superclass : 'StReverseTreePresenter',
	#instVars : [
		'analysis'
	],
	#category : 'NewTools-DependencyAnalyser-UI-Core',
	#package : 'NewTools-DependencyAnalyser-UI',
	#tag : 'Core'
}

{ #category : 'accessing' }
StDependantsTreePresenter >> analysis [

	^ analysis
]

{ #category : 'private' }
StDependantsTreePresenter >> buildRoots [

	| wrappers |
	wrappers := analysis packages collect: [ :package | package asDependentPackageWrapperOn: self relationGraph ].
	self tree roots: (self nodesFor: wrappers asSortedCollection).
	self updatePackageLabel
]

{ #category : 'actions' }
StDependantsTreePresenter >> refresh [

	analysis reset.
	self buildRoots
]

{ #category : 'accessing' }
StDependantsTreePresenter >> relationGraph [

	^ analysis relationGraph
]

{ #category : 'initialization' }
StDependantsTreePresenter >> setModelBeforeInitialization: aDependantsAnalysis [

	analysis := aDependantsAnalysis
]

{ #category : 'private' }
StDependantsTreePresenter >> updatePackageLabel [

	packageLabel label: ('{1} package(s) depend on {2}' format: {
		 analysis dependantNames size.
		 (', ' join: analysis packageNames) })
]

{ #category : 'accessing' }
StDependantsTreePresenter >> windowTitle [

	^ 'Dependants of ' , (', ' join: analysis packageNames)
]
