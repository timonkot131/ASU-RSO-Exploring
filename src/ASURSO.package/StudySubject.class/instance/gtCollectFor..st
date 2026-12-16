views
gtCollectFor: aView
	<gtView>
	^ aView forward
		title: 'Должники';
		object: [ (self notAllowed groupedBy: #student at)
				collect: [ :x | x value collect: [ :each | (each at: #lesson) tasks first ] ] ];
		view: #gtTreeFor:context: