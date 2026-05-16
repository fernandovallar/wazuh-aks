{{- define "wazuh.namespace" -}}
{{- .Values.namespace.name -}}
{{- end -}}

{{- define "wazuh.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "wazuh.renderFile" -}}
{{- tpl (.context.Files.Get .path) .context -}}
{{- end -}}
