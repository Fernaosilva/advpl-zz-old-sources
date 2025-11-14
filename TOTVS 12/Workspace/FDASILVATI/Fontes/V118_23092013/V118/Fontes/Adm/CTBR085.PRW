#Include "Ctbr085.Ch"
#Include "PROTHEUS.Ch"

#define TAM_SUBLOTE 03
#define TAM_DATAL   10
#define TAM_LOTE    06
#define TAM_DOC     06
#define TAM_CT2KEY  70
#define TAM_LANCDEB 17
#define TAM_LANCCRD 17
#define TAM_HP      03
#define TAM_TOTAIS  17
#define TAM_DOCHIS  80

//Tradução PTG

// 17/08/2009 -- Filial com mais de 2 caracteres



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR085	³ Autor ³ Cicero J. Silva   	³ Data ³ 07.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao Lancamentos Classificados por Sublote/Doc.Fiscal	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR085()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR085()

Local aCtbMoeda	:= {}
Local lOk 		:= .T.

Local oReport

Private cPerg  := "CTR085"

If FindFunction("TRepInUse") .And. TRepInUse()

	Pergunte( cPerg, .T. )

	If lOk
		aCtbMoeda  	:= CtbMoeda(mv_par09)
		If Empty(aCtbMoeda[1])
	      Help(" ",1,"NOMOEDA")
	      lOk := .F.
	   Endif
	Endif

	If lOk
		oReport := ReportDef(aCtbMoeda)
		oReport:PrintDialog()
	EndIf	
Else
	Return CTBR085R3() // Executa versão anterior do fonte
Endif

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  07/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Indica se esta sendo chamado da rotina de consulta º±±
±±º          ³         da visao gerencial                                 º±±
±±º          ³ EXPC1 - Grupo de perguntas do relatorio                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ReportDef(aCtbMoeda)

Local cReport	 := "CTBR085"

Local cAliasQry1 := GetNextAlias()
Local aTamConta	 := TAMSX3("CT1_CONTA")
Local nTamHist	 := Len(CriaVar("CT2_HIST"))
Local cArqTmp
Local lUseDocHis	:= X3USADO("CTC_DOCHIS")

Local oReport
Local oSubLote        
Local oLanc
Local oTotais

Pergunte(cPerg, .F.)                   

oReport:= TReport():New(cReport,STR0003,cPerg,{|oReport| ReportPrint(oReport,aCtbMoeda)},STR0001 +" "+ STR0002)//"Este programa ira imprimir o Relatorio de Lancamentos"###"por SubLote / Doc. Fiscal."###"Lancamentos Classificados por SubLote/Doc.Fiscal"
oReport:SetLandScape(.T.)
oReport:SetTotalInLine(.F.)

