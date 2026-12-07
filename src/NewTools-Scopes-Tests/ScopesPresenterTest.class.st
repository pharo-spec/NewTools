Class {
	#name : 'ScopesPresenterTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'browser'
	],
	#category : 'NewTools-Scopes-Tests',
	#package : 'NewTools-Scopes-Tests'
}

{ #category : 'running' }
ScopesPresenterTest >> tearDown [

	browser ifNotNil: [ browser withWindowDo: #close ].
	super tearDown
]

{ #category : 'tests' }
ScopesPresenterTest >> testShowReferencesToClassOpensMethodBrowser [

	| application presenter |
	application := ScopesApplicationStub new.
	application register: StMethodBrowser as: #messageList.
	presenter := ScopesPresenter newApplication: application model: ScopesManager new.

	browser := presenter showReferencesToClass: ScClassC.

	self assert: browser class equals: StMethodBrowser.
	self assert: (browser methods includes: self class >> testSelector)
]
