"
I am a browser for Epicea logs in a directory.

Usage:

self open.
"
Class {
	#name : 'EpLogNodeGraphPresenter',
	#superclass : 'StPresenter',
	#instVars : [
		'directory',
		'monitor',
		'hiedraColumnController',
		'hiedraCheckBox',
		'logNodesTable'
	],
	#category : 'NewTools-Epicea-UI-Graph',
	#package : 'NewTools-Epicea',
	#tag : 'UI-Graph'
}

{ #category : 'instance creation' }
EpLogNodeGraphPresenter class >> open [
	<script>
	^ self new
		refresh;
		open;
		yourself
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> directory [

	^ directory ifNil: [
		directory := self monitor sessionStore baseLocator ]
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> directory: aFileReference [

	directory := aFileReference.
	self refresh
]

{ #category : 'initialization' }
EpLogNodeGraphPresenter >> initializeHiedraCheckBox [
	hiedraCheckBox
		help: 'Analyze and display connections between log files.';
		label: 'Link logs';
		state: false;
		whenChangedDo: [ self refresh ]
]

{ #category : 'initialization' }
EpLogNodeGraphPresenter >> initializeHiedraController [

	hiedraColumnController := HiColumnController new.
	hiedraColumnController pageSize: 100.
	hiedraColumnController renderer
		rowHeight: self rowHeight;
		cellWidth: 7;
		arrowSize: 1.0;
		nodeConnectionOffset: 2.5
]

{ #category : 'initialization' }
EpLogNodeGraphPresenter >> initializeLogNodesTable [
	self initializeHiedraController.

	logNodesTable
		beMultipleSelection;
		addColumn: ((SpImageTableColumn evaluated: [ :item | (hiedraColumnController cellMorphAtValue: item) form ])
			width: 50;
			yourself);
		addColumn: (SpStringTableColumn
			title: 'Modified'
			evaluated: [ :item | item modificationTimeString ])
			beNotExpandable;
		addColumn: (SpStringTableColumn
			title: 'File'
			evaluated: [ :item | item smallName ])
]

{ #category : 'initialization' }
EpLogNodeGraphPresenter >> initializePresenters [

	self layout: (SpBoxLayout newTopToBottom
		add: (logNodesTable := self newTable);
		add: (SpBoxLayout newLeftToRight
				add: (hiedraCheckBox := self newCheckBox);
				yourself)
			expand: false;
		yourself).

	self initializeLogNodesTable.
	self initializeHiedraCheckBox
]

{ #category : 'refreshing' }
EpLogNodeGraphPresenter >> isMonitorDirectory [

	^ self monitor sessionStore directory asFileReference = self directory asFileReference
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> monitor [

	^ monitor ifNil: [ EpMonitor current ]
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> monitor: anEpMonitor [

	monitor := anEpMonitor
]

{ #category : 'refreshing' }
EpLogNodeGraphPresenter >> refresh [
	self refreshLogNodesTreePresenter
]

{ #category : 'refreshing' }
EpLogNodeGraphPresenter >> refreshLogNodesTreePresenter [
	| nodes |
	nodes := #().
	[ nodes := EpFileLogNode fromAllLogsIn: self directory.
	nodes := nodes sorted: [ :a :b | a modificationTime >= b modificationTime ] ]
		on: FileException
		do: [ :error | self inform: error asString ].

	self isMonitorDirectory
		ifTrue: [ | currentGlobalName |
			currentGlobalName := self monitor sessionStore store globalName.
			nodes := nodes reject: [ :each | each globalName = currentGlobalName ].
			nodes := {(EpMonitorLogNode for: self monitor)} , nodes ].

	"Obtain the references between nodes only if the checkbox is selected since it's a potentially expensive process."
	hiedraCheckBox state ifTrue: [ nodes do: [ :node | node populateReferencedNodesWith: nodes ] displayingProgress: 'Analyzing ' , directory asString ].

	hiedraColumnController ruler: (HiRulerBuilder newRulerValues: nodes linksBlock: [ :node | node referencedNodes asArray ]).
	hiedraColumnController reset.
	logNodesTable items: nodes
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> rowHeight [
	"The links between the logs are continuous only if I answer the height that the table gives to its rows, which depends on the default font."

	^ (StandardFonts defaultFont pixelSize + 7) floor
]

{ #category : 'private' }
EpLogNodeGraphPresenter >> selectDirectory [
	"(self application selectDirectoryTitle: self directory basename 
		openAt: FileLocator image)"

	"should be revisited when selectDirectoryTitle: will offer a way to specify a folder
	https://github.com/pharo-spec/Spec/issues/1854
	"

	(StOpenDirectoryPresenter new
		 title: 'Select an ombu-sessions folder';
		 defaultFolder: FileLocator image parent asFileReference;
		 openModal) ifNotNil: [ :selectedDirectory | self directory: selectedDirectory first ]
]

{ #category : 'accessing' }
EpLogNodeGraphPresenter >> selectedLogNodes [
	^ logNodesTable selection selectedItems
]

{ #category : 'api - events' }
EpLogNodeGraphPresenter >> whenSelectionChangedDo: aBlock [
	logNodesTable whenSelectionChangedDo: aBlock
]
