Class {
	#name : 'StSpotterSearchEnvironmentContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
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
