"
I collect the dependency keys provided and required by an EpEvent when ordering previewed apply/revert events.
"
Class {
	#name : 'EpApplyDependencyVisitor',
	#superclass : 'Object',
	#traits : 'EpTCodeChangeVisitor',
	#classTraits : 'EpTCodeChangeVisitor classTrait',
	#instVars : [
		'providedKeys',
		'requiredKeys'
	],
	#category : 'NewTools-Epicea-Visitors',
	#package : 'NewTools-Epicea',
	#tag : 'Visitors'
}

{ #category : 'private' }
EpApplyDependencyVisitor >> addProvidedBehavior: aBehaviorName [

	providedKeys add: { #behavior . (self baseBehaviorNameOf: aBehaviorName) }
]

{ #category : 'private' }
EpApplyDependencyVisitor >> addProvidedPackage: aPackageOrString [

	(self packageNameOf: aPackageOrString) ifNotNil: [ :pkg |
		providedKeys add: { #package . pkg } ]
]

{ #category : 'private' }
EpApplyDependencyVisitor >> addRequiredBehavior: aBehaviorName [

	requiredKeys add: { #behavior . (self baseBehaviorNameOf: aBehaviorName) }
]

{ #category : 'private' }
EpApplyDependencyVisitor >> addRequiredPackage: aPackageOrString [

	(self packageNameOf: aPackageOrString) ifNotNil: [ :pkg |
		requiredKeys add: { #package . pkg } ]
]

{ #category : 'private' }
EpApplyDependencyVisitor >> addRequiredTraitsOf: aBehaviorDefinition [

	| source |
	aBehaviorDefinition ifNil: [ ^ self ].
	source := aBehaviorDefinition traitCompositionSource.
	(source isNil or: [ source isEmpty or: [ source = '{}' ] ]) ifTrue: [ ^ self ].
	aBehaviorDefinition traitNames do: [ :traitName |
		self addRequiredBehavior: traitName ]
]

{ #category : 'private' }
EpApplyDependencyVisitor >> baseBehaviorNameOf: aBehaviorName [

	| name |
	name := aBehaviorName asString.
	(name endsWith: ' classTrait') ifTrue: [
		^ (name allButLast: ' classTrait' size) asSymbol ].
	(name endsWith: ' class') ifTrue: [
		^ (name allButLast: ' class' size) asSymbol ].
	^ aBehaviorName asSymbol
]

{ #category : 'accessing' }
EpApplyDependencyVisitor >> collectFor: anEvent [

	providedKeys := OrderedCollection new.
	requiredKeys := OrderedCollection new.
	anEvent accept: self.
	^ self
]

{ #category : 'private' }
EpApplyDependencyVisitor >> packageNameOf: aPackageOrString [

	aPackageOrString ifNil: [ ^ nil ].
	^ (aPackageOrString isString
		ifTrue: [ aPackageOrString ]
		ifFalse: [ aPackageOrString name ]) asSymbol
]

{ #category : 'accessing' }
EpApplyDependencyVisitor >> providedKeys [

	^ providedKeys
]

{ #category : 'accessing' }
EpApplyDependencyVisitor >> requiredKeys [

	^ requiredKeys
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitBehaviorCommentChange: aChange [

	self addRequiredBehavior: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitBehaviorRepackagedChange: aChange [

	self addRequiredBehavior: aChange behaviorAffectedName.
	self addRequiredPackage: aChange newPackageName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitClassAddition: aChange [

	self visitClassCreationOrModification: aChange
]

{ #category : 'private' }
EpApplyDependencyVisitor >> visitClassCreationOrModification: aChange [

	| behavior |
	self addProvidedBehavior: aChange behaviorAffectedName.
	self addRequiredPackage: aChange affectedPackageName.
	behavior := aChange behaviorAffected.
	behavior ifNil: [ ^ self ].
	behavior superclassName ifNotNil: [ :superName |
		self addRequiredBehavior: superName ].
	self addRequiredTraitsOf: behavior
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitClassModification: aChange [

	self visitClassCreationOrModification: aChange
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitCodeChange: aChange [
	"Default: no dependency keys"
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitEvent: anEvent [
	"Default: no dependency keys"
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitMethodChange: aChange [

	self addRequiredBehavior: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitPackageAddition: aChange [

	self addProvidedPackage: aChange packageName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitPackageTagAddition: aChange [

	self addRequiredPackage: aChange packageName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitProtocolChange: aChange [

	self addRequiredBehavior: aChange behaviorAffectedName
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitTraitAddition: aChange [

	self visitTraitCreationOrModification: aChange
]

{ #category : 'private' }
EpApplyDependencyVisitor >> visitTraitCreationOrModification: aChange [

	self addProvidedBehavior: aChange behaviorAffectedName.
	self addRequiredPackage: aChange affectedPackageName.
	self addRequiredTraitsOf: aChange behaviorAffected
]

{ #category : 'visitor' }
EpApplyDependencyVisitor >> visitTraitModification: aChange [

	self visitTraitCreationOrModification: aChange
]
