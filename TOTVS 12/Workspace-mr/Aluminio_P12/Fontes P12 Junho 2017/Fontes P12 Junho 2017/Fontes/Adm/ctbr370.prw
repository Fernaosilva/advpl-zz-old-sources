#INCLUDE "CTBR370.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE TAM_VALOR		16

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR370  ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 04.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Comparativo de Tp Saldos (CCusto, Item ou Classe Valor)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR370()    								                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       								                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      								                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum										                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbR370()

Local aSetOfBook
Local aCtbMoeda		:= {}

Local lRet			:= .T.
Local nDivide		:= 1
Local lSchedule		:= IsBlind()
Local nPos			:= 0
Local nDigitos		:= 0
Local cCodMasc


PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR370"
PRIVATE aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeProg	:= "CTBR370"
PRIVATE cTipoAnt	:= ""
PRIVATE oFT1
PRIVATE oFT2
PRIVATE nTotSld1
PRIVATE nTotSld2

If TRepInUse()

	If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
		Return
	EndIf
	
	AcertaSXD( lSchedule )
	
	Pergunte("CTR370" , !lSchedule )
	
	DO CASE
	CASE mv_par03 == 1
		cString := "CTT"
	CASE mv_par03 == 2
		cString := "CTD"
	CASE mv_par03 == 3
		cString := "CTH"	
	ENDCASE
	
	If !ct040Valid(mv_par07)
		lRet := .F.
	Else
	   aSetOfBook := CTBSetOf(mv_par07)
	Endif
	
	If lRet
		If mv_par20 == 2			// Divide por cem
			nDivide := 100
		ElseIf mv_par20 == 3		// Divide por mil
			nDivide := 1000
		ElseIf mv_par20 == 4		// Divide por milhao
			nDivide := 1000000
		EndIf	

		aCtbMoeda  	:= CtbMoeda(mv_par09,nDivide)
		If Empty(aCtbMoeda[1])
			If ! lSchedule
	      	Help(" ",1,"NOMOEDA")
	  		EndIf
	      lRet := .F.
	   Endif

		If lRet .And. !Empty(mv_par14)			//// FILTRA O SEGMENTO Nº
			If Empty(mv_par07)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
		      If ! lSchedule
					HELP("",1,"CTM_CODIGO")
				EndIf
				lRet := .F.
			Endif
			cCodMasc		:= aSetOfBook[ mvpar03+5 ]
			dbSelectArea("CTM")
			dbSetOrder(1)
			If MsSeek(xFilial()+cCodMasc)
				While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
					nPos += Val(CTM->CTM_DIGITO)
					If CTM->CTM_SEGMEN == STRZERO(val(mv_par14),2)
						nPos -= Val(CTM->CTM_DIGITO)
						nPos ++
						nDigitos := Val(CTM->CTM_DIGITO)
						Exit
					EndIf
					dbSkip()
				EndDo
			Else             
				If ! lSchedule
					HELP("",1,"CTN_CODIGO")
				EndIf
				lRet := .F.
			EndIf
		EndIf
		
      If lRet
			oReport := ReportDef(aCtbMoeda,nDivide,nPos,nDigitos,lSchedule)
			oReport:PrintDialog()
		EndIf
	Endif

Else
	CtbR370R3()		// Executa Relatorio na versçao anterior (Release 3)
EndIf

//Limpa os arquivos temporários 
CTBGerClean()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Eduardo Nunes      º Data ³  04/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aCtbMoeda = Matriz ref. a moeda                            º±±
±±º          ³ nDivide   = Indice para divisao do valor (100,1000,1000000)º±±
±±º          ³ nPos      = Indica a posicao do digito na entidade         º±±
±±º          ³ nDigitos  = Indica quantos digitos serao filtrados         º±±
±±º          ³ lSchedule = Indica se esta executando em Schedule          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef(aCtbMoeda,nDivide,nPos,nDigitos,lSchedule)

Local oReport
Local oSection1

Local cDesc1 		:= STR0001	//"Este programa ira imprimir o Comparativo de Tipos de Saldos de Centro de Custo, Item ou Classe de Valor"
Local cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"
Local cDesc3		:= ""

Local Titulo 		:= Upper(STR0013)	//"Comparativo de Saldo"

Local aTamCC		:= TAMSX3("CTT_CUSTO")
Local aTamCCRes	:= TAMSX3("CTT_RES")
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+mv_par09))

Local aTamItem 	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+mv_par09))

Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES")
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+mv_par09))

Local lPulaSint	:= Iif(mv_par18==1,.T.,.F.) 
Local lAnalitica	:= Iif(mv_par21==2,.T.,.F.)

Local lPrintZero	:= Iif(mv_par19==1,.T.,.F.)
Local cSegAte 	   := mv_par13 // Imprimir ate o Segmento?

Local nDigitAte	:= 0 
Local cClasse		:= ""
Local cSeparador	:= ""
Local cMascara1	:= ""

Local aSetOfBook	:= CTBSetOf(mv_par07)
Local cPicture 	:= aSetOfBook[4]
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par09)
Local cDescMoeda 	:= aCtbMoeda[2]
Local cDescEnt		:=	""
If mv_par03 == 1
	cIdent   := "CTT"
	cCodMasc := aSetOfBook[6]
	cMVMasc  := "MV_MASCCUS"
	nPosMasc := 6
	cClasse	:= "TIPOCC"
