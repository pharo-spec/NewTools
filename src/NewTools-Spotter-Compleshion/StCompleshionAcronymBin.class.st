"
I hold the names abbreviated by a token in capitals: `OC` for `OrderedCollection`, `SPB` for `SpPresenterBuilder`. Each capital must start a word of the name, and each word must have its capital.

## Examples

```
StCompleshionAcronymBin instanceOnCapitals
```

## Design Rationale

- I come before the names beginning with the token: 274 globals begin with `OC`, and would hide `OrderedCollection`.

## Usage

`StCompleshionResultSet>>addDefaultBins` creates me. See `CoResultBin` for the rest.
"
Class {
	#name : 'StCompleshionAcronymBin',
	#superclass : 'StCompleshionAbbreviationBin',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'instances' }
StCompleshionAcronymBin class >> instanceOnCapitals [

	<sampleInstance>
	| bin filter |
	bin := self new.
	filter := CoCaseInsensitiveBeginsWithFilter filterString: 'OC'.
	#( 'OrderedCollection' 'OpalCompiler' ) do: [ :each | bin add: (CoEntry contents: each node: nil) for: filter ].
	^ bin
]

{ #category : 'private' }
StCompleshionAcronymBin >> scoreOf: anEntry for: aFilter [
	"Each capital must start a word and no word is left out, otherwise loose acronyms fill the first page: SPB is SpPresenterBuilder, not StPathBreadcrumbPresenter. Selectors such as onCancel are left out by their first letter. The shortest names come first, and a name that is the token itself (STON) before all the others."

	| token name |
	token := aFilter completionString.
	(token size < self class minimumTokenSize or: [ (token allSatisfy: [ :each | each isUppercase ]) not ]) ifTrue: [ ^ nil ].
	name := anEntry contents asString.
	name = token ifTrue: [ ^ 0 ].
	(name beginsWith: (token first: 1)) ifFalse: [ ^ nil ].
	((self class is: token wordStartsOf: name) and: [ (self wordCountOf: name) = token size ]) ifFalse: [ ^ nil ].
	^ name size negated
]

{ #category : 'private' }
StCompleshionAcronymBin >> wordCountOf: aName [

	^ (1 to: aName size) count: [ :index | self class isWordStartAt: index in: aName ]
]
