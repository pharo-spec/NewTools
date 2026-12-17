Class {
	#name : 'StPulseSearchToolsContext',
	#superclass : 'StPulseSearchContext',
	#category : 'NewTools-Spotter-Pulse',
	#package : 'NewTools-Spotter',
	#tag : 'Pulse'
}

{ #category : 'accessing' }
StPulseSearchToolsContext >> associatedSources [

	^ { StWorldMenuSource }
]

{ #category : 'accessing' }
StPulseSearchToolsContext >> searchPlaceholder [

	^ 'Search for system tools...'
]
