"
I am the context of a Pulse search.
I know the text being searched, see `StPulseContext>>#text`, and the stream receiving its results, see `StPulseContext>>#stream`.
"
Class {
	#name : 'StPulseContext',
	#superclass : 'Object',
	#instVars : [
		'step',
		'stream',
		'search',
		'text',
		'textTrimmed',
		'textLowercase',
		'processor',
		'filter',
		'streamed',
		'cache',
		'continuing'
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

{ #category : 'accessing' }
StPulseContext >> cache [
	^ cache
]

{ #category : 'accessing' }
StPulseContext >> cache: anObject [
	cache := anObject
]

{ #category : 'public' }
StPulseContext >> cacheAt: aSymbol [
	^ self cacheAt: aSymbol ifAbsent: [ nil ]
]

{ #category : 'public' }
StPulseContext >> cacheAt: aSymbol ifAbsent: aBlock [
	^ self cache at: aSymbol ifAbsent: aBlock
]

{ #category : 'public' }
StPulseContext >> cacheAt: aSymbol ifAbsentPut: aBlock [
	^ self cache at: aSymbol ifAbsentPut: aBlock
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultCache [
	^ IdentityDictionary new 
		at: #processorsAndFilters put: (IdentityDictionary new: 100); " not a limitation, just a reasonable start size "
		at: #processorsAndStreamed put: (IdentityDictionary new: 100); " not a limitation, just a reasonable start size "
		yourself
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultContinuing [
	^ false
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultText [
	^ ''
]

{ #category : 'accessing - defaults' }
StPulseContext >> defaultTextTrimmed [
	^ self text trimBoth
]

{ #category : 'private' }
StPulseContext >> doContinueFilterForProcessor: aGTProcessor [
	self processor: aGTProcessor.
	self filter: ((self cache at: #processorsAndFilters) at: aGTProcessor).
	self streamed: ((self cache at: #processorsAndStreamed) at: aGTProcessor).

	^ aGTProcessor withItemsLimit: aGTProcessor continueItemsLimit do: [ filter value: self ]
]

{ #category : 'comparing' }
StPulseContext >> equals: aContext [
	aContext ifNil: [ ^ false ].
   ^ self matches: aContext search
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
	
	cache := self defaultCache.
	text := self defaultText.
	continuing := self defaultContinuing.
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
StPulseContext >> matches: aString [
	^ self isEmpty not
		and: [ self search = aString ]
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

{ #category : 'accessing - dynamic' }
StPulseContext >> spotter [
	^ self step spotter
]

{ #category : 'accessing' }
StPulseContext >> step [
	^ step
]

{ #category : 'accessing' }
StPulseContext >> step: anObject [
	step := anObject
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
StPulseContext >> streamed: anObject [
	streamed := anObject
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
