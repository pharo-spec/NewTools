Extension { #name : 'RBPackageEnvironment' }

{ #category : '*NewTools-Scopes-Editor' }
RBPackageEnvironment >> asScopeNode [

	^ ScopePackageNode on: self
]
