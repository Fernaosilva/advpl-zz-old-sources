#Include "CTBR195.CH"
#Include "PROTHEUS.Ch"

#DEFINE TAM_VALOR	32


// 17/08/2009 -- Filial com mais de 2 caracteres

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR195  ³ Autor ³ Cicero J. Silva   	³ Data ³ 04.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Centro de Custo/Conta/Item/Cl. Valor			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR195        											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR195()

Local aArea := GetArea()
Local oReport          

Local lOk := .T.
Local aCtbMoeda		:= {}
Local nDivide		:= 1
Local nQuadro		:= 0 

PRIVATE cTipoAnt	:= ""
PRIVATE cPerg	 	:= "CTR195"
PRIVATE nomeProg  	:= "CTBR195"  
PRIVATE aQuadro := { "","","","","","","",""}              
PRIVATE oTRF1
PRIVATE oTRF2
PRIVATE nTotMov	:= 0
PRIVATE lMov		:= .F. // eh private por necessidade da TRFunction
PRIVATE nTotdbt		:= 0
PRIVATE nTotcrt		:= 0
PRIVATE titulo

	If FindFunction("TRepInUse") .And. TRepInUse()
		
		For nQuadro :=1 To Len(aQuadro)
			aQuadro[nQuadro] := Space(Len(CriaVar("CT1_CONTA")))
		Next	
		
		CtbCarTxt()

		Pergunte(cPerg,.T.) // Precisa ativar as perguntas antes das definicoes.

		If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
			lOk := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
		//³ Gerencial -> montagem especifica para impressao)			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !ct040Valid(mv_par12) // Set Of Books
			lOk := .F.
		EndIf 

		If mv_par29 == 2			// Divide por cem
			nDivide := 100
		ElseIf mv_par29 == 3		// Divide por mil
			nDivide := 1000
		ElseIf mv_par29 == 4		// Divide por milhao
			nDivide := 1000000
		EndIf	

		If lOk
			aCtbMoeda  	:= CtbMoeda(mv_par13,nDivide) // Moeda?
		   If Empty(aCtbMoeda[1])
		      Help(" ",1,"NOMOEDA")
		      lOk := .F.
		   Endif
		Endif

		If lOk
			oReport := ReportDef(aCtbMoeda,nDivide,aQuadro)
			oReport:PrintDialog()
		EndIf
	Else
		CTBR195R3() // Executa versão anterior do fonte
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
Static Function ReportDef(aCtbMoeda,nDivide,aQuadro)

Local oReport
Local oS1CCusto
Local oS2Conta 
Local oS3Item
Local oS4CVlr

Local oBreak

Local cSayCC		:= CtbSayApro("CTT")
Local cSayItem		:= CtbSayApro("CTD")
Local cSayClVl		:= CtbSayApro("CTH")

Local cDesc1 		:= STR0001+ Upper(cSayCC)+ " / " + Upper(STR0021)+" / "+Upper(cSayItem	) + " / " + Upper(cSayClVl) //"Este programa ira imprimir o Balancete de  / Conta  / "
Local cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"

Local aTamCC    	:= TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamConta		:= TAMSX3("CT1_CONTA")
Local aTamCtaRes	:= TAMSX3("CT1_RES")
Local aTamItem  	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES")
                                            
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+mv_par13))
Local nTamCta 		:= Len(CriaVar("CT1->CT1_DESC"+mv_par13))
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+mv_par13))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+mv_par13))

Local lPula			:= Iif(mv_par23==1,.T.,.F.) 

Local lCNormal		:= Iif(mv_par25==1,.T.,.F.)
Local lCCNormal		:= Iif(mv_par26 == 1,.T.,.F.)
Local lItNormal		:= Iif(mv_par27 == 1,.T.,.F.)
Local lCvNormal		:= Iif(mv_par28 == 1,.T.,.F.)

Local lPrintZero	:= Iif(mv_par24==1,.T.,.F.)
Local cSegAte 	   	:= mv_par16 // Imprimir ate o Segmento?
Local lPulaPag		:= Iif(mv_par22==1,.T.,.F.)

Local nDigitAte		:= 0
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cSepara3		:= ""
Local cSepara4		:= ""
Local aSetOfBook := CTBSetOf(mv_par12)	
	
Local cMascara1		:= IIF (Empty(aSetOfBook[6]),GetMv("MV_MASCCUS"),RetMasCtb(aSetOfBook[6],@cSepara1))//Mascara do Centro de Custo
Local cMascara2		:= IIF (Empty(aSetOfBook[2]),GetMv("MV_MASCARA"),RetMasCtb(aSetOfBook[2],@cSepara2))//Mascara da Conta
Local cMascara3		:= IIF (Empty(aSetOfBook[7]),"",RetMasCtb(aSetOfBook[7],@cSepara3))//Mascara do Item 
Local cMascara4		:= IIF (Empty(aSetOfBook[8]),"",RetMasCtb(aSetOfBook[8],@cSepara4))//Mascara da Classe de Valor

Local cPicture 		:= aSetOfBook[4]
Local nDecimais 	:= DecimalCTB(aSetOfBook,mv_par13)
Local cDescMoeda 	:= aCtbMoeda[2]

Local bCdCUSTO	:= {|| EntidadeCTB(cArqTmp->CUSTO,,,20,.F.,cMascara1,cSepara1,,,,,.F.) }
Local bCdCCRES	:= {|| EntidadeCTB(cArqTmp->CCRES,,,20,.F.,cMascara1,cSepara1,,,,,.F.) }

Local bCdCONTA	:= {|| IIF(Empty(cArqTmp->ITEM) .And. Empty(cArqTmp->CLVL),IIF(cArqTmp->TIPOCONTA=="1","","  ")+EntidadeCTB(cArqTmp->CONTA,,,25 ,.F.,cMascara2,cSepara2,,,,,.F.),"")}
Local bCdCTRES	:= {|| IIF(Empty(cArqTmp->ITEM) .And. Empty(cArqTmp->CLVL),IIF(cArqTmp->TIPOCONTA=="1","","  ")+EntidadeCTB(cArqTmp->CTARES,,,20,.F.,,,,,,,.F.),"")}

Local bCdITEM	:= {|| IIF(Empty(cArqTmp->CLVL),EntidadeCTB(cArqTmp->ITEM,,,20,.F.,cMascara3,cSepara3,,,,,.F.),"")}
Local bCdITRES	:= {|| IIF(Empty(cArqTmp->CLVL),EntidadeCTB(cArqTmp->ITEMRES,,,20,.F.,,,,,,,.F.),"")}

