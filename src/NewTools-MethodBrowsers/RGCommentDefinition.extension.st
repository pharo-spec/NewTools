Extension { #name : 'RGCommentDefinition' }

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> acceptSource: aText notifying: aRequestor [
	"Make aText the comment of my class, as the method browser does when the user accepts it"

	^ self methodClass comment: aText asString
]

{ #category : '*NewTools-MethodBrowsers' }
RGCommentDefinition >> afterRenamingClass: aClass from: oldName [
	"Answer the item that takes my place in a list once aClass has a new name.
	 I find my class by its name, so answer a new definition for the renamed class."

	^ self parentName = oldName
		  ifTrue: [ self class realClass: aClass ]
		  ifFalse: [ self ]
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
