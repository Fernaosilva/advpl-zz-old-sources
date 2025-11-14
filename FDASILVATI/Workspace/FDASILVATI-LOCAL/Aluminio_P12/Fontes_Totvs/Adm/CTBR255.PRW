#Include "Ctbr255.Ch"
#Include "PROTHEUS.Ch"

#DEFINE 	TAM_COLVAL	19
#DEFINE 	TAM_VALOR	17


// 17/08/2009 -- Filial com mais de 2 caracteres

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Ctbr255	³ Autor ³ Cicero J. Silva   	³ Data ³ 03.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Saldos de C.Custo c/ Filiais	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr255()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ctbr255()

Local aArea := GetArea()
Local oReport          

Local lOk := .T.
Local lAtSlComp		:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)

PRIVATE cTipoAnt	:= ""
PRIVATE cPerg	 	:= "CTR255"
PRIVATE nomeProg  	:= "CTBR255"
PRIVATE oTRF1
PRIVATE oTRF2
PRIVATE oTRF3
PRIVATE oTRF4
PRIVATE oTRF5
PRIVATE oTRF6
PRIVATE nTotal		:= 0

If FindFunction("TRepInUse") .And. TRepInUse()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de aviso - atualizacao de saldos				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensagem := STR0017+chr(13)  		//"Caso nao atualize os saldos compostos na"
	cMensagem += STR0018+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
	cMensagem += STR0019+chr(13)  		//"rodar a rotina de atualizacao de saldos "
	cMensagem += STR0020+chr(13)  		//"para todas as filiais solicitadas nesse "
	cMensagem += STR0021+chr(13)  		//"relatorio."
	
	IF !lAtSlComp
		If !MsgYesNo(cMensagem,STR0009)	//"ATEN€ŽO"
			Return
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cad. c.custo eh compartilhado.POR DEFINICAO,   ³
	//³ nao sera possivel emitir o relatorio com C.CUSTO             ³
	//³ EXCLUSIVO !!!!                                   			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX2")
	dbSetOrder(1)
	dbSeek("CTT")
	If SX2->X2_MODO == "E"
	     lOk := .F.
	     MSGALERT(STR0033)
	EndIf

	If lOk
		oReport := ReportDef(cPerg)
		oReport:PrintDialog()
	EndIf
Else
	CTBR255R3() // Executa versão anterior do fonte
Endif
	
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
±±ºParametros³ cPerg      - Grupo de Perguntas							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef(cPerg)

Local oReport
Local oPlcontas                        

Local cSayCusto		:= CtbSayApro("CTT")
Local cDesc1 		:= STR0001	+ " " +  cSayCusto //"Este programa ira imprimir o Comparativo de " 
Local cDesc2 		:= STR0002  //" de 2 ate 6 filiais. Os valores sao ref. a movimentacao do periodo solicitado. "
Local cDesc3		:= ""
Local titulo 		:= STR0003 + cSayCusto + STR0022 	//"Comparativo  de C.Custo com Filiais"

Local aTamCC        := TamSX3("CTT_CUSTO")
Local aTamCCRes 	:= TamSX3("CTT_RES")

oReport := TReport():New(nomeProg,titulo,cPerg,{|oReport| Pergunte(cPerg,.F.),;
	Iif( ReportPrint(oReport), .T., oReport:CancelPrint() ) },cDesc1+cDesc2)
	
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)
oReport:SetLandScape(.T.)

