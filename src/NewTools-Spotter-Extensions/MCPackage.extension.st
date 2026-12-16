Extension { #name : 'MCPackage' }

{ #category : '*NewTools-Spotter-Extensions' }
MCPackage >> spotterForPackageFor: aStep [
	<stSpotterOrder: 2>

	aStep listProcessor
		title: 'Packages';
		allCandidates: [ { self systemPackage } ];
		itemName: [ :package | package name ];
		itemIconName: [ :item | #package ];
		filter: StFilterSubstring
]

{ #category : '*NewTools-Spotter-Extensions' }
MCPackage >> spotterMonticelloWorkingCopyFor: aStep [
	<stSpotterOrder: 1>

	aStep listProcessor
		title: 'Monticello Working Copy';
		allCandidates: [ { self workingCopy } ];
		itemIconName: [ :item | #versionControl ];
		filter: StFilterSubstring
]
