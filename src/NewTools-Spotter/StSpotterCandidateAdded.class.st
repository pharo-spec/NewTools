"
Announce a new canditate has been found.
"
Class {
	#name : 'StSpotterCandidateAdded',
	#superclass : 'StSpotterAnnouncement',
	#instVars : [
		'candidate'
	],
	#category : 'NewTools-Spotter-Announcements',
	#package : 'NewTools-Spotter',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StSpotterCandidateAdded >> candidate [

	^ candidate
]

{ #category : 'accessing' }
StSpotterCandidateAdded >> candidate: aCandidate [

	candidate := aCandidate
]
