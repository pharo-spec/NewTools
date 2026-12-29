Extension { #name : 'RGMethodDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGMethodDefinition >> acceptSource: aText notifying: aRequestor [
	"Compile aText in my class, as the method browser does when the user accepts it"

	^ self methodClass
		  compile: aText
		  classified: self protocol
		  withStamp: DateAndTime now
		  notifying: aRequestor
		  logSource: true
]

{ #category : '*NewTools-MethodBrowsers' }
RGMethodDefinition >> afterRenamingClass: aClass from: oldName [
	"Answer the item that takes my place in a list once aClass has a new name.
	 I find my class by its name, so answer the method of the renamed class."

	| renamedClass previousName |
	renamedClass := self isMeta
		                ifTrue: [ aClass classSide ]
		                ifFalse: [ aClass ].
	previousName := self isMeta
		                ifTrue: [ oldName , ' class' ]
		                ifFalse: [ oldName ].
	^ self parentName = previousName
		  ifTrue: [ renamedClass compiledMethodAt: self selector ifAbsent: [ self ] ]
		  ifFalse: [ self ]
]

{ #category : '*NewTools-MethodBrowsers' }
RGMethodDefinition >> displayName [

	^ String streamContents: [ :aStream | 
		self parentName 
			ifNotNil: [ aStream << self parentName << '>>' ].
		aStream print: self selector ]
]

{ #category : '*NewTools-MethodBrowsers' }
RGMethodDefinition >> isDefinedInPackage: aPackage [

	^ aPackage includesSelector: self selector ofClass: self methodClass
]
