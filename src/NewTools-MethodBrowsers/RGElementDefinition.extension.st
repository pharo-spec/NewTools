Extension { #name : 'RGElementDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGElementDefinition >> updateForRenamedClass: aClass from: oldName [
	"I find my class by its name. When aClass is my class, take it again as my class under its new name."

	self instanceSideParentName = oldName ifFalse: [ ^ self ].
	self parent: (self isMeta
		 ifTrue: [ aClass classSide ]
		 ifFalse: [ aClass ]) asRingDefinition
]
