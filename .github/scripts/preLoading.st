"Pulse moved to NewTools-Spotter. The image of the CI still has the old packages, and the old methods of the moved classes would stay after loading. Remove this script once the Pharo image has the new packages."
(Smalltalk tools hasToolNamed: #pulse) ifTrue: [ Smalltalk tools unregisterToolWithRole: #pulse ].
#( 'NewTools-Pulse-Tests' 'NewTools-Pulse' ) do: [ :name |
	PackageOrganizer default packageNamed: name ifPresent: [ :package | package removeFromSystem ] ].

"The window initialization methods of SpPresenter moved to Spec2-Core. In the image of the CI they still belong to NewTools-Window-Profiles, and loading the new version would remove them. Give them back to Spec2-Core. This marks NewTools-Window-Profiles as modified, and the load fails on a modified package, so mark it as not modified. Remove this step once the Pharo image has the new packages."
#( 'hasInitialPosition' 'initialPosition' 'initializeWindow:' 'position' 'position:' ) do: [ :name |
	(SpPresenter >> name asSymbol) protocol: 'initialization' ].
(PackageOrganizer default packageNamed: 'NewTools-Window-Profiles') mcWorkingCopy modified: false
