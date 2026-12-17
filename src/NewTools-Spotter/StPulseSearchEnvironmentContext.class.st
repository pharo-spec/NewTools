Class {
	#name : 'StPulseSearchEnvironmentContext',
	#superclass : 'StPulseSearchContext',
	#category : 'NewTools-Spotter-Pulse',
	#package : 'NewTools-Spotter',
	#tag : 'Pulse'
}

{ #category : 'accessing' }
StPulseSearchEnvironmentContext >> associatedSources [

	^ { StCompleshionSource }
]

{ #category : 'accessing' }
StPulseSearchEnvironmentContext >> searchPlaceholder [

	^ 'Search for classes, methods, packages...'
]
