"
a link with a `StSpotterCandidateLink>>#candidate`.
it is intended to work as element of a linked list.
"
Class {
	#name : 'StSpotterCandidateLink',
	#superclass : 'DoubleLink',
	#instVars : [
		'weight',
		'sourceLink',
		'renderingSourceLink'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'comparing' }
StSpotterCandidateLink >> < anotherCandidateLink [

	^ self weight < anotherCandidateLink weight
]

{ #category : 'comparing' }
StSpotterCandidateLink >> > anotherCandidateLink [

	^ self weight > anotherCandidateLink weight
]

{ #category : 'converting' }
StSpotterCandidateLink >> asStSpotterCandidateLink [

	^ self
]

{ #category : 'accessing' }
StSpotterCandidateLink >> candidate [
	^ self value
]

{ #category : 'copying' }
StSpotterCandidateLink >> copy [
	| link |
	
	link := self class value: self value.
	link privateSourceLink: sourceLink.
	link privateRenderingSourceLink: renderingSourceLink.
	link weight: weight.
	
	^ link
]

{ #category : 'displaying' }
StSpotterCandidateLink >> displayStringOn: stream [

	stream nextPutAll: 'Candidate link: '.
	self value displayStringOn: stream 
]

{ #category : 'testing' }
StSpotterCandidateLink >> matchesText: aString [
	
	^ self value 
		ifNotNil: [ self value matchesText: aString ]
		ifNil: [ false ]
]

{ #category : 'accessing' }
StSpotterCandidateLink >> next [
	^ self nextLink
]

{ #category : 'accessing' }
StSpotterCandidateLink >> previous [
	^ self previousLink
]

{ #category : 'private' }
StSpotterCandidateLink >> privateRenderingSourceLink: aLink [

	renderingSourceLink := aLink
]

{ #category : 'private' }
StSpotterCandidateLink >> privateSourceLink: aLink [

	sourceLink := aLink
]

{ #category : 'accessing' }
StSpotterCandidateLink >> renderingSource: aSourceLink [

	renderingSourceLink ifNil: [ 
		renderingSourceLink := aSourceLink source asStSpotterSourceLink ].
	sourceLink ifNil: [ sourceLink := aSourceLink ]
]

{ #category : 'accessing' }
StSpotterCandidateLink >> source [

	^ self sourceLink value
]

{ #category : 'accessing' }
StSpotterCandidateLink >> sourceLink [
	^ sourceLink
]

{ #category : 'accessing' }
StSpotterCandidateLink >> sourceLink: anObject [

	"we set rendering source only if one is not set. it allows to have a collection of items,
	that have different rendering sources"
	
	sourceLink ifNil: [ self renderingSource: anObject ].
	sourceLink := anObject.
]

{ #category : 'accessing' }
StSpotterCandidateLink >> weight [

	^ weight
]

{ #category : 'accessing' }
StSpotterCandidateLink >> weight: anObject [ 

	weight := anObject
]
