#Include "Ctbr600.Ch"
#Include "PROTHEUS.Ch"


// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr600	³ Autor ³ Simone Mie Sato   	³ Data ³ 09.12.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao dos lanc. gerados pela rotina de apurac. c/ cta pte³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr600()    											  ³±±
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
Function Ctbr600()

If FindFunction("TRepInUse") .And. TRepInUse()
	CTBR600R4()
Else
	Return CTBR600R3()
EndIf

Return              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr600R4³ Autor ³ Gustavo Henrique  	³ Data ³ 01/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao dos lanc. gerados pela rotina de apurac. c/ cta pte³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr600R4()    											  ³±±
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
Function CTBR600R4()

Local aArea	:= GetArea()
Private NomeProg := "CTBR600"		// Utilizada na funcao CtCGCCabTR().

Private oTotDeb1
Private oTotCred1

oReport := ReportDef()

If !Empty( oReport:uParam )
	Pergunte( oReport:uParam, .F. )
EndIf	

oReport:PrintDialog()

RestArea(aArea)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Gustavo Henrique      ³ Data ³01/09/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo usuario.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oBreak
Local oDifLanc   
Local oLote    
Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"Esse programa tem como objetivo imprimir uma relacao para conferencia "
//"dos lancamentos gerados pela ROTINA DE APURACAO DE LUCROS/PERDAS "
//"COM CONTA PONTE."
//"Lancamentos Gerados pela Apuracao de Lucros/Perdas com Conta Ponte"
oReport := TReport():New( "CTBR600", STR0004, "CTR600", { |oReport| ReportPrint(oReport) }, STR0001+STR0002+STR0003 )

oLote := TRSection():New( oReport, STR0017,{"CTZ"},, .F., .F. ) //"Lote"

