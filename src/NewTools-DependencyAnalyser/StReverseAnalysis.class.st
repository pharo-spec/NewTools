"
I represent a reverse analysis of package dependencies: some root packages, and for each of them the packages of a `StPackageRelationGraph` that use it.

`StReverseTreePresenter` shows me: it asks me for `#rootPackages`, for `#relationGraph` to find the users of each root, for `#summary` and `#windowTitle` to describe the analysis, and sends me `#reset` when the user refreshes it.

My roots are all the dependencies of the packages of my relation graph. `StDependantsAnalysis` uses other roots and builds its own relation graph.

## Life cycle

1. `StReverseTreePresenter class>>#onRelationGraph:` creates me on the relation graph of a dependency analysis, which `StDependencyTreePresenter>>#actionOnReverseAnalysis` passes.
2. `#reset` computes the relation graph again with the current code of the image.

## Variables

### Instance variables

- **relationGraph** (`StPackageRelationGraph`): the dependencies of the packages analysed.
"
Class {
	#name : 'StReverseAnalysis',
	#superclass : 'Object',
	#instVars : [
		'relationGraph'
	],
	#category : 'NewTools-DependencyAnalyser-Core',
	#package : 'NewTools-DependencyAnalyser',
	#tag : 'Core'
}

{ #category : 'instance creation' }
StReverseAnalysis class >> onRelationGraph: aRelationGraph [
	"Answer a reverse analysis of the packages of aRelationGraph."

	^ self new
		  relationGraph: aRelationGraph;
		  yourself
]

{ #category : 'accessing' }
StReverseAnalysis >> relationGraph [

	^ relationGraph
]

{ #category : 'accessing' }
StReverseAnalysis >> relationGraph: aRelationGraph [

	relationGraph := aRelationGraph
]

{ #category : 'actions' }
StReverseAnalysis >> reset [
	"Compute the dependencies again with the current code of the image."

	self relationGraph refreshGraph
]

{ #category : 'accessing' }
StReverseAnalysis >> rootPackages [
	"Answer the packages whose users I show."

	^ self relationGraph allDependentPackagesFromSeenPackages
]

{ #category : 'accessing' }
StReverseAnalysis >> summary [
	"Answer a short description of my result, for the label above the tree."

	^ 'Analysis of {1} package(s)' format: { self rootPackages size }
]

{ #category : 'accessing' }
StReverseAnalysis >> windowTitle [

	^ 'Package Dependencies Reverse Analysis'
]
