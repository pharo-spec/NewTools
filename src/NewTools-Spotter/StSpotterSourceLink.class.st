"
a link with a `StSpotterSourceLink>>#source`.
it is intended to work as element of a linked list.
"
Class {
	#name : 'StSpotterSourceLink',
	#superclass : 'DoubleLink',
	#instVars : [
		'headLink',
		'tailLink',
		'size'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterSourceLink class >> from: aDoubleLink [

	
]

{ #category : 'accessing' }
StSpotterSourceLink >> asStSpotterSourceLink [

	^ self
]

{ #category : 'actions' }
StSpotterSourceLink >> clear [

	self
		headLink: nil;
		tailLink: nil.
		
	size := 0.
]

{ #category : 'displaying' }
StSpotterSourceLink >> displayStringOn: stream [
	stream 
		nextPutAll: 'Source link: ';
		nextPutAll: self source title asString
]

{ #category : 'accessing' }
StSpotterSourceLink >> headLink [
	^ headLink
]

{ #category : 'accessing' }
StSpotterSourceLink >> headLink: anObject [
	headLink := anObject
]

{ #category : 'actions' }
StSpotterSourceLink >> incrementSize [

	size := self size + 1
]

{ #category : 'testing' }
StSpotterSourceLink >> isEmpty [

	^ self headLink isNil
]

{ #category : 'accessing' }
StSpotterSourceLink >> size [

	^ size ifNil: [ size := 0 ]
]

{ #category : 'accessing' }
StSpotterSourceLink >> source [

	^ self value
]

{ #category : 'accessing' }
StSpotterSourceLink >> tailLink [
	^ tailLink
]

{ #category : 'accessing' }
StSpotterSourceLink >> tailLink: anObject [
	tailLink := anObject
]
