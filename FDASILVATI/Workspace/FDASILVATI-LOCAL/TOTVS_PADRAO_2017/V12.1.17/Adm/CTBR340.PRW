#Include "Ctbr340.Ch"
#Include "PROTHEUS.Ch"

#DEFINE TAM_VALOR	16


// 17/08/2009 -- Filial com mais de 2 caracteres

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr340  ³ Autor ³ Cicero J. Silva   	³ Data ³ 01.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Cl.Valor / C.Custo            		 	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr340        											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR340()

Local aArea := GetArea()
Local oReport          

Local lOk := .T.
Local aCtbMoeda		:= {}
Local aSetOfBook
Local nDivide		:= 1

PRIVATE cTipoAnt	:= ""
PRIVATE cClVlAnt	:= ""
PRIVATE cPerg	 	:= "CTR340"
PRIVATE nomeProg  	:= "CTBR340"
PRIVATE oTRF1
PRIVATE oTRF2
PRIVATE oTRF3
PRIVATE oTRF4
PRIVATE aSelFil	    := {}
PRIVATE lTodasFil   := .f.
PRIVATE nTotdbt	:= 0
PRIVATE nTotcrt	:= 0


	If TRepInUse()
		
		Pergunte(cPerg,.T.) // Precisa ativar as perguntas antes das definicoes.
	
		If mv_par27 == 1 .And. Len( aSelFil ) <= 0
			aSelFil := AdmGetFil(@lTodasFil)
			If Len( aSelFil ) <= 0
				Return
			Endif
		EndIf 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
		//³ Gerencial -> montagem especifica para impressao)			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !ct040Valid(mv_par08) // Set Of Books
			lOk := .F.
		Else
		   aSetOfBook := CTBSetOf(mv_par08)		
		EndIf 

		If mv_par24 == 2			// Divide por cem
			nDivide := 100
		ElseIf mv_par24 == 3		// Divide por mil
			nDivide := 1000
		ElseIf mv_par24 == 4		// Divide por milhao
			nDivide := 1000000
		EndIf	

		If lOk
			aCtbMoeda  	:= CtbMoeda(mv_par10,nDivide) // Moeda?
		   If Empty(aCtbMoeda[1])
		      Help(" ",1,"NOMOEDA")
		      lOk := .F.
		   Endif
		Endif

		If lOk
			oReport := ReportDef(aSetOfBook,aCtbMoeda,nDivide)
			oReport:PrintDialog()
		EndIf
	Else
		CTBR340R3() // Executa versão anterior do fonte
	Endif
	
//Limpa os arquivos temporários 
CTBGerClean()
	
RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  01/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aCtbMoeda  - Matriz ref. a moeda                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef(aSetOfBook,aCtbMoeda,nDivide)

Local oReport
Local oBreak
Local oSClsValor
Local oSCtrCusto                        

Local cSayClVl		:= CtbSayApro("CTH")
Local cSayCusto		:= CtbSayApro("CTT")
Local cDesc1 		:= OemToAnsi(STR0001)+ Alltrim(Upper(cSayClVl))+" / "+ Alltrim(Upper(cSayCusto))	//"Este programa ira imprimir o Balancete de  "
Local cDesc2 		:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
LOCAL cString		:= "CTH"
Local titulo 		:= OemToAnsi(STR0003)+Alltrim(Upper(cSayClVl))+" / " +Alltrim(Upper(cSayCusto)) 	//"Balancete de Verificacao"

Local aTamCC		:= TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCVRes 	:= TAMSX3("CTH_RES")
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+mv_par10))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+mv_par10))

Local lMov 			:= IIF(mv_par18 == 1,.T.,.F.) // Imprime movimento ?
Local lPula			:= Iif(mv_par22==1,.T.,.F.) 
Local lNormal		:= Iif(mv_par21==1,.T.,.F.)
Local lNormalCVlr	:= Iif(mv_par20==1,.T.,.F.)
Local lPrintZero	:= Iif(mv_par23==1,.T.,.F.)
Local lSaltaSec		:= Iif(mv_par19==1,.T.,.F.)
Local cSegAte 	   	:= mv_par13 // Imprimir ate o Segmento?
Local nDigitAte		:= 0
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cMascClVl		:= IIF (Empty(aSetOfBook[8]),"",RetMasCtb(aSetOfBook[8],@cSepara1) )//Mascara da Classe de Valor
Local cMascCC		:= IIF (Empty(aSetOfBook[6]),GetMv("MV_MASCCUS"),RetMasCtb(aSetOfBook[6],@cSepara2))// Mascara do Centro de Custo
Local cPicture 		:= aSetOfBook[4]
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par10)
Local cDescMoeda 	:= aCtbMoeda[2]

