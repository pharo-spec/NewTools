"
I test that path setting selection dialogs (`StLabeledSettingDirectorySelectionPresenter` and `StLabeledSettingFileSelectionPresenter`) open on the preceding setting folder when available and never default to the filesystem root (`/`).
"
Class {
	#name : 'StSettingPathSelectionDefaultFolderTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'pathValue',
		'previousLastSelectedFolder',
		'sharedState',
		'tempRoot'
	],
	#category : 'NewTools-SettingsBrowser-Tests',
	#package : 'NewTools-SettingsBrowser-Tests'
}

{ #category : 'helpers' }
StSettingPathSelectionDefaultFolderTest >> itemForPathSetting [

	| setting |
	setting := Setting new
		           name: #pathValue;
		           parentGroup: (SettingsGroup new
				            name: #group;
				            target: self;
				            yourself);
		           yourself.
	^ setting asSettingPresenterWithOwner: StSettingDetailPresenter new
]

{ #category : 'accessing' }
StSettingPathSelectionDefaultFolderTest >> pathValue [

	^ pathValue
]

{ #category : 'accessing' }
StSettingPathSelectionDefaultFolderTest >> pathValue: aFileReference [

	pathValue := aFileReference
]

{ #category : 'running' }
StSettingPathSelectionDefaultFolderTest >> setUp [

	super setUp.
	sharedState := StFileSystemModel sharedState.
	previousLastSelectedFolder := StLabeledSettingDirectorySelectionPresenter lastSelectedFolder.
	StLabeledSettingDirectorySelectionPresenter resetLastSelectedFolder.
	tempRoot := (FileLocator temp / ('StSettingPathSelectionDefaultFolderTest-' , UUID new asString36)) asFileReference.
	tempRoot ensureCreateDirectory
]

{ #category : 'running' }
StSettingPathSelectionDefaultFolderTest >> tearDown [

	tempRoot ifNotNil: [ tempRoot ensureDeleteAll ].
	StLabeledSettingDirectorySelectionPresenter lastSelectedFolder: previousLastSelectedFolder.
	StFileSystemModel restoreSharedState: sharedState.
	super tearDown
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testDirectorySettingDialogUsesPrecedingDirectory [

	| directory item dialog |
	directory := (tempRoot / 'first') ensureCreateDirectory.
	pathValue := directory.
	item := self itemForPathSetting.

	dialog := item labeledPresenter newSelectionDialog.

	self assert: dialog class equals: StOpenDirectoryPresenter.
	self assert: dialog currentDirectory equals: directory
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testEditedInputPathOverridesInitialSettingValue [

	| firstDirectory secondDirectory item dialog |
	firstDirectory := (tempRoot / 'first') ensureCreateDirectory.
	secondDirectory := (tempRoot / 'second') ensureCreateDirectory.
	pathValue := firstDirectory.
	item := self itemForPathSetting.
	item value: secondDirectory fullName.

	dialog := item labeledPresenter newSelectionDialog.

	self assert: dialog currentDirectory equals: secondDirectory
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testFileSettingDialogUsesParentOfPrecedingFile [

	| directory file item dialog |
	directory := (tempRoot / 'files') ensureCreateDirectory.
	file := directory / 'sample.txt'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'hello' ].
	pathValue := file.
	item := self itemForPathSetting.

	dialog := item labeledPresenter newSelectionDialog.

	self assert: dialog class equals: StOpenFilePresenter.
	self assert: dialog currentDirectory equals: directory
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testMissingPathFallsBackToNonRootFolder [

	| item folder |
	pathValue := tempRoot / 'missing-parent' / 'missing-child'.
	item := self itemForPathSetting.

	folder := item labeledPresenter defaultFolder.

	self assert: folder isNotNil.
	self assert: folder exists.
	self assert: folder isDirectory.
	self deny: folder isRoot
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testRootSettingFallsBackToNonRootFolder [

	| item dialog |
	pathValue := FileSystem disk root.
	item := self itemForPathSetting.

	dialog := item labeledPresenter newSelectionDialog.

	self assert: dialog currentDirectory exists.
	self assert: dialog currentDirectory isDirectory.
	self deny: dialog currentDirectory isRoot
]

{ #category : 'tests' }
StSettingPathSelectionDefaultFolderTest >> testSharedLastSelectedFolderIsUsedWhenSettingHasNoValidPath [

	| rememberedDirectory item dialog |
	rememberedDirectory := (tempRoot / 'remembered') ensureCreateDirectory.
	StLabeledSettingDirectorySelectionPresenter lastSelectedFolder: rememberedDirectory.
	pathValue := tempRoot / 'missing-parent' / 'missing-child'.
	item := self itemForPathSetting.

	dialog := item labeledPresenter newSelectionDialog.

	self assert: dialog currentDirectory equals: rememberedDirectory
]
