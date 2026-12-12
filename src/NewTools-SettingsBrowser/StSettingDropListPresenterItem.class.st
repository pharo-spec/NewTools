Class {
	#name : 'StSettingDropListPresenterItem',
	#superclass : 'StSettingPresenterItem',
	#category : 'NewTools-SettingsBrowser-Widgets',
	#package : 'NewTools-SettingsBrowser',
	#tag : 'Widgets'
}

{ #category : 'initialization' }
StSettingDropListPresenterItem >> initializePresenters [

	setterPresenter := self newDropList
		items: ((self model respondsTo: #domainValues)
			ifTrue: [ self model domainValues ]
			ifFalse: [ #() ]);
		display: [ :item | item asString ];
		selectIndex: ((self model respondsTo: #index)
			ifTrue: [ self model index ]
			ifFalse: [ 0 ]);
		whenSelectedItemChangedDo: [ :item | self updateSetting: item ];
		yourself.

	super initializePresenters
]

{ #category : 'accessing' }
StSettingDropListPresenterItem >> settingStyle [

	^ 'itemDropList'
]

{ #category : 'initialization' }
StSettingDropListPresenterItem >> updateSetting: aSettingItem [
	"Private - Callback for updating aSettingDeclaration with the new receiver's selected item"

	aSettingItem beCurrentValue
]

{ #category : 'accessing' }
StSettingDropListPresenterItem >> value: anObject [

	setterPresenter items: anObject
]