#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIS34 ³ AUTOR ³ Alex Borges(MRC)      ³ DATA ³ 31/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Programa Grava na tabela de interface PCJ com a Pibernat.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - PROJETO A008/15 - Chamado 328123              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIS34()

Local aPerg			:= {}
Local aResult		:= {}

Local bProcSearch
	
Local cXML

Local cError		:= ""
Local cWarning		:= ""

Local oWSPROCESSO
Local oXML

lAuto    := IIF(Select("SM0") > 0, .F., .T.)

IF lAuto
	CONOUT("INICIO EXECUCAO ALUFIS34 "+ Dtoc(MsDate())+" "+Time()) 
	RpcSetType(03)
	RpcSetEnv("01","01") 
EndIf

bProcSearch := { ||											                    ; 
					oWSPROCESSO := WSWebServiceCrownPibernatService():New(),	;
					oWSPROCESSO:consultaProcessosAverbados()                    }	     

EVAL(bProcSearch)
		
cXML		:= oWSPROCESSO:cconsultaProcessosAverbadosReturn

If !Empty(cXML)

	oXML		:= XmlParser( cXML , "_" , @cError , @cWarning )

	If VALTYPE(oxml:_LOTEPROCESSOS:_PROCESSO) = "O"  // Se na leitura do WebService houver apenas 1 processo
		cProc       := oxml:_LOTEPROCESSOS:_PROCESSO:_PROCPIBERNAT:TEXT
		cRefExp     := oxml:_LOTEPROCESSOS:_PROCESSO:_REFEXPORTADOR:TEXT 
		dDtIntegra  := oxml:_LOTEPROCESSOS:_PROCESSO:_DTINTEGRA:TEXT
		cTpDoc      := oxml:_LOTEPROCESSOS:_PROCESSO:_TIPODOCUMENTO:TEXT
		cRegDec     := oxml:_LOTEPROCESSOS:_PROCESSO:_REGDECLARACAO:TEXT
		cRegDec     := STRTRAN(STRTRAN(cRegDec,"/",""),"-","")
		dDecl       := oxml:_LOTEPROCESSOS:_PROCESSO:_DTDECLARACAO:TEXT
		cNatExp     := oxml:_LOTEPROCESSOS:_PROCESSO:_NATEXPORTACAO:TEXT
		cConhec     := oxml:_LOTEPROCESSOS:_PROCESSO:_NRCONHECIMENTO:TEXT
		dDtConhec   := oxml:_LOTEPROCESSOS:_PROCESSO:_DTCONHECIMENTO:TEXT
		dDtAverb    := oxml:_LOTEPROCESSOS:_PROCESSO:_DTAVERBACAO:TEXT
		cTipo       := oxml:_LOTEPROCESSOS:_PROCESSO:_TIPODOC:TEXT
		cPais       := oxml:_LOTEPROCESSOS:_PROCESSO:_CDPAISDESTINO:TEXT
		cCNPJ       := oxml:_LOTEPROCESSOS:_PROCESSO:_CNPJEXPORTADOR:TEXT
			
		DbSelectArea("SM0")
		DbGoTop()
		While !SM0->(eof())
			If AllTrim(SM0->M0_CGC) == Alltrim(cCNPJ)
				cEmpr := SM0->M0_CODIGO
				cFil  := SM0->M0_CODFIL
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If Empty(cEmpr)
			MsgAlert("Empresa inexistente")
		EndIf
		
		//Se houver apenas 1 Item
		If VALTYPE(oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM) = 'O' // Caso houver apenas 1 nota fiscal
			cNF     := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM:_NRONF:TEXT
			cSerie  := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM:_SERIENF:TEXT
			cProd   := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM:_CODPRODUTO:TEXT
			cRegRE  := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM:_REGRE:TEXT
			cRegRE  := STRTRAN(STRTRAN(cRegRE,"/",""),"-","")
			dDtRE   := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM:_DTRE:TEXT
		
			Insere(cProc,cRefExp,dDtIntegra,cCNPJ,cEmpr,cFil,cNF,cSerie,cProd,cTpDoc,cRegDec,dDecl,cNatExp,cRegRE,dDtRE,cConhec,dDtConhec,dDtAverb,cTipo,cPais)		
		
		Else //Várias notas fiscais
			For y:= 1 To LEN(oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM)//Para cada processo precisa identifica cada item da NF
		       	cNF     := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM[Y]:_NRONF:TEXT
		       	cSerie  := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM[Y]:_SERIENF:TEXT
				cProd   := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM[Y]:_CODPRODUTO:TEXT
				cRegRE  := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM[Y]:_REGRE:TEXT
				cRegRE  := STRTRAN(STRTRAN(cRegRE,"/",""),"-","")
				dDtRE   := oxml:_LOTEPROCESSOS:_PROCESSO:_ITENS:_ITEM[Y]:_DTRE:TEXT
			
				Insere(cProc,cRefExp,dDtIntegra,cCNPJ,cEmpr,cFil,cNF,cSerie,cProd,cTpDoc,cRegDec,dDecl,cNatExp,cRegRE,dDtRE,cConhec,dDtConhec,dDtAverb,cTipo,cPais)
			Next y	
		EndIf
		
				
	Else
		For i:=1 To LEN(oxml:_LOTEPROCESSOS:_PROCESSO) // Identifica a quantidade de processos
			cProc       := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_PROCPIBERNAT:TEXT
			cRefExp     := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_REFEXPORTADOR:TEXT 
			dDtIntegra  := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_DTINTEGRA:TEXT
			cTpDoc      := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_TIPODOCUMENTO:TEXT
			cRegDec     := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_REGDECLARACAO:TEXT
		    cRegDec     := STRTRAN(STRTRAN(cRegDec,"/",""),"-","")
		    dDecl       := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_DTDECLARACAO:TEXT
			cNatExp     := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_NATEXPORTACAO:TEXT
			cConhec     := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_NRCONHECIMENTO:TEXT
			dDtConhec   := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_DTCONHECIMENTO:TEXT
			dDtAverb    := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_DTAVERBACAO:TEXT
			cTipo       := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_TIPODOC:TEXT
			cPais       := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_CDPAISDESTINO:TEXT
			cCNPJ       := oxml:_LOTEPROCESSOS:_PROCESSO[i]:_CNPJEXPORTADOR:TEXT
			
			DbSelectArea("SM0")
			DbGoTop()
			While !SM0->(eof())
				If AllTrim(SM0->M0_CGC) == Alltrim(cCNPJ)
					cEmpr := SM0->M0_CODIGO
					cFil  := SM0->M0_CODFIL
					Exit
				EndIf
				SM0->(dbSkip())
			EndDo
			If Empty(cEmpr)
				MsgAlert("Empresa inexistente")
			EndIf
			If Empty(cFil)
				MsgAlert("Filial inexistente")
			EndIf
			
			//Se houver apenas 1 Item
			If VALTYPE(oxml:_LOTEPROCESSOS:_PROCESSO[i]:_ITENS:_ITEM) = 'O' // Caso houver apenas 1 nota fiscal
				cNF     := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM:_NRONF:TEXT
				cSerie  := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM:_SERIENF:TEXT
				cProd   := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM:_CODPRODUTO:TEXT
				cRegRE  := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM:_REGRE:TEXT
				cRegRE  := STRTRAN(STRTRAN(cRegRE,"/",""),"-","")
				dDtRE   := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM:_DTRE:TEXT
		
				Insere(cProc,cRefExp,dDtIntegra,cCNPJ,cEmpr,cFil,cNF,cSerie,cProd,cTpDoc,cRegDec,dDecl,cNatExp,cRegRE,dDtRE,cConhec,dDtConhec,dDtAverb,cTipo,cPais)		
		
			Else //Várias notas fiscais 
				For y:= 1 To LEN(oxml:_LOTEPROCESSOS:_PROCESSO[i]:_ITENS:_ITEM)//Para cada processo precisa identifica cada item da NF
		        	cNF     := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM[Y]:_NRONF:TEXT
		        	cSerie  := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM[Y]:_SERIENF:TEXT
					cProd   := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM[Y]:_CODPRODUTO:TEXT
					cRegRE  := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM[Y]:_REGRE:TEXT
					cRegRE  := STRTRAN(STRTRAN(cRegRE,"/",""),"-","")
					dDtRE   := oxml:_LOTEPROCESSOS:_PROCESSO[I]:_ITENS:_ITEM[Y]:_DTRE:TEXT
			
					Insere(cProc,cRefExp,dDtIntegra,cCNPJ,cEmpr,cFil,cNF,cSerie,cProd,cTpDoc,cRegDec,dDecl,cNatExp,cRegRE,dDtRE,cConhec,dDtConhec,dDtAverb,cTipo,cPais)
				Next y	
			EndIf
		Next i
	EndIf
