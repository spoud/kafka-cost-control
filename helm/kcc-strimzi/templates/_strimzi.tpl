{{/*
apiVersion for the chart's KafkaTopic and KafkaUser resources: strimzi.apiVersion if set, else
kafka.strimzi.io/v1 when the cluster serves it (Strimzi 0.49 and later; 1.0 serves nothing else),
else kafka.strimzi.io/v1beta2. Without a cluster (helm template) this picks v1beta2 unless
--api-versions kafka.strimzi.io/v1 is passed.
*/}}
{{- define "kcc.strimziApiVersion" -}}
{{- if .Values.strimzi.apiVersion -}}
{{- .Values.strimzi.apiVersion -}}
{{- else if .Capabilities.APIVersions.Has "kafka.strimzi.io/v1" -}}
kafka.strimzi.io/v1
{{- else -}}
kafka.strimzi.io/v1beta2
{{- end -}}
{{- end -}}
