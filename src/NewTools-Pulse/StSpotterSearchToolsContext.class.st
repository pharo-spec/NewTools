Class {
	#name : 'StSpotterSearchToolsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSpotterSearchToolsContext >> associatedProcessors [

	^ { StWorldMenuProcessor }
]

{ #category : 'accessing' }
StSpotterSearchToolsContext >> searchPlaceholder [

	^ 'Search for system tools...'
]
