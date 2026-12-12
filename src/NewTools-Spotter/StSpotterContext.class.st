"
Defines the context execution of a `StSpotterQuery`. 
It has the `StSpotterContext>>#text` that is being searched and the `StSpotterContext>>#stream` for it. 
"
Class {
	#name : 'StSpotterContext',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'search',
		'text',
		'textTrimmed',
		'processor',
		'filter'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'public' }
StSpotterContext >> addItem: anObject [

	self stream 
		addObject: anObject 
		inProcessor: self processor
]

{ #category : 'accessing - defaults' }
StSpotterContext >> defaultText [
	^ ''
]

{ #category : 'accessing - defaults' }
StSpotterContext >> defaultTextTrimmed [
	^ self text trimBoth
]

{ #category : 'accessing' }
StSpotterContext >> filter [
	^ filter
]

{ #category : 'accessing' }
StSpotterContext >> filter: anObject [
	filter := anObject
]

{ #category : 'initialization' }
StSpotterContext >> initialize [

	super initialize.
	text := self defaultText
]

{ #category : 'testing' }
StSpotterContext >> isEmpty [
	^ self text isNil
		or: [ self textTrimmed isEmpty ]
]

{ #category : 'testing' }
StSpotterContext >> isNotEmpty [
	^ self isEmpty not
]

{ #category : 'public' }
StSpotterContext >> itemsLimit [
	^ self processor itemsLimit
]

{ #category : 'testing' }
StSpotterContext >> notEmpty [
	self deprecated: 'Use isNotEmpty' in: #Pharo15 transformWith: '`@rec notEmpty' ->  '`@rec isNotEmpty'.
	^ self isEmpty not
]

{ #category : 'accessing' }
StSpotterContext >> processor [
	^ processor
]

{ #category : 'accessing' }
StSpotterContext >> processor: anObject [
	processor := anObject
]

{ #category : 'accessing' }
StSpotterContext >> search [
	^ search
]

{ #category : 'accessing' }
StSpotterContext >> search: anObject [
	" search stores the fully entered text (including categories) "
	search := anObject
]

{ #category : 'accessing' }
StSpotterContext >> stream [
	^ stream
]

{ #category : 'accessing' }
StSpotterContext >> stream: anObject [
	stream := anObject
]

{ #category : 'accessing' }
StSpotterContext >> text [
	^ text
]

{ #category : 'accessing' }
StSpotterContext >> text: anObject [
	text := anObject ifNil: [ self defaultText ]
]

{ #category : 'public' }
StSpotterContext >> textTrimmed [
	^ textTrimmed ifNil: [ textTrimmed := self defaultTextTrimmed ]
]
