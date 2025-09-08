{{- define "web-service.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "web-service.fullname" -}}
{{- printf "%s" .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "web-service.labels" -}}
app.kubernetes.io/name: {{ include "web-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}

{{- define "web-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "web-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "web-service.servicePort" -}}
{{- default .Values.containerPort .Values.service.port -}}
{{- end -}}

{{- define "web-service.secretName" -}}
{{- if .Values.secret.enabled -}}
  {{- if .Values.secret.name -}}
    {{- .Values.secret.name -}}
  {{- else -}}
    {{- printf "%s-secrets" (include "web-service.fullname" .) -}}
  {{- end -}}
{{- else -}}
  {{- if .Values.secret.name -}}
    {{- .Values.secret.name -}}
  {{- else -}}
    {{- "" -}}
  {{- end -}}
{{- end -}}
{{- end -}}

{{- define "web-service.secretChecksum" -}}
{{- if .Values.secret.enabled -}}
{{- toYaml .Values.secret.data | sha256sum -}}
{{- else -}}
{{- "" -}}
{{- end -}}
{{- end -}}
