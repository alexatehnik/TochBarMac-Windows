$ErrorActionPreference = 'Continue'
$dir = 'C:\Users\AlexaTehnik\драйвер\DFRDisplayKm'
$log = 'C:\Users\AlexaTehnik\драйвер\TouchBarMac\install.log'
"=== install round 2 $(Get-Date -Format 'dd.MM.yyyy HH:mm:ss') ===" | Set-Content $log

$sig = Get-AuthenticodeSignature (Join-Path $dir 'DFRDisplayKm.sys')
"sys signature: $($sig.Status)" | Add-Content $log
if ($sig.SignerCertificate) {
    $cer = Join-Path $dir 'wdktest.cer'
    [System.IO.File]::WriteAllBytes($cer, $sig.SignerCertificate.Export([Security.Cryptography.X509Certificates.X509ContentType]::Cert))
    "cert exported: $cer" | Add-Content $log
    $out = certutil -addstore -f Root $cer 2>&1 | Out-String
    "certutil Root:`n$out" | Add-Content $log
    $out = certutil -addstore -f TrustedPublisher $cer 2>&1 | Out-String
    "certutil TrustedPublisher:`n$out" | Add-Content $log
} else {
    "no signer certificate!" | Add-Content $log
}

$out = pnputil /add-driver (Join-Path $dir 'DFRDisplayKm.inf') /install 2>&1 | Out-String
"pnputil exit=$LASTEXITCODE`n$out" | Add-Content $log

$out = pnputil /enum-drivers 2>&1 | Out-String
"--- enum-drivers ---`n$out" | Add-Content $log
"=== done ===" | Add-Content $log
