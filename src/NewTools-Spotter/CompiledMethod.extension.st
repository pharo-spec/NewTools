Extension { #name : 'CompiledMethod' }

{ #category : '*NewTools-Spotter' }
CompiledMethod >> spotterPreview: aBuilder [

	^ aBuilder newCode
		beForMethod: self;
		beNotEditable;
		text: self sourceCode;
		yourself
]

{ #category : '*NewTools-Spotter' }
CompiledMethod >> stActDefault [
	^ self browse
]
