"
I am a link to a candidate, see `StPulseCandidateLink>>#candidate`.
I am an element of a linked list.
"
Class {
	#name : 'StPulseCandidateLink',
	#superclass : 'DoubleLink',
	#instVars : [
		'processorLink',
		'weight',
		'renderingProcessorLink'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'comparing' }
StPulseCandidateLink >> < anotherCandidateLink [

	^ self weight < anotherCandidateLink weight
]

{ #category : 'comparing' }
StPulseCandidateLink >> > anotherCandidateLink [

	^ self weight > anotherCandidateLink weight
]

{ #category : 'converting' }
StPulseCandidateLink >> asStSpotterCandidateLink [

	^ self
]

{ #category : 'accessing' }
StPulseCandidateLink >> candidate [
	^ self value
]

{ #category : 'copying' }
StPulseCandidateLink >> copy [
	| link |
	
	link := self class value: self value.
	link privateProcessorLink: processorLink.
	link privateRenderingProcessorLink: renderingProcessorLink.
	link weight: weight.
	
	^ link
]

{ #category : 'displaying' }
StPulseCandidateLink >> displayStringOn: stream [

	stream nextPutAll: 'Candidate link: '.
	self value displayStringOn: stream 
]

{ #category : 'testing' }
StPulseCandidateLink >> matchesText: aString [
	
	^ self value 
		ifNotNil: [ self value matchesText: aString ]
		ifNil: [ false ]
]

{ #category : 'accessing' }
StPulseCandidateLink >> next [
	^ self nextLink
]

{ #category : 'accessing' }
StPulseCandidateLink >> previous [
	^ self previousLink
]

{ #category : 'private' }
StPulseCandidateLink >> privateProcessorLink: aLink [

	processorLink := aLink
]

{ #category : 'private' }
StPulseCandidateLink >> privateRenderingProcessorLink: aLink [

	renderingProcessorLink := aLink
]

{ #category : 'accessing' }
StPulseCandidateLink >> processor [

	^ self processorLink value
]

{ #category : 'accessing' }
StPulseCandidateLink >> processorLink [
	^ processorLink
]

{ #category : 'accessing' }
StPulseCandidateLink >> processorLink: anObject [

	"we set rendering processor only if one is not set. it allows to have a collection of items,
	that have different rendering processors"
	
	processorLink ifNil: [ self renderingProcessor: anObject ].
	processorLink := anObject.
	
]

{ #category : 'accessing' }
StPulseCandidateLink >> renderingProcessor: aProcessorLink [

	renderingProcessorLink ifNil: [ 
		renderingProcessorLink := aProcessorLink processor asStSpotterProcessorLink ].
	processorLink ifNil: [ processorLink := aProcessorLink ]
]

{ #category : 'accessing' }
StPulseCandidateLink >> weight [

	^ weight
]

{ #category : 'accessing' }
StPulseCandidateLink >> weight: anObject [ 

	weight := anObject
]
