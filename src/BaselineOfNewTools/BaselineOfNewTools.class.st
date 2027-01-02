Class {
	#name : 'BaselineOfNewTools',
	#superclass : 'BaselineOf',
	#instVars : [
		'initializersEnabled'
	],
	#category : 'BaselineOfNewTools',
	#package : 'BaselineOfNewTools'
}

{ #category : 'baselines' }
BaselineOfNewTools >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec preLoadDoIt: #preload:package:.
			spec postLoadDoIt: #postload:package:.

			spec
				baseline: 'Compiler' with: [ spec loads: #( 'UI' ) ];
				baseline: 'EpiceaCore' with: [
						spec
							className: #BaselineOfEpicea;
							loads: #( 'Epicea' 'Hiedra' ) ];
				baseline: 'EpiceaTests' with: [
						spec
							className: #BaselineOfEpicea;
							loads: #( 'Epicea-Tests' ) ];
				baseline: 'Compression' with: [ spec loads: #( 'Core' ) ];
				baseline: 'FileSystem' with: [ spec loads: #( 'Core' ) ];
				baseline: 'UnifiedFFI' with: [ spec loads: #( 'default' ) ];
				baseline: 'FreeType';
				baseline: 'Settings' with: [ spec loads: #( 'default' ) ];
				baseline: 'Debugging' with: [ spec loads: #( 'Core' 'Utils' ) ];
				baseline: 'DebuggingTests' with: [
						spec
							className: #BaselineOfDebugging;
							loads: #( 'Tests' ) ];
				baseline: 'DebugPoints' with: [ spec loads: #( 'Tools' ) ];
				baseline: 'Fuel' with: [ spec loads: #( 'Core' ) ];
				baseline: 'HeuristicCompletion' with: [ spec loads: #( 'Core' ) ];
				baseline: 'Monticello' with: [ spec loads: #( 'Core' ) ];
				baseline: 'Manifest' with: [ spec loads: #( 'Core' ) ];
				baseline: 'Fonts';
				baseline: 'Beacon' with: [ spec loads: #( 'Core' ) ];
				baseline: 'TaskIt' with: [ spec loads: #( 'TaskIt' ) ];
				baseline: 'Reflectivity';
				baseline: 'ZincHTTP' with: [ spec loads: #( 'Core' ) ].

			self spec2: spec.
			self sindarin: spec.
			self roassal: spec.
			self chest: spec.
			self graphAlgorithms: spec.
			self scopes: spec.

			spec
				package: 'NewTools-Core' with: [ spec requires: #( 'Spec2' ) ];
				package: 'NewTools-Core-Tests' with: [ spec requires: #( 'NewTools-Core' 'Spec2Tests' ) ];
				package: 'NewTools-Morphic' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-Gtk';
				"Basic tools (inherited from Spec)"package: 'NewTools-Refactoring-Commands' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-Refactoring-Commands-Tests' with: [ spec requires: #( 'NewTools-Refactoring-Commands' ) ];
				package: 'NewTools-MethodBrowsers'
				with: [ spec requires: #( 'NewTools-Core' 'NewTools-Refactoring-Commands' 'Scopes' ) ];
				package: 'NewTools-MethodBrowsers-Tests' with: [ spec requires: #( 'NewTools-MethodBrowsers' ) ];
				"inspector"package: 'NewTools-Inspector' with: [
						spec
							requires: #( 'NewTools-Core' 'Fonts' 'TaskIt' );
							includes: #( 'NewTools-Inspector-Extensions' ) ];
				package: 'NewTools-Inspector-Extensions' with: [ spec requires: #( 'NewTools-Inspector' 'Compiler' 'Fonts' 'Reflectivity' 'ZincHTTP' ) ];
				package: 'NewTools-Inspector-Tests' with: [ spec requires: #( 'NewTools-Inspector' 'Spec2Tests' ) ];
				"debugger"package: 'NewTools-Debugger' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Inspector' 'NewTools-Morphic' 'NewTools-Debugger-Commands' 'NewTools-Debugger-Extensions' 'Compiler' 'DebugPoints' 'Debugging' ) ];
				package: 'NewTools-Debugger-Commands' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Debugger-Extensions' ) ];
				package: 'NewTools-Debugger-Extensions' with: [ spec requires: #( 'Debugging' 'Spec2' ) ];
				package: 'NewTools-Debugger-Morphic' with: [ spec requires: #( 'NewTools-Debugger' ) ];
				package: 'NewTools-Debugger-Tests' with: [ spec requires: #( 'NewTools-Debugger' 'NewTools-Debugger-Morphic' 'DebuggingTests' 'Spec2Tests' ) ];
				"playground"package: 'NewTools-Playground' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Inspector' 'EpiceaCore' 'ZincHTTP' ) ];
				package: 'NewTools-Playground-Tests' with: [ spec requires: #( 'NewTools-Playground' 'Spec2Tests' ) ];
				"profStef"package: 'ProfStef-Core' with: [ spec requires: #( 'NewTools-Playground' ) ];
				package: 'ProfStef-Tests' with: [ spec requires: #( 'ProfStef-Core' 'Spec2Tests' ) ];
				"closed windows"package: 'NewTools-WindowManager' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-WindowManager-Tests' with: [ spec requires: #( 'NewTools-WindowManager' 'Spec2Tests' ) ];
				"browser"package: 'NewTools-SystemBrowser' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Inspector' ) ];
				"system reporter"package: 'NewTools-SystemReporter' with: [ spec requires: #( 'NewTools-Core' 'Fonts' ) ];
				"spotter"package: 'NewTools-Spotter-Processors' with: [ spec requires: #( 'NewTools-Core' 'HeuristicCompletion' ) ];
				package: 'NewTools-Spotter' with: [ spec requires: #( 'NewTools-Morphic' 'NewTools-Spotter-Processors' 'NewTools-Spotter-Compleshion' 'TaskIt' ) ];
				package: 'NewTools-Spotter-Extensions' with: [ spec requires: #( 'NewTools-Spotter' 'FileSystem' 'Monticello' ) ];
				package: 'NewTools-Spotter-Processors-Tests' with: [ spec requires: #( 'NewTools-Spotter' 'Spec2Tests' ) ];
				package: 'NewTools-Spotter-Tests' with: [ spec requires: #( 'NewTools-Spotter' 'Spec2Tests' ) ];
				"Uses HeuristicCompletion-Model, which is part of Pharo"package: 'NewTools-Spotter-Compleshion' with: [ spec requires: #( 'NewTools-Spotter-Processors' 'HeuristicCompletion' ) ];
				package: 'NewTools-Spotter-Compleshion-Tests' with: [ spec requires: #( 'NewTools-Spotter' 'NewTools-Spotter-Processors-Tests' ) ];
				package: 'NewTools-Morphic-Spotter' with: [ spec requires: #( 'NewTools-Morphic' 'Fonts' ) ];
				"file browser"package: 'NewTools-FileBrowser' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Inspector' 'Compression' 'FileSystem' 'UnifiedFFI' 'ZincHTTP' ) ];
				package: 'NewTools-FileBrowser-Morphic' with: [ spec requires: #( 'NewTools-FileBrowser' ) ];
				package: 'NewTools-FileBrowser-Tests' with: [ spec requires: #( 'NewTools-FileBrowser' 'NewTools-FileBrowser-Morphic' 'Spec2Tests' ) ];
				"dependency analyser"package: 'NewTools-DependencyAnalyser' with: [ spec requires: #( 'AIGraphAlgorithms' 'Fuel' ) ];
				package: 'NewTools-DependencyAnalyser-Tests'
				with: [ spec requires: #( 'NewTools-DependencyAnalyser' 'NewTools-DependencyAnalyser-Tests-Data' ) ];
				package: 'NewTools-DependencyAnalyser-Tests-Data';
				package: 'NewTools-DependencyAnalyser-UI' with: [ spec requires: #( 'NewTools-Core' 'NewTools-DependencyAnalyser' 'FileSystem' 'Fuel' 'Manifest' ) ];
				package: 'NewTools-DependencyAnalyser-UI-Tests' with: [ spec requires: #( 'NewTools-DependencyAnalyser-UI' 'Spec2Tests' ) ];
				"extras"package: 'HelpCenter' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-FlagBrowser' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-FlagBrowser-Tests' with: [ spec requires: #( 'NewTools-FlagBrowser' ) ];
				package: 'NewTools-FontChooser' with: [ spec requires: #( 'NewTools-Core' 'Fonts' 'FreeType' 'Settings' ) ];
				package: 'NewTools-FontChooser-Tests' with: [ spec requires: #( 'NewTools-FontChooser' 'Spec2Tests' ) ];
				"Debug points"package: 'NewTools-DebugPointsBrowser'
				with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-DebugPointsBrowser-Tests' with: [ spec requires: #( 'NewTools-DebugPointsBrowser' ) ];
				package: 'NewTools-ObjectCentricDebugPoints'
				with: [ spec requires: #( 'NewTools-DebugPointsBrowser' 'NewTools-Inspector' 'NewTools-Debugger' ) ];
				package: 'NewTools-ProjectLoader' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-ProjectLoader-Microdown';
				"Sindarin"package: 'NewTools-Sindarin-Commands' with: [ spec requires: #( 'NewTools-Debugger' ) ];
				package: 'NewTools-Sindarin-Commands-Tests' with: [ spec requires: #( 'NewTools-Sindarin-Commands' 'NewTools-Debugger-Tests' 'Sindarin' ) ];
				package: 'NewTools-Sindarin-Tools' with: [ spec requires: #( 'NewTools-Debugger' 'NewTools-Sindarin-Commands' 'Sindarin' ) ];
				"package: 'NewTools-Sindarin-ProcessInspector' with: [ spec requires: #('NewTools-Sindarin-Commands' 'Sindarin') ];""Debugger Selector"
				package: 'NewTools-DebuggerSelector';
				package: 'NewTools-DebuggerSelector-Tests' with: [ spec requires: #( 'NewTools-DebuggerSelector' ) ];
				"CritiqueBrowser"package: 'NewTools-CodeCritiques' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-CodeCritiques-Tests';
				"Window Profile"package: 'NewTools-Window-Profiles' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-Window-Profiles-Tests' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Window-Profiles' ) ];
				"Fuel"package: 'NewTools-Debugger-Fuel' with: [ spec requires: #( 'NewTools-Debugger' 'Fuel' ) ];
				package: 'NewTools-Debugger-Fuel-Tests' with: [ spec requires: #( 'NewTools-Debugger-Fuel' 'NewTools-Debugger-Tests' ) ];
				"Rewriter Tools"package: 'NewTools-RewriterTools-Backend';
				package: 'NewTools-RewriterTools' with: [ spec requires: #( 'NewTools-Core' 'NewTools-RewriterTools-Backend' ) ];
				package: 'NewTools-RewriterTools-Backend-Tests' with: [ spec requires: #( 'NewTools-RewriterTools-Backend' ) ];
				package: 'NewTools-RewriterTools-Tests' with: [ spec requires: #( 'NewTools-RewriterTools' ) ];
				"Profiler"package: 'NewTools-ProfilerUI' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-ProfilerUI-Tests' with: [ spec requires: #( 'NewTools-ProfilerUI' ) ];
				"Epicea"package: 'NewTools-Epicea' with: [ spec requires: #( 'NewTools-Core' 'NewTools-Morphic' 'NewTools-FileBrowser' 'EpiceaCore' 'Fonts' ) ];
				package: 'NewTools-Epicea-Tests' with: [ spec requires: #( 'NewTools-Epicea' 'EpiceaTests' 'Compiler' 'Spec2Tests' ) ];
				"Scopes Editor"package: 'NewTools-Scopes-Editor' with: [ spec requires: #( 'NewTools-Core' 'Scopes' ) ];
				package: 'NewTools-Scopes-Tests' with: [ spec requires: #( 'NewTools-Scopes-Editor' 'NewTools-MethodBrowsers' ) ];
				"Finder"package: 'NewTools-Finder' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-Finder-Tests' with: [ spec requires: #( 'NewTools-Finder' ) ];
				package: 'NewTools-SettingsBrowser' with: [ spec requires: #( 'ColorPicker' ) ];
				package: 'NewTools-SettingsBrowser-Tests' with: [ spec requires: #( 'NewTools-SettingsBrowser' ) ];
				package: 'NewTools-Utils' with: [ spec requires: #( 'NewTools-FileBrowser' ) ];
				package: 'NewTools-WelcomeBrowser' with: [
						spec
							requires: #( 'NewTools-Core' 'NewTools-Morphic' );
							postLoadDoIt: #loadThemeImages:package: ];
				package: 'NewTools-WelcomeBrowser-Tests' with: [ spec requires: #( 'NewTools-WelcomeBrowser' 'Spec2Tests' ) ];
				package: 'NewTools-ShortcutsBrowser' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'NewTools-ShortcutsBrowser-Tests' with: [ spec requires: #( 'NewTools-ShortcutsBrowser' ) ];
				package: 'NewTools-Transcript' with: [
						spec
							requires: #( 'NewTools-Core' 'NewTools-Inspector' 'Beacon' 'TaskIt' );
							postLoadDoIt: #installTranscript:package: ];
				package: 'NewTools-Transcript-Tests' with: [ spec requires: #( 'NewTools-Transcript' 'Spec2Tests' ) ];
				"Shout UI"
				package: 'NewTools-Shout-UI' with: [ spec requires: #( 'NewTools-Core' ) ];
				package: 'ColorPicker' with: [ spec requires: #( 'NewTools-Core' 'Roassal' ) ];
				package: 'ColorPicker-Tests' with: [ spec requires: #( 'ColorPicker' 'Spec2Tests' ) ];
				package: 'NewTools-ProcessBrowser' with: [ spec requires: #( 'NewTools-Core' ) ].

			spec
				group: 'Core' with: #( 'NewTools-Core' 'NewTools-Core-Tests' 'NewTools-Morphic' );
				group: 'Playground' with: #( 'NewTools-Playground' 'NewTools-Playground-Tests' );
				group: 'ProfStef' with: #( 'ProfStef-Core' 'ProfStef-Tests' );
				group: 'Inspector' with: #( 'Core' 'NewTools-Inspector' 'NewTools-Inspector-Tests' );
				group: 'ClosedWindows' with: #( 'Core' 'NewTools-WindowManager' 'NewTools-WindowManager-Tests' );
				group: 'Profile' with: #( 'NewTools-Window-Profiles' 'NewTools-Window-Profiles-Tests' );
				group: 'Transcript' with: #( 'Core' 'NewTools-Transcript-Tests');
				group: 'Debugger'
				with:
					#( 'Core' 'Inspector' 'NewTools-Debugger-Commands' 'NewTools-Debugger-Extensions' 'NewTools-Debugger' 'NewTools-Debugger-Morphic'
					   'NewTools-Sindarin-Tools' 'NewTools-Sindarin-Commands' 'NewTools-Sindarin-Commands-Tests'
					   'NewTools-Debugger-Tests' 'NewTools-Debugger-Fuel' 'NewTools-Debugger-Fuel-Tests' 'NewTools-Utils' 'NewTools-DebugPointsBrowser'
					   'NewTools-DebugPointsBrowser-Tests' 'NewTools-ObjectCentricDebugPoints' );
				group: 'Spotter'
				with: #( 'NewTools-Morphic-Spotter' 'NewTools-Spotter-Processors' 'NewTools-Spotter' 'NewTools-Spotter-Extensions'
					   'NewTools-Spotter-Compleshion' 'NewTools-Spotter-Compleshion-Tests'
					   'NewTools-Spotter-Tests' 'NewTools-Spotter-Processors-Tests' );
				group: 'SystemReporter' with: #( 'Core' 'NewTools-SystemReporter' );
				group: 'Methods'
				with: #( 'Core' 'NewTools-MethodBrowsers' 'NewTools-MethodBrowsers-Tests' );
				"Not in the image for the moment, we need a pass on them"group: 'Commands'
				with: #( 'Core' 'NewTools-Refactoring-Commands' 'NewTools-Refactoring-Commands-Tests' );
				group: 'CritiqueBrowser' with: #( 'NewTools-CodeCritiques' 'NewTools-CodeCritiques-Tests' );
				group: 'FontChooser' with: #( 'Core' 'NewTools-FontChooser' 'NewTools-FontChooser-Tests' );
				group: 'FlagBrowser' with: #( 'Core' 'NewTools-FlagBrowser' 'NewTools-FlagBrowser-Tests' );
				group: 'development' with: #( 'default' 'NewTools-DebuggerSelector' 'NewTools-DebuggerSelector-Tests' );
				group: 'FileBrowser' with: #( 'NewTools-FileBrowser' 'NewTools-FileBrowser-Morphic' 'NewTools-FileBrowser-Tests' );
				group: 'RewriterTools'
				with: #( 'NewTools-RewriterTools-Backend' 'NewTools-RewriterTools' 'NewTools-RewriterTools-Backend-Tests'
					   'NewTools-RewriterTools-Tests' );
				group: 'Profiler' with: #( 'NewTools-ProfilerUI' 'NewTools-ProfilerUI-Tests' );
				"ScopesEditor"group: 'ScopesEditor'
				with: #( 'Scopes' 'NewTools-Scopes-Editor' 'NewTools-Scopes-Tests' );
				"Finder"group: 'Finder' with: #( 'NewTools-Finder' 'NewTools-Finder-Tests' );
				"Settings Browser"group: 'SettingsBrowser' with: #( 'NewTools-SettingsBrowser' 'NewTools-SettingsBrowser-Tests' );
				group: 'WelcomeBrowser' with: #( 'NewTools-WelcomeBrowser' 'NewTools-WelcomeBrowser-Tests' );
				group: 'ShortcutsBrowser' with: #( 'NewTools-ShortcutsBrowser' 'NewTools-ShortcutsBrowser-Tests' );
				group: 'ColorPickerGroup' with: #( 'ColorPicker' 'ColorPicker-Tests' );
				group: 'ProcessBrowser' with: #( 'NewTools-ProcessBrowser' );
				group: 'DependencyAnalyser'
				with: #( 'NewTools-DependencyAnalyser-UI' 'NewTools-DependencyAnalyser-Tests' 'NewTools-DependencyAnalyser-UI-Tests' );
				group: 'Epicea' with: #( 'NewTools-Epicea' 'NewTools-Epicea-Tests' );
				group: 'default'
				with: #( 'Profile' 'Epicea' 'Playground' 'ProfStef' 'Transcript' 'Inspector' 'ClosedWindows' 'Commands' 'CritiqueBrowser'
					   'Debugger' 'SystemReporter' 'FontChooser' 'Methods' 'Spotter' 'RewriterTools' 'ScopesEditor' 'FileBrowser' 'Finder'
					   'Profiler' 'SettingsBrowser' 'WelcomeBrowser' 'ShortcutsBrowser' 'ColorPickerGroup' 'ProcessBrowser' 'DependencyAnalyser' ) ]
]

{ #category : 'external projects' }
BaselineOfNewTools >> chest: spec [

	spec baseline: 'Chest' with: [
		spec
			repository: ((self packageRepositoryURLForSpec: spec) ifEmpty: [
						 'github://pharo-spec/Chest:v0.4.1' ]);
			loads: 'default' ]
]

{ #category : 'baselines' }
BaselineOfNewTools >> graphAlgorithms: spec [

	spec
		baseline: 'AIGraphAlgorithms'
		with: [
		spec
			repository: 'github://pharo-ai/graph-algorithms:v1.2.10/src';
			loads: #( 'Core' ) ]
]

{ #category : 'actions' }
BaselineOfNewTools >> installTranscript: loader package: packageSpec [

	(self classNamed: #StThreadSafeTranscript) installThreadSafeAsTranscript
]

{ #category : 'actions' }
BaselineOfNewTools >> loadThemeImages: loader package: packageSpec [

	| themeClass location |
	themeClass := self class environment classNamed: #StWelcomeTheme.
	location := self repositoryLocation.
	themeClass loadAllImagesFrom: location / 'resources' / 'themes'
]

{ #category : 'accessing' }
BaselineOfNewTools >> packageRepository [
	" Tries to determine a repository from which the baseline is being loaded. Useful for 
	refering other baselines in the same repository. "

	^ (self class package mcWorkingCopy repositoryGroup repositories reject: [ :each | each = MCCacheRepository uniqueInstance ])
		  ifNotEmpty: [ :repositories |
			  repositories
				  detect: [ :each | each description beginsWith: 'tonel://' ]
				  ifNone: [ repositories anyOne ] ]
		  ifEmpty: [ nil ]
]

{ #category : 'accessing' }
BaselineOfNewTools >> packageRepositoryURLForSpec: spec [
	| url |
	
	url := super packageRepositoryURLForSpec: spec.
	url ifEmpty: [ ^ url ].
	"Verify if I am running in CI"
	"travis or github actions"
	((url includesSubstring: 'pharo-spec') 
		or: [ url beginsWith: 'tonel:///home/runner/' ]) ifTrue: [ ^ '' ].
	
	^ url
]

{ #category : 'actions' }
BaselineOfNewTools >> postload: loader package: packageSpec [

	MCMethodDefinition initializersEnabled: initializersEnabled.
]

{ #category : 'actions' }
BaselineOfNewTools >> preload: loader package: packageSpec [

	initializersEnabled := MCMethodDefinition initializersEnabled.
	MCMethodDefinition initializersEnabled: true
]

{ #category : 'accessing' }
BaselineOfNewTools >> repositoryLocation [

	| locationFromIceberg repo |
	repo := (self class environment classNamed: #IceRepository)
		        ifNotNil: [ :iceberg |
			        iceberg registry
				        detect: [ :each | each name = 'NewTools' ]
				        ifNone: [ nil ] ].
	
	repo ifNotNil: [ locationFromIceberg := repo repositoryDirectory ].

	^ locationFromIceberg ifNil: [
		  self packageRepository directory asFileReference parent ]
]

{ #category : 'external projects' }
BaselineOfNewTools >> roassal: spec [

	spec baseline: 'Roassal' with: [
		spec
			repository: (self class environment
						 at: #BaselineOfPharo
						 ifPresent: [ :baseline | baseline roassalRepository ]
						 ifAbsent: [ 'github://pharo-graphics/Roassal:Pharo15/src' ]);
			loads: #( 'Base' ) ]
]

{ #category : 'external projects' }
BaselineOfNewTools >> scopes: spec [
	"The scopes go to Pharo. Load the ones of NewTools only if Pharo does not have them yet"

	self class environment
		at: #BaselineOfScopes
		ifPresent: [ spec baseline: 'Scopes' with: [ spec loads: #( 'Core' ) ] ]
		ifAbsent: [
				spec
					package: 'NewTools-Scopes';
					package: 'NewTools-Scopes-Resources-A-Tests';
					package: 'NewTools-Scopes-Resources-B-Tests';
					package: 'NewTools-Scopes-Resources-C-Tests' with: [ spec requires: #( 'NewTools-Scopes-Resources-A-Tests' ) ];
					package: 'NewTools-Scopes-Manager-Tests' with: [
							spec requires:
									#( 'NewTools-Scopes' 'NewTools-Scopes-Resources-A-Tests' 'NewTools-Scopes-Resources-B-Tests'
									   'NewTools-Scopes-Resources-C-Tests' ) ];
					group: 'Scopes' with: #( 'NewTools-Scopes' 'NewTools-Scopes-Manager-Tests' ) ]
]

{ #category : 'external projects' }
BaselineOfNewTools >> sindarin: spec [

	spec baseline: 'Sindarin' with: [
		spec
			repository: (self class environment
						 at: #BaselineOfPharo
						 ifPresent: [ :baseline | baseline scriptableDebuggerRepository ]
						 ifAbsent: [ 'github://pharo-spec/ScriptableDebugger:Pharo15/src' ]);
			loads: 'default' ]
]

{ #category : 'external projects' }
BaselineOfNewTools >> spec2: spec [

	| repository |
	repository := self class environment
		              at: #BaselineOfPharo
		              ifPresent: [ :baseline | baseline specRepository ]
		              ifAbsent: [ 'github://pharo-spec/Spec:Pharo15/src' ].
	spec
		baseline: 'Spec2' with: [
				spec
					repository: repository;
					loads: #( 'Code' ) ];
		baseline: 'Spec2Tests' with: [
				spec
					className: #BaselineOfSpec2;
					repository: repository;
					loads: #( 'Tests' ) ]
]
