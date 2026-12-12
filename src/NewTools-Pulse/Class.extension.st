Extension { #name : 'Class' }

{ #category : '*NewTools-Pulse' }
Class >> pulsePreview: aBuilder [

	^ aBuilder newCode
		beForScripting;
		beNotEditable;
		text: self definitionString;
		yourself
]
