# SPDX-License-Identifier: GPL-3.0-or-later

sphinx-build ?= sphinx-build
sphinx-build += --conf-dir sphinx

sphinx-autobuild ?= sphinx-autobuild
sphinx-autobuild += --conf-dir sphinx

builds := html man info help

.PHONY: live $(builds)

live:
	$(sphinx-autobuild) --builder html . build/html

$(builds):
	$(sphinx-build) --builder $@ . build/$@
