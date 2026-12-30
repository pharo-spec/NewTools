Extension { #name : 'RGElementDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGElementDefinition >> updateForRenamedClass: aClass from: oldName [
	"I find my class by its name, so take the new name when aClass is my class.
	 The parent is always the instance side: a ring metaclass raises an error once its class is removed."

	| renamedClass |
	self instanceSideParentName = oldName ifFalse: [ ^ self ].
	renamedClass := self isMeta
		                ifTrue: [ aClass classSide ]
		                ifFalse: [ aClass ].
	self
		basicParent: aClass asRingDefinition;
		parentName: renamedClass name
]
