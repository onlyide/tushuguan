$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Open("C:\Users\WCH\Desktop\论文\我的论文.doc")
$doc.SaveAs("C:\Users\WCH\Desktop\论文\我的论文_converted.docx", 16)
$doc.Close()
$word.Quit()
Write-Output "转换成功"
