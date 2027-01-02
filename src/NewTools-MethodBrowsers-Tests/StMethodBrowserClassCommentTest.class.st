"
I test the method browser on class comments, alone or in a list with methods:

```
StMethodBrowser browse: { RGCommentDefinition realClass: Bag. Bag >> #add: }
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
StMethodBrowserClassCommentTest >> assertEditsBelongTo: aClass [

	self assert: browser selectedMethod methodClass identicalTo: aClass.
	self assert: browser isDirty.
	self assert: browser codeEditor text asString equals: 'I keep edited wheels'.

	browser codeEditor codePresenter triggerSubmitAction.
	self assert: aClass comment equals: 'I keep edited wheels'
]

{ #category : 'helpers' }
StMethodBrowserClassCommentTest >> editComment [
	"Leave unsaved edits in the text of the comment, and answer No when the browser asks to discard them"

	self selectItem: comment.
	browser root application: (StMethodBrowserGroupTestProxy new
			 wrapped: browser application;
			 confirmAnswer: false;
			 yourself).
	browser codeEditor
		text: 'I keep edited wheels';
		markDirty
]

{ #category : 'helpers' }
StMethodBrowserClassCommentTest >> newClassWithPrefix: aString [
	"Answer a class with a comment. With the prefix A or B, the browser lists it before my class"

	| other |
	other := classFactory make: [ :builder | builder name: (aString , class name) asSymbol; package: class package name ].
	other comment: 'I keep Widgets too'.
	^ other
]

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
	"The browser is nil when it could not be created: openBrowserOn: did not reach its block"

	browser ifNotNil: [
			browser codeEditor unmarkDirty.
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
StMethodBrowserClassCommentTest >> testAcceptChangesMethod [

	self openBrowserOn: { comment. method }.
	self selectItem: method.

	browser accept: 'wheel ^ 5' notifying: nil.

	self assert: (class >> #wheel) sourceCode equals: 'wheel ^ 5'.
	self assert: (class >> #wheel) protocolName equals: 'accessing'.
	self assert: class comment equals: 'I keep Widgets. For example: a wheel'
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
StMethodBrowserClassCommentTest >> testModifyMethodKeepsUnsavedEdits [
	"A method enters the list when its new version matches the search, and leaves it when it matches no longer"

	| first |
	first := self newClassWithPrefix: 'A'.
	first compile: 'wheel ^ 4'.
	self openBrowserOn: { RGCommentDefinition realClass: first. comment }.
	browser acceptBlock: [ :item | item sourceCode includesSubstring: 'Widgets' ].
	self editComment.

	first compile: 'wheel ^ ''Widgets'''.
	self assert: browser methods size equals: 3.
	self assert: browser selectedMethod equals: comment.

	first compile: 'wheel ^ 4'.
	self assert: browser methods size equals: 2.
	self assertEditsBelongTo: class.
	self assert: first comment equals: 'I keep Widgets too'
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
StMethodBrowserClassCommentTest >> testRemoveClassAfterRename [
	"Ring definitions still find out that their class is gone, and the browser still follows other methods"

	| other otherMethod |
	other := self newClassWithPrefix: 'A'.
	other compile: 'wheel ^ 4' classified: 'accessing'.
	otherMethod := other >> #wheel.
	class class compile: 'wheel ^ 5' classified: 'accessing'.
	self openBrowserOn: { comment. method asActiveRingDefinition. (class class >> #wheel) asActiveRingDefinition. otherMethod }.
	browser acceptBlock: [ :item | item selector = #roll ].

	class rename: class name , 'Renamed'.
	self assert: browser methods size equals: 4.
	class removeFromSystem.
	self assertCollection: browser methods hasSameElements: { otherMethod }.

	other compile: 'roll ^ 6' classified: 'accessing'.
	self assertCollection: browser methods hasSameElements: { otherMethod. other >> #roll }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRemoveClassKeepsSelection [

	| first second |
	first := self newClassWithPrefix: 'A'.
	second := self newClassWithPrefix: 'B'.
	self openBrowserOn: ({ first. second. class } collect: [ :each | RGCommentDefinition realClass: each ]).
	self selectItem: comment.

	second removeFromSystem.

	self assert: browser selectedMethod equals: comment.
	self assert: browser codeEditor text asString equals: class comment
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRemoveClassKeepsUnsavedEdits [

	| first second |
	first := self newClassWithPrefix: 'A'.
	second := self newClassWithPrefix: 'B'.
	self openBrowserOn: ({ first. second. class } collect: [ :each | RGCommentDefinition realClass: each ]).
	self editComment.

	second removeFromSystem.

	self assertEditsBelongTo: class.
	self assert: first comment equals: 'I keep Widgets too'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRemoveClassOfRingMethod [
	"A ring method finds its class by name, as a class comment does"

	| otherMethod |
	otherMethod := Object >> #printString.
	self openBrowserOn: { method asActiveRingDefinition. otherMethod }.

	class removeFromSystem.

	self assertCollection: browser methods hasSameElements: { otherMethod }
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRemoveEditedClass [
	"The edits stay in the text, and accepting them changes no other class"

	| first |
	first := self newClassWithPrefix: 'A'.
	self openBrowserOn: { RGCommentDefinition realClass: first. comment }.
	self editComment.

	class removeFromSystem.

	self assert: browser selectedMethod isNil.
	self assert: browser codeEditor text asString equals: 'I keep edited wheels'.
	browser codeEditor codePresenter triggerSubmitAction.
	self assert: first comment equals: 'I keep Widgets too'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRenameClass [

	| packageName |
	self openBrowserOn: { comment }.
	packageName := browser methodList packageNameOf: comment.
	self assert: (packageName includesSubstring: class package name).

	class rename: class name , 'Renamed'.

	self assert: browser methods size equals: 1.
	self assert: browser methods first methodClass identicalTo: class.
	self assert: (browser methodList packageNameOf: browser methods first) equals: packageName
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRenameClassKeepsUnsavedEdits [

	| first |
	first := self newClassWithPrefix: 'A'.
	self openBrowserOn: { RGCommentDefinition realClass: first. comment }.
	self editComment.

	first rename: first name , 'Renamed'.

	self assertEditsBelongTo: class.
	self assert: first comment equals: 'I keep Widgets too'
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRenameClassOfMethods [
	"A ring method finds its class by name, so it takes the new name. The method of another class stays as it is"

	| ringMethod classSideRingMethod otherRingMethod items |
	class class compile: 'wheel ^ 5' classified: 'accessing'.
	ringMethod := method asActiveRingDefinition.
	classSideRingMethod := (class class >> #wheel) asActiveRingDefinition.
	otherRingMethod := (Object >> #printString) asActiveRingDefinition.
	items := { method. ringMethod. classSideRingMethod. otherRingMethod }.
	self openBrowserOn: items.

	class rename: class name , 'Renamed'.

	self assertCollection: browser methods hasSameElements: items.
	self assert: method methodClass identicalTo: class.
	self assert: ringMethod methodClass identicalTo: class.
	self assert: classSideRingMethod methodClass identicalTo: class class.
	self assert: classSideRingMethod sourceCode equals: 'wheel ^ 5'.
	self assert: otherRingMethod methodClass identicalTo: Object
]

{ #category : 'tests' }
StMethodBrowserClassCommentTest >> testRenameEditedClass [

	| first |
	first := self newClassWithPrefix: 'A'.
	self openBrowserOn: { RGCommentDefinition realClass: first. comment }.
	self editComment.

	class rename: class name , 'Renamed'.

	self assertEditsBelongTo: class.
	self assert: first comment equals: 'I keep Widgets too'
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