Local bCdCVRL	:= {|| EntidadeCTB(cArqTmp->CLVL,,,20,.F.,cMascara4,cSepara4,,,,,.F.) }
Local bCdCVRES	:= {|| EntidadeCTB(cArqTmp->CLVLRES,,,20,.F.,,,,,,,.F.) }

Local lColDbCr 		:= IIf(cPaisLoc $ "RUS",.T.,.F.) // Disconsider cTipo in ValorCTB function, setting cTipo to empty
Local lRedStorn		:= IIf(cPaisLoc $ "RUS",SuperGetMV("MV_REDSTOR",.F.,.F.),.F.) // Parameter to activate Red Storn

	  titulo	:= STR0003+ Upper(cSayCC)+ " / " +  Upper(STR0021)+" / "+Upper(cSayItem)+ " / " + Upper(cSayClVl)	//"Balancete de Verificacao  / Conta / "
	  lMov		:= IIF(mv_par21 == 1,.T.,.F.) // Imprime movimento ?


oReport := TReport():New(nomeProg,Capital(titulo),cPerg,{|oReport| ReportPrint(oReport,aSetOfBook,cDescMoeda,cSayCC,cSayItem,cSayClVl,nDivide)},cDesc1+cDesc2)
oReport:SetLandScape(.T.)

// Sessao 1
oS1CCusto := TRSection():New(oReport,STR0040 ,{"cArqTmp", "CTT"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)  //"Centro de Custo"
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)

TRCell():New(oS1CCusto,"CUSTO"		,"cArqTmp",STR0040,/*Picture*/,aTamCC[1]+6		,/*lPixel*/,bCdCUSTO) //"Centro de Custo"
TRCell():New(oS1CCusto,"CCRES"		,"cArqTmp",STR0041,/*Picture*/,aTamCCRes[1]	,/*lPixel*/,bCdCCRES)  //"CODIGO REDUZIDO C. CUSTO"
TRCell():New(oS1CCusto,"DESCCC"		,"cArqTmp",STR0042,/*Picture*/,nTamCC			,/*lPixel*/,/*{|| }*/)  //"DESCRICAO"
TRPosition():New( oS1CCusto, "CTT", 1, {|| xFilial("CTT") + cArqTMP->CUSTO })
oS1CCusto:SetLineStyle()
oS1CCusto:SetNoFilter({"cArqTmp", "CTT"})

If lCCNormal
	oS1CCusto:Cell("CCRES"	):Disable()
Else
	oS1CCusto:Cell("CUSTO"	):Disable() 
EndIf

If lPulaPag
	oS1CCusto:SetPageBreak(.T.)
EndIf

//Somente sera impresso centro de custo analitico	
oS1CCusto:SetLineCondition({|| IIF(cArqTmp->TIPOCC == "1",.F.,.T.) })

// Sessao 2
oS2Conta := TRSection():New(oS1CCusto, UPPER(STR0043),{"cArqTmp", "CT1", "CTH", "CTD"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)  //
oS2Conta:SetTotalInLine(.F.)
oS2Conta:SetHeaderPage()

TRCell():New(oS2Conta,"CONTA"		,"cArqTmp",UPPER(STR0043),/*Picture*/,aTamConta[1],/*lPixel*/, bCdCONTA ) //"CONTA"			
TRCell():New(oS2Conta,"CTARES"		,"cArqTmp",UPPER(STR0044),/*Picture*/,aTamCtaRes[1]		,/*lPixel*/, bCdCTRES ) //"CONTA RES"
TRCell():New(oS2Conta,"ITEM"		,"cArqTmp",UPPER(STR0045),/*Picture*/,aTamItem[1]		,/*lPixel*/, bCdITEM  ) //"ITEM"
TRCell():New(oS2Conta,"ITEMRES"		,"cArqTmp",UPPER(STR0046),/*Picture*/,aTamItRes[1]		,/*lPixel*/, bCdITRES )  //"ITEM RES"
TRCell():New(oS2Conta,"CLVL"		,"cArqTmp",UPPER(STR0047),/*Picture*/,aTamClVl[1]		,/*lPixel*/, bCdCVRL  ) //"CL.VALOR"		
TRCell():New(oS2Conta,"CLVLRES"		,"cArqTmp",UPPER(STR0048),/*Picture*/,aTamCVRes[1]		,/*lPixel*/, bCdCVRES ) //"CL.VALOR RES."
TRCell():New(oS2Conta,"DESC"		,"cArqTmp",UPPER(STR0042),/*Picture*/,nTamCta-10	,/*lPixel*/,{|| IIF( !Empty(cArqTmp->CLVL), cArqTmp->DESCCLVL, IIF( !Empty(cArqTmp->ITEM), cArqTmp->DESCITEM,cArqTmp->DESCCTA ) ) },,.T., ) //"DESCRICAO"		
TRCell():New(oS2Conta,"SALDOANT"	,"cArqTmp",UPPER(STR0049),/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOANT ,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)},/*"RIGHT"*/,,"CENTER")  //"SALDO ANTERIOR"
TRCell():New(oS2Conta,"SALDODEB"	,"cArqTmp",UPPER(STR0050),/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDODEB ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.,lColDbCr)},/*"RIGHT"*/,,"CENTER")  //"DEBITO"
TRCell():New(oS2Conta,"SALDOCRD"	,"cArqTmp",UPPER(STR0051),/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOCRD ,,,TAM_VALOR,nDecimais,.F.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.,lColDbCr)},/*"RIGHT"*/,,"CENTER") //"CREDITO"
TRCell():New(oS2Conta,"MOVIMENTO"	,"cArqTmp",UPPER(STR0052),/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->MOVIMENTO,,,TAM_VALOR,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)},/*"RIGHT"*/,,"CENTER")  //"MOVIMENTO DO PERIODO"
TRCell():New(oS2Conta,"SALDOATU"	,"cArqTmp",UPPER(STR0053),/*Picture*/,TAM_VALOR	,/*lPixel*/,{|| ValorCTB(cArqTmp->SALDOATU ,,,TAM_VALOR+5,nDecimais,.T.,cPicture,cArqTmp->NORMAL,,,,,,lPrintZero,.F.)},/*"RIGHT"*/,,"CENTER")  //"SALDO ATUAL"
TRPosition():New( oS2Conta, "CTH", 1, {|| xFilial("CTH") + cArqTMP->CLVL })
TRPosition():New( oS2Conta, "CTD", 1, {|| xFilial("CTD") + cArqTMP->ITEM })
TRPosition():New( oS2Conta, "CT1", 1, {|| xFilial("CT1") + cArqTMP->CONTA})

If lCNormal
	oS2Conta:Cell("CTARES"	):Disable()
Else
	oS2Conta:Cell("CONTA"	):Disable() 
EndIf
If lItNormal
	oS2Conta:Cell("ITEMRES"):Disable()
