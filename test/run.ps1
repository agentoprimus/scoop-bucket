# Runs the two installed commands on the sample files. Stops with an error at the first thing that is wrong.
$ErrorActionPreference = 'Stop'; $PSNativeCommandUseErrorActionPreference = $false
function Ok($name, $good) { if ($good) { "ok   $name" } else { throw "FAIL $name" } }
$d = Join-Path ([IO.Path]::GetTempPath()) 'scoop tést'; New-Item -ItemType Directory $d | Out-Null; Copy-Item "$PSScriptRoot/sample.*" $d; Push-Location $d
Ok 'the command is the one from Scoop' ((Get-Command pst-to-eml).Source -like '*\scoop\shims\*')
pst-to-eml sample.pst 'my mails'; Ok 'exit code 0' ($LASTEXITCODE -eq 0)
Ok 'five mails' ((Get-ChildItem 'my mails' -Recurse -Filter *.eml).Count -eq 5)
Ok 'umlauts in folder and file names' ((Get-ChildItem 'my mails' -Recurse -Filter *.eml | Where-Object FullName -like '*Büro & Co*für später*').Count -eq 5)
pst-to-eml sample.pst mails.zip; Ok 'zip' ($LASTEXITCODE -eq 0 -and (Get-Item mails.zip).Length -gt 500)
pst-to-eml missing.pst x; Ok 'a missing file is an error' ($LASTEXITCODE -eq 2)
pandoc-mime sample.eml -o mail.docx; Ok 'Word file' ($LASTEXITCODE -eq 0 -and (Get-Item mail.docx).Length -gt 5000)
$md = pandoc-mime sample.eml -s -t markdown --extract-media=pics | Out-String; Ok 'text and subject' ($md -match '\*\*Ben\*\*' -and $md -match 'title:')
Ok 'the picture in the mail is there, the tracking picture is not' ((Get-ChildItem pics -Recurse -File).Count -eq 1 -and $md -notmatch 'track\.png')
pandoc-mime missing.eml -o y.docx; Ok 'a missing mail is an error' ($LASTEXITCODE -ne 0)
Pop-Location; $global:LASTEXITCODE = 0
