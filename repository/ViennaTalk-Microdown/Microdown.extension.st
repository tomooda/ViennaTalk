Extension { #name : 'Microdown' }

{ #category : '*ViennaTalk-Microdown' }
Microdown class >> asViennaDoc: aStringOrDoc sourceJs: aString [
	"Facade method to render a microdown document or string as ViennaDoc html document"

	^ MicViennaDocVisitor asViennaDoc: aStringOrDoc sourceJs: aString
]

{ #category : '*ViennaTalk-Microdown' }
Microdown class >> asViennaDoc: aStringOrDoc sourceJsUrl: aString [
	"Facade method to render a microdown document or string as ViennaDoc html document"

	^ MicViennaDocVisitor asViennaDoc: aStringOrDoc sourceJsUrl: aString
]

{ #category : '*ViennaTalk-Microdown' }
Microdown class >> asViennaDoc: aStringOrDoc specification: aStringOrViennaDocumentNode [
	"Facade method to render a microdown document or string as ViennaDoc html document"

	^ MicViennaDocVisitor asViennaDoc: aStringOrDoc specification: aStringOrViennaDocumentNode
]
