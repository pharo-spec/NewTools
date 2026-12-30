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
