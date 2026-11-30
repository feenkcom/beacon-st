Extension { #name : #Exception }

{ #category : #'*Beacon-Signals' }
Exception >> emit [
	^ ExceptionSignal emit: self
]
