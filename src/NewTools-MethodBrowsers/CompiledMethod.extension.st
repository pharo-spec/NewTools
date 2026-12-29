Extension { #name : 'CompiledMethod' }

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> acceptSource: aText notifying: aRequestor [
	"Compile aText in my class, as the method browser does when the user accepts it"

	^ self methodClass
		  compile: aText
		  classified: self protocol
		  withStamp: DateAndTime now
		  notifying: aRequestor
		  logSource: true
]

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> afterRenamingClass: aClass from: oldName [
	"Answer the item that takes my place in a list once aClass has a new name.
	 I know my class itself and not its name, so I stay valid."

	^ self
]

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> isDefinedInPackage: aPackage [

	^ aPackage includesSelector: self selector ofClass: self methodClass
]

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> isMethod [
	"Ring definitions answer it too: a list can hold methods, ring methods and class comments"

	^ true
]
