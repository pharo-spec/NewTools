"
I visit the events of an Epicea log and answer, for each one, the collection of label presenters that describes it in a row of `EpLogBrowserPresenter`.

The names of behaviors are in bold, the words that describe the operation have the `dim` style, and the rest uses the default style.

## Variables

### Instance variables

- **rowPresenter** (`EpEntryRowPresenter`): the row that owns the labels I create.
"
Class {
	#name : 'EpLabelVisitor',
	#superclass : 'EpEntryContentVisitor',
	#instVars : [
		'rowPresenter'
	],
	#category : 'NewTools-Epicea-Visitors',
	#package : 'NewTools-Epicea',
	#tag : 'Visitors'
}

{ #category : 'private' }
EpLabelVisitor >> displayBehavior: aString [

	^ { (rowPresenter newLabel
		   label: aString;
		   displayBold: [ true ];
		   yourself) }
]

{ #category : 'private' }
EpLabelVisitor >> displayBehavior: aClassName method: aSelector [

	^ (self displayBehavior: aClassName), (self displayOperation: '»'), (self displayString: aSelector)
]

{ #category : 'private' }
EpLabelVisitor >> displayBehaviorComment: aClassName [

	^ (self displayBehavior: aClassName), (self displayOperation: 'comment')
]

{ #category : 'private' }
EpLabelVisitor >> displayBrowserOperation: aBrowserOperationEvent [

	^ self displayOperation: (
		String streamContents: [ :stream |
			stream nextPutAll: aBrowserOperationEvent title ])
]

{ #category : 'private' }
EpLabelVisitor >> displayClass: aClassName protocol: aProtocolName [

	^ (self displayBehavior: aClassName), (self displayOperation: 'protocol'), (self displayString: aProtocolName)
]

{ #category : 'private' }
EpLabelVisitor >> displayOperation: aString [

	^ { (rowPresenter newLabel
		   label: aString;
		   addStyle: 'dim';
		   yourself) }
]

{ #category : 'private' }
EpLabelVisitor >> displayPackage: aPackageName [

	^ (self displayOperation: 'Package') , (self displayString: aPackageName asString)
]

{ #category : 'private' }
EpLabelVisitor >> displayString: aString [

	^ { (rowPresenter newLabel
		   label: aString;
		   yourself) }
]

{ #category : 'private' }
EpLabelVisitor >> displayTag: aTagName inPackage: aPackageName [

	^ (self displayOperation: 'Tag') , (self displayString: aTagName) , (self displayOperation: ' in package') , (self displayString: aPackageName)
]

{ #category : 'accessing' }
EpLabelVisitor >> rowPresenter: aPresenter [

	rowPresenter := aPresenter
]

{ #category : 'visitor' }
EpLabelVisitor >> visitBehaviorCommentChange: aChange [

	^ self displayBehaviorComment: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitBehaviorCopy: aClassCopy [

	^ (self displayBehavior: aClassCopy definition name), (self displayOperation: 'copyNamed:'), (self displayBehavior: '#', aClassCopy newName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitBehaviorNameChange: aClassRenamedChange [

	^	(self displayOperation: 'Rename'),
		(self displayBehavior: aClassRenamedChange oldName),
		(self displayOperation: 'as'),
		(self displayString: aClassRenamedChange newName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitBehaviorRepackagedChange: aBehaviorRepackagedChange [

	^ (self displayOperation: 'Move ') , (self displayBehavior: aBehaviorRepackagedChange behaviorAffectedName) , (self displayOperation: 'from ')
	  , (self displayTag: aBehaviorRepackagedChange oldTagName inPackage: aBehaviorRepackagedChange oldPackageName) , (self displayOperation: ' to ')
	  , (self displayTag: aBehaviorRepackagedChange newTagName inPackage: aBehaviorRepackagedChange newPackageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitClassChange: aChange [

	^ self displayBehavior: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitEvent: anEvent [

	^ self displayString: ''
]

{ #category : 'visitor' }
EpLabelVisitor >> visitExpressionEvaluation: anExpressionEvaluation [

	^ (self displayOperation: 'DoIt:'), (self displayString:
		(anExpressionEvaluation expression printStringLimitedTo: 50)
			withSeparatorsCompacted)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitMethodAddition: aMethodCreatedChange [

	^ self
		displayBehavior: aMethodCreatedChange behaviorAffectedName
		method: aMethodCreatedChange methodAdded selector
]

{ #category : 'visitor' }
EpLabelVisitor >> visitMethodModification: aMethodModified [

	^ self
		displayBehavior: aMethodModified behaviorAffectedName
		method: aMethodModified oldMethod selector
]

{ #category : 'visitor' }
EpLabelVisitor >> visitMethodRemoval: aMethodRemoved [

	^ self
		displayBehavior: aMethodRemoved behaviorAffectedName
		method: aMethodRemoved methodRemoved selector
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageAddition: aPackageAddition [

	^ self displayPackage: aPackageAddition packageName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageRemoval: aPackageRemoval [

	^ self displayPackage: aPackageRemoval packageName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageRename: aPackageRename [

	^ (self displayOperation: 'Rename package') , (self displayString: aPackageRename oldPackageName) , (self displayOperation: 'as')
	  , (self displayString: aPackageRename newPackageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageTagAddition: aPackageTagAddition [

	^ self displayTag: aPackageTagAddition tagName inPackage: aPackageTagAddition packageName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageTagRemoval: aPackageTagRemoval [

	^ self displayTag: aPackageTagRemoval tagName inPackage: aPackageTagRemoval packageName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitPackageTagRename: aPackageTagRename [

	^ (self displayOperation: 'Rename tag') , (self displayString: aPackageTagRename oldTagName) , (self displayOperation: 'as')
	  , (self displayString: aPackageTagRename newTagName) , (self displayOperation: 'in package') , (self displayString: aPackageTagRename packageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitProtocolAddition: aProtocolChange [

	^ self displayClass: aProtocolChange behaviorAffectedName protocol: aProtocolChange protocol
]

{ #category : 'visitor' }
EpLabelVisitor >> visitProtocolRemoval: aProtocolChange [

	^ self displayClass: aProtocolChange behaviorAffectedName protocol: aProtocolChange protocol
]

{ #category : 'visitor' }
EpLabelVisitor >> visitRedo: aRedoEvent [

	^ self displayBrowserOperation: aRedoEvent
]

{ #category : 'visitor' }
EpLabelVisitor >> visitRefactoring: aRefactoring [

	^  (self displayOperation: 'Refactoring: '),
		(self displayString: (String streamContents: [ :aStream |
			aRefactoring summaryOn: aStream ]))
]

{ #category : 'visitor' }
EpLabelVisitor >> visitSessionEnd: anEvent [

	^ (self displayOperation: 'End:'),
		(self displayString: anEvent imageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitSessionSnapshot: anEvent [

	^ (self displayOperation: 'Snapshot:'),
		(self displayString: anEvent imageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitSessionStart: anEvent [

	^ (self displayOperation: 'Start:'),
		(self displayString: anEvent imageName)
]

{ #category : 'visitor' }
EpLabelVisitor >> visitTraitChange: aChange [

	^ self displayBehavior: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpLabelVisitor >> visitUndo: anUndoEvent [

	^ self displayBrowserOperation: anUndoEvent
]
