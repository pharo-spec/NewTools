"
I hold the abbreviations, such as `SPB` for `SpPresenterBuilder`. I differ from `CoSubsequenceBin` only in that I am always active: the *Abbreviation matching* setting belongs to the code editor and does not apply to Spotter.

## Examples

```
StCompleshionAbbreviationBin instanceOnMistypedDegree
```

## Usage

`StCompleshionResultSet>>addDefaultBins` creates me. See `CoSubsequenceBin` for the scores.
"
Class {
	#name : 'StCompleshionAbbreviationBin',
	#superclass : 'CoSubsequenceBin',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'testing' }
StCompleshionAbbreviationBin class >> abbreviationMatchingEnabled [
	"Spotter always matches abbreviations, whatever the setting of the code editor."

	^ true
]
