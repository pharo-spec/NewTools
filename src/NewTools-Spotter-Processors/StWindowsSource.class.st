"
I am a source to get all the windows open in the world. It filters out the top most window
"
Class {
	#name : 'StWindowsSource',
	#superclass : 'StCollectionBasedSource',
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'default-settings' }
StWindowsSource class >> defaultEnabled [

	^ true
]

{ #category : 'accessing' }
StWindowsSource class >> order [
	
	^ 140
]

{ #category : 'accessing' }
StWindowsSource class >> title [

	^ 'Windows'
]

{ #category : 'filtering' }
StWindowsSource >> collection [

	^ (self currentWorld submorphs select: [ :window | window isKindOf: SystemWindow ]) 
		ifNotEmpty: [ :aCollection | aCollection allButFirst ]
]

{ #category : 'filtering' }
StWindowsSource >> newEntryOn: anElement [

	^ StWindowEntry on: anElement
]

{ #category : 'configuration' }
StWindowsSource >> showForEmptyQuery [

	^ true
]
