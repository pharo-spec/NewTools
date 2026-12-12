Extension { #name : 'Object' }

{ #category : '*NewTools-Pulse' }
Object >> asStSpotterCandidateLink [

	^ StPulseCandidateLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> asStSpotterProcessorLink [

	^ StPulseProcessorLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> spotterPreview: aBuilder [

	^ self displayString spotterPreview: aBuilder
]

{ #category : '*NewTools-Pulse' }
Object >> stActDefault [

	^ self inspect
]
