# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_config_clean = tplroot ~ '.config.clean' %}

include:
  - {{ sls_config_clean }}
{%- if grains.os_family == "Windows" %}
  - {{ tplroot }}.package.win_clean
{%- endif %}

Avoid being a null-router (package/clean) - WinSCP Client:
  test.nop: []
