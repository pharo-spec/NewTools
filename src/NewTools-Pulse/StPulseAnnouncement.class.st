"
A base announcement for spotter events.
"
Class {
	#name : 'StPulseAnnouncement',
	#superclass : 'Announcement',
	#instVars : [
		'category'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StPulseAnnouncement >> category [
	"Return the category (ie the kind of group of elements). This has nothing to do with class category."
	^ category
]

{ #category : 'accessing' }
StPulseAnnouncement >> category: anObject [
	"Set the category (ie the kind of group of elements). This has nothing to do with class category."
	category := anObject
]
