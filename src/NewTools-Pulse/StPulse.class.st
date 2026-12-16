"
When exploring the system, is useful to have a single entry point that will allow users to search for different component of the system.
Spotter provides such entry point and is usually available by pressing <meta+enter>.

Pulse is a remake of Spotter, a front-end to show the result of different processors that provide results. Those processors can be configured in different ways and will provide different access options.

The idea is to divide the old Spotter in 3 tabs:
•  Environment for classes, methods, packages
•  Windows for every open window in the image
•  Tools for menu items

Some known processors and options are (You can see most of the information needed in the help icon when you open the tool):

Classes processor:
•	Type #classes in the search bar
•	Press <meta+b>
Implementors processor:
•	Type #implementors in the search bar
•	Press <meta+m>

---

Pulse shows the first page of results, and adds the next page when the selection reaches the last result.

Any time you open either a class, a method or a package (anything that is in the environment tab) it is stored as a HistoryEntry version of itself, which stores either its contents serialized to a string or in the case of the package it stores the package name and when its pulled it makes the search. This was done to evade hard references, and every HistoryEntry are stored in a memory circular logger that cleans itself from any nil entry or any entry with a nil content.

The UI works with a single list whose context is defined by the page of the paginator that is opened at the moment. When the user writes, the search starts after a short pause (see `StSearchDelay`, shared with `StSpotter`). When the window opens or the page changes, it starts at once (see `StPulse>>searchUsing:`). The list is updated once, when the search ends.
"
Class {
	#name : 'StPulse',
	#superclass : 'StPresenter',
	#traits : 'SpTModel',
	#classTraits : 'SpTModel classTrait',
	#instVars : [
		'emptyPresenter',
		'searchPresenter',
		'listLabelPresenter',
		'listCounterPresenter',
		'listTitleLayout',
		'findAllButton',
		'listPresenter',
		'previewContainer',
		'popover',
		'buttonsToolbar',
		'paginator',
		'windowsContext',
		'toolsContext',
		'environmentContext',
		'searchWorker',
		'searchDelay',
		'currentSearch'
	],
	#classVars : [
		'Activated',
		'History',
		'InsertsSelection',
		'PreviewVisible'
	],
	#classInstVars : [
		'pulse'
	],
	#category : 'NewTools-Pulse-View',
	#package : 'NewTools-Pulse',
	#tag : 'View'
}

