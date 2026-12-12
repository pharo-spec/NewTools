"
Announces the ammount of candidates found changed.
"
Class {
	#name : 'StPulseCandidatesAmountChanged',
	#superclass : 'StPulseAnnouncement',
	#instVars : [
		'amount'
	],
	#category : 'NewTools-Pulse-Announcements',
	#package : 'NewTools-Pulse',
	#tag : 'Announcements'
}

{ #category : 'accessing' }
StPulseCandidatesAmountChanged >> amount [

	^ amount
]

{ #category : 'accessing' }
StPulseCandidatesAmountChanged >> amount: anObject [

	amount := anObject
]
