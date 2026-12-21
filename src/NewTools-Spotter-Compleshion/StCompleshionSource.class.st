"
I am the main Spotter source: I search classes, packages and implementors with the code completion engine, which also finds abbreviations and typos. Each one can be turned off in the Spotter settings (see `StCompleshionResultSet`). The query can select some of these categories (`#Classes`, `#Packages`, `#Implementors`).

## Examples

```
StCompleshionSource instanceDefault
```

## Design Rationale

- One source ranks the three categories together; Spotter then shows each one under its own header, and Pulse in a single list.

## Usage

`StSpotterModel>>defaultSources` creates me for Spotter, when I am enabled in the settings, and `StPulseSearchContext>>newSources` for Pulse. See `StSpotterSource` for the rest.
"
Class {
	#name : 'StCompleshionSource',
	#superclass : 'StSpotterSource',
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

{ #category : 'accessing' }
StCompleshionSource >> categories [

	^ {
		  self classesTag.
		  self implementorsTag.
		  self packagesTag }
]

{ #category : 'accessing - categories' }
StCompleshionSource >> classesTag [

	^ #Classes
]

{ #category : 'configuration' }
StCompleshionSource >> defaultMaxResults [
	"A page of the code completion."

	^ 20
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

{ #category : 'key-bindings' }
StCompleshionSource >> installKeymappingsOn: aPresenter onExecution: aBlock [
	"The shortcuts must answer to actionModifier, which depends on the platform."

	{
		($b -> self classesTag).
		($m -> self implementorsTag).
		($p -> self packagesTag) } do: [ :each |
			aPresenter addShortcutWith: [ :action |
				action
					shortcutKey: each key actionModifier;
					action: [ aBlock value: each value ] ] ]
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

{ #category : 'accessing - categories' }
StCompleshionSource >> packagesTag [

	^ #Packages
]

{ #category : 'spotter-api' }
StCompleshionSource >> resultSetFor: aQuery [

	| isSearched |
	isSearched := [ :category | aQuery hasAnyCategory not or: [ aQuery selectsCategory: category ] ].
	^ StCompleshionResultSetBuilder new
		  text: aQuery searchingText;
		  withClasses: (isSearched value: self classesTag);
		  withImplementors: (isSearched value: self implementorsTag);
		  withPackages: (isSearched value: self packagesTag);
		  build
]
