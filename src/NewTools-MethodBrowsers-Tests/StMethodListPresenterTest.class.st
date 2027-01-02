Class {
	#name : 'StMethodListPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'application',
		'presenter'
	],
	#category : 'NewTools-MethodBrowsers-Tests',
	#package : 'NewTools-MethodBrowsers-Tests'
}

{ #category : 'running' }
StMethodListPresenterTest >> setUp [

	super setUp.
	application := StMethodListApplicationStub new.
	presenter := StMethodListPresenter newApplication: application.
	presenter methods: { self class >> #setUp }.
	presenter selectIndex: 1
]

{ #category : 'tests' }
StMethodListPresenterTest >> testBrowseHistoryOpensTheToolOnTheSelectedMethod [

	| tool |
	tool := StCommitHistoryToolStub new.
	application register: tool as: #commitHistory.

	presenter doBrowseHistory.

	self assert: tool browsedMethod equals: self class >> #setUp
]

{ #category : 'tests' }
StMethodListPresenterTest >> testBrowseHistoryWithoutToolInforms [

	application unregisterToolWithRole: #commitHistory.

	presenter doBrowseHistory.

	self assert: application informedMessage equals: 'There is no tool to browse the commit history'
]