ElseIf mv_par03 == 2
   cIdent   := "CTD"
	cCodMasc	:= aSetOfBook[7]
	cMVMasc  := "MV_MASCCTD"
	nPosMasc	:= 7
	cClasse	:= "TIPOITEM"
Else
   cIdent   := "CTH"
   cCodMasc	:= aSetOfBook[8]
	cMVMasc  := "MV_MASCCTH"
	nPosMasc	:= 8	
	cClasse	:= "TIPOCLVL"
EndIf

If Empty(aSetOfBook[nPosMasc])
	cMascara1	:= GetNewPar(cMVMasc,"")
Else
	cMascara1	:= RetMasCtb(cCodMasc,@cSeparador)
EndIf

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	nDigitAte := CtbRelDig(cSegAte,cMascara1)
EndIf

oReport := TReport():New(nomeProg,Titulo,cPerg,{|oReport| ReportPrint(oReport,aSetOfBook,cDescMoeda,nDivide,lSchedule)},cDesc1+cDesc2+cDesc3)
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)

oReport:SetLandScape(.T.)
oReport:ParamReadOnly() 

cDescEnt	:=	CtbsayApro(cIdent)

// Secao 1
oSection1 := TRSection():New(oReport,cDescEnt,{"cArqTmp",cIdent},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)
oSection1:SetTotalInLine(.F.)


If mv_par03 == 1
	TRCell():New(oSection1,"CUSTO"		,"cArqTmp",STR0019	,/*Picture*/, aTamCC[1]		,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CUSTO,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })// Codigo do Centro de Custo "CODIGO"
	TRCell():New(oSection1,"CCRES"		,"cArqTmp",STR0020	,/*Picture*/, aTamCCRes[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CCRES,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })	// Codigo Reduzido do Centro de Custo"CODIGO REDUZIDO"
	TRCell():New(oSection1,"DESCCC" 		,"cArqTmp",STR0021	,/*Picture*/, nTamCC	 		,/*lPixel*/,/*{|| }*/)	// Descricao do Centro de Custo "D E S C R I C A O"
	If lAnalitica
		oSection1:Cell("CUSTO"):Disable()
	Else
		oSection1:Cell("CCRES"):Disable()
	EndIf

ElseIf mv_par03 == 2
	TRCell():New(oSection1,"ITEM"			,"cArqTmp",STR0019	,/*Picture*/, aTamItem[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->ITEM   ,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })// Codigo do Item          
	TRCell():New(oSection1,"ITEMRES" 	,"cArqTmp",STR0020	,/*Picture*/, aTamItRes[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->ITEMRES,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })// Codigo Reduzido do Item
	TRCell():New(oSection1,"DESCITEM"	,"cArqTmp",STR0021	,/*Picture*/, nTamItem		,/*lPixel*/,/*{|| }*/)// Descricao do Item
	If lAnalitica
		oSection1:Cell("ITEM"):Disable()
	Else
		oSection1:Cell("ITEMRES"):Disable()
	EndIf

ElseIf mv_par03 == 3
	TRCell():New(oSection1,"CLVL"			,"cArqTmp",STR0019	,/*Picture*/, aTamClVl[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CLVL   ,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })// Codigo da Classe de Valor
	TRCell():New(oSection1,"CLVLRES"		,"cArqTmp",STR0020	,/*Picture*/, aTamCVRes[1]	,/*lPixel*/,{|| EntidadeCTB(cArqTmp->CLVLRES,0,0,20,.F.,cMascara1,cSeparador,,,,,.F.) })// Cod. Red. Classe de Valor
	TRCell():New(oSection1,"DESCCLVL"	,"cArqTmp",STR0021	,/*Picture*/, nTamClVl		,/*lPixel*/,/*{|| }*/)// Descricao da Classe de Valor
	If lAnalitica
		oSection1:Cell("CLVL"):Disable()
	Else
		oSection1:Cell("CLVLRES"):Disable()
	EndIf
EndIf

TRCell():New(oSection1,"MOVIMENTO1"			,"cArqTmp",STR0022					,/*Picture*/,TAM_VALOR +2	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO1 ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})// Movimento no primeiro Saldo
TRCell():New(oSection1,"MOVIMENTO2"			,"cArqTmp",STR0023					,/*Picture*/,TAM_VALOR +2	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO2 ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})// Movimento no segundo  Saldo "MOVIMENTO2          ."
TRCell():New(oSection1,"VARIACAO"			,"cArqTmp",STR0024					,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB((cArqTmp->MOVIMENTO1/cArqTmp->MOVIMENTO2)*100,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})// Variacao em %"VARIACAO %          ."	
TRCell():New(oSection1,"VARIACAO VALOR"	,"cArqTmp",STR0025					,/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO1-cArqTmp->MOVIMENTO2,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})// Variacao em Valor "VARIACAO VALOR      ."
TRCell():New(oSection1,"TIPOCC"				,"cArqTmp",STR0026+" "+	CtbsayApro("CTT")	,/*Picture*/,01			,/*lPixel*/,/*{|| }*/)// Custo Analitico  / Sintetico
TRCell():New(oSection1,"TIPOITEM"			,"cArqTmp",STR0026+" "+	CtbsayApro("CTD")	,/*Picture*/,01			,/*lPixel*/,/*{|| }*/)// Item   Analitico / Sintetica
TRCell():New(oSection1,"TIPOCLVL"			,"cArqTmp",STR0026+" "+	CtbsayApro("CTH")	,/*Picture*/,01			,/*lPixel*/,/*{|| }*/)// Classe Analitica / Sintetica
TRCell():New(oSection1,"NIVEL1"				,"cArqTmp",STR0027					,/*Picture*/,01			,/*lPixel*/,/*{|| }*/)// Logico para identificar se

