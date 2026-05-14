# Custom Package Manager

A package manager that uses custom package management commands on linux. Each
package has its own install, upgrade, and uninstall commands. 

## Installation

### Clone Repo

```sh
git clone https://github.com/mishieck/custom-package-manager.git
```
### Make Package Executable

```sh
cd custom-package-manager && chmod +x ./cpm.bash  
```

### Run Build Command

```sh
./cpm.bash build
```

This will create a soft link to the bash script with the name `cpm`;

### Add Script to Path

Add the following variables to `.bashrc` or the equivalent.

```sh
export CUSTOM_PACKAGE_MANAGER_DIR=path/to/custom-package-manager
export PATH="$PATH:$CUSTOM_PACKAGE_MANAGER_DIR"
```

Source the `.bashrc` or equivalent file.

```sh
source ~/.bashrc
```

Check if this has worked by running `which cpm`. If the command returns a path
to the repo, it has worked.

## Commands

### Help

To see instructions, run:

```sh
cpm --help
```

### Version

To see the version, run:

```sh
cpm --version
```

### List

#### Available Packages

To list available packages, run:

```sh
cpm list
```

#### Installed Packages

To list installed packages, run:

```sh
cpm list --installed
```

### Package Commands

To install, upgrade, or remove a package, run the appropriate command using the
format:

```
cpm <command> <package> 
```

where

<dl>
  <dt><code>command</code></dt>
  <dd>
    is 1 one of the following:
    <dl>
      <dt><code>install</code></dt>
      <dd>Install a package.</dd>
      <dt><code>upgrade</code></dt>
      <dd>Upgrade a package to the latest version.</dd>
      <dt><code>remove</code></dt>
      <dd>Uninstall a package.</dd>
    </dl>
  </dd>
  <dt><code>package</code></dt>
  <dd>is the name of the package.</dd>
</dl>

#### Example

To install the Zed code editor, run:

```sh
cpm install zed
```

## Adding Packages

All packages are in the [packages directory](./packages/). Each package is a
directory with 3 bash scripts:

<dl>
  <dt><code>install.bash</code></dt>
  <dd>For installing the package.</dd>

  <dt><code>upgrade.bash</code></dt>
  <dd>For upgrading the package to the latest version.</dd>

  <dt><code>remove.bash</code></dt>
  <dd>For uninstalling the package.</dd>
</dl>

You can use a custom packages directory by setting the value of the environment
variable `CUSTOM_PACKAGE_MANAGER_PACKAGES` to the path of the packages
directory. Better still, you can fork this repo and update the packages
in-place.
