$word = New-Object -ComObject Word.Application
$word.Visible = $false
$docPath = "D:\00-code\code\我的论文.doc"
$docxPath = "D:\00-code\code\我的论文_converted.docx"
$doc = $word.Documents.Open($docPath)
$doc.SaveAs($docxPath, 16)
$doc.Close()
$word.Quit()
Write-Output "转换成功: $docxPath"