oSection1:Cell("TIPOCC"	 ):Disable()
oSection1:Cell("TIPOITEM"):Disable()
oSection1:Cell("TIPOCLVL"):Disable()
oSection1:Cell("NIVEL1"	 ):Disable()

If mv_par23 <> 1  //  Imprime Variacao por Valor
	oSection1:Cell("VARIACAO VALOR"):Disable()
EndIf

oSection1:OnPrintLine( {|| ( IIf(	lPulaSint .And. (cTipoAnt == "1" .Or. (cArqTmp->&(cClasse) == "1" .And. cTipoAnt == "2")),;
												oReport:SkipLine(),;
												NIL	),;
												cTipoAnt := cArqTmp->&(cClasse)	)  } )

oSection1:SetLineCondition({|| F370Fil( cSegAte,nDigitAte,cMascara1,nPos,nDigitos ) })
oSection1:SetHeaderPage()

oFT1 :=	TRFunction():New(oSection1:Cell("MOVIMENTO1"),nil,"SUM"		,/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || F370Soma("1",cSegAte) },.F.,.F.,.F.,oSection1)
			TRFunction():New(oSection1:Cell("MOVIMENTO1"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || (nTotSld1 := oFT1:GetValue(),ValorCTB(nTotSld1,,,TAM_VALOR,nDecimais,.T.,cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oSection1)

oFT2 :=	TRFunction():New(oSection1:Cell("MOVIMENTO2"),nil,"SUM"		,/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || F370Soma("2",cSegAte) },.F.,.F.,.F.,oSection1)
 			TRFunction():New(oSection1:Cell("MOVIMENTO2"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || (nTotSld2 := oFT2:GetValue(),ValorCTB(nTotSld2,,,TAM_VALOR,nDecimais,.T.,cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oSection1)


Return oReport


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint³ Autor ³ Eduardo Nunes      ³ Data ³  05/09/06  º±±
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
Static Function ReportPrint(oReport,aSetOfBook,cDescMoeda,nDivide,lSchedule)

Local oSection1 	:= oReport:Section(1)
Local cFiltro		:= oSection1:GetAdvplExp()  /*aReturn[7]*/

Local cTpSld1		:=	mv_par11		// Tipo de Saldo 1
Local cTpSld2		:= mv_par12		// Tipo de Saldo 2
Local cDescSld1	:=	Tabela("SL",mv_par11,.F.)
Local cDescSld2	:=	Tabela("SL",mv_par12,.F.)
Local cArqTmp		:=	""
Local cSegAte   	:= mv_par13
Local cGrupo		:= ""

Local aColunas		:= {}

Local nGrupo1		:=	0
Local nGrupo2		:=	0
Local nTotSld1		:=	0
Local nTotSld2		:=	0
Local nCont			:=	0

Local lVar0			:= Iif(mv_par08 == 1,.T.,.F.)
Local lJaPulou		:= .F.
Local lPulaSint	:= Iif(mv_par18==1,.T.,.F.)
Local lFirstPage	:= .T.

Local dDataFim 	:= mv_par02
Local cIdent		:= ""

Local cSayCC		:= CtbSayApro("CTT")
Local cSayItem		:= CtbSayApro("CTD")
Local cSayCLVL		:= CtbSayApro("CTH")

Local lImpSint		:= If(mv_par06==2,.F.,.T.)
Local nPos			:= 0
Local nDigitos		:= 0

Local oMeter
Local oText
Local oDlg

If mv_par03 == 1
	cIdent   := "CTT"
ElseIf mv_par03 == 2
	cIdent   := "CTD"
Else
   cIdent   := "CTH"
EndIf

Titulo 	:= Upper(STR0013) + SPACE(01)+"( "+cDescSld1+" / "+cDescSld2+" ) "
Titulo	+= STR0014+ Alltrim(cDescMoeda)+STR0015+Dtoc(mv_par01)
Titulo	+= STR0016+ Dtoc(mv_par02) 

If nDivide > 1
	Titulo  += " (" + STR0017 + Alltrim(Str(nDivide)) + ")"
EndIf

oReport:SetTitle(Titulo)
oReport:SetPageNumber(mv_par10) // Pagina Inicial
oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,oReport:Title(),,,,,oReport) } )

oSection1:Cell("MOVIMENTO1"):SetTitle(cDescSld1)
oSection1:Cell("MOVIMENTO2"):SetTitle(cDescSld2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSchedule
	CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTU",mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,;
				mv_par09,cTpSld1,cTpSld2,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				mv_par13,lVar0,nDivide,mv_par22,,cIdent,lImpSint,cString,cFiltro)
Else
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTU",mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,;
				mv_par09,cTpSld1,cTpSld2,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				mv_par13,lVar0,nDivide,mv_par22,,cIdent,lImpSint,cString,cFiltro)},;
				STR0010,;  //"Criando Arquivo Tempor rio..."
				STR0006)   //"Comparativo de Tipo de Saldos "		
EndIf

