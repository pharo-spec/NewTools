"
I test the method browser on class comments, as a search in the class comments opens it:

```
SystemNavigation default browseClassCommentsWithString: 'debugger' matchCase: false
```
"
Class {
	#name : 'StMethodBrowserClassCommentTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'browser',
		'classFactory',
		'class',
		'comment',
		'method'
	],
	#category : 'NewTools-MethodBrowsers-Tests',
	#package : 'NewTools-MethodBrowsers-Tests'
}

{ #category : 'helpers' }
StMethodBrowserClassCommentTest >> openBrowserOn: items [
	"Keep the browser before it opens, so that tearDown closes it when opening fails"

	StMethodBrowser browse: items withInitializationBlock: [ :aBrowser |
			browser := aBrowser.
			aBrowser methods: items ]
]

{ #category : 'helpers' }
StMethodBrowserClassCommentTest >> runnableCommandNames [

	^ browser methodList listPresenter actions allCommands
		  select: [ :command | command canBeExecuted ]
		  thenCollect: [ :command | command name ]
]

{ #category : 'helpers' }
StMethodBrowserClassCommentTest >> selectItem: anItem [

	browser methodList unselectAll.
	browser selectIndex: (browser methods indexOf: anItem)
]

{ #category : 'running' }
StMethodBrowserClassCommentTest >> setUp [

	super setUp.
	classFactory := ClassFactoryForTestCase environment: self class environment.
	class := classFactory newClass.
	class
		comment: 'I keep Widgets. For example: a wheel';
		compile: 'wheel ^ 4' classified: 'accessing'.
	comment := RGCommentDefinition realClass: class.
	method := class >> #wheel
]

{ #category : 'running' }
StMethodBrowserClassCommentTest >> tearDown [

	browser ifNotNil: [
			browser
				unregisterFromAnnouncements;
				withWindowDo: #close ].
	classFactory cleanUp.
	super tearDown
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testAcceptChangesComment [

	self openBrowserOn: { comment }.

	browser accept: 'I keep wheels' notifying: nil.

	self assert: class comment equals: 'I keep wheels'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testCommandsOnComment [

	self openBrowserOn: { comment. method }.
	self selectItem: comment.

	self
		assertCollection: self runnableCommandNames
		hasSameElements: { 'Browse full'. 'Inspect method'. 'Dismiss from results'. 'Class References' }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testCommandsOnCommentAndMethod [

	self openBrowserOn: { comment. method }.
	browser methodList listPresenter selectAll.

	self
		assertCollection: self runnableCommandNames
		hasSameElements: { 'Browse full'. 'Inspect method'. 'Dismiss from results'. 'Class References' }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testCommandsOnMethod [

	self openBrowserOn: { comment. method }.
	self selectItem: method.

	self
		assertCollection: self runnableCommandNames
		includesAll: { 'Senders'. 'Implementors'. 'Versions'. 'Breakpoint'. '(R) Rename'. '(R) Remove' }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testFilter [

	self openBrowserOn: { comment. method }.

	browser filterPresenter filterInputPresenter text: '>> comment'.

	self assertCollection: browser methods hasSameElements: { comment }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testOpenOnComments [

	self openBrowserOn: { comment }.

	self assertCollection: browser methods hasSameElements: { comment }.
	self assert: (browser methodList locationOf: comment) equals: class name , ' (class comment)'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testOpenOnCommentsAndMethods [

	self openBrowserOn: { method. comment }.

	self assertCollection: browser methods hasSameElements: { comment. method }.
	self assert: (browser methodList locationOf: comment) equals: class name , ' (class comment)'.
	self assert: (browser methodList locationOf: method) equals: class name , ' (accessing)'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRemoveClass [

	| otherMethod |
	otherMethod := Object >> #printString.
	self openBrowserOn: { comment. otherMethod }.

	class removeFromSystem.

	self assertCollection: browser methods hasSameElements: { otherMethod }.
	self assertCollection: browser allMethods hasSameElements: { otherMethod }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRenameClass [

	self openBrowserOn: { comment }.

	class rename: class name , 'Renamed'.

	self assert: browser methods size equals: 1.
	self assert: browser methods first methodClass identicalTo: class
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testScopes [

	self openBrowserOn: { comment. method. Object >> #printString }.
	self selectItem: comment.

	browser toolbarPresenter scopeList items do: [ :scope |
			self assertCollection: (scope selectMessagesFrom: browser allMethods) includesAll: { comment. method } ]
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testSelectionMarksSearchedText [
	"The search also finds parts of words, and text that looks like a keyword"

	self openBrowserOn: { comment. method }.

	{ 'Widgets'. 'idget'. 'example: a'. 'WHEEL' } do: [ :searched |
			| interval |
			browser highlight: searched.
			self selectItem: comment.
			self assert: browser codeEditor text asString equals: class comment.
			interval := browser codeEditor codePresenter selectionInterval.
			self assert: (class comment copyFrom: interval first to: interval last) asLowercase equals: searched asLowercase ]
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testSort [

	| sorted |
	self openBrowserOn: { method. comment }.

	sorted := browser methodList listPresenter contentView columns
		          select: [ :column | column sortFunction isNotNil ]
		          thenCollect: [ :column | (browser methods sorted: column sortFunction) asArray ].

	self assert: sorted first equals: { comment. method }.
	self assertCollection: sorted last hasSameElements: { comment. method }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testToolbarButtons [

	| disabled |
	self openBrowserOn: { comment. method }.
	disabled := [
	            ((browser toolbarPresenter readSlotNamed: #toolbarPresenter) items reject: [ :button | button isEnabled ])
		            collect: [ :button | button label ] ].

	self selectItem: comment.
	self assertCollection: disabled value hasSameElements: { 'Senders'. 'Implementors'. 'Versions'. 'Commit history' }.

	self selectItem: method.
	self assertEmpty: disabled value
]