oSubLote := TRSection():New(oReport,STR0025,{"cArqTmp"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/) //"Lote"
oSubLote :SetTotalInLine(.F.)

TRCell():New(oSubLote,"SUBLOTE"  ,"cArqTmp",STR0028,/*Picture*/,TAM_SUBLOTE,/*lPixel*/,/*{|| code-block de impressao }*/) //"Sub-lote"
TRCell():New(oSubLote,"DATAL"    ,"cArqTmp",STR0027    ,/*Picture*/,TAM_DATAL,/*lPixel*/,/*{|| code-block de impressao }*/) //"Data"
TRCell():New(oSubLote,"LOTE"     ,"cArqTmp",STR0025  ,/*Picture*/,TAM_LOTE,/*lPixel*/,/*{|| code-block de impressao }*/) //"Lote"  
If cPaisLoc == "ARG" .And. lUseDocHis
	TRCell():New(oSubLote,"DOCHIS"	,"cArqTmp",STR0043,/*Picture*/,TAM_DOCHIS	,/*lPixel*/,/*{|| code-block de impressao }*/) //"Historial Doc."
EndIf

oLanc := TRSection():New(oReport,STR0026     ,{"cArqTmp","CT1"},, .F., .F. )//"Lancamento"

TRCell():New(oLanc,"DOC"      ,"cArqTmp",STR0029	,/*Picture*/,TAM_DOC,/*lPixel*/,/*{|| code-block de impressao }*/)// Documento
TRCell():New(oLanc,"CONTA"    ,"cArqTmp",STR0030 	,/*Picture*/,aTamConta[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)// Codigo da Conta
TRCell():New(oLanc,"CT2KEY"	,"cArqTmp",STR0031 	,/*Picture*/,TAM_CT2KEY,/*lPixel*/,/*{|| code-block de impressao }*/)// CHAVE DE AGLUTINACAO DOC.FISCAL.
TRCell():New(oLanc,"LANCDEB"  ,"cArqTmp",STR0032 	,/*Picture*/,TAM_LANCDEB,/*lPixel*/,{|| ValorCTB(cArqTmp->LANCDEB,,,17,2,.F.,,,,,,,,,.F. ) })// Debito
TRCell():New(oLanc,"LANCCRD"  ,"cArqTmp",STR0033 	,/*Picture*/,TAM_LANCCRD,/*lPixel*/,{|| ValorCTB(cArqTmp->LANCCRD,,,17,2,.F.,,,,,,,,,.F. ) })// Credito
TRCell():New(oLanc,"HP"       ,"cArqTmp",STR0034   ,/*Picture*/,TAM_HP,/*lPixel*/,/*{|| code-block de impressao }*/)// Codigo do Historico padrao
TRCell():New(oLanc,"HISTORICO","cArqTmp",STR0035   ,/*Picture*/,nTamHist,/*lPixel*/,/*{|| code-block de impressao }*/)// Historico		

TRPosition():New( oLanc, "CT1", 1, {|| xFilial("CT1") + cArqTMP->CONTA })

oLanc:SetHeaderPage()

oTotais := TRSection():New( oReport,STR0036,,, .F., .F. ) //"Total"
TRCell():New( oTotais, "TOT",,OemToAnsi(""),/*Picture*/,TAM_DOC+aTamConta[1]+TAM_CT2KEY,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotais, "TOT_LANCDEB",,STR0037 	,Tm(0,17),TAM_TOTAIS,/*lPixel*/,{|| ValorCTB(oTotais:Cell("TOT_LANCDEB"),,,18,2,.F.,,,,,,,,,.F.)})
TRCell():New( oTotais, "TOT_LANCCRD",,STR0038	,Tm(0,17),TAM_TOTAIS,/*lPixel*/,{|| ValorCTB(oTotais:Cell("TOT_LANCCRD"),,,18,2,.F.,,,,,,,,,.F.)})
TRCell():New( oTotais, "TOT_INF"    ,,STR0012	,Tm(0,17),TAM_TOTAIS,/*lPixel*/,{|| ValorCTB(oTotais:Cell("TOT_INF")    ,,,18,2,.F.,,,,,,,,,.F.)})//"INFORMADO"
TRCell():New( oTotais, "TOT_DIG"    ,,STR0013	,Tm(0,17),TAM_TOTAIS,/*lPixel*/,{|| ValorCTB(oTotais:Cell("TOT_DIG")    ,,,18,2,.F.,,,,,,,,,.F.)})//"DIGITADO"
TRCell():New( oTotais, "TOT_DIFER"  ,,STR0010	,Tm(0,17),TAM_TOTAIS,/*lPixel*/,{|| ValorCTB(oTotais:Cell("TOT_DIFER")  ,,,18,2,.F.,,,,,,,,,.F.)})//"DIFERENCA"

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  07/07/06  º±±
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
Static Function ReportPrint(oReport,aCtbMoeda)

Local oSubLote := oReport:Section(1)
Local oLanc    := oReport:Section(2)
Local oTotais  := oReport:Section(3)

/*Verificar a necessidade*/
Local aTamConta	:= TamSX3("CT1_CONTA")
Local nTamConta := aTamConta[1]
Local cDescMoeda	:= Alltrim(aCtbMoeda[2])
Local cSbLoteAnt	:= ""
Local cLoteAnt		:= ""
Local cDocAnt		:= ""
Local dDataAnt      := ""

Local nInf		:= 0	// Valor informado no lote/documento
Local nDig		:= 0	// Valor (Soma) dos valores do lancamento.
Local nDif 		:= 0
Local nDeb 		:= 0
Local nCrd 		:= 0
Local nDebSbLote:= 0
Local nCrdSbLote:= 0
Local nDebDoc	:= 0
Local nCrdDoc	:= 0
Local nTotCrdG	:= 0
Local nTotDebG	:= 0

Local cArqTmp
Local cContaIni		:= ""
Local cContaFim		:= Repl("Z",nTamConta)
Local aSetOfBook	:= {"","",0,"","","","","",1,""}

Local dDataIni		:= mv_par01
Local dDataFim		:= mv_par02
Local cLoteIni		:= mv_par03
Local cLoteFim		:= mv_par04
Local cSbLoteIni	:= mv_par05
Local cSbLoteFim	:= mv_par06
Local cDocIni		:= mv_par07
Local cDocFim		:= mv_par08
Local cMoeda		:= mv_par09
Local cSaldo		:= mv_par11
Local lQuebra		:= Iif(mv_par12 == 1,.T.,.F.)
Local lImpDoc0		:= Iif(mv_par13 == 1,.T.,.F.)
Local lTotLote		:= Iif(mv_par14 == 1,.T.,.F.)
Local lTotDoc		:= Iif(mv_par15 == 1,.T.,.F.)

Local lImpAlg       := .F.
Local lUseDocHis	:= X3USADO("CTC_DOCHIS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter( {|	oMeter, oText, oDlg, lEnd | ;
			CTBR420Raz(oMeter,oText,oDlg,lEnd,@cArqTmp,cContaIni,cContaFim,;
					    cMoeda,dDataIni,dDataFim,aSetOfBook,.F.,cSaldo,"3",.T.,cLoteIni,cLoteFim,;
						 cSbLoteIni,cSbLoteFim,cDocIni,cDocFim,oLanc:GetAdvPlExp('CT1'))},;
						  STR0008,;//"Criando Arquivo Tempor rio..."
						   STR0007)//"Emissao do Relat. SubLote/Doc.Fiscal"

oReport:SetTitle( oReport:Title()+" - "+STR0021+cDescMoeda+STR0022+DTOC(dDataIni)+STR0023+DTOC(dDataFim)+CtbTitSaldo(mv_par11) )//"EM"##"DE"##"ATE"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cArqTmp")
dbGotop()
oLanc:SetMeter( RecCount() )
oLanc:NoUserFilter()
oLanc:Init()
Do While !EoF() .And. !oLanc:Cancel()

    oLanc:IncMeter()

    If oLanc:Cancel()
    	Exit
    EndIf        

	If !lImpDoc0 .And. Empty(cArqTmp->CT2KEY) 
		dbSkip()
		Loop
	Endif	

	If 	cArqTmp->SUBLOTE <> cSbLoteAnt

		oSubLote:Cell("SUBLOTE"):Enable()
		oSubLote:Cell("LOTE"):Disable()
		oSubLote:Cell("DATAL"):Disable()
		If cPaisLoc == "ARG" .And. lUseDocHis
			oSubLote:Cell("DOCHIS"):Disable()
		EndIf

		oSubLote:Init()
		oSubLote:PrintLine()
		oSubLote:Finish()

    EndIf

	IF (cLoteAnt <> cArqTmp->LOTE .Or. Dtos(dDataAnt) <> Dtos(cArqTmp->DATAL))

		oSubLote:Cell("SUBLOTE"):Disable()
		oSubLote:Cell("LOTE"):Enable()
		oSubLote:Cell("DATAL"):Enable()
		If cPaisLoc == "ARG" .And. lUseDocHis
			oSubLote:Cell("DOCHIS"):Enable()
		EndIf

		oSubLote:Init()
		oSubLote:PrintLine()
		oSubLote:Finish()  
		oReport:SkipLine()
		lImpAlg := .T.
	EndIf

	If mv_par10 == 2
		dbSelectArea("CT1")
		dbSetOrder(1)
		If MsSeek(xFilial()+cArqTmp->CONTA)
			oLanc:Cell("CONTA"):SetBlock( { || CT1->CT1_RES } )
		EndIf
    	dbSelectArea("cArqTmp")
	Else
		oLanc:Cell("CONTA"):SetBlock( { || cArqTmp->CONTA } )
	Endif			
	
	oLanc:PrintLine()    
	
	//Totaliza lancamentos
	//Por lote
	nCrd += cArqTmp->LANCCRD
	nDeb += cArqTmp->LANCDEB
	//Por sub lote
	nDebSbLote += cArqTmp->LANCDEB
	nCrdSbLote += cArqTmp->LANCCRD
	//Por Documento
	nCrdDoc += cArqTmp->LANCCRD
	nDebDoc += cArqTmp->LANCDEB
  	//Total Geral
  	nTotCrdG += cArqTmp->LANCCRD
    nTotDebG += cArqTmp->LANCDEB

    //Guarda valores anterior
	cSbLoteAnt  := cArqTmp->SUBLOTE
	cLoteAnt	:= cArqTmp->LOTE
	cDocAnt		:= cArqtmp->DOC
	dDataAnt	:= cArqTmp->DATAL
  	dbSelectArea("cArqTmp")
	dbSkip()
    
    //Se for para totalizar por documento
	If lTotDoc .And.;
		(cLoteAnt <> cArqTmp->LOTE	.Or.;
		  cSbLoteAnt <> cArqTmp->SUBLOTE .Or.;
    	   cDocAnt <> cArqTmp->DOC	.Or.;
            Dtos(dDataAnt) <> Dtos(cArqTmp->DATAL) )

		oTotais:Cell( "TOT_LANCDEB"):SetBlock( { || nDebDoc } )
		oTotais:Cell( "TOT_LANCCRD"):SetBlock( { || nCrdDoc } )
			
		CTC->(MsSeek(xFilial()+dtos(dDataAnt)+cLoteAnt+cSbLoteAnt+cDocAnt+cMoeda))
		oTotais:Cell( "TOT_INF"):SetBlock( { || CTC->CTC_INF } )//STR0012##"INFORMADO"
		oTotais:Cell( "TOT_DIG"):SetBlock( { || CTC->CTC_DIG } )//STR0013##"DIGITADO"
		oTotais:Cell( "TOT_DIFER"):SetBlock( { || Abs(CTC->CTC_DIG-CTC->CTC_INF) } )//STR0010##"DIFERENCA"
		
		oTotais:Cell("TOT"):SetTitle(STR0039+cDocAnt)//"Total documento: "
		
		oTotais:Init()
		oTotais:PrintLine()
		oTotais:Finish()

        // Zera os totalizador do documento
		nDebDoc := 0
		nCrdDoc := 0
	Else
		oTotais:Cell( "TOT_LANCDEB"):SetBlock( { || 0 } )
		oTotais:Cell( "TOT_LANCCRD"):SetBlock( { || 0 } )
		oTotais:Cell( "TOT_INF"):SetBlock( { || 0 } )
		oTotais:Cell( "TOT_DIG"):SetBlock( { || 0 } )
		oTotais:Cell( "TOT_DIFER"):SetBlock( { || 0 } )
	EndIF
    //Se for para totalizar por lote...
	If lTotLote .And.;
		(cLoteAnt <> cArqTmp->LOTE .Or.;
	     cSbLoteAnt <> cArqTmp->SUBLOTE .Or.;
           Dtos(dDataAnt) <> Dtos(cArqTmp->DATAL) )
            
		oTotais:Cell("TOT_LANCDEB"):SetBlock( { || nDeb } )
		oTotais:Cell("TOT_LANCCRD"):SetBlock( { || nCrd } )

		CT6->(MsSeek(xFilial()+dtos(dDataAnt)+cLoteAnt+cSbLoteAnt+cMoeda))
		oTotais:Cell("TOT_INF"):SetBlock( { || CT6->CT6_INF} )//STR0012##"INFORMADO"
		oTotais:Cell("TOT_DIG"):SetBlock( { || CT6->CT6_DIG } )//STR0013##"DIGITADO"
		oTotais:Cell("TOT_DIFER"):SetBlock( { || Abs(CT6->CT6_DIG-CT6->CT6_INF) } )//STR0010##"DIFERENCA"

		oTotais:Cell("TOT"):SetTitle(STR0040+cLoteAnt)

		oTotais:Init()
		oTotais:PrintLine()
		oTotais:Finish()

        // Zera os totalizador do lote
		nCrd := 0
		nDeb := 0
	EndIf                           

    //Se for mudou o sub-lote.
	If cSbLoteAnt <> cArqTmp->SUBLOTE
		oTotais:Cell("TOT_INF"):Disable()
		oTotais:Cell("TOT_DIG"):Disable()
		oTotais:Cell("TOT_DIFER"):Disable()

		oTotais:Cell("TOT_LANCDEB"):SetBlock( { || nDebSbLote } )
		oTotais:Cell("TOT_LANCCRD"):SetBlock( { || nCrdSbLote } )

		oTotais:Cell("TOT"):SetTitle(STR0041+cSbLoteAnt) //"Total sub-lote: "

		oTotais:Init()
		oTotais:PrintLine()
		oTotais:Finish()
        // Zera os totalizador do lote
		nDebSbLote := 0
		nCrdSbLote := 0

		oTotais:Cell("TOT_INF"):Enable()
		oTotais:Cell("TOT_DIG"):Enable()
		oTotais:Cell("TOT_DIFER"):Enable()

		If lQuebra
	       oReport:EndPage(.T.) // Quebra direto
		EndIf           
	EndIF
EndDo

oReport:SkipLine()

If lImpAlg
	oTotais:Cell("TOT_INF"):Disable()
	oTotais:Cell("TOT_DIG"):Disable()
	oTotais:Cell("TOT_DIFER"):Disable()

	oTotais:Cell("TOT_LANCDEB"):SetBlock( { || nTotDebG } )
	oTotais:Cell("TOT_LANCCRD"):SetBlock( { || nTotCrdG } )

	oTotais:Cell("TOT"):SetTitle(STR0042) //"Total geral =>"

	oTotais:Init()
	oTotais:PrintLine()
	oTotais:Finish()
EndIf	
oLanc:Finish()


dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
   FErase(cArqTmp+GetDBExtension())
   FErase(cArqTmp+OrdBagExt())
EndIf	

Return                                                                          

/*
------------------------------------------------------ RELESE 3 -------------------------------------------------------------------
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr085R3³ Autor ³ Simone Mie Sato   	³ Data ³ 21.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao Lancamentos Classificados por Sublote/Doc.Fiscal	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr085()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR085R3()

Local aCtbMoeda		:= {}
Local cDesc1 		:= STR0001		//"Este programa ira imprimir o Relatorio de Lancamentos"
Local cDesc2 		:= STR0002	  	//"por SubLote / Doc. Fiscal."
Local cDesc3		:= ""
Local wnrel
Local cString		:= "CT2"
Local titulo 		:= STR0003	 	//"Lancamentos Classificados por SubLote/Doc.Fiscal"
Local lRet			:= .T.

Private Tamanho		:= "G"
Private nLastKey 	:= 0
Private cPerg	 	:= "CTR085"
Private aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private aLinha		:= {}
Private nomeProg  	:= "CTBR085"

li 		:= 80
m_pag	:= 1

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf     

If !Pergunte("CTR085",.T.)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 	³
//³ mv_par01				// Data Inicial                  	 	³
//³ mv_par02				// Data Final                         	³
//³ mv_par03				// Lote  Inicial                        ³
//³ mv_par04				// Lote  Final  						³
//³ mv_par05				// Sub-Lote Inicial                  	³
//³ mv_par06				// Sub-Lote Final  						³
//³ mv_par07				// Documento Inicial                    ³
//³ mv_par08				// Documento Final			    		³
//³ mv_par09				// Moeda?						     	³
//³ mv_par10				// Codigos? Normal / Reduzido 			³
//³ mv_par11				// Imprime Lcto? Real/Ger/Orc/Pre/Todos ³
//³ mv_par12				// Quebra Pagina? Sim / Nao		    	³
//³ mv_par13				// Considera Doc. em Branco?Sim/Nao	    ³
//³ mv_par14				// Totaliza Lote? Sim/Nao          	    ³
//³ mv_par15				// Totaliza Doc? Sim/Nao           	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR085"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par09)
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

RptStatus({|lEnd| CTR085Imp(@lEnd,wnRel,cString,Titulo,aCtbMoeda)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR085IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 22.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Lancamentos Classificados por Sublote/Doc.Fiscal   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr085Imp(lEnd,WnRel,cString,Titulo)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd       - A‡ao do Codeblock                             ³±±
±±³          ³ wnRel      - Nome do Relatorio                             ³±±
±±³          ³ cString    - Mensagem                                      ³±±
±±³          ³ Titulo     - Titulo do Relatorio                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR085Imp(lEnd,WnRel,cString,Titulo,aCtbMoeda)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTamCta		:= TamSX3("CT1_CONTA")

Local aColunas 
Local aSetOfBook	:= {"","",0,"","","","","",1,""}

Local nTamCta 		:= aTamCta[1]
Local nTotGerDeb	:= 0
Local nTotGerCrd	:= 0
Local nTotDocDeb	:= 0
Local nTotDocCrd	:= 0
Local nTotLotDeb	:= 0
Local nTotLotCrd	:= 0
Local nTotSbLtDb	:= 0
Local nTotSbLtCr	:= 0

Local CbTxt
Local cbcont
Local Cabec1		:= ""
Local Cabec2		:= ""
Local cDescMoeda	:= ""
Local cSaldo		:= mv_par11
Local cMoeda		:= mv_par09
Local cArqTmp
Local cLoteIni		:= mv_par03
Local cLoteFim		:= mv_par04
Local cDocIni		:= mv_par07
Local cDocFim		:= mv_par08
Local cSbLoteIni	:= mv_par05
Local cSbLoteFim	:= mv_par06
Local cContaIni		:= ""
Local cContaFim		:= Repl("Z",nTamCta)
Local cLote			:= ""
Local cDoc			:= ""
Local cPicture		:= ""
Local cLoteAnt		:= ""
Local cDocAnt		:= ""
Local cDocHis		:= ""
Local lUseDocHis	:= X3USADO("CTC_DOCHIS")

Local dDataAnt		:= CTOD("  /  /  ")
Local dDataIni		:= mv_par01
Local dDataFim		:= mv_par02
Local dData

Local lPrimPag		:= .T.
Local lImpDoc0		:= Iif(mv_par13 == 1,.T.,.F.)
Local lTotLote		:= Iif(mv_par14 == 1,.T.,.F.)
Local lTotDoc		:= Iif(mv_par15 == 1,.T.,.F.)
Local lQuebra		:= Iif(mv_par12 == 1,.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cDescMoeda 	:= Alltrim(aCtbMoeda[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabe‡alho Relatorio  		                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
// DOC      CONTA                                      DOC. FISCAL                                  VALOR DEB               VALOR CRED        HP   HIST
// XXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99999999999999999999.99  99999999999999999999.99        XXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

#DEFINE COL_DOC      		1
#DEFINE COL_CONTA    		2
#DEFINE COL_DOCFISCAL		3
#DEFINE COL_VLRDEBITO 		4
#DEFINE COL_VLRCREDIT		5
#DEFINE COL_HP				6
#DEFINE COL_HISTORICO		7
#DEFINE TAMANHO_TM       	8

aColunas    := { 000, 009, 052, 085, 108, 133, 138, 021 }
Cabec1 		:= STR0006 //DOC      CONTA                                      DOC. FISCAL                                  VALOR DEB             VALOR CRED       HP   HIST
Tamanho		:= "G"
limite		:= 220
Titulo 		+= 	STR0021+cDescMoeda + STR0022 + DTOC(dDataIni) +;	// "EM"/DE"
				STR0023 + DTOC(dDataFim) + CtbTitSaldo(mv_par11)	// "ATE"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTBR420Raz(oMeter,oText,oDlg,lEnd,@cArqTmp,cContaIni,cContaFim,;
			cMoeda,dDataIni,dDataFim,aSetOfBook,.F.,cSaldo,"3",.T.,cLoteIni,cLoteFim,;
			cSbLoteIni,cSbLoteFim,cDocIni,cDocFim)},;
			STR0008,;		// "Criando Arquivo Tempor rio..."
			STR0007)		// "Emissao do Relat. SubLote/Doc.Fiscal"
				

dbSelectArea("cArqTmp")
SetRegua(RecCount())
dbGoTop()

While !Eof()

	IF lEnd
		@Prow()+1,0 PSAY STR0009  //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF                                         
	
	If !lImpDoc0 .And. Empty(cArqTmp->CT2KEY) 
		dbSkip()
		Loop
	Endif	

	IncRegua()                                    	
	
	cSubLote 	:= cArqTmp->SUBLOTE

	lFirst:= .T.
	
	nTotalDeb := 0
	nTotalCrd := 0

	lQuebra	 := Iif(mv_par12==1,.T.,.F.)
	
	While !Eof() .And. 	cArqTmp->SUBLOTE == cSubLote 				
	
		cLote 		:= cArqTmp->LOTE
		cDoc		:= cArqTmp->DOC
		dData 		:= cArqTmp->DATAL	
		If cPaisLoc == "ARG" .And. lUseDocHis
			cDocHis	:= cArqTmp->DOCHIS
		EndIf
	
		IncRegua()
		
		If !lImpDoc0 .And. Empty(cArqTmp->CT2KEY) 
			dbSkip()
			Loop
		Endif	
			
		IF li > 62 .Or. lQuebra                 
			CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)
			If lQuebra .Or. lPrimPag
				lPrimPag	:= .F.				
			EndIf	
			lQuebra := .F.
		EndIf                
			
		If lFirst  
			@ li,00 PSAY Replicate("-",Limite)			
			li++      
			@ li,000 PSAY OemToAnsi(STR0015) + cSubLote			// "SUB-LOTE:"
			li++ 
			@ li,000 PSAY "-------------"
			li++
			@ li,000 PSAY OemToAnsi(STR0017) + DTOC(dData)		// "DATA: "
			@ li,019 PSAY OemToAnsi(STR0018) + cLote			// "LOTE: "
			If cPaisLoc == "ARG" .And. lUseDocHis
				@ li,035 PSAY OemToAnsi(STR0043 + ": ") + cDocHis	// "HISTORIAL DOC.: "
			EndIf
			li+=2
			lFirst := .F.
		ElseIf 	cLoteAnt <> cArqTmp->LOTE .Or.	 Dtos(dDataAnt) != Dtos(cArqTmp->DATAL) 
			li++
			@ li,000 PSAY OemToAnsi(STR0017) + DTOC(dData)		// "DATA: "
			@ li,019 PSAY OemToAnsi(STR0018) + cLote			// "LOTE: "
			If cPaisLoc == "ARG" .And. lUseDocHis
				@ li,035 PSAY OemToAnsi(STR0043 + ": ") + cDocHis	// "HISTORIAL DOC.: "
			EndIf
			li+=2
		EndIf

		@ li,aColunas[COL_DOC] PSAY cDoc

		If mv_par10 == 2
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial()+cArqTmp->CONTA)
				@ li, aColunas[COL_CONTA] PSAY CT1->CT1_RES
			EndIf
		Else
			@ li, aColunas[COL_CONTA] PSAY cArqTmp->CONTA
		Endif			

	 	@ li, aColunas[COL_DOCFISCAL] PSAY Subs(cArqTmp->CT2KEY,1,30) 				
	 	
 		ValorCTB(cArqTmp->LANCDEB,li,aColunas[COL_VLRDEBITO],aColunas[TAMANHO_TM],2,;
							         .F.,cPicture)
 		ValorCTB(cArqTmp->LANCCRD,li,aColunas[COL_VLRCREDIT],aColunas[TAMANHO_TM],2,;
							         .F.,cPicture)


		nTotalDeb += cArqTmp->LANCDEB
		nTotGerDeb+= cArqTmp->LANCDEB
		nTotLotDeb+= cArqTmp->LANCDEB
		nTotDocDeb+= cArqTmp->LANCDEB
		nTotSbLtDb+= cArqTmp->LANCDEB 

		nTotalCrd += cArqTmp->LANCCRD				
		nTotGerCrd+= cArqTmp->LANCCRD				
		nTotLotCrd+= cArqTmp->LANCCRD
		nTotDocCrd+= cArqTmp->LANCCRD
		nTotSbLtCr+= cArqTmp->LANCCRD				

		@ li, aColunas[COL_HP] 			PSAY cArqTmp->HP
		@ li, aColunas[COL_HISTORICO]	PSAY cArqTmp->HISTORICO
		li++

		dbSelectarea("cArqTmp")	
		cLoteAnt	:= cArqTmp->LOTE
		cDocAnt		:= cArqtmp->DOC
		dDataAnt	:= cArqTmp->DATAL
		dbSkip()				
   
		//TOTALIZA O DOCUMENTO		
		If lTotDoc    
			If cLote != cArqTmp->LOTE 				.Or.;
			   cSubLote != cArqTmp->SUBLOTE			.Or.;			
			   cDoc		!= cArqTmp->DOC 			.Or. ;
			   Dtos(dData) != Dtos(cArqTmp->DATAL)			
				li++
				@ li,00 PSAY STR0019 + cDoc		//TOTAL DOCUMENTO
				CTC->(MsSeek(xFilial()+dtos(dData)+cLote+cSubLote+cDoc+cMoeda))
				
				ValorCTB(nTotDocDeb,li,aColunas[COL_VLRDEBITO],aColunas[TAMANHO_TM],2,;
						         .F.,cPicture)
		 		ValorCTB(nTotDocCrd,li,aColunas[COL_VLRCREDIT],aColunas[TAMANHO_TM],2,;
							         .F.,cPicture)
				@ li, aColunas[COL_HISTORICO]	PSAY STR0012 + Trans(CTC->CTC_INF,; //"INFORMADO "
																Tm(CTC->CTC_INF,17)) +;
		 									     Space(2) + STR0013 +; //"DIGITADO "
	 										     Trans(CTC->CTC_DIG, Tm(CTC->CTC_DIG,17)) +;
	 										     Space(2) + STR0010 +;  //"DIFERENCA"
												 Trans(	Abs(CTC->CTC_DIG-CTC->CTC_INF),;
												 Tm(CTC->CTC_DIG,17))
				li+=2
				nTotDocDeb 	:= 0	
				nTotDocCrd 	:= 0
			EndIf    
		EndIf

		// TOTALIZA O LOTE	
		If lTotLote			   
			If cLote != cArqTmp->LOTE 				.Or.;
			  cSubLote != cArqTmp->SUBLOTE			.Or.;
			   Dtos(dData) != Dtos(cArqTmp->DATAL)			
     			If !lTotDoc
					li++
				Endif
				@ li,00 PSAY STR0011 + cLote //TOTAL LOTE
				CT6->(MsSeek(xFilial()+dtos(dData)+cLote+cSubLote+cMoeda))
			
	 			ValorCTB(nTotLotDeb,li,aColunas[COL_VLRDEBITO],aColunas[TAMANHO_TM],2,;
				         .F.,cPicture)
				ValorCTB(nTotLotCrd,li,aColunas[COL_VLRCREDIT],aColunas[TAMANHO_TM],2,;
				         .F.,cPicture)			
				@ li, aColunas[COL_HISTORICO] 	PSAY STR0012 + Trans(CT6->CT6_INF,; //"INFORMADO "
																		Tm(CT6->CT6_INF,17)) +;
		 									  	   	Space(2) + STR0013 +; //"DIGITADO "
		 									   	  	Trans(CT6->CT6_DIG, Tm(CT6->CT6_DIG,17)) +;
	 										   	  	Space(2) + STR0010 +;  //"DIFERENCA"
													Trans(	Abs(CT6->CT6_DIG-CT6->CT6_INF),;
												 	Tm(CT6->CT6_DIG,17))
				li++   			
				nTotLotDeb := 0	
				nTotLotCrd := 0		
	   		EndIf		
	   EndIf
	Enddo     
	li++                                                  
	@ li,00 PSAY Replicate("-",Limite)			
	li++
	@ li,00 PSAY STR0020 + cSubLote //TOTAL SUB-LOTE
	ValorCTB(nTotSbLtDb,li,aColunas[COL_VLRDEBITO],aColunas[TAMANHO_TM],2,;
		         .F.,cPicture)
	ValorCTB(nTotSbLtCr,li,aColunas[COL_VLRCREDIT],aColunas[TAMANHO_TM],2,;
		         .F.,cPicture)			
	li++   			
	@ li,00 PSAY Replicate("-",Limite)			
	li++
	nTotSbLtDb := 0	
	nTotSbLtCr := 0			
EndDo    

If li != 80
		IF li > 55 
			CtCGCCabec(,,,Cabec1,Cabec2,dDataBase,Titulo,,"2",Tamanho)
		EndIf		
		li+=2
		@ li,00 PSAY Replicate("-",Limite)
		li++
		@ li,02 PSAY STR0014//"T O T A L  G E R A L ==> "		
		ValorCTB(nTotGerDeb,li,aColunas[COL_VLRDEBITO],aColunas[TAMANHO_TM],2,;
		         .F.,cPicture)
 		ValorCTB(nTotGerCrd,li,aColunas[COL_VLRCREDIT],aColunas[TAMANHO_TM],2,;
		         .F.,cPicture)			
		li++
		@ li,00 PSAY Replicate("-",Limite)
	roda(cbcont,cbtxt,"G")
	Set Filter To
EndIf	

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
EndIf	


dbselectArea("CT2")

MS_FLUSH()

Return
