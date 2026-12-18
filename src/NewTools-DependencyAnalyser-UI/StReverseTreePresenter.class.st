"
I show the users of some packages: each root of my tree is a package, its children are the packages using it, and the children of a user are its dependencies to the root package: references, inheritance, extensions... Selecting a node selects it in the browser next to me.

My model is a reverse analysis, a `StReverseAnalysis` or a `StDependantsAnalysis`. It gives me the root packages, the relation graph where I find their users, the label above my tree and my window title.

## Life cycle

1. `StDependencyTreePresenter>>#actionOnReverseAnalysis` creates me with `StReverseTreePresenter class>>#onRelationGraph:`, on the relation graph of a dependency analysis. `StPackageAnalyzerPresenter class>>#onDependantsOfPackagesNamed:` creates me on a `StDependantsAnalysis`.
2. A `StPackageDependenciesPresenter` shows me next to a browser.
3. My refresh button sends `#reset` to the analysis and rebuilds my tree.

## Variables

### Instance variables

- **packageLabel** (`SpLabelPresenter`): the summary of the analysis, above the tree.
- **analysis** (`StReverseAnalysis`): the analysis I show.
"
Class {
	#name : 'StReverseTreePresenter',
	#superclass : 'StPackageTreePresenter',
	#instVars : [
		'packageLabel',
		'analysis'
	],
	#category : 'NewTools-DependencyAnalyser-UI-Core',
	#package : 'NewTools-DependencyAnalyser-UI',
	#tag : 'Core'
}

{ #category : 'instance creation' }
StReverseTreePresenter class >> onRelationGraph: aRelationGraph [
	^ self on: (StReverseAnalysis onRelationGraph: aRelationGraph)
]

{ #category : 'accessing' }
StReverseTreePresenter >> analysis [

	^ analysis
]

{ #category : 'private' }
StReverseTreePresenter >> buildRoots [
	| collectionOfWrapper |
	collectionOfWrapper := analysis rootPackages
		collect: [ :package | package asDependentPackageWrapperOn: self relationGraph ].

	self tree roots: (self nodesFor: collectionOfWrapper asSortedCollection).
	self updatePackageLabel
]

{ #category : 'initialization' }
StReverseTreePresenter >> connectPresenters [

	super connectPresenters.
	tree whenSelectedItemChangedDo: [ :item |
		item ifNotNil: [
			self tree selectedItem selectInBrowser ] ]
]

{ #category : 'layout' }
StReverseTreePresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: buttonRefresh expand: false;
		  add: packageLabel expand: false;
		  add: tree;
		  yourself
]

{ #category : 'initialization' }
StReverseTreePresenter >> dependencyActions [

	^ SpActionGroup new 
		beDisplayedAsGroup;
		addActionWith: [ :action | action 
			name: 'Browse dependencies from class';
			actionEnabled: [ self areClassToDependencyNodes: self selectedItemsFromTree ];
			action: [ self doOpenTreeForSelection ] ];
		yourself
]

{ #category : 'actions' }
StReverseTreePresenter >> doOpenCycleDetection [
	| selectedPackageNames |
	
	selectedPackageNames := self selectedItemsFromTree 
		collect: [ :packageNode | packageNode packageName ].
	
	(StCycleDetectionPresenter onPackagesNamed: selectedPackageNames) open
]

{ #category : 'actions' }
StReverseTreePresenter >> doOpenPackagesDepensencies [
	| selectedPackageNames |
				
	selectedPackageNames := self selectedItemsFromTree 
		collect: [ :packageNode | packageNode packageName ].
	
	(StPackageDependenciesPresenter onPackagesNamed: selectedPackageNames) open
]

{ #category : 'actions' }
StReverseTreePresenter >> doOpenTreeForSelection [
	| namesOfSelected |

	namesOfSelected := self selectedItemsFromTree 
		collect: [ :package | package content theClass ].
	self openTreeFor: namesOfSelected
]

{ #category : 'initialization' }
StReverseTreePresenter >> initializePresenters [

	super initializePresenters.

	tree actions: self treeActions.
	packageLabel := self newLabel label: 'Analysis of packages'.
	self buildRoots
]

{ #category : 'private' }
StReverseTreePresenter >> nodesFor: anItemList [
	^ anItemList collect:
		[ :each |
		StReversePackageNode new
						content: each;
						treeModelParent: self;
						browser: self browser;
						cycle: false;
						yourself ]
]

{ #category : 'initialization' }
StReverseTreePresenter >> packageActions [
	
	^ SpActionGroup new
		beDisplayedAsGroup;
		addActionWith: [ :action | action 
			name: 'Browse scoped references';
			actionEnabled: [ self arePackageNodes: self selectedItemsFromTree ];
			action: [ self doOpenPackagesDepensencies ] ];
		addActionWith: [ :action | action 
			name: 'Find cycles among packages';
			actionEnabled: [ 
				(self arePackageNodes: self selectedItemsFromTree)
				and: [ self selectedItemsFromTree size > 1 ] ];
			action: [ self doOpenCycleDetection ] ];
		yourself
]

{ #category : 'actions' }
StReverseTreePresenter >> refresh [

	analysis reset.
	self buildRoots
]

{ #category : 'accessing' }
StReverseTreePresenter >> relationGraph [
	^ analysis relationGraph
]

{ #category : 'accessing - model' }
StReverseTreePresenter >> setModelBeforeInitialization: aReverseAnalysis [
	analysis := aReverseAnalysis
]

{ #category : 'initialization' }
StReverseTreePresenter >> treeActions [
	| menu |

	menu := SpActionGroup new.
	menu add: self packageActions.
	menu add: self dependencyActions.
	menu add: (SpDynamicActionGroup new 
		beDisplayedAsSubMenu;
		name: 'Node';
		description: 'Special actions for node';
		with: [ :aGroup | 
			self selectedItemsFromTree size = 1 
				ifTrue: [ self selectedItemsFromTree first addMenuActionsOn: aGroup ] ];
		yourself).
	
	^ menu
	
]

{ #category : 'private' }
StReverseTreePresenter >> updatePackageLabel [
	packageLabel label: analysis summary
]

{ #category : 'accessing' }
StReverseTreePresenter >> windowTitle [

	^ analysis windowTitle
]
