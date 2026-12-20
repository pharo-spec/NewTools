"
I describe something that Spotter and Pulse can search, such as classes or windows: my title, my categories, my shortcuts, my place among the others (`order`), and the results of a query (`resultSetFor:`).

My subclasses define `iteratorFor:`, or redefine `resultSetFor:`. They define on the class side `title`, `order` and `defaultEnabled`.

## Examples

```
StCompleshionSource instanceDefault
```

## Design Rationale

- I hold nothing about a search: the query, the results and the interruption belong to `StSpotterSearch`. Two searches can use me without disturbing each other, and each one sees the current elements, such as a window just opened.
- My results understand the messages of `CoBinnedResultSet`, the results of the code completion.
- Whether a query concerns me is decided in one place, `isRelevantForQuery:`: the first page and Find all follow the same rule.

## Usage

1. `StSpotterModel>>defaultSources` creates me for Spotter when I am enabled in the settings, and `StPulseSearchContext>>newSources` for Pulse.
2. The window asks me to install my shortcuts (`installKeymappingsOn:onExecution:`). A shortcut gives the window the category to select or to remove.
3. `StSpotterSearch` keeps the sources that the query concerns, and asks each one for a result set.

I do not change once created.
"
Class {
	#name : 'StSpotterSource',
	#superclass : 'Object',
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

{ #category : 'accessing' }
StSpotterSource >> categories [
	"The names that select me in the text: #Windows, or its first letters."

	^ { (self title copyWithout: Character space) asSymbol }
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
	"Whether aQuery searches me: it has a text, unless I also show results without one, and it selects one of my categories or none at all."

	(aQuery isSearchEmpty and: [ self showForEmptyQuery not ]) ifTrue: [ ^ false ].
	^ aQuery hasAnyCategory not or: [ self categories anySatisfy: [ :each | aQuery selectsCategory: each ] ]
]

{ #category : 'spotter-api' }
StSpotterSource >> iteratorFor: aQuery [
	"Answer a new iterator on the entries matching aQuery."

	^ self subclassResponsibility
]

{ #category : 'key-bindings' }
StSpotterSource >> keyBinding [ 
	^ nil
]

{ #category : 'configuration' }
StSpotterSource >> maxResults [

	^ self class defaultItemsLimit
]

{ #category : 'accessing' }
StSpotterSource >> order [

	^ self class order
]

{ #category : 'spotter-api' }
StSpotterSource >> resultSetFor: aQuery [
	"Answer the results of aQuery, found when they are asked for. The search keeps them: I hold nothing about a search.
	They understand the messages of CoBinnedResultSet used by StSpotterSearch: first:, hasMoreElements."

	^ StIteratorResultSet on: (self iteratorFor: aQuery)
]

{ #category : 'configuration' }
StSpotterSource >> showForEmptyQuery [

	^ false
]

{ #category : 'accessing' }
StSpotterSource >> title [

	^ self class title
]
