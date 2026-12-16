"
I am a extensible spotter source. 
I perform the integration with Spotter, but also I handle the lifecycle of the search, taking the query from the spotter context; storing the results and the filter. 

The filter is divided in two instance variables. The #filter contains the whole iterator that will be used. As some of the parts of the decorator requires to be notified when the filtering text is changed there is a collection of filters that require this.

My subclasses should implement #newTextFilteringIterator to return the filtering iterator to use or newIterator if the iterator building is more complex (see `StCompleshionSource`).

My subclasses can override #installKeymappingsOn: to install keybindings in Spotter.
Also, there is #configureFilter to extend the configuration of the source when there is a change in the query.
"
Class {
	#name : 'StSpotterSource',
	#superclass : 'Object',
	#instVars : [
		'order',
		'filter',
		'results',
		'query',
		'running',
		'textFilteringIterators',
		'context'
	],
	#classVars : [
		'DefaultItemsLimit'
	],
	#classInstVars : [
		'enabled'
	],
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'accessing' }
StSpotterSource class >> allConcreteSubclasses [
	
	^ self allSubclasses reject: [ :e | e isAbstract ]
]

{ #category : 'accessing' }
StSpotterSource class >> allEnabledSubclasses [
	
	^ self allConcreteSubclasses select: [ :e | e isEnabled ]
]

{ #category : 'default-settings' }
StSpotterSource class >> defaultEnabled [

	^ self subclassResponsibility 
]

{ #category : 'accessing - defaults' }
StSpotterSource class >> defaultItemsLimit [

	^ DefaultItemsLimit ifNil: [ DefaultItemsLimit := 25 ]
]

{ #category : 'accessing - defaults' }
StSpotterSource class >> defaultItemsLimit: aValue [

	DefaultItemsLimit := aValue
]

{ #category : 'settings' }
StSpotterSource class >> enabled [ 

	^ enabled ifNil: [ self defaultEnabled ]
]

{ #category : 'settings' }
StSpotterSource class >> enabled: aValue [

	enabled := aValue
]

{ #category : 'settings' }
StSpotterSource class >> hideInSettings [

	^ false
]

{ #category : 'testing' }
StSpotterSource class >> isAbstract [ 

	^ self == StSpotterSource 
]

{ #category : 'testing' }
StSpotterSource class >> isEnabled [

	self isAbstract
		ifTrue: [ ^ false ].
	^ enabled ifNil: [ self defaultEnabled ] ifNotNil: [ enabled ]
]

{ #category : 'accessing' }
StSpotterSource class >> order [
	
	^ self subclassResponsibility 
]

{ #category : 'settings' }
StSpotterSource class >> settingsDescription [

	^ self title
]

{ #category : 'settings' }
StSpotterSource class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder setting: #defaultItemsLimit)
		target: self;
		parentName: #spotter;
		label: 'Number of results per category';
		defaultValue: 25;
		order: 100;
		description: 'Number of results per category to show in Spotter'.

	(aBuilder group: #spotterSources)
		parentName: #spotter;
		label: 'Sources';
		description: 'It configures the sources that are queried when using spotter'.

	self allConcreteSubclasses reject: [ :each | each hideInSettings ] thenDo: [ :aSourceClass |
			(aBuilder setting: aSourceClass name , '_enabled')
				parentName: #spotterSources;
				defaultValue: aSourceClass defaultEnabled;
				getSelector: #enabled;
				setSelector: #enabled:;
				target: aSourceClass;
				description: aSourceClass settingsDescription;
				label: aSourceClass settingsTitle ]
]

{ #category : 'settings' }
StSpotterSource class >> settingsTitle [

	^ self title
]

{ #category : 'accessing' }
StSpotterSource class >> title [
	
	^ self subclassResponsibility 
]

{ #category : 'filtering' }
StSpotterSource >> addNextEntries [
	"Add the results following the ones already shown. By default there are none: only the first ones are searched."

	
]

{ #category : 'filtering' }
StSpotterSource >> addResult: anEntry [
	"Let the other processes run before each result, so that a search can be interrupted."

	Processor yield.
	context candidates addCandidate: anEntry in: self
]

{ #category : 'filtering' }
StSpotterSource >> configureFilter [

	self ensureFilter.
	textFilteringIterators do: [ :each | 
		each filteringText: self query searchingText ]
]

{ #category : 'filtering' }
StSpotterSource >> ensureFilter [

	^ filter ifNil: [
		filter := self newIterator ]
]

{ #category : 'filtering' }
StSpotterSource >> executeFullSearch [

	(self query isSearchEmpty and: [ self showForEmptyQuery not ]) ifTrue: [ ^ self ].

	self configureFilter.

	results := OrderedCollection new.
	[ self isRunning and: [ self filter atEnd not ] ] whileTrue: [
		self filter next ifNotNil: [ :aResult |
			self addResult: aResult.
			results add: aResult ] ].

	results size = self maxResults ifTrue: [ ^ self ].

	self informAllResultAmount: results size
]

{ #category : 'filtering' }
StSpotterSource >> executeSearch [

	(self query isSearchEmpty and: [ self showForEmptyQuery not ]) ifTrue: [ ^ self ].

	self configureFilter.

	results := OrderedCollection new.
	[ self isRunning and: [ self filter atEnd not and: [ results size < self maxResults ] ] ] whileTrue: [
		self filter next ifNotNil: [ :aResult |
			self addResult: aResult.
			results add: aResult ] ].

	results size = self maxResults ifTrue: [ ^ self ].

	self informAllResultAmount: results size
]

{ #category : 'filtering' }
StSpotterSource >> filter [ 
	
	^ filter ifNil: [ self ensureFilter ]
]

{ #category : 'spotter-api' }
StSpotterSource >> filterAllInContext: aSpotterContext [

	running := true.
	self searchInContext: aSpotterContext.
	self executeFullSearch.
	running := false
]

{ #category : 'spotter-api' }
StSpotterSource >> filterInContext: aSpotterContext [

	running := true.
	self searchInContext: aSpotterContext.
	self executeSearch.
	running := false
]

{ #category : 'filtering' }
StSpotterSource >> informAllResultAmount: anInteger [

	context candidates onAmountChanged: anInteger in: self
]

{ #category : 'initialization' }
StSpotterSource >> initialize [

	super initialize.
	running := false.
]

{ #category : 'key-bindings' }
StSpotterSource >> installKeymappingsOn: aPresenter [ 
	"Nothing to do"
]

{ #category : 'key-bindings' }
StSpotterSource >> installKeymappingsOn: aPresenter onExecution: aBlock [

	self installKeymappingsOn: aPresenter
]

{ #category : 'spotter-api' }
StSpotterSource >> isRelevantForQuery: aQuery [

	^ aQuery selectsCategory: (self title copyWithout: Character space)
]

{ #category : 'spotter-api' }
StSpotterSource >> isRunning [ 

	^ running
]

{ #category : 'accessing' }
StSpotterSource >> itemName [

	^ [ :anItem | anItem asString ]
]

{ #category : 'key-bindings' }
StSpotterSource >> keyBinding [ 
	^ nil
]

{ #category : 'configuration' }
StSpotterSource >> maxResults [

	^ self class defaultItemsLimit
]

{ #category : 'filtering' }
StSpotterSource >> newIterator [

	| source |
	source := self newTextFilteringIterator.

	textFilteringIterators := OrderedCollection new.
	textFilteringIterators add: source.
	
	^ source
	
]

{ #category : 'filtering' }
StSpotterSource >> newTextFilteringIterator [

	self subclassResponsibility 
]

{ #category : 'accessing' }
StSpotterSource >> order [

	^ order ifNil: [ self class order ]
]

{ #category : 'accessing' }
StSpotterSource >> order: aNumber [

	^ order
]

{ #category : 'accessing' }
StSpotterSource >> query [

	^ query ifNil: [ query := StQuery new ]
]

{ #category : 'accessing' }
StSpotterSource >> query: aQuery [

	query := aQuery
]

{ #category : 'filtering' }
StSpotterSource >> render: anEntry [
		
	^ anEntry render
]

{ #category : 'private' }
StSpotterSource >> searchInContext: aSpotterContext [

	context := aSpotterContext.
	query := aSpotterContext query
]

{ #category : 'configuration' }
StSpotterSource >> showForEmptyQuery [

	^ false
]

{ #category : 'filtering' }
StSpotterSource >> stop [

	running := false
]

{ #category : 'accessing' }
StSpotterSource >> title [

	^ self class title
]

{ #category : 'private' }
StSpotterSource >> toggleCategory: aTag [
	"The query does not change: take another one."

	self query: (self query toggling: aTag)
]