Local bCondCUSTO := {|| IIF(cArqTmp->TIPOCC=="1","","  ")+EntidadeCTB(cArqTmp->CUSTO,0,0,20,.F.,cMascCC,cSepara2,,,,,.F.) }
Local bCondCCRES := {|| IIF(cArqTmp->TIPOCC=="1",	EntidadeCTB(cArqTmp->CUSTO,0,0,20,.F.,cMascClvl,cSepara2,,,,,.F.),;
	  										"  " + EntidadeCTB(cArqTmp->CCRES,0,0,20,.F.,cMascClvl,cSepara2,,,,,.F.) ) }

Local cCLVL,cCLVLRES

Local lColDbCr 		:= .T. // Disconsider cTipo in ValorCTB function, setting cTipo to empty

oReport := TReport():New(nomeProg,titulo,cPerg,{|oReport| ReportPrint(oReport,aSetOfBook,cDescMoeda,cSayClVl,cSayCusto,nDivide)},cDesc1+cDesc2)
oReport:ParamReadOnly()

If lMov
	oReport:SetLandScape(.T.)
Else
	oReport:SetPortrait(.T.)
EndIf

// Sessao 1
oSClsValor := TRSection():New(oReport,CtbsayApro("CTH") ,{"cArqTmp"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)
oSClsValor:SetLineStyle()
oSClsValor:SetNoFilter({"cArqTmp", "CTH"})

TRCell():New(oSClsValor,"CLVL"		,"cArqTmp",STR0021	,/*Picture*/,aTamClVl[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CLVL ,,,20,.F.,cMascClVl,cSepara1,,,,,.F.) }) //"Codigo"
TRCell():New(oSClsValor,"CLVLRES"	,"cArqTmp",STR0028  ,/*Picture*/,aTamCVRes[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CLVL ,0,0,20,.F.,cMascClVl,cSepara1,,,,,.F.) }) //"Codigo reduzido"
TRCell():New(oSClsValor,"DESCCLVL"	,"cArqTmp",STR0022	,/*Picture*/,nTamClVl		,/*lPixel*/,/*{|| }*/)                                    //"Descricao"

If lNormalCVlr
	oSClsValor:Cell("CLVLRES"	):Disable()
Else
	oSClsValor:Cell("CLVL"		):Disable() 
EndIf

If lSaltaSec
	oSClsValor:SetPageBreak(.T.)
EndIf

