Extension { #name : 'SequenceableCollection' }

{ #category : '*NewTools-SettingsBrowser' }
SequenceableCollection >> asSettingPresenter: aSettingDeclaration owner: aPresenter [

	^ (aPresenter instantiate: StSettingTextPresenterItem on: aSettingDeclaration)
		  value: (Character space join: (self collect: #asString));
		  yourself
]
