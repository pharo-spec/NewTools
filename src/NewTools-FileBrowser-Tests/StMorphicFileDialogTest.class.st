"
I test how the Morphic backend builds and answers the file dialogs of SpFileDialog: the open file and save file dialogs.
"
Class {
	#name : 'StMorphicFileDialogTest',
	#superclass : 'StFileBrowserSharedStateTestCase',
	#instVars : [
		'backend'
	],
	#category : 'NewTools-FileBrowser-Tests-UI',
	#package : 'NewTools-FileBrowser-Tests',
	#tag : 'UI'
}

{ #category : 'running' }
StMorphicFileDialogTest >> setUp [

	super setUp.
	backend := StTestFileDialogMorphicBackend new
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testCancelledSaveDialogAnswersNil [

	backend dialogResult: nil.

	self assert: (backend executeSaveFileDialog: SpFileDialog new beSaveFile) isNil
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testDirectoryDialogUsesTheApplicationOfTheFileDialog [

	| application dialogApplication |
	application := SpApplication new.
	SpWindowSimulateOpenModal value: [ :window | dialogApplication := window application ] during: [
		SpMorphicBackend new executeOpenDirectoryDialog: ((SpFileDialog newApplication: application)
			 beOpenDirectory;
			 path: FileSystem memory root;
			 yourself) ].
	self assert: dialogApplication identicalTo: application
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testOpenFileDialogIsAnOpenFilePresenter [

	| dialog |
	dialog := SpMorphicBackend new newFileDialogFor: SpFileDialog new beOpenFile.

	self assert: dialog class equals: StOpenFilePresenter
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testSaveFileDialogIsASaveFilePresenter [

	| dialog |
	dialog := SpMorphicBackend new newFileDialogFor: (SpFileDialog new
			           beSaveFile;
			           title: 'Save the report';
			           filters: #( 'txt' );
			           yourself).

	self assert: dialog class equals: StSaveFilePresenter.
	self assert: dialog title equals: 'Save the report'.
	self assert: (dialog filter predicate: FileSystem memory / 'report.txt').
	self deny: (dialog filter predicate: FileSystem memory / 'report.png').
	self assert: dialog filter extensions equals: #( 'txt' )
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testSavedFileIsAnswered [

	| file |
	file := FileSystem memory / 'foo.txt'.
	backend dialogResult: file.

	self assert: (backend executeSaveFileDialog: SpFileDialog new beSaveFile) equals: file
]

{ #category : 'tests' }
StMorphicFileDialogTest >> testCancelledOpenDirectoryDialogAnswersNil [

	| result |
	result := SpWindowSimulateOpenModal
		value: [ :window | window beCancel ]
		during: [
			SpMorphicBackend new executeOpenDirectoryDialog: (SpFileDialog new
				 beOpenDirectory;
				 path: FileSystem memory root;
				 yourself) ].
	self assert: result isNil
]
