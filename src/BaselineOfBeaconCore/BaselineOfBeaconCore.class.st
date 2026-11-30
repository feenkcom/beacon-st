Class {
	#name : #BaselineOfBeaconCore,
	#superclass : #BaselineOf,
	#category : #BaselineOfBeaconCore
}

{ #category : #baselines }
BaselineOfBeaconCore >> baseline: spec [
	<baseline>

	spec for: #'common' do: [
		spec package: #'Beacon-Core';
				package: #'Beacon-Signals' with: [ spec requires: #('Beacon-Core') ];
				package: #'Beacon-Loggers' with: [ spec requires: #('Beacon-Core') ] ]
]
