"
I am the result set for names in Spotter and Pulse, with the bins of the code completion: the names beginning with the text, sorted, then the abbreviations, then the typos.

## Examples

```
StCompleshionResultSet instanceOnMistypedDegree
```

## Design Rationale

- I choose the bins of Spotter in `addDefaultBins`, as `CoBinnedResultSet` chooses the ones of the editor. The settings of these bins are still the ones of the editor.

## Usage

`StCompleshionResultSetBuilder` creates me. See `StSpotterResultSet` for the rest.
"
Class {
	#name : 'StCompleshionResultSet',
	#superclass : 'StSpotterResultSet',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'initialization' }
StCompleshionResultSet >> addDefaultBins [

	bins
		add: StAlphabeticalBin new;
		add: CoSubsequenceBin new;
		add: CoToleranceBin new
]
