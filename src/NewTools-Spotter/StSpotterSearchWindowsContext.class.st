Class {
	#name : 'StSpotterSearchWindowsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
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
