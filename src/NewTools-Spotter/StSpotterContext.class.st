"
Defines the context execution of a `StSpotterSearch`. 
It has the `StSpotterContext>>#text` that is being searched and the `StSpotterContext>>#candidates`, the list to which the sources add their results.
"
Class {
	#name : 'StSpotterContext',
	#superclass : 'Object',
	#instVars : [
		'search',
		'text',
		'textTrimmed',
		'query',
		'candidates'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterContext >> candidates [

	^ candidates
]

{ #category : 'accessing' }
StSpotterContext >> candidates: aCandidatesList [

	candidates := aCandidatesList
]

{ #category : 'accessing - defaults' }
StSpotterContext >> defaultText [
	^ ''
]

{ #category : 'accessing - defaults' }
StSpotterContext >> defaultTextTrimmed [
	^ self text trimBoth
]

{ #category : 'comparing' }
StSpotterContext >> equals: aContext [
	aContext ifNil: [ ^ false ].
   ^ self matches: aContext search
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

{ #category : 'testing' }
StSpotterContext >> matches: aString [
	^ self isEmpty not
		and: [ self search = aString ]
]

{ #category : 'testing' }
StSpotterContext >> notEmpty [
	self deprecated: 'Use isNotEmpty' in: #Pharo15 transformWith: '`@rec notEmpty' ->  '`@rec isNotEmpty'.
	^ self isEmpty not
]

{ #category : 'accessing' }
StSpotterContext >> query [
	"What the user typed, shared by all the sources."

	^ query ifNil: [ query := StQuery from: (search ifNil: [ '' ]) ]
]

{ #category : 'accessing' }
StSpotterContext >> search [
	^ search
]

{ #category : 'accessing' }
StSpotterContext >> search: anObject [
	" search stores the fully entered text (including categories) "

	search := anObject.
	query := nil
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
