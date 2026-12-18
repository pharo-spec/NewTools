Extension { #name : 'CoSelectorEntry' }

{ #category : '*NewTools-Spotter-Compleshion' }
CoSelectorEntry >> spotterEntriesIn: aSource [
	"The implementors of my selector; none for a symbol that is not implemented."

	^ (aSource implementorsOf: contents asSymbol) collect: [ :each | StMethodEntry on: each ]
]
