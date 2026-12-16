"
I am a simple source that returns all the world menu entries. 
"
Class {
	#name : 'StWorldMenuSource',
	#superclass : 'StSpotterSource',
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
StWorldMenuSource >> askingForMenu [
	"A selected category other than #menu excludes the menu entries."

	^ self query hasAnyCategory not or: [ self query hasCategoryMatching: #menu ]
]

{ #category : 'filtering' }
StWorldMenuSource >> executeSearch [

	self askingForMenu ifFalse: [ ^ self ].
	^ super executeSearch
]

{ #category : 'spotter-api' }
StWorldMenuSource >> isRelevantForQuery: aQuery [

	^ true
]

{ #category : 'filtering' }
StWorldMenuSource >> newTextFilteringIterator [

	^ ((StGeneratorBlockIterator
		on: [ :aValuable | self currentWorld worldMenu withAllLeafItemsDo: aValuable ])
		collect: [ :e | StWorldMenuEntry on: e ]) asSubstringFilter
]

{ #category : 'configuration' }
StWorldMenuSource >> showForEmptyQuery [

	^ true
]
