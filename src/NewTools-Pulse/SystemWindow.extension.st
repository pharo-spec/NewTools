Extension { #name : 'SystemWindow' }

{ #category : '*NewTools-Pulse' }
SystemWindow >> stActDefault [

	^ self isTopWindow
		ifTrue: [ self comeToFront ] "rise above non-window morphs"
		ifFalse:[ self restoreAndActivate ]
]
