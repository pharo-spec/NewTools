"
I am what the user typed in Spotter or Pulse: the text to search (`searchingText`) and the categories selected with # (`categoriesSelected`). `#pack Kernel` searches `Kernel` in the category `pack`.

## Examples

```
StQuery instanceOnKernelPackages
```

## Design Rationale

- The text is parsed only here, so that the windows and the sources agree on what is a category.
- I only describe the search. The sources run it and give the results to the window.

## Usage

1. `StSpotterContext>>query` creates me from the typed text, once for each search.
2. All the sources of the search share me. `StSpotterSearch` asks them whether I concern them (`isRelevantForQuery:`).
3. A category shortcut asks me for another query (`toggling:`), whose `textInSearchBar` becomes the typed text.

I never change: another text is another query.
"
Class {
	#name : 'StQuery',
	#superclass : 'Object',
	#instVars : [
		'query',
		'modifiers'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instance creation' }
StQuery class >> from: aString [
	"The words beginning with # select categories, the others are the text to search. In Point >> #x, #x is the name of a method, not a category."

	| words categories |
	words := aString asString substrings.
	categories := ((aString asString copyWithout: Character space) includesSubstring: '>>#')
		              ifTrue: [ #(  ) ]
		              ifFalse: [ words select: [ :each | each beginsWith: '#' ] ].
	^ self
		  text: (' ' join: (words reject: [ :each | categories includes: each ]))
		  categories: (categories collect: [ :each | each allButFirst asSymbol ])
]

{ #category : 'instances' }
StQuery class >> instanceOnKernelPackages [

	<sampleInstance>
	^ self from: '#pack Kernel'
]

{ #category : 'instance creation' }
StQuery class >> text: aString categories: aCollection [

	^ self new
		  setText: aString categories: aCollection;
		  yourself
]

{ #category : 'accessing' }
StQuery >> categoriesSelected [

	^ modifiers
]

{ #category : 'testing' }
StQuery >> hasAnyCategory [

	^ self categoriesSelected isNotEmpty
]

{ #category : 'testing' }
StQuery >> hasCategoryMatching: aSymbol [

	^ self categoriesSelected anySatisfy: [ :each | each asLowercase beginsWith: aSymbol ]
]

{ #category : 'initialization' }
StQuery >> initialize [

	super initialize.
	modifiers := #(  ).
	query := ''
]

{ #category : 'testing' }
StQuery >> isSearchEmpty [

	^ query isEmpty
]

{ #category : 'accessing' }
StQuery >> searchingText [
	
	^ query
]

{ #category : 'testing' }
StQuery >> selectsCategory: aName [
	"A category is selected by its first letters: #pack for Packages."

	^ modifiers anySatisfy: [ :each | aName asLowercase beginsWith: each asLowercase ]
]

{ #category : 'initialization' }
StQuery >> setText: aString categories: aCollection [

	query := aString.
	modifiers := aCollection asArray
]

{ #category : 'accessing' }
StQuery >> textInSearchBar [

	^ String streamContents: [ :stream | 
		modifiers do: [ :each | stream print:each; space ].
		stream nextPutAll: query ]
]

{ #category : 'converting' }
StQuery >> toggling: aCategory [
	"Answer a query with the same text, with aCategory selected if it is not, not selected if it is."

	| categories |
	categories := (modifiers includes: aCategory)
		              ifTrue: [ modifiers copyWithout: aCategory ]
		              ifFalse: [ modifiers asArray copyWith: aCategory ].
	^ self class text: query categories: categories
]
