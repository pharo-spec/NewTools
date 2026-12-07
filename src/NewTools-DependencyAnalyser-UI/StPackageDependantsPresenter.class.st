"
I am the window showing the packages of the image that depend on some packages: a `StDependantsTreePresenter` on the left and a browser on the right.

## Life cycle

1. `ClyOpenDependantsBrowserCommand` opens me on the packages selected in the system browser, with `StPackageDependantsPresenter class>>#onPackagesNamed:`.
2. I create the `StDependantsAnalysis` of the packages and the tree presenter showing it, which is my model.
"
Class {
	#name : 'StPackageDependantsPresenter',
	#superclass : 'StPackageAnalyzerPresenter',
	#category : 'NewTools-DependencyAnalyser-UI-Core',
	#package : 'NewTools-DependencyAnalyser-UI',
	#tag : 'Core'
}

{ #category : 'instance creation' }
StPackageDependantsPresenter class >> onPackagesNamed: aCollection [
	"Answer a window showing the packages of the image that depend on the packages named in aCollection."

	^ self on: (StDependantsTreePresenter on: (StDependantsAnalysis onPackagesNamed: aCollection))
]

{ #category : 'accessing' }
StPackageDependantsPresenter >> windowTitle [

	^ self model windowTitle
]
