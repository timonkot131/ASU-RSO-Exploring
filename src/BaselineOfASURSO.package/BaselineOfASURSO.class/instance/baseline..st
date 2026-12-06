as yet unclassified
baseline: spec
	<baseline>
		^ spec for: #common do: [
			spec baseline: 'NeoJSON' with: [ spec repository: 'github://GsDevKit/NeoJSON:gs_master/filetree' ].
			spec baseline: 'Zodiac' with: [ spec repository: 'github://GsDevKit/Zodiac:gs_master/repository' ].
			spec package: 'ASURSO' with: [spec requires: #('NeoJSON' 'Zodiac')] .
			spec package: 'ASURSO Obsidian' with: [spec requires: #('ASURSO')].
			spec
					group: 'Core' with: #('ASURSO');
					group: 'Thin' with: #('ASURSO' 'ASURSO Obsidian').
		]
