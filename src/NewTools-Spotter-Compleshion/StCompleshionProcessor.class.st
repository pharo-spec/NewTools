"
I am the main Spotter processor: I search classes, packages and implementors with the code completion engine, which also finds typos, and abbreviations when they are enabled in the Code Completion settings. The query can select some of these categories (`#Classes`, `#Packages`, `#Implementors`).

## Examples

```
StCompleshionProcessor instanceDefault
```

## Design Rationale

- One source ranks the three categories together; Spotter then shows each one under its own header, and Pulse in a single list.

## Usage

`StSpotterModel>>defaultProcessors` creates me for Spotter, when I am enabled in the settings, and `StPulseModel>>candidatesFor:inContext:` for Pulse. See `StSpotterProcessor` for the rest.

## Implementation Notes

- My source is built again when the selected categories change.
"
Class {
	#name : 'StCompleshionProcessor',
	#superclass : 'StSpotterProcessor',
	#instVars : [
		'categories'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'testing' }
StCompleshionProcessor class >> defaultEnabled [

	^ true
]

{ #category : 'instances' }
StCompleshionProcessor class >> instanceDefault [

	<sampleInstance>
	^ self new
]

{ #category : 'accessing' }
StCompleshionProcessor class >> order [

	^ 100
]

{ #category : 'accessing' }
StCompleshionProcessor class >> settingsDescription [

	^ 'The main processor: it shows classes, packages and implementors, and also finds typos (OrderdCollection).'
]

{ #category : 'accessing' }
StCompleshionProcessor class >> settingsTitle [

	^ 'Classes, Implementors & Packages'
]

{ #category : 'accessing' }
StCompleshionProcessor class >> title [

	^ 'Results'
]

{ #category : 'filtering' }
StCompleshionProcessor >> addNextEntries [
	"The source resumes the search where it stopped."

	self addResults: self filter nextEntries
]

{ #category : 'private' }
StCompleshionProcessor >> addResults: entries [

	entries do: [ :each | self query addResult: each ].
	results addAll: entries.
	self filter atEnd ifTrue: [ self query informAllResultAmount: results size ]
]

{ #category : 'testing' }
StCompleshionProcessor >> categoriesIncludes: aCategory [
	"Whether aCategory is searched: the query selects no category, or one that aCategory begins with (#c for #Classes)."

	^ categories isEmptyOrNil or: [ categories anySatisfy: [ :each | aCategory asLowercase beginsWith: each asLowercase ] ]
]

{ #category : 'accessing - categories' }
StCompleshionProcessor >> classesTag [

	^ #Classes
]

{ #category : 'private' }
StCompleshionProcessor >> configureFilter [
	"The source depends on the categories: build it again when they change."

	categories = self query categoriesSelected ifFalse: [
		categories := self query categoriesSelected.
		filter := nil ].
	super configureFilter
]

{ #category : 'filtering' }
StCompleshionProcessor >> executeQuery [
	"Give the first page at once: the window updates its list and its preview for each batch of results it receives."

	| entries |
	results := OrderedCollection new.
	self query isSearchEmpty ifTrue: [ ^ self ].
	self configureFilter.
	entries := self filter nextEntries.
	self isRunning ifTrue: [ self addResults: entries ]
]

{ #category : 'accessing' }
StCompleshionProcessor >> headerCategoryFor: aLink on: aSpotterPresenter [
	"Each category has its own header."

	^ aLink value headerCategoryForUnifiedProcessor: aLink on: aSpotterPresenter
]

{ #category : 'accessing - categories' }
StCompleshionProcessor >> implementorsTag [

	^ #Implementors
]

{ #category : 'keymapping' }
StCompleshionProcessor >> installKeymappingsOn: aPresenter onExecution: aBlock [
	"The shortcuts must answer to actionModifier, which depends on the platform."

	{
		($b -> self classesTag).
		($m -> self implementorsTag).
		($p -> self packagesTag) } do: [ :each |
			aPresenter addShortcutWith: [ :action |
				action
					shortcutKey: each key actionModifier;
					action: [
						self query toggleFilter: each value.
						aBlock cull: self ] ] ]
]

{ #category : 'testing' }
StCompleshionProcessor >> isRelevantForQuery: aString [
	"The categories of the query are handled by my source."

	^ true
]

{ #category : 'keymapping' }
StCompleshionProcessor >> keyBindingForClasses [

	^ $b meta
]

{ #category : 'keymapping' }
StCompleshionProcessor >> keyBindingForImplementors [

	^ $m meta
]

{ #category : 'keymapping' }
StCompleshionProcessor >> keyBindingForPackages [

	^ $p meta
]

{ #category : 'accessing' }
StCompleshionProcessor >> maxResults [

	^ StCompleshionSource pageSize
]

{ #category : 'private' }
StCompleshionProcessor >> newTextFilteringSource [

	^ StCompleshionSource new
		  withClasses: (self categoriesIncludes: self classesTag);
		  withImplementors: (self categoriesIncludes: self implementorsTag);
		  withPackages: (self categoriesIncludes: self packagesTag);
		  yourself
]

{ #category : 'accessing - categories' }
StCompleshionProcessor >> packagesTag [

	^ #Packages
]
