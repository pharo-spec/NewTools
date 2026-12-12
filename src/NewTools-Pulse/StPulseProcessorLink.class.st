"
I am a link to a processor, see `StPulseProcessorLink>>#processor`.
I am an element of a linked list.
"
Class {
	#name : 'StPulseProcessorLink',
	#superclass : 'DoubleLink',
	#instVars : [
		'headLink',
		'tailLink',
		'size'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'accessing' }
StPulseProcessorLink class >> from: aDoubleLink [

	
]

{ #category : 'accessing' }
StPulseProcessorLink >> asStSpotterProcessorLink [

	^ self
]

{ #category : 'actions' }
StPulseProcessorLink >> clear [

	self
		headLink: nil;
		tailLink: nil.
		
	size := 0.
]

{ #category : 'displaying' }
StPulseProcessorLink >> displayStringOn: stream [
	stream 
		nextPutAll: 'Processor link: ';
		nextPutAll: self processor title asString
]

{ #category : 'accessing' }
StPulseProcessorLink >> headLink [
	^ headLink
]

{ #category : 'accessing' }
StPulseProcessorLink >> headLink: anObject [
	headLink := anObject
]

{ #category : 'actions' }
StPulseProcessorLink >> incrementSize [

	size := self size + 1
]

{ #category : 'testing' }
StPulseProcessorLink >> isEmpty [

	^ self headLink isNil
]

{ #category : 'testing' }
StPulseProcessorLink >> isFull [

	^ self size = self processor itemsLimit
]

{ #category : 'accessing' }
StPulseProcessorLink >> processor [

	^ self value
]

{ #category : 'accessing' }
StPulseProcessorLink >> size [

	^ size ifNil: [ size := 0 ]
]

{ #category : 'accessing' }
StPulseProcessorLink >> tailLink [
	^ tailLink
]

{ #category : 'accessing' }
StPulseProcessorLink >> tailLink: anObject [
	tailLink := anObject
]