EndIf

IF lAuto
	CONOUT("FIM EXECUCAO ALUFIS34 "+ Dtoc(MsDate())+" "+Time()) 
	RpcClearEnv()	
EndIf

Return( MBrChgLoop( .F. ) ) 


Static Function Insere(cProc,cRefExp,dDtIntegra,cCNPJ,cEmpr,cFil,cNF,cSerie,cProd,cTpDoc,cRegDec,dDecl,cNatExp,cRegRE,dDtRE,cConhec,dDtConhec,dDtAverb,cTipo,cPais)

cNewProc      := PADR(cProc,TamSX3("PCJ_PROCPB")[1])
cNewProd      := PADR(cProd,TamSX3("PCJ_PROD")[1])
cNewNF        := PADL(cNF,TamSX3("PCJ_NF")[1],"0") 
cNewSerie     := PADR(cSerie,TamSX3("PCJ_SERIE")[1])
dNewDtIntegra := sToD(substr(dDtIntegra,1,4) + substr(dDtIntegra,6,2)  + substr(dDtIntegra,9,2))
dNewDecl      := sToD(substr(dDecl,1,4) + substr(dDecl,6,2)  + substr(dDecl,9,2))
dNewDtRE      := sToD(substr(dDtRE,1,4) + substr(dDtRE,6,2)  + substr(dDtRE,9,2))
dNewDtConhec  := sToD(substr(dDtConhec,1,4) + substr(dDtConhec,6,2)  + substr(dDtConhec,9,2))
dNewDtAverb   := sToD(substr(dDtAverb,1,4) + substr(dDtAverb,6,2)  + substr(dDtAverb,9,2))

