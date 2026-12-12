Extension { #name : 'ToolShortcutsCategory' }

{ #category : '*NewTools-Spotter' }
ToolShortcutsCategory >> openSpotterCommands [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openSpotterCommandsShortcut action: [ :target | 
		| selection spot |
		selection := target selection.
		spot := (self tools toolNamed: #spotter).
		(spot insertsSelection and: [ selection isNotNil ])
			ifTrue: [ spot  openWithTextOnCommands: selection ]
			ifFalse: [ spot openWithTextOnCommands: '' ] ]
]

{ #category : '*NewTools-Spotter' }
ToolShortcutsCategory >> openSpotterEnvironment [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openSpotterEnvironmentShortcut action: [ :target |
		  | selection spotter |
		  selection := target selection.
		  spotter := self tools toolNamed: #spotter.
		  (spotter insertsSelection and: [ selection isNotNil ]) ifTrue: [ spotter openWithTextOnEnvironment: selection ] ifFalse: [ spotter openWithTextOnEnvironment: '' ] ]
]

{ #category : '*NewTools-Spotter' }
ToolShortcutsCategory >> openSpotterWindows [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openSpotterWindowsShortcut action: [ :target | 
		| selection spot |
		selection := target selection.
		spot := (self tools toolNamed: #spotter).
		(spot insertsSelection and: [ selection isNotNil ])
			ifTrue: [ spot  openWithTextOnWindows: selection ]
			ifFalse: [ spot openWithTextOnWindows: '' ] ]
]