Else
	oS2Conta:Cell("ITEM"):Disable() 
EndIf
If lCvNormal //Se Imprime Codigo Reduzido
	oS2Conta:Cell("CLVLRES"):Disable()
Else
	oS2Conta:Cell("CLVL"):Disable()
EndIf
If !lMov //Nao Imprime Coluna Movimento!!
	oS2Conta:Cell("MOVIMENTO"):Disable()
EndIf  

If oReport:GetOrientation() == 1
	If lMov
		oS2Conta:Cell("DESC"):Disable() 
	EndIf
EndIf

oS2Conta:SetNoFilter({"cArqTmp", "CT1", "CTH", "CTD"})
oS2Conta:SetLinesBefore(0)

oS2Conta:OnPrintLine( {|| ( IIf( lPula .And. (cTipoAnt == "1" .Or. (cArqTmp->TIPOCONTA == "1" .And. cTipoAnt == "2")), oReport:SkipLine(),NIL),;
								 cTipoAnt := cArqTmp->TIPOCONTA;
							)  })

	oS2Conta:SetLineCondition({|| f195Fil(cSegAte, nDigitAte,cMascara2) })
	
	oBreak:= TRBreak():New(oS2Conta,{ || cArqTmp->CUSTO },Capital(STR0020+cSayCC),.F.)
	
	oBreak:OnBreak({ || nTotdbt := oTRF1:GetValue(),nTotcrt := oTRF2:GetValue() })

	oTRF1 := TRFunction():New(oS2Conta:Cell("SALDODEB"),nil,"SUM",oBreak,/*Titulo*/,/*cPicture*/,{ || f195Soma("D",cSegAte) },.F.,.F.,.F.,oS2Conta)
	oTRF1:disable()
	 		 TRFunction():New(oS2Conta:Cell("SALDODEB"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ValorCTB(nTotdbt,,,TAM_VALOR,nDecimais,.F.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr) },.F.,.F.,.F.,oS2Conta)
	
	oTRF2 := TRFunction():New(oS2Conta:Cell("SALDOCRD"),nil,"SUM",oBreak,/*Titulo*/,/*cPicture*/,{ || f195Soma("C",cSegAte) },.F.,.F.,.F.,oS2Conta)
	oTRF2:disable()
			 TRFunction():New(oS2Conta:Cell("SALDOCRD"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ValorCTB(nTotcrt,,,TAM_VALOR,nDecimais,.F.,cPicture,"2",,,,,,lPrintZero,.F.,lColDbCr) },.F.,.F.,.F.,oS2Conta)

	If lRedStorn
		TRFunction():New(oS2Conta:Cell("MOVIMENTO"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ( nTotMov := RedStorTt(nTotdbt,nTotcrt,,,"T"),;
		IIF ( lMov,; 
					ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"1",,,,,,lPrintZero,.F.,lColDbCr),;
				    nil);
			)},.F.,.F.,.F.,oS2Conta)
	Else
		TRFunction():New(oS2Conta:Cell("MOVIMENTO"),nil,"ONPRINT",oBreak,/*Titulo*/,/*cPicture*/,{ || ( nTotMov := (nTotcrt - nTotdbt),;
		IIF ( lMov, IIF ( nTotMov < 0,;
	                       ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"1",,,,,,lPrintZero,.F.),;
				           IIF ( nTotMov > 0,ValorCTB(nTotMov,,,TAM_VALOR,nDecimais,.T.,cPicture,"1",,,,,,lPrintZero,.F.),nil) ), nil) )},.F.,.F.,.F.,oS2Conta)
	Endif
	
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
Static Function ReportPrint(oReport,aSetOfBook,cDescMoeda,cSayCC,cSayItem,cSayClVl,nDivide)

Local oS1CCusto 	:= oReport:Section(1)
Local oS2Conta		:= oReport:Section(1):Section(1)

Local cArqTmp		:= ""
Local cFiltro		:= oS1CCusto:GetAdvplExp("CTT")

Local dDataLP  		:= mv_par31
Local dDataFim 		:= mv_par02

Local lImpAntLP		:= Iif(mv_par30==1,.T.,.F.)
Local lPrintZero	:= Iif(mv_par24==1,.T.,.F.)    

If oReport:GetOrientation() == 1
	If lMov
		oS2Conta:Cell("DESC"):Disable() 
	Else
		oS2Conta:Cell("DESC"):SetSize(28)	
	EndIf
EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par11 == 1
		titulo:=	STR0006   	//"BALANCETE ANALITICO DE  "
	ElseIf mv_par11 == 2
		titulo:=	STR0007 	//"BALANCETE SINTETICO DE  "
	ElseIf mv_par11 == 3
		titulo:=	STR0008 	//"BALANCETE DE  "
	EndIf
	                                                           
	titulo += 	Upper(cSayCC) + "/" + Upper(STR0021) + "/" + Upper(cSayItem) + "/" + Upper(cSayClVl)
	titulo += 	STR0009 + DTOC(mv_par01) + STR0010 + Dtoc(mv_par02) + 	STR0011 + cDescMoeda
	
	If mv_par15 > "1"
		titulo += " (" + Tabela("SL", mv_par13, .F.) + ")"
	EndIf
	
	If nDivide > 1			
		titulo += " (" + STR0022 + Alltrim(Str(nDivide)) + ")"
	EndIf	
	
//	oReport:SetTitle(titulo)
	oReport:SetPageNumber(mv_par14) //mv_par14	-	Pagina Inicial
	oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport) } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Arquivo Temporario para Impressao					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;                        
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			 mv_par01,mv_par02,"CTI","",mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,mv_par08,mv_par09,mv_par10,mv_par13,;
			  mv_par15,aSetOfBook,mv_par17,mv_par18,mv_par19,mv_par20,;
			   .F.,.T.,,"CTT",lImpAntLP,dDataLP, nDivide,.F.,,,,,,,,,,,,,,,cFiltro /*aReturn[7]*/,,,,,.T.,.T./*lImpEntGer*/)},;									
			    (STR0014),;  //"Criando Arquivo Tempor rio..."
				 (STR0003)+Upper(cSayCC)+ " / "+Upper(STR0021)+ " / " + Upper(cSayItem)+ " / " + Upper(cSayClVl))      //"Balancete Verificacao "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao do relatorio                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("cArqTmp")
	dbGotop()
	//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
	//nao esta disponivel e sai da rotina.
	If !( RecCount() == 0 .And. !Empty(aSetOfBook[5]) )
		
		oS2Conta:SetParentFilter( { |cParam| cArqTmp->CUSTO == cParam },{ || cArqTmp->CUSTO })// SERVE PARA IMPRIMIR O TITULO DA SECAO PAI


		oS1CCusto:Print()
		
	EndIf
	
dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
//	Ferase(cArqTmp+GetDBExtension())
//	FErase("cArqInd"+OrdBagExt())
EndIf	
dbselectArea("CT2")


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f195Soma  ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR195                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f195Soma(cTipo,cSegAte)

Local nRetValor		:= 0

	If Empty(cArqTmp->ITEM) .And. Empty(cArqTmp->CLVL)
		If mv_par11 == 1					// So imprime Sinteticas - Soma Sinteticas
			If cArqTmp->TIPOCONTA == "1" .And. cArqTmp->NIVEL1
				If cTipo == "D"
					nRetValor := cArqTmp->SALDODEB
				ElseIf cTipo == "C"
					nRetValor := cArqTmp->SALDOCRD
				EndIf
			EndIf
		Else								// Soma Analiticas
			If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
				If cArqTmp->TIPOCONTA == "2"
					If cTipo == "D"
						nRetValor := cArqTmp->SALDODEB
					ElseIf cTipo == "C"
						nRetValor := cArqTmp->SALDOCRD
					EndIf
				EndIf
			Else							//Se tiver filtragem, somo somente as sinteticas
				If cArqTmp->TIPOCONTA == "1" .And. cArqTmp->NIVEL1
					If cTipo == "D"
						nRetValor := cArqTmp->SALDODEB
					ElseIf cTipo == "C"
						nRetValor := cArqTmp->SALDOCRD
					EndIf
				EndIf
	    	Endif
		EndIf                     
	EndIf
	
Return nRetValor                                                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f195Fil   ºAutor  ³Cicero J. Silva     º Data ³  24/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR195                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f195Fil(cSegAte, nDigitAte,cMascara2)

Local lDeixa	:= .T.
Local nCont    := 0

	If mv_par11 == 1					// So imprime Sinteticas
		If cArqTmp->TIPOCONTA == "2"
			lDeixa := .F.
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If cArqTmp->TIPOCONTA == "1"
			lDeixa := .F.
		EndIf
	EndIf

	// Verifica Se existe filtragem Ate o Segmento
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		For nCont := 1 to Val(cSegAte)
			nDigitAte += Val(Subs(cMascara2,nCont,1))	
		Next
		If Len(Alltrim(cArqTmp->CONTA)) > nDigitAte
			lDeixa := .F.
		Endif
	EndIf

dbSelectArea("cArqTmp")

Return (lDeixa)

/*

------------------------------------------------------- RELESE 3 ---------------------------------------------------------------

*/

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA  			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_ITEM   			4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_CLVL   			6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_DESCRICAO		8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_SALDO_ANT    	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_VLR_DEBITO   	12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_VLR_CREDITO  	14
#DEFINE 	COL_SEPARA8			15
#DEFINE 	COL_MOVIMENTO 		16
#DEFINE 	COL_SEPARA9			17                                                                                       
#DEFINE 	COL_SALDO_ATU 		18
#DEFINE 	COL_SEPARA10		19

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR195R3³ Autor ³ Simone Mie Sato   	³ Data ³ 06.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Centro de Custo/Conta/Item/Cl. Valor			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr195R3()    											  ³±±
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
Function CTBR195R3()

Local aSetOfBook
Local aCtbMoeda		:= {}

Local cSayCC		:= CtbSayApro("CTT")
Local cSayItem		:= CtbSayApro("CTD")
Local cSayClVl		:= CtbSayApro("CTH")
Local cDesc1 		:= STR0001+ Upper(cSayCC)+ " / " + Upper(STR0021)+" / "+Upper(cSayItem	) + " / " + Upper(cSayClVl) //"Este programa ira imprimir o Balancete de  / Conta  / "
Local cDesc2 		:= STR0002  //"de acordo com os parametros solicitados pelo Usuario"
Local cString		:= "CTT"

Local lRet			:= .T.

Local nDivide		:= 1
Local nQuadro		:= 0 

Local wnrel
Local titulo 		:= STR0003+ Upper(cSayCC)+ " / " +  Upper(STR0021)+" / "+Upper(cSayItem)+ " / " + Upper(cSayClVl)	//"Balancete de Verificacao  / Conta / "


PRIVATE aReturn 	:= { STR0015, 1,STR0016, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE cPerg	 	:= "CTR195"
PRIVATE nLastKey 	:= 0
PRIVATE nomeProg  	:= "CTBR195"
PRIVATE Tamanho		:="G"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf
                                                                     
li 		:= 80
m_pag	:= 1

Private aQuadro := { "","","","","","","",""}              

For nQuadro :=1 To Len(aQuadro)
	aQuadro[nQuadro] := Space(Len(CriaVar("CT1_CONTA")))
Next	

CtbCarTxt()

Pergunte("CTR195",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	   	³
//³ mv_par01				// Data Inicial              	       	³
//³ mv_par02				// Data Final                          	³
//³ mv_par03				// Conta Inicial                       	³
//³ mv_par04				// Conta Final  					   	³
//³ mv_par05				// Do Centro de Custo                  	³
//³ mv_par06				// Ate Centro de Custo                 	³
//³ mv_par07				// Do Item                             	³
//³ mv_par08				// Ate o Item                          	³
//³ mv_par09				// Da Classe de Valor                  	³
//³ mv_par10				// Ate a Classe de Valor               	³
//³ mv_par11				// Imprime Contas: Sintet/Analit/Ambas 	³
//³ mv_par12				// Configuracao de Livros			  	³	
//³ mv_par13				// Moeda?          			     	   	³
//³ mv_par14				// Pagina Inicial  		     		   	³
//³ mv_par15				// Saldos? Reais / Orcados	/Gerenciais	³
//³ mv_par16				// Imprimir ate o Segmento?			   	³
//³ mv_par17				// Filtra Segmento?					   	³
//³ mv_par18				// Conteudo Inicial Segmento?		   	³
//³ mv_par19				// Conteudo Final Segmento?		       	³
//³ mv_par20				// Conteudo Contido em?				   	³
//³ mv_par21				// Imprime Coluna Mov ?				   	³
//³ mv_par22				// Pula Pagina                         	³
//³ mv_par23				// Salta linha sintetica ?			    ³
//³ mv_par24				// Imprime valor 0.00    ?			    ³
//³ mv_par25				// Imprimir Conta?Normal/Reduzido      	³
//³ mv_par26				// Imprimir CC?Normal / Reduzido       	³
//³ mv_par27				// Imprimir Item?Normal / Reduzido		³                                                                     
//³ mv_par28				// Imprimir Cl.Valor?Normal/Reduzido	³                                                                     
//³ mv_par29				// Divide por ?                   		³                                                                     
//³ mv_par30				// Posicao Ant. L/P? Sim / Nao         	³
//³ mv_par31 				// Data Lucros/Perdas?                	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR195"            //Nome Default do relatorio em Disco
//wnrel 	:= SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)
wnrel 	:= SetPrint(,wnrel,cPerg,@titulo,cDesc1,cDesc2,,.F.,"",,Tamanho)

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

If mv_par29 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par29 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par29 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par13,nDivide)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet
	Set Filter To
	Return
EndIf

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR195Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayCC,cSayItem,cSayClVl,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR195IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 06.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete Centro de Custo/Conta/Item  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR180Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,cSayCC,   ³±±
±±³          ³           cSayItem,cSayClVl,nDivide)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1   - A‡ao do Codeblock                                ³±±
±±³          ³ ExpC1   - T¡tulo do relat¢rio                              ³±±
±±³          ³ ExpC2   - Mensagem                                         ³±±
±±³          ³ ExpA1   - Matriz ref. Config. Relatorio                    ³±±
±±³          ³ ExpA2   - Matriz ref. a moeda                              ³±±
±±³          ³ ExpC3   - Descricao do C.custo utilizada pelo usuario.     ³±±
±±³          ³ ExpC4   - Descricao do Item utilizado pelo usuario.        ³±±
±±³          ³ ExpC5   - Descricao da Classe de Valor utiliz.pelo usuario ³±±
±±³          ³ ExpN1   - Fator de divisao dos valores.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR195Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,cSayCC,cSayItem,cSayClVl,nDivide)