// Sessao 2
oSCtrCusto := TRSection():New(oSClsValor,cSayCusto,{"cArqTmp","CTT"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)
oSCtrCusto:SetTotalInLine(.F.)
oSCtrCusto:SetHeaderPage()
oSCtrCusto:SetNoFilter({"cArqTmp", "CTT"})

TRCell():New(oSCtrCusto,"CUSTO"		,"cArqTmp",STR0021		,/*Picture*/,aTamCC[1]+20		,/*lPixel*/, bCondCUSTO )// Codigo da Conta
TRCell():New(oSCtrCusto,"CCRES"		,"cArqTmp",STR0028		,/*Picture*/,aTamCCRes[1]	,/*lPixel*/, bCondCCRES )// Codigo Reduzido da Conta
TRCell():New(oSCtrCusto,"DESCCC"	,"cArqTmp",STR0022 		,/*Picture*/,nTamCC			,/*lPixel*/,/*{|| }*/)

If cPaisLoc == "RUS"
	TRCell():New(oSCtrCusto,"SALDOANT"	,"cArqTmp",STR0023     	,/*Picture*/,TAM_VALOR+2	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOANT ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->CCNORMAL,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Saldo Anterior
	TRCell():New(oSCtrCusto,"SALDODEB"	,"cArqTmp",STR0024     	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDODEB ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->CCNORMAL,,,,,,lPrintZero,.F.,lColDbCr)},"RIGHT",,"RIGHT")// Debito
	TRCell():New(oSCtrCusto,"SALDOCRD"	,"cArqTmp",STR0025  	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOCRD ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->CCNORMAL,,,,,,lPrintZero,.F.,lColDbCr)},"RIGHT",,"RIGHT")// Credito
	TRCell():New(oSCtrCusto,"MOVIMENTO"	,"cArqTmp",STR0026 		,/*Picture*/,TAM_VALOR+2	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->CCNORMAL,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Movimento do Periodo
	TRCell():New(oSCtrCusto,"SALDOATU"	,"cArqTmp",STR0027     	,/*Picture*/,TAM_VALOR+2	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOATU ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->CCNORMAL,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Saldo Atual
Else
	TRCell():New(oSCtrCusto,"SALDOANT"	,"cArqTmp",STR0023     	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOANT ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->TIPOCC,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Saldo Anterior
	TRCell():New(oSCtrCusto,"SALDODEB"	,"cArqTmp",STR0024     	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDODEB ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->TIPOCC,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Debito
	TRCell():New(oSCtrCusto,"SALDOCRD"	,"cArqTmp",STR0025  	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOCRD ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->TIPOCC,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Credito
	TRCell():New(oSCtrCusto,"MOVIMENTO"	,"cArqTmp",STR0026 		,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->TIPOCC,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Movimento do Periodo
	TRCell():New(oSCtrCusto,"SALDOATU"	,"cArqTmp",STR0027     	,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOATU ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->TIPOCC,,,,,,lPrintZero,.F.)},"RIGHT",,"RIGHT")// Saldo Atual
EndIf

If lNormal //Se Imprime Codigo Reduzido
	oSCtrCusto:Cell("CCRES"):Disable()
Else
	oSCtrCusto:Cell("CUSTO"):Disable()	
EndIf

If !lMov //Nao Imprime Coluna Movimento!!
	oSCtrCusto:Cell("MOVIMENTO"):Disable()	
EndIf

oSCtrCusto:SetTotalText({|| STR0020 + cSayClVl + " : " + IIF(lNormalCVlr,cCLVL,cCLVLRES) })

oSCtrCusto:OnPrintLine( {|| ( IIf( lPula .And. (cTipoAnt == "1" .Or. (cArqTmp->TIPOCC == "1" .And. cTipoAnt == "2")), oReport:SkipLine(),NIL),;
								 cTipoAnt := cArqTmp->TIPOCC;
							)  })

oSCtrCusto:SetLineCondition({|| cCLVL := cArqTmp->CLVL, cCLVLRES := cArqTmp->CLVLRES, f340Fil(cSegAte, nDigitAte,cMascCC) })

oBreak:= TRBreak():New(oSCtrCusto,{ || cArqTmp->CLVL},,.F.)

oBreak:OnBreak({ || nTotdbt := oTRF1:GetValue(),nTotcrt := oTRF2:GetValue() })

//TRFunction():New(oSCtrCusto:Cell("SALDODEB"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || f340Soma("D",cSegAte) },.T.,.T.,.F.,oSCtrCusto)

oTRF1 := TRFunction():New(oSCtrCusto:Cell("SALDODEB"),nil,"SUM",oBreak,/*Titulo*/,/*cPicture*/,{ || f340Soma("D",cSegAte) },.T.,.F.,.F.,oSCtrCusto)
oTRF1:disable()
		TRFunction():New(oSCtrCusto:Cell("SALDODEB"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ValorCTB(nTotdbt,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) },.T.,.F.,.F.,oSCtrCusto)

//TRFunction():New(oSCtrCusto:Cell("SALDOCRD"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || f340Soma("C",cSegAte) },.T.,.T.,.F.,oSCtrCusto)
oTRF2 := TRFunction():New(oSCtrCusto:Cell("SALDOCRD"),nil,"SUM",oBreak,/*Titulo*/,/*cPicture*/,{ || f340Soma("C",cSegAte) },.T.,.F.,.F.,oSCtrCusto)
oTRF2:disable()
		 TRFunction():New(oSCtrCusto:Cell("SALDOCRD"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ValorCTB(nTotcrt,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) },.T.,.F.,.F.,oSCtrCusto)

oReport:SetTotalText(STR0018)		//"T O T A I S  D O  P E R I O D O: "

// Total geral

If cPaisLoc == "RUS"
	TRFunction():New(oSCtrCusto:Cell("DESCCC"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || "" },.F.,.T.,.F.,oSCtrCusto)
	TRFunction():New(oSCtrCusto:Cell("SALDOANT"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || "" },.F.,.T.,.F.,oSCtrCusto)
EndIf

oTRF3 := TRFunction():New(oSCtrCusto:Cell("SALDODEB"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || f340Soma("D",cSegAte) },.F.,.F.,.F.,oSCtrCusto)
oTRF3:disable()
		TRFunction():New(oSCtrCusto:Cell("SALDODEB"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || ValorCTB(oTRF3:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) },.F.,.T.,.F.,oSCtrCusto)

oTRF4 := TRFunction():New(oSCtrCusto:Cell("SALDOCRD"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || f340Soma("C",cSegAte) },.F.,.F.,.F.,oSCtrCusto)
oTRF4:disable()
		TRFunction():New(oSCtrCusto:Cell("SALDOCRD"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || ValorCTB(oTRF4:GetValue(),,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) },.F.,.T.,.F.,oSCtrCusto)


Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  14/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,aSetOfBook,cDescMoeda,cSayClVl,cSayCusto,nDivide)

Local oSClassseVlr	:= oReport:Section(1)
Local oSCtrCusto 	:= oReport:Section(1):Section(1)

Local cArqTmp		:= ""
Local cTipo			:= ""
Local cConta		:= Space(Len(CriaVar("CT1_CONTA")))
Local cItem  		:= Space(Len(CriaVar("CTD_ITEM")))                  

Local dDataFim 		:= mv_par02
Local lImpAntLP		:= Iif(mv_par25 == 1,.T.,.F.)
Local lVlrZerado	:= Iif(mv_par09==1,.T.,.F.) 
Local lPrintZero	:= Iif(mv_par23==1,.T.,.F.)
Local dDataLP  		:= mv_par26
Local l132			:= IIF(mv_par18 == 1,.F.,.T.)// Se imprime saldo movimento do periodo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza titulo do relatorio: Analitico / Sintetico			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par07 == 1
		titulo :=	OemToAnsi(STR0006)+ Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto)) 	//"BALANCETE ANALITICO DE  "
	ElseIf mv_par07 == 2                                  
		titulo :=	OemToAnsi(STR0007) + Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto))	//"BALANCETE SINTETICO DE  "
	ElseIf mv_par07 == 3
		titulo :=	OemToAnsi(STR0008) + Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto))	//"BALANCETE DE  "
	EndIf
	
	titulo += 	OemToAnsi(STR0009) + DTOC(mv_par01) + OemToAnsi(STR0010) + Dtoc(mv_par02) + OemToAnsi(STR0011) + cDescMoeda
	
	If mv_par12 > "1"
		titulo += " (" + Tabela("SL", mv_par12, .F.) + ")"
	Endif
	
	oReport:SetTitle(titulo)
	oReport:SetPageNumber(mv_par11) //mv_par11	-	Pagina Inicial
	oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,oReport:Title(),,,,,oReport) } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Arquivo Temporario para Impressao	    				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				 mv_par01,mv_par02,"CTW","",cConta,cConta,mv_par05,mv_par06,cItem,cItem,;
				  mv_par03,mv_par04,mv_par10,mv_par12,aSetOfBook,mv_par14,;
				   mv_par15,mv_par16,mv_par17,l132,.F.,2,"CTH",lImpAntLP,dDataLP,nDivide,lVlrZerado,;
					/*cFiltroEnt*/,/*cCodFilEnt*/, /*cSegmentoG*/,/*cSegIniG*/,/*cSegFimG*/,/*cFiltSegmG*/,/*lUsGaap*/,/*cMoedConv*/,;
						/*cConsCrit*/,/*dDataConv*/,/*nTaxaConv*/,/*aGeren*/,/*lImpMov*/,/*lImpSint*/,oSClassseVlr:GetAdvplExp(),;
						,,,,,,,,,,,aSelFil,,,,,,,,,lTodasFil)},;				
				    OemToAnsi(OemToAnsi(STR0014)),;  //"Criando Arquivo Tempor rio..."
					 OemToAnsi(STR0003)+Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto)))     //"Balancete Verificacao "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao do relatorio                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
	If Select("cArqTmp") <= 0
		Return
	Endif				

  	dbSelectArea("cArqTmp")
	dbGotop()

	oSCtrCusto:SetParentFilter( { |cParam| cArqTmp->CLVL == cParam },{ || cArqTmp->CLVL })// SERVE PARA IMPRIMIR O TITULO DA SECAO PAI
		
	//Desabilita o filtro de usuario
	oReport:NoUserFilter()

	oSClassseVlr:SetRelation({|| xFilial("CTT")+cArqTmp->CUSTO},"CTT",1,.T.)
	oSClassseVlr:SetRelation({|| xFilial("CTH")+cArqTmp->CLVL },"CTH",1,.T.)
	
	oSClassseVlr:Print()
	
dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())

dbselectArea("CT2")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f340Soma  ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR380                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f340Soma(cTipo,cSegAte)

Local nRetValor		:= 0

	If mv_par07 == 1					// So imprime Sinteticas - Soma Sinteticas
		If cArqTmp->TIPOCC == "1" .And. cArqTmp->NIVEL1
			If cTipo == "D"
				nRetValor := cArqTmp->SALDODEB
			ElseIf cTipo == "C"
				nRetValor := cArqTmp->SALDOCRD
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If cArqTmp->TIPOCC == "2"
				If cTipo == "D"
					nRetValor := cArqTmp->SALDODEB
				ElseIf cTipo == "C"
					nRetValor := cArqTmp->SALDOCRD
				EndIf
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If cArqTmp->TIPOCC == "1" .And. cArqTmp->NIVEL1
				If cTipo == "D"
					nRetValor := cArqTmp->SALDODEB
				ElseIf cTipo == "C"
					nRetValor := cArqTmp->SALDOCRD
				EndIf
			EndIf
    	Endif
	EndIf                     

Return nRetValor                                                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f340Fil   ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f340Fil(cSegAte, nDigitAte,cMascCC)

Local lDeixa	:= .T.
Local nCont    := 0

	If mv_par07 == 1					// So imprime Sinteticas
		If cArqTmp->TIPOCC == "2"
			lDeixa := .F.
		EndIf
	ElseIf mv_par07 == 2				// So imprime Analiticas
		If cArqTmp->TIPOCC == "1"
			lDeixa := .F.
		EndIf
	EndIf

	// Verifica Se existe filtragem Ate o Segmento
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		For nCont := 1 to Val(cSegAte)
			nDigitAte += Val(Subs(cMascCC,nCont,1))	
		Next
		If Len(Alltrim(cArqTmp->CUSTO)) > nDigitAte
			lDeixa := .F.
		Endif
	EndIf

