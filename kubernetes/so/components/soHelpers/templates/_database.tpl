{{- define "so.helpers.databaseJob" -}}
{{- if dig "so" "postgresql" "enabled" false .Values.global -}}
{{ include "common.release" . }}-so-postgres-config-job
{{- else -}}
{{ include "common.release" . }}-so-mariadb-config-job
{{- end -}}
{{- end -}}

{{- define "so.helpers.databaseEnv" -}}
{{- if dig "so" "postgresql" "enabled" false .Values.global -}}
- name: DB_HOST
  value: {{ .Values.global.so.postgresql.host | quote }}
- name: DB_PORT
  value: {{ .Values.global.so.postgresql.port | quote }}
- name: SPRING_PROFILES_INCLUDE
  value: postgresql
{{- else -}}
- name: DB_HOST
  value: {{ include "common.mariadbService" . }}
- name: DB_PORT
  value: {{ include "common.mariadbPort" . | quote }}
{{- end -}}
{{- end -}}

{{- define "so.helpers.jdbc" -}}
{{- if dig "so" "postgresql" "enabled" false .dot.Values.global -}}
jdbcUrl: jdbc:postgresql://${DB_HOST}:${DB_PORT}/{{ .database }}
driver-class-name: org.postgresql.Driver
{{- else -}}
jdbcUrl: jdbc:mariadb://${DB_HOST}:${DB_PORT}/{{ .database }}
driver-class-name: org.mariadb.jdbc.Driver
{{- end -}}
{{- end -}}
