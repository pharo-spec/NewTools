"
When exploring the system, is useful to have a single entry point that will allow users to search for different component of the system.
Spotter provides such entry point and is usually available by pressing <meta+enter>.

It is a front-end to show the result of different processors that provide results. Those processors can be configured in different ways and will provide different access options.

The search is divided in 3 tabs:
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

Right now Spotter pulls the first 25 results it gets, getting the first 3 via events so the user doesn't have to wait for the full search to be over to find the first results, which speeds the user experience.

Any time you open either a class, a method or a package (anything that is in the environment tab) it is stored as a HistoryEntry version of itself, which stores either its contents serialized to a string or in the case of the package it stores the package name and when its pulled it makes the search. This was done to evade hard references, and every HistoryEntry are stored in a memory circular logger that cleans itself from any nil entry or any entry with a nil content.

The UI works with a single lists whose context is defined by the page of the paginator that is opened at the moment: When you either change tabs or write, it sends a search (there is a service running every 50 milliseconds which is the one in charge of behaving differently depending on what part of the search is or even if it is or not searching at the moment, StSpotter >> processSearch has all the logic and is the method called by the service's step) and there is an outside of service search done when changing tabs.


"
Class {
	#name : 'StSpotter',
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
		'spinner',
		'paginator',
		'windowsContext',
		'toolsContext',
		'environmentContext',
		'service',
		'searchWorker',
		'updateWorker',
		'mutex',
		'waitingSearchText',
		'lastSearchText',
		'numCandidatesAdded',
		'candidatesAddedList',
		'candidatesFullSearchList',
		'doFullSearchNext'
	],
	#classVars : [
		'History',
		'InsertsSelection',
		'PreviewVisible'
	],
	#classInstVars : [
		'spotter'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'world menu' }
StSpotter class >> candidateAdded: ann [

	spotter ifNil: [ ^ self ].
	spotter candidateAdded: ann
]

