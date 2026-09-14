<h3 align="center">Typst Templates</h3>

---

<p align="center"> My Typst Templates, currently very much a work in progress.
    <br> 
</p>

## 📝 Table of Contents
- [About](#about)
- [Packages](#packages)
- [Getting Started](#getting_started)
- [Built Using](#built_using)
- [Authors](#authors)
- [Acknowledgments](#acknowledgement)

## 🧐 About <a name = "about"></a>

I use custom templates for Typst in many of my projects. This repository is a collection of those templates.

## 📦 Packages

Every template is a Typst package with its own `typst.toml`. The version is
part of the import path, so callers always pin an exact version:

| Directory        | Package         | Import                     |
| ---------------- | --------------- | -------------------------- |
| `iu/`            | `iu-template`   | `@local/iu-template:0.1.0` |
| `shopping-list/` | `shopping-list` | `@local/shopping-list:0.1.0` |

Packages are installed locally and versioned with
[utpm](https://github.com/typst-community/utpm).

## 🏁 Getting Started <a name = "getting_started"></a>

### Install utpm

```sh
cargo install utpm
```

> The `utpm` package currently in nixpkgs crashes with an illegal instruction
> (`utpm --version` exits 132 on x86_64-linux), so install it with cargo.

### Link the packages

From a clone of this repository, link every package into the local Typst
package store:

```sh
./scripts/link-all.sh
```

This runs `utpm prj link --no-copy` inside every directory that has a
`typst.toml`; directories without a manifest (such as an empty `cv/`) are
skipped. `--no-copy` symlinks the package, so edits are picked up live.

> utpm 0.3.0 cannot overwrite an existing link: `utpm prj link --force` fails
> with a bare IO error, and a plain re-link fails while the link exists. The
> script therefore unlinks each package first, which also clears old versions
> after a version bump. Re-link after editing a manifest.

### Use a package

```typst
#import "@local/iu-template:0.1.0": template
```

Or scaffold a new document from the bundled template:

```sh
typst init @local/iu-template:0.1.0 my-thesis
cd my-thesis && typst compile main.typ
```

Version bumps live in `typst.toml`: run `utpm prj bump --patch` inside a
package, then link it again. Remove one with
`utpm pkg unlink @local/iu-template:0.1.0`.

### Use from a Nix flake

Add this repository as a `flake = false` input and expose the package to Typst
through `TYPST_PACKAGE_PATH`:

```nix
typstPackages = pkgs.runCommand "typst-packages" { } ''
  mkdir -p $out/local/iu-template
  ln -s ${inputs.typst-templates}/iu $out/local/iu-template/0.1.0
'';
```

Then `#import "@local/iu-template:0.1.0": template` resolves both in the
sandboxed build and in the dev shell, with no local utpm link required.

### Prerequisites

- [Typst](https://typst.app) 0.13 or newer
- [utpm](https://github.com/typst-community/utpm), installed with cargo (see above)

## ⛏️ Built Using <a name = "built_using"></a>
- [Typst](https://typst.app) - Document generation

## ✍️ Authors <a name = "authors"></a>
- [@mjwcodr](https://github.com/mjwcodr) - Idea & Initial work

## 🎉 Acknowledgements <a name = "acknowledgement"></a>
- Hat tip to anyone whose code was used
- Inspiration
- References

