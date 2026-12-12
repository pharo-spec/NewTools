Extension { #name : 'PharoShortcuts' }

{ #category : '*NewTools-Pulse' }
PharoShortcuts >> openSpotterCommandsShortcut [

	^ Character cr meta shift asShortcut
]

{ #category : '*NewTools-Pulse' }
PharoShortcuts >> openSpotterEnvironmentShortcut [

	^ Character cr shift
]

{ #category : '*NewTools-Pulse' }
PharoShortcuts >> openSpotterWindowsShortcut [

	^ Character cr shift alt asShortcut
]
