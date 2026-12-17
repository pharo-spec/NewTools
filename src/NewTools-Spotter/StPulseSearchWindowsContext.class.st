Class {
	#name : 'StPulseSearchWindowsContext',
	#superclass : 'StPulseSearchContext',
	#category : 'NewTools-Spotter-Pulse',
	#package : 'NewTools-Spotter',
	#tag : 'Pulse'
}

{ #category : 'accessing' }
StPulseSearchWindowsContext >> associatedSources [

	^ { StWindowsSource }
]

{ #category : 'accessing' }
StPulseSearchWindowsContext >> searchPlaceholder [

	^ 'Search for open windows...'
]
