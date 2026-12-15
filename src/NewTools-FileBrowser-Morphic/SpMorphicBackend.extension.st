Extension { #name : 'SpMorphicBackend' }

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> executeOpenDirectoryDialog: aFileDialog [

	^ StOpenDirectoryPresenter new
		defaultFolder: (aFileDialog path ifNil: [ StFileSystemModel defaultDirectory ]);
		title: (aFileDialog title ifNil: [ 'Choose Directory' translated ]);
		openModal;
		selectedEntry
]

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> executeOpenFileDialog: aFileDialog [
	"StFileDialogPresenter>>#openModal answers the selected entries, or nil when cancelled"

	| entries |
	entries := (self newFileDialogFor: aFileDialog) openModal.
	entries isEmptyOrNil ifTrue: [ ^ nil ].
	^ entries first asFileReference
]

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> executeSaveFileDialog: aFileDialog [
"StSaveFilePresenter>>#openModal answers its window: the chosen file comes through the ok action, and stays nil when cancelled"

	| file |
	(self newFileDialogFor: aFileDialog)
		"aFileReference is the file chosen by the user in the save dialog"
		okAction: [ :aFileReference | file := aFileReference ];
		openModal.
	^ file
]

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> newFileDialogFor: aFileDialog [

	| dialog |
	dialog := aFileDialog isSaveFile
		ifTrue: [ StSaveFilePresenter newApplication: aFileDialog application ]
		ifFalse: [ StOpenFilePresenter newApplication: aFileDialog application ].
	aFileDialog title ifNotNil: [ :aString | dialog title: aString ].
	aFileDialog path ifNotNil: [ :folder | dialog openFolder: folder ].
	aFileDialog filters ifNotEmpty: [ :filters | dialog extensions: filters ].
	^ dialog
]

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> openFileDialog: aFileDialog [

	aFileDialog isOpenFile ifTrue: [ ^ self executeOpenFileDialog: aFileDialog ].
	aFileDialog isOpenDirectory ifTrue: [ ^ self executeOpenDirectoryDialog: aFileDialog ].
	
	^ self executeSaveFileDialog: aFileDialog
]
