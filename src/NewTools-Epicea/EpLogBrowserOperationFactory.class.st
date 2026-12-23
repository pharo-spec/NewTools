"
I implement behavior to apply and revert code changes. 

Important Note: My #entries are expected to be ordered as ""the oldest first"" (as in EpLog>>entries).
"
Class {
	#name : 'EpLogBrowserOperationFactory',
	#superclass : 'Object',
	#instVars : [
		'entries',
		'errorHandlerBlock',
		'logBrowserModel'
	],
	#category : 'NewTools-Epicea-Integration',
	#package : 'NewTools-Epicea',
	#tag : 'Integration'
}

{ #category : 'public' }
EpLogBrowserOperationFactory >> applyCodeChanges [
	"Note: This method is intended to be used from EpLogBrowser's preview mode, where the code changes were previously transformed at #newApplyPreviewLog."

	self
		trigger: [
			self entries do: [:each |
				self handleErrorDuring: [
					each content applyCodeChange ]]]
		with: self newApplyEvent
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> applyCompleteRefactoring [

	| refactoringEntry refactoring |
	refactoringEntry := self entries first. "Refactorings are applied one at time"
	refactoring := refactoringEntry content asRBRefactoring.

	self applyRBRefactoring: refactoring
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> applyPropagateRefactoring [

	| refactoringEntry refactoring |
	refactoringEntry := self entries first. "Refactorings are applied one at time"
	refactoring := EpRBPropagateRefactoring target: refactoringEntry content asRBRefactoring.

	self applyRBRefactoring: refactoring
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> applyRBRefactoring: aRBRefactoring [

	self error: 'This function is currently not supported'
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> baseBehaviorNameOf: aBehaviorName [

	| name |
	aBehaviorName ifNil: [ ^ nil ].
	name := aBehaviorName asString.
	(name endsWith: ' classTrait') ifTrue: [
		^ (name allButLast: ' classTrait' size) asSymbol ].
	(name endsWith: ' class') ifTrue: [
		^ (name allButLast: ' class' size) asSymbol ].
	^ aBehaviorName asSymbol
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> entries [
	^ entries
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> entries: aCollection [
	"Important Note: My #entries must be sorted the oldest first."

	entries := aCollection
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> errorHandlerBlock [
	^ errorHandlerBlock
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> errorHandlerBlock: aBlock [
	errorHandlerBlock := aBlock
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> events [

	^ self entries collect: [:each | each content ]
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> eventsSinceSnapshot: previewEventsTheOldestFirst [
	"TODO: move method"

	| aLog filter |
	aLog := EpLog newWithStore: (OmMemoryStore withAllContents: previewEventsTheOldestFirst).
	logBrowserModel := EpLogBrowserPresenter newWithLog: aLog.
	filter := EpSinceLastSnapshotCodeChangeFilter new
		logBrowserModel: logBrowserModel;
		yourself.
	^ aLog entries
		select: [ :each | filter accepts: each ]
		thenCollect: [ :each | each content ]
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> handleErrorDuring: aBlock [
	"TODO: do not catch *all* Errors.
	This error handler exists as a workaround to skip any unexpected error when applying or reverting a code change from GUI.
	For example, when user reverts the protocol addition of a protocol that is already not present, and such action signals an unexpected error. The error in such case should be avoided via testing API.
	
	Rebutal: If you silent all errors, you will never fix the one you can fix, and you will silently ignore the ones that the user need to catch.
	"

	aBlock value
"		on: Error
		do: self errorHandlerBlock"
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> latestEventsFrom: previewEventsTheOldestFirst [
	"TODO: move method"

	| aLog filter |
	aLog := EpLog newWithStore: (OmMemoryStore withAllContents: previewEventsTheOldestFirst).
	logBrowserModel := EpLogBrowserPresenter newWithLog: aLog.
	filter := EpLatestCodeChangeFilter new
		logBrowserModel: logBrowserModel;
		yourself.
	^ aLog entries
		select: [ :each | filter accepts: each ]
		thenCollect: [ :each | each content ]
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> logBrowserModel [
	^ logBrowserModel
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> logBrowserModel: aBrowser [
	logBrowserModel := aBrowser
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> newApplyEvent [

	^ EpRedo forAll: (self theLog referencesToAll: self entries)
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> newApplyPreviewLog [

	| events |
	events := self latestEventsFrom: self events.

	events := events flatCollect: [:each |
		each previewedApplyEvents ].

	events := self sortEventsForApply: events.

	^ EpLog newWithEvents: events
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> newRevertEvent [

	^ EpUndo forAll: (self theLog referencesToAll: self entries)
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> newRevertPreviewLog [

	| events |
	events := self latestEventsFrom: self events reversed.

	events := events flatCollect: [:each |
		each asRevertedCodeChange previewedApplyEvents ].

	events := self sortEventsForApply: events.

	^ EpLog newWithEvents: events
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> packageNameOf: aPackageOrString [

	aPackageOrString ifNil: [ ^ nil ].
	^ (aPackageOrString isString
		ifTrue: [ aPackageOrString ]
		ifFalse: [ aPackageOrString name ]) asSymbol
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> providedKeysForApplyEvent: anEvent [

	(anEvent isKindOf: EpPackageAddition) ifTrue: [
		^ (self packageNameOf: anEvent packageName)
			ifNil: [ #(  ) ]
			ifNotNil: [ :pkg | { { #package . pkg } } ] ].
	((anEvent isKindOf: EpClassAddition)
		or: [ (anEvent isKindOf: EpClassModification)
		or: [ (anEvent isKindOf: EpTraitAddition)
		or: [ anEvent isKindOf: EpTraitModification ] ] ]) ifTrue: [
		^ (self baseBehaviorNameOf: anEvent behaviorAffectedName)
			ifNil: [ #(  ) ]
			ifNotNil: [ :name | { { #behavior . name } } ] ].
	^ #(  )
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> requiredKeysForApplyEvent: anEvent [

	| keys |
	keys := OrderedCollection new.
	(anEvent isKindOf: EpPackageTagAddition) ifTrue: [
		(self packageNameOf: anEvent packageName) ifNotNil: [ :pkg | keys add: { #package . pkg } ].
		^ keys ].
	((anEvent isKindOf: EpClassAddition) or: [ anEvent isKindOf: EpClassModification ]) ifTrue: [
		| behavior |
		(self packageNameOf: anEvent affectedPackageName) ifNotNil: [ :pkg | keys add: { #package . pkg } ].
		behavior := anEvent behaviorAffected.
		behavior ifNotNil: [
			(self baseBehaviorNameOf: behavior superclassName) ifNotNil: [ :superName |
				keys add: { #behavior . superName } ].
			(self traitNamesOf: behavior) do: [ :traitName |
				(self baseBehaviorNameOf: traitName) ifNotNil: [ :name |
					keys add: { #behavior . name } ] ] ].
		^ keys ].
	((anEvent isKindOf: EpTraitAddition) or: [ anEvent isKindOf: EpTraitModification ]) ifTrue: [
		(self packageNameOf: anEvent affectedPackageName) ifNotNil: [ :pkg | keys add: { #package . pkg } ].
		(self traitNamesOf: anEvent behaviorAffected) do: [ :traitName |
			(self baseBehaviorNameOf: traitName) ifNotNil: [ :name |
				keys add: { #behavior . name } ] ].
		^ keys ].
	(anEvent isEpMethodChange
		or: [ anEvent isEpProtocolChange
		or: [ (anEvent isKindOf: EpBehaviorCommentChange)
		or: [ anEvent isKindOf: EpBehaviorRepackagedChange ] ] ]) ifTrue: [
		(self baseBehaviorNameOf: anEvent behaviorAffectedName) ifNotNil: [ :name |
			keys add: { #behavior . name } ].
		(anEvent isKindOf: EpBehaviorRepackagedChange) ifTrue: [
			(self packageNameOf: anEvent newPackageName) ifNotNil: [ :pkg | keys add: { #package . pkg } ] ].
		^ keys ].
	^ keys
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> revertCodeChanges [

	self
		trigger: [
			self entries reverseDo: [:each |
				self handleErrorDuring: [
					each content asRevertedCodeChange applyCodeChange ]]]
		with: self newRevertEvent
]

{ #category : 'public' }
EpLogBrowserOperationFactory >> revertCodeChangesInPreviewMode [
	"Note: This method is intended to be used from EpLogBrowser's preview mode, where the code changes were previously transformed at #newRevertPreviewLog. That's why here the transformed code changes are simply applied as if was a redo (apply) operation and not as an undo (revert)."

	self
		trigger: [
			self entries do: [:each |
				self handleErrorDuring: [
					each content applyCodeChange ]]]
		with: self newRevertEvent
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> sortEventsForApply: aCollection [
	"Stably topologically sort previewed apply events so that providers
	(packages, traits, superclasses, behaviors) precede events that depend on them,
	while preserving original chronological order among independent events."

	| events count providers dependents inDegree ready sorted |
	events := aCollection asArray.
	count := events size.
	count <= 1 ifTrue: [ ^ aCollection ].

	providers := Dictionary new.
	events withIndexDo: [ :event :index |
		(self providedKeysForApplyEvent: event) do: [ :key |
			providers at: key ifAbsentPut: [ index ] ] ].

	dependents := Array new: count.
	1 to: count do: [ :i | dependents at: i put: OrderedCollection new ].
	inDegree := Array new: count withAll: 0.

	events withIndexDo: [ :event :index |
		| seenProviders |
		seenProviders := Set new.
		(self requiredKeysForApplyEvent: event) do: [ :key |
			providers at: key ifPresent: [ :providerIndex |
				(providerIndex ~= index and: [ (seenProviders includes: providerIndex) not ]) ifTrue: [
					seenProviders add: providerIndex.
					(dependents at: providerIndex) add: index.
					inDegree at: index put: (inDegree at: index) + 1 ] ] ] ].

	ready := SortedCollection new.
	1 to: count do: [ :i |
		(inDegree at: i) = 0 ifTrue: [ ready add: i ] ].

	sorted := OrderedCollection new: count.
	[ ready isEmpty ] whileFalse: [
		| current |
		current := ready removeFirst.
		sorted add: (events at: current).
		(dependents at: current) do: [ :dependentIndex |
			| nextDegree |
			nextDegree := (inDegree at: dependentIndex) - 1.
			inDegree at: dependentIndex put: nextDegree.
			nextDegree = 0 ifTrue: [ ready add: dependentIndex ] ] ].

	sorted size < count ifTrue: [
		1 to: count do: [ :i |
			(inDegree at: i) > 0 ifTrue: [ sorted add: (events at: i) ] ] ].

	^ sorted
]

{ #category : 'accessing' }
EpLogBrowserOperationFactory >> theLog [

	^ logBrowserModel theLog
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> traitNamesOf: aBehaviorDefinition [

	| source |
	aBehaviorDefinition ifNil: [ ^ #(  ) ].
	source := aBehaviorDefinition traitCompositionSource.
	(source isNil or: [ source isEmpty or: [ source = '{}' ] ]) ifTrue: [ ^ #(  ) ].
	^ aBehaviorDefinition traitNames
]

{ #category : 'private' }
EpLogBrowserOperationFactory >> trigger: aBlock with: anEpLogBrowserOperation [

	^ anEpLogBrowserOperation doInJob: aBlock
]
