{{ if .Versions -}} <a name="unreleased"></a>

## [Unreleased]

{{ if .Unreleased.CommitGroups -}} {{- $groups := .Unreleased.CommitGroups -}}
{{- range $groups -}} {{- if eq .Title "Features" }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}} {{- range $groups -}} {{- if eq .Title "Bug Fixes" }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}} {{- range $groups -}}
  {{- if and (ne .Title "Features") (ne .Title "Bug Fixes") }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}} {{ end -}} {{ end -}}

{{ range .Versions }} <a name="{{ .Tag.Name }}"></a>

## {{ if .Tag.Previous }}[{{ .Tag.Name }}]{{ else }}{{ .Tag.Name }}{{ end }} - {{ datetime "2006-01-02" .Tag.Date }}

{{- $groups := .CommitGroups -}} {{- range $groups -}}
{{- if eq .Title "Features" }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}} {{- range $groups -}} {{- if eq .Title "Bug Fixes" }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}} {{- range $groups -}}
  {{- if and (ne .Title "Features") (ne .Title "Bug Fixes") }}

### {{ .Title }}

{{ range .Commits -}}

- {{ if .Scope }}**{{ .Scope }}:** {{ end }}{{ .Subject }} {{ end -}} {{ end -}}
  {{ end -}}

{{- if .NoteGroups -}} {{ range .NoteGroups -}}

### {{ .Title }}

{{ range .Notes }} {{ .Body }} {{ end }} {{ end -}} {{ end -}} {{ end -}}

{{- if .Versions }} [Unreleased]:
{{ .Info.RepositoryURL }}/compare/{{ $latest := index .Versions 0 }}{{ $latest.Tag.Name }}...HEAD
{{ range .Versions -}} {{ if .Tag.Previous -}} [{{ .Tag.Name }}]:
{{ $.Info.RepositoryURL }}/compare/{{ .Tag.Previous.Name }}...{{ .Tag.Name }}
{{ end -}} {{ end -}} {{ end -}}