LOCAL CbTxt			:= Space(10)
Local CbCont		:= 0
LOCAL tamanho		:= "G"
LOCAL limite		:= 220
Local cabec1  		:= ""
Local cabec2		:= ""

Local aColunas

Local cSepara1  	:= ""
Local cSepara2      := ""
Local cSepara3		:= ""
Local cSepara4		:= ""
Local cPicture
Local cDescMoeda
Local cMascara1
Local cMascara2          
Local cMascara3          
Local cMascara4
Local cGrupo		:= ""
Local cItemAnt		:= ""
Local cItemRes		:= ""
Local cSegAte   	:= mv_par16
Local cArqTmp		:= ""
Local cCCSup		:= ""//Centro de Custo Superior do centro de custo atual
Local cAntCCSup		:= ""//Centro de Custo Superior do centro de custo anterior
Local lCCNormal		:= Iif(mv_par26 == 1,.T.,.F.)

Local dDataLP		:= mv_par31
Local dDataFim		:= mv_par02

Local lImpAntLP		:= Iif(mv_par30 == 1,.T.,.F.)
Local lFirstPage	:= .T.
Local lPula			:= Iif(mv_par23==1,.T.,.F.) 
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par24==1,.T.,.F.)
Local lImpMov		:= .F.
Local lSaltaPag		:= .F.
Local lPulaPag		:= Iif(mv_par22==1,.T.,.F.)

Local nDecimais
Local nTotDeb		:= 0
Local nTotCrd		:= 0
Local nTotMov		:= 0
Local nCCTMov 		:= 0
Local nTamCC		:= 0
Local nTotCCDeb		:= 0
Local nTotCCCrd		:= 0
Local nCCSldAnt		:= 0
Local nCCSldAtu		:= 0
Local nTotSldAnt	:= 0
Local nTotSldAtu	:= 0
Local nDigitAte		:= 0
Local nDigCCAte		:= 0
Local nRegTmp		:= 0	
Local n         
Local nCont			:= 0 

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par13)

// Mascara do Centro de Custo
If Empty(aSetOfBook[6])
	cMascara1 := GetMv("MV_MASCCUS")
Else
	cMascara1 := RetMasCtb(aSetOfBook[6],@cSepara1)
EndIf

//Mascara da Conta
If Empty(aSetOfBook[2])
	cMascara2 := GetMv("MV_MASCARA")
Else
	cMascara2 	:= RetMasCtb(aSetOfBook[2],@cSepara2)
EndIf             

//Mascara do Item 
If !Empty(aSetOfBook[7])
	cMascara3	:= RetMasCtb(aSetOfBook[7],@cSepara3)
Else
	cMascara3	:= ""
EndIf                                       

If !Empty(aSetOfBook[8])
	cMascara4	:= RetMasCtb(aSetOfBook[8],@cSepara4)
Else
	cMascara4	:= ""
EndIf

cPicture 		:= aSetOfBook[4]

lImpMov	:= Iif(mv_par21 == 1,.T.,.F.)

If lImpMov
	cabec1 	:= STR0004  //"|  CODIGO              | 
	cabec1	+= SPACE(5)+UPPER(cSayItem)+SPACE(5)+"|"
	cabec1	+= SPACE(5)+UPPER(cSayClVl)+SPACE(5)
	cabec1	+= STR0005  //"|  D E S C R I C A O                          |    SALDO ANTERIOR              |    DEBITO       |      CREDITO      |    MOVIMENTO DO PERIODO       |         SALDO ATUAL               |"
Else
	cabec1 	:= STR0004  //"|  CODIGO              | 
	cabec1	+= SPACE(5)+UPPER(cSayItem)+SPACE(5) +"|"
	cabec1	+= SPACE(5)+UPPER(cSayClVl)+SPACE(5) 	
	cabec1	+= STR0012  //"|D E S C R I C A O                          |    SALDO ANTERIOR              |    DEBITO       |      CREDITO      |    SALDO ATUAL               |"
EndIf             

tamanho := "G"
limite	:= 220        

SetDefault(aReturn,cString,,,Tamanho,2)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par11 == 1
	Titulo:=	STR0006   	//"BALANCETE ANALITICO DE  "
ElseIf mv_par11 == 2
	Titulo:=	STR0007 	//"BALANCETE SINTETICO DE  "
ElseIf mv_par11 == 3
	Titulo:=	STR0008 	//"BALANCETE DE  "
EndIf
                                                           
Titulo += 	Upper(cSayCC) + "/" + Upper(STR0021) + "/" + Upper(cSayItem) + "/" + Upper(cSayClVl)
Titulo += 	STR0009 + DTOC(mv_par01) + STR0010 + Dtoc(mv_par02) + 	STR0011 + cDescMoeda

If mv_par15 > "1"
	Titulo += " (" + Tabela("SL", mv_par13, .F.) + ")"
EndIf

If nDivide > 1			
	Titulo += " (" + STR0022 + Alltrim(Str(nDivide)) + ")"
EndIf	
If lImpMov
	aColunas := { 000,001, 027, 028, 048,049, 069, 070, 106, 107, 130, 131,151,152,172,173,195,196,218}
