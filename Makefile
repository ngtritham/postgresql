.PHONY: init new run cleanup

init:
	@./init.sh

new:
	@read -p "Enter folder name: " folder_name; \
	if [ -z "$$folder_name" ]; then \
		echo "Error: Folder name cannot be empty"; \
		exit 1; \
	fi; \
	if [ -d "src/$$folder_name" ]; then \
		echo "Error: Folder src/$$folder_name already exists"; \
		exit 1; \
	fi; \
	cp -r src/example src/$$folder_name; \
	echo "Created new folder: src/$$folder_name"

run:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Error: Please specify a folder name. Usage: make run <folder-name>"; \
		exit 1; \
	fi; \
	folder_name=$(filter-out $@,$(MAKECMDGOALS)); \
	if [ ! -d "src/$$folder_name" ]; then \
		echo "Error: Folder src/$$folder_name does not exist"; \
		exit 1; \
	fi; \
	if [ ! -f "src/$$folder_name/run.sh" ]; then \
		echo "Error: File src/$$folder_name/run.sh does not exist"; \
		exit 1; \
	fi; \
	chmod +x src/$$folder_name/run.sh; \
	./src/$$folder_name/run.sh

cleanup:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Error: Please specify a folder name. Usage: make cleanup <folder-name>"; \
		exit 1; \
	fi; \
	folder_name=$(filter-out $@,$(MAKECMDGOALS)); \
	if [ ! -d "src/$$folder_name" ]; then \
		echo "Error: Folder src/$$folder_name does not exist"; \
		exit 1; \
	fi; \
	if [ ! -f "src/$$folder_name/cleanup.sh" ]; then \
		echo "Error: File src/$$folder_name/cleanup.sh does not exist"; \
		exit 1; \
	fi; \
	chmod +x src/$$folder_name/cleanup.sh; \
	./src/$$folder_name/cleanup.sh

# Catch-all target to prevent "No rule to make target" errors
%:
	@:
