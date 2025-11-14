#Include "PROTHEUS.CH"
#Include "CTBR521.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctbr521	³ Autor ³                        ³ Data ³21/02/2010³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Demonstracao de Resultados baseado em um periodo 	  	   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum													   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR521()
Private nomeprog	:= "CTBR521"
Private cPerg		:= "CTR521"
Private oReport

AjustaSX1()
Pergunte(cPerg,.T.)
if VdSetOfBook( mv_par03 , .T. )
	If ReportDef()
		oReport:PrintDialog()
	EndIf
	oReport := nil
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ 						³ Data ³21/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local aArea			:= GetArea()
Local aSetOfBook	:= CTBSetOf(mv_par03)
Local aCtbMoeda		:= {}
Local cDescMoeda	:= ""
Local cReport		:= "CTBR521"
Local cTitulo		:= "DEMONSTRACAO DE RESULTADOS"
Local cDesc			:= "Este programa irá imprimir a Demonstração de Resultados, " + "de acordo com os parâmetros informados pelo usuário."
Local lRet			:= .F.

oReport := Nil
aCtbMoeda  := CtbMoeda(mv_par04, aSetOfBook[9])
cDescMoeda := AllTrim(aCtbMoeda[3])

If Empty(aCtbMoeda[1])
	Help(" ",1,"NOMOEDA")
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
	//³ Gerencial -> montagem especifica para impressao)			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ct040Valid(mv_par03)
		cTitulo	:= If(! Empty(aSetOfBook[10]), aSetOfBook[10], cTitulo)
		If Valtype(mv_par06)=="N" .And. (mv_par06 == 1)
			cTitulo := CTBNomeVis( aSetOfBook[5] )
		EndIf
		oReport	:= TReport():New(cReport,cTitulo,cPerg,{|| ReportPrint()},cDesc)
		oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataBase,ctitulo,,,,,oReport) } )
		oReport:SetPortrait()
		If GetNewPar("MV_CTBPOFF",.T.)
			oReport:SetEdit(.F.)
		Endif
		oSection1 := TRSection():New(oReport,"Contas" + "/" + "saldos",,,.F.,.F.,,,,,,,,,0,.F.,,,,,,)
		lRet := .T.
	Endif
Endif
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³                  	³ Data ³21/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint()
Local oSection1 	:= oReport:Section(1)
Local oFontBody     
Local cArqTmp		:= ""
Local cTpValor		:= GetMV("MV_TPVALOR")
Local cPicture		:= ""
Local cArqTrm		:= ""
Local cMoedaDesc	:= mv_par04   //iif( empty( mv_par14 ) , mv_par03 , mv_par14 )
Local cSaldos     	:= MV_PAR05 //CT510TRTSL()
Local cCodVis     	:= Posicione("CTN",1, xFilial("CTN")+MV_PAR03,"CTN_PLAGER")
Local cDescMoeda 	:= ""
Local nAreaImp		:= 0
Local nSpace		:= 0                     

Local lMovPeriodo	:= .T.
Local lRet			:= .F.
Local aSetOfBook	:= {}
Local aCtbMoeda		:= {}
Local dFinalA		:= Ctod("//")
Local dFinal		:= Ctod("//")

aSetOfBook := CTBSetOf(mv_par03)
aCtbMoeda := CtbMoeda(mv_par04, aSetOfBook[9])
If Empty(aCtbMoeda[1])
	Help(" ",1,"NOMOEDA")
