$packageName = 'MkShim'
$url = 'https://github.com/oleg-shilo/mkshim/releases/download/v1.7.1.0/mkshim.zip'

Stop-Process -Name "mkshim"

$installDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$checksum = '5F8EC1C43CD4225F917B143C423DF1A7575097FD91B7ECE8226E2974150C08F1'
$checksumType = "sha256"

# Download and unpack a zip file
Install-ChocolateyZipPackage "$packageName" "$url" "$installDir" -checksum $checksum -checksumType $checksumType
