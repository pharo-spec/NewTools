Class {
	#name : 'StSpotterSearchEnvironmentContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterSearchEnvironmentContext >> associatedProcessors [

	^ { StUnifiedProcessor }
]

{ #category : 'accessing' }
StSpotterSearchEnvironmentContext >> searchPlaceholder [

	^ 'Search for classes, methods, packages...'
]
