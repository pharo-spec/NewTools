"
I represent a row of the list of `EpLogBrowserPresenter`. My model is an `EpEntryItem`.

From left to right, I show the faded icons of the entries that triggered mine, the icon of my entry, the labels that describe its event (see `EpLabelVisitor`), its time and its comment.

## Life cycle

1. The list view of `EpLogBrowserPresenter` creates me to display a row.
2. `EpLogBrowserPresenter>>#bindRow:to:` gives me my model, or an error to show if the log does not have the entry.
3. When I receive a model, I replace my whole layout, because the number of icons and labels depends on the entry.

## Variables

### Instance variables

- **model** (`EpEntryItem`): the log entry to display.
"
Class {
	#name : 'EpEntryRowPresenter',
	#superclass : 'SpPresenter',
	#traits : 'SpTModel',
	#classTraits : 'SpTModel classTrait',
	#category : 'NewTools-Epicea-UI-Log',
	#package : 'NewTools-Epicea',
	#tag : 'UI-Log'
}

{ #category : 'private' }
EpEntryRowPresenter >> commentPresenters [

	^ self model oldComment trim ifEmpty: [ #(  ) ] ifNotEmpty: [ :aString |
		  { (self newLabel
			   label: aString;
			   addStyle: 'epiceaComment';
			   yourself) } ]
]

{ #category : 'private' }
EpEntryRowPresenter >> contentPresenters [

	^ OrderedCollection new
		  addAll: self triggerIconPresenters;
		  add: (self newImage
			   image: (self iconNamed: self model iconName);
			   yourself);
		  addAll: self eventPresenters;
		  add: self newLabel;
		  addAll: self timePresenters;
		  addAll: self commentPresenters;
		  yourself
]

{ #category : 'layout' }
EpEntryRowPresenter >> defaultLayout [

	^ SpBoxLayout newLeftToRight
		  spacing: 2;
		  borderWidth: 2;
		  vAlignCenter;
		  yourself
]

{ #category : 'private' }
EpEntryRowPresenter >> eventPresenters [

	^ self model eventAccept: (EpLabelVisitor new
		   rowPresenter: self;
		   yourself)
]

{ #category : 'private' }
EpEntryRowPresenter >> fadedIcon: aForm [
	"I halve the opacity of the icon and lighten it, else a thin icon is hard to see on a dark background."

	^ (aForm asFormOfDepth: 32) collectColors: [ :color |
		  | fadedAlpha |
		  fadedAlpha := color alpha / 2.
		  (color mixed: fadedAlpha with: Color white) alpha: fadedAlpha ]
]

{ #category : 'api' }
EpEntryRowPresenter >> showError: anError [

	self layout: (self defaultLayout
			 add: (self newLabel
					  label: anError asString;
					  yourself);
			 yourself)
]

{ #category : 'private' }
EpEntryRowPresenter >> timePresenters [

	^ self model timeString ifEmpty: [ #(  ) ] ifNotEmpty: [ :aString |
		  { (self newLabel
			   label: aString;
			   addStyle: 'dim';
			   yourself) } ]
]

{ #category : 'private' }
EpEntryRowPresenter >> triggerIconPresenters [

	^ self model triggerItems collect: [ :item |
		  self newImage
			  image: (self fadedIcon: (self iconNamed: item iconName));
			  yourself ]
]

{ #category : 'initialization' }
EpEntryRowPresenter >> updatePresenter [

	| rowLayout |
	self model ifNil: [ ^ self ].

	rowLayout := self defaultLayout.
	self contentPresenters do: [ :presenter | rowLayout add: presenter expand: false ].
	self layout: rowLayout
]
