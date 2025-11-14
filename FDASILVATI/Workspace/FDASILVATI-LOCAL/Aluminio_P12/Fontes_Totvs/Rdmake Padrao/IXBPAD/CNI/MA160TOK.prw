#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA160TOK  บAutor  ณMicrosiga           บ Data ณ  06/15/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE no final da analise cotacao                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CNI                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MA160TOK()
Local aDadosCot
LOcal aDadosCompl
Local oDlg
Local oRadio
Local nOpca:= 0
Local lPrjCni    := FindFunction("PRJCNI") .Or. GetRpoRelease("R6")
Private nRadio     

If lPrjCni
	aDadosCot   := PARAMIXB[3]     
	aDadosCompl := PARAMIXB[5] 
	IF ParamIXB[1] <> 2  // Nao e visualizacao
		DEFINE MSDIALOG oDlg FROM  094,1 TO 220,293 TITLE "Gerar:" PIXEL 	
			@ 05,07 TO 42, 140 OF oDlg  PIXEL	
			@ 10,10 Radio oRadio VAR nRadio;
							ITEMS "Pedido de Compra",;	 
								   "Contrato",;
								   "Registro de Pre็o";	
								3D SIZE 60,15 OF oDlg PIXEL
		
			DEFINE SBUTTON FROM 45,085 TYPE 1 ENABLE OF oDlg ACTION (nOpca := 1, oDlg:End())
			DEFINE SBUTTON FROM 45,115 TYPE 2 ENABLE OF oDlg ACTION (nOpca := 0, oDlg:End())
		
			ACTIVATE MSDIALOG oDlg CENTERED
		
		
		DBSELECTAREA("SC8")  
		cNum := SC8->C8_NUM  
		
		
		If nOpca == 1  
			Do Case     
				Case nRadio == 1
					Return .T.
				Case nRadio == 2         
					U_CNIA100('2', cNum, aDadosCot, aDadosCompl)	 
				Case nRadio == 3
					U_CNIA100('3', cNum, aDadosCot, aDadosCompl)	 
			End Case 
		Else        
			Return .F.
		EndIf
	Endif

	Pergunte("MTA160",.F.) //Restaura parametros da cotacao
EndIf

Return .T.