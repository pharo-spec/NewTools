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
CompiledMethod >> isDefinedInPackage: aPackage [

	^ aPackage includesSelector: self selector ofClass: self methodClass
]

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> isMethod [
	"Ring definitions answer it too: a list can hold methods, ring methods and class comments"

	^ true
]

{ #category : '*NewTools-MethodBrowsers' }
CompiledMethod >> updateForRenamedClass: aClass from: oldName [
	"Ring definitions find their class by its name and must update it. I know my class itself, so I have nothing to do."

	
]
