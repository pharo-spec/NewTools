Extension { #name : 'Package' }

{ #category : '*NewTools-Pulse' }
Package >> stActDefault [

	^ (Smalltalk tools toolNamed: #browser) openOnPackage: self
]
