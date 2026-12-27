# The hive service

A small copy of a service, for your own computer. No cloud is used, and nothing costs money.

## Set up

OpenTofu is a free tool that builds a service from a file. It is the open twin of Terraform. You need version 1.8 or newer.

1. Unpack the project into a folder of its own. Open that folder in a text editor such as Visual Studio Code.
2. Get OpenTofu.
   - **Windows:** type `winget install --exact --id OpenTofu.Tofu`, then open a new window.
   - **Mac with Homebrew:** type `brew install opentofu`.
   - **Any computer:** get the ZIP for your system from https://github.com/opentofu/opentofu/releases and unpack it in another folder. Copy only the file `tofu` (on Windows `tofu.exe`) into the project folder. Then type `./tofu` in place of `tofu`, always.
3. Open a terminal in the project folder. Type `tofu init`, and then `tofu -chdir=spare init`. Both must end without an error.

**In the browser:** on the project's GitHub page, https://github.com/welica-app/cloud-engineer-hive-alarm, choose Code, Codespaces, Create. You need a GitHub account. Type this line, and then use `./tofu`:

`curl -fsSLO https://github.com/opentofu/opentofu/releases/download/v1.12.6/tofu_1.12.6_linux_amd64.zip && unzip tofu_1.12.6_linux_amd64.zip tofu`

For the lab page, download `lab.html` and the record to your computer.

**If your computer blocks the program:** unpack `without_tofu.zip`. It holds what OpenTofu prints at each step. You hand in the same things.

## Good to know

- `lab.html` opens in your browser. It sends nothing anywhere.
- To start again from the beginning, unpack the project again.
