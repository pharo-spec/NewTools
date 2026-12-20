"
I am the results of one source for one query, found when they are asked for. I am a `CoBinnedResultSet`, read with its messages: `first:`, `hasMoreElements`, `fetchAll`, `results`.

I add two things for Spotter: another result set can follow me (`following:`), and one of my results can have several Spotter entries, or none (`entriesFor:`).

## Examples

```
StSpotterResultSet instanceOnThreeNames
```

## Design Rationale

- I have one bin, which accepts what my filter accepts: the order is the one of my fetcher. `StCompleshionResultSet` has the bins that rank names.
- My choice of bins is not the one of the code editor: it can differ without changing the completion.
- What is expensive to find comes in a following result set, which is read only when I have no more results.
- The entries are made when they are shown: finding the implementors of every selector found would be too slow.

## Usage

1. `StSpotterSource>>resultSetFor:` creates me.
2. A `StSourceResults` keeps me, asks me for results, and goes on with the one that follows me.

I am mutable and belong to one search. Only one process can read me: the fetchers are generators.
"
Class {
	#name : 'StSpotterResultSet',
	#superclass : 'CoBinnedResultSet',
	#instVars : [
		'following',
		'converter'
	],
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'instances' }
StSpotterResultSet class >> instanceOnThreeNames [

	<sampleInstance>
	^ self on: #( 'Bag' 'Set' 'Array' ) matching: 'a'
]

{ #category : 'instance creation' }
StSpotterResultSet class >> on: aCollection [
	"All the elements of aCollection are results."

	^ self on: aCollection matching: ''
]

{ #category : 'instance creation' }
StSpotterResultSet class >> on: aCollection matching: aString [
	"The results are the elements of aCollection displayed with aString somewhere, in the same order."

	^ (self fetcher: (CoCollectionFetcher onCollection: aCollection))
		  filter: (StTextFilter text: aString);
		  yourself
]

{ #category : 'initialization' }
StSpotterResultSet >> addDefaultBins [
	"One bin: my filter alone decides, and the order is the one of my fetcher."

	bins add: CoBeginsWithBin new
]

{ #category : 'accessing' }
StSpotterResultSet >> converter: aConverter [
	"aConverter understands entriesFor:."

	converter := aConverter
]

{ #category : 'accessing' }
StSpotterResultSet >> entriesFor: aResult [
	"The Spotter entries to show for one of my results. Without converter, my results are already Spotter entries."

	^ converter ifNil: [ { aResult } ] ifNotNil: [ converter entriesFor: aResult ]
]

{ #category : 'fetching' }
StSpotterResultSet >> fetchNext: anInteger [
	"Read until anInteger more results are found, whatever their bins. Unlike fetch:, which stops when the bins of approximate matches are full, I can always go on; unlike fetchAll, I read only what a page needs."

	| count |
	count := 0.
	[ count < anInteger and: [ self hasMoreElements ] ] whileTrue: [
		fetcher next ifNotNil: [ :each | (self addToBin: each) ifTrue: [ count := count + 1 ] ] ]
]

{ #category : 'accessing' }
StSpotterResultSet >> following [
	"The result set to read after me, or nil."

	^ following
]

{ #category : 'accessing' }
StSpotterResultSet >> following: aResultSet [

	following := aResultSet
]
