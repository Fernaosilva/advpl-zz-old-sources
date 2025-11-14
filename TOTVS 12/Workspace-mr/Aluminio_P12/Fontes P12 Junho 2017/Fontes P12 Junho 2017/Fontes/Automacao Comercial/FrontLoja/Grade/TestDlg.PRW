#INCLUDE "PROTHEUS.CH"

User Function TestDlg()
      
	Private oDlg
	//                                                       y   x      h   w
	DEFINE DIALOG oDlg TITLE "Touch Grid Object Test" FROM 010,010 TO 100,200 PIXEL
	@ 10,10 Button oBtn PROMPT "Grid" OF oDlg ACTION {||u_ShowDlg()} PIXEL
	ACTIVATE DIALOG oDLg

Return

User Function ShowDlg()
	
	Local oGrid
	Local aHeader := { "Cód.", "Nome" }
	Local aSizes  := { 10, 160 }
	Local aData   := { { "001", "Nome 0001" }, ;
	                   { "002", "Nome 0002" }, ;
	                   { "003", "Nome 0003" }, ;
	                   { "004", "Nome 0004" }, ;
	                   { "005", "Nome 0005" }, ;
	                   { "006", "Nome 0006" }, ;
	                   { "007", "Nome 0007" }, ;
	                   { "008", "Nome 0008" }, ;
	                   { "009", "Nome 0009" }, ;
	                   { "010", "Nome 0010" }, ;
	                   { "011", "Nome 0011" }, ;
	                   { "012", "Nome 0012" }, ;
	                   { "013", "Nome 0013" }, ;
	                   { "014", "Nome 0014" }, ;
	                   { "015", "Nome 0015" }, ;
	                   { "016", "Nome 0016" }, ;
	                   { "017", "Nome 0017" }, ;
	                   { "018", "Nome 0018" }, ;
	                   { "019", "Nome 0019" }, ;
	                   { "020", "Nome 0020" } }

	Local aRetItems
	Local aRetData

	//                          y1   x1   h    w
	//oGrid := TchGridObj():New( 50, 50, 600, 800, "Touch Grid Object", oDlg, aHeader, aSizes, aData, .T., nil, nil  )
	oGrid := TchGridObj():New( 200, 200, 480, 640, "Touch Grid Object", oDlg, aHeader, aSizes, aData, .F., nil, nil  )
	oGrid:Activate()
	
	aRetItems := oGrid:GetSelItems()
	aRetData  := oGrid:GetSelData()
	
Return