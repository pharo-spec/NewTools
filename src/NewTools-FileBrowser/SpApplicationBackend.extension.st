Extension { #name : 'SpApplicationBackend' }

{ #category : '*NewTools-FileBrowser' }
SpApplicationBackend >> executeFileDialog: aFileDialog [
	"Answer the file or the directory chosen by the user in a dialog of the file browser, or nil when cancelled. A backend without a file dialog of its own can use it in openFileDialog:."

	aFileDialog isOpenFile ifTrue: [ ^ self executeOpenFileDialog: aFileDialog ].
	aFileDialog isOpenDirectory ifTrue: [ ^ self executeOpenDirectoryDialog: aFileDialog ].
	^ self executeSaveFileDialog: aFileDialog
]

{ #category : '*NewTools-FileBrowser' }
SpApplicationBackend >> executeOpenDirectoryDialog: aFileDialog [
	"StFileDialogPresenter>>#openModal answers the selected entries, or nil when cancelled"

	| presenter |
	presenter := (StOpenDirectoryPresenter newApplication: aFileDialog application)
		             defaultFolder: (aFileDialog path ifNil: [ StFileSystemModel defaultDirectory ]);
		             title: (aFileDialog title ifNil: [ 'Choose Directory' ]);
		             yourself.
	presenter openModal ifNil: [ ^ nil ].
	^ presenter selectedEntry
]

{ #category : '*NewTools-FileBrowser' }
SpApplicationBackend >> executeOpenFileDialog: aFileDialog [
	"StFileDialogPresenter>>#openModal answers the selected entries, or nil when cancelled"

	| entries |
	entries := (self newFileDialogFor: aFileDialog) openModal.
	entries isEmptyOrNil ifTrue: [ ^ nil ].
	^ entries first asFileReference
]

{ #category : '*NewTools-FileBrowser' }
SpApplicationBackend >> executeSaveFileDialog: aFileDialog [
"StSaveFilePresenter>>#openModal answers its window: the chosen file comes through the ok action, and stays nil when cancelled"

	| file |
	(self newFileDialogFor: aFileDialog)
		"aFileReference is the file chosen by the user in the save dialog"
		okAction: [ :aFileReference | file := aFileReference ];
		openModal.
	^ file
]

{ #category : '*NewTools-FileBrowser' }
SpApplicationBackend >> newFileDialogFor: aFileDialog [

	| dialog |
	dialog := aFileDialog isSaveFile
		ifTrue: [ StSaveFilePresenter newApplication: aFileDialog application ]
		ifFalse: [ StOpenFilePresenter newApplication: aFileDialog application ].
	aFileDialog title ifNotNil: [ :aString | dialog title: aString ].
	aFileDialog path ifNotNil: [ :folder | dialog openFolder: folder ].
	aFileDialog filters ifNotEmpty: [ :filters | dialog extensions: filters ].
	^ dialog
]