dbSelectArea("cArqTmp")

Return (lDeixa)

/*

------------------------------------------------------- RELESE 4 ---------------------------------------------------------------

*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr340R3³ Autor ³ Simone Mie Sato   	³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Cl.Valor / C.Custo            		 	 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr340R3      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr340R3()

Local aSetOfBook
Local aCtbMoeda		:= {}
Local cSayClVl		:= CtbSayApro("CTH")
Local cSayCusto		:= CtbSayApro("CTT")
Local cDesc1 		:= OemToAnsi(STR0001)+ Alltrim(Upper(cSayClVl))+" / "+ Alltrim(Upper(cSayCusto))	//"Este programa ira imprimir o Balancete de  "
Local cDesc2 		:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
LOCAL wnRel
LOCAL cString		:= "CTH"
Local titulo 		:= OemToAnsi(STR0003)+Alltrim(Upper(cSayClVl))+" / " +Alltrim(Upper(cSayCusto)) 	//"Balancete de Verificacao"
Local lRet			:= .T.
Local nDivide		:= 1

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR340"
PRIVATE aReturn 	:= { OemToAnsi(STR0015), 1,OemToAnsi(STR0016), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"

PRIVATE nomeProg  	:= "CTBR340"
PRIVATE Tamanho		:="M"

li 			:= 80
m_pag		:= 1

Pergunte("CTR340",.F.)
If mv_par27 == 1 .And. Len( aSelFil ) <= 0
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0
		Return
	Endif
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		     ³
//³ mv_par01				// Data Inicial              	       		 ³
//³ mv_par02				// Data Final                         		 ³
//³ mv_par03				// Cl.Valor Inicial                   		 ³
//³ mv_par04				// Cl.Valor Final				  			 ³
//³ mv_par05				// C.Custo Inicial                     	 	 ³
//³ mv_par06				// C.Custo Final					   		 ³
//³ mv_par07				// Imprime C.Custo:Sintet/Analit/Ambas       ³
//³ mv_par08				// Set Of Books				    	  		 ³
//³ mv_par09				// Saldos Zerados?			     	  		 ³
//³ mv_par10				// Moeda?          			     	  		 ³
//³ mv_par11				// Pagina Inicial  		     		  		 ³
//³ mv_par12				// Saldos? Reais / Orcados	/Gerenciais	  	 ³
//³ mv_par13				// Imprimir ate o Segmento?			   	 	 ³
//³ mv_par14				// Filtra Segmento?					   		 ³
//³ mv_par15				// Conteudo Inicial Segmento?		   		 ³
//³ mv_par16				// Conteudo Final Segmento?		       	 	 ³
//³ mv_par17				// Conteudo Contido em?				  		 ³
//³ mv_par18				// Imprime Movimento do Mes           		 ³
//³ mv_par19				// Pula Pagina                        		 ³
//³ mv_par20				// Imprime Cod. Cl.Valor? Normal/Reduzido	 ³
//³ mv_par21				// Imprime Cod. C.Custo? Normal/Reduzido	 ³
//³ mv_par22				// Salta linha sintetica?              		 ³
//³ mv_par23 				// Imprime Valor 0.00?                	  	 ³
//³ mv_par24 				// Divide por?                         		 ³
//³ mv_par25				// Posicao Ant. L/P? Sim / Nao        		 ³
//³ mv_par26				// Data Lucros/Perdas?                 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnRel	:= "CTBR340"            //Nome Default do relatorio em Disco
wnRel := SetPrint(cString,wnRel,cPerg,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par08)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par08)
Endif
                                                                         
If mv_par24 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par24 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par24 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par10,nDivide)
	If Empty(aCtbMoeda[1])                        
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet
	dbClearFilter()
	Return
EndIf

If mv_par18 == 1	// Se imprime saldo movimento do periodo -> tamanho relatorio = 220
	tamanho := "G"
EndIf	
/*
If ! lExterno
	SetDefault(aReturn,cString,,,Tamanho,If(Tamanho="G",2,1))
Endif
*/
If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| CTR340Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayCusto,cSayClVl,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR340IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 22.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete Cl.Valor / C.C.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTR34OImp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayCusto³±±
±±³          ³ cSayClVl,nDivide)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd   	 = Acao do CodeBlock                              ³±±
±±³			 ³ wnRel  	 = Titulo do Relatorio					          ³±±
±±³			 ³ cString	 = Mensagem					                	  ³±±
±±³			 ³ aSetOfBook= Registro de Config. Livros   		          ³±±
±±³			 ³ aCtbMoeda2= Registro ref. a moeda escolhida                ³±±
±±³			 ³ cSayCusto = Descricao do C.Custo							  ³±±
±±³			 ³ cSayClVl  = Descricao da Cl.Valor utilizada pelo usuario.  ³±±
±±³			 ³ nDivide   = Fator de divisao                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR340Imp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayCusto,cSayClVl,nDivide)

