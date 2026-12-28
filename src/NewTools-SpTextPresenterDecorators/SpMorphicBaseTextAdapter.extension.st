Extension { #name : 'SpMorphicBaseTextAdapter' }

{ #category : '*NewTools-SpTextPresenterDecorators' }
SpMorphicBaseTextAdapter >> addTextSegmentDecoration: aDecorationSegment [

	self widgetDo: [ :w |
		| morph |
		morph := (self newSegmentMorphFor: aDecorationSegment)
			color: aDecorationSegment highlightColor;
			underlineColor: aDecorationSegment underlineColor;
			icon: aDecorationSegment icon;
			iconBlock: aDecorationSegment iconBlock;
			label: aDecorationSegment title;
			yourself.
		w addSegment: morph.
		w withTextSegmentIcons ]
]

{ #category : '*NewTools-SpTextPresenterDecorators' }
SpMorphicBaseTextAdapter >> newSegmentMorphFor: aDecorationSegment [

	aDecorationSegment isClickable ifFalse: [ ^ RubUnderlinedSegmentMorph from: aDecorationSegment start to: aDecorationSegment stop ].
	^ (SpClickableTextSegmentMorph from: aDecorationSegment start to: aDecorationSegment stop)
		  commandClickBlock: aDecorationSegment commandClickBlock;
		  yourself
]

{ #category : '*NewTools-SpTextPresenterDecorators' }
SpMorphicBaseTextAdapter >> removeAllTextSegmentDecorations [
	
	self widgetDo: [ :w | 
		w segments copy do: [ :each |
			w textArea
				removeSegment: each;
				removeMorph: each ] ]
]
