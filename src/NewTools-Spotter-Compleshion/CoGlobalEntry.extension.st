Extension { #name : 'CoGlobalEntry' }

{ #category : '*NewTools-Spotter-Compleshion' }
CoGlobalEntry >> spotterEntriesIn: aSource [
	"Only classes and traits are shown, not the other globals."

	| global |
	global := self class environment at: contents asSymbol ifAbsent: [ ^ #(  ) ].
	^ global isClassOrTrait
		  ifTrue: [ { (StClassEntry on: global) } ]
		  ifFalse: [ #(  ) ]
]
