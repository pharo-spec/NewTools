"
Announce a new canditate has been found.
"
Class {
	#name : 'StSpotterCandidateAdded',
	#superclass : 'StSpotterAnnouncement',
	#instVars : [
		'candidateLink'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StSpotterCandidateAdded >> candidate [
	^ candidateLink value
]

{ #category : 'accessing' }
StSpotterCandidateAdded >> candidateLink [

	^ candidateLink
]

{ #category : 'accessing' }
StSpotterCandidateAdded >> candidateLink: anObject [
	candidateLink := anObject
]
