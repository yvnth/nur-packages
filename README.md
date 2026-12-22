# NUR-packages

**my personal [NUR](https://github.com/nix-community/nur)-style package repository**

![build and populate cache](https://github.com/yvnth/nur-packages/actions/workflows/build.yml/badge.svg)

> [!note]
> i currently have no plans to add this repository to [NUR](https://github.com/nix-community/nur).
> use it directly as a flake input instead.

## usage

with flakes:

```nix
{
  inputs.yvnth-nur.url = "github:yvnth/nur-packages";
  # then use: yvnth-nur.packages.${system}.<package>
}
```

or build directly:

```bash
nix build github:yvnth/nur-packages#<package>
```
