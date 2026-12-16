Extension { #name : 'Object' }

{ #category : '*NewTools-Spotter' }
Object >> asStSpotterCandidateLink [

	^ StSpotterCandidateLink value: self
]

{ #category : '*NewTools-Spotter' }
Object >> asStSpotterSourceLink [

	^ StSpotterSourceLink value: self
]

{ #category : '*NewTools-Spotter' }
Object >> spotterPreview: aBuilder [

	^ self displayString spotterPreview: aBuilder
]

{ #category : '*NewTools-Spotter' }
Object >> stActDefault [

	^ self inspect
]
