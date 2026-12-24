"
Provides a Spec presenter with:

- A label
- An input text displaying a directory.
- A button to select a directory which will update the input text when changed.

"
Class {
	#name : 'StLabeledSettingFileSelectionPresenter',
	#superclass : 'StLabeledSettingDirectorySelectionPresenter',
	#category : 'NewTools-SettingsBrowser-Widgets',
	#package : 'NewTools-SettingsBrowser',
	#tag : 'Widgets'
}

{ #category : 'examples' }
StLabeledSettingFileSelectionPresenter class >> example [
	<example>

	^ (self label: 'Label Example' input: SpTextPresenter new description: 'Description string') open
]

{ #category : 'initialization' }
StLabeledSettingFileSelectionPresenter >> initializePresenters [ 

	super initializePresenters.
	selectButtonPresenter := self newButton
		label: 'Select File';
		action: [ 
			| selectedFile |
			(selectedFile := self newSelectionDialog openModal)
				ifNotNil: [ 
					(selectedFile := selectedFile anyOne) isFile
						ifTrue: [
							self recordLastSelectedFolder: selectedFile parent.
							self owner value: selectedFile fullName ]
						ifFalse: [ self inform: 'Please select a single file' ] ] ];
		yourself
]

{ #category : 'private' }
StLabeledSettingFileSelectionPresenter >> selectionDialogClass [

	^ StOpenFilePresenter
]
