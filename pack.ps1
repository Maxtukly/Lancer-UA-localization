$sourceFolder = ".\UA"
$tempZip      = ".\LUKR.zip"
$finalFile    = ".\LUKR.lcp"

# 1. Zip the contents of the folder
Compress-Archive -Path "$sourceFolder\*" -DestinationPath $tempZip -Force

# 2. Rename .zip to .lcp (overwrites if output.lcp already exists)
Move-Item -Path $tempZip -Destination $finalFile -Force

#VIBECODED