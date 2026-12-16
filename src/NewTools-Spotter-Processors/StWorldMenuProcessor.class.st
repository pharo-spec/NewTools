"
I am a simple processor that returns all the world menu entries. 
"
Class {
	#name : 'StWorldMenuProcessor',
	#superclass : 'StSpotterProcessor',
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'default-settings' }
StWorldMenuProcessor class >> defaultEnabled [

	^ true
]

{ #category : 'accessing' }
StWorldMenuProcessor class >> order [
	
	^ 150
]

{ #category : 'accessing' }
StWorldMenuProcessor class >> title [

	^ 'Menu'
]

{ #category : 'filtering' }
StWorldMenuProcessor >> askingForMenu [
	"A selected category other than #menu excludes the menu entries."

	^ self query hasAnyCategory not or: [ self query hasCategoryMatching: #menu ]
]

{ #category : 'filtering' }
StWorldMenuProcessor >> executeQuery [

	self askingForMenu ifFalse: [ ^ self ].
	^ super executeQuery
]

{ #category : 'spotter-api' }
StWorldMenuProcessor >> isRelevantForQuery: aQuery [

	^ true
]

{ #category : 'filtering' }
StWorldMenuProcessor >> newTextFilteringSource [

	^ ((StGeneratorBlockIterator
		on: [ :aValuable | self currentWorld worldMenu withAllLeafItemsDo: aValuable ])
		collect: [ :e | StWorldMenuEntry on: e ]) asSubstringFilter
]

{ #category : 'configuration' }
StWorldMenuProcessor >> showForEmptyQuery [

	^ true
]
