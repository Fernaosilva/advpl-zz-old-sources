#INCLUDE "SPEDCTB.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SPEDCTBRA ³ Rev.  ³Eduardo Riera          ³ Data ³11.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Servico de sincronicao do ERP com o Gateway do projeto SPED ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a sincronizacao do ERP³±±
±±³          ³com o Gateway do projeto sped.                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Totvs SPED Services Gateway                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SPEDCTB_RA()

Local oObj := Nil

Local aSays		:= {}
Local aButtons	:= {}

Local cMsgValid := ""

Local nOpca		:= 0

Private cCadastro := STR0004	//	"SPED Contabil - Razão Auxiliar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                               ³
//³ (*) mv_par01 // Tipo Escrituracao ? Sem Centralizacao / Com Centralizacao          ³
//³ (*) mv_par02 // Situacao Especial ? Opcoes com F3: (Consulta "CTBSP1" no SXB)      ³
//³                                     Z-Normal;                                      ³
//³                                     0-Abertura;                                    ³
//³                                     1-Cisao;                                       ³
//³                                     2-Fusao;                                       ³
//³                                     3-Incorporacao;                                ³
//³                                     4-Extincao                                     ³
//³ (*) mv_par03 // Numero do Livro Geral                                              ³
//³ (*) mv_par04 // Numero do Livro Auxiliar                                           ³
//³ (*) mv_par05 // Natureza do Livro Auxiliar                                         ³
//³ (*) mv_par06 // Periodo Inicial de Lcto ?                                          ³
//³ (*) mv_par07 // Periodo Final de Lcto ?                                            ³
//³     mv_par08 // Razao Auxiliar Configuravel                                        ³
//³                                                                                    ³
//³ (*) Dados Obrigatorios                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("CTBSP2",.F.)

AADD(aSays,STR0012)	//	"Este programa tem como objetivo importar os dados de um arquivo com informacoes de"
AADD(aSays,STR0013)	//	"Livro Auxiliar."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o log de processamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcLogIni( aButtons )

