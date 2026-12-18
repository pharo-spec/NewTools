Class {
	#name : 'StOpenFilePresenterTest',
	#superclass : 'StFilePresenterTest',
	#category : 'NewTools-FileBrowser-Tests-UI',
	#package : 'NewTools-FileBrowser-Tests',
	#tag : 'UI'
}

{ #category : 'accessing' }
StOpenFilePresenterTest >> dialogClass [

	^ StOpenFilePresenter
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testActivateADirectoryOpensIt [

	window := dialog openDialog.
	dialog fileReferenceTable doActivateAtIndex: (dialog fileReferenceTable items indexOf: root / 'dir').
	self assert: dialog currentDirectory equals: root / 'dir'.
	self deny: window isOk
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testActivateAFileConfirmsTheDialog [

	| chosenFile |
	dialog okAction: [ :file | chosenFile := file ].
	window := dialog openDialog.
	dialog selectFile: root / 'sth.ext'.
	dialog fileReferenceTable doActivateAtIndex: (dialog fileReferenceTable items indexOf: root / 'sth.ext').
	self assert: chosenFile equals: root / 'sth.ext'.
	self assert: window isOk
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testExtensions [

	dialog extensions: #( ext ) named: 'Ext files'.
	self
		assertCollection:
		dialog fileNavigationSystem filtersDropList selectedItem extensions
		equals: #( ext ).
	self
		assert:
		dialog fileNavigationSystem filtersDropList selectedItem basename
		equals: 'Ext files'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testMultipleExtensions [

	dialog extensions: #( image changes sources ) named: 'Src files'.
	self
		assertCollection:
		dialog fileNavigationSystem filtersDropList selectedItem extensions
		equals: #( image changes sources ).
	self
		assert:
		dialog fileNavigationSystem filtersDropList selectedItem basename
		equals: 'Src files'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSelectFile [

	| selectedFile |

	window := dialog openDialog.
	self assert: dialog currentDirectory equals: root.
	dialog selectFile: root / 'sth.ext'.
	self assert: dialog selectedEntry equals: root / 'sth.ext'.

	selectedFile := dialog confirm.
	
	self assert: selectedFile equals: root / 'sth.ext'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSelectFileWithMultipleSelection [

	| selectedFile |
	dialog beMultipleSelection.
	window := dialog openDialog.
	self assert: dialog currentDirectory equals: root.
	dialog selectFile: root / 'sth.ext'.

	self assert: dialog selectedEntry equals: root / 'sth.ext'.

	selectedFile := dialog confirm.

	self assert: selectedFile equals: root / 'sth.ext'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSelectFileWithMultipleSelectionAccessingEntries [

	| selectedFile |
	dialog beMultipleSelection.
	window := dialog openDialog.
	self assert: dialog currentDirectory equals: root.
	dialog selectFile: root / 'sth.ext'.
	
	"Multiple selection mode in tables only set the 'first' item and ignores the remaining items"
	self assertCollection: dialog selectedEntries hasSameElements: { root / 'sth.ext' }.

	selectedFile := dialog confirm.

	self assert: selectedFile equals: root / 'sth.ext'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSelectedEntriesMultipleSelection [

	window := dialog openDialog.
	dialog selectFiles: { root / 'sth.ext' . root / 'patate.png' }.
	self 
		assertCollection: dialog selectedEntries 
		hasSameElements: { root / 'sth.ext' . root / 'patate.png' }.

]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSelectedEntriesSingleSelection [

	window := dialog openDialog.
	dialog selectFile: root / 'sth.ext'.
	self assertCollection: dialog selectedEntries hasSameElements: { root / 'sth.ext' }.

]

{ #category : 'tests' }
StOpenFilePresenterTest >> testSetTitle [

	dialog title: 'test set title'.
	self
		assertCollection: dialog title
		equals: 'test set title'.
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testTitleAndConfirmLabel [

	self assert: dialog windowTitle equals: 'Select File To Open'.
	self assert: dialog confirmLabel equals: 'Open'
]

{ #category : 'tests' }
StOpenFilePresenterTest >> testWhenChangeDirectoryShouldFilesListContainsHisChildren [
	| newDirectory |
	newDirectory := (root / 'dir') asFileReference.
	dialog defaultFolder: newDirectory.
	self
		assert: (dialog fileReferenceTable items includesAll: newDirectory children)
]
