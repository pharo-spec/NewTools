Class {
	#name : 'StSpotterSearchToolsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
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
