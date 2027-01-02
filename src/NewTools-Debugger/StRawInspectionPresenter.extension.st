Extension { #name : 'StRawInspectionPresenter' }

{ #category : '*NewTools-Debugger' }
StRawInspectionPresenter >> activePresenter [
	^self
]

{ #category : '*NewTools-Debugger' }
StRawInspectionPresenter >> addVariableTagColumn [

	attributeTable addColumn: self variableTagColumn
]

{ #category : '*NewTools-Debugger' }
StRawInspectionPresenter >> beForDebugger [

	attributeTable := (self instantiate: StDebuggerTreeTablePresenter)
		beResizable;
		actions: self rootCommandsGroup;
		yourself.
		
	StInspectorPresenter inspectorDiveOnSingleClick
		ifTrue: [ attributeTable activateOnSingleClick ].
	
	self addVariableTagColumn.
	self addVariablesColumn.
	self addValuesColumn.	

	attributeTable
		roots: self modelInspectorNodes;
		children: [ :node | #() ]
]

{ #category : '*NewTools-Debugger' }
StRawInspectionPresenter >> selectedPageName [

	^'Context'
]

{ #category : '*NewTools-Debugger' }
StRawInspectionPresenter >> variableTagColumn [

	^  SpLinkTableColumn new 
		title: 'Type';
		width: 70;
		evaluated: [ :aNode | aNode variableTag ];
		action: [ :aNode |  attributeTable toggleFilter: aNode variableTag. owner updateHeaderBar. ];
		sortFunction: #variableTag ascending;
		yourself
]