Local CbTxt		 		:= Space(10)
Local CbCont			:= 0
Local limite			:= 132
Local cabec1  			:= ""
Local cabec2			:= ""
Local cPicture
Local cDescMoeda
Local cMascCC  			:= ""
Local cMascClVl			:= ""           
Local cSepara1			:= ""
Local cSepara2			:= ""
Local lFirstPage		:= .T.
Local nDecimais  	
Local nTotCCDeb			:= 0
Local nTotCCCrd			:= 0
Local cClVlAnt			:= ""
Local cCVResAnt			:= ""
Local l132				:= .T.
Local aColunas
Local nTamConta			:= Len(CriaVar("CT1_CONTA"))
Local nTamItem			:= Len(CriaVar("CTD_ITEM"))
Local cConta			:= Space(nTamConta)
Local cItem  			:= Space(nTamItem)                  
Local nDigitAte			:= 0
Local cSegAte 	    	:= mv_par13
Local cArqTmp   		:= ""
Local nTotCVDeb			:= 0
Local nTotCVCrd			:= 0
Local lPula				:= Iif(mv_par22==1,.T.,.F.) 
Local lPrintZero		:= Iif(mv_par23==1,.T.,.F.)
Local lImpAntLP			:= Iif(mv_par25 == 1,.T.,.F.)
Local lNormal			:= Iif(mv_par21==1,.T.,.F.)
Local dDataLP  			:= mv_par26
Local dDataFim 			:= mv_par02
Local lJaPulou			:= .F.
Local lVlrZerado		:= Iif(mv_par09==1,.T.,.F.) 
Local nCont				:= 0
Local cTipo             := ""

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par10)

//Mascara da Classe de Valor
If Empty(aSetOfBook[8])
	cMascClVl :=  ""
Else
	cMascClVl := RetMasCtb(aSetOfBook[8],@cSepara1)
EndIf

// Mascara do Centro de Custo
If Empty(aSetOfBook[6])
	cMascCC :=  GetMv("MV_MASCCUS")
Else
	cMascCC := RetMasCtb(aSetOfBook[6],@cSepara2)
EndIf

cPicture 		:= aSetOfBook[4]

If mv_par18 == 1 // Se imprime saldo movimento do periodo
	cabec1 := OemToAnsi(STR0004)  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |    DEBITO     |    CREDITO   | MOVIMENTO DO PERIODO |   SALDO ATUAL    |"
	tamanho := "G"
	limite	:= 220        
	l132	:= .F.
Else	
	cabec1 := OemToAnsi(STR0005)  //"|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |      DEBITO    |      CREDITO   |   SALDO ATUAL     |"
Endif                                   

If ! lExterno
	SetDefault(aReturn,cString,,,Tamanho,If(Tamanho="G",2,1))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par07 == 1
	Titulo:=	OemToAnsi(STR0006)+ Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto)) 	//"BALANCETE ANALITICO DE  "
ElseIf mv_par07 == 2                                  
	Titulo:=	OemToAnsi(STR0007) + Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto))	//"BALANCETE SINTETICO DE  "
ElseIf mv_par07 == 3
	Titulo:=	OemToAnsi(STR0008) + Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto))	//"BALANCETE DE  "
EndIf

Titulo += 	OemToAnsi(STR0009) + DTOC(mv_par01) + OemToAnsi(STR0010) + Dtoc(mv_par02) + ;
				OemToAnsi(STR0011) + cDescMoeda