TRCell():New( oLote, "CTZ_DATA"		, "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	
TRCell():New( oLote, "CTZ_LOTE"		, "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	
TRCell():New( oLote, "CTZ_SBLOTE"	, "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oLote, "CTZ_DOC"		, "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

oDebCred := TRSection():New( oLote, STR0018,{"CTZ","CT1","CTT","CTD","CTH"},, .F., .F. ) //"Detalhe"

TRCell():New( oDebCred, "CTZ_LINHA" , "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "CTZ_SEQLIN", "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "CTZ_CONTA" , "CTZ", /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "CTZ_CUSTO" , "CTZ", CtbSayApro("CTT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "CTZ_ITEM"  , "CTZ", CtbSayApro("CTD"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "CTZ_CLVL"  , "CTZ", CtbSayApro("CTH"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "VLRDEB"    ,, STR0015,/*Picture*/,TamSX3("CTZ_VLRDEB")[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDebCred, "VLRCRD"    ,, STR0016,/*Picture*/,TamSX3("CTZ_VLRCRD")[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

oBreak		:= TRBreak():New(oDebCred, { || CTZ_LOTE + CTZ_SBLOTE + CTZ_DOC }, STR0010 )	// TOTAL

oTotDeb1	:= TRFunction():New(oDebCred:Cell("VLRDEB" ),"CALC_DEB","SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,{||CTZ_VLRDEB}/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
oTotCred1	:= TRFunction():New(oDebCred:Cell("VLRCRD"),"CALC_CRED","SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,{||CTZ_VLRCRD}/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  

oTotDeb1:Disable()
oTotCred1:Disable()

TRFunction():New( oDebCred:Cell("VLRDEB"),"TOTAL_DEB", "ONPRINT", oBreak/*oBreak*/,/*cTitle*/, /*cPicture*/, MontaBlock("{ || ValorCTB(oTotDeb1:GetValue(),,,17,2,.F.,'','1',,,,,,.T.,.F.) }" ) /*uFormula*/, .F., .F.)
TRFunction():New( oDebCred:Cell("VLRCRD"),"TOTAL_CRED", "ONPRINT", oBreak/*oBreak*/,/*cTitle*/, /*cPicture*/, MontaBlock("{ || ValorCTB(oTotCred1:GetValue(),,,17,2,.F.,'','2',,,,,,.T.,.F.) }" ) /*uFormula*/, .F., .F.)

oDebCred:SetTotalInLine(.F.)
oDebCred:SetHeaderPage(.T.)

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Gustavo Henrique      ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )

Local oLote 	:= oReport:Section(1)      
Local oDebCred	:= oReport:Section(1):Section(1)

Local cAlias  	:= ""    
Local cFiltro	:= ""
                                       
Local nTamCred	:= TamSX3("CTZ_VLRCRD")[1]
Local nDecCred := TamSX3("CTZ_VLRCRD")[2]
Local nTamDeb	:= TamSX3("CTZ_VLRDEB")[1]
Local nDecDeb  := TamSX3("CTZ_VLRDEB")[2]

Pergunte( "CTR600",.F.)

#IFNDEF TOP
	            
	cAlias := "CTZ"
	
	dbSelectArea( cAlias )
	dbSetOrder(1)

   MakeAdvplExpr("CTR600")
	
	cFiltro := " DtoS( CTZ->CTZ_DATA ) = '"+ DtoS(mv_par01)	+ "' .And. "
	cFiltro += " CTZ->CTZ_LOTE >= '"			+ mv_par02			+ "' .And. "
	cFiltro += " CTZ->CTZ_LOTE <= '" 		+ mv_par03			+ "' .And. "
	cFiltro += " CTZ->CTZ_SBLOTE >= '" 		+ mv_par04			+ "' .And. "
	cFiltro += " CTZ->CTZ_SBLOTE <=	'" 	+ mv_par05			+ "' .And. "
	cFiltro += " CTZ->CTZ_DOC >= '" 	   	+ mv_par06			+ "' .And. "
	cFiltro += " CTZ->CTZ_DOC <= '"			+ mv_par07			+ "' .And. "
	cFiltro += " CTZ->CTZ_TPSALD = '"		+ mv_par09			+ "' .And. "
	cFiltro += " CTZ->CTZ_MOEDLC = '"		+ mv_par08			+ "' "
                                                    
	oLote:SetFilter(cFiltro,IndexKey())
                                     
	oDebCred:SetRelation({|| xFilial("CTZ")+(cAlias)->(DtoS(CTZ_DATA)+CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC) },"CTZ",1,.T.)
	oDebCred:SetParentFilter({|cParam| (cAlias)->(DtoS(CTZ_DATA)+CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC) == cParam},{|| (cAlias)->(DtoS(CTZ_DATA)+CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC) })

	TRPosition():New( oDebCred, "CT1", 1, {|| xFilial("CT1") + CTZ->CTZ_CONTA })
	TRPosition():New( oDebCred, "CTT", 1, {|| xFilial("CTT") + CTZ->CTZ_CUSTO })
	TRPosition():New( oDebCred, "CTD", 1, {|| xFilial("CTD") + CTZ->CTZ_ITEM  })
	TRPosition():New( oDebCred, "CTH", 1, {|| xFilial("CTH") + CTZ->CTZ_CLVL  })

	oDebCred:Cell("CTZ_CONTA"):SetBlock( { || If( mv_par10 == 2, CT1->CT1_RES, CTZ_CONTA ) } )
	oDebCred:Cell("CTZ_CUSTO"):SetBlock( { || If( mv_par11 == 2, CTT->CTT_RES, CTZ_CUSTO ) } )
	oDebCred:Cell("CTZ_ITEM" ):SetBlock( { || If( mv_par12 == 2, CTD->CTD_RES, CTZ_ITEM  ) } )
	oDebCred:Cell("CTZ_CLVL" ):SetBlock( { || If( mv_par13 == 2, CTH->CTH_RES, CTZ_CLVL  ) } )
	
	CTZ->( dbGoTop() )

#ELSE	

	cAlias := GetNextAlias()

	oLote:BeginQuery()
	
	BeginSql Alias cAlias
		column CTZ_DATA as Date
		column CTZ_VLRDEB as Numeric(nTamDeb,nDecDeb)
		column CTZ_VLRCRD as Numeric(nTamCred,nDecCred)
		SELECT	CTZ.CTZ_FILIAL, CTZ.CTZ_DATA, CTZ.CTZ_LOTE, CTZ.CTZ_SBLOTE, CTZ.CTZ_DOC, CTZ.CTZ_TPSALD, CTZ.CTZ_EMPORI, CTZ.CTZ_FILORI, 
			    CTZ.CTZ_MOEDLC, CTZ.CTZ_LINHA, CTZ.CTZ_SEQLIN, CTZ.CTZ_CONTA, CTZ.CTZ_CUSTO, CTZ.CTZ_ITEM, CTZ.CTZ_CLVL, CTZ.CTZ_VLRDEB, 
			    CTZ.CTZ_VLRCRD, CT1.CT1_RES, CTT.CTT_RES, CTD.CTD_RES, CTH.CTH_RES
    	FROM %Table:CTZ% CTZ
		INNER JOIN %Table:CT1% CT1 ON
			    CT1.CT1_FILIAL = %xFilial:CT1%
			AND CT1.CT1_CONTA = CTZ.CTZ_CONTA
			AND CT1.%notDel%
		LEFT JOIN %Table:CTT% CTT ON
			    CTT.CTT_FILIAL = %xFilial:CTT%
			AND CTT.CTT_CUSTO = CTZ.CTZ_CUSTO
			AND CTT.%notDel%
		LEFT JOIN %Table:CTD% CTD ON
			    CTD.CTD_FILIAL = %xFilial:CTD%
			AND CTD.CTD_ITEM = CTZ.CTZ_ITEM
			AND CTD.%notDel%
		LEFT JOIN %Table:CTH% CTH ON
			    CTH.CTH_FILIAL = %xFilial:CTH%
			AND CTH.CTH_CLVL = CTZ.CTZ_CLVL
			AND CTH.%notDel%
		WHERE 
		   CTZ.CTZ_FILIAL	=	%xFilial:CTZ% 
			AND CTZ.CTZ_DATA	=	%exp:mv_par01%
			AND CTZ.CTZ_LOTE	>=	%exp:mv_par02%
			AND CTZ.CTZ_LOTE	<=	%exp:mv_par03%
			AND CTZ.CTZ_SBLOTE	>=	%exp:mv_par04%
			AND CTZ.CTZ_SBLOTE	<=	%exp:mv_par05%
			AND CTZ.CTZ_DOC		>=	%exp:mv_par06%
			AND CTZ.CTZ_DOC		<=	%exp:mv_par07%
			AND CTZ.CTZ_TPSALD	=	%exp:mv_par09%
			AND CTZ.CTZ_MOEDLC	=	%exp:mv_par08%		
			AND CTZ.%notDel%                        
		ORDER BY 
		    	CTZ.CTZ_FILIAL, CTZ.CTZ_DATA, CTZ.CTZ_LOTE, CTZ.CTZ_SBLOTE, CTZ.CTZ_DOC, CTZ.CTZ_TPSALD, 
		    	CTZ.CTZ_EMPORI, CTZ.CTZ_FILORI, CTZ.CTZ_MOEDLC, CTZ.CTZ_LINHA, CTZ.CTZ_SEQLIN
	EndSql

	oLote:EndQuery()

	oDebCred:SetParentQuery()
	oDebCred:SetParentFilter({|cParam| (cAlias)->(CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC) >= cParam .And. (cAlias)->(CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC) <= cParam},{|| (cAlias)->(CTZ_LOTE+CTZ_SBLOTE+CTZ_DOC)})

	oDebCred:Cell("CTZ_CONTA"):SetBlock( { || If( mv_par10 == 2, CT1_RES, CTZ_CONTA ) } )
	oDebCred:Cell("CTZ_CUSTO"):SetBlock( { || If( mv_par11 == 2, CTT_RES, CTZ_CUSTO ) } )
	oDebCred:Cell("CTZ_ITEM" ):SetBlock( { || If( mv_par12 == 2, CTD_RES, CTZ_ITEM  ) } )
	oDebCred:Cell("CTZ_CLVL" ):SetBlock( { || If( mv_par13 == 2, CTH_RES, CTZ_CLVL  ) } )
	
#ENDIF

oDebCred:Cell("VLRDEB"):SetBlock({ || ValorCTB((cAlias)->CTZ_VLRDEB,,,nTamDeb,nDecDeb,.F.,"","1",,.F.,,,,.T.,.F.) })
oDebCred:Cell("VLRCRD"):SetBlock({ || ValorCTB((cAlias)->CTZ_VLRCRD,,,nTamCred,nDecCred,.F.,"","2",,.F.,,,,.T.,.F.) })

oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataBase,oReport:Title(),,,,,oReport) } )

oLote:Print()

Return

/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/
                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr600R3³ Autor ³ Simone Mie Sato   	³ Data ³ 09.12.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao dos lanc. gerados pela rotina de apurac. c/ cta pte³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr600R3()    											  ³±±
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
Function CTBR600R3()

Local aCtbMoeda	:= {}
Local cDesc1 		:= STR0001	//"Esse programa tem como objetivo imprimir uma relacao para conferencia "
Local cDesc2 		:= STR0002  //"dos lancamentos gerados pela ROTINA DE APURACAO DE LUCROS/PERDAS "
Local cDesc3		:= STR0003  //"COM CONTA PONTE."
Local wnrel
Local cString		:= "CTZ"
Local titulo 		:= STR0004 	//"Lancamentos Gerados pela Apuracao de Lucros/Perdas com Conta Ponte"
Local lRet			:= .T.

Private Tamanho	:= "G"
Private nLastKey 	:= 0
Private cPerg	 	:= "CTR600"
Private aReturn 	:= { STR0005, 1,STR0006, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private aLinha		:= {}
Private nomeProg  := "CTBR600"

li 	:= 80
m_pag	:= 1

Pergunte("CTR600",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 	³
//³ mv_par01				// Data de Apuracao              	 	³
//³ mv_par02				// Lote  Inicial                        ³
//³ mv_par03				// Lote  Final  						³
//³ mv_par04				// Sublote Inicial                  	³
//³ mv_par05				// Sub-Lote Final  						³
//³ mv_par06				// Documento Inicial                    ³
//³ mv_par07				// Documento Final			    		³
//³ mv_par08				// Moeda 						     	³
//³ mv_par09				// Tipo de Saldo				     	³
//³ mv_par10				// Codigo Conta?Normal/Reduzido			|
//³ mv_par11				// Codigo C.Custo?Noraml/Reduzido		³
//³ mv_par12				// Codigo Item?Normal/Reduzido		   	³   
//³ mv_par13				// Codigo Cl.Valor?Normal/Reduzido    	³    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR600"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par08)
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

RptStatus({|lEnd| CTR600Imp(@lEnd,wnRel,cString,Titulo)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR600IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.12.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio  										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr600Imp(lEnd,WnRel,cString,Titulo)                        ³±±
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
Static Function CTR600Imp(lEnd,WnRel,cString,Titulo)


Local CbCont	:= 0
Local limite	:= 220      
Local nTotDeb	:= 0
Local nTotCrd	:= 0
Local nIndex	:= 0

Local CbTxt		:= Space(10)
Local cPicture	:= ""
Local cabec1  	:= ""                                       
Local cabec2  	:= " "
Local cFiltro	:= ""
Local cIndex	:= CriaTrab(NIL,.F.)

Local cLote		:= CriaVar("CTZ_LOTE")
Local cDoc		:= CriaVar("CTZ_DOC")
Local cSayCusto:= CtbSayApro("CTT")
Local cSayItem	:= CtbSayApro("CTD")
Local cSayClVl	:= CtbSayApro("CTH")

Local dDataLP	:= mv_par01          

Local lRedCta	:= Iif(mv_par10 == 2,.T.,.F.)
Local lRedCC	:= Iif(mv_par11 == 2,.T.,.F.)
Local lRedItem	:= Iif(mv_par12 == 2,.T.,.F.)
Local lRedClVl	:= Iif(mv_par13 == 2,.T.,.F.)
Local lFirst	:= .T.

/*
DATA: 99/99/9999   LOTE: 999999   SUBLOTE: 999   DOCUMENTO: 999999

LI  SEQ CONTA                                      					  C.CUSTO                 ITEM                   CLASSE DE VALOR                                 VALOR DEBITO      				  VALOR CREDITO
999 999 99999999999999999999999999999999999999999999999999999999999   999999999999999999999   99999999999999999999   99999999999999999999                  999,999,999,999,999,99            999,999,999,999,999.99
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        17        18        19        20        21        22  */

li := 80  

Cabec1	:= STR0007	// "LI  SEQ CONTA                                                         C.CUSTO                 ITEM                   CLASSE DE VALOR                             "
Cabec1	+= cSayCusto + Space(14) + cSayItem + Space(13) + cSayClvl + Space(34)
Cabec1	+= STR0008 //VALOR DEBITO                               VALOR CREDITO

cFiltro := 'CTZ_FILIAL	=	"'+xFilial("CTZ")+'"'
cFiltro += ' .And. DTOS(CTZ_DATA)	=	"'+DTOS(mv_par01)+'"'
cFiltro += ' .And. CTZ_LOTE   >= "'+mv_par02+'" .And. CTZ_LOTE <= "'+mv_par03+'"'
cFiltro += ' .And. CTZ_SBLOTE >= "'+mv_par04+'" .And. CTZ_SBLOTE <= "'+mv_par05+'"
cFiltro += ' .And. CTZ_DOC    >= "'+mv_par06+'" .And. CTZ_DOC <= "'+mv_par07+'"
cFiltro += ' .And. CTZ_TPSALD =	"'+mv_par09+'"'
cFiltro += ' .And. CTZ_MOEDLC =	"'+mv_par08+'"'

dbSelectArea("CTZ")
dbSetOrder(1)

IndRegua("CTZ",cIndex,IndexKey(),,cFiltro,STR0019)		// "Selecionando Registros..."

nIndex := RetIndex("CTZ")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

If MsSeek(xFilial()+dtos(dDataLP))	

	SetRegua(RecCount())
	
	While !Eof() .And. DTOS(CTZ->CTZ_DATA) == DTOS(dDataLP) 	

		If lEnd
			@Prow()+1,0 PSAY STR0009   //"***** CANCELADO PELO OPERADOR *****"
			Exit
		EndIF                        
	
		IncRegua()
	
		IF  li > 58
			CtCGCCabec(,,,Cabec1,Cabec2,dDataLP,Titulo,,"2",Tamanho)		
			Ctr600Cabec(Titulo,Cabec1,Cabec2,CTZ->CTZ_LOTE, CTZ->CTZ_SBLOTE,CTZ->CTZ_DATA,CTZ->CTZ_DOC,limite)		
		EndIf
	
		cLote		:= CTZ->CTZ_LOTE
		cSubLote	:= CTZ->CTZ_SBLOTE  
		cDoc	 	:= CTZ->CTZ_DOC
		
		If lFirst
			li++
			lFirst	:= .F.
		EndIf		
				
		@ li, 000 PSAY CTZ->CTZ_LINHA
		@ li, 004 PSAY CTZ->CTZ_SEQLIN		
		If lRedCta
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial()+CTZ->CTZ_CONTA)
				@ li, 008 PSAY CT1->CT1_RES
			EndIf
			dbSelectArea("CTZ")
		Else					
			@ li, 008 PSAY CTZ->CTZ_CONTA
		EndIf                  
		
		If lRedCC
			dbSelectArea("CTT")
			dbSetOrder(1)
			If MsSeek(xFilial()+CTZ->CTZ_CUSTO)
				@ li, 070 PSAY CTT->CTT_RES
			EndIf
			dbSelectArea("CTZ")
		Else			
			@ li, 070 PSAY CTZ->CTZ_CUSTO			
		EndIf        
		
		If lRedItem
			dbSelectArea("CTD")
			dbSetOrder(1)
			If MsSeek(xFilial()+CTZ->CTZ_ITEM)
				@ li, 094 PSAY CTD->CTD_RES
		    EndIf
		    dbSelectArea("CTZ")
		Else
			@ li, 094 PSAY CTZ->CTZ_ITEM 						
		EndIf
		
       	If lRedClvl
       		dbSelectArea("CTH")
       		dbSetOrder(1)
       		If MsSeek(xFilial()+CTZ->CTZ_CLVL)
				@ li, 117 PSAY CTH->CTH_RES
			EndIf
			dbSelectArea("CTZ")
		Else
			@ li, 117 PSAY CTZ->CTZ_CLVL							
		EndIf

		ValorCTB(CTZ->CTZ_VLRDEB,li,155,18,2,.F.,cPicture,"1")
		ValorCTB(CTZ->CTZ_VLRCRD,li,199,18,2,.F.,cPicture,"2")			
				                                                        
		li++
		
		nTotDeb    += CTZ->CTZ_VLRDEB
		nTotCrd    += CTZ->CTZ_VLRCRD	   
      			
  		dbSelectArea("CTZ")
		dbSkip()   				

		If  cLote != CTZ->CTZ_LOTE .Or. cSubLote != CTZ->CTZ_SBLOTE .Or. ;
		 	cDoc != CTZ->CTZ_DOC .Or. dDataLP != CTZ->CTZ_DATA
			@ li,00 PSAY Replicate("-",Limite)
			li++			
			@ li,00 PSAY STR0010 		//TOTAL :			
			ValorCTB(nTotDeb,li,155,18,2,.F.,cPicture,"1")
			ValorCTB(nTotCrd,li,199,18,2,.F.,cPicture,"2")
			li++			         
			@ li,00 PSAY Replicate("-",Limite)					
			li+=2
			nTotDeb	:= 0
			nTotCrd := 0
		EndIf		  					
   
	EndDo                       
EndIf

If li != 80
	roda(cbcont,cbtxt,"M")
EndIf	

dbSelectArea("CTZ")
dbClearFilter()
RetIndex( "CTZ" )
If !Empty(cIndex)
	FErase (cIndex+OrdBagExt())
Endif
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

MS_FLUSH()

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR600Cabe³ Autor ³ Simone Mie Sato       ³ Data ³ 10.12.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Header do relatorio                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR600Cabec(Titulo,cabec1,cabec2,cLote,cSublote,dData,cDoc, ³±±
±±³          ³lChange)												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Titulo                                             ³±±
±±³          ³ ExpC2 = Cabec1                                             ³±±
±±³          ³ ExpC3 = Cabec2                                             ³±±
±±³          ³ ExpC4 = Lote                                               ³±±
±±³          ³ ExpD1 = SubLote                                            ³±±
±±³          ³ ExpC5 = Data                                               ³±±
±±³          ³ ExpC6 = Documento                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTR600Cabec(Titulo,Cabec1,Cabec2,cLote,cSubLote,dData,cDoc,limite)

@ li,00 PSAY Replicate("-",Limite)
li++

@ li,000 PSAY STR0012 + DTOC(dData)		// "DATA: "
@ li,019 PSAY STR0013 + cLote			// "LOTE: "
@ li,034 PSAY STR0011 + cSubLote		// "SUBLOTE:"
@ li,049 PSAY STR0014 + cDoc			// "DOC:"

li++
@ li,00 PSAY Replicate("-",Limite)
li++

Return
