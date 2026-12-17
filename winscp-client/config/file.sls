# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.os_family == "Windows" %}
  - {{ tplroot }}.config.win_file
{%- endif %}

Avoid being a null-router (config/file) - WinSCP Client:
  test.nop: []
