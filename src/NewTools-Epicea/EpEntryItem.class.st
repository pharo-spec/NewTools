"
I am a log browser item that represents an entry.
"
Class {
	#name : 'EpEntryItem',
	#superclass : 'Model',
	#instVars : [
		'browser',
		'entry',
		'triggerItems',
		'application'
	],
	#category : 'NewTools-Epicea-UI-Log',
	#package : 'NewTools-Epicea',
	#tag : 'UI-Log'
}

{ #category : 'comparing' }
EpEntryItem >> = other [
	^ self species = other species and: [ self entry = other entry ]
]

{ #category : 'accessing' }
EpEntryItem >> application [ 
	^ application
	
]

{ #category : 'accessing' }
EpEntryItem >> application: anApplication [

	application := anApplication
]

{ #category : 'accessing' }
EpEntryItem >> browser [
	^ browser
]

{ #category : 'accessing' }
EpEntryItem >> browser: anObject [
	browser := anObject
]

{ #category : 'accessing' }
EpEntryItem >> entry [
	^ entry
]

{ #category : 'accessing' }
EpEntryItem >> entry: anObject [
	entry := anObject
]

{ #category : 'accessing' }
EpEntryItem >> event [

	^ entry content
]

{ #category : 'private' }
EpEntryItem >> eventAccept: aVisitor [

	^ entry content accept: aVisitor
]

{ #category : 'comparing' }
EpEntryItem >> hash [
	^ self species hash bitXor: self entry hash
]

{ #category : 'accessing' }
EpEntryItem >> iconName [

	^ self eventAccept: EpIconNameVisitor new
]

{ #category : 'accessing' }
EpEntryItem >> log [
	^ browser log
]

{ #category : 'private' }
EpEntryItem >> newStateString [

	^ self eventAccept: EpNewStateVisitor new
]

{ #category : 'operations' }
EpEntryItem >> oldComment [

	^ browser commentsLog commentAt: entry ifAbsent: [ '' ]
]

{ #category : 'private' }
EpEntryItem >> oldStateString [

	^ entry content accept: EpOldStateVisitor new
]

{ #category : 'printing' }
EpEntryItem >> printOn: aStream [
	super printOn: aStream.

	aStream nextPut: $(.
	self entry printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'accessing' }
EpEntryItem >> reference [
	^ self log referenceTo: entry
]

{ #category : 'operations' }
EpEntryItem >> timeString [
	| aDateTime |
	aDateTime := self log timeAt: entry ifAbsent: [ ^ '' ].

	^ aDateTime epiceaBrowsersAsString
]

{ #category : 'accessing' }
EpEntryItem >> triggerItems [
	^ triggerItems
]

{ #category : 'accessing' }
EpEntryItem >> triggerItems: anObject [
	triggerItems := anObject
]
