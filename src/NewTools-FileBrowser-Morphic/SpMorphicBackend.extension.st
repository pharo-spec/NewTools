Extension { #name : 'SpMorphicBackend' }

{ #category : '*NewTools-FileBrowser-Morphic' }
SpMorphicBackend >> openFileDialog: aFileDialog [

	^ self executeFileDialog: aFileDialog
]
