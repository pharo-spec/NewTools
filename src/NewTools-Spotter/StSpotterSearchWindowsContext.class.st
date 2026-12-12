Class {
	#name : 'StSpotterSearchWindowsContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'class initialization' }
StSpotterSearchWindowsContext class >> initialize [
	"StPulseSearchWindowsContext is the former name of this class."

	self deprecatedAliases: #( #StPulseSearchWindowsContext )
]

{ #category : 'accessing' }
StSpotterSearchWindowsContext >> associatedProcessors [

	^ { StWindowsProcessor }
]

{ #category : 'accessing' }
StSpotterSearchWindowsContext >> searchPlaceholder [

	^ 'Search for open windows...'
]
