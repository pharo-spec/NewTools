"
I am a place to store the results of a Pulse search and to send announcements about it.
"
Class {
	#name : 'StPulseStream',
	#superclass : 'Object',
	#instVars : [
		'onAddedSelector',
		'onRemoveSelector',
		'receiver',
		'timestamp'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'adding/removing' }
StPulseStream >> addObject: firstObject inProcessor: secondObject [

	self 
		performSymbol: self onAddedSelector 
		withArguments: { firstObject. secondObject }.
	Processor yield
]

{ #category : 'adding/removing' }
StPulseStream >> addObjects: aCollection inProcessor: aProcessor [

	self 
		performSymbol: #addAllCandidates:in: 
		withArguments: { aCollection . aProcessor }.
	Processor yield
]

{ #category : 'accessing' }
StPulseStream >> onAddedSelector [

	^ onAddedSelector
]

{ #category : 'accessing' }
StPulseStream >> onAddedSelector: anObject [

	onAddedSelector := anObject
]

{ #category : 'performing' }
StPulseStream >> performSymbol: aSymbol withArguments: aCollection [
	| time |

	"we save current timestamp here, so that defer block can check if it belongs to the correct task"
	time := self timestamp.
	"UI manages commands for us"
	Processor yield.
	"if timestamp is wrong just skip command"
	time = self timestamp ifTrue: [ 
		self receiver perform: aSymbol withEnoughArguments: aCollection ]
]

{ #category : 'accessing' }
StPulseStream >> receiver [
	^ receiver
]

{ #category : 'accessing' }
StPulseStream >> receiver: anObject [
	receiver := anObject
]

{ #category : 'adding/removing' }
StPulseStream >> removeAllCandidates [

	self 
		performSymbol: #removeAllCandidates 
		withArguments: { }.
	Processor yield
]

{ #category : 'accessing' }
StPulseStream >> timestamp [
	^ timestamp
]

{ #category : 'accessing' }
StPulseStream >> timestamp: anObject [
	timestamp := anObject
]