//Desabilita o filtro de usuario
oReport:NoUserFilter()
//Amarra a tabela temporaria a tabela de filtros e colunas adicionais
If mv_par03 ==1
	oSection1:SetRelation({|| xFilial(cIdent)+cArqTmp->CUSTO},cIdent,1,.T.)
ElseIf mv_par03 == 2
	oSection1:SetRelation({|| xFilial(cIdent)+cArqTmp->ITEM },cIdent,1,.T.)
ElseIf mv_par03 == 3
	oSection1:SetRelation({|| xFilial(cIdent)+cArqTmp->CLVL },cIdent,1,.T.)
Endif

If ( Select( "cArqTmp" ) > 0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao do relatorio                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("cArqTmp")
	dbGotop()
	
	oSection1:Print()
	
	dbSelectArea("cArqTmp")
	Set Filter To
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	dbselectArea("CT1")
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F370Soma  ºAutor  ³Eduardo Nunes       º Data ³  05/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR370                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function F370Soma(cTipo,cSegAte)

Local nRetValor	:= 0  
Local cClasse		:= ""
	
If mv_par03 == 1
	cClasse	:= cArqTmp->TIPOCC
ElseIf mv_par03 == 2
	cClasse	:= cArqTmp->TIPOITEM
ElseIf mv_par03 == 3
	cClasse	:= cArqTmp->TIPOCLVL
EndIf

If mv_par06 == 1					// So imprime Sinteticas - Soma Sinteticas
	If cClasse == "1" .And. cArqTmp->NIVEL1
		If cTipo == "1"
			nRetValor := cArqTmp->MOVIMENTO1
		ElseIf cTipo == "2"
			nRetValor := cArqTmp->MOVIMENTO2
		EndIf
	EndIf
Else									// Soma Analiticas
	If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
		If cClasse == "2"
			If cTipo == "1"
				nRetValor := cArqTmp->MOVIMENTO1
			ElseIf cTipo == "2"
				nRetValor := cArqTmp->MOVIMENTO2
			EndIf
		EndIf
	Else								//Se tiver filtragem, somo somente as sinteticas
		If cClasse == "1" .And. cArqTmp->NIVEL1
			If cTipo == "1"
				nRetValor := cArqTmp->MOVIMENTO1
			ElseIf cTipo == "2"
				nRetValor := cArqTmp->MOVIMENTO2
			EndIf
		EndIf
  	Endif
EndIf                     

/* DAQUI
	If mv_par06 == 1	// So imprime Sinteticas ou ambas - Soma Sinteticas
		If &(cTpEntid) == "1"
			If NIVEL1
				nTotSld1 += MOVIMENTO1
				nTotSld2 += MOVIMENTO2
				nGrupo1	+= MOVIMENTO1
				nGrupo2	+= MOVIMENTO2
			EndIf
		EndIf
	Else         //Se soma as analiticas ou ambas
		If Empty(cSegAte)  //Se nao tiver filtragem ate o nivel
			If &(cTpEntid) == "2"
				nTotSld1 += MOVIMENTO1
				nTotSld2 += MOVIMENTO2
				nGrupo1	 += MOVIMENTO1
				nGrupo2	 += MOVIMENTO2
			EndIf                                              
		Else		//Se tiver filtragem ate o nivel, somo somente as sinteticas
			If &(cTpEntid) == "1"
				If NIVEL1
					nTotSld1 += MOVIMENTO1
					nTotSld2 += MOVIMENTO2
					nGrupo1	 += MOVIMENTO1
					nGrupo2	 += MOVIMENTO2
				EndIf
			Endif
		EndIf	
	EndIf                     

ATE AQUI*/
	
Return nRetValor



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F370Fil   ºAutor  ³Eduardo Nunes       º Data ³  04/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a filtragem para impressao, validando o registro       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR370                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function F370Fil(cSegAte,nDigitAte,cMascara,nPos,nDigitos)

Local lDeixa	:= .T.
Local nCont    := 0
Local cClasse	:= ""
Local cIdent   := ""
Local cEntiNom := ""

If mv_par03 == 1
	cClasse	:= cArqTmp->TIPOCC
	cIdent   := "CTT"
  	cEntiNom := "cArqTmp->CUSTO"
ElseIf mv_par03 == 2
	cClasse	:= cArqTmp->TIPOITEM
   cIdent   := "CTD"
  	cEntiNom := "cArqTmp->ITEM"
Else
	cClasse	:= cArqTmp->TIPOCLVL
   cIdent   := "CTH"
  	cEntiNom := "cArqTmp->CLVL"
EndIf
	

If mv_par06 == 1					// So imprime Sinteticas
	If cClasse == "2"
		lDeixa := .F.
	EndIf

ElseIf mv_par06 == 2				// So imprime Analiticas
	If cClasse == "1"
		lDeixa := .F.
	EndIf
EndIf

//Filtragem ate o Segmento da Entidade( antigo nivel do SIGACON)		
If !Empty(cSegAte)
	For nCont := 1 to Val(cSegAte)
		nDigitAte += Val(Subs(cMascara,nCont,1))	
	Next
	If Len(Alltrim(cClasse)) > nDigitAte
		lDeixa := .F.
	Endif
EndIf

If mv_par08 == 1	//	Considera Variacao 0.00
	If MOVIMENTO1 == 0 .And. MOVIMENTO2 == 0
		If CtbExDtFim(cIdent) 
			dbSelectArea(cIdent)
			dbSetOrder(1)
			If MsSeek(xFilial()+&(cEntiNom))
				If !CtbVlDtFim(cIdent,mv_par01) 
		     		lDeixa := .F.
				EndIf
			EndIf		
		EndIf
	EndIf			
EndIf


//Caso faca filtragem por segmento de item, verifico se esta dentro 
//da solicitacao feita pelo usuario. 
If !Empty(mv_par14)
	If Empty(mv_par15) .And. Empty(mv_par16) .And. !Empty(mv_par17)
		If  !(Substr(&(cEntiNom),nPos,nDigitos) $ (mv_par17) ) 
			lDeixa := .F.
		EndIf	
	Else
		If Substr(&(cEntiNom),nPos,nDigitos) < Alltrim(mv_par15) .Or. Substr(&(cEntiNom),nPos,nDigitos) > Alltrim(mv_par16)
			lDeixa := .F.
		EndIf	
	Endif
EndIf	
	

dbSelectArea("cArqTmp")

Return (lDeixa)


/*
----------------------------------------------- RELEASE 3 ------------------------------------------------------------
*/

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CODENTID		2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_MOV01         6
#DEFINE 	COL_SEPARA4			7 
#DEFINE 	COL_MOV02         8 
#DEFINE 	COL_SEPARA5			9 
#DEFINE 	COL_VARIACAO  		10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_VARVALOR  		12
#DEFINE 	COL_SEPARA7			13


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Ctbr370R3  ³ Autor ³ Lucimara Soares     ³ Data ³ 19.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Comparativo de Tp Saldos (CCusto, Item ou Classe Valor)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr370()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR370R3()

Local aSetOfBook
Local aCtbMoeda	:= {}
LOCAL cDesc1 		:= STR0001	//"Este programa ira imprimir o Comparativo de Tipos de Saldos de Centro de Custo, Item ou Classe de Valor"
LOCAL cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"

LOCAL wnrel
LOCAL cString		:= "CTT"
Local titulo 		:= Upper(STR0013)	//"Comparativo de Saldo"
Local lRet			:= .T.
Local nDivide		:= 1
Local lSchedule   := IsBlind()

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR370"
PRIVATE aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  := "CTBR370"
PRIVATE Tamanho	:= "G"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

AcertaSXD(lSchedule)

li 	:= 80
m_pag	:= 1

Pergunte("CTR370",!lSchedule)

DO CASE
CASE mv_par03 == 1
	cString := "CTT"
CASE mv_par03 == 2
	cString := "CTD"
CASE mv_par03 == 3
	cString := "CTH"	
ENDCASE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	   	³
//³ mv_par01				// Data Inicial              	       	³
//³ mv_par02				// Data Final                          	³
//³ mv_par03				// Considera: Centro de Custo/Item/Classe de Valor                      	³
//³ mv_par04				// Da Entidade    					   	³
//³ mv_par05				// Até Entidade    					   	³
//³ mv_par06				// Imprime Entidade: Sintet/Analit/Ambas 	³
//³ mv_par07				// Set Of Books				    	   	³	
//³ mv_par08				// Considera Variacao 0.00 			  	³
//³ mv_par09				// Moeda?          			     	   	³
//³ mv_par10				// Pagina Inicial  		     		   	³
//³ mv_par11				// Tipo de Saldo 1                    	³
//³ mv_par12				// Tipo de Saldo 2                    	³
//³ mv_par13				// Imprimir ate o Segmento?			   	³
//³ mv_par14				// Filtra Segmento?					   	³
//³ mv_par15				// Conteudo Inicial Segmento?		   	³
//³ mv_par16				// Conteudo Final Segmento?		       	³
//³ mv_par17				// Conteudo Contido em?				   	³
//³ mv_par18				// Salta linha sintetica ?			    ³
//³ mv_par19				// Imprime valor 0.00    ?			    ³
//³ mv_par20				// Divide por ?                   		³                                                                    
//³ mv_par21				// Imprime Cod. Entidade ? Normal/Reduzido ³
//³ mv_par22				// Quebra por Grupo Contabil?           ³
//³ mv_par23			   // Imprime Var. Valor ?				   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR370"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,/*cPerg*/,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par07)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par07)
Endif

If mv_par20 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par20 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par20 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par09,nDivide)
	If Empty(aCtbMoeda[1])                       
		If ! lSchedule
      	Help(" ",1,"NOMOEDA")
  		EndIf
      lRet := .F.
   Endif