// Sessao 1
oPlcontas := TRSection():New(oReport,STR0032,{"cArqTmp","CTT"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"Período"
oPlcontas:SetTotalInLine(.F.)
oPlcontas:SetHeaderPage()

TRCell():New(oPlcontas,"CUSTO"	,"cArqTmp"	, STR0023,/*Picture*/,aTamCC[1]	,/*lPixel*/,/*{|| }*/)// "CODIGO"
TRCell():New(oPlcontas,"DESCCC","cArqTmp" 	, STR0024,/*Picture*/,			,/*lPixel*/,/*{|| }*/)// "D E S C R I C A O"
TRCell():New(oPlcontas,"COLUNA1","cArqTmp"	, STR0025,/*Picture*/,TAM_COLVAL	,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 01"
TRCell():New(oPlcontas,"COLUNA2","cArqTmp"	, STR0026,/*Picture*/,TAM_COLVAL	,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 02"
TRCell():New(oPlcontas,"COLUNA3","cArqTmp"	, STR0027,/*Picture*/,TAM_COLVAL ,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 03"
TRCell():New(oPlcontas,"COLUNA4","cArqTmp"	, STR0028,/*Picture*/,TAM_COLVAL	,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 04"
TRCell():New(oPlcontas,"COLUNA5","cArqTmp"	, STR0029,/*Picture*/,TAM_COLVAL	,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 05"
TRCell():New(oPlcontas,"COLUNA6","cArqTmp"	, STR0030,/*Picture*/,TAM_COLVAL ,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "MOV FIL 06"
TRCell():New(oPlcontas,"TOT_GER"," "      	, STR0031,/*Picture*/,TAM_COLVAL	,/*lPixel*/,/*{|| }*/,"RIGHT",,"RIGHT")// "TOTAL GERAL"

oPlContas:SetTotalText(STR0011)	//"T O T A I S  D O  P E R I O D O: "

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
Static Function ReportPrint(oReport)

Local oPlcontas 	:= oReport:Section(1)

Local cSayCusto		:= CtbSayApro("CTT")
Local cArqTmp		:= ""
Local cFiltro		:= oPlContas:GetAdvplExpr()
Local dDataFim 		:= mv_par02
Local lImpAntLP		:= Iif(mv_par26==1,.T.,.F.)
Local lPrintZero	:= Iif(mv_par22==1,.T.,.F.)
Local dDataLP  		:= mv_par27
Local nDivide		:= 1
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+mv_par14))
Local cSeparador	:= ""
Local cMascara		:= ""
Local cPicture 		:= ""
Local nDecimais 	:= 0
Local cDescMoeda 	:= ""
Local lPula			:= (mv_par21==1) 
Local lNormal		:= (mv_par23==1)
Local cSegAte 	   	:= mv_par25 // Imprimir ate o Segmento?
Local cDescFil		:= "" 
Local aAreaSM0		:= SM0->(GetArea())

Local nDigitAte		:= 0

Local nCont			:= 0
Local aFiliais		:= {}
Local aDescFil		:= {}
Local nPergFil		:= 4 //Definido com 4, porque a primeira perg. de filial eh o mv_par05
Local cPergFil		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par12) // Set Of Books
	Return .F.
Else
   aSetOfBook := CTBSetOf(mv_par12)		
EndIf 

If mv_par24 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par24 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par24 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

aCtbMoeda  	:= CtbMoeda(mv_par14,nDivide) // Moeda?
If Empty(aCtbMoeda[1])
	Help(" ",1,"NOMOEDA")
	Return .F.
Endif
                         
cMascara   := IIF (Empty(aSetOfBook[2]),GetMv("MV_MASCCUS"),RetMasCtb(aSetOfBook[6],@cSeparador))// Mascara Contabil
cPicture   := aSetOfBook[4]                         
nDecimais  := DecimalCTB(aSetOfBook,mv_par14)
cDescMoeda := aCtbMoeda[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o titulo das colunas com base no cadastro de empresas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 to 6       	
	cPergFil	:= &("mv_par"+Strzero(nPergFil+nCont,2))		
	If Empty(cPergFil)            
		AADD(aFiliais,"")
	Else
		AADD(aFiliais,cPergFil)
	EndIf                 	
Next                      

For nCont := 1 to Len(aFiliais)
	If (!Empty(aFiliais[nCont]))
		If FindFunction("FWFilialName")
			cDescFil := FWFilialName(cEmpAnt,Subs(aFiliais[nCont],1,2),1)
		Else
		 SM0->(MsSeek(cEmpAnt+Subs(aFiliais[nCont],1,2)))
			 cDescFil := SM0->M0_FILIAL
		EndIf
		If !Empty(cDescFil) 	  
			AADD(aDescFil,cDescFil)
		Else
			AADD(aDescFil,Space(15))
		EndIf
	Else     
		AADD(aDescFil,Space(15))					
	EndIf	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera os titulos das colunas dos valores por filial      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPlcontas:Cell("COLUNA1"):SetTitle("MOV FIL 01"+Iif(!Empty(aDescFil[1]),CRLF+aDescFil[1],""))
oPlcontas:Cell("COLUNA2"):SetTitle("MOV FIL 02"+Iif(!Empty(aDescFil[2]),CRLF+aDescFil[2],""))
oPlcontas:Cell("COLUNA3"):SetTitle("MOV FIL 03"+Iif(!Empty(aDescFil[3]),CRLF+aDescFil[3],""))
oPlcontas:Cell("COLUNA4"):SetTitle("MOV FIL 04"+Iif(!Empty(aDescFil[4]),CRLF+aDescFil[4],""))
oPlcontas:Cell("COLUNA5"):SetTitle("MOV FIL 05"+Iif(!Empty(aDescFil[5]),CRLF+aDescFil[5],""))
oPlcontas:Cell("COLUNA6"):SetTitle("MOV FIL 06"+Iif(!Empty(aDescFil[6]),CRLF+aDescFil[6],""))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui conteudo para impressao dos valores por filial    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPlcontas:Cell("COLUNA1"):SetBlock({|| ValorCTB(cArqTmp->COLUNA1,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("COLUNA2"):SetBlock({|| ValorCTB(cArqTmp->COLUNA2,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("COLUNA3"):SetBlock({|| ValorCTB(cArqTmp->COLUNA3,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("COLUNA4"):SetBlock({|| ValorCTB(cArqTmp->COLUNA4,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("COLUNA5"):SetBlock({|| ValorCTB(cArqTmp->COLUNA5,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("COLUNA6"):SetBlock({|| ValorCTB(cArqTmp->COLUNA6,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)})
oPlcontas:Cell("TOT_GER"):SetBlock({|| ValorCTB(cArqTmp->(COLUNA1+COLUNA2+COLUNA3+COLUNA4+COLUNA5+COLUNA6),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.) })

oPlContas:Cell("DESCCC"):SetSize(nTamCC)

If lNormal
	oPlContas:Cell("CUSTO"):SetBlock({|| IIF(cArqTmp->TIPOCC=="2","  ","")+EntidadeCTB(cArqTmp->CUSTO,0,0,20,.F.,cMascara,cSeparador,,,,,.F.) })
Else
	oPlContas:Cell("CUSTO"):SetBlock({|| IIF(cArqTmp->TIPOCC=="2",EntidadeCTB(cArqTmp->CCRES,0,0,20,.F.,cMascara,cSeparador,,,,,.F.),;
	  											"  " + EntidadeCTB(cArqTmp->CUSTO,0,0,20,.F.,cMascara,cSeparador,,,,,.F.) ) })
EndIf	

oPlcontas:OnPrintLine( {|| ( IIf( lPula .And. (cTipoAnt == "1" .Or. (cArqTmp->TIPOITEM == "1" .And. cTipoAnt == "2")), oReport:SkipLine(),NIL),;
								 cTipoAnt := cArqTmp->TIPOITEM	)  })

oPlcontas:SetLineCondition({|| f255Fil(cSegAte, nDigitAte,cMascara) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os totalizadores do relatorio                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTRF1 := TRFunction():New(oPlcontas:Cell("COLUNA1"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || IIF(Empty(aFiliais[1]),0,f255Soma("1",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF1:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA1"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF1:GetValue(),ValorCTB(oTRF1:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

oTRF2 := TRFunction():New(oPlcontas:Cell("COLUNA2"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || IIF(Empty(aFiliais[2]),0,f255Soma("2",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF2:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA2"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF2:GetValue(),ValorCTB(oTRF2:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

oTRF3 := TRFunction():New(oPlcontas:Cell("COLUNA3"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || IIF(Empty(aFiliais[3]),0,f255Soma("3",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF3:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA3"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF3:GetValue(),ValorCTB(oTRF3:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

oTRF4 := TRFunction():New(oPlcontas:Cell("COLUNA4"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || IIF(Empty(aFiliais[4]),0,f255Soma("4",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF4:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA4"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF4:GetValue(),ValorCTB(oTRF4:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

oTRF5 := TRFunction():New(oPlcontas:Cell("COLUNA5"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || IIF(Empty(aFiliais[5]),0,f255Soma("5",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF5:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA5"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF5:GetValue(),ValorCTB(oTRF5:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

oTRF6 := TRFunction():New(oPlcontas:Cell("COLUNA6"),nil,"SUM",/*oBreak*/,/*Titulo*/,/*cPicture*/,{ || IIF(Empty(aFiliais[6]),0,f255Soma("6",cSegAte)) },.F.,.F.,.F.,oPlcontas)
oTRF6:Disable()

TRFunction():New(oPlcontas:Cell("COLUNA6"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || (nTotal += oTRF6:GetValue(),ValorCTB(oTRF6:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.)) },.T.,.F.,.F.,oPlcontas)

TRFunction():New(oPlcontas:Cell("TOT_GER"),nil,"ONPRINT",/*oBreak*/,/*Titulo*/,/*cPicture*/,;
	{ || ValorCTB(nTotal,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,,,,,,,lPrintZero,.F.) },.T.,.F.,.F.,oPlcontas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par11 == 1
	Titulo:=	STR0008	//"COMPARATIVO DE FILIAIS SINTETICO DE "
ElseIf mv_par11 == 2
	Titulo:=	STR0005	//"COMPARATIVO DE FILIAIS ANALITICO DE "
ElseIf mv_par11 == 3
	Titulo:=	STR0012	//"COMPARATIVO DE "
EndIf

Titulo += 	DTOC(mv_par01) + STR0006 + Dtoc(mv_par02) + STR0007 + cDescMoeda

If mv_par16 > "1"			
	Titulo += " (" + Tabela("SL", mv_par16, .F.) + ")"
Endif                     

oReport:SetTitle(Titulo)
oReport:SetPageNumber(mv_par15) //mv_par09	-	Pagina Inicial
oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,oReport:Title(),,,,,oReport) } )

#IFNDEF TOP
	If !Empty(cFiltro)
		CTT->( dbSetFilter( { || &cFiltro }, cFiltro ) )
	EndIf
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
		CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
		 mv_par01,mv_par02,"CTU","CTT",,,mv_par03,mv_par04,,,,,mv_par14,;
		  mv_par16,aSetOfBook,mv_par17,mv_par18,mv_par19,mv_par20,;
		   .F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,"M",.T.,aFiliais,,,,,,,,cFiltro /*aReturn[7]*/)},;
			STR0015,STR0003) //"Criando Arquivo Tempor rio..." "Comparativo de Contas Contabeis com Filiais"

oReport:NoUserFilter()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Trata cArqTmp quando GerComp não encontra dados
If Select("cArqTmp") == 0
	Return .F.
EndIf

dbSelectArea("cArqTmp")
dbGotop()

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])
	MSGALERT("Plano Gerencial nao esta disponivel")
Else
	oReport:SetMeter(cArqTmp->(RecCount()))
	oPlcontas:Print()	
Endif

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
EndIf
dbselectArea("CT2")

RestArea(aAreaSM0)
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f255Soma  ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f255Soma(cCOL,cSegAte)

Local nRetValor		:= 0

	If cArqTmp->TIPOCC == "2"
		nRetValor := &("cArqTmp->COLUNA"+cCOL)
	EndIf

Return nRetValor                                                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f255Fil   ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function f255Fil(cSegAte, nDigitAte,cMascara)

Local lDeixa	:= .T.


	If mv_par11 == 1					// So imprime Sinteticas
		If cArqTmp->TIPOCC == "2"
			// Totalizadores
			oTRF1:EvalFunction()
			oTRF2:EvalFunction()
			oTRF3:EvalFunction()
			oTRF4:EvalFunction()
			oTRF5:EvalFunction()
			oTRF6:EvalFunction()
			lDeixa := .F.
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If cArqTmp->TIPOCC == "1"
			lDeixa := .F.
		EndIf
	EndIf                
	If mv_par13 == 2						// Saldos Zerados nao serao impressos
		If (Abs(cArqTmp->COLUNA1)+Abs(cArqTmp->COLUNA2)+Abs(cArqTmp->COLUNA3)+Abs(cArqTmp->COLUNA4)+Abs(cArqTmp->COLUNA5)+Abs(cArqTmp->COLUNA6)) == 0
			lDeixa := .F.
		EndIf
	EndIf

	// Verifica Se existe filtragem Ate o Segmento
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)

		nDigitAte := CtbRelDig(cSegAte,cMascara) 	

		If Len(Alltrim(cArqTmp->CUSTO)) > nDigitAte
			lDeixa := .F.
		Endif
	EndIf

dbSelectArea("cArqTmp")

Return (lDeixa)

/*

------------------------------------------------------- RELESE 4 ---------------------------------------------------------------

*/

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CUSTO 			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_COLUNA1       	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_COLUNA2       	8
#DEFINE 	COL_SEPARA5			9 
#DEFINE 	COL_COLUNA3       	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_COLUNA4   		12
#DEFINE 	COL_SEPARA7			13                                                                                       
#DEFINE 	COL_COLUNA5   		14
#DEFINE 	COL_SEPARA8			15
#DEFINE 	COL_COLUNA6   		16
#DEFINE 	COL_SEPARA9			17
#DEFINE 	COL_TOTAL  			18
#DEFINE 	COL_SEPARA10		19

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr255R3³ Autor ³ Simone Mie Sato   	³ Data ³ 30.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Saldos de C.Custo c/ Filiais	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr255R3()                               			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr255R3()

Local aSetOfBook
Local aCtbMoeda		:= {}      
Local cSayCusto		:= CtbSayApro("CTT")
LOCAL cDesc1 		:= STR0001	+ " " +  cSayCusto //"Este programa ira imprimir o Comparativo de " 
LOCAL cDesc2 		:= STR0002  //" de 2 ate 6 filiais. Os valores sao ref. a movimentacao do periodo solicitado. "
Local cDesc3		:= ""
Local cNomeArq
LOCAL wnrel
LOCAL cString		:= "CTT"
Local titulo 		:= STR0003 + cSayCusto + STR0022 	//"Comparativo  de C.Custo com Filiais"
Local lRet			:= .T.
Local nDivide		:= 1
Local lAtSlComp		:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)

PRIVATE Tamanho		:="G"
PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR255"
PRIVATE aReturn 	:= { STR0013, 1,STR0014, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  	:= "CTBR255"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

li 		:= 80
m_pag	:= 1                                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - atualizacao de saldos				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := STR0017+chr(13)  		//"Caso nao atualize os saldos compostos na"
cMensagem += STR0018+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
cMensagem += STR0019+chr(13)  		//"rodar a rotina de atualizacao de saldos "
cMensagem += STR0020+chr(13)  		//"para todas as filiais solicitadas nesse "
cMensagem += STR0021+chr(13)  		//"relatorio."

IF !lAtSlComp
	If !MsgYesNo(cMensagem,STR0009)	//"ATEN€ŽO"
		Return
	EndIf
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cad. c.custo eh compartilhado.POR DEFINICAO,   ³
//³ nao sera possivel emitir o relatorio com C.CUSTO             ³
//³ EXCLUSIVO !!!!                                   			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("CTT")
If SX2->X2_MODO == "E"
     lRet	:= .F.
     MSGALERT(STR0033)
EndIf

Pergunte("CTR255",.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Data Inicial                  	  		  ³
//³ mv_par02				// Data Final                        		  ³
//³ mv_par03				// C.Custo Inicial                         	  ³
//³ mv_par04				// C.Custo Final 							  ³
//³ mv_par05				// Filial 01?                            	  ³
//³ mv_par06				// Filial 02?                            	  ³
//³ mv_par07				// Filial 03?                            	  ³
//³ mv_par08				// Filial 04?                            	  ³
//³ mv_par09				// Filial 05?                            	  ³
//³ mv_par10				// Filial 06?                            	  ³
//³ mv_par11				// Imprime C.Custo:Sintet/Analit/Ambas   	  ³
//³ mv_par12				// Set Of Books				    		      ³
//³ mv_par13				// Saldos Zerados?			     		      ³
//³ mv_par14				// Moeda?          			     		      ³
//³ mv_par15				// Pagina Inicial  		     		    	  ³
//³ mv_par16				// Saldos? Reais / Orcados	/Gerenciais   	  ³
//³ mv_par17				// Filtra Segmento?					    	  ³
//³ mv_par18				// Conteudo Inicial Segmento?		   		  ³
//³ mv_par19				// Conteudo Final Segmento?		    		  ³
//³ mv_par20				// Conteudo Contido em?				    	  ³
//³ mv_par21				// Salta linha sintetica ?			    	  ³
//³ mv_par22				// Imprime valor 0.00    ?			    	  ³
//³ mv_par23				// Imprimir Codigo? Normal / Reduzido  		  ³
//³ mv_par24				// Divide por ?                   			  ³
//³ mv_par25				// Imprimir Ate o segmento?			   		  ³
//³ mv_par26				// Posicao Ant. L/P? Sim / Nao         		  ³
//³ mv_par27				// Data Lucros/Perdas?                 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	wnrel	:= "CTBR255"            //Nome Default do relatorio em Disco
	wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
EndIf
If nLastKey == 27
	Set Filter To
	Return
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par12)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par12)
Endif

If mv_par24 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par24 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par24 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par14,nDivide)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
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

RptStatus({|lEnd| CTR255Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR255IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 29.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio ->Comparat.C.Custo x 6 Filiais.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR255Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1   - A‡ao do Codeblock                                ³±±
±±³          ³ ExpC1   - T¡tulo do relat¢rio                              ³±±
±±³          ³ ExpC2   - Mensagem                                         ³±±
±±³          ³ ExpA1   - Matriz ref. Config. Relatorio                    ³±±
±±³          ³ ExpA2   - Matriz ref. a moeda                              ³±±
±±³          ³ ExpN1   - Fator de divisão dos valores.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR255Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,nDivide)

Local aColunas		:= {}
LOCAL CbTxt			:= Space(10)
Local CbCont		:= 0
LOCAL limite		:= 220
Local cabec1   		:= ""
Local cabec2   		:= ""
Local cSeparador	:= ""
Local cPicture
Local cDescMoeda
Local cCodMasc
Local cMascara
Local cArqTmp
Local dDataFim 		:= mv_par02
Local lFirstPage	:= .T.
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par22==1,.T.,.F.)
Local lPula			:= Iif(mv_par21==1,.T.,.F.) 
Local lNormal		:= Iif(mv_par23==1,.T.,.F.)
Local nDecimais
Local aTotCol		:= {0,0,0,0,0,0}
Local aTotGrp		:= {0,0,0,0,0,0}
Local cSegAte   	:= mv_par25
Local nDigitAte		:= 0
Local lImpAntLP		:= Iif(mv_par26 == 1,.T.,.F.)
Local dDataLP		:= mv_par27
Local aFiliais		:= {}
Local aDescFil		:= {}
Local nPergFil		:= 4 //Definido com 4, porque a primeira perg. de filial eh o mv_par05
Local cPergFil		:= ""
Local nTotLinha		:= 0
Local nTotGeral		:= 0
Local nCont			:= 0
Local nVezes		:= 0
Local cDescFil		:= "" 
Local aAreaSM0		:= SM0->(GetArea())

cDescMoeda 	:= Alltrim(aCtbMoeda[2])
If !Empty(aCtbMoeda[6])
	cDescMoeda += STR0007 + aCtbMoeda[6]			// Indica o divisor
EndIf	

nDecimais 	:= DecimalCTB(aSetOfBook,mv_par14)

If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCCUS")
Else
	cMascara 	:= RetMasCtb(aSetOfBook[6],@cSeparador)
EndIf
cPicture 		:= aSetOfBook[4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par11 == 1
	Titulo:=	STR0008	//"COMPARATIVO DE FILIAIS SINTETICO DE "
ElseIf mv_par11 == 2
	Titulo:=	STR0005	//"COMPARATIVO DE FILIAIS ANALITICO DE "
ElseIf mv_par11 == 3
	Titulo:=	STR0012	//"COMPARATIVO DE "
EndIf

Titulo += 	DTOC(mv_par01) + STR0006 + Dtoc(mv_par02) + STR0007 + cDescMoeda

If mv_par16 > "1"			
	Titulo += " (" + Tabela("SL", mv_par16, .F.) + ")"
Endif                     

For nCont := 1 to 6       	
	cPergFil	:= &("mv_par"+Strzero(nPergFil+nCont,2))		
	If Empty(cPergFil)            
		AADD(aFiliais,"")
	Else
		AADD(aFiliais,cPergFil)
	EndIf                 	
Next                      

For nCont := 1 to Len(aFiliais)
	If (!Empty(aFiliais[nCont]))
		If FindFunction("FWFilialName")
			cDescFil := FWFilialName(cEmpAnt,Subs(aFiliais[nCont],1,2),1)
		Else
		    SM0->(MsSeek(cEmpAnt+Subs(aFiliais[nCont],1,2)))
			 cDescFil := SM0->M0_FILIAL
		EndIf
		If !Empty(cDescFil) 	  
			AADD(aDescFil,cDescFil)
		Else
			AADD(aDescFil,Space(15))
		EndIf
	Else     
		AADD(aDescFil,Space(15))					
	EndIf	
Next

cabec1 := STR0004  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   MOV FILIAL 01   |   MOV FILIAL 02   |   MOV FILIAL 03   |   MOV FILIAL 04   |   MOV FILIAL 05   |   MOV FILIAL 06   |   TOTAL GERAL     |"
cabec2 := "|                             |                                |" + Space(6)+aDescFil[1] +"|"+Space(6)+aDescFil[2]+"|"+Space(6)+aDescFil[3]+"|"+Space(6)+aDescFil[4]+"|"+Space(6)+aDescFil[5]+"|"+Space(6)+aDescFil[6]+"|"
                                                                                                             
aColunas := { 000, 001, 030, 032, 063, 065, 085, 087, 107, 109, 129, 131, 151, 153, 173, 175, 195, 197, 219}

m_pag := mv_par15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTU","CTT",,,mv_par03,mv_par04,,,,,mv_par14,;
				mv_par16,aSetOfBook,mv_par17,mv_par18,mv_par19,mv_par20,;
				.F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,"M",.T.,aFiliais,,,,,,,,aReturn[7])},;
				STR0015,STR0003) //"Criando Arquivo Tempor rio..." "Comparativo de Contas Contabeis com Filiais"
				  				
// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
    nDigitAte	:= CtbRelDig(cSegAte,cMascara) 	
EndIf		
				
// Trata cArqTmp quando GerComp não encontra dados
If Select("cArqTmp") == 0
	Return .F.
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

SetRegua(RecCount())

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0010   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par11 == 1					// So imprime Sinteticas
		If TIPOCC == "2"
			For nVezes := 1 to Len(aFiliais)
				aTotCol[nVezes] +=&("COLUNA"+Str(nVezes,1))
				aTotGrp[nVezes] +=&("COLUNA"+Str(nVezes,1))									
			Next							
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If TIPOCC == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	If mv_par13 == 2						// Saldos Zerados nao serao impressos
		If (Abs(COLUNA1)+Abs(COLUNA2)+Abs(COLUNA3)+Abs(COLUNA4)+Abs(COLUNA5)+Abs(COLUNA6)) == 0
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

	If NIVEL1				// Sintetica de 1o. grupo
		li 	:= 60
	EndIf

	IF li > 58 
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	End
 
	//Total da Linha
	nTotLinha	:= COLUNA1+COLUNA2+COLUNA3+COLUNA4+COLUNA5+COLUNA6
	
	@ li,aColunas[COL_SEPARA1] 		PSAY "|"
	If lNormal
		If TIPOCC == "2" 		// Analitica -> Desloca 2 posicoes
			EntidadeCTB(CUSTO,li,aColunas[COL_CUSTO]+2,20,.F.,cMascara,cSeparador)
		Else	
			EntidadeCTB(CUSTO,li,aColunas[COL_CUSTO],20,.F.,cMascara,cSeparador)
		EndIf	
	Else
		If TIPOCC == "2"		// Analitica -> Desloca 2 posicoes
			@li,aColunas[COL_CUSTO] PSAY Alltrim(CCRES)
		Else
			@li,aColunas[COL_CUSTO] PSAY Alltrim(CUSTO)
		EndIf						
	EndIf	
	@ li,aColunas[COL_SEPARA2] 		PSAY "|"
	@ li,aColunas[COL_DESCRICAO] 	PSAY Substr(DESCCC,1,31)
	@ li,aColunas[COL_SEPARA3]		PSAY "|"
	ValorCTB(COLUNA1,li,aColunas[COL_COLUNA1],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(COLUNA2,li,aColunas[COL_COLUNA2],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(COLUNA3,li,aColunas[COL_COLUNA3],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(COLUNA4,li,aColunas[COL_COLUNA4],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(COLUNA5,li,aColunas[COL_COLUNA5],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(COLUNA6,li,aColunas[COL_COLUNA6],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"
	ValorCTB(nTotLinha,li,aColunas[COL_TOTAL],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA10] PSAY "|"
	
	lJaPulou := .F.
	
	If lPula .And. TIPOCC == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		@ li,aColunas[COL_SEPARA9] PSAY "|"
		@ li,aColunas[COL_SEPARA10]PSAY "|"			
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf			

	************************* FIM   DA  IMPRESSAO *************************

	If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
		If TIPOCC == "2"
			For nVezes := 1 to Len(aFiliais)
				aTotCol[nVezes] +=&("COLUNA"+Str(nVezes,1))
				aTotGrp[nVezes] +=&("COLUNA"+Str(nVezes,1))									
			Next							
		EndIf

    	Endif			

	dbSkip()       
	If lPula .And. TIPOCC == "1" 			// Pula linha entre sinteticas
		If !lJaPulou
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			@ li,aColunas[COL_SEPARA8] PSAY "|"             
			@ li,aColunas[COL_SEPARA9] PSAY "|"             			
			@ li,aColunas[COL_SEPARA10] PSAY "|"             			
			li++
		EndIf	
	EndIf		
EndDO

IF li != 80 .And. !lEnd
	IF li > 58 
		@Prow()+1,00 PSAY	Replicate("-",limite)
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		li++
	End
	
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,aColunas[COL_SEPARA1] PSAY "|"
	@li,aColunas[COL_CUSTO]   PSAY STR0011  		//"T O T A I S  D O  P E R I O D O : "
	@ li,aColunas[COL_SEPARA3]		PSAY "|"
	ValorCTB(aTotCol[1],li,aColunas[COL_COLUNA1],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(aTotCol[2],li,aColunas[COL_COLUNA2],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(aTotCol[3],li,aColunas[COL_COLUNA3],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(aTotCol[4],li,aColunas[COL_COLUNA4],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(aTotCol[5],li,aColunas[COL_COLUNA5],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(aTotCol[6],li,aColunas[COL_COLUNA6],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"                                                                       
	
	//TOTAL GERAL
	nTotGeral	:= aTotCol[1]+aTotCol[2]+aTotCol[3]+aTotCol[4]+aTotCol[5]+aTotCol[6]
	ValorCTB(nTotGeral,li,aColunas[COL_TOTAL],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)	
	nTotGeral	:= 0
		
	@ li,aColunas[COL_SEPARA10] PSAY "|"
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
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	
dbselectArea("CT2")

MS_FLUSH()

RestArea(aAreaSM0)

Return .F.