If mv_par12 > "1"			
	Titulo += " (" + Tabela("SL", mv_par12, .F.) + ")"
Endif


#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CLVL  			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_SALDO_ANT     	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_VLR_DEBITO    	8
#DEFINE 	COL_SEPARA5			9 
#DEFINE 	COL_VLR_CREDITO   	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_MOVIMENTO 		12
#DEFINE 	COL_SEPARA7			13                                                                                       
#DEFINE 	COL_SALDO_ATU 		14
#DEFINE 	COL_SEPARA8			15

If l132
	aColunas := { 000,001, 024, 025, 057,058, 077, 078, 094, 095, 111, , , 112, 131 }
Else
	aColunas := { 000,001, 030, 032, 080,082, 112, 114, 131, 133, 151, 153, 183,185,219}
Endif
                                                      
m_pag := mv_par11
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTW","",cConta,cConta,mv_par05,mv_par06,cItem,cItem,;
				mv_par03,mv_par04,mv_par10,mv_par12,aSetOfBook,mv_par14,;
				mv_par15,mv_par16,mv_par17,l132,.F.,2,"CTH",lImpAntLP,dDataLP,nDivide,lVlrZerado,;
				,,,,,,,,,,,,,,,,,,,,,,,,,,aSelFil,,,,,,,,,lTodasFil)},;				
				OemToAnsi(OemToAnsi(STR0014)),;  //"Criando Arquivo Tempor rio..."
				OemToAnsi(STR0003)+Alltrim(Upper(cSayClVl)) + " / " + Alltrim(Upper(cSayCusto)))     //"Balancete Verificacao "
				
// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	For nCont := 1 to Val(cSegAte)
		nDigitAte += Val(Subs(cMascCC,nCont,1))	
	Next
EndIf		

If Select("cArqTmp") <= 0
	Return
Endif				
							
dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	Return
Endif

