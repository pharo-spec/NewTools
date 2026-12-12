Extension { #name : 'Class' }

{ #category : '*NewTools-Spotter' }
Class >> spotterPreview: aBuilder [

	^ aBuilder newCode
		beForScripting;
		beNotEditable;
		text: self definitionString;
		yourself
]