Endif

If !lRet
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTBR370Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,titulo,lSchedule)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao    ³Ctbr370Imp³ Autor ³ Lucimara Soares       ³ Data ³ 19/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Comparativo de Tipo de Saldos (CC/Item/CLVL)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Ctbr370Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - Acao do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±³           ³ Tamanho - Tamanho do relatorio                             ³±±
±±³           ³ Titulo	- Titulo do relatorio                              ³±±
±±³           ³ aSetOfBook - Codigo da Config. de Livros solicitada        ³±±
±±³           ³ nDivide - Fator de Divisao dos valores             		   ³±±
±±³           ³ lSchedule  - Se o relatorio esta rodando via Schedule      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctbr370Imp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,titulo,lSchedule)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt			:=	""
Local Cbcont     	:=	""
Local cabec1 		:=	""
Local cabec2		:=	""
Local cMascara1  	:=	""
Local cSepara1		:= ""
Local cPicture		:= ""     
Local cTpSld1		:=	mv_par11		//Tipo de Saldo 1
Local cTpSld2		:= mv_par12	    //Tipo de Saldo 2   
Local cDescSld1	:=	Tabela("SL",mv_par11,.F.)
Local cDescSld2	:=	Tabela("SL",mv_par12,.F.)
Local cArqTmp		:=	""
Local cSegAte   	:= mv_par13
Local cDescMoeda
Local cGrupo		:= ""

