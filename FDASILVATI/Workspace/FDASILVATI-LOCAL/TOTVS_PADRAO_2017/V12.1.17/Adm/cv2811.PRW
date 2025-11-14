#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCV2811    บAutor  ณMarcos S. Lobo      บ Data ณ  08/13/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para atualizacao de versao gerando CV2 a partir doCV1บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION CV2811(lRegua)                

Local aSaveArea	:= GetArea()
Local cAlias		:= "CV1"
Local lContinua	:= .T.
Private cProc01
Private aResult          

DEFAULT lRegua := .T.

//-------------------------------------------------------
// Tratamento para executar somente se a versao base ้ 7
//-------------------------------------------------------
If _UPD811 .Or. _UPD101
	lContinua	:= .F.	
EndIf

If lContinua

	dbSelectArea("CV1")
	cFilCV1 := xFilial("CV1")
	dbSelectArea("CV2")
	cFilCV2 := xFilial("CV2")

	#IFDEF TOP   

		cProc01 := "UPD811CV2"  		

	     
		If ExistProc( cProc01 )  .And. ( TcSrvType() <> "AS/400" )
    	
			MsgRun("Gerando registros de cabe็alho do or็amento no CV2...",;
			"Processando ... Aguarde.",{||  aResult := TCSPExec( xProcedures(cProc01),;
	    		     		 xFilial("CV1")) } )     	//"Gerando registros de cabe็alho do or็amento no CV2..."
	        		 
			if Empty(aResult) .or. aResult[1] = "0"
				MsgAlert( 'Erro na chamada do processo' )   
			Endif           
		
			Return .T.
		   
		else

			If TcSrvType() <> "AS/400"
				cQuery := " SELECT CV1_FILIAL, CV1_ORCMTO, CV1_CALEND, CV1_MOEDA, CV1_REVISA, MAX(CV1_STATUS) CV1_STATUS, MAX(CV1_DESCRI) CV1_DESCRI, MAX(CV1_APROVA) CV1_APROVA "
				cQuery += " FROM "+RETSQLNAME("CV1")
				cQuery += " WHERE CV1_FILIAL = '"+xFilial("CV1")+"' "
				cQuery += " AND D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CV1_FILIAL,CV1_ORCMTO,CV1_CALEND,CV1_MOEDA,CV1_REVISA "
				cQuery += " ORDER BY CV1_FILIAL,CV1_ORCMTO,CV1_CALEND,CV1_MOEDA,CV1_REVISA "
			
				cQuery := ChangeQuery(cQuery)
			
				If Select("TMPCV1") > 0
					dbSelectArea("TMPCV1")
					dbCloseArea()
				EndIf
	
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPCV1",.T.,.T.)
        
				cAlias := "TMPCV1"

				DbSelectArea(cAlias)			
		
			Else						/// SE FOR AMBIENTE POSTGRES
				DbSelectArea(cAlias)
				DbSetOrder(1)
				DbSeek(xFilial("CV1"))
			EndIf 
		EndIf
	#ELSE							/// SE NรO FOR AMBIENTE TOPCONNECT
		DbSelectArea(cAlias)
		DbSetOrder(1)
		DbSeek(xFilial("CV1"))
	#ENDIF

	If lRegua
		UpdSet01(LastRec())               
	EndIf

	While !(cAlias)->(Eof()) .and. (cAlias)->(CV1_FILIAL) == cFilCV1
    
		If lRegua	
			UpdInc01("Gerando registros de cabe็alho do or็amento no CV2...")//STR001 //"Gerando registros de cabe็alho do or็amento no CV2..."
		EndIf
	         
		dbSelectArea("CV2")
		DbSetOrder(1)		
		If !MsSeek((cAlias)->(CV1_FILIAL+CV1_ORCMTO+CV1_CALEND+CV1_MOEDA+CV1_REVISA),.F.)  	
			RecLock("CV2",.T.)
			CV2->CV2_FILIAL		:=	(cAlias)->CV1_FILIAL
			CV2->CV2_ORCMTO		:=	(cAlias)->CV1_ORCMTO
			CV2->CV2_DESCRI		:=  (cAlias)->CV1_DESCRI
			CV2->CV2_STATUS		:=  (cAlias)->CV1_STATUS
			CV2->CV2_APROVA		:=  (cAlias)->CV1_APROVA
			CV2->CV2_CALEND		:=	(cAlias)->CV1_CALEND
			CV2->CV2_MOEDA		:=	(cAlias)->CV1_MOEDA
			CV2->CV2_REVISA		:=	(cAlias)->CV1_REVISA
			CV2->(MsUnlock())
		Else
			If Empty(CV2->CV2_DESCRI) .and. !Empty((cAlias)->CV1_DESCRI)
				RecLock("CV2",.F.)
				CV2->CV2_DESCRI		:=  (cAlias)->CV1_DESCRI
				CV2->(MsUnlock())
			Endif
			If Empty(CV2->CV2_APROVA) .and. !Empty((cAlias)->CV1_APROVA)
				RecLock("CV2",.F.)
				CV2->CV2_APROVA		:=  (cAlias)->CV1_APROVA
				CV2->(MsUnlock())
			Endif
		EndIf
	
		dbSelectArea(cAlias)
		dbSkip()
	EndDo

EndIf
  
RestArea(aSaveArea)
Return .T.