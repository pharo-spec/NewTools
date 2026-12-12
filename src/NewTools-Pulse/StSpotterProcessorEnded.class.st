"
Announce a processor execution ended.
"
Class {
	#name : 'StSpotterProcessorEnded',
	#superclass : 'Announcement',
	#instVars : [
		'processor'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'instance creation' }
StSpotterProcessorEnded class >> newProcessor: aProcessor [

	^ self new 
		processor: aProcessor;
		yourself
]

{ #category : 'accessing' }
StSpotterProcessorEnded >> processor [

	^ processor
]

{ #category : 'accessing' }
StSpotterProcessorEnded >> processor: anObject [

	processor := anObject
]
