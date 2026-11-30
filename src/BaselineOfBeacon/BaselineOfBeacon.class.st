Class {
	#name : #BaselineOfBeacon,
	#superclass : #BaselineOf,
	#category : #BaselineOfBeacon
}

{ #category : #baselines }
BaselineOfBeacon >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'BeaconCore'
				with: [ spec repository: 'github://feenkcom/beacon-st:main/src' ].
			spec
				package: #'Beacon-Signals' with: [ spec requires: #('BeaconCore') ];
				package: #'Beacon-Loggers' with: [ spec requires: #('BeaconCore') ];
				package: #'Beacon-Core-Tests' with: [ spec requires: #('BeaconCore') ];
				package: #'Beacon-SerializingLoggers'
					with: [ spec requires: #('BeaconCore') ];
				package: #'Beacon-ExtraSignals' with: [ spec requires: #('BeaconCore') ];
				package: #'Beacon-Extra-Tests'
					with: [ spec requires: #('Beacon-SerializingLoggers' 'Beacon-ExtraSignals') ];
				package: #'Beacon-Syslog'
					with: [ spec requires: #('Beacon-SerializingLoggers') ];
				package: #'Beacon-File'
					with: [ spec requires: #('Beacon-SerializingLoggers') ];
				package: #'Beacon-Zinc' with: [ spec requires: #(#BeaconCore) ] ]
]
