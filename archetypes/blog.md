---
title: "{{ replace .File.ContentBaseName "-" " " | strings.TrimLeft "0123456789 " | title }}"
date: {{ .Date }}
slug: "{{ .File.ContentBaseName | strings.TrimLeft "0123456789-" }}"
draft: true
categories: []
tags: []
featureimage: ""
---
