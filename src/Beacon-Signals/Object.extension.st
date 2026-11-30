Extension { #name : #Object }

{ #category : #'*Beacon-Signals' }
Object >> asBeaconSignal [
	<gtPharoPatch: #Pharo>
	^ WrapperSignal on: self
]
