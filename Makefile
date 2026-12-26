# Copyright (c) 2025-2026 Datalayer, Inc.
# Distributed under the terms of the Modified BSD License.

SHELL=/bin/bash

.DEFAULT_GOAL := help

.PHONY: help codemode-demo codemode-demo-nocodemode

# The agentspec both demos run: Google Drive and GitHub as MCP servers.
AGENTSPEC ?= information-routing

# The GitHub repository the aggregated file is saved in.
DEMO_REPO ?= echarles/openteams-codemode-demo

# The Google account whose Drive holds the sales-data folder, named in the
# suggestions when set: make codemode-demo DRIVE_ACCOUNT=you@example.com
DRIVE_ACCOUNT ?=
DRIVE = my Google Drive account$(if $(DRIVE_ACCOUNT), ($(DRIVE_ACCOUNT)),)

# Extra options for `agent`, for instance AGENT_OPTIONS=--local to run the
# agent on this machine rather than on Datalayer.
AGENT_OPTIONS ?=

# The suggestions offered in the chat, separated by commas: none holds one.
SUGGESTIONS = List files located in the sales-data folder of $(DRIVE),Aggregate all CSV files located in the sales-data folder of $(DRIVE) into a single file named sales_21-25.csv and save this aggregated file in the sales-data directory of the $(DEMO_REPO) repository.

help: ## display this help
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-26s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

# Both need `datalayer sign in` or DATALAYER_API_KEY. The model is called
# through Datalayer and Google Drive is reached with the Google account
# connected to your Datalayer account: neither needs a key here. The GitHub
# server reads GITHUB_TOKEN.

codemode-demo: ## chat with the agent, codemode on: tools are composed in code
	agent \
	  --eggs \
	  --spec $(AGENTSPEC) \
	  --suggestions "$(SUGGESTIONS)" \
	  $(AGENT_OPTIONS)

codemode-demo-nocodemode: ## the same chat, codemode off: one tool call at a time
	agent \
	  --eggs \
	  --spec $(AGENTSPEC) \
	  --suggestions "$(SUGGESTIONS)" \
	  --no-codemode \
	  $(AGENT_OPTIONS)
