"
Announce a processor execution started.
"
Class {
	#name : 'StPulseProcessorStarted',
	#superclass : 'Announcement',
	#instVars : [
		'processor'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'instance creation' }
StPulseProcessorStarted class >> newProcessor: aProcessor [

	^ self new 
		processor: aProcessor;
		yourself
]

{ #category : 'accessing' }
StPulseProcessorStarted >> processor [

	^ processor
]

{ #category : 'accessing' }
StPulseProcessorStarted >> processor: anObject [

	processor := anObject
]