AADD(aButtons, { 5,.T.,{|| Pergunte("CTBSP2",.T.) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons,, 150/*130*/, 560 )

If nOpca == 1
	If !ValidaPar2(@cMsgValid)
		MsgInfo(cMsgValid,STR0002)	//	"SPED Contabil - Inconsistencia nos Parametros")
	Else                                
		MV_PAR01 := IF( MV_PAR01==1, "0", "1" )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("INICIO")

		// WIZARD do SPED Contabil
		If SpedCtbCFG()
			oObj := MsNewProcess():New({|lEnd| SpedCtbDo2(oObj)},"","",.F.)
			oObj :Activate()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("FIM")

	EndIf
Endif

oObj := Nil

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SPEDCTBDO2³ Rev.  ³Eduardo Riera          ³ Data ³11.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Servico de sincronicao do ERP com o Gateway do projeto SPED ³±±
±±³          ³para o Razao Auxiliar                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a sincronizacao do ERP³±±
±±³          ³com o Gateway do projeto sped.                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Totvs SPED Services Gateway                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SpedCtbDo2(oObj)

Local oWs		:= Nil
      
Local aArea    	:= GetArea()
Local aTemp    	:= {}

Local cLinha1  	:= ""
Local cLinha2  	:= ""
Local cTag     	:= ""
Local cIDEnt   	:= ""
Local cFile    	:= ""
Local cExt     	:= ""
Local cURL     	:= PadR(GetNewPar("MV_CTBURL","http://"),250)

Local noWS     	:= 0
Local nX       	:= 0
Local nY       	:= 0
Local nLinha   	:= 0

Local lRetorno 	:= .T.


MV_PAR08 := AllTrim(MV_PAR08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Importando livro razao auxiliar com layout parametri.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(MV_PAR08)
	oObj:SetRegua1(SM0->(LastRec()))
	
	oObj:IncRegua1("Filial: "+cFilAnt+" - sincronizando dados...")
	oObj:SetRegua2(2)
	oObj:IncRegua2("Atualizando entidades empresariais")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche os dados de transferencia da entidade       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsSPEDAdm():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:_URL       := AllTrim(cURL)+"/SPEDADM.apw"
	
	oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")	
	oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
	oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
	oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM		
	oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
	oWS:oWSEMPRESA:cFANTASIA   := SM0->M0_NOME
	oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
	oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
	oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
	oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
	oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
	oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
	oWS:oWSEMPRESA:cCOD_PAIS   := GetNewPar( "MV_SPDPAIS" , "01058" )
	oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
	oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
	oWS:oWSEMPRESA:cCEP_CP     := Nil
	oWS:oWSEMPRESA:cCP         := Nil
	oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
	oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
	oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
	oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
	oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
	oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
	oWS:oWSEMPRESA:cINDSITESP  := IIF(SubStr(MV_PAR02,1,1)=='Z',"",MV_PAR02)
	If oWs:ADMEMPRESAS()
		cIdEnt  := oWs:cADMEMPRESASRESULT
	Else
		Aviso("SPED",GetWscError(3),{"Ok"},3)
		lRetorno := .F.
	EndIf

	oObj:SetRegua2(4)

	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transferindo livro contabil                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWS := WSSPEDCtbMovimentos():New()		
		oWS:cUSERTOKEN := "TOTVS"
		oWS:_URL       := AllTrim(cURL)+"/SPEDCTBMOVIMENTOS.apw"
		oWS:oWSLIVROCONTABIL:cID_ENT      := cIdEnt
		oWS:oWSLIVROCONTABIL:nORDEM       := MV_PAR04
		oWS:oWSLIVROCONTABIL:nORDEMSUP    := MV_PAR03
		oWS:oWSLIVROCONTABIL:cNATUREZA    := MV_PAR05
		oWS:oWSLIVROCONTABIL:cIND_ESC     := "Z"
		oWS:oWSLIVROCONTABIL:cTIPO_ESC    := MV_PAR01
		oWS:oWSLIVROCONTABIL:dDT_ARQ      := SM0->M0_DTRE
		oWS:oWSLIVROCONTABIL:dDT_ARQ_CONV := Ctod("")
		
		oObj:IncRegua2("Atualizando livro contabil")
		
		If !oWs:CtbLivroContabil()
			Aviso("SPED",GetWscError(3),{"Ok"},3)
			lRetorno := .F.
		EndIf	
	EndIf
	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transferindo LayOut                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Formato do arquivo valido:                            ³
		//³Linha1: Titulo das colunas                            ³
		//³LinhaN: Conteudo do arquivo                           ³
		//³                                                      ³
		//³Formato: Delimited                                    ³
		//³Separador: Virgula                                    ³
		//³Indetificador de texto: aspas dupla                   ³			
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SplitPath(MV_PAR08,/*cDrive*/,/*cPath*/, @cFile,@cExt)
		oObj:IncRegua2("Importando arquivo "+cFile+cExt)
		CpyT2S(MV_PAR08,"\",.T.)
				
		oWS := WSSPEDCtbMovimentos():New()
		oWS:cUSERTOKEN := "TOTVS"
		oWS:_URL       := AllTrim(cURL)+"/SPEDCTBMOVIMENTOS.apw"
				
		oWS:oWSLAYOUT:cID_ENT    := cIdEnt
		oWS:oWSLAYOUT:cID_LAYOUT := cFile
		oWS:oWSLAYOUT:oWSCAMPOS  := SPEDCTBMOVIMENTOS_ARRAYOFFIELDSTRUCT():New()
				
		FT_FUse("\"+cFile+cExt)
				
		cLinha1 := FT_FReadln()
		FT_FSkip()
		cLinha2 := FT_FReadln()  
		noWS := 0
		While !Empty(cLinha1)
			aadd(oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT,SPEDCTBMOVIMENTOS_FIELDSTRUCT():New())	
			noWS ++
					
			nX := At(",",cLinha1)
			nX := IIf(nX==0,Len(cLinha1),nX)
			cTag := StrTran(SubStr(cLinha1,1,nX-1),'"',"")				
			oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:cFLDNAME  := cTag
			aadd(aTemp,cTag)
			cLinha1 := SubStr(cLinha1,nX+1)
					
			If SubStr(cLinha2,1,1)=='"'
				oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:cFLDTYPE  := "C"
				nX := At('"',cLinha2,2)+1
				nX := IIf(nX==0,Len(cLinha2),nX)
				cTag := StrTran(SubStr(cLinha2,1,nX-1),'"',"")
			Else
				oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:cFLDTYPE  := "N"				
				nX := At(",",cLinha2)
				nX := IIf(nX==0,Len(cLinha2),nX)
				cTag := PadL(SubStr(cLinha2,1,nX-1),18)
				nY := At(".",cTag)
				If nY <> 0
					nY := Max(Len(cTag)-nY,0)
				Else
					nY := 0
				EndIf
			EndIf
			oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:nFLDDEC   := nY
			oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:nFLDSIZE  := Len(cTag)
			oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:nFLDWidth := Max(Len(oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:cFLDNAME),oWS:oWSLAYOUT:oWSCAMPOS:oWSFIELDSTRUCT[noWS]:nFLDSIZE)
			cLinha2 := SubStr(cLinha2,nX+1)
		EndDo
		If !oWs:CTBRazaoAuxiliarLayOut()
			Aviso("SPED",GetWscError(3),{"Ok"},3)
			lRetorno := .F.
		EndIf
	EndIf
	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ lendo o layout                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWS := WSSPEDCtbMovimentos():New()
	
		oWS:cUSERTOKEN := "TOTVS"
		oWS:_URL       := AllTrim(cURL)+"/SPEDCTBMOVIMENTOS.apw"
		oWS:oWSLctoAux:cID_ENT    := cIdEnt
		oWS:oWSLctoAux:nOrdem     := MV_PAR04
		oWS:oWSLctoAux:cID_LAYOUT := cFile
		oWS:oWSLctoAux:dDTINI     := MV_PAR06
		oWS:oWSLctoAux:dDTFIM     := MV_PAR07
		oWS:oWSLctoAux:oWSLINHAS  := SPEDCTBMOVIMENTOS_ARRAYOFSPED_CTBPARTIDAAUXILIAR():New()
		noWS:=0
		nLinha := 0
		While !FT_FEof() .And. lRetorno
				
			nLinha++
			aadd(oWS:oWSLctoAux:oWSLINHAS:oWSSPED_CTBPARTIDAAUXILIAR,SPEDCTBMOVIMENTOS_SPED_CTBPARTIDAAUXILIAR():New())
			noWS++
			oWS:oWSLctoAux:oWSLINHAS:oWSSPED_CTBPARTIDAAUXILIAR[noWS]:nID_LINHA := nLinha
			oWS:oWSLctoAux:oWSLINHAS:oWSSPED_CTBPARTIDAAUXILIAR[noWS]:cCONTEUDO := ""
					
			cLinha2 := FT_FReadLn()
			
			For nY := 1 To Len(aTemp)
				If SubStr(cLinha2,1,1)=='"'
					nX := At('"',cLinha2,2)+1
					nX := IIf(nX==0,Len(cLinha2),nX)
					cTag := StrTran(SubStr(cLinha2,1,nX-1),'"',"")
				Else
					nX := At(",",cLinha2)
					nX := IIf(nX==0,Len(cLinha2),nX)
					cTag := PadL(SubStr(cLinha2,1,nX-1),18)
				EndIf
				cLinha2 := SubStr(cLinha2,nX+1)	
				oWS:oWSLctoAux:oWSLINHAS:oWSSPED_CTBPARTIDAAUXILIAR[noWS]:cCONTEUDO += cTag+IIF(nY<>Len(aTemp),"|","")
			Next nY
			oObj:IncRegua2(cFile+cExt+" Lidas: "+AllTrim(Str(nLinha,18)))
			If noWS >= 500
				If !oWs:CTBRazaoAuxiliar()
					Aviso("SPED",GetWscError(3),{"Ok"},3)
					lRetorno := .F.
				EndIf
				oWS := WSSPEDCtbMovimentos():New()
				oWS:cUSERTOKEN := "TOTVS"
				oWS:_URL       := AllTrim(cURL)+"/SPEDCTBMOVIMENTOS.apw"
				oWS:oWSLctoAux:cID_ENT    := cIdEnt
				oWS:oWSLctoAux:nOrdem     := MV_PAR04
				oWS:oWSLctoAux:cID_LAYOUT := cFile
				oWS:oWSLctoAux:dDTINI     := MV_PAR06
				oWS:oWSLctoAux:dDTFIM     := MV_PAR07
				oWS:oWSLctoAux:oWSLINHAS  := SPEDCTBMOVIMENTOS_ARRAYOFSPED_CTBPARTIDAAUXILIAR():New()
				noWS:=0					
			EndIf
			FT_FSkip()
		EndDo

		If noWS > 0
			If oWs:CTBRazaoAuxiliar()
				Aviso("SPED",GetWscError(3),{"Ok"},3)
				lRetorno := .F.	
			EndIf
		EndIf
	EndIf

	FT_FUse()
	FErase("\"+cFile+cExt)
EndIf

oWs := Nil

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ValidaPar2³ Rev.  ³Eduardo Nunes Cirqueira³ Data ³28.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar a digitacao dos parametros (SX1) da rotina         ³±±
±±³          ³ SPEDCTB_RA()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Variavel recebida por referencia que recebera a men- ³±±
±±³          ³       sagem de inconsistencia                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico: .T. se nao ha inconsistencia                        ³±±
±±³          ³        .F. se encontrou inconsistencia                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Totvs SPED Services Gateway                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidaPar2(cMsgValid)
                                
Local cMsgObrig := ""
Local cMsgIncon := ""

DEFAULT cMsgValid := ""

//
// Parametros Obrigatorios em Branco
//
If Empty(MV_PAR01)	;	cMsgObrig += "    Tipo Escrituracao, " 			+ CRLF	;	EndIf
If Empty(MV_PAR02)	;	cMsgObrig += "    Situacao Especial, " 			+ CRLF	;	EndIf
If Empty(MV_PAR03)	;	cMsgObrig += "    Numero Livro Geral, "			+ CRLF	;	EndIf
If Empty(MV_PAR04)	;	cMsgObrig += "    Numero Livro Auxiliar, "		+ CRLF	;	EndIf
If Empty(MV_PAR05)	;	cMsgObrig += "    Natureza do Livro, "			+ CRLF	;	EndIf
If Empty(MV_PAR06)	;	cMsgObrig += "    Periodo Inicial de Lcto, "	+ CRLF	;	EndIf
If Empty(MV_PAR07)	;	cMsgObrig += "    Periodo Final de Lcto, "		+ CRLF	;	EndIf


If !Empty(cMsgObrig)
	cMsgValid += "PARAMETROS QUE NAO PODEM FICAR EM BRANCO: " + CRLF
	cMsgValid += Left(cMsgObrig,Len(cMsgObrig)-2)
EndIf
  
//                         
// Outras Inconsistencias nos Parametros
//
If MV_PAR06 > MV_PAR07	//	"Periodo Inicial de Lcto" e "Periodo Final de Lcto"
	cMsgIncon += "    'Periodo Inicial de Lcto' esta maior que 'Periodo Final de Lcto'; " + CRLF
EndIf

If MV_PAR03 <= 0	//	"No. Livro Geral"
	cMsgIncon += "    'Numero Livro Geral' deve ser maior que 0 (zero); " + CRLF
EndIf

If MV_PAR04 <= 0	//	"No. Livro Auxiliar"
	cMsgIncon += "    'Numero Livro Auxiliar' deve ser maior que 0 (zero); " + CRLF
EndIf


// Juntando as outras Mensagens de Inconsistencias
If !Empty(cMsgIncon)
	If !Empty(cMsgValid)
		cMsgValid += CRLF + "OUTRAS INCONSISTENCIAS: " + CRLF
	Else
		cMsgValid += "INCONSISTENCIAS: " + CRLF
	EndIf

	cMsgValid += Left( cMsgIncon,Len(cMsgIncon)-2 )
EndIf

Return ( Len(cMsgValid)==0 )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SPEDCTB_LA ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 03/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo com as informacoes do Livro Auxiliar de contas a    ³±±
±±³          ³ Receber e Pagar (Cliente x Fornecedor) para o SPED Contabil.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SPEDCTB_LA()

Local aSays		 := {}
Local aButtons	 := {}

Local cArqDest
Local cDir

Local dDataIni
Local dDataFim
                    
Local nEntidade
Local nConvMoeda
Local nOpca		 := 0

Private cCadastro  := "SPED Contabil - Livro Auxiliar Cliente x Fornecedor"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros   ³
//³                                        ³
//³ mv_par01 // Data Inicial               ³
//³ mv_par02 // Data Final                 ³
//³ mv_par03 // Entidade                   ³
//³                     1-Cliente;         ³
//³                     2-Fornecedor;      ³
//³                     3-Ambas            ³
//³ mv_par04 // Conv. Moeda                ³
//³                        1-Geracao;      ³
//³                        2-Data Base;    ³
//³                        3-Vencimento;   ³
//³                        4-Final Periodo ³
//³ mv_par05 // Arquivo Destino            ³
//³ mv_par06 // Diretorio                  ³
//³                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("CTBSP4",.F.)

AADD(aSays,STR0010)		//	"Este programa tem como objetivo gerar o Livro Auxiliar"
AADD(aSays,STR0014)		//	"de Contas a Receber e/ou Contas a Pagar (Cliente x Fornecedor)"
	
AADD(aButtons, { 5,.T.,{|| Pergunte("CTBSP4",.T.) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons,, 150, 560 )

If nOpca == 1
	dDataIni   := mv_par01
	dDataFim   := mv_par02
	nEntidade  := mv_par03
	nConvMoeda := mv_par04
	cArqDest   := AllTrim(mv_par05)
	cDir       := AllTrim(mv_par06)
	Processa({|lEnd| CTBCliFor(dDataIni,dDataFim,nEntidade,nConvMoeda,cArqDest,cDir)},STR0004,STR0016)	//	"SPED Contabil - Razão Auxiliar" ## "Este programa tem como objetivo gerar o Livro Auxiliar Cliente x Fornecedor."
Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CTBCliFor  ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 03/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama a funcao AdmDirAux() que gera o Livro Auxiliar de contas a ³±±
±±³          ³ Receber e Pagar (Cliente x Fornecedor) para o SPED Contabil.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paramatros³ 01-dDataIni  : Data inicial para geracao das informacoes         ³±±
±±³          ³ 02-dDataFim  : Data final   para geracao das informacoes         ³±±
±±³          ³ 03-nEntidade : Indica se o Livro Auxiliar sera de contas a Rece- ³±±
±±³          ³                ber (Cliente), contas a Pagar (Fornecedor) ou     ³±±
±±³          ³                Ambas. Seu conteudo deve ser, respectivamente,    ³±±
±±³          ³                1, 2 ou 3.                                        ³±±
±±³          ³ 04-nConvMoeda: Indica qual a data utilizada para a conversao da  ³±±
±±³          ³                moeda. Conteudos:                                 ³±±
±±³          ³                1-Emissao; 2-Data Base; 3-Vencto; 4-Final Periodo ³±±
±±³          ³ 05-cArqDest  : Nome do arquivo de destino com as informacoes de  ³±±
±±³          ³                Contas a Receber e/ou Contas a Pagar.             ³±±
±±³          ³ 06-cDir      : Diretorio onde o arquivo sera criado              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTBCliFor(dDataIni,dDataFim,nEntidade,nConvMoeda,cArqDest,cDir)

Local aArea    := GetArea()

Local nHandle  := 0

Local lHeader  := .T.

Local cNewFile := ""
Local cDrive   := ""
Local cExt     := ""


cNewFile := cDir + cArqDest
			                                                  
// Separa cada item (Drive, Diretorio, Nome e Extensao) do arquivo informado
SplitPath(cNewFile,@cDrive,@cDir,@cArqDest,@cExt)

cDir     := cDrive + cDir
cArqDest += cExt
			
// Caso nao exista o diretorio informado, cria-lo
Makedir(cDir)
                                                  
// Se o arquivo informado existir, apaga-lo
FErase (cDir+cArqDest)
nHandle := FCreate(cDir+cArqDest,0)
                                        
If nHandle <> -1	//	Arquivo de destino criado com sucesso

	If Str(nEntidade,1) $ '13'	//	Cliente ou Ambas
		// Gera temporario com Titulos a Receber
		AdmDirAux(1,/*arqs. a excluir*/,"SA1",dDataIni,dDataFim,nConvMoeda)
            
		// Grava arquivo de destino
		GeraDest(nHandle,@lHeader)
   
		// Apaga o temporario utilizado anteriormente
		AdmDirAux(2)
	EndIf                                               

	If Str(nEntidade,1) $ '23'	//	Fornecedor ou Ambas
		// Gera temporario com Titulos a Pagar
		AdmDirAux(1,/*arqs. a excluir*/,"SA2",dDataIni,dDataFim,nConvMoeda)

		// Grava arquivo de destino
		GeraDest(nHandle,@lHeader)

		// Apaga o temporario utilizado anteriormente
		AdmDirAux(2)
	EndIf

	FClose(nHandle)
	
Else
	MsgAlert(STR0011)	//	"Arquivo nao pode ser criado"
EndIf

RestArea(aArea)
   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GeraDest   ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 03/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que grava efetivamente o arquivo de destino que foi       ³±±
±±³          ³ informado pelo usuario                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paramatros³ 01-nHandle: Resultado obtido na criacao do arquivo de destino    ³±±
±±³          ³             atraves da funcao FCreate().                         ³±±
±±³          ³ 02-lHeader: Indica se deve gerar o cabecalho do arquivo com o    ³±±
±±³          ³             nome de cada campo. Para conteudo .T. gerar, pois    ³±±
±±³          ³             trata-se do inicio do arquivo; para conteudo .F. nao ³±±
±±³          ³             gerar, pois trata-se da continuacao das informacoes  ³±±
±±³          ³             com as Contas a Pagar.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraDest(nHandle,lHeader)

Local aStruct

Local cAliasTmp
Local cFieldName := ""
Local cLinha

Local nCont
  
//
// Exemplo do arquivo gerado:
//
// 1a. linha (cabecalho - nome campos): CONTA,CODIGO,LOJA,DATAX,NUMERO,EMISSAO,VENCREA,VALOR,HISTOR,DC
// linha 2 a n (conteudo)             : "110101","001","01",31/01/08,"123",29/01/08,28/02/08,455.25,"HISTORICO 1","D"
//


cAliasTmp := "TRB"	//	Temporario com os Titulos a Receber ou a Pagar

If Select(cAliasTmp) > 0

	If (cAliasTmp)->(LastRec()) > 0

		aStruct := (cAliasTmp)->( DbStruct() )

		If lHeader
			lHeader := .F.		

			// Pega o nome de cada campo do temporario e cria uma string em "cFieldName"
			// Sera o cabecalho do arquivo do livro auxiliar
			For nCont := 1 to Len(aStruct)
				cFieldName += aStruct[nCont,1] + ","
			Next                                        

			// Retira a virgula do final da string
			cFieldName := Left(cFieldName,Len(cFieldName)-1)

			// Gravando o cabecalho (titulo dos campo) na 1a. linha do arquivo
			FWrite(nHandle,cFieldName+Chr(13)+Chr(10))
		EndIf
		
		ProcRegua((cAliasTmp)->(LastRec()))
		
		(cAliasTmp)->(DbGoTop())
          
		//
		// Percorre o temporario para gravar o seu conteudo no arquivo de destino, sendo que cada registro
		// do temporario correspondera a uma linha deste arquivo 
		//
		While ! (cAliasTmp)->(EOF())

			IncProc()
				
			cLinha := ''
			For nCont := 1 to Len(aStruct)
                            
				//	Acrescentar a virgula para separar o conteudo dos campos
				If nCont > 1
					cLinha += ','
				EndIf

				//
				// Todos os campos serao transformados em caracter para formarem 
				// a string em "cLinha"
				//
				// Pegar a posicao do campo aStruct[nCont,1] no temporario e buscar o seu
				// conteudo atraves de FieldGet() e armazena-lo em "cLinha"

				If aStruct[nCont,2] == "C"
					// Campo caracter deve ficar entre aspas duplas
					cLinha += '"'+(cAliasTmp)->(FieldGet( FieldPos(aStruct[nCont,1]) ))+'"'

				ElseIf aStruct[nCont,2] == "N"
					// Campos numericos serao transformados em caracter atraves de STR(), considerando-se 
					// as casas decimais (aStruct[nCont,4])
					cLinha += AllTrim( Str( (cAliasTmp)->(FieldGet( FieldPos(aStruct[nCont,1]) )) ,, aStruct[nCont,4] ) )

				ElseIf aStruct[nCont,2] == "D"
					cLinha += DtoC( (cAliasTmp)->(FieldGet( FieldPos(aStruct[nCont,1]) )) )
				EndIf
			Next
				
			If ! Empty(cLinha)
				// Grava o registro do temporario que esta em "cLinha"
				FWrite(nHandle,cLinha+Chr(13)+Chr(10))
			EndIf
				
			(cAliasTmp)->(DbSkip())
		EndDo
	EndIf
			
EndIf

Return

