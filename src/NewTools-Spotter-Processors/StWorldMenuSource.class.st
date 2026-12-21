"
I am a simple source that returns all the world menu entries. 
"
Class {
	#name : 'StWorldMenuSource',
	#superclass : 'StCollectionBasedSource',
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'default-settings' }
StWorldMenuSource class >> defaultEnabled [

	^ true
]

{ #category : 'accessing' }
StWorldMenuSource class >> order [
	
	^ 150
]

{ #category : 'accessing' }
StWorldMenuSource class >> title [

	^ 'Menu'
]

{ #category : 'filtering' }
StWorldMenuSource >> collection [

	| items |
	items := OrderedCollection new.
	self currentWorld worldMenu withAllLeafItemsDo: [ :each | items add: each ].
	^ items
]

{ #category : 'filtering' }
StWorldMenuSource >> newEntryOn: aMenuItem [

	^ StWorldMenuEntry on: aMenuItem
]

{ #category : 'configuration' }
StWorldMenuSource >> showForEmptyQuery [

	^ true
]
