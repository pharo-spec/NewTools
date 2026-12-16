"
I rank names for Spotter with the bins of the code completion: acronyms, names beginning with the text, close typos, abbreviations, names containing its words, then other typos.

## Examples

```
StCompleshionResultSet instanceOnMistypedCollection
```

## Design Rationale

- I have my own bins because the ones of the editor depend on its settings (case, abbreviations), which must not change what Spotter finds.

## Usage

`StCompleshionSource>>rankedCandidates` creates me for one query, fetches everything and forgets me. See `CoBinnedResultSet` for the rest.
"
Class {
	#name : 'StCompleshionResultSet',
	#superclass : 'CoBinnedResultSet',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'accessing' }
StCompleshionResultSet class >> closeTypoDistance [
	"One wrong letter in six typed ones: closer names come before the abbreviations."

	^ 1 / 6
]

{ #category : 'instances' }
StCompleshionResultSet class >> instanceOnMistypedCollection [

	<sampleInstance>
	| names |
	names := #( 'OrderedCollection' 'OrderedDictionary' 'offColor' 'OrderedCollectionTest' ).
	^ (self fetcher: (CoCollectionFetcher onCollection: (names collect: [ :each | CoEntry contents: each node: nil ])))
		  filter: (CoCaseInsensitiveBeginsWithFilter filterString: 'OrderdCol');
		  yourself
]

{ #category : 'initialization' }
StCompleshionResultSet >> addDefaultBins [
	"Capitals are first an acronym (OC is OrderedCollection, then come the names beginning with OC).
	Close typos come before abbreviations (SpPresenty is SpPresenter, not SpTextInputFieldPresenterStyleTest), the other ones after them (OrdCol is OrderedCollection, not offColor). The names only containing the text or its words come before these loose typos."

	bins
		add: StCompleshionAcronymBin new;
		add: StCompleshionPrefixBin new;
		add: (StCompleshionTypoBin new
			 farthestDistance: self class closeTypoDistance;
			 yourself);
		add: StCompleshionAbbreviationBin new;
		add: StCompleshionWordsBin new;
		add: StCompleshionTypoBin new
]
