Class {
	#name : 'StSpotterSearchWindowsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterSearchWindowsContext >> associatedProcessors [

	^ { StWindowsProcessor }
]

{ #category : 'accessing' }
StSpotterSearchWindowsContext >> searchPlaceholder [

	^ 'Search for open windows...'
]
