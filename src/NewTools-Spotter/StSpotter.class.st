"
When exploring the system, is useful to have a single entry point that will allow users to search for different component of the system. 
Spotter provides such entry point and is usually available by pressing <meta+enter>.

Spotter is just a front-end to show the result of different sources (see *StSpotterSource*) that provide results. Those sources can be configured in different ways and will provide different access options. 

Some known sources and options are: 

## Classes source: 
- Type #classes in the search bar
- Press <meta+b>

## Implementors source: 
- Type #implementors in the search bar
- Press <meta+m>

## Senders source: 
- Type #senders in the search bar
- Press <meta+n>
"
Class {
	#name : 'StSpotter',
	#superclass : 'StPresenter',
	#instVars : [
		'searchText',
		'resultList',
		'model',
		'previewContainer',
		'categories',
		'mutex',
		'tip',
		'queue',
		'lastSelectedEntry',
		'amounts'
	],
	#classVars : [
		'History',
		'InsertsSelection',
		'PreviewVisible',
		'Tips',
		'TipsVisible'
	],
	#classInstVars : [
		'spotter'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'private' }
StSpotter class >> basicHistory [

	^ History ifNil: [ History := WeakOrderedCollection new ]
]

{ #category : 'private' }
StSpotter class >> createTips [

	^ {
		'<meta+b> filters for Classes'.
		'<meta+m> filters for Implementors'.
		'<meta+n> filters for Senders'.
		'<meta+p> filters for Packages'.
		'<meta+h> filters for Help topics'.
		'Adding #Classes in the query filters for Classes'.
		'Adding #Implementors in the query filters for Implementors'.
		'Adding #Help in the query filters for Help Topics'.
		'Adding #Packages in the query filters for Packages'.
		'Adding #Menu in the query filters for System Menu entries'.
		'Using words separated with spaces looks up for all of them'.
		'Using camel case looks up for all of the parts'.
		'Clicking in the question mark shows another tip'.
		'Clicking in this tip shows another tip'.
	}
]

{ #category : 'accessing' }
StSpotter class >> defaultPreferredExtent [
	
	^ self isShowingPreview 
		ifTrue: [ (750@680) ]
		ifFalse: [ (500@680) ]
]

{ #category : 'accessing' }
StSpotter class >> hidePreview [
	<script>

	PreviewVisible := false
]

{ #category : 'accessing' }
StSpotter class >> hideTips [
	<script>

	TipsVisible := false
]

{ #category : 'private' }
StSpotter class >> historize: aCandidateLink [

	self basicHistory 
		removeAllSuchThat: [ :each | each value = aCandidateLink value ];
		addFirst: aCandidateLink
]

{ #category : 'accessing' }
StSpotter class >> history [

	^ self basicHistory reject: [ :each | each isNil ]
]

{ #category : 'class initialization' }
StSpotter class >> initialize [

	self showPreview.
	self showTips.
	self insertsSelection: true.
]

{ #category : 'settings' }
StSpotter class >> insertsSelection [
		
	^ InsertsSelection ifNil: [ InsertsSelection := false ]
]

{ #category : 'settings' }
StSpotter class >> insertsSelection: aBoolean [
		
	InsertsSelection := aBoolean
]

{ #category : 'testing' }
StSpotter class >> isShowingPreview [

	^ PreviewVisible
]

{ #category : 'testing' }
StSpotter class >> isShowingTips [

	^ TipsVisible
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
	spotter searchText
		text: aText asString;
		selectAll.
	^ spotter 
]

{ #category : 'instance creation' }
StSpotter class >> open [

	self openWithText: ''
]

{ #category : 'instance creation' }
StSpotter class >> openOn: aModel [

	self reset.
	spotter := self on: aModel.
	^ spotter openModal
]

{ #category : 'instance creation' }
StSpotter class >> openWithText: aText [

"If a Spotter is already open, it closes itself and opens the Finder instead.  
 Otherwise, it initializes a new Spotter. The purpose of this is so users can 
 press 'shift+enter' inside the Spotter to open the Finder."
   | searchText |
	spotter ifNotNil: [
		spotter isVisible ifTrue: [
			searchText := spotter searchText text.
			self reset.
			^ StFinderPresenter openWithText: searchText ] ].
	
	spotter := self newWithText: aText.
	^ spotter openModal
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

{ #category : 'accessing' }
StSpotter class >> resetHistory [
	<script>
	"
	self resetHistory
	"
	History := nil
]

{ #category : 'settings' }
StSpotter class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder group: #spotter)
		parentName: #tools;
		label: 'Spotter';
		description: 'Spotter configuration'.

	(aBuilder setting: #previewVisible)
		parentName: #spotter;
		defaultValue: self isShowingPreview;
		target: self;
		description: 'If Spotter will show the preview panel on the right of spotter';
		label: 'Show Preview Panel'.

	(aBuilder setting: #tipsVisible)
		parentName: #spotter;
		defaultValue: self isShowingTips;
		target: self;
		description: 'If Spotter will show the tips at the bottom of spotter';
		label: 'Show Tips Panel'.

	(aBuilder setting: #insertsSelection)
		parentName: #spotter;
		defaultValue: self insertsSelection;
		target: self;
		description: 'When the Spotter is opened, automatically insert the selected text into the search field';
		label: 'Inserts Selection'
]

{ #category : 'accessing' }
StSpotter class >> showPreview [
	<script>
	
	PreviewVisible := true
]

{ #category : 'accessing' }
StSpotter class >> showTips [
	<script>
	
	TipsVisible := true
]

{ #category : 'private' }
StSpotter class >> tips [ 

	^ Tips ifNil: [ Tips := self createTips ]
]

{ #category : 'settings' }
StSpotter class >> tipsVisible [
		
	^ TipsVisible
]

{ #category : 'settings' }
StSpotter class >> tipsVisible: aBoolean [
		
	TipsVisible := aBoolean
]

{ #category : 'private' }
StSpotter class >> windowClosed [

	spotter := nil
]

{ #category : 'private - actions' }
StSpotter >> activate: aPresenter [

	aPresenter ifNil: [ ^ self ].
	aPresenter activateOn: self
]

{ #category : 'private - actions' }
StSpotter >> activateLink: aCandidateLink [

	self window close.
	self historize: aCandidateLink.
	aCandidateLink value evaluateFor: self
]

{ #category : 'private' }
StSpotter >> addNextEntriesAt: index [
	"On the last result of a section, ask for the following ones: they are there when the user moves down again."

	| presenters |
	presenters := resultList presenters.
	(presenters at: index) isHeader ifTrue: [ ^ self ].
	(index = presenters size or: [ (presenters at: index + 1) isHeader ]) ifFalse: [ ^ self ].
	self model addNextEntriesOf: (presenters at: index) model source thenDo: [ self flushPendingUpdates ]
]

{ #category : 'initialization' }
StSpotter >> addPreviewPanelTo: contentsLayout [

	contentsLayout 	add: (previewContainer := SpBoxLayout newTopToBottom).
	resultList whenSelectionChangedDo: [ :selection | 
		self showPreview: selection selectedItem ]
]

{ #category : 'initialization' }
StSpotter >> addTipsPanel [

	self layout: (SpBoxLayout newTopToBottom
			 add: self layout;
			 add: (SpBoxLayout newLeftToRight
					  vAlignCenter;
					  borderWidth: 3;
					  spacing: 3;
					  add: (self newImage
							   image: (self application iconNamed: #smallHelp);
							   in: [ :this |
								   this eventHandler whenMouseDownDo: [ :anEvent |
										   self feedTip ] ];
							   yourself)
					  expand: false;
					  add: ((tip := self newLabel)
							   in: [ :this |
								   this eventHandler whenMouseDownDo: [ :anEvent |
										   self feedTip ] ];
							   yourself);
					  addLast: (SpBoxLayout newLeftToRight
							   vAlign: SpLayoutWidgetAlignment start;
							   borderWidth: 3;
							   spacing: 3;
							   add: (self newImage
									    image: (self application iconNamed: #smallFind);
									    action: [ self openFinder ];
									    yourself)
							   expand: false);
					  addLast: (SpBoxLayout newTopToBottom
							   borderWidth: 3;
							   vAlign: SpLayoutWidgetAlignment end;
							   add: (self newLink
									    label: 'Finder...';
									    action: [ self openFinder ];
									    help: 'Open the Finder tool (Shift + Return).';
									    yourself);
							   yourself)
					  expand: false;
					  yourself)
			 expand: false;
			 yourself)
]

{ #category : 'private' }
StSpotter >> configureModel: aModel [

	aModel whenAmountChangedDo: [ :source :amount | self updateResultSource: source amount: amount ]
]

{ #category : 'private - actions' }
StSpotter >> currentQuery [

	^ StQuery from: searchText text
]

{ #category : 'private' }
StSpotter >> defaultModel [

	^ self newModel
		in: [ :this | self configureModel: this ];
		yourself
]

{ #category : 'private - actions' }
StSpotter >> diveIn: aHeader [
	"Show only the section of aHeader: its category replaces the ones in the search text."

	self searchCategories: { aHeader category }
]

{ #category : 'private - actions' }
StSpotter >> diveOut [
	"Show all the sections again."

	self searchCategories: #(  )
]

{ #category : 'actions' }
StSpotter >> feedTip [
	
	tip ifNil: [ ^ self ].
	tip label: self class tips atRandom
]

{ #category : 'private - updating' }
StSpotter >> flushPendingUpdates [

	self defer: [
		mutex critical: [
			[ self queuedUpdateResultList ]
				on: Exception
				fork: [ :e |
					"Allow halts and that, but eat errors (since otherwise, ugly things can happen)"
					(e isKindOf: Error)
						ifTrue: [ ('Spotter error: ' , e printString) newLineTrace ]
						ifFalse: [ e pass ] ] ] ]
]

{ #category : 'private' }
StSpotter >> handleKeyEvent: anEvent [
	
	(#( 30 "arrow up" 31 "arrow down" 13 "cr") includes: anEvent keyCharacter asInteger)
		ifFalse: [ searchText takeKeyboardFocus ]
]

{ #category : 'private - updating' }
StSpotter >> headerCategoryFor: aLink [

	^ categories
		  at: aLink source
		  ifAbsentPut: [
			  (self newSpotterHeaderPresenter: aLink source)
				  finalAmount: (amounts at: aLink source ifAbsent: [ nil ]);
				  yourself ]
]

{ #category : 'private - updating' }
StSpotter >> headerCategoryUnifiedFor: aLink [

	^ categories 
		at: aLink value class
		ifAbsentPut: [ 
			(self newSpotterHeaderPresenter: aLink source)
				type: aLink value class;
				yourself ]
]

{ #category : 'private - actions' }
StSpotter >> historize: aCandidateLink [

	self class historize: aCandidateLink
]

{ #category : 'initialization' }
StSpotter >> initialize [

	mutex ifNil: [ mutex := Mutex new ].
	queue := OrderedCollection new.
	categories := Dictionary new.
	amounts := Dictionary new.
	super initialize
]

{ #category : 'initialization' }
StSpotter >> initializeDialogWindow: aDialogWindowPresenter [
 
	aDialogWindowPresenter closeOnBackdropClick: true
]

{ #category : 'initialization' }
StSpotter >> initializeLayout [

	| contentsLayout |
	self layout: (SpBoxLayout newTopToBottom
			 borderWidth: 10;
			 spacing: 5;
			 add: searchText expand: false;
			 add: ((contentsLayout := SpBoxLayout newLeftToRight)
					  beHomogeneous;
					  spacing: 5;
					  add: resultList;
					  yourself);
			 yourself).

	self isShowingPreview ifTrue: [ self addPreviewPanelTo: contentsLayout ].
	self isShowingTips ifTrue: [ self addTipsPanel ]
]

{ #category : 'initialization' }
StSpotter >> initializePresenters [

	resultList := self newComponentList.
	searchText := self newSearchInput.

	self initializeLayout.

	self addStyle: 'stSpotter'.

	resultList
		addStyle: 'stSpotterList';
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowUp asKeyCombination;
			action: [ self transferFocusToSearchTextArrowUp ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowDown asKeyCombination;
			action: [ self transferFocusToSearchTextArrowDown ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowRight asKeyCombination;
			action: [ self tryDiveIn ] ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowLeft asKeyCombination;
			action: [ self tryDiveOut ] ];
		whenActivatedDo: [ :selection |
			self activate: selection selectedItem ].
	resultList eventHandler
		whenKeyDownDo: [ :anEvent | self handleKeyEvent: anEvent ].

	searchText
		placeholder: 'Search...';
		addStyle: 'stSpotterSearch';
		whenTextChangedDo: [ :aString | self updateSearch: aString ];
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowDown asKeyCombination;
			action: [ self transferFocusToResultList ] ];		
		addShortcutWith: [ :action | action 
			shortcutKey: Character arrowUp asKeyCombination;
			action: [ self transferFocusToResultListAtLast ] ];		
		addShortcutWith: [ :action | action 
			shortcutKey: Character cr asKeyCombination;
			action: [ self maybeActivateFirstElementOfResultList ] ]
]

{ #category : 'initialization' }
StSpotter >> initializeWindow: aWindowPresenter [

	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: 'Spotter';
		withoutDecorations;
		initialExtent: self preferredExtent;
		whenOpenedDo: [ self startProcessing ];
		whenClosedDo: [
			self stopProcessing.
			self class windowClosed ];
		centered.

	self model sources do: [ :each |
		each
			installKeymappingsOn: aWindowPresenter
			onExecution: [ :aSource | self updateSearchFromSource: aSource ] ]
]

{ #category : 'testing' }
StSpotter >> insertsSelection [

	^ self class insertsSelection
]

{ #category : 'testing' }
StSpotter >> isShowingPreview [

	^ self class isShowingPreview
]

{ #category : 'testing' }
StSpotter >> isShowingTips [

	^ self class isShowingTips
]

{ #category : 'private - processing' }
StSpotter >> keepLastSelectedEntry [
	"When starting a process (a new search), it may happen that I have already a selection on the 
	 result list. Since my new search may be a refination (or expansion) of an existing search. 
	 As an explication, if you search for the string 'Obje', what in fact happens in spotter is that 
	 several search starts and resuls are produced before having time of cancelling it. 
	 So, you may be browsing the result of the search 'Obj' to select 'Object', 
	 then the results of the search 'Obje' start to arrive... we need to keep the entry selected to 
	 ensure the selection of 'Object' will stay there when the new results arrive."

	lastSelectedEntry := resultList selectedItem 
		ifNotNil: [ :aPresenter | aPresenter model value ]
]

{ #category : 'private - actions' }
StSpotter >> maybeActivateFirstElementOfResultList [
	"| text |

	text := self searchingString.
	resultList presenters
		detect: [ :each | each matchesText: text ]
		ifFound: [ :aPresenter | self activate: aPresenter ]."
	self model isFree ifFalse: [ ^ self ].	
	self activate: resultList selectedItem.
	
]

{ #category : 'accessing - model' }
StSpotter >> model [

	^ model ifNil: [ model := self defaultModel ]
]

{ #category : 'private' }
StSpotter >> newModel [
		
	^ StSpotterModel new
]

{ #category : 'private - factory' }
StSpotter >> newSpotterCandidateLinkPresenter: aLink [

	^ self instantiate: StSpotterCandidateLinkPresenter on: aLink
]

{ #category : 'private - factory' }
StSpotter >> newSpotterHeaderPresenter: aSource [

	^ (self instantiate: StSpotterHeaderPresenter on: aSource)
		  nested: self currentQuery hasAnyCategory;
		  whenDiveInDo: [ :header | self diveIn: header ];
		  whenDiveOutDo: [ self diveOut ];
		  yourself
]

{ #category : 'private - updating' }
StSpotter >> nextSelectablePresenter: selectedPresenter oldPresenters: oldPresenters newPresenters: newPresenters [

	"look for current selected presenter"	
	| text |
	(selectedPresenter isNotNil and: [ selectedPresenter model isNotNil ]) ifTrue: [ 	
		newPresenters 
			detect: [ :each | each model value = selectedPresenter model value ]
			ifFound: [ :aPresenter | ^ aPresenter ] ].
	"not found, look for last selected"
	lastSelectedEntry ifNotNil: [ 
		newPresenters 
			detect: [ :each | each model value = lastSelectedEntry ]
			ifFound: [ :aPresenter | ^ aPresenter ] ].
	"select first in list that matches"
	text := self searchingString.
	newPresenters
		detect: [ :each | each matchesText: text ]
		ifFound: [ :aPresenter | ^ aPresenter ]. 
	"select first in list that is not a header"
	newPresenters
		detect: [ :each | each isHeader not ]
		ifFound: [ :aPresenter | ^ aPresenter ]. 
	
	^ nil
]

{ #category : 'actions' }
StSpotter >> openFinder [

	self window close.
	StFinderPresenter open. 
]

{ #category : 'private' }
StSpotter >> previewContainer [

	^ previewContainer
]

{ #category : 'private - updating' }
StSpotter >> queuedUpdateResultList [
	"While a newer search runs, keep the list as it is: that search updates it when it ends."

	| presenters selectedPresenter |
	self model isSearchFinished ifFalse: [ ^ self ].
	queue isEmpty ifTrue: [
		(categories isEmpty and: [ resultList presenters isNotEmpty ]) ifTrue: [ resultList presenters: #(  ) ].
		^ self ].

	[ queue isEmpty ] whileFalse: [
		| link header |
		link := queue removeFirst.
		header := link source headerCategoryFor: link on: self.
		(header includesLink: link) ifFalse: [ header addCandidate: link inSpotter: self ] ].

	presenters := (categories values sorted: [ :each | each order ] ascending) flatCollect: [ :each | each withCandidates ].
	selectedPresenter := self
		                     nextSelectablePresenter: resultList selectedItem
		                     oldPresenters: resultList presenters
		                     newPresenters: presenters.
	resultList presenters: presenters.
	selectedPresenter ifNotNil: [ resultList selectItem: selectedPresenter ]
]

{ #category : 'private - actions' }
StSpotter >> removeAll [

	mutex critical: [
		queue removeAll.
		categories removeAll.
		amounts removeAll ]
]

{ #category : 'private - processing' }
StSpotter >> resetLastSelectedEntry [
	
	lastSelectedEntry := nil
]

{ #category : 'private - actions' }
StSpotter >> searchCategories: aCollection [

	self resetLastSelectedEntry.
	self showQuery: (StQuery text: self currentQuery searchingText categories: aCollection)
]

{ #category : 'private' }
StSpotter >> searchEnded: aSearch [

	self flushPendingUpdates
]

{ #category : 'private' }
StSpotter >> searchText [

	^ searchText
]

{ #category : 'private - actions' }
StSpotter >> searchingString [

	| searchString searchChunks |
	searchString := searchText text trimBoth.
	searchChunks := searchString substrings.
	^ (searchChunks anySatisfy: [ :each | each first = $# ])
		  ifTrue: [ ' ' join: (searchChunks reject: [ :each | each first = $# ]) ]
		  ifFalse: [ searchString ]
]

{ #category : 'accessing - model' }
StSpotter >> setModelBeforeInitialization: aSpotterModel [

	model := aSpotterModel.
	self configureModel: model
]

{ #category : 'private - actions' }
StSpotter >> showPreview: aPresenter [

	previewContainer removeAll.
	(aPresenter isNil or: [ aPresenter isHeader ]) ifTrue: [ ^ self ].

	aPresenter model value ifNotNil: [ :value |
		value spotterPreview ifNotNil: [ :previewPresenter |
			previewContainer add: (previewPresenter
					 owner: self;
					 yourself) ] ]
]

{ #category : 'private - actions' }
StSpotter >> showQuery: aQuery [

	searchText text: aQuery textInSearchBar.
	searchText cursorPositionIndex: searchText text size + 1
]

{ #category : 'processing' }
StSpotter >> startNewProcess [

	self keepLastSelectedEntry.
	self removeAll
]

{ #category : 'private' }
StSpotter >> startProcessing [
	"Show at once the results of the text given when opening, or the ones of the empty text."

	self model processSearchNow: searchText text on: self
]

{ #category : 'private' }
StSpotter >> stopProcessing [
	"Stop the process."

	self model stopProcessing
]

{ #category : 'private' }
StSpotter >> transferFocusToResultList [
	| index |

	index := resultList selection selectedIndex + 1.
	self transferFocusToResultListAt: ((index > resultList items size)
		ifTrue: [ 1 ]
		ifFalse: [ index ])
]

{ #category : 'private' }
StSpotter >> transferFocusToResultListAt: index [

	resultList items isEmptyOrNil ifTrue: [ ^ self ].
	
	resultList 
		selectIndex: index;
		takeKeyboardFocus
]

{ #category : 'private' }
StSpotter >> transferFocusToResultListAtLast [ 

	self transferFocusToResultListAt: (resultList presenters size)
]

{ #category : 'private' }
StSpotter >> transferFocusToSearchTextArrowDown [

	| index |
	resultList items ifEmpty: [ ^ self ].

	index := resultList selection selectedIndex.
	index = resultList items size
		ifTrue: [ searchText takeKeyboardFocus ]
		ifFalse: [
			resultList selectIndex: index + 1 scrollToSelection: true.
			self addNextEntriesAt: index + 1 ]
]

{ #category : 'private' }
StSpotter >> transferFocusToSearchTextArrowUp [
	| index |

	resultList items ifEmpty: [ ^ self ].

	index := resultList selection selectedIndex.
	index  = 1
		ifTrue: [ searchText takeKeyboardFocus ]
		ifFalse: [ resultList selectIndex: index - 1 scrollToSelection: true ]
]

{ #category : 'private - actions' }
StSpotter >> tryDiveIn [

	| item |
	self currentQuery hasAnyCategory ifTrue: [ ^ self ].
	item := resultList selectedItem.
	item ifNil: [ ^ self ].
	item isHeader ifFalse: [ ^ self ].
	item diveIn
]

{ #category : 'private - actions' }
StSpotter >> tryDiveOut [

	| item |
	self currentQuery hasAnyCategory ifFalse: [ ^ self ].
	item := resultList selectedItem.
	item ifNil: [ ^ self ].
	item isHeader ifFalse: [ ^ self ].
	item diveOut
]

{ #category : 'initialization' }
StSpotter >> updatePresenter [

	self feedTip
]

{ #category : 'private - updating' }
StSpotter >> updateResultList: aCandidateLink [
	"The list is updated once, at the end of the search."

	mutex critical: [ queue add: aCandidateLink ]
]

{ #category : 'private - updating' }
StSpotter >> updateResultSource: source amount: amount [
	"The header of source may not exist yet: it is created when the search ends."

	mutex critical: [ amounts at: source put: amount ]
]

{ #category : 'private - updating' }
StSpotter >> updateSearch: aString [

	self model processSearch: aString on: self
]

{ #category : 'private - updating' }
StSpotter >> updateSearchFromSource: aSource [

	self showQuery: aSource query
]
