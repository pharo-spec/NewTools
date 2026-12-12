Extension { #name : 'Package' }

{ #category : '*NewTools-Spotter' }
Package >> stActDefault [

	^ (Smalltalk tools toolNamed: #browser) openOnPackage: self
]
