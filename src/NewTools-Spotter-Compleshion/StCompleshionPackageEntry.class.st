"
I am a completion entry for the name of a package, a kind of name the code completion does not propose. I let packages be ranked together with classes and selectors.

## Examples

```
StCompleshionPackageEntry instanceOnKernel
```

## Usage

`StCompleshionNamesFetcher` and `StCompleshionResultSetBuilder` create me without AST node; `spotterEntriesIn:` turns me into a `StPackageEntry`.
"
Class {
	#name : 'StCompleshionPackageEntry',
	#superclass : 'CoEntry',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'instances' }
StCompleshionPackageEntry class >> instanceOnKernel [

	<sampleInstance>
	^ self contents: 'Kernel' node: nil
]

{ #category : 'converting' }
StCompleshionPackageEntry >> spotterEntriesIn: aSource [

	^ (self class packageOrganizer packageNamed: contents ifAbsent: [ nil ])
		  ifNil: [ #(  ) ]
		  ifNotNil: [ :package | { (StPackageEntry on: package) } ]
]
