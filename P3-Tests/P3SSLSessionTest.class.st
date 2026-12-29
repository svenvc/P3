"
P3SSLSessionTest holds unit tests for P3SSLSession.
"
Class {
	#name : 'P3SSLSessionTest',
	#superclass : 'TestCase',
	#category : 'P3-Tests',
	#package : 'P3-Tests'
}

{ #category : 'tests' }
P3SSLSessionTest >> testDestroyAfterImageRestart [
	"A session from an earlier run of the image has the handle of a session of this run"
	
	| old new |
	new := P3SSLSession new.
	old := P3SSLSession new.
	old destroy.
	old instVarNamed: 'handle' put: (new instVarNamed: 'handle').
	old instVarNamed: 'imageSession' put: nil.
	old destroy.
	"This fails when the handle was destroyed"
	new logging: false.
	new destroy
]
