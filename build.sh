#!/usr/bin/env bash
# Packages the extension as a VSIX with zip only. No Node or vsce needed.
set -euo pipefail
cd "$(dirname "$0")"

name=$(sed -n 's/^[[:space:]]*"name": "\(.*\)",$/\1/p' package.json | head -1)
publisher=$(sed -n 's/^[[:space:]]*"publisher": "\(.*\)",$/\1/p' package.json | head -1)
version=$(sed -n 's/^[[:space:]]*"version": "\(.*\)",$/\1/p' package.json | head -1)
out="$PWD/${name}-${version}.vsix"

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
mkdir -p "$stage/extension"
cp package.json extension.js README.md LICENSE "$stage/extension/"

cat > "$stage/[Content_Types].xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension=".json" ContentType="application/json"/>
  <Default Extension=".js" ContentType="application/javascript"/>
  <Default Extension=".md" ContentType="text/markdown"/>
  <Default Extension=".vsixmanifest" ContentType="text/xml"/>
  <Default Extension="" ContentType="text/plain"/>
</Types>
XML

cat > "$stage/extension.vsixmanifest" <<XML
<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011" xmlns:d="http://schemas.microsoft.com/developer/vsx-schema-design/2011">
  <Metadata>
    <Identity Language="en-US" Id="${name}" Version="${version}" Publisher="${publisher}" />
    <DisplayName>Window Zoom Step</DisplayName>
    <Description xml:space="preserve">Zoom the window in configurable steps.</Description>
    <Categories>Other</Categories>
    <GalleryFlags>Public</GalleryFlags>
    <Properties>
      <Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.80.0" />
    </Properties>
  </Metadata>
  <Installation>
    <InstallationTarget Id="Microsoft.VisualStudio.Code" />
  </Installation>
  <Dependencies />
  <Assets>
    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true" />
  </Assets>
</PackageManifest>
XML

rm -f "$out"
(cd "$stage" && zip -qrX "$out" "[Content_Types].xml" extension.vsixmanifest extension)
echo "$out"
