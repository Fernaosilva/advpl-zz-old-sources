#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TSM_TSM  ³ Autor ³Roberto Souza          ³ Data ³01.08.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Importacao de dados a partir de XML para o TSM              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TXM_TSM(oPanel,oApp,lEnd,oProcess,cIdEnt,cURL,cCNPJEnt,cUFEnt,cIEEnt,cDirTSM,oXml,aTables,cProc)

Default cProc := ""
       
//oProcess:IncRegua1("Lendo arquivos...")
oProcess:IncRegua2("Processando...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Clientes                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GravaCli(oXml, aTables[1][1] ,@cProc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Produtos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GravaProd(oXml, aTables[2][1] ,@cProc)
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Transportadoras                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
GravaTransp(oXml, aTables[3][1] ,@cProc)

         
Static Function GravaCli(oXml, cTable ,cProc)

	DbSelectArea(cTable)
	DbSetOrder(1)    
	cChave := "00000000000"           
	
	IF TYPE("oXml:_NFE:_INFNFE:_DEST:_CPF:TEXT") <> "U"
		cChave := oXml:_NFE:_INFNFE:_DEST:_CPF:TEXT
		DbSetOrder(1) 
	ElseIF TYPE("oXml:_NFE:_INFNFE:_DEST:_CNPJ:TEXT") <> "U"
		cChave := oXml:_NFE:_INFNFE:_DEST:_CNPJ:TEXT
		DbSetOrder(2) 
	EndIf	


	If !DbSeek(cChave)     
	                                          
		RecLock(cTable,.T.)
		(cTable)->CLI_CPF     := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_CPF:TEXT") <> "U"                , oXml:_NFE:_INFNFE:_DEST:_CPF:TEXT  ,"")
		(cTable)->CLI_CNPJ    := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_CNPJ:TEXT") <> "U"               , oXml:_NFE:_INFNFE:_DEST:_CNPJ:TEXT ,"")
		(cTable)->CLI_PESSOA  := IIF(Empty((cTable)->CLI_CNPJ),IIF(Empty((cTable)->CLI_CPF),"","1"),"2")
		(cTable)->CLI_NOME    := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_XNOME:TEXT") <> "U"              , oXml:_NFE:_INFNFE:_DEST:_XNOME:TEXT ,"")
		(cTable)->CLI_ENDERE  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XLGR:TEXT") <> "U"    , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XLGR:TEXT ,"")
		(cTable)->CLI_NUMERO  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_NRO:TEXT") <> "U"     , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_NRO:TEXT ,"")
		(cTable)->CLI_COMPLE  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XCPL:TEXT") <> "U"    , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XCPL:TEXT ,"")
		(cTable)->CLI_BAIRRO  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XBAIRRO:TEXT") <> "U" , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XBAIRRO:TEXT ,"")
		(cTable)->CLI_CODMUN  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CMUN:TEXT") <> "U"    , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CMUN:TEXT ,"")
		(cTable)->CLI_MUNICI  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XMUN:TEXT") <> "U"    , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XMUN:TEXT ,"")
		(cTable)->CLI_UF  	  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:TEXT") <> "U"      , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:TEXT ,"")
		(cTable)->CLI_CEP  	  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CEP:TEXT") <> "U"     , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CEP:TEXT ,"")
		(cTable)->CLI_CODPAI  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CPAIS:TEXT") <> "U"   , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_CPAIS:TEXT ,"")
		(cTable)->CLI_DESPAI  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XPAIS:TEXT") <> "U"   , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_XPAIS:TEXT ,"")
		(cTable)->CLI_TEL 	  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_TEL:TEXT") <> "U"     , oXml:_NFE:_INFNFE:_DEST:_ENDERDEST:_TEL:TEXT ,"")
		(cTable)->CLI_IE 	  := IIF(TYPE("oXml:_NFE:_INFNFE:_DEST:_IE:TEXT") <> "U"                 , oXml:_NFE:_INFNFE:_DEST:_IE:TEXT ,"")
		(cTable)->CLI_SUFRAM  := ""
		(cTable)->CLI_EMAIL   := ""
	    MsUnlock()
		cProc += "CLIENTE :"+cChave+CRLF
	EndIf
		
Return      

Static Function GravaProd(oXml, cTable ,cProc)
Local Nx := 0
Private nXAux := 0

If TYPE("oXml:_NFE:_INFNFE:_DET")=="A"
	DbSelectArea(cTable)
	DbSetOrder(1)          

	For Nx := 1 to Len(oXml:_NFE:_INFNFE:_DET) 	
		cChave := Padr(oXml:_NFE:_INFNFE:_DET[Nx]:_PROD:_CPROD:TEXT,15)
		
		If !DbSeek(cChave)     
		    nXAux := nX
			RecLock(cTable,.T.)
			(cTable)->PRO_COD     := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CPROD:TEXT") <> "U"    ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CPROD:TEXT ,"")
			(cTable)->PRO_EAN     := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CEAN:TEXT") <> "U"     ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CEAN:TEXT ,"")
			(cTable)->PRO_DESCRI  := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_XPROD:TEXT") <> "U"    ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_XPROD:TEXT ,"")
			(cTable)->PRO_NCM     := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_NCM:TEXT") <> "U"      ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_NCM:TEXT ,"")
			(cTable)->PRO_EXTIPI  := ""
			(cTable)->PRO_CFOP    := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CFOP:TEXT") <> "U"     ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CFOP:TEXT ,"")
			(cTable)->PRO_UNCOM   := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_UCOM:TEXT") <> "U"     ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_UCOM:TEXT ,"")
			(cTable)->PRO_EANTRI  := IIF(TYPE("oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CEANTRIB:TEXT") <> "U" ,oXml:_NFE:_INFNFE:_DET[nXAux]:_PROD:_CEANTRIB:TEXT ,"")
			(cTable)->PRO_LSTSRV  := ""
		    MsUnlock()
			cProc += "PRODUTO :"+cChave+CRLF
		EndIf
	Next
EndIf

Return




Static Function GravaTransp(oXml, cTable ,cProc)

If TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA")=="O"
	
	DbSelectArea(cTable)
	DbSetOrder(1)          
	cChave := "00000000000"

	IF TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CPF:TEXT") <> "U"
		cChave := oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CPF:TEXT
		DbSetOrder(1)
	ElseIF TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CNPJ:TEXT") <> "U"
		cChave := oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CNPJ:TEXT
		DbSetOrder(2)
	EndIf	
	
	If !DbSeek(cChave)     
		RecLock(cTable,.T.)
		(cTable)->TRS_CPF         := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CPF:TEXT") <> "U"    ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CPF:TEXT    ,"")
		(cTable)->TRS_CNPJ        := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CNPJ:TEXT") <> "U"   ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CNPJ:TEXT   ,"")
		(cTable)->TRS_NOME        := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XNOME:TEXT") <> "U"  ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XNOME:TEXT  ,"")
		(cTable)->TRS_ENDERE      := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XENDER:TEXT") <> "U" ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XENDER:TEXT ,"")
		(cTable)->TRS_CODMUN      := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CODMUN:TEXT") <> "U" ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_CODMUN:TEXT ,"")
		(cTable)->TRS_MUNICI      := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XMUN:TEXT") <> "U"   ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_XMUN:TEXT   ,"")
		(cTable)->TRS_UF          := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_UF:TEXT") <> "U"     ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_UF:TEXT     ,"")
		(cTable)->TRS_IE          := IIF(TYPE("oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_IE:TEXT") <> "U"     ,oXml:_NFE:_INFNFE:_TRANSP:_TRANSPORTA:_IE:TEXT     ,"")
	    MsUnlock()
		cProc += "TRANSPORTADORA :"+cChave+CRLF
	EndIf
EndIf
Return
