"
Provides a Spec presenter with:

- A label
- An input text displaying a directory.
- A button to select a directory which will update the input text when changed.

"
Class {
	#name : 'StLabeledSettingDirectorySelectionPresenter',
	#superclass : 'StLabeledSettingPresenter',
	#instVars : [
		'selectButtonPresenter',
		'initialFolder'
	],
	#classVars : [
		'LastSelectedFolder'
	],
	#category : 'NewTools-SettingsBrowser-Widgets',
	#package : 'NewTools-SettingsBrowser',
	#tag : 'Widgets'
}

{ #category : 'examples' }
StLabeledSettingDirectorySelectionPresenter class >> example [

	^ (self 
		label: 'Label Example' 
		input: SpTextPresenter new
		description: 'Description string') open

]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter class >> lastSelectedFolder [

	^ LastSelectedFolder
]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter class >> lastSelectedFolder: aFileReference [

	LastSelectedFolder := aFileReference
]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter class >> resetLastSelectedFolder [

	LastSelectedFolder := nil
]

{ #category : 'layout' }
StLabeledSettingDirectorySelectionPresenter >> buttonWidth [

	^ 100
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> defaultFallbackFolder [

	{
		FileLocator workingDirectory.
		FileLocator home } do: [ :locator |
		(self folderFromPath: locator) ifNotNil: [ :folder |
			folder isRoot ifFalse: [ ^ folder ] ] ].
	^ nil
]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter >> defaultFolder [

	^ self precedingFolder ifNil: [ self defaultFallbackFolder ]
]

{ #category : 'layout' }
StLabeledSettingDirectorySelectionPresenter >> defaultLayout [

	^ SpBoxLayout newLeftToRight
		hAlignStart;
		add: (SpBoxLayout newLeftToRight 
			add: input;
				add: selectButtonPresenter;
				yourself);
		yourself
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> folderFromPath: anObject [

	| reference |
	anObject ifNil: [ ^ nil ].
	reference := (anObject isKindOf: AbstractFileReference)
		             ifTrue: [
			             [ anObject asFileReference ]
				             on: Error
				             do: [ ^ nil ] ]
		             ifFalse: [
			             (anObject isString and: [ anObject trimBoth isNotEmpty ])
				             ifTrue: [
					             [ anObject trimBoth asFileReference ]
						             on: Error
						             do: [ ^ nil ] ]
				             ifFalse: [ ^ nil ] ].
	(reference exists and: [ reference isDirectory ]) ifTrue: [ ^ reference ].
	(reference exists or: [ reference isAbsolute ]) ifTrue: [
		(reference parent exists and: [ reference parent isDirectory ]) ifTrue: [ ^ reference parent ] ].
	^ nil
]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter >> initialFolder [

	^ initialFolder
]

{ #category : 'accessing' }
StLabeledSettingDirectorySelectionPresenter >> initialFolder: aFileReferenceOrString [

	initialFolder := aFileReferenceOrString
]

{ #category : 'initialization' }
StLabeledSettingDirectorySelectionPresenter >> initializePresenters [ 

	super initializePresenters.
	selectButtonPresenter := self newButton
		label: 'Select';
		action: [ 
			| selectedDirectory |
			((selectedDirectory := self newSelectionDialog openModal) isNotNil and: [ selectedDirectory isDirectory ])
				ifTrue: [
					self recordLastSelectedFolder: selectedDirectory.
					self owner value: selectedDirectory fullName ] ];
		yourself
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> newSelectionDialog [

	| dialog |
	dialog := self selectionDialogClass new.
	self defaultFolder ifNotNil: [ :folder |
		dialog defaultFolder: folder ].
	^ dialog
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> precedingFolder [

	(input isNotNil and: [ input text isNotNil ]) ifTrue: [
		(self folderFromPath: input text asString) ifNotNil: [ :folder |
			folder isRoot ifFalse: [ ^ folder ] ] ].
	(self folderFromPath: initialFolder) ifNotNil: [ :folder |
		folder isRoot ifFalse: [ ^ folder ] ].
	(self folderFromPath: self class lastSelectedFolder) ifNotNil: [ :folder |
		folder isRoot ifFalse: [ ^ folder ] ].
	^ nil
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> recordLastSelectedFolder: aFileReference [

	(self folderFromPath: aFileReference) ifNotNil: [ :folder |
		folder isRoot ifFalse: [ self class lastSelectedFolder: folder ] ]
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> selectButtonPresenter [

	^ selectButtonPresenter
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> selectButtonPresenter: anObject [

	selectButtonPresenter := anObject
]

{ #category : 'private' }
StLabeledSettingDirectorySelectionPresenter >> selectionDialogClass [

	^ StOpenDirectoryPresenter
]
