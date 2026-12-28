Extension { #name : 'RGCommentDefinition' }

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
