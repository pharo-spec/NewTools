Extension { #name : 'RBPackageEnvironment' }

{ #category : '*NewTools-MethodBrowsers' }
RBPackageEnvironment >> selectMessagesFrom: aCollectionOfCompiledMethod [ 
	"Answer a <Collection> of <CompiledMethod> present in the receiver.
	 A class comment is present when its class is defined in one of the packages."

	^ self packages flatCollect: [ : aPackage | 
		aCollectionOfCompiledMethod select: [ : cm | 
			(cm isRingObject and: [ cm isComment ])
				ifTrue: [ aPackage includesClass: cm methodClass ]
				ifFalse: [ aPackage
					includesSelector: cm selector 
					ofClass: cm methodClass ] ] ].
]