{ #category : 'private - compatibility' }
StPulse class >> activated [
"It is used to be able to use StSpotter (old spotter) while StPulse is being tested. This whole protocol and all its methods should be removed when it eventually replaces StSpotter, and ToolShortcutsCategory >> openPulseEnvironment should also be refactored. Read more on that method."
	^ Activated ifNil: [ 
		Activated := true ]
]

{ #category : 'private - compatibility' }
StPulse class >> activatedOff [
"It is used to be able to use StSpotter (old spotter) while StPulse is being tested. This whole protocol and all its methods should be removed when it eventually replaces StSpotter, and ToolShortcutsCategory >> openPulseEnvironment should also be refactored. Read more on that method."
	<script>
	Activated := false
]

{ #category : 'private - compatibility' }
StPulse class >> activatedOn [
"It is used to be able to use StSpotter (old spotter) while StPulse is being tested. This whole protocol and all its methods should be removed when it eventually replaces StSpotter, and ToolShortcutsCategory >> openPulseEnvironment should also be refactored. Read more on that method."
	<script>
	Activated := true
]

{ #category : 'accessing' }
StPulse class >> defaultInitialPageIndex [
"This number represents the page index that a StPulse should start with"
"1 = Environment | 2 = Windows | 3 = Commands"
	^ 1
]

{ #category : 'accessing' }
StPulse class >> defaultPreferredExtent [

	^ 850@700
]

{ #category : 'accessing' }
StPulse class >> hidePreview [
	<script>

	PreviewVisible := false
]

{ #category : 'accessing' }
StPulse class >> historize: aStEntry [

	self history add: aStEntry
]

{ #category : 'accessing' }
StPulse class >> history [

	^ History ifNil: [ 
		History := StPulseHistoryCollection new ]
]

{ #category : 'settings' }
StPulse class >> insertsSelection [

	^ InsertsSelection ifNil: [ 
		InsertsSelection := false ]
]

{ #category : 'settings' }
StPulse class >> insertsSelection: aBoolean [

	InsertsSelection := aBoolean
]

{ #category : 'accessing' }
StPulse class >> insertsSelectionOff [

	<script>
	InsertsSelection := false
]

{ #category : 'accessing' }
StPulse class >> insertsSelectionOn [

	<script>
	InsertsSelection := true
]

{ #category : 'testing' }
StPulse class >> isShowingPreview [

	^ PreviewVisible ifNil: 
		[ PreviewVisible := true ]
]

{ #category : 'instance creation' }
StPulse class >> newWithText: aText [

	self reset.
	pulse := self new.
	pulse searchPresenter text: aText.
	^ pulse 
]

{ #category : 'instance creation' }
StPulse class >> open [

	<script>
	^ self openWithText: ''
]

{ #category : 'instance creation' }
StPulse class >> openWithText: aText [
"If a Spotter is already open, it closes itself and opens the Finder instead.  
 Otherwise, it initializes a new Spotter. The purpose of this is so users can 
 press 'shift+enter' inside the Spotter to open the Finder."
   
	^ self openWithText: aText page: self defaultInitialPageIndex
]

{ #category : 'instance creation' }
StPulse class >> openWithText: aText page: index [
"If a Spotter is already open, it closes itself and opens the Finder instead.  
 Otherwise, it initializes a new Spotter. The purpose of this is so users can 
 press 'shift+enter' inside the Spotter to open the Finder."
   | searchText |

	pulse ifNotNil: [
		pulse isVisible ifTrue: [
			searchText := pulse searchPresenter text.
			self reset.
			^ StFinderPresenter openWithText: searchText ] ].
	
	pulse := self newWithText: aText asString.
	pulse selectPage: index.
	^ pulse openModal
]

{ #category : 'instance creation' }
StPulse class >> openWithTextOnCommands: aText [

	^ self openWithText: aText page: 3
]

{ #category : 'instance creation' }
StPulse class >> openWithTextOnEnvironment: aText [

	^ self openWithText: aText page: 1
]

{ #category : 'instance creation' }
StPulse class >> openWithTextOnWindows: aText [

	^ self openWithText: aText page: 2
]

{ #category : 'settings' }
StPulse class >> previewVisible [

	^ PreviewVisible
]

{ #category : 'settings' }
StPulse class >> previewVisible: aBoolean [
	
	PreviewVisible := aBoolean
]

{ #category : 'private' }
StPulse class >> pulse [

	^ pulse
]

{ #category : 'tools registry' }
StPulse class >> registerToolsOn: registry [
	"self registerToolsOn: Smalltalk tools"

	registry register: self as: #pulse
]

{ #category : 'class initialization' }
StPulse class >> reset [
	
	pulse ifNotNil: [ 
		pulse withWindowDo: [ :window | window close ].
		pulse := nil ]
]

{ #category : 'settings' }
StPulse class >> resetHistory [

	<script>
	History := nil
]

{ #category : 'settings' }
StPulse class >> resetSize [

	<script>
	self preferredExtent: nil
]

{ #category : 'settings' }
StPulse class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder group: #pulse)
		parentName: #tools;
		label: 'Pulse';
		target: self;
		description: 'Pulse configuration'.

	(aBuilder setting: #previewVisible)
		parentName: #pulse;
		defaultValue: true;
		target: self;
		description: 'Show the preview panel';
		label: 'Show Preview Panel'.

	(aBuilder setting: #insertsSelection)
		parentName: #pulse;
		defaultValue: false;
		target: self;
		description: 'When opening pulse, insert the selected content into the search bar';
		label: 'Inserts Selection'.

	(aBuilder button: #resetHistory)
		parentName: #pulse;
		target: self;
		description: 'Resets the history of environmment entries of Pulse';
		label: 'Reset history';
		buttonLabel: 'Reset'.

	(aBuilder button: #resetSize)
		parentName: #pulse;
		description: 'Resets the stored size of Pulse, which can be changed at any time and will be remembered';
		label: 'Reset size';
		buttonLabel: 'Reset'
]

{ #category : 'accessing' }
StPulse class >> showPreview [
	<script>
	
	PreviewVisible := true
]

{ #category : 'private' }
StPulse class >> tips [

	^ {
		'arrows' -> 'navigation shortkeys'.
		'<ctrl + arrows>' -> 'navigation on search bar'.
		'<ctrl + arrow down>' -> 'makes a full search' .
		'<meta+b>'  -> 'filters for Classes' .
		'<meta+m>' -> 'filters for Implementors' .
		'<meta+p>' -> 'filters for Packages' .
		'you can resize the window' -> 'the size will be saved' .
		'settings icon' -> 'history, size and insertSelection' .
		'<shift + enter>' -> 'opens Pulse on Environment' .
		'<shift + meta + enter>' -> 'opens Pulse on Commands' .
		'<shift + alt + enter>' -> 'opens Pulse on Windows' .
		'<shift + enter> while on Pulse' -> 'opens Finder' 
	}
]

{ #category : 'private' }
StPulse class >> windowClosed [

	pulse := nil
]

{ #category : 'private - actions' }
StPulse >> acceptSelection [

	self withWindowDo: [ :aWindow | aWindow close ].
	
	listPresenter selectedItem
		ifNotNil: [ :anEntry |
			| historyEntry |
			(historyEntry := anEntry asHistoryEntry)
				ifNotNil: [ self historize: historyEntry ].
			anEntry accept: self ]
]

{ #category : 'initialization' }
StPulse >> addKeyboardBehavior: aPresenter [

	aPresenter 
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowUp asKeyCombination;
			action: [ self giveFocusToSearchTextArrowUp ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowDown asKeyCombination;
			action: [ self giveFocusToSearchTextArrowDown ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowLeft asKeyCombination;
			action: [ self giveFocusToPreviousResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowRight asKeyCombination;
			action: [ self giveFocusToNextResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey right asKeyCombination actionModifier;
			action: [ self giveFocusToNextResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey left asKeyCombination actionModifier;
			action: [ self giveFocusToPreviousResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey down asKeyCombination actionModifier;
			action: [ self findAllButtonAction ] ].
	
	aPresenter eventHandler whenKeyDownDo: [ :anEvent | 
			"0 = Left Control | 28 = Left Arrow | 29 = Right Arrow | 30 = Arrow up | 31 = Arrow down"
			(#(0 28 29 30 31) includes: anEvent keyValue )
				ifFalse:  [ searchPresenter takeKeyboardFocus ] ]
]

{ #category : 'private' }
StPulse >> addNextCandidates [
	"Show the following results below the current ones, unless another search started in the meantime."

	| search |
	search := currentSearch.
	self searchWorker schedule: [
		| candidates |
		search == currentSearch ifTrue: [
			candidates := self model nextCandidates.
			candidates ifNotEmpty: [ self application defer: [ search == currentSearch ifTrue: [ self appendToResultList: candidates ] ] ] ] ]
]

{ #category : 'initialization' }
StPulse >> addPreviewPanelTo: contentsLayout [

	contentsLayout 	add: (previewContainer := 
		SpBoxLayout newTopToBottom).
	listPresenter whenSelectionChangedDo: [ :selection | 
		self showPreview: selection selectedItem ]
]

{ #category : 'initialization' }
StPulse >> addProcessors: aWindowPresenter [

	(self model processorsForContext: self environmentContext) do: [ :each | 
		each new
		installKeymappingsOn: aWindowPresenter
			onExecution: [ :aProcessor | self updateSearchFromProcessor: aProcessor ] ].
	
	(self model processorsForContext: self windowsContext) do: [ :each | 
		each new
		installKeymappingsOn: aWindowPresenter
			onExecution: [ :aProcessor | self updateSearchFromProcessor: aProcessor ] ].
		
	(self model processorsForContext: self toolsContext) do: [ :each | 
		each new
		installKeymappingsOn: aWindowPresenter
			onExecution: [ :aProcessor | self updateSearchFromProcessor: aProcessor ] ]
]

{ #category : 'private - accessing' }
StPulse >> addToPaginator: aPresenter [

	paginator addPage: aPresenter
]

{ #category : 'private' }
StPulse >> appendToResultList: candidates [

	| index |
	index := listPresenter selectedIndex.
	listPresenter disableActivationDuring: [
		listPresenter items: listPresenter items asArray , candidates.
		listPresenter selectIndex: index scrollToSelection: true ].
	self calculateListCounterPresenter
]

{ #category : 'private - actions' }
StPulse >> calculateListCounterPresenter [

	| selectedIndex |
	selectedIndex := listPresenter selectedIndex.
	(selectedIndex < 10 and: [ listPresenter items size > 10 ])
		ifTrue: [ selectedIndex := '0', (selectedIndex asString) ].
	listCounterPresenter label:
		selectedIndex asString,
		'/',
		listPresenter items size asString
]

{ #category : 'initialization' }
StPulse >> connectPresenters [

	searchPresenter 
		whenTextChangedDo: [ :aString | self updateSearch ];
		whenSubmitDo: [ :aString | self acceptSelection ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey down asKeyCombination;
			action: [ self giveFocusToResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey right asKeyCombination actionModifier;
			action: [ self giveFocusToNextResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey left asKeyCombination actionModifier;
			action: [ self giveFocusToPreviousResultList ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowUp asKeyCombination;
			action: [ self giveFocusToResultListAtLast ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: KeyboardKey down asKeyCombination actionModifier;
			action: [ self findAllButtonAction ] ].
	
	listPresenter 
		whenActivatedDo: [ self acceptSelection ];
		whenSelectionChangedDo: [ self resultSelectionChanged ].
	
	self addKeyboardBehavior: listPresenter.
	
	paginator whenSelectedPageChangedDo: [ :newValue |
		self application defer: [ 
			self updateActivePresenter: newValue ] ]
]

{ #category : 'api - focus' }
StPulse >> defaultKeyboardFocus [

	^ listPresenter
]

{ #category : 'layout' }
StPulse >> defaultLayout [

	| contentsLayout result |
	result := SpOverlayLayout new
		addOverlay: buttonsToolbar withConstraints: [ :c | c vAlignEnd ; hAlignEnd ];
		addOverlay: emptyPresenter withConstraints: [ :c | c vAlignCenter; hAlignCenter ];
		child: (SpBoxLayout newTopToBottom 
			add: searchPresenter expand: false;
			add: (contentsLayout := SpBoxLayout newLeftToRight
				add: (SpBoxLayout newTopToBottom
					add: listTitleLayout expand: false;
					add: listPresenter;
					yourself);
				yourself);
			add: (SpBoxLayout newTopToBottom 
					hAlignCenter;
					vAlignStart;
					add: paginator;
					yourself)
				expand: false;
			yourself);
		yourself.

	self isShowingPreview ifTrue: [ self addPreviewPanelTo: contentsLayout ].
	^ result
]

{ #category : 'private - accessing' }
StPulse >> environmentContext [

	^ environmentContext ifNil: [ 
		environmentContext := StPulseSearchContext searchEnvironment ]
]

{ #category : 'private - actions' }
StPulse >> findAllButtonAction [

	self searchAll.
	self defaultKeyboardFocus takeKeyboardFocus
]

{ #category : 'private - accessing' }
StPulse >> findAllLabel [

	^ 'Fetch all'
]

{ #category : 'private - actions' }
StPulse >> giveFocusToNextResultList [
"If selectedPage = last page select first, else select selectedPage + 1"
	paginator selectedPage = paginator pages size
		ifTrue: [ paginator selectPage: 1 ]
		ifFalse: [ paginator selectPage: paginator selectedPage + 1 ]
]

{ #category : 'private - actions' }
StPulse >> giveFocusToPreviousResultList [
"If selectedPage = first, select last. Else, select selectedPage - 1"
	paginator selectedPage = 1
		ifTrue: [ paginator selectPage: paginator pages size ]
		ifFalse: [ paginator selectPage: paginator selectedPage - 1 ]
]

{ #category : 'private - actions' }
StPulse >> giveFocusToResultList [

	| lastCharacter |
	lastCharacter := searchPresenter text size + 1.
	searchPresenter selectionInterval: (lastCharacter to: lastCharacter).
	
	listPresenter takeKeyboardFocus
]

{ #category : 'private - actions' }
StPulse >> giveFocusToResultListAtLast [
	

	listPresenter selectIndex:  listPresenter items size scrollToSelection: true.
	listPresenter takeKeyboardFocus
]

{ #category : 'private - actions' }
StPulse >> giveFocusToSearchTextArrowDown [

	| index first |
	
	listPresenter items ifEmpty: [ ^ self ].
	first := 1.
	index := listPresenter selectedIndex.
	index  = listPresenter items size
		ifTrue: [ listPresenter selectIndex: first scrollToSelection: true ]
		ifFalse: [ listPresenter selectIndex: index + 1 scrollToSelection: true ].
		
	listPresenter takeKeyboardFocus
]

{ #category : 'private - actions' }
StPulse >> giveFocusToSearchTextArrowUp [

	| index |

	listPresenter items ifEmpty: [ 
		searchPresenter takeKeyboardFocus.
		^ self ].

	index := listPresenter selectedIndex.
	index = 1
		ifTrue: [ searchPresenter takeKeyboardFocus ]
		ifFalse: [ listPresenter selectIndex: index - 1 scrollToSelection: true ]
]

{ #category : 'private - actions' }
StPulse >> historize: aStEntry [

	self class historize: aStEntry
]

{ #category : 'private - accessing' }
StPulse >> historyEntries [

	^ self class history entries
]

{ #category : 'initialization' }
StPulse >> initialize [

	self setModelBeforeInitialization: StPulseModel new.
	searchDelay := StSearchDelay new.
	super initialize
]

{ #category : 'initialization' }
StPulse >> initializeButtons [

	| helpButton settingsButton |

	findAllButton := self newLink
		label: self findAllLabel;
		action: [ self findAllButtonAction ];
		help: 'Gives you all the results of a search. Normal searches give them page by page';
		yourself.

	helpButton := self newButton
		addStyle: 'small';
		addStyle: 'stPulseButton';
		icon: (self iconNamed: #help);
		action: [ self showPopover: helpButton ];
		help: 'Open popover with tips for StPulse'.

	settingsButton := self newButton
		addStyle: 'small';
		addStyle: 'stPulseButton';
		icon: (self application iconNamed: #configuration);
		action: [ 
			self defaultKeyboardFocus takeKeyboardFocus.
			self openSettingsBrowser ];
		help: 'Open settings browser to configure StPulse'.

	"self addKeyboardBehavior: findAllButton."
	self addKeyboardBehavior: helpButton.
	self addKeyboardBehavior: settingsButton.

	buttonsToolbar := self newPresenter
		layout: (SpBoxLayout newLeftToRight
			add: settingsButton expand: false;
			add: helpButton expand: false;
			yourself)
]

{ #category : 'initialization' }
StPulse >> initializeDialogWindow: aDialogWindowPresenter [

	aDialogWindowPresenter closeOnBackdropClick: true
]

{ #category : 'initialization' }
StPulse >> initializeListLabel [

	listLabelPresenter := self newLabel
		addStyle: 'stPulseLabel';
		yourself.
		
	listCounterPresenter := self newLabel
		addStyle: 'dim';
		yourself.
	
	listTitleLayout := self newPresenter
		layout: (SpBoxLayout newLeftToRight 
			spacing: 5;
			add: listLabelPresenter;
			add: findAllButton expand: false;
			add: listCounterPresenter expand: false;
			yourself);
		yourself
]

{ #category : 'initialization' }
StPulse >> initializePaginator [

	paginator := (self instantiate: SpPaginatorPresenter)
		addStyle: 'stPulsePaginator';
		visiblePages: 1;
		withoutResizingEdges;
		yourself.

	self addToPaginator: self environmentContext.
	self addToPaginator: self windowsContext.
	self addToPaginator: self toolsContext
]

{ #category : 'initialization' }
StPulse >> initializePresenters [

	self addStyle: 'stPulse'.
	self initializePaginator.
	self initializeButtons.
	self initializeListLabel.
	
	emptyPresenter := self newLabel 
		label: 'No results yet...';
		visible: false;
		yourself.

	searchPresenter := self newSearchInput
		addStyle: 'stPulseSearch';
		yourself.

	listPresenter := self newEasyListView
		addStyle: 'stPulseList';
		rowPresenterClass: StPulseRowPresenter;
		yourself
]

{ #category : 'initialization' }
StPulse >> initializeWindow: aWindowPresenter [
	
	super initializeWindow: aWindowPresenter.
	aWindowPresenter 
		title: 'Pulse';
		withoutDecorations;
		windowIcon: self windowIcon;
		initialExtent: self preferredExtent;
		"Force focus to be on the defaultKeyboardFocus presenter. This is needed because for some reason, the windows is trying to assign the focus before the DOM is completed, which in turn makes it so the focus is taken after being assigned"
		whenOpenedDo: [
			self defaultKeyboardFocus takeKeyboardFocus.
			self searchNow ];
		whenClosedDo: [ 
			self windowClosed. 
			self class windowClosed ];
		whenResizingDo: [ :ann | self preferredExtent: ann newSize ];
		centered.
	self addProcessors: aWindowPresenter
]

{ #category : 'testing' }
StPulse >> isShowingPreview [

	^ self class isShowingPreview
]

{ #category : 'private' }
StPulse >> listPresenter [

	^ listPresenter
]

{ #category : 'private - actions' }
StPulse >> openSettingsBrowser [

	(StSettingsBrowser newApplication: self application)
		selectPath: #(tools pulse);
		open
]

{ #category : 'accessing' }
StPulse >> paginator [

	^ paginator
]

{ #category : 'private - accessing' }
StPulse >> previewContainer [

	^ previewContainer
]

{ #category : 'private' }
StPulse >> resultSelectionChanged [
	"On the last result, ask for the following ones."

	self calculateListCounterPresenter.
	(listPresenter items isNotEmpty and: [ listPresenter selectedIndex = listPresenter items size ]) ifTrue: [
		self addNextCandidates ]
]

{ #category : 'private - actions' }
StPulse >> searchAll [

	self searchUsing: [ :text :context | self model allCandidatesFor: text inContext: context ].
	findAllButton label: 'Fetching all...'
]

{ #category : 'private - actions' }
StPulse >> searchNow [

	self searchUsing: [ :text :context | self model candidatesFor: text inContext: context ]
]

{ #category : 'private - accessing' }
StPulse >> searchPresenter [

	^ searchPresenter
]

{ #category : 'private - actions' }
StPulse >> searchUsing: aBlock [
	"The list is updated once, at the end, unless another search started in the meantime."

	| search text context |
	self owner ifNil: [ ^ self ].
	searchDelay cancel.
	search := currentSearch := Object new.
	text := searchPresenter text.
	context := self selectedContext.
	self model stopSearch.
	self searchWorker purge.
	self searchWorker schedule: [
		| candidates |
		candidates := aBlock value: text value: context.
		self application defer: [ search == currentSearch ifTrue: [ self updateResultListWith: candidates ] ] ]
]

{ #category : 'private' }
StPulse >> searchWorker [ 
		
	searchWorker ifNil: [ 
	searchWorker := TKTWorker new  
		name: 'StPulse search worker: ', UUID new asString ; 
		start ].
	^ searchWorker ensureIsWorking
]

{ #category : 'private' }
StPulse >> selectPage: index [

	paginator selectPage: index
]

{ #category : 'private - accessing' }
StPulse >> selectedContext [

	^ paginator pages at: paginator selectedPage
]

{ #category : 'private - actions' }
StPulse >> showPopover: aPresenter [
	
	popover ifNotNil: [ popover dismiss ].
	(popover := self newPopover)
		relativeTo: aPresenter ;
		bePositionTop ;
		presenter: (self newPresenter
			addStyle: 'stPulseHelp';
			layout: (SpGridLayout new
				beColumnNotHomogeneous ;
				column: 2 expand: false ;
				build: [ :builder | self class tips do: [ :each |
						builder add: each key ; add: each value ; nextRow ] ]
				yourself) ;
			yourself) ;
		popup
]

{ #category : 'private - actions' }
StPulse >> showPreview: aPresenter [

	previewContainer removeAll.
	aPresenter ifNil: [ ^ self ].
	aPresenter spotterPreview ifNotNil: [ :previewPresenter |
		self addKeyboardBehavior: previewPresenter. 
		previewContainer add: (previewPresenter
			addStyle: 'stPulsePreview' ;
			owner: self;
			yourself) ] 
]

{ #category : 'private - accessing' }
StPulse >> toolsContext [

	^ toolsContext ifNil: [ 
		toolsContext := StPulseSearchContext searchTools ]
]

{ #category : 'private - updating' }
StPulse >> updateActivePresenter: newValue [

	self updateListLabel.
	self updateSearchPlaceHolder.
	self searchNow
]

{ #category : 'private - updating' }
StPulse >> updateListLabel [
"1 = Environment page, 2 = Windows page, 3 = Commands page"
	| index |
	listLabelPresenter ifNil: [ ^ self ].
	index := paginator selectedPage. 
	index = 1 ifTrue: [
		listLabelPresenter label: 'Environment'.
			^ self ].
	index = 2 ifTrue: [
		listLabelPresenter label: 'Windows'.
			^ self ].
	index = 3 ifTrue: [ 
		listLabelPresenter label: 'Commands'. 
			^ self].
	^ self
]

{ #category : 'initialization' }
StPulse >> updatePresenter [

	super updatePresenter
]

{ #category : 'private - updating' }
StPulse >> updateResultListWith: aCollection [

	| list |
	findAllButton label: self findAllLabel.
	list := (aCollection isEmpty and: [ searchPresenter text isEmpty and: [ self selectedContext = environmentContext ] ])
		        ifTrue: [ self historyEntries ]
		        ifFalse: [ aCollection ].
	emptyPresenter visible: list isEmpty.
	listPresenter disableActivationDuring: [
		listPresenter items: list.
		self calculateListCounterPresenter ].
	list isNotEmpty ifTrue: [ listPresenter selectFirst ]
]

{ #category : 'private - actions' }
StPulse >> updateSearch [
	"Each letter typed comes here: search when the typing pauses."

	searchDelay afterPauseDo: [ self application defer: [ self searchNow ] ]
]

{ #category : 'private - updating' }
StPulse >> updateSearchFromProcessor: aProcessor [
	| searchText |
	
	searchText := (String streamContents:  [ :stream |
		stream << aProcessor query textInSearchBar. 
		searchPresenter text trimBoth ifNotEmpty: [ :aString | 
			stream space.
			stream << (' ' join: (aString substrings reject: [ :each | each trimLeft first = $# ])) ] ]).

	searchPresenter text: searchText.
	searchPresenter cursorPositionIndex: searchPresenter text size + 1.
	paginator selectPage: (paginator pages indexOf: environmentContext)
]

{ #category : 'private - updating' }
StPulse >> updateSearchPlaceHolder [

	searchPresenter placeholder: self selectedContext searchPlaceholder
]

{ #category : 'visiting' }
StPulse >> visitClassEntry: aClassEntry [ 

	aClassEntry content ifNil: [ ^ self ].
	self systemNavigation browse: aClassEntry content
]

{ #category : 'visiting' }
StPulse >> visitMenuEntry: anEntry [ 
	
	anEntry doEvaluate
]

{ #category : 'visiting' }
StPulse >> visitMethodEntry: aClassEntry [ 

	aClassEntry content ifNil: [ ^ self ].
	self systemNavigation browse: aClassEntry content
]

{ #category : 'visiting' }
StPulse >> visitWindowEntry: aWindowEntry [
	
	aWindowEntry content stActDefault
]

{ #category : 'private - accessing' }
StPulse >> windowClosed [

	searchDelay cancel.
	currentSearch := nil.
	self model stopSearch.
	searchWorker ifNotNil: [ searchWorker stop ].
	searchWorker := nil
]

{ #category : 'private - accessing' }
StPulse >> windowsContext [

	^ windowsContext ifNil: [ 
		windowsContext := StPulseSearchContext searchEditors ]
]
