Extension { #name : 'SystemWindow' }

{ #category : '*NewTools-Spotter' }
SystemWindow >> stActDefault [

	^ self isTopWindow
		ifTrue: [ self comeToFront ] "rise above non-window morphs"
		ifFalse:[ self restoreAndActivate ]
]
