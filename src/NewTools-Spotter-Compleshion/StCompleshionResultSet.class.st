"
I am the result set for names in Spotter and Pulse, with the bins of the code completion: the names beginning with the text, sorted, then the abbreviations, then the typos.

## Examples

```
StCompleshionResultSet instanceOnMistypedDegree
```

## Design Rationale

- I choose the bins of Spotter in `addDefaultBins`, as `CoBinnedResultSet` chooses the ones of the editor. Spotter and Pulse have their own settings for abbreviations and typos (`StCompleshionResultSet class>>abbreviationsEnabled:` and `typosEnabled:`, on by default): one may want them here and not while writing code. Changing one applies to the next search.

## Usage

`StCompleshionResultSetBuilder` creates me. See `StSpotterResultSet` for the rest.
"
Class {
	#name : 'StCompleshionResultSet',
	#superclass : 'StSpotterResultSet',
	#classInstVars : [
		'abbreviationsEnabled',
		'typosEnabled'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'settings' }
StCompleshionResultSet class >> abbreviationsEnabled [

	^ abbreviationsEnabled ifNil: [ true ]
]

{ #category : 'settings' }
StCompleshionResultSet class >> abbreviationsEnabled: aBoolean [

	abbreviationsEnabled := aBoolean
]

{ #category : 'settings' }
StCompleshionResultSet class >> settingsOn: aBuilder [

	<systemsettings>
	(aBuilder setting: #abbreviationsEnabled)
		parentName: #spotter;
		target: self;
		defaultValue: true;
		label: 'Find abbreviations';
		description:
			'In Spotter and Pulse, also find the names containing the letters of the text in order, such as SpPresenterBuilder for SPB. The code completion has its own setting.'.
	(aBuilder setting: #typosEnabled)
		parentName: #spotter;
		target: self;
		defaultValue: true;
		label: 'Find names despite typos';
		description: 'In Spotter and Pulse, also find the names close to the text, such as OrderedCollection for OrderdCollection.'
]

{ #category : 'settings' }
StCompleshionResultSet class >> typosEnabled [

	^ typosEnabled ifNil: [ true ]
]

{ #category : 'settings' }
StCompleshionResultSet class >> typosEnabled: aBoolean [

	typosEnabled := aBoolean
]

{ #category : 'initialization' }
StCompleshionResultSet >> addDefaultBins [

	bins
		add: StAlphabeticalBin new;
		add: (CoSubsequenceBin new
			 enabled: self class abbreviationsEnabled;
			 yourself);
		add: (CoToleranceBin new
			 enabled: self class typosEnabled;
			 yourself)
]
