"
I fetch the completion entries of the names accepted by one filter, in alphabetical order.

## Examples

```
StCompleshionNamesFetcher instanceOnCollectionNames
```

## Design Rationale

- The names come from a block, evaluated when my first entry is asked for: in a `CoFetcherSequence`, I cost nothing while the fetchers before me are enough to fill the page.

## Usage

1. `StCompleshionSource` creates me, one for each kind of name and each filter, and puts me in a `CoFetcherSequence`.
2. The sequence reads me when the previous fetchers are exhausted.

## Implementation Notes

- My names have no order, so I read and filter all of them before answering the first entry. I am lazy between fetchers, not inside one.
"
Class {
	#name : 'StCompleshionNamesFetcher',
	#superclass : 'CoFetcher',
	#instVars : [
		'namesBlock',
		'entryClass'
	],
	#category : 'NewTools-Spotter-Compleshion-Fetchers',
	#package : 'NewTools-Spotter-Compleshion',
	#tag : 'Fetchers'
}

{ #category : 'instances' }
StCompleshionNamesFetcher class >> instanceOnCollectionNames [

	<sampleInstance>
	^ self
		  names: [ #( 'OrderedCollection' 'OrderedDictionary' 'Bag' ) ]
		  entryClass: CoGlobalEntry
		  filter: (StCompleshionWordsFilter filterString: 'Ordered')
]

{ #category : 'instance creation' }
StCompleshionNamesFetcher class >> names: aBlock entryClass: aClass filter: aFilter [
	"aBlock answers the names; it is evaluated only when my first entry is asked for."

	^ self new
		  namesBlock: aBlock;
		  entryClass: aClass;
		  filter: aFilter;
		  yourself
]

{ #category : 'enumerating' }
StCompleshionNamesFetcher >> entriesDo: aBlock [

	namesBlock value do: [ :each | aBlock value: (entryClass contents: each node: nil) ]
]

{ #category : 'accessing' }
StCompleshionNamesFetcher >> entryClass: aClass [

	entryClass := aClass
]

{ #category : 'enumerating' }
StCompleshionNamesFetcher >> filteredEntriesDo: aBlock [
	"The names are in no order: sort the accepted ones, so that the shortest of the names beginning alike comes first."

	| accepted |
	accepted := OrderedCollection new.
	self entriesDo: [ :entry | (self acceptsEntry: entry) ifTrue: [ accepted add: entry ] ].
	(accepted asArray sort: [ :a :b | a contents <= b contents ]) do: aBlock
]

{ #category : 'accessing' }
StCompleshionNamesFetcher >> namesBlock: aBlock [

	namesBlock := aBlock
]
