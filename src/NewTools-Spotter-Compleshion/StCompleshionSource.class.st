"
I am the main Spotter source: I search classes, packages and implementors with the code completion engine, which also finds typos, and abbreviations when they are enabled in the Code Completion settings. The query can select some of these categories (`#Classes`, `#Packages`, `#Implementors`).

## Examples

```
StCompleshionSource instanceDefault
```

## Design Rationale

- One source ranks the three categories together; Spotter then shows each one under its own header, and Pulse in a single list.

## Usage

`StSpotterModel>>defaultSources` creates me for Spotter, when I am enabled in the settings, and `StPulseSearchContext>>newSources` for Pulse. See `StSpotterSource` for the rest.

## Implementation Notes

- My source is built again when the selected categories change.
"
Class {
	#name : 'StCompleshionSource',
	#superclass : 'StSpotterSource',
	#instVars : [
		'categories'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'testing' }
StCompleshionSource class >> defaultEnabled [

	^ true
]

{ #category : 'instances' }
StCompleshionSource class >> instanceDefault [

	<sampleInstance>
	^ self new
]

{ #category : 'accessing' }
StCompleshionSource class >> order [

	^ 100
]

{ #category : 'accessing' }
StCompleshionSource class >> settingsDescription [

	^ 'The main source: it shows classes, packages and implementors, and also finds typos (OrderdCollection).'
]

{ #category : 'accessing' }
StCompleshionSource class >> settingsTitle [

	^ 'Classes, Implementors & Packages'
]

{ #category : 'accessing' }
StCompleshionSource class >> title [

	^ 'Results'
]

{ #category : 'filtering' }
StCompleshionSource >> addNextEntries [
	"The iterator resumes the search where it stopped. Without text nothing was searched: it still holds the previous search."

	self query isSearchEmpty ifTrue: [ ^ self ].
	self addResults: self filter nextEntries
]

{ #category : 'private' }
StCompleshionSource >> addResults: entries [

	entries do: [ :each | self addResult: each ].
	results addAll: entries.
	self filter atEnd ifTrue: [ self informAllResultAmount: results size ]
]

{ #category : 'testing' }
StCompleshionSource >> categoriesIncludes: aCategory [
	"Whether aCategory is searched: the query selects no category, or one that aCategory begins with (#c for #Classes)."

	^ self query hasAnyCategory not or: [ self query selectsCategory: aCategory ]
]

{ #category : 'accessing - categories' }
StCompleshionSource >> classesTag [

	^ #Classes
]

{ #category : 'private' }
StCompleshionSource >> configureFilter [
	"The source depends on the categories: build it again when they change."

	categories = self query categoriesSelected ifFalse: [
		categories := self query categoriesSelected.
		filter := nil ].
	super configureFilter
]

{ #category : 'filtering' }
StCompleshionSource >> executeSearch [
	"Give the first page at once: the window updates its list and its preview for each batch of results it receives."

	| entries |
	results := OrderedCollection new.
	self query isSearchEmpty ifTrue: [ ^ self ].
	self configureFilter.
	entries := self filter nextEntries.
	self isRunning ifTrue: [ self addResults: entries ]
]

{ #category : 'accessing' }
StCompleshionSource >> headerCategoryFor: aCandidate on: aSpotterPresenter [
	"Each category has its own header."

	^ aCandidate entry headerCategoryForUnifiedSource: aCandidate on: aSpotterPresenter
]

{ #category : 'accessing - categories' }
StCompleshionSource >> implementorsTag [

	^ #Implementors
]

{ #category : 'keymapping' }
StCompleshionSource >> installKeymappingsOn: aPresenter onExecution: aBlock [
	"The shortcuts must answer to actionModifier, which depends on the platform."

	{
		($b -> self classesTag).
		($m -> self implementorsTag).
		($p -> self packagesTag) } do: [ :each |
			aPresenter addShortcutWith: [ :action |
				action
					shortcutKey: each key actionModifier;
					action: [
						self toggleCategory: each value.
						aBlock cull: self ] ] ]
]

{ #category : 'testing' }
StCompleshionSource >> isRelevantForQuery: aQuery [
	"The categories of the query are handled by my source."

	^ true
]

{ #category : 'keymapping' }
StCompleshionSource >> keyBindingForClasses [

	^ $b meta
]

{ #category : 'keymapping' }
StCompleshionSource >> keyBindingForImplementors [

	^ $m meta
]

{ #category : 'keymapping' }
StCompleshionSource >> keyBindingForPackages [

	^ $p meta
]

{ #category : 'accessing' }
StCompleshionSource >> maxResults [

	^ StCompleshionIterator pageSize
]

{ #category : 'private' }
StCompleshionSource >> newTextFilteringIterator [

	^ StCompleshionIterator new
		  withClasses: (self categoriesIncludes: self classesTag);
		  withImplementors: (self categoriesIncludes: self implementorsTag);
		  withPackages: (self categoriesIncludes: self packagesTag);
		  yourself
]

{ #category : 'accessing - categories' }
StCompleshionSource >> packagesTag [

	^ #Packages
]
