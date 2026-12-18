Extension { #name : 'Package' }

{ #category : '*NewTools-Spotter-Extensions' }
Package >> stActDefault [

	^ (Smalltalk tools toolNamed: #browser) openOnPackage: self
]
