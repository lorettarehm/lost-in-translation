#!/bin/bash

# This script runs `dart format` on all Dart source files

# Run `dart format` on Dart files in lib, test, integration_test, and tool directories
dart format lib/**/*.dart test/**/*.dart integration_test/**/*.dart tool/**/*.dart
