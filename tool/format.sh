#!/usr/bin/env bash

find lib test integration_test \
  -name "*.dart" \
  ! -name "*.g.dart" \
  ! -path "*/generated/*" \
  -print0 |
xargs -0 dart format --line-length 120