Extension { #name : 'Object' }

{ #category : '*NewTools-Pulse' }
Object >> asStSpotterCandidateLink [

	^ StSpotterCandidateLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> asStSpotterProcessorLink [

	^ StSpotterProcessorLink value: self
]

{ #category : '*NewTools-Pulse' }
Object >> spotterPreview: aBuilder [

	^ self displayString spotterPreview: aBuilder
]

{ #category : '*NewTools-Pulse' }
Object >> stActDefault [

	^ self inspect
]
