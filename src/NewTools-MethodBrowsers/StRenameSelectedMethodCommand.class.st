"
I invoke the rename method refactoring on the currently selected method.

My context only needs to provide #selectedMethod, #selectionIncludesClassComment and #allScopes.
"
Class {
	#name : 'StRenameSelectedMethodCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Commands',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Commands'
}

{ #category : 'default' }
StRenameSelectedMethodCommand class >> defaultDescription [

	^ 'Rename selected method'
]

{ #category : 'accessing' }
StRenameSelectedMethodCommand class >> defaultIconName [

	^ #edit
]

{ #category : 'default' }
StRenameSelectedMethodCommand class >> defaultName [

	^ '(R) Rename'
]

{ #category : 'accessing' }
StRenameSelectedMethodCommand class >> defaultShortcut [

	^ $r actionModifier
]

{ #category : 'testing' }
StRenameSelectedMethodCommand >> canBeExecuted [

	^ context selectedMethod isNotNil and: [ context selectionIncludesClassComment not ]
]

{ #category : 'executing' }
StRenameSelectedMethodCommand >> execute [

	(ReRenameMethodDriver new
			scopes: context allScopes 
			model: (RBNamespace onEnvironment: context allScopes first)
			renameMethodSignature: context selectedMethod 
			in: context selectedMethod methodClass) 
		runRefactoring
]
