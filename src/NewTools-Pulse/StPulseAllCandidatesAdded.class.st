"
Announce all candidates has been found.
"
Class {
	#name : 'StPulseAllCandidatesAdded',
	#superclass : 'StPulseAnnouncement',
	#instVars : [
		'candidateLinks'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StPulseAllCandidatesAdded >> candidateLinks [
	^ candidateLinks
]

{ #category : 'accessing' }
StPulseAllCandidatesAdded >> candidateLinks: anObject [
	candidateLinks := anObject
]