dbSelectArea("PCJ")
dbSetOrder(1)
If PCJ->(Reclock("PCJ",.T.))
	PCJ->PCJ_PROCPB  := cNewProc
	PCJ->PCJ_REFEXP  := cRefExp
	PCJ->PCJ_DTINTE  := dNewDtIntegra
	PCJ->PCJ_CNPJ    := cCNPJ
	PCJ->PCJ_EMPRE   := cEmpr
	PCJ->PCJ_FIL     := cFil
	PCJ->PCJ_NF      := cNewNF
	PCJ->PCJ_SERIE   := cNewSerie
	PCJ->PCJ_PROD    := cNewProd
	PCJ->PCJ_TPDOC   := cTpDoc
	PCJ->PCJ_REGDEC  := cRegDec
	PCJ->PCJ_DTDE    := dNewDecl
	PCJ->PCJ_NATEXP  := cNatExp
	PCJ->PCJ_NRREG   := cRegRE
	PCJ->PCJ_DTREG   := dNewDtRE
	PCJ->PCJ_CHCEMB  := cConhec
	PCJ->PCJ_DTCHC   := dNewDtConhec
	PCJ->PCJ_DTAVB   := dNewDtAverb
	PCJ->PCJ_TPCHC   := cTipo
	PCJ->PCJ_PAIS    := cPais
	PCJ->PCJ_LIDO    := "N"
	PCJ->(MsUnLock())	
EndIf


Return

