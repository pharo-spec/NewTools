Extension { #name : 'PharoShortcuts' }

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openSpotterCommandsShortcut [

	^ Character cr meta shift asShortcut
]

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openSpotterEnvironmentShortcut [

	^ Character cr shift
]

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openSpotterWindowsShortcut [

	^ Character cr shift alt asShortcut
]