Local aColunas		:= {}

Local nDecimais 	:=	2
Local nGrupo1		:= 0
Local nGrupo2		:= 0                     
Local nTotSld1		:=	0
Local nTotSld2		:=	0
Local nDigitAte	:=	0
Local nCont			:= 0

Local limite   	:= 220
Local lVar0			:= Iif(mv_par08 == 1,.T.,.F.)
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par19==1,.T.,.F.)
Local lPulaSint	:= Iif(mv_par18==1,.T.,.F.) 
Local lFirstPage	:= .T.

Local dDataFim 	:= mv_par02
Local cEntidIni   := ""
Local cEntidFim   := ""  
Local cIdent		:= ""

Local cTpEntid 	:= ""
Local	cEtidRes 	:= ""
Local	cEtidNom 	:= ""
Local	cEtidDes 	:= "" 

Local cSayCC		:= CtbSayApro("CTT")
Local cSayItem		:= CtbSayApro("CTD")
Local cSayCLVL		:= CtbSayApro("CTH")
Local cDesc1 		:= ""
Local cDesc2 		:= ""

Local lImpSint		:= If(mv_par06==2,.F.,.T.)
Local nPos			:= 0
Local nDigitos		:= 0
Local nPosMasc		:= 0
Local nTamCabec1

Local oMeter
Local oText
Local oDlg

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par09)

cPicture 	:= aSetOfBook[4]

If mv_par03 == 1
	cIdent   := "CTT"
	cCodMasc := aSetOfBook[6]
	cMVMasc  := "MV_MASCCUS"
	nPosMasc := 6
ElseIf mv_par03 == 2
   cIdent   := "CTD"
	cCodMasc	:= aSetOfBook[7]
	cMVMasc  := "MV_MASCCTD"
	nPosMasc	:= 7
Else
   cIdent   := "CTH"
   cCodMasc	:= aSetOfBook[8]
	cMVMasc  := "MV_MASCCTH"
	nPosMasc	:= 8	
EndIf

If Empty(aSetOfBook[nPosMasc])
	cMascara1	:= GetNewPar(cMVMasc,"")
Else
	cMascara1	:= RetMasCtb(cCodMasc,@cSepara1)
EndIf

aColunas := { 000, 001, 77, 78, 120, 121, 141, 142, 165, 167, 180, 182, 201 }

If cIdent == "CTT"
	cDesc1 	:= OemToAnsi(STR0001)+ Upper(Alltrim(cSayCC)) 	//"Este programa ira imprimir o Balancete de  "
	cDesc2 	:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
	cabec1	:= "|"+Upper(cSayCC) + Space(66) + STR0008	//"                           |DESCRICAO        "
ElseIf cIdent == "CTD"
	cDesc1 	:= OemToAnsi(STR0001)+ Upper(Alltrim(cSayItem)) //"Este programa ira imprimir o Balancete de  "
	cDesc2 	:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
	cabec1	:= "|"+Upper(cSayItem) + Space(66) + STR0008	//"                           |DESCRICAO        "
Else
	cDesc1 	:= OemToAnsi(STR0001)+ Upper(Alltrim(cSayCLVL))	//"Este programa ira imprimir o Balancete de  "
	cDesc2 	:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
	cabec1	:= "|"+Upper(cSayCLVL) + Space(66) + STR0008	//"                           |DESCRICAO        "
EndIf

cabec1	+= "|"+Padc(UPPER(cDescSld1),20)+"|"+ Padc(UPPER(cDescSld2),23)+"|  "
cabec1   += RTrim(STR0007) + " %" //VARIACAO

// Alinhando a coluna "VARIAÇÃO %"
For nTamCabec1 := Len(Cabec1) to (aColunas[COL_SEPARA6] - 1)
	cabec1 += Space(01)
Next
cabec1 += "|"
                      
If mv_par23 == 1  //  Imprime Variacao por Valor
	cabec1 += Space(03) + AllTrim(STR0007) + " " + STR0018 + Space(03) + "|"  //  "VARIACAO VALOR"
EndIf

titulo 	+= SPACE(01)+"( "+cDescSld1+" / "+cDescSld2+" ) "
titulo	+= STR0014+ Alltrim(cDescMoeda)+STR0015+Dtoc(mv_par01)
titulo	+= STR0016+ Dtoc(mv_par02) 

If nDivide > 1
	titulo  += " (" + STR0017 + Alltrim(Str(nDivide)) + ")"
EndIf


cEntidIni  := mv_par04
cEntidFim  := mv_par05


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := mv_par10     

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	nDigitAte := CtbRelDig(cSegAte,cMascara1) 	
EndIf		