Else
	aColunas := { 000,001, 027, 028, 048,049, 069, 070, 112, 113, 143, 144,165,166,,,189,190,219}	
EndIf

nTamCC	:= 40         

m_pag := mv_par14
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

MsgMeter({|	oMeter, oText, oDlg, lEnd | ;                        
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CTI","",mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,mv_par08,mv_par09,mv_par10,mv_par13,;
			mv_par15,aSetOfBook,mv_par17,mv_par18,mv_par19,mv_par20,;
			.F.,.T.,,"CTT",lImpAntLP,dDataLP, nDivide,.F.,,,,,,,,,,,,,,,aReturn[7],,,,,.T.)},;									
			(STR0014),;  //"Criando Arquivo Tempor rio..."
			(STR0003)+Upper(cSayCC)+ " / "+Upper(STR0021)+ " / " + Upper(cSayItem)+ " / " + Upper(cSayClVl))      //"Balancete Verificacao "
			

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	For n := 1 to Val(cSegAte)
		nDigitAte += Val(Subs(cMascara2,n,1))	
	Next
EndIf		

dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
//	FErase(cArqTmp+GetDBExtension())
//	FErase("cArqInd"+OrdBagExt())
	Return
Endif

SetRegua(RecCount())

cCCAnt := cArqTmp->CUSTO
dbSelectArea("cArqTmp")

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0017   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************
	If mv_par11 == 1					// So imprime Sinteticas
		If TIPOCONTA == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par11 == 2				// So imprime Analiticas
		If TIPOCONTA == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	//Somente sera impresso centro de custo analitico	
	If TIPOCC == "1"
		dbSkip()
		Loop
	EndIf	

	//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(CONTA)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf

	************************* ROTINA DE IMPRESSAO *************************		
	cCCAnt 		:= cArqTmp->CUSTO
	cCCAntRes 	:= cArqTmp->CCRES

	If li > 58 .Or. lFirstPage .Or. lSaltaPag .Or. lPulaPag
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	EndIf	
	
	@ li,000 PSAY "|"                                
	@ li,001 PSAY Upper(cSayCC) + " : "
	If lCCNormal .or. TIPOCC == "1"
		EntidadeCTB(CUSTO,li,17,nTamCC+Len(cSepara1),.F.,cMascara1,cSepara1)					
	Else
		EntidadeCTB(CCRES,li,17,nTamCC+Len(cSepara1),.F.,cMascara1,cSepara1)		
	Endif                        
	
	@ li,aColunas[COL_SEPARA4] PSAY " - " +cArqTMP->DESCCC
	@ li,aColunas[COL_SEPARA10] PSAY "|"		                                        

	li++
	@ li,000 PSAY REPLICATE("-",limite)		
	li+=1		                                                    				
   
	While !Eof() .And. cCCAnt == cArqTmp->CUSTO

		If mv_par11 == 1					// So imprime Sinteticas
			If TIPOCONTA == "2"
				dbSkip()
				Loop
			EndIf
		ElseIf mv_par11 == 2				// So imprime Analiticas
			If TIPOCONTA == "1"
				dbSkip()
				Loop
			EndIf
		EndIf

		//Filtragem ate o Segmento da Conta( antigo nivel do SIGACON)		
		If !Empty(cSegAte)
			If Len(Alltrim(CONTA)) > nDigitAte
				dbSkip()
				Loop
			Endif
		EndIf	

		@ li,aColunas[COL_SEPARA1] PSAY "|"
		If Empty(ITEM) .And. Empty(CLVL) //Se o item e a cl.valor estiverem em branco, imprime o codigo da conta) 
			If mv_par25 == 1 .or. TIPOCONTA == "1"	//Imprime cod. conta notrmal ou é sintetica
				EntidadeCTB(CONTA,li,aColunas[COL_CONTA],25,.F.,cMascara2,cSepara2)			
			Else
				EntidadeCTB(CTARES,li,aColunas[COL_CONTA],20,.F.,,)							                                                                                
			EndIf			
			@ li,aColunas[COL_SEPARA2] PSAY "|"		
			@ li,aColunas[COL_SEPARA3] PSAY "|"		        
			@ li,aColunas[COL_SEPARA4] PSAY "|"										
			If lImpMov
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCTA,1,36)						
			Else	
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCTA,1,42)			
			EndIf
		ElseIf Empty(CLVL) .And. !Empty(ITEM)	// Imprimir o item
			@ li,aColunas[COL_SEPARA2] PSAY "|"				
			If mv_par27 == 1 .or. TIPOITEM == "1"		//Se imprime cod. item normal ou é sintetico
				EntidadeCTB(ITEM,li,aColunas[COL_ITEM],20,.F.,cMascara3,cSepara3)							
			Else
				EntidadeCTB(ITEMRES,li,aColunas[COL_ITEM],20,.F.,,)			
			EndIf				
			@ li,aColunas[COL_SEPARA3] PSAY "|"		        
			@ li,aColunas[COL_SEPARA4] PSAY "|"							
			If lImpMov
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCITEM,1,36)						
			Else			
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCITEM,1,42)					
			EndIf
		ElseIf !Empty(CLVL) 					// Imprimir a classe de valor
			@ li,aColunas[COL_SEPARA2] PSAY "|"			
			@ li,aColunas[COL_SEPARA3] PSAY "|"		
			If mv_par28 == 1 .or. TIPOCLVL == "1"	
				EntidadeCTB(CLVL,li,aColunas[COL_CLVL],20,.F.,cMascara4,cSepara4)							
			Else
				EntidadeCTB(CLVLRES,li,aColunas[COL_CLVL],20,.F.,,)										
			EndIf
			@ li,aColunas[COL_SEPARA4] PSAY "|"				                
			If lImpMov
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCLVL,1,36)						
			Else						
				@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCCLVL,1,42)						
			EndIf
		EndIf                                		

		@ li,aColunas[COL_SEPARA5] PSAY "|"				
		ValorCTB(SALDOANT,li,aColunas[COL_SALDO_ANT],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		ValorCTB(SALDODEB,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		ValorCTB(SALDOCRD,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		If lImpMov
			@ li,aColunas[COL_SEPARA8] PSAY "|"		
			ValorCTB(MOVIMENTO,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		Endif
		@ li,aColunas[COL_SEPARA9] PSAY "|"			
		ValorCTB(SALDOATU,li,aColunas[COL_SALDO_ATU],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA10] PSAY "|"
		
		lJaPulou := .F.
		If lPula .And. TIPOCONTA == "1"				// Pula linha entre sinteticas
			li++
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			If lImpMov
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			EndIf
			@ li,aColunas[COL_SEPARA9] PSAY "|"
			@ li,aColunas[COL_SEPARA10] PSAY "|"			
			li++
			lJaPulou := .T.
		Else
			li++
		EndIf			   
		
		If Empty(cArqTmp->ITEM) .And. Empty(cArqTmp->CLVL)
			If mv_par11 == 1					// So imprime Sinteticas - Soma Sinteticas
				If TIPOCONTA == "1"
					If NIVEL1
						nTotDeb += SALDODEB
						nTotCrd += SALDOCRD
						nTotCCDeb += SALDODEB
						nTotCCCrd += SALDOCRD
					EndIf
				EndIf
			Else									// Soma Analiticas
				If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
					If TIPOCONTA == "2"
						nTotDeb += SALDODEB
						nTotCrd += SALDOCRD
						nTotCCDeb += SALDODEB
						ntotCCCrd += SALDOCRD
					EndIf
				Else							//Se tiver filtragem, somo somente as sinteticas
					If TIPOCONTA == "1"
						If NIVEL1
							nTotDeb += SALDODEB
							nTotCrd += SALDOCRD
							nTotCCDeb += SALDODEB
							nTotCCCrd += SALDOCRD
						EndIf
					EndIf	
		    	Endif			
			EndIf
		EndIf					
		dbSkip()  
		
		If lPula .And. TIPOCONTA == "1" 			// Pula linha entre sinteticas
			If !lJaPulou
				@ li,aColunas[COL_SEPARA1] PSAY "|"
				@ li,aColunas[COL_SEPARA2] PSAY "|"
				@ li,aColunas[COL_SEPARA3] PSAY "|"	
				@ li,aColunas[COL_SEPARA4] PSAY "|"
				@ li,aColunas[COL_SEPARA5] PSAY "|"
				@ li,aColunas[COL_SEPARA6] PSAY "|"
				@ li,aColunas[COL_SEPARA7] PSAY "|"
				If lImpMov
					@ li,aColunas[COL_SEPARA8] PSAY "|"
				EndIf
				@ li,aColunas[COL_SEPARA9] PSAY "|"
				@ li,aColunas[COL_SEPARA10] PSAY "|"
				li++
			EndIf	
		EndIf
		
		If li > 58 
			If !lFirstPage
				@Prow()+1,00 PSAY	Replicate("-",limite)
			EndIf		
			CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
			lFirstPage := .F.
		EndIf	
		
    EndDo
    
	// Impressao do Totalizador do Centro de Custo
	@li,00 PSAY	Replicate("-",limite)
	li++
	
	@li,0 PSAY "|"          			
	@li,01 PSAY STR0020+ Upper(cSayCC)+" : "  		//"T O T A I S  D O  "
	If lCCNormal .or. TIPOCC == "1" 			// Codigo Normal do Centro de Custo ou sintetico
		EntidadeCTB(cCCAnt,li,33,40,.F.,cMascara1,cSepara1)		
	Else
		EntidadeCTB(cCCAntRes,li,33,40,.F.,cMascara1,cSepara1)
	EndIf                              
	@ li,aColunas[COL_SEPARA6] PSAY "|"	
	ValorCTB(nTotCCDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"
	ValorCTB(nTotCCCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)			
	If lImpMov	
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		nTotMov := (nTotCCCrd - nTotCCDeb)
		If Round(NoRound(nTotMov,3),2) < 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
		ElseIf Round(NoRound(nTotMov,3),2) > 0
			ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
	    EndIf
	EndIf
	@ li,aColunas[COL_SEPARA9] PSAY "|"	
	@ li,aColunas[COL_SEPARA10] PSAY "|"
	li++

	nTotCCDeb := 0
	nTotCCCrd := 0                     
		
	If li > 58  	
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.             
	EndIf			            
	
	nRegTmp	:= cArqTmp->(Recno())	
	dbSelectArea("cArqTmp")
	dbGoto(nRegTmp)	            			
EndDO                           

@li,00 PSAY REPLICATE("-",limite)
li++				


If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
//	Ferase(cArqTmp+GetDBExtension())
//	FErase("cArqInd"+OrdBagExt())
EndIf	
dbselectArea("CT2")

MS_FLUSH()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o	  ³Ctb195ImpQ³ Autor ³ Simone Mie Sato 		 ³ Data ³ 06/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao dos Quadros finais do balancete                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ ImpQuadro()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SIGACTB 												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb195ImpQ(Tamanho,lDigVer,dData,cMoeda,aQuadro,cDescMoeda,nomeprog,dDataLP,cPicture,nDecimais,lPrintZero,cTpSald,cCusto,cMascara2,cSepara2)

Local aSaveArea	:= GetArea()
Local cData 	:=	StrZero(Month(dData),2) +"/" + Str(Year(dData),4)
Local nTotMov	:=	0
Local nResult	:=	0
Local nPtmCorr := 0
Local nPtmLiq  := 0
Local nReceita := 0
Local nDespesa := 0
Local nVal1		:= 0
Local nVal2		:= 0
Local nRectmp	:= 0

Cabec1 := STR0023 // "QUADROS DEMONSTRATIVOS"
Cabec2 := " "


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quadro 1: Totais do Ativo / Passivo.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
Cabec( Titulo, Cabec1, Cabec2, NomeProg, Tamanho, 15 )

li++           

@li,00 PSAY "+" + Repl( "-", 100 ) + "+"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "|" + PadC( STR0024 , 100, " " ) + "|" // "TOTAIS DO ATIVO / PASSIVO"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++   
@li,00 PSAY "+" + Repl( "-", 100 ) + "|"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

DbSelectArea("CT1")
dbSeek( xFilial("CT1") +  aQuadro[1] ) // Totalizadora do Ativo - mv _par08
@li,00 PSAY "|"
If lDigVer 
//	@li,02 PSAY Mascara(Alltrim(aQuadro[1])+CT1->CT1_DC)
	EntidadeCTB(aQuadro[1],li,02,28,.F.,cMascara2,cSepara2)
Else                                                     
	EntidadeCTB(CT1->CT1_CONTA,li,02,28,.F.,cMascara2,cSepara2)
//	@li,02 PSAY Mascara(CT1->CT1_CONTA)
EndIf	

@li,035 PSAY STR0025 // "Total do Ativo"

dbSelectArea("cArqTmp")
dbSetOrder(1)
nRecTmp	:= Recno()

MsSeek(cCusto+aQuadro[1])
nTotMov	:= SALDOATU
ValorCTB(nTotMov,li,80,17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)

dbGoto(nRecTmp)	

@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

DbSelectArea("CT1")
MsSeek( xFilial("CT1")+ aQuadro[2]) // Totalizadora do Passivo - mv_par09
@li,00 PSAY "|"
If lDigVer 
	EntidadeCTB(Alltrim(CT1->CT1_CONTA+CT1->CT1_DC),li,02,28,.F.,cMascara2,cSepara2)
Else
	EntidadeCTB(Alltrim(CT1->CT1_CONTA),li,02,28,.F.,cMascara2,cSepara2)
EndIf

@li,35 PSAY STR0026 // "Total do Passivo"
dbSelectArea("cArqTmp")
dbSetOrder(1)
nRecTmp	:= Recno()
If MsSeek(cCusto+aQuadro[2])
	nTotMov	:= SALDOATU
	ValorCTB(nTotMov,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
EndIf	         
dbGoto(nRecTmp)
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "+" + Repl( "-", 100 ) + "+"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quadro 2: Demonstracao de resultados                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
li += 4

@li,00 PSAY "+" + Repl( "-", 100 ) + "+"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "|" + PadC( STR0027 , 100, " " ) + "|" // "DEMONSTRATIVO DE RESULTADOS - MENSAL"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++ 
@li,00 PSAY "+" + Repl( "-", 100 ) + "|"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

DbSelectArea("CT1")
dbSeek( xFilial("CT1") + aQuadro[3] ) // Resultado a debito

@li,00 PSAY "|"
If lDigVer 
//	@li,02 PSAY Mascara(Alltrim(CT1->CT1_CONTA)+CT1->CT1_DC)
	EntidadeCTB(Alltrim(CT1->CT1_CONTA+CT1->CT1_DC),li,02,28,.F.,cMascara2,cSepara2)
Else
//	@li,02 PSAY Mascara(CT1->CT1_CONTA)
	EntidadeCTB(CT1->CT1_CONTA,li,02,28,.F.,cMascara2,cSepara2)
EndIf	
@li,35 PSAY OemToAnsi(STR0028)  + OemToAnsi(STR0039) // "CONTAS DE RESULTADO - "

DbSelectArea("cArqTmp")
DbSetOrder(1)
If MsSeek(cCusto+aQuadro[3])
	nTotMov	:= MOVIMENTO
	nVal1 	:= SALDOATU
	ValorCTB(nTotMov,li,80,17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
Endif	
nResult := nTotMov

@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

DbSelectArea("CT1")
MsSeek( xFilial("CT1") + aQuadro[4] ) // Resultado a credito

@li,00 PSAY "|"
If lDigVer 
//	@li,02 PSAY Mascara(Alltrim(CT1->CT1_CONTA)+CT1->CT1_DC)
	EntidadeCTB(Alltrim(CT1->CT1_CONTA+CT1->CT1_DC),li,02,28,.F.,cMascara2,cSepara2)
Else
//	@li,02 PSAY Mascara(CT1->CT1_CONTA)
	EntidadeCTB(CT1->CT1_CONTA,li,02,28,.F.,cMascara2,cSepara2)
EndIf	
@li,35 PSAY STR0028  + STR0029 // "CONTAS DE RESULTADO - "
DbSelectArea("cArqTmp")
DbSetOrder(1)
If MsSeek(cCusto+aQuadro[4])
	nTotMov	:= MOVIMENTO
	nVal2	:= SALDOATU
Else
	nTotMov	:= 0 
Endif                  
ValorCTB(nTotMov,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)

nResult	+= nTotMov

DbSelectArea("CT1")
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

@li,00 PSAY "|"
@li,02 PSAY STR0030 + cData // "RESULTADO DO MES "

ValorCTB(nResult,li,80,17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

@li,00 PSAY "|"
@li,02 PSAY STR0031 + cData  // "RESULTADO ACUMULADO ATE "
nTotMov	:= nVal1+nVal2
ValorCTB(nTotMov,li,80,17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "+" + Repl( "-", 100 ) + "+"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quadro 3: Demonstracao de Patrimonio Liquido destacado       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
Cabec( Titulo, Cabec1, Cabec2, NomeProg, Tamanho, 15 )

@li,00 PSAY "+" + Repl( "-", 100 ) + "+"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "|" + ;
		 PadC( STR0032, 100, " " ) + "|" // "DEMONSTRACAO DO PATRIMONIO LIQUIDO DESTACADO"

li++		 
@li,00 PSAY "|" + PadC( STR0033 + cData, 100, " " ) + "|" // "PARA O MES "

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "+" + Repl( "-", 100 ) + "|"
li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura a conta de patrimonio Liquido.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
MsSeek( xFilial("CT1") + aQuadro[5] )

@ li,00 PSAY STR0034 // "| PATRIMONIO LIQUIDO"
DbSelectArea("cArqTmp")
DbSetOrder(1)
If MsSeek(cCusto+aQuadro[5])
	nPtmLiq := SALDOATU
	ValorCTB(nPtmLiq,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
Endif	               
DbSelectArea("CT1")
@ li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura a conta de receita.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
dbSeek( xFilial("CT1") + aQuadro[6] )

@li,00 PSAY STR0035 // "| TOTAL DA RECEITA"
DbSelectArea("cArqTmp")
DbSetOrder(1)
If MsSeek(cCusto+aQuadro[6])
   nReceita := SALDOATU
	ValorCTB(nReceita,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
Endif
DbSelectArea("CT1")	
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura a conta de despesa.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
MsSeek( xFilial("CT1") + aQuadro[7] )

@li,00 PSAY STR0036 // "| TOTAL DA DESPESA"
DbselectArea("cArqTmp")
DbSetOrder(1)
If MsSeek(cCusto+aQuadro[7])
	nDespesa := SALDOATU
	ValorCTB(nDespesa,li,80,17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
Endif
DbSelectArea("CT1")	
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o patrimonio liquido corrigido.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
nPtmCorr := nPtmLiq + nReceita + nDespesa
@li,00 PSAY STR0037+cData // "| PATRIMONIO LIQUIDO CORRIGIDO " + cData
ValorCTB(nPtmCorr,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula Lancamento de Correcao		                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
nLctoCorr := nPtmLiq + ( nReceita + nDespesa )
@li,00 PSAY STR0038 // "| LANCAMENTO DE CORRECAO"
ValorCTB(nLctoCorr,li,80,17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
@li,101 PSAY "|"

li++
@li,00 PSAY "|" + Repl( " ", 100 ) + "|"
li++
@li,00 PSAY "|" + Repl( "-", 100 ) + "|"
li++

/* Modo de construcao do quadro 3 - conforme analise SBPS
1 - Patrimonio liquido
6.0.0.00.00.2

2 - Receita
7.0.0.00.00.9

3 - Despesa
8.0.0.00.00.6

4 - Patrimonio Liquido corrigido ate a data
1 + 2 + 3

6 - Lancamento de correcao
1 + ( 2 + 3 ) 
*/

RestArea(aSaveArea)

Return
