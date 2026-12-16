Extension { #name : 'PharoShortcuts' }

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openPulseCommandsShortcut [

	^ Character cr meta shift asShortcut
]

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openPulseEnvironmentShortcut [

	^ Character cr shift
]

{ #category : '*NewTools-Spotter' }
PharoShortcuts >> openPulseWindowsShortcut [

	^ Character cr shift alt asShortcut
]
