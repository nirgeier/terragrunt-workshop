#!/usr/bin/env bash
set -euo pipefail

case "$(uname -m)" in
  x86_64)
    arch=amd64
    tg_sha=333353b0cf5de257062f8794028f6dafe3c321782776b3ae8462954afa740bf7
    tf_sha=0dbe3fcc268eb670801af6a6456799d1ae26e72e73797f6c6167e18aafd1fd9a
    ;;
  aarch64)
    arch=arm64
    tg_sha=4dcd248653a7570030e2c8ef9df81473ed0fb22854cc792a39710a43567d5539
    tf_sha=fc1ddcb403fb57e25bdbdceb1ef2b1a102650c01b4d65dd3410082d2ef8b4417
    ;;
  *) printf 'Unsupported workshop architecture: %s\n' "$(uname -m)" >&2; exit 1 ;;
esac

scratch="$(mktemp -d)"
trap 'rm -f -- "$scratch/terragrunt" "$scratch/terraform.zip" "$scratch/terraform"; rmdir -- "$scratch"' EXIT
cd "$scratch"

curl -fsSL --retry 3 --max-time 90 -o terragrunt \
  "https://github.com/gruntwork-io/terragrunt/releases/download/v1.2.4/terragrunt_linux_${arch}"
curl -fsSL --retry 3 --max-time 90 -o terraform.zip \
  "https://releases.hashicorp.com/terraform/1.13.5/terraform_1.13.5_linux_${arch}.zip"
printf '%s  terragrunt\n%s  terraform.zip\n' "$tg_sha" "$tf_sha" | sha256sum -c -
python3 -c 'from zipfile import ZipFile; ZipFile("terraform.zip").extract("terraform")'
mkdir -p "$HOME/.local/bin"
install -m 0755 terragrunt terraform "$HOME/.local/bin/"
