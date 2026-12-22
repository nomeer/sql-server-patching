# SAFE (read-only): verify downloaded patch packages are genuine Microsoft files.
param([string]$Folder = 'C:\temp\patches')
Get-ChildItem $Folder -Filter *.exe | ForEach-Object {
  $s = Get-AuthenticodeSignature $_.FullName
  [pscustomobject]@{ Name=$_.Name; Version=$_.VersionInfo.ProductVersion; Signature=$s.Status; Signer=$s.SignerCertificate.Subject }
} | Format-Table -AutoSize
