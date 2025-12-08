# postgresql
Demonstrate PostgreSQL common challenges and solutions

## Setup

### Prerequisites

1. Install Docker and Docker Compose

2. Install PostgreSQL client (psql):

   **MacOS:**
   ```bash
   brew install libpq && brew link --force libpq
   ```

   **Ubuntu:**
   ```bash
   sudo apt update && sudo apt install postgresql-client
   ```

3. Install direnv: `brew install direnv`
4. Add direnv hook to your shell configuration:
   ```bash
   echo 'eval "$(direnv hook zsh)"' >> ~/.zshrc
   source ~/.zshrc
   ```

## Usage

### Makefile Commands

The project includes a Makefile to simplify common tasks:

**Initialize environment:**
```bash
make init
```
Starts PostgreSQL container and exports environment variables.

**Create a new example:**
```bash
make new
```
Prompts for a folder name and creates a new example by copying the `src/example` folder.

**Run an example:**
```bash
make run <folder-name>
```
Executes the `run.sh` script in the specified example folder.
Example: `make run example`

**Cleanup an example:**
```bash
make cleanup <folder-name>
```
Executes the `cleanup.sh` script in the specified example folder to remove created tables/data.
Example: `make cleanup example`
