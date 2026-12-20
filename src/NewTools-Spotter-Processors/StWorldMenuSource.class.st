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

{ #category : 'spotter-api' }
StWorldMenuSource >> iteratorFor: aQuery [

	^ ((StGeneratorBlockIterator on: [ :aValuable | self currentWorld worldMenu withAllLeafItemsDo: aValuable ]) collect: [ :each |
		   StWorldMenuEntry on: each ]) substringFilter: aQuery searchingText
]

{ #category : 'configuration' }
StWorldMenuSource >> showForEmptyQuery [

	^ true
]