If !Empty(mv_par14)			//// FILTRA O SEGMENTO Nº
	If Empty(mv_par07)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
      If ! lSchedule
			HELP("",1,"CTM_CODIGO")
		EndIf
		Return
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cCodMasc)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == STRZERO(val(mv_par14),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)
				Exit
			EndIf
			dbSkip()
		EndDo
	Else             
		If ! lSchedule
			HELP("",1,"CTN_CODIGO")
		EndIf
		Return
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSchedule
	CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTU",mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,;
				mv_par09,cTpSld1,cTpSld2,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				mv_par13,lVar0,nDivide,mv_par22,,cIdent,lImpSint,cString,aReturn[7])
Else
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CtbGerCmp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTU",mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,mv_par04,mv_par05,;
				mv_par09,cTpSld1,cTpSld2,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				mv_par13,lVar0,nDivide,mv_par22,,cIdent,lImpSint,cString,aReturn[7])},;
				STR0010,;  //"Criando Arquivo Tempor rio..."
				STR0006)   //"Comparativo de Tipo de Saldos "		
EndIf
					
If Select("cArqTmp") == 0
	Return
EndIf			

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
If cIdent == "CTT"
   	cTpEntid := "cArqTmp->TIPOCC"
   	cEntiRes := "cArqTmp->CCRES"
   	cEntiNom := "cArqTmp->CUSTO"
   	cEntiDes := "cArqTmp->DESCCC"
ElseIf cIdent == "CTD"
   	cTpEntid := "cArqTmp->TIPOITEM"
   	cEntiRes := "cArqTmp->ITEMRES"
   	cEntiNom := "cArqTmp->ITEM"
   	cEntiDes := "cArqTmp->DESCITEM"
Else
   	cTpEntid := "cArqTmp->TIPOCLVL"
   	cEntiRes := "cArqTmp->CLVLRES"
   	cEntiNom := "cArqTmp->CLVL"
   	cEntiDes := "cArqTmp->DESCCLVL"		 	
EndIf	

SetRegua(RecCount())

cGrupo := GRUPO

