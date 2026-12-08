"
I represent the analysis of the dependants of some packages: the packages that depend on them.

I am a reverse analysis whose root packages are the analysed packages. I find the dependants with a `StDependencyChecker`, among candidate packages that are all the packages of the image by default. Then I build a `StPackageRelationGraph` on the dependants, so that their dependencies to the analysed packages can be browsed. Both are computed on first use and again after `#reset`.

## Life cycle

1. `StPackageAnalyzerPresenter class>>#onDependantsOfPackagesNamed:` creates me with `StDependantsAnalysis class>>#onPackagesNamed:`.
2. `StReverseTreePresenter` asks me for `#rootPackages` to build the roots of its tree, and for `#relationGraph` to find the users of each package.
3. Its refresh button sends me `#reset`.

## Implementation Notes

Finding the dependants computes the dependencies of every candidate package, which takes several seconds on a whole image. A progress bar shows it.

## Variables

### Instance variables

- **packageNames** (`Collection of String`): the names of the analysed packages.
- **candidatePackageNames** (`Collection of String`): the names of the packages among which the dependants are searched.

The relation graph inherited from `StReverseAnalysis` is nil until it is first asked for and after a reset.
"
Class {
	#name : 'StDependantsAnalysis',
	#superclass : 'StReverseAnalysis',
	#instVars : [
		'packageNames',
		'candidatePackageNames'
	],
	#category : 'NewTools-DependencyAnalyser-Core',
	#package : 'NewTools-DependencyAnalyser',
	#tag : 'Core'
}

{ #category : 'instance creation' }
StDependantsAnalysis class >> onPackagesNamed: aCollection [
	"Answer an analysis of the packages of the image depending on the packages named in aCollection."

	^ self onPackagesNamed: aCollection among: self packageOrganizer packageNames
]

{ #category : 'instance creation' }
StDependantsAnalysis class >> onPackagesNamed: aCollection among: candidateNames [
	"Answer an analysis of the packages named in candidateNames depending on the packages named in aCollection."

	^ self new
		  packageNames: aCollection;
		  candidatePackageNames: candidateNames;
		  yourself
]

{ #category : 'private' }
StDependantsAnalysis >> buildRelationGraph [
	"The checker warns about stale manually resolved dependencies in the manifests of the packages it analyses. They are not about the dependants we look for, so they do not stop the analysis."

	^ [
		  (StPackageRelationGraph onPackagesNamed: self computeDependantNames)
			  build;
			  yourself ] on: StPotentialOutDatedDependencyWarning , StUnknownManuallyResolvedPackage do: [ :warning | warning resume ]
]

{ #category : 'accessing' }
StDependantsAnalysis >> candidatePackageNames: aCollection [

	candidatePackageNames := aCollection collect: [ :packageName | packageName asString ]
]

{ #category : 'private' }
StDependantsAnalysis >> computeDependantNames [

	| checker dependantNames |
	checker := StDependencyChecker new.
	dependantNames := OrderedCollection new.
	candidatePackageNames
		do: [ :candidateName | ((checker dependenciesOf: candidateName) includesAny: packageNames) ifTrue: [ dependantNames add: candidateName ] ]
		displayingProgress: [ :candidateName | 'Looking for the dependants in ' , candidateName ].
	^ dependantNames
]

{ #category : 'accessing' }
StDependantsAnalysis >> dependantNames [
	"Answer the names of the packages depending on at least one of the analysed packages."

	^ self relationGraph seenPackagesName
]

{ #category : 'accessing' }
StDependantsAnalysis >> packageNames [

	^ packageNames
]

{ #category : 'accessing' }
StDependantsAnalysis >> packageNames: aCollection [

	packageNames := aCollection collect: [ :packageName | packageName asString ]
]

{ #category : 'accessing' }
StDependantsAnalysis >> relationGraph [

	^ relationGraph ifNil: [ relationGraph := self buildRelationGraph ]
]

{ #category : 'actions' }
StDependantsAnalysis >> reset [
	"Forget the dependants, so that they are computed again with the current code of the image."

	relationGraph := nil
]

{ #category : 'accessing' }
StDependantsAnalysis >> rootPackages [
	"Answer the analysed packages, taken from the relation graph so that the dependencies of the dependants point to them."

	^ packageNames collect: [ :packageName | self relationGraph packageNamed: packageName ifAbsent: [ StPackage onPackageNamed: packageName ] ]
]

{ #category : 'accessing' }
StDependantsAnalysis >> summary [

	^ '{1} package(s) depend on {2}' format: {
		  self dependantNames size.
		  (', ' join: self packageNames) }
]

{ #category : 'accessing' }
StDependantsAnalysis >> windowTitle [

	^ 'Dependants of ' , (', ' join: self packageNames)
]
