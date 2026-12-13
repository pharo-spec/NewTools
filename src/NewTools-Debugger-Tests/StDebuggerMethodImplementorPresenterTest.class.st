"
I test StDebuggerMethodImplementorPresenter, the debugger extension that creates the method a DNU asks for, in particular the choice of the package that makes the new method an extension.
"
Class {
	#name : 'StDebuggerMethodImplementorPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'debugger',
		'presenter',
		'extensionPackage'
	],
	#category : 'NewTools-Debugger-Tests-Presenters',
	#package : 'NewTools-Debugger-Tests',
	#tag : 'Presenters'
}

{ #category : 'running' }
StDebuggerMethodImplementorPresenterTest >> setUp [

	super setUp.
	extensionPackage := self packageOrganizer ensurePackage: 'NewTools-Debugger-Tests-ExtensionForTests'.
	debugger := StTestDebuggerProvider new debuggerWithDNUContext.
	debugger
		application: debugger class currentApplication;
		initialize.
	presenter := StDebuggerMethodImplementorPresenter newApplication: debugger application model: debugger
]

{ #category : 'running' }
StDebuggerMethodImplementorPresenterTest >> tearDown [

	(StTestDebuggerProvider includesSelector: #foobar) ifTrue: [ StTestDebuggerProvider removeSelector: #foobar ].
	extensionPackage removeFromSystem.
	debugger unsubscribeFromSystemAnnouncer.
	debugger debuggerClientModel clear.
	debugger session clear.
	super tearDown
]

{ #category : 'tests' }
StDebuggerMethodImplementorPresenterTest >> testExtendingAnotherPackagePutsItsExtensionProtocolInTheField [

	presenter extendPackage: extensionPackage.

	self assert: presenter protocolInput text equals: '*NewTools-Debugger-Tests-ExtensionForTests'.
	self assert: presenter protocol equals: '*NewTools-Debugger-Tests-ExtensionForTests'
]

{ #category : 'tests' }
StDebuggerMethodImplementorPresenterTest >> testExtendingThePackageOfTheClassClearsTheField [

	presenter extendPackage: extensionPackage.

	presenter extendPackage: presenter classesAndTraits selectedItem package.

	self assert: presenter protocol isNil
]

{ #category : 'tests' }
StDebuggerMethodImplementorPresenterTest >> testImplementMethodInAnotherPackageCreatesAnExtension [
	"https://github.com/pharo-project/pharo/issues/11735"

	| method |
	presenter extendPackage: extensionPackage.

	presenter implementMethod.

	method := StTestDebuggerProvider >> #foobar.
	self assert: method isExtension.
	self assert: method package equals: extensionPackage
]

{ #category : 'tests' }
StDebuggerMethodImplementorPresenterTest >> testImplementMethodInTypedProtocol [

	presenter protocolInput text: 'accessing'.

	presenter implementMethod.

	self assert: (StTestDebuggerProvider >> #foobar) protocolName equals: #accessing
]

{ #category : 'tests' }
StDebuggerMethodImplementorPresenterTest >> testProtocolCompletionProposesAllTheProtocolsOfTheSystem [
	"The class protocols come first, but every protocol of the system can be chosen."

	| proposals |
	proposals := presenter protocolInput entryCompletion dataSourceBlock value: ''.

	self assert: (proposals first: presenter classProtocolNames size) equals: presenter classProtocolNames.
	self assert: (proposals includesAll: (Morph protocols reject: [ :each | each isExtensionProtocol ] thenCollect: [ :each | each name ]))
]
