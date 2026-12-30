Extension { #name : 'RGElementDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGElementDefinition >> updateForRenamedClass: aClass from: oldName [
	"I find my class by its name, so take the new name when aClass is my class.
	 My parent is a ring class with the old name, or nil. Without a parent, I look for my class by the name alone."

	| renamedClass |
	self instanceSideParentName = oldName ifFalse: [ ^ self ].
	renamedClass := self isMeta
		                ifTrue: [ aClass classSide ]
		                ifFalse: [ aClass ].
	self
		basicParent: nil;
		parentName: renamedClass name
]
