Class {
	#name : 'StSpotterSearchEnvironmentContext',
	#superclass : 'StSpotterSearchContext',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'class initialization' }
StSpotterSearchEnvironmentContext class >> initialize [
	"StPulseSearchEnvironmentContext is the former name of this class."

	self deprecatedAliases: #( #StPulseSearchEnvironmentContext )
]

{ #category : 'accessing' }
StSpotterSearchEnvironmentContext >> associatedProcessors [

	^ { StUnifiedProcessor }
]

{ #category : 'accessing' }
StSpotterSearchEnvironmentContext >> searchPlaceholder [

	^ 'Search for classes, methods, packages...'
]
