Class {
	#name : 'ClyMatchingPackageScopeTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Scopes-Tests',
	#package : 'NewTools-Scopes-Tests'
}

{ #category : 'tests' }
ClyMatchingPackageScopeTest >> testMatchingPackageScopeEquality [

	| scope1 scope2 scope3 pkgA pkgB |
	pkgA := RBPackage named: 'Kernel-Core'.
	pkgB := RBPackage named: 'Collections-Core'. 
	scope1 := ClyMatchingPackageScope ofAll: { pkgA } in: nil withName: 'Kernel-'.
	scope2 := ClyMatchingPackageScope ofAll: { pkgA } in: nil withName: 'Kernel-'.

	self assert: scope1 = scope2.
	scope3 := ClyMatchingPackageScope ofAll: { pkgA } in: nil withName: 'Kernel-Core-'.
	self deny: scope1 = scope3. 
	scope3 := ClyMatchingPackageScope ofAll: { pkgB } in: nil withName: 'Collections-'.
	self deny: scope1 = scope3
]

{ #category : 'tests' }
ClyMatchingPackageScopeTest >> testMatchingPackageScopeHash [

	| scope1 scope2 scope3 pkgA pkgB |
	pkgA := RBPackage named: 'Kernel-Core'.
	pkgB := RBPackage named: 'Collections-Core'.

	scope1 := ClyMatchingPackageScope ofAll: { pkgA } in: nil withName: 'Kernel-'.
	scope2 := ClyMatchingPackageScope ofAll: { pkgA } in: nil withName: 'Kernel-'.
	scope3 := ClyMatchingPackageScope ofAll: { pkgB } in: nil withName: 'Collections-'.
	self assert: scope1 hash equals: scope2 hash.
	self deny: scope1 hash equals: scope3 hash
]

{ #category : 'tests' }
ClyMatchingPackageScopeTest >> testSplitOnMatchingScopesFiltersByPrefix [

	| packages scope splitScopes collected |
	packages := OrderedCollection new.
	packages add: (RBPackage named: 'Kernel-ExtraUtils').
	packages add: (RBPackage named: 'Kernel-Tests').
	packages add: (RBPackage named: 'Collections-Strings'). 

	scope := ClyMatchingPackageScope ofAll: packages in: nil withName: ''.
	splitScopes := scope splitOnMatchingScopes.

	collected := OrderedCollection new.
	splitScopes do: [ :s | s packagesDo: [ :p | collected add: p name ] ].
	
	self assert: splitScopes size equals: 2.
	self assert: (collected includes: 'Kernel-ExtraUtils').
	self assert: (collected includes: 'Kernel-Tests').
	self assert: (collected includes: 'Collections-Strings')
]
