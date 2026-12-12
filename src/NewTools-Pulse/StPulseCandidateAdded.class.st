"
Announce a new canditate has been found.
"
Class {
	#name : 'StPulseCandidateAdded',
	#superclass : 'StPulseAnnouncement',
	#instVars : [
		'candidateLink'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StPulseCandidateAdded >> candidate [
	^ candidateLink value
]

{ #category : 'accessing' }
StPulseCandidateAdded >> candidateLink [

	^ candidateLink
]

{ #category : 'accessing' }
StPulseCandidateAdded >> candidateLink: anObject [
	candidateLink := anObject
]
