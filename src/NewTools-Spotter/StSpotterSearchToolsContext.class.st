Class {
	#name : 'StSpotterSearchToolsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'class initialization' }
StSpotterSearchToolsContext class >> initialize [
	"StPulseSearchToolsContext is the former name of this class."

	self deprecatedAliases: #( #StPulseSearchToolsContext )
]

{ #category : 'accessing' }
StSpotterSearchToolsContext >> associatedProcessors [

	^ { StWorldMenuProcessor }
]

{ #category : 'accessing' }
StSpotterSearchToolsContext >> searchPlaceholder [

	^ 'Search for system tools...'
]