Else
	dFinalA := mv_par01
	dFinal := mv_par02
	cDescMoeda := AllTrim(aCtbMoeda[3])
	nDecimais := DecimalCTB(aSetOfBook,mv_par04)
	cPicture := aSetOfBook[4]
	If ! Empty(cPicture) .And. Len(Trans(0, cPicture)) > 17
		cPicture := ""
	Endif
	//nAreaImp := oReport:GetWidth() / oReport:GetFontSize(oReport:oFontbody:Name)[2]
	//nAreaImp := oReport:GetWidth() / oReport:GetFontSize(oReport:oFont)[2]
	//Definicao das colunas do relatorio
	//descricao
	TRCell():New( oSection1, "ATIVO","","(" + cDescMoeda + ")"	/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"LEFT",,"LEFT")
	oSection1:Cell("ATIVO"):SetBlock( {||If(cArqTmp->COLUNA<2,AllTrim(cArqTmp->DESCCTA)+AllTrim(Posicione("CTS",1,xFilial("CTS")+aSetOfBook[5]+cArqTmp->ORDEM,"CTS_DETHCG")),) } )
	//oSection1:Cell("ATIVO"):SetSize(nAreaImp * 0.9)
	oSection1:Cell("ATIVO"):SetBorder("LEFT")
	oSection1:Cell("ATIVO"):SetLineBreak()
	//saldo
	TRCell():New( oSection1, "SALDOATU"	,"",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT")
	oSection1:Cell("SALDOATU"):SetTitle(Dtoc(dFinal))
	oSection1:Cell("SALDOATU"):SetBlock( { || If(cArqTmp->IDENTIFI < "5",ValorCTB( If(lMovPeriodo,cArqTmp->(SALDOATU-SALDOANT),cArqTmp->SALDOATU),,,,nDecimais,.T.,cPicture,cArqTmp->NORMAL,cArqTmp->CONTA,,,cTpValor,,,.F.),"") } )
	//oSection1:Cell("SALDOATU"):SetSize(nAreaImp * 0.1)
	oSection1:Cell("SALDOATU"):SetBorder("LEFT")
	oSection1:Cell("SALDOATU"):SetBorder("RIGHT")
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Arquivo Temporario para Impressao					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
	CTGerPlan(oMeter,oText,oDlg,@lEnd,@cArqTmp,;
			dFinalA,;
			dFinal,;
			"",;
			"",;
			"",;
			Repl( "Z", Len( CT1->CT1_CONTA )),;
			"",;
			Repl( "Z", Len(CTT->CTT_CUSTO)),;
			"",;
			Repl("Z", Len(CTD->CTD_ITEM)),;
			"",;
			Repl("Z", Len(CTH->CTH_CLVL)),;
			mv_par04,;
			cSaldos,;
			aSetOfBook,;
			Space(2),;
			Space(20),;
			Repl("Z", 20),;
			Space(30),/*25*/,/*26*/,/*27*/,/*28*/,/*29*/,/*30*/,/*31*/,;
			.T.,;
			/*33*/,/*34*/,/*35*/,/*36*/,/*37*/,/*38*/,/*39*/,/*40*/,/*41*/,/*42*/,/*43*/,/*44*/,/*45*/,/*46*/,/*47*/,/*48*/,/*49*/,/*50*/,/*51*/,/*52*/,/*53*/,/*54*/,/*55*/,/*56*/,;
			cMoedaDesc,;
			lMovPeriodo,/*59*/,/*60*/,;
			.T.,;
			.F.,/*.63*/,/*64*/,/*65*/,/*66*/,/*67*/)},;
			"Criando Arquivo Temporario", "DEMONSTRACAO DE RESULTADOS")
	//
	oSection1:Init()
	dbSelectArea("cArqTmp")
	dbGoTop()
	While ! Eof()
		If cArqTmp->VISENT = "2"
			cArqTmp->(dbSkip())
		Else
			If cArqTmp->IDENTIFI $ "3469"	//negrito
				oSection1:oFontBody:Bold := .T.                                                           
			Else
				oSection1:oFontBody:Bold := .F.
			Endif
			If Alltrim(cArqTmp->DESCCTA) = "-"
				oReport:Line(oReport:Row(),oSection1:Cell("ATIVO"):ColPos()+oReport:leftmargin(),oReport:Row(),oSection1:Cell("ATIVO"):GetWidth()+oSection1:Cell("SALDOATU"):GetWidth()+oReport:leftmargin()) // LINHA HORIZONTAL
			Else
				oSection1:PrintLine()
			Endif
		Endif
		dbSelectArea("cArqTmp")
		dbSkip()
	EndDo
	//LINHA HORIZONTAL
	oReport:Line(oReport:Row(),oSection1:Cell("ATIVO"):ColPos()+oReport:leftmargin(),oReport:Row(),oSection1:Cell("ATIVO"):GetWidth()+oSection1:Cell("SALDOATU"):GetWidth()+oReport:leftmargin())
	oSection1:Finish()
	DbSelectArea("cArqTmp")
	dbCloseArea()
	If Select("cArqTmp") == 0
		FErase(cArqTmp+GetDBExtension())
		FErase(cArqTmp+OrdBagExt())
	EndIF
	lRet := .T.
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³Microsiga           ºFecha ³ 21/02/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria o grupo de perguntas para o programa CTBR521.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR521                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
PutSx1(cPerg,"01"   ,"Periodo de ?                  ","¿Periodo de ?                 ","Period from ?                 ","mv_ch1","D"     ,  08   ,0       ,0      ,"G"  ,""   	,"   "	,""      ,""   	,"mv_par01","               " ,"             "  	,"            "		,""   ,"                "  	,"               "  ,"               " 	,"      "  	,"     " ,"      "," " 	,"      ","     "	,""     ,""	,""	,{},{},{},)
PutSx1(cPerg,"02"   ,"Periodo ate ?                 ","¿Periodo a ?                  ","Period to ?                   ","mv_ch2","D"     ,  08   ,0       ,0      ,"G"  ,""   	,"   "	,""      ,""   	,"mv_par02","               " ,"             "  	,"            "		,""   ,"                "  	,"               "  ,"               " 	,"      "  	,"     " ,"      "," " 	,"      ","     "	,""     ,""	,""	,{},{},{},)
PutSx1(cPerg,"03"   ,"Cod. Config. Livros ?         ","¿Codigo Config Libros ?       ","T.Recs.Conf.Code ?            ","mv_ch3","C"     ,  03   ,0       ,0      ,"G"  ,""   	,"CTN"	,""      ,""   	,"mv_par03","               " ,"             "  	,"            "		,""   ,"                "  	,"               "  ,"               " 	,"      "  	,"     " ,"      "," " 	,"      ","     "	,""     ,""	,""	,{},{},{},)
PutSx1(cPerg,"04"   ,"Moeda ?                       ","¿Moneda ?                     ","Currency ?                    ","mv_ch4","C"     ,  02   ,0       ,0      ,"G"  ,""	,"CTO"	,""      ,""   	,"mv_par04","               " ,"             "  	,"            "		,""   ,"                "  	,"               "  ,"               " 	,"      "  	,"     " ,"      "," " 	,"      ","     "	,""     ,""	,""	,{},{},{},)
PutSx1(cPerg,"05"   ,"Tipo de Saldo?                ","¿Tipo de Saldo?               ","Tipo de Saldo?                ","mv_ch5","C"     ,  01   ,0       ,0      ,"G"  ,""	,"SLW"  ,"" 	 ,""	,"mv_par05","               " ,"             "   	,"            "   	,""   ,"                "  	,"               "  ,"               " 	,"      "  	,"     " ,"      "," " 	,"      ","     "	,""     ,""	,""	,{},{},{},)
PutSx1(cPerg,"06"   ,"Titulo como nome da visao ?   ","¿Tit como nombre de la vision?","Title as vision name ?        ","mv_ch6","N"     ,  01   ,0       ,0      ,"C"  ,""   	,"   "	,""      ,""   	,"mv_par06","Sim"             ,"Si"             	,"Yes"         		,""   ,"Nao"             	,"No			 "	,"No             "	,"      "	,"     " ,"      "," "	,"      ","		"	,""		,""	,""	,{},{},{},)
Return()