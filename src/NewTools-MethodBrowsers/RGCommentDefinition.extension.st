Extension { #name : 'RGCommentDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> acceptSource: aText notifying: aRequestor [
	"Make aText the comment of my class, as the method browser does when the user accepts it"

	^ self methodClass comment: aText asString
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> isDefinedInPackage: aPackage [

	^ aPackage includesClass: self methodClass
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> isDeprecated [

	^ self methodClass ifNil: [ false ] ifNotNil: [ :class | class isDeprecated ]
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> isDoIt [

	^ false
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> isTestMethod [

	^ false
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> protocolName [

	^ 'class comment'
]
