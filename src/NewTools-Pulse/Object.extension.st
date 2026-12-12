Extension { #name : 'Object' }

{ #category : '*NewTools-Pulse' }
Object >> asStPulseCandidateLink [

	^ StPulseCandidateLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> asStPulseProcessorLink [

	^ StPulseProcessorLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> pulsePreview: aBuilder [

	^ self displayString pulsePreview: aBuilder
]

{ #category : '*NewTools-Pulse' }
Object >> stActDefault [

	^ self inspect
]
