"
Announce a processor execution ended.
"
Class {
	#name : 'StPulseProcessorEnded',
	#superclass : 'Announcement',
	#instVars : [
		'processor'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'instance creation' }
StPulseProcessorEnded class >> newProcessor: aProcessor [

	^ self new 
		processor: aProcessor;
		yourself
]

{ #category : 'accessing' }
StPulseProcessorEnded >> processor [

	^ processor
]

{ #category : 'accessing' }
StPulseProcessorEnded >> processor: anObject [

	processor := anObject
]
