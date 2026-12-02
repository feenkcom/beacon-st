Class {
	#name : #BaselineOfBeacon,
	#superclass : #BaselineOf,
	#category : #BaselineOfBeacon
}

{ #category : #baseline }
BaselineOfBeacon >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'BeaconCore' with: [
				spec repository: 'github://feenkcom/beacon-st:v0.5.129/src' ].

		spec package: 'Beacon-Core-GT' with: [
			spec requires: #(#BeaconCore) ].
		spec package: 'Beacon-SerializingLoggers' with: [
			spec requires: #(#BeaconCore) ].
		spec package: 'Beacon-Syslog' with: [
			spec requires: #(#'Beacon-SerializingLoggers') ].
		spec package: 'Beacon-File' with: [
			spec requires: #(#'Beacon-SerializingLoggers') ].
		spec package: 'Beacon-Zinc' with: [
			spec requires: #(#BeaconCore) ].
		spec package: 'Beacon-Core-Tests' with: [
			spec requires: #(#BeaconCore) ].
		spec package: 'Beacon-Extra-Tests' with: [
			spec requires: #(#'Beacon-SerializingLoggers') ].
	]
]