{ #category : 'accessing' }
StSpotter class >> defaultInitialPageIndex [
"This number represents the page index that a StSpotter should start with"
"1 = Environment | 2 = Windows | 3 = Commands"
	^ 1
]

{ #category : 'accessing' }
StSpotter class >> defaultPreferredExtent [

	^ 850@700
]

{ #category : 'accessing' }
StSpotter class >> hidePreview [
	<script>

	PreviewVisible := false
]

{ #category : 'accessing' }
StSpotter class >> historize: aStEntry [

	self history add: aStEntry
]

{ #category : 'accessing' }
StSpotter class >> history [

	^ History ifNil: [ 
		History := StSpotterHistoryCollection new ]
]

{ #category : 'class initialization' }
StSpotter class >> initialize [
	"StPulse is the former name of this class."

	self deprecatedAliases: #( #StPulse )
]

{ #category : 'settings' }
StSpotter class >> insertsSelection [

	^ InsertsSelection ifNil: [ 
		InsertsSelection := false ]
]

{ #category : 'settings' }
StSpotter class >> insertsSelection: aBoolean [

	InsertsSelection := aBoolean
]

{ #category : 'accessing' }
StSpotter class >> insertsSelectionOff [

	<script>
	InsertsSelection := false
]

{ #category : 'accessing' }
StSpotter class >> insertsSelectionOn [

	<script>
	InsertsSelection := true
]

{ #category : 'testing' }
StSpotter class >> isShowingPreview [

	^ PreviewVisible ifNil: 
		[ PreviewVisible := true ]
]

{ #category : 'accessing' }
StSpotter class >> maxCandidatesAdded [
"Maximum amount of candidates added from events before of full update. This is done so when looking for
something that has a small amount of results, it gives you the results it finds before looking in the whole system. 
For eg. StObjectTranscriptPresenter --> 2 results
Without this, this search doesn't give you those 2 results before it looks in the whole system."
	^ 3
]

{ #category : 'world menu' }
StSpotter class >> menuCommandOn: aBuilder [

	<worldMenu>
	(aBuilder item: #Spotter)
		action: [ (self currentApplication toolNamed: #spotter) open ];
		keyText: 'Shift + Enter';
		order: 1;
		parent: #Searching;
		help: 'Search tool to explore Pharo system effectively.';
		iconName: #smallFind
]

{ #category : 'instance creation' }
StSpotter class >> newWithText: aText [

	self reset.
	spotter := self new.
	spotter searchPresenter text: aText.
	^ spotter 
]

{ #category : 'instance creation' }
StSpotter class >> open [

	<script>
	^ self openWithText: ''
]

{ #category : 'instance creation' }
StSpotter class >> openWithText: aText [
"If a Spotter is already open, it closes itself and opens the Finder instead.  
 Otherwise, it initializes a new Spotter. The purpose of this is so users can 
 press 'shift+enter' inside the Spotter to open the Finder."
   
	^ self openWithText: aText page: self defaultInitialPageIndex
]

{ #category : 'instance creation' }
StSpotter class >> openWithText: aText page: index [
"If a Spotter is already open, it closes itself and opens the Finder instead.  
 Otherwise, it initializes a new Spotter. The purpose of this is so users can 
 press 'shift+enter' inside the Spotter to open the Finder."
   | searchText |

	spotter ifNotNil: [
		spotter isVisible ifTrue: [
			searchText := spotter searchPresenter text.
			self reset.
			^ StFinderPresenter openWithText: searchText ] ].
	
	spotter := self newWithText: aText asString.
	spotter selectPage: index.
	^ spotter openModal
]

{ #category : 'instance creation' }
StSpotter class >> openWithTextOnCommands: aText [

	^ self openWithText: aText page: 3
]

{ #category : 'instance creation' }
StSpotter class >> openWithTextOnEnvironment: aText [

	^ self openWithText: aText page: 1
]

{ #category : 'instance creation' }
StSpotter class >> openWithTextOnWindows: aText [

	^ self openWithText: aText page: 2
]

{ #category : 'settings' }
StSpotter class >> previewVisible [

	^ PreviewVisible
]

{ #category : 'settings' }
StSpotter class >> previewVisible: aBoolean [
	
	PreviewVisible := aBoolean
]

{ #category : 'tools registry' }
StSpotter class >> registerToolsOn: registry [
	"self registerToolsOn: Smalltalk tools"

	registry register: self as: #spotter
]

{ #category : 'class initialization' }
StSpotter class >> reset [
	
	spotter ifNotNil: [ 
		spotter withWindowDo: [ :window | window close ].
		spotter := nil ]
]

{ #category : 'settings' }
StSpotter class >> resetHistory [

	<script>
	History := nil
]

{ #category : 'settings' }
StSpotter class >> resetSize [

	<script>
	self preferredExtent: nil
]

{ #category : 'settings' }
StSpotter class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder group: #spotter)
		parentName: #tools;
		label: 'Spotter';
		target: self;
		description: 'Spotter configuration'.

	(aBuilder setting: #previewVisible)
		parentName: #spotter;
		defaultValue: true;
		target: self;
		description: 'Show the preview panel';
		label: 'Show Preview Panel'.

	(aBuilder setting: #insertsSelection)
		parentName: #spotter;
		defaultValue: false;
		target: self;
		description: 'When opening spotter, insert the selected content into the search bar';
		label: 'Inserts Selection'.

	(aBuilder button: #resetHistory)
		parentName: #spotter;
		target: self;
		description: 'Resets the history of environmment entries of Spotter';
		label: 'Reset history';
		buttonLabel: 'Reset'.

	(aBuilder button: #resetSize)
		parentName: #spotter;
		description: 'Resets the stored size of Spotter, which can be changed at any time and will be remembered';
		label: 'Reset size';
		buttonLabel: 'Reset'
]

{ #category : 'accessing' }
StSpotter class >> showPreview [
	<script>
	
	PreviewVisible := true
]

{ #category : 'private' }
StSpotter class >> spotter [

	^ spotter
]

{ #category : 'private' }
StSpotter class >> tips [

	^ {
		'arrows' -> 'navigation shortkeys'.
		'<ctrl + arrows>' -> 'navigation on search bar'.
		'<ctrl + arrow down>' -> 'makes a full search' .
		'<meta+b>'  -> 'filters for Classes' .
		'<meta+m>' -> 'filters for Implementors' .
		'<meta+p>' -> 'filters for Packages' .
		'you can resize the window' -> 'the size will be saved' .
		'settings icon' -> 'history, size and insertSelection' .
		'<shift + enter>' -> 'opens Spotter on Environment' .
		'<shift + meta + enter>' -> 'opens Spotter on Commands' .
		'<shift + alt + enter>' -> 'opens Spotter on Windows' .
		'<shift + enter> while on Spotter' -> 'opens Finder' 
	}
]

{ #category : 'private' }
StSpotter class >> windowClosed [

	spotter := nil
]

{ #category : 'private - actions' }
StSpotter >> acceptSelection [

	self withWindowDo: [ :aWindow | aWindow close ].
	
	listPresenter selectedItem
		ifNotNil: [ :anEntry |
			| historyEntry |
			(historyEntry := anEntry asHistoryEntry)
				ifNotNil: [ self historize: historyEntry ].
			anEntry accept: self ]
]

{ #category : 'initialization' }
StSpotter >> addKeyboardBehavior: aPresenter [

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

{ #category : 'initialization' }
StSpotter >> addPreviewPanelTo: contentsLayout [

	contentsLayout 	add: (previewContainer := 
		SpBoxLayout newTopToBottom).
	listPresenter whenSelectionChangedDo: [ :selection | 
		self showPreview: selection selectedItem ]
]

{ #category : 'initialization' }
StSpotter >> addProcessors: aWindowPresenter [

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
StSpotter >> addToPaginator: aPresenter [

	paginator addPage: aPresenter
]

{ #category : 'private - actions' }
StSpotter >> calculateListCounterPresenter [

	| selectedIndex |
	selectedIndex := listPresenter selectedIndex.
	(selectedIndex < 10 and: [ listPresenter items size > 10 ])
		ifTrue: [ selectedIndex := '0', (selectedIndex asString) ].
	listCounterPresenter label:
		selectedIndex asString,
		'/',
		listPresenter items size asString
]

{ #category : 'private - updating' }
StSpotter >> candidateAdded: aCandidate [
	
	self mutex critical: [   
		numCandidatesAdded >= self class maxCandidatesAdded
			ifTrue: [ ^ self ]. 
		numCandidatesAdded := numCandidatesAdded + 1.
		candidatesAddedList add: aCandidate ]
]

{ #category : 'initialization' }
StSpotter >> connectPresenters [

	searchPresenter 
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
		whenSelectionChangedDo:[ self calculateListCounterPresenter ].
	
	self addKeyboardBehavior: listPresenter.
	
	paginator whenSelectedPageChangedDo: [ :newValue |
		self application defer: [ 
			self updateActivePresenter: newValue ] ]
]

{ #category : 'api - focus' }
StSpotter >> defaultKeyboardFocus [

	^ listPresenter
]

{ #category : 'layout' }
StSpotter >> defaultLayout [
    | contentsLayout result |
	"Spinner should always be added after findAllButtonLayout or the invisible presenter findAllButtonLayout uses will cover spinner"
	result := SpOverlayLayout new
		addOverlay: spinner withConstraints: [ :c | c vAlignEnd; hAlignStart ];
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
		
	self isShowingPreview ifTrue: [ 
		self addPreviewPanelTo: contentsLayout ].
    ^ result
]

{ #category : 'private - actions' }
StSpotter >> doFullSearch: aString [
	
	self owner 
		ifNil: [ ^ self ].
	self searchWorker purge.
	self searchWorker schedule: [ 
		candidatesFullSearchList := self model 
			allCandidatesFor: aString 
			inContext: self selectedContext ]
]

{ #category : 'private - actions' }
StSpotter >> doSearch: aString [
	
	self owner 
		ifNil: [ ^ self ].
	numCandidatesAdded := 0.
	self searchWorker purge.
	self searchWorker schedule: [ 
		candidatesFullSearchList := self model 
			candidatesFor: aString 
			inContext: self selectedContext ]
]

{ #category : 'private - actions' }
StSpotter >> doSearchOutsideOfService [

	lastSearchText := searchPresenter text. 
	waitingSearchText := searchPresenter text.
	self ensureSpotterService.
	self doSearch: waitingSearchText.
	self processFullAddedCandidates
]

{ #category : 'private - service' }
StSpotter >> ensureSpotterService [
		
	service ifNotNil: [ 
		service isRunning ifFalse: [ service restart ].
		^ service ].
	
	service := TKTParameterizableService new.
	service name: 'Spotter service: ', UUID new asString.
	service stepDelay: 200 milliSeconds.
	service step: [ self processSearch ].
	service start.
	
	^ service
]

{ #category : 'private - accessing' }
StSpotter >> environmentContext [

	^ environmentContext ifNil: [ 
		environmentContext := StSpotterSearchContext searchEnvironment ]
]

{ #category : 'private - actions' }
StSpotter >> findAllButtonAction [

	doFullSearchNext := true. 
	self defaultKeyboardFocus takeKeyboardFocus
]

{ #category : 'private - actions' }
StSpotter >> giveFocusToNextResultList [
"If selectedPage = last page select first, else select selectedPage + 1"
	paginator selectedPage = paginator pages size
		ifTrue: [ paginator selectPage: 1 ]
		ifFalse: [ paginator selectPage: paginator selectedPage + 1 ]
]

{ #category : 'private - actions' }
StSpotter >> giveFocusToPreviousResultList [
"If selectedPage = first, select last. Else, select selectedPage - 1"
	paginator selectedPage = 1
		ifTrue: [ paginator selectPage: paginator pages size ]
		ifFalse: [ paginator selectPage: paginator selectedPage - 1 ]
]

{ #category : 'private - actions' }
StSpotter >> giveFocusToResultList [

	| lastCharacter |
	lastCharacter := searchPresenter text size + 1.
	searchPresenter selectionInterval: (lastCharacter to: lastCharacter).
	
	listPresenter takeKeyboardFocus
]

{ #category : 'private - actions' }
StSpotter >> giveFocusToResultListAtLast [
	

	listPresenter selectIndex:  listPresenter items size scrollToSelection: true.
	listPresenter takeKeyboardFocus
]

{ #category : 'private - actions' }
StSpotter >> giveFocusToSearchTextArrowDown [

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
StSpotter >> giveFocusToSearchTextArrowUp [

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
StSpotter >> hideSpinner [

	spinner isVisible ifFalse: [ ^ self ].
	self application defer: [ spinner hide ]
]

{ #category : 'private - actions' }
StSpotter >> historize: aStEntry [

	self class historize: aStEntry
]

{ #category : 'private - accessing' }
StSpotter >> historyEntries [

	^ self class history entries
]

{ #category : 'initialization' }
StSpotter >> initialize [
	
	self setModelBeforeInitialization: (StSpotterModel new
		whenCandidateAddedDo: [ :aCandidate | self candidateAdded: aCandidate ];
		yourself).
	super initialize.
	numCandidatesAdded := 0.
	candidatesAddedList := OrderedCollection new.
	doFullSearchNext := false
]

{ #category : 'initialization' }
StSpotter >> initializeButtons [

	| helpButton settingsButton |

	findAllButton := self newLink
		label: 'Fetch all';
		action: [ self findAllButtonAction ];
		help: 'Gives you all the results of a search. Normal searchs only give you the first 25';
		yourself.

	helpButton := self newButton
		addStyle: 'small';
		addStyle: 'stSpotterButton';
		icon: (self iconNamed: #help);
		action: [ self showPopover: helpButton ];
		help: 'Open popover with tips for StSpotter'.

	settingsButton := self newButton
		addStyle: 'small';
		addStyle: 'stSpotterButton';
		icon: (self application iconNamed: #configuration);
		action: [ 
			self defaultKeyboardFocus takeKeyboardFocus.
			self openSettingsBrowser ];
		help: 'Open settings browser to configure StSpotter'.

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
StSpotter >> initializeDialogWindow: aDialogWindowPresenter [

	aDialogWindowPresenter closeOnBackdropClick: true
]

{ #category : 'initialization' }
StSpotter >> initializeListLabel [

	listLabelPresenter := self newLabel
		addStyle: 'stSpotterLabel';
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
StSpotter >> initializePaginator [

	paginator := (self instantiate: SpPaginatorPresenter)
		addStyle: 'stSpotterPaginator';
		visiblePages: 1;
		withoutResizingEdges;
		yourself.

	self addToPaginator: self environmentContext.
	self addToPaginator: self windowsContext.
	self addToPaginator: self toolsContext
]

{ #category : 'initialization' }
StSpotter >> initializePresenters [

	self addStyle: 'stSpotter'.
	self initializePaginator.
	self initializeButtons.
	self initializeListLabel.
	
	spinner := (self instantiate: StSpotterLoadingPresenter)
		addStyle: 'stSpotterSpinner';
		yourself.
	spinner hide.
	
	emptyPresenter := self newLabel 
		label: 'No results yet...';
		visible: false;
		yourself.

	searchPresenter := self newSearchInput
		addStyle: 'stSpotterSearch';
		yourself.

	listPresenter := self newEasyListView
		addStyle: 'stSpotterList';
		rowPresenterClass: StSpotterRowPresenter;
		yourself
]

{ #category : 'initialization' }
StSpotter >> initializeWindow: aWindowPresenter [
	
	super initializeWindow: aWindowPresenter.
	aWindowPresenter 
		title: 'Spotter';
		withoutDecorations;
		windowIcon: self windowIcon;
		initialExtent: self preferredExtent;
		"Force focus to be on the defaultKeyboardFocus presenter. This is needed because for some reason, the windows is trying to assign the focus before the DOM is completed, which in turn makes it so the focus is taken after being assigned"
		whenOpenedDo: [ self defaultKeyboardFocus takeKeyboardFocus ];
		whenClosedDo: [ 
			self windowClosed. 
			self class windowClosed ];
		whenResizingDo: [ :ann | self preferredExtent: ann newSize ];
		centered.
	self addProcessors: aWindowPresenter
]

{ #category : 'testing' }
StSpotter >> isShowingPreview [

	^ self class isShowingPreview
]

{ #category : 'private' }
StSpotter >> listPresenter [

	^ listPresenter
]

{ #category : 'private' }
StSpotter >> mutex [ 

	^ mutex ifNil: [ mutex := Mutex new ]
]

{ #category : 'private - actions' }
StSpotter >> openSettingsBrowser [

	(StSettingsBrowser newApplication: self application)
		selectPath: #(tools spotter);
		open
]

{ #category : 'accessing' }
StSpotter >> paginator [

	^ paginator
]

{ #category : 'private - service' }
StSpotter >> processAddedCandidates [
	"If its empty, the history is put in its place. That's why it is not checked."
	| candidates |
	
	candidatesAddedList ifEmpty: [ ^ self ].
	searchPresenter text ifEmpty: [ ^ self ].
	candidates := candidatesAddedList asArray.
	candidatesAddedList removeAll.
	self updateResultListWith: candidates
]

{ #category : 'private - service' }
StSpotter >> processFullAddedCandidates [
"We candidatesAddedList removeAll to evade it updating the list again after the whole result is added to the list"
	| candidates |
	candidatesFullSearchList ifNil: [ ^ self ].
	candidatesAddedList removeAll.
	candidates := candidatesFullSearchList.
	candidatesFullSearchList := nil.
	self hideSpinner.
	self updateResultListWith: candidates
]

{ #category : 'private - service' }
StSpotter >> processSearch [

	waitingSearchText := searchPresenter text.
	spinner isVisible ifTrue: [ spinner updateStep ].
	
	doFullSearchNext
		ifTrue: [
			doFullSearchNext := false.
			self showSpinner.
			^ self doFullSearch: waitingSearchText ].

	waitingSearchText = lastSearchText 
		ifTrue: [
			candidatesFullSearchList
				ifNil: [ self processAddedCandidates ]
				ifNotNil: [ self processFullAddedCandidates ] ]
		ifFalse: [
			self showSpinner.
			lastSearchText := waitingSearchText.
			self doSearch: waitingSearchText ]
]

{ #category : 'private - accessing' }
StSpotter >> searchPresenter [

	^ searchPresenter
]

{ #category : 'private' }
StSpotter >> searchWorker [ 
		
	searchWorker ifNil: [ 
	searchWorker := TKTWorker new  
		name: 'StSpotter search worker: ', UUID new asString ; 
		start ].
	^ searchWorker ensureIsWorking
]

{ #category : 'private' }
StSpotter >> selectPage: index [

	paginator selectPage: index
]

{ #category : 'private - accessing' }
StSpotter >> selectedContext [

	^ paginator pages at: paginator selectedPage
]

{ #category : 'private - actions' }
StSpotter >> showPopover: aPresenter [
	
	popover ifNotNil: [ popover dismiss ].
	(popover := self newPopover)
		relativeTo: aPresenter ;
		bePositionTop ;
		presenter: (self newPresenter
			addStyle: 'stSpotterHelp';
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
StSpotter >> showPreview: aPresenter [

	previewContainer removeAll.
	aPresenter ifNil: [ ^ self ].
	aPresenter spotterPreview ifNotNil: [ :previewPresenter |
		self addKeyboardBehavior: previewPresenter. 
		previewContainer add: (previewPresenter
			addStyle: 'stSpotterPreview' ;
			owner: self;
			yourself) ] 
]

{ #category : 'private - actions' }
StSpotter >> showSpinner [

	spinner isVisible ifTrue: [ ^ self ].
	self application defer: [  
		spinner reset.
		spinner show ]
]

{ #category : 'private - accessing' }
StSpotter >> toolsContext [

	^ toolsContext ifNil: [ 
		toolsContext := StSpotterSearchContext searchTools ]
]

{ #category : 'private - updating' }
StSpotter >> updateActivePresenter: newValue [		
		
	self updateListLabel.
	self updateSearchPlaceHolder.
	self doSearchOutsideOfService
]

{ #category : 'private - updating' }
StSpotter >> updateListLabel [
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
StSpotter >> updatePresenter [

	super updatePresenter
]

{ #category : 'private - updating' }
StSpotter >> updateResultListWith: aCollection [
	"use defer to ensure UI loop" 
	self updateWorker schedule: [ 
		self application defer: [
				| list |
				list := (
					aCollection isEmpty 
					and: [ searchPresenter text isEmpty 
					and: self selectedContext = environmentContext ] )
		 	 	 		ifTrue: [ 	
								self hideSpinner. 
								self historyEntries ]
						ifFalse: [ aCollection ].
				emptyPresenter visible: list isEmpty.
				listPresenter disableActivationDuring: [
					listPresenter items: list.
					self calculateListCounterPresenter ].
				list isNotEmpty
					ifTrue: [ listPresenter selectFirst ] ] ]
]

{ #category : 'private - updating' }
StSpotter >> updateSearchFromProcessor: aProcessor [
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
StSpotter >> updateSearchPlaceHolder [

	searchPresenter placeholder: self selectedContext searchPlaceholder
]

{ #category : 'private' }
StSpotter >> updateWorker [ 
		
	updateWorker ifNil: [ 
	updateWorker := TKTWorker new  
		name: 'StSpotter update worker: ', UUID new asString ; 
		start ].
	^ updateWorker ensureIsWorking
]

{ #category : 'visiting' }
StSpotter >> visitClassEntry: aClassEntry [ 

	aClassEntry content ifNil: [ ^ self ].
	self systemNavigation browse: aClassEntry content
]

{ #category : 'visiting' }
StSpotter >> visitMethodEntry: aClassEntry [ 

	aClassEntry content ifNil: [ ^ self ].
	self systemNavigation browse: aClassEntry content
]

{ #category : 'visiting' }
StSpotter >> visitWindowEntry: aWindowEntry [
	
	aWindowEntry content stActDefault
]

{ #category : 'private - accessing' }
StSpotter >> windowClosed [

	service ifNotNil: [ service stop ].
	updateWorker ifNotNil: [ updateWorker stop ].
	searchWorker ifNotNil: [ searchWorker stop ].
	service := nil.
	updateWorker := nil.
	searchWorker := nil
]

{ #category : 'private - accessing' }
StSpotter >> windowsContext [

	^ windowsContext ifNil: [ 
		windowsContext := StSpotterSearchContext searchEditors ]
]
