Extension { #name : 'CompiledMethod' }

{ #category : '*NewTools-Pulse' }
CompiledMethod >> pulsePreview: aBuilder [

	^ aBuilder newCode
		beForMethod: self;
		beNotEditable;
		text: self sourceCode;
		yourself
]

{ #category : '*NewTools-Pulse' }
CompiledMethod >> stActDefault [
	^ self browse
]
