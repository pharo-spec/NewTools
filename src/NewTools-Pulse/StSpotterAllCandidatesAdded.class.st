"
Announce all candidates has been found.
"
Class {
	#name : 'StSpotterAllCandidatesAdded',
	#superclass : 'StSpotterAnnouncement',
	#instVars : [
		'candidateLinks'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StSpotterAllCandidatesAdded >> candidateLinks [
	^ candidateLinks
]

{ #category : 'accessing' }
StSpotterAllCandidatesAdded >> candidateLinks: anObject [
	candidateLinks := anObject
]
