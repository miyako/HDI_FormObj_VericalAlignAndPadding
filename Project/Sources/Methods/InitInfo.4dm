//%attributes = {"invisible":true}
var $infos : Collection

$infos:=ds:C1482.INFO.all().orderBy("PageNumber").toCollection()

// tab titles follow the UI language; the stored TabTitle is the fallback
var $titles : Collection
$titles:=New collection

var $i : Integer
For ($i; 0; $infos.length-1)
	var $id : Text
	$id:="HDI2_Tab"+String($infos[$i].PageNumber)
	var $title : Text
	$title:=Localized string($id)
	If ($title="")
		// the ID is not in the XLIFF files: Localized string returns ""
		$title:=$infos[$i].TabTitle
	End if 
	$titles.push($title)
End for 

objTabs:=New object:C1471("values"; $titles; "index"; 0)
