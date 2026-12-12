"
I am the context of a Pulse search.
I know the text being searched, see `StPulseContext>>#text`, and the stream receiving its results, see `StPulseContext>>#stream`.
"
Class {
	#name : 'StPulseContext',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'search',
		'text',
		'textTrimmed',
		'processor',
		'filter'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'public' }
StPulseContext >> addItem: anObject [

	self stream 
		addObject: anObject 
		inProcessor: self processor
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultText [
	^ ''
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultTextTrimmed [
	^ self text trimBoth
]

{ #category : 'accessing' }
StPulseContext >> filter [
	^ filter
]

{ #category : 'accessing' }
StPulseContext >> filter: anObject [
	filter := anObject
]

{ #category : 'initialization' }
StPulseContext >> initialize [

	super initialize.
	text := self defaultText
]

{ #category : 'testing' }
StPulseContext >> isEmpty [
	^ self text isNil
		or: [ self textTrimmed isEmpty ]
]

{ #category : 'testing' }
StPulseContext >> isNotEmpty [
	^ self isEmpty not
]

{ #category : 'public' }
StPulseContext >> itemsLimit [
	^ self processor itemsLimit
]

{ #category : 'testing' }
StPulseContext >> notEmpty [
	self deprecated: 'Use isNotEmpty' in: #Pharo15 transformWith: '`@rec notEmpty' ->  '`@rec isNotEmpty'.
	^ self isEmpty not
]

{ #category : 'accessing' }
StPulseContext >> processor [
	^ processor
]

{ #category : 'accessing' }
StPulseContext >> processor: anObject [
	processor := anObject
]

{ #category : 'accessing' }
StPulseContext >> search [
	^ search
]

{ #category : 'accessing' }
StPulseContext >> search: anObject [
	" search stores the fully entered text (including categories) "
	search := anObject
]

{ #category : 'accessing' }
StPulseContext >> stream [
	^ stream
]

{ #category : 'accessing' }
StPulseContext >> stream: anObject [
	stream := anObject
]

{ #category : 'accessing' }
StPulseContext >> text [
	^ text
]

{ #category : 'accessing' }
StPulseContext >> text: anObject [
	text := anObject ifNil: [ self defaultText ]
]

{ #category : 'public' }
StPulseContext >> textTrimmed [
	^ textTrimmed ifNil: [ textTrimmed := self defaultTextTrimmed ]
]