dbSelectArea("cArqTmp")

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0009   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par06 == 1					// So imprime Sinteticas
		If &(cTpEntid) == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par06 == 2				// So imprime Analiticas
		If &(cTpEntid) == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	//Filtragem ate o Segmento da Entidade( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim (&(cEntiNom))) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf
	
	If lVar0
		If MOVIMENTO1 == 0 .And. MOVIMENTO2 == 0
			If CtbExDtFim(cIdent) 
				dbSelectArea(cIdent)
				dbSetOrder(1)
				If MsSeek(xFilial()+&(cEntiNom))
					If !CtbVlDtFim(cIdent,mv_par01) 
			     		dbSelectArea("cArqTmp")
			     		dbSkip()
			     		Loop		
					EndIf
				EndIf		
			EndIf
			dbSelectArea("cArqTmp")		
		EndIf			
	EndIf
	
	//Caso faca filtragem por segmento de item,verifico se esta dentro 
	//da solicitacao feita pelo usuario. 
	If !Empty(mv_par14)
		If Empty(mv_par15) .And. Empty(mv_par16) .And. !Empty(mv_par17)
			If  !(Substr(&(cEntiNom),nPos,nDigitos) $ (mv_par17) ) 
				dbSelectArea("cArqTMP")
				dbSkip()
				Loop
			EndIf	
		Else
			If Substr(&(cEntiNom),nPos,nDigitos) < Alltrim(mv_par15) .Or. Substr(&(cEntiNom),nPos,nDigitos) > Alltrim(mv_par16)
				dbSelectArea("cArqTMP")						
				dbSkip()
				Loop
			EndIf	
		Endif
	EndIf	
	
	************************* ROTINA DE IMPRESSAO *************************
	
	    
	If mv_par22 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li+=2
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			@li,03 PSAY STR0011 + "( "+ cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "       
			@li,aColunas[COL_SEPARA3] PSAY "|"
			ValorCTB(nGrupo1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
			@li,aColunas[COL_SEPARA4] PSAY "|"
			ValorCTB(nGrupo2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
			@li,aColunas[COL_SEPARA5] PSAY "|"
			@li,aColunas[COL_SEPARA6] PSAY "|"
			li++
			li			:= 60
			cGrupo 		:= GRUPO
			nGrupo1		:= 0
			nGrupo2		:= 0		
		EndIf		
	Else
		If NIVEL1				// Sintetica de 1o. grupo
			li++
		EndIf
	EndIf
    
	IF li > 58 
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	End

   
  	@ li,aColunas[COL_SEPARA1] PSAY "|"
	If mv_par21 == 2 //Se Imprime Codigo das analiticas ???
		If &(cTpEntid) == '1' //Se for Sintetico
			EntidadeCTB(&(cEntiRes),li,aColunas[COL_CODENTID],70,.F.,cMascara1,cSepara1)
		Else
			EntidadeCTB(&(cEntiRes),li,aColunas[COL_CODENTID]+2,70,.F.,cMascara1,cSepara1)		
		EndIf
	Else    //Se Imprime Codigo das Sinteticas/Ambas
		If &(cTpEntid) == '1'//Se for Sintetico
			EntidadeCTB(&(cEntiNom),li,aColunas[COL_CODENTID],70,.F.,cMascara1,cSepara1)
		Else                           
			EntidadeCTB(&(cEntiNom),li,aColunas[COL_CODENTID]+2,70,.F.,cMascara1,cSepara1)		
		EndIf
	EndIf	
	@ li,aColunas[COL_SEPARA2] PSAY "|"
	@ li,aColunas[COL_DESCRICAO] PSAY Substr(&(cEntiDes),1,40)
	@ li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(MOVIMENTO1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,&(cTpEntid), , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(MOVIMENTO2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,&(cTpEntid), , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5] PSAY "|"	
	ValorCTB((MOVIMENTO1/MOVIMENTO2)*100,li,aColunas[COL_VARIACAO],10,nDecimais,.F.,cPicture,&(cTpEntid), , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]-2 PSAY "%"
	@ li,aColunas[COL_SEPARA6] PSAY "|"	

   If mv_par23 == 1 // Imprime Variacao por Valor
		ValorCTB(MOVIMENTO1-MOVIMENTO2,li,aColunas[COL_VARVALOR],16,nDecimais,.T.,cPicture,&(cTpEntid), , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"
   EndIf
   
	lJaPulou := .F.
	
	If lPulaSint .And. &(cTpEntid) == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf	
	************************* FIM   DA  IMPRESSAO *************************
	If mv_par06 == 1	// So imprime Sinteticas ou ambas - Soma Sinteticas
		If &(cTpEntid) == "1"
			If NIVEL1
				nTotSld1 += MOVIMENTO1
				nTotSld2 += MOVIMENTO2
				nGrupo1	+= MOVIMENTO1
				nGrupo2	+= MOVIMENTO2
			EndIf
		EndIf
	Else         //Se soma as analiticas ou ambas
		If Empty(cSegAte)  //Se nao tiver filtragem ate o nivel
			If &(cTpEntid) == "2"
				nTotSld1 += MOVIMENTO1
				nTotSld2 += MOVIMENTO2
				nGrupo1	 += MOVIMENTO1
				nGrupo2	 += MOVIMENTO2
			EndIf                                              
		Else		//Se tiver filtragem ate o nivel, somo somente as sinteticas
			If &(cTpEntid) == "1"
				If NIVEL1
					nTotSld1 += MOVIMENTO1
					nTotSld2 += MOVIMENTO2
					nGrupo1	 += MOVIMENTO1
					nGrupo2	 += MOVIMENTO2
				EndIf
			Endif
		EndIf	
	EndIf                     

	dbSkip()   	
EndDO


IF li != 80 .And. !lEnd
	IF li > 58 
		@Prow()+1,00 PSAY	Replicate("-",limite)
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		li++
	End
	If mv_par22 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			@li,03 PSAY STR0011 + "( "+ cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "
			@li,aColunas[COL_SEPARA3] PSAY "|"
			ValorCTB(nGrupo1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture,&(cTpEntid) , , , , ,lPrintZero)
			@li,aColunas[COL_SEPARA4] PSAY "|"
			ValorCTB(nGrupo2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture,&(cTpEntid), , , , , ,lPrintZero)
			@li,aColunas[COL_SEPARA5] PSAY "|"
			@li,aColunas[COL_SEPARA6] PSAY "|"
			li++
			@li,00 PSAY REPLICATE("-",limite)
			li+=2
		EndIf			
	EndIF    

	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,aColunas[COL_SEPARA1] PSAY "|"
	@li,03 PSAY STR0012  		//"T O T A I S  D O  P E R I O D O: "
	@li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(nTotSld1,li,aColunas[COL_MOV01],16,nDecimais,.T.,cPicture, , , , , , ,lPrintZero)
	@li,aColunas[COL_SEPARA4] PSAY "|"
	ValorCTB(nTotSld2,li,aColunas[COL_MOV02],16,nDecimais,.T.,cPicture, , , , , , ,lPrintZero)
	@li,aColunas[COL_SEPARA5] PSAY "|"
	@li,aColunas[COL_SEPARA6] PSAY "|"
	li++
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,0 PSAY " "
	roda(cbcont,cbtxt,"M")
	Set Filter To
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
FErase(cArqTmp+GetDBExtension())
FErase("cArqInd"+OrdBagExt())
dbselectArea("CT1")

MS_FLUSH()    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AcertaSXD ³ Autor ³ Paulo Augusto		 	³ Data ³ 30/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria registro no Arq. SXD para execucao do Schedule   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³SIGACTB													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Obs		 ³Foi copiada do fonte FINA371                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertaSXD(lSchedule)
Local aArea	:= GetArea()

If ! lSchedule
	SXD->(DbSetOrder(1))
	If !SXD->(DbSeek("CTBR370"))
		DbSelectArea("SXD")
  		RecLock("SXD",.T.)
		Replace XD_TIPO 	with "R"
		Replace XD_FUNCAO 	with "CTBR370"
		Replace XD_PERGUNT 	with "CTR370"
		Replace XD_PROPRI 	with "S"
		Replace XD_TITBRZ 	with "Comparativo de Tipo de Saldos"
		Replace XD_TITSPA 	with "Comparativo de tipo de saldos"
		Replace XD_TITENG 	with "Comparative of Balances Type"
		Replace XD_DESCBRZ 	with "Este programa irá imprimir o Comparativo de Tipos de Saldos, de acordo com os parâmetros solicitados pelo usuário."
		Replace XD_DESCSPA 	with "Este programa imprimira el comparativo de los tipos de saldos, de acuerdo con los parametros solicitados por el usuario."
		Replace XD_DESCENG 	with "This program will issue the Comparative of Balances, according to the parameters required by the user."
      MsUnlock()
	EndIf	
EndIf
RestArea(aArea)								
Return

