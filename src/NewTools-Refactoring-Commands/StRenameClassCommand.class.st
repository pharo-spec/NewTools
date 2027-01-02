"
Rename selected class from a code presenter
"
Class {
	#name : 'StRenameClassCommand',
	#superclass : 'StRefactoringClassCommand',
	#category : 'NewTools-Refactoring-Commands',
	#package : 'NewTools-Refactoring-Commands'
}

{ #category : 'default' }
StRenameClassCommand class >> defaultDescription [

	^ 'Rename selected class'
]

{ #category : 'accessing' }
StRenameClassCommand class >> defaultIconName [

	^ #edit 
]

{ #category : 'default' }
StRenameClassCommand class >> defaultName [

	^ '(R) Rename class'
]

{ #category : 'accessing' }
StRenameClassCommand class >> defaultShortcut [

	^ $r actionModifier
]

{ #category : 'accessing' }
StRenameClassCommand class >> priority [

	^ 2
]

{ #category : 'executing' }
StRenameClassCommand >> prepareDriver [

	^ (ReRenameClassDriver rename: self codePresenter selectedNode name)
		  application: self application;
		  model: (RBNamespace onEnvironment: context allScopes first);
		  scopes: context allScopes
]
