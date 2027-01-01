Class {
	#name : 'StVersionBrowserPresenterTest',
	#superclass : 'TestCase',
	#category : 'NewTools-MethodBrowsers-Tests',
	#package : 'NewTools-MethodBrowsers-Tests'
}

{ #category : 'tests' }
StVersionBrowserPresenterTest >> testDiffModeWithHaltOnceDoesNotSignalDNU [

	| method browser converter |
	[
		StMethodBrowserDummyClass compile: 'tmpHaltOnceMethod
	self haltOnce.
	^ 42'.
		method := StMethodBrowserDummyClass >> #tmpHaltOnceMethod.
		browser := StVersionBrowserPresenter on: method asRingDefinition.
		converter := DiffLineChangeRecordConverter
			methodReference: method asRingDefinition
			referencesList: browser changeList.
		browser showDiffLineWithConverter: converter.
		browser textConverter method: method.
		self
			shouldnt: [ browser updateDiffLine: { 'tmpHaltOnceMethod ^ 1'. method sourceCode } ]
			raise: MessageNotUnderstood ]
		ensure: [
			(StMethodBrowserDummyClass includesSelector: #tmpHaltOnceMethod) ifTrue: [
				StMethodBrowserDummyClass removeSelector: #tmpHaltOnceMethod ] ]
]
