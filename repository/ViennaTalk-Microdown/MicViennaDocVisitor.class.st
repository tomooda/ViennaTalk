Class {
	#name : 'MicViennaDocVisitor',
	#superclass : 'MicHTMLVisitor',
	#instVars : [
		'needsViennaDoc'
	],
	#category : 'ViennaTalk-Microdown-Microdown',
	#package : 'ViennaTalk-Microdown',
	#tag : 'Microdown'
}

{ #category : 'operations' }
MicViennaDocVisitor class >> asViennaDoc: aStringOrDoc sourceJsUrl: aString [

	^ self new asViennaDoc: aStringOrDoc sourceJsUrl: aString
]

{ #category : 'operations' }
MicViennaDocVisitor class >> asViennaDoc: aStringOrDoc specification: aStringOrViennaDocumentNode [

	^ self new asViennaDoc: aStringOrDoc specification: aStringOrViennaDocumentNode
]

{ #category : 'operations' }
MicViennaDocVisitor >> asHTML: aStringOrDoc [

	^ String streamContents: [ :stream |
			  self printHeaderOn: stream.
			  stream nextPutAll: (self
					   visit: (aStringOrDoc isString
							    ifTrue: [ Microdown parse: aStringOrDoc ]
							    ifFalse: [ aStringOrDoc ]);
					   contents).
			  self printFooterOn: stream ]
]

{ #category : 'operations' }
MicViennaDocVisitor >> asViennaDoc: aStringOrDoc sourceJsUrl: aString [

	| body |
	body := self
		        visit: (aStringOrDoc isString
				         ifTrue: [ Microdown parse: aStringOrDoc ]
				         ifFalse: [ aStringOrDoc ]);
		        contents.
	^ String streamContents: [ :stream |
			  needsViennaDoc
				  ifTrue: [ self printHeaderFor: aString asString on: stream ]
				  ifFalse: [ self printHeaderOn: stream ].
			  stream nextPutAll: (self
					   visit: (aStringOrDoc isString
							    ifTrue: [ Microdown parse: aStringOrDoc ]
							    ifFalse: [ aStringOrDoc ]);
					   contents).
			  self printFooterOn: stream ]
]

{ #category : 'operations' }
MicViennaDocVisitor >> asViennaDoc: aStringOrDoc specification: aStringOrViennaDocumentNode [

	| body |
	body := self
		        visit: (aStringOrDoc isString
				         ifTrue: [ Microdown parse: aStringOrDoc ]
				         ifFalse: [ aStringOrDoc ]);
		        contents.
	^ String streamContents: [ :stream |
			  needsViennaDoc
				  ifTrue: [
						  | spec |
						  spec := aStringOrViennaDocumentNode isString
							          ifTrue: [ ViennaVDMParser new parse: aStringOrViennaDocumentNode ]
							          ifFalse: [ aStringOrViennaDocumentNode ].
						  self printHeaderWithSpec: spec on: stream ]
				  ifFalse: [ self printHeaderOn: stream ].
			  stream nextPutAll: body.
			  self printFooterOn: stream ]
]

{ #category : 'initialization' }
MicViennaDocVisitor >> initialize [

	super initialize.
	needsViennaDoc := false
]

{ #category : 'accessing' }
MicViennaDocVisitor >> printFooterOn: aStream [

	aStream
		nextPutAll: '</body></html>';
		cr
]

{ #category : 'private' }
MicViennaDocVisitor >> printHeaderFor: aString on: aStream [

	aStream
		nextPutAll: '<!DOCTYPE html>
<html>
<head>
<script type="module" src="';
		nextPutAll: aString;
		nextPutAll: '"></script>
</head>
<body>';
		cr
]

{ #category : 'private' }
MicViennaDocVisitor >> printHeaderOn: aStream [

	aStream
		nextPutAll: '<!DOCTYPE html>
<html>
<body>';
		cr
]

{ #category : 'private' }
MicViennaDocVisitor >> printHeaderWith: aString on: aStream [

	aStream
		nextPutAll: '<!DOCTYPE html>
<html>
<head>
<script type="module">';
		cr;
		nextPutAll: aString;
		cr;
		nextPutAll: '</script>
</head>
<body>';
		cr
]

{ #category : 'private' }
MicViennaDocVisitor >> printHeaderWithSpec: aViennaDocumentNode on: aStream [

	aStream
		nextPutAll: '<!DOCTYPE html>
<html>
<head>
<script type="module">';
		cr.
	aViennaDocumentNode printViennaDocScriptOn: aStream.
	aStream
		cr;
		nextPutAll: '</script>
</head>
<body>';
		cr
]

{ #category : 'visiting' }
MicViennaDocVisitor >> visitViennaEval: aMicViennaEvalBlock [

	| code |
	canvas
		newLine;
		nextPutAll: '<br>'.
	code := canvas tag
		        name: 'code';
		        parameterAt: 'class' put: 'vdm';
		        parameterAt: 'vienna' put: 'eval';
		        yourself.
	aMicViennaEvalBlock moduleName ifNotNil: [ :module | code parameterAt: 'module' put: module ].
	aMicViennaEvalBlock prestates ifNotNil: [ :prestates | code parameterAt: 'prestates' put: (',' join: prestates) ].
	aMicViennaEvalBlock poststates ifNotNil: [ :poststates | code parameterAt: 'poststates' put: (',' join: poststates) ].
	aMicViennaEvalBlock diagrams ifNotNil: [ :diagrams | code parameterAt: 'diagrams' put: (',' join: diagrams) ].
	code with: aMicViennaEvalBlock body.
	canvas
		nextPutAll: '<br>';
		newLine.
	needsViennaDoc := true
]

{ #category : 'visiting' }
MicViennaDocVisitor >> visitViennaExec: aMicViennaExecBlock [

	| code |
	canvas
		newLine;
		nextPutAll: '<br>'.
	code := canvas tag
		        name: 'code';
		        parameterAt: 'class' put: 'vdm';
		        parameterAt: 'vienna' put: 'eval';
		        yourself.
	aMicViennaExecBlock moduleName ifNotNil: [ :module | code parameterAt: 'module' put: module ].
	aMicViennaExecBlock prestates ifNotNil: [ :prestates | code parameterAt: 'prestates' put: (',' join: prestates) ].
	aMicViennaExecBlock poststates ifNotNil: [ :poststates | code parameterAt: 'poststates' put: (',' join: poststates) ].
	aMicViennaExecBlock diagrams ifNotNil: [ :diagrams | code parameterAt: 'diagrams' put: (',' join: diagrams) ].
	code with: aMicViennaExecBlock body.
	canvas
		nextPutAll: '<br>';
		newLine.
	needsViennaDoc := true
]

{ #category : 'visiting' }
MicViennaDocVisitor >> visitViennaSource: aMicViennaSourceBlock [

	| code paths |
	canvas newLine.
	code := canvas tag
		        name: 'code';
		        parameterAt: 'class' put: 'vdm';
		        parameterAt: 'vienna' put: 'source';
		        yourself.
	paths := Array streamContents: [ :stream |
			         aMicViennaSourceBlock moduleName ifNotNil: [ :module | stream nextPut: module ].
			         aMicViennaSourceBlock body trim ifNotEmpty: [ :body | stream nextPut: body ] ].
	paths ifNotEmpty: [ code parameterAt: 'src' put: ('`' join: paths) ].
	code with: [ ].
	canvas
		nextPutAll: '<br>';
		newLine.
	needsViennaDoc := true
]

{ #category : 'visiting' }
MicViennaDocVisitor >> visitViennaWatch: aMicViennaWatchBlock [

	| code |
	canvas
		newLine;
		nextPutAll: '<br>'.
	code := canvas tag
		        name: 'code';
		        parameterAt: 'class' put: 'vdm';
		        parameterAt: 'vienna' put: 'watch';
		        yourself.
	aMicViennaWatchBlock moduleName ifNotNil: [ :module | code parameterAt: 'module' put: module ].
	code with: aMicViennaWatchBlock body.
	canvas
		nextPutAll: '<br>';
		newLine.
	needsViennaDoc := true
]
