Extension { #name : 'Class' }

{ #category : '*NewTools-Pulse' }
Class >> spotterPreview: aBuilder [

	^ aBuilder newCode
		beForScripting;
		beNotEditable;
		text: self definitionString;
		yourself
]
