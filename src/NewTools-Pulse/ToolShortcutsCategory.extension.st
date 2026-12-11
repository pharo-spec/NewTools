Extension { #name : 'ToolShortcutsCategory' }

{ #category : '*NewTools-Pulse' }
ToolShortcutsCategory >> openPulseCommands [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openPulseCommandsShortcut action: [ :target | 
		| selection spot |
		selection := target selection.
		spot := (self tools toolNamed: #pulse).
		(spot insertsSelection and: [ selection isNotNil ])
			ifTrue: [ spot  openWithTextOnCommands: selection ]
			ifFalse: [ spot openWithTextOnCommands: '' ] ]
]

{ #category : '*NewTools-Pulse' }
ToolShortcutsCategory >> openPulseEnvironment [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openPulseEnvironmentShortcut action: [ :target |
		  | selection pulse |
		  selection := target selection.
		  pulse := self tools toolNamed: #pulse.
		  (pulse insertsSelection and: [ selection isNotNil ]) ifTrue: [ pulse openWithTextOnEnvironment: selection ] ifFalse: [ pulse openWithTextOnEnvironment: '' ] ]
]

{ #category : '*NewTools-Pulse' }
ToolShortcutsCategory >> openPulseWindows [

	<shortcut>
	^ KMKeymap shortcut: PharoShortcuts current openPulseWindowsShortcut action: [ :target | 
		| selection spot |
		selection := target selection.
		spot := (self tools toolNamed: #pulse).
		(spot insertsSelection and: [ selection isNotNil ])
			ifTrue: [ spot  openWithTextOnWindows: selection ]
			ifFalse: [ spot openWithTextOnWindows: '' ] ]
]