SetRegua(RecCount())

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0017)   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par07 == 1					// So imprime Sinteticas
		If TIPOCC == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par07 == 2				// So imprime Analiticas
		If TIPOCC == "1"
			dbSkip()
			Loop
		EndIf
	EndIf
	

	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(CUSTO)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf
	

	************************* ROTINA DE IMPRESSAO *************************
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                 

	If (cClVlAnt <> cArqTmp->CLVL) .And. ! Empty(cClVlAnt)
		@li,00 PSAY	Replicate("-",limite)
		li++
		@li,0 PSAY "|"          			
		@li, 20 PSAY OemToAnsi(STR0020)+ Upper(cSayClVl)+ " : " 		//"T O T A I S  "			
		If mv_par20 == 2 .and. cArqTmp->TIPOCLVL == "2" //Se Imprime cod. reduzido da Cl.Valor e for analitica
			EntidadeCTB(cCVResAnt,li,60,20,.F.,cMascClVl,cSepara1)			
		Else //Se Imprime cod. normal da Cl.Valor
			EntidadeCTB(cClVlAnt,li,55,20,.F.,cMascClVl,cSepara1)					
		Endif 			
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		ValorCTB(nTotCVDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		ValorCTB(nTotCVCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)			
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		nTotCVDeb := 0
		nTotCVCrd := 0                     
		li++                             
	Endif	  
	
	If mv_par19 == 1 .And. ! Empty(cClVlAnt)
		If cClVlAnt <> cArqTmp->CLVL //Se a Cl.Valor for diferente da Cl.Valor anterior.
			li 	:= 60
		EndIf
	Endif
	
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                        
	
	//Se mudar de Classe de Valor
	If CLVL  <> cClVlAnt
		//Imprime titulo da Classe de Valor
		@li,00 PSAY REPLICATE("-",limite)					
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_CLVL]+4 PSAY Upper(cSayClVl)+ " : " 
		If mv_par20 == 2  //Se Imprime cod. Reduzido 
			EntidadeCTB(CLVLRES,li,aColunas[COL_CLVL]+20,20,.F.,cMascClVl,cSepara1)			
		Else                                                                                
			EntidadeCTB(CLVL,li,aColunas[COL_CLVL]+20,20,.F.,cMascClVl,cSepara1)			
		Endif		
		@ li,aColunas[COL_SEPARA8] PSAY "|"		
		li++                                               
		@li,00 PSAY REPLICATE("-",limite)					
		li++
	Endif
	
	@ li,aColunas[COL_SEPARA1] PSAY "|"
	If lNormal //Codigo Normal
		If TIPOCC == '1'   
			EntidadeCTB(CUSTO,li,aColunas[COL_CLVL],20,.F.,cMascCC,cSepara2)		
		Else  //desloca 2 posicoes                                                                          
			EntidadeCTB(CUSTO,li,aColunas[COL_CLVL]+2,20,.F.,cMascCC,cSepara2)		
		EndIf
	Else	//Codigo Normal		
		If TIPOCC == '1'
			EntidadeCTB(CUSTO,li,aColunas[COL_CLVL],20,.F.,cMascClvl,cSepara2)
		Else //desloca 2 posicoes                                                                      
			EntidadeCTB(CCRES,li,aColunas[COL_CLVL]+2,20,.F.,cMascClvl,cSepara2)
		EndIf		
	Endif	
	@ li,aColunas[COL_SEPARA2] PSAY "|"
	@ li,aColunas[COL_DESCRICAO] PSAY Substr(cArqTmp->DESCCC,1,31)
	@ li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(SALDOANT,li,aColunas[COL_SALDO_ANT],17,nDecimais,.T.,cPicture,TIPOCC , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(SALDODEB,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,TIPOCC , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(SALDOCRD,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,TIPOCC , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	If !l132
		ValorCTB(MOVIMENTO,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,TIPOCC , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"	
	Endif
	ValorCTB(SALDOATU,li,aColunas[COL_SALDO_ATU],17,nDecimais,.T.,cPicture,TIPOCC , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	lJaPulou := .F.
	If lPula .And. TIPOCC == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		If !l132  
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			@ li,aColunas[COL_SEPARA8] PSAY "|"
		Else
			@ li,aColunas[COL_SEPARA8] PSAY "|"
		EndIf	
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf			

	************************* FIM   DA  IMPRESSAO *************************

	If mv_par07 == 1					// So imprime Sinteticas - Soma Sinteticas
		If TIPOCC == "1"
			If NIVEL1
				nTotCCDeb += SALDODEB
				nTotCCCrd += SALDOCRD
				nTotCVDeb += SALDODEB
				nTotCVCrd += SALDOCRD				
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If TIPOCC == "2"
				nTotCCDeb += SALDODEB
				nTotCCCrd += SALDOCRD
				nTotCVDeb += SALDODEB
				nTotCVCrd += SALDOCRD					
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If TIPOCC == "1"
				If NIVEL1
					nTotCCDeb += SALDODEB
					nTotCCCrd += SALDOCRD
					nTotCVDeb += SALDODEB
					nTotCVCrd += SALDOCRD									
				EndIf
			EndIf
    	Endif
	EndIf                     
	cClVlAnt 	:= cArqTmp->CLVL
	cCVResAnt	:= cArqTmp->CLVLRES
	cTipo	    := cArqTmp->TIPOCLVL
	
	dbSkip()	
	If lPula .And. TIPOCLVL == "1" 			// Pula linha entre sinteticas
		If !lJaPulou
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			If !l132  
				@ li,aColunas[COL_SEPARA7] PSAY "|"
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			Else
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			EndIf	
			li++
		EndIf	
	EndIf

	
EndDO

If li != 80

	If li > 50
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,cabec2,dDataFim,Titulo,,"2",Tamanho)
	Endif                        
	
	//Imprime o total do ultimo item a ser impresso.
	@li,00 PSAY	Replicate("-",limite)
	li++
	@li,0 PSAY "|"          			
	@li, 20 PSAY OemToAnsi(STR0020)+ Upper(cSayClVl)+ " : " 		//"T O T A I S  "
	If mv_par20 == 2 .and. cTipo == "2"	//Se Imprime cod. reduzido da Cl.Valor e for analitica
		EntidadeCTB(cCVResAnt,li,60,20,.F.,cMascClVl,cSepara1)			
	Else //Se Imprime cod. normal do C.Custo
		EntidadeCTB(cClVlAnt,li,55,20,.F.,cMascClVl,cSepara1)					
	Endif 
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(nTotCVDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"
	ValorCTB(nTotCVCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)			
	@ li,aColunas[COL_SEPARA6] PSAY "|"
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	li++
	nTotCVDeb := 0
	nTotCVCrd := 0      
	
	IF li != 80 .And. !lEnd
		@li,00 PSAY REPLICATE("-",limite)
		li++
		@li,0 PSAY "|"          			
		@li, 39 PSAY OemToAnsi(STR0018)  		//"T O T A I S  D O  P E R I O D O : "
		@ li,aColunas[COL_SEPARA4] PSAY "|"	
		ValorCTB(nTotCCDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1" , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		ValorCTB(nTotCCCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2" , , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		li++
		@li,00 PSAY REPLICATE("-",limite)
		li++
		@li,0 PSAY " "
		If !lExterno
			roda(CbCont,CbTxt,"M")
			dbClearFilter()
		EndIf		
	EndIF

EndIf

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnRel)
EndIf

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())
dbselectArea("CT2")

MS_FLUSH()

