#INCLUDE  'TMSR480.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR480  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de clientes com ajustes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR480()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR480R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oFilNeg
Local oTabFre
Local oCliente
Local oTotaliz
Local oComp
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New("TMSR480",STR0021,"TMR480", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},STR0020) // "Clientes com ajuste" ### "Este programa tem o objetivo de imprimir os clientes com ajuste"
oReport:SetLandscape()
Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aOrdem, "Filial Negociação + Tabela Frete + Tipo Tabela" )

oFilNeg := TRSection():New(oReport,"Filial Negociação",{"AAM","DUX","DUY","SA1","SA3"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFilNeg:SetPageBreak(.T.)
TRCell():New(oFilNeg,"DUY_FILDES","DUH","Filial Negociação",/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilNeg,"DES.FILIAL",""   ,"Descrição"        ,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DUY_FILDES,"M0_FILIAL") }) // 'Descrição''

oTabFre := TRSection():New(oFilNeg,"Tabela de Frete",{"AAM","DUX","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oTabFre,"DUX_TABFRE","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTabFre,"DUX_TIPTAB","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTabFre,"DT0_DESTIP","DT0",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| Tabela("M5",(cAliasQry)->DUX_TIPTAB,.F.) } )

oCliente := TRSection():New(oTabFre,"Cliente",{"AAM","DUX","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCliente:SetTotalInLine(.F.)
TRCell():New(oCliente,"A1_NREDUZ" ,"SA1",STR0022   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"A1_CGC"    ,"SA1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_TIPFRE","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUY_DESCRI","DUY",STR0023   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUY_EST"   ,"DUY",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"A3_NREDUZ" ,"SA3",STR0024   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_CONTRT","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_INIVIG","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUX_SERVIC","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_REAAUT","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUX_FATCUB","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0025,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilNeg)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(2,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0026,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilNeg)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(1,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0025,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,oTabFre)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(2,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0026,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,oTabFre)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(1,Len(AAM->AAM_TIPFRE)) })

oComp := TRSection():New(oCliente,"Componentes",{"DVE","DT3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
oComp:SetTotalInLine(.F.)
TRCell():New(oComp,"DVE_CODPAS","DVE",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oComp,"DT3_DESCRI","DT3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oComp,"COBRADO"   ,""   ,STR0027   ,/*Picture*/ ,1          ,/*lPixel*/, {|| If((cAliasQry2)->COBRADO == "1",STR0028,STR0029) })
TRCell():New(oComp,"DT3_CALPES","DT3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cWhere  := ''
Local cQuery1 := ''
Local cQuery2 := ''
Local cComp   := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cWhere := '%'
If mv_par03 <> 3
	cWhere += " AND AAM_REAAUT ='" + AllTrim( Str(mv_par03) )+ "' "
EndIf
If mv_par04 <> 3
	cWhere += " AND AAM_TIPFRE ='" + AllTrim( Str(mv_par04) )+ "' "
EndIf
If mv_par05 == mv_par06
	cWhere += " AND DC5_TIPTRA = '" + mv_par05 + "' "
Else
	cWhere += " AND DC5_TIPTRA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
EndIf
If mv_par07 == mv_par08
	cWhere += " AND DUX_SERVIC = '" + mv_par07 + "' "
	cWhere += " AND DC5_SERVIC = '" + mv_par07 + "' "
Else
	cWhere += " AND DUX_SERVIC BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
	cWhere += " AND DC5_SERVIC BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
EndIf
If mv_par09 == mv_par11
	cWhere += " AND AAM_CODCLI ='" + mv_par09 + "' "
Else
	cWhere += " AND AAM_CODCLI BETWEEN '" + mv_par09 + "' AND '" + mv_par11 + "' "
EndIf
If mv_par10 == mv_par12
	cWhere += " AND AAM_LOJA ='" + mv_par10 + "' "
Else
	cWhere += " AND AAM_LOJA BETWEEN '" + mv_par10 + "' AND '" + mv_par12 + "' "
EndIf
If mv_par13 == mv_par15
	cWhere += " AND DUX_TABFRE = '" + mv_par13 + "' "
Else
	cWhere += " AND DUX_TABFRE BETWEEN '" + mv_par13 + "' AND '" + mv_par15 + "' "
EndIf
If mv_par14 == mv_par16
	cWhere += " AND DUX_TIPTAB ='" + mv_par14 + "' "
Else
	cWhere += " AND DUX_TIPTAB BETWEEN '" + mv_par14 + "' AND '" + mv_par16 + "' "
EndIf
cWhere += '%'

cQuery1 := '%'
If mv_par01 == mv_par02
	cQuery1 += " AND DUY_FILDES = '" + mv_par01 + "' "
Else
	cQuery1 += " AND DUY_FILDES BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
EndIf
cQuery1 += '%'

cQuery2 := '%'
If mv_par01 == mv_par02
	cQuery2 += " AND DW3_FILNEG = '" + mv_par01 + "' "
Else
	cQuery2 += " AND DW3_FILNEG BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
EndIf
cQuery2 += '%'

BeginSql Alias cAliasQry

	SELECT DISTINCT 
	    AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,DUY_FILIAL,
	    A1_VEND,DUX_TABFRE,DUX_TIPTAB,DUX_SERVIC,DUX_FATCUB,DUY_DESCRI,DUY_EST,A3_NREDUZ, DUY_FILDES
	  FROM %Table:AAM% AAM
	  JOIN %Table:DUX% DUX
	    ON  DUX_FILIAL = %xFilial:DUX%
	    AND DUX_NCONTR = AAM_CONTRT
	    AND DUX.D_E_L_E_T_ = ' '
	  JOIN %Table:SA1% SA1
	    ON  A1_FILIAL = %xFilial:SA1%
	    AND A1_COD    = AAM_CODCLI
	    AND A1_LOJA   = AAM_LOJA
	    AND SA1.D_E_L_E_T_ = ' ' 
	  JOIN %Table:SA3% SA3
	    ON A3_FILIAL  = %xFilial:SA3%
	    AND A3_COD    = A1_VEND
	    AND SA3.D_E_L_E_T_ = ' ' 
	  JOIN %Table:DC5% DC5
	    ON  DC5_FILIAL = %xFilial:DC5%
	    AND DC5_SERVIC = DUX_SERVIC 
	    AND DC5.D_E_L_E_T_ = ' ' 
	  JOIN %Table:DUY% DUY
	    ON DUY_FILIAL = %xFilial:DUY%
	    AND DUY_GRPVEN = A1_CDRDES 
	    AND DUY.D_E_L_E_T_ = ' ' 
		%Exp:cQuery1%
	  WHERE AAM_FILIAL = %xFilial:AAM%
	    AND AAM_FIMVIG = ' ' 
	    AND EXISTS(
	            SELECT 'X' 
	               FROM %Table:DVC% DVC 
	               WHERE DVC_FILIAL = %xFilial:DVC%
	                 AND DVC_CODCLI = AAM_CODCLI 
	                 AND DVC_LOJCLI = AAM_LOJA 
	                 AND DVC_TABFRE = DUX_TABFRE 
	                 AND DVC_TIPTAB = DUX.DUX_TIPTAB 
	                 AND ( DVC_SERVIC = DUX_SERVIC 
	                    OR DVC_SERVIC = ' ' ) 
	                 AND DVC.D_E_L_E_T_ = ' ')
	    AND AAM.D_E_L_E_T_ = ' ' 
	    AND NOT EXISTS ( 
	            SELECT '1' 
	                FROM %Table:DW3% DW3
	                WHERE DW3_FILIAL = %xFilial:DW3%
	                  AND DW3_CODCLI = A1_COD
	                  AND DW3_LOJCLI = A1_LOJA
	                  AND ( DW3_TIPTRA = DC5_TIPTRA
	                     OR DW3_TIPTRA = '4' )
	                  AND D_E_L_E_T_ = ' ' )
		%Exp:cWhere%
	UNION ALL
	SELECT DISTINCT 
	    AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,DUY_FILIAL,
	    A1_VEND,DUX_TABFRE,DUX_TIPTAB,DUX_SERVIC,DUX_FATCUB,DUY_DESCRI,DUY_EST,A3_NREDUZ, DW3_FILNEG DUY_FILDES
	  FROM %Table:AAM% AAM
	  JOIN %Table:DUX% DUX
	    ON  DUX_FILIAL = %xFilial:DUX%
	    AND DUX_NCONTR = AAM_CONTRT
	    AND DUX.D_E_L_E_T_ = ' '
	  JOIN %Table:SA1% SA1
	    ON  A1_FILIAL = %xFilial:SA1%
	    AND A1_COD    = AAM_CODCLI
	    AND A1_LOJA   = AAM_LOJA
	    AND SA1.D_E_L_E_T_ = ' ' 
	  JOIN %Table:SA3% SA3
	    ON A3_FILIAL  = %xFilial:SA3%
	    AND A3_COD    = A1_VEND
	    AND SA3.D_E_L_E_T_ = ' ' 
	  JOIN %Table:DC5% DC5
	    ON  DC5_FILIAL = %xFilial:DC5%
	    AND DC5_SERVIC = DUX_SERVIC 
	    AND DC5.D_E_L_E_T_ = ' ' 
	  JOIN %Table:DUY% DUY
	    ON DUY_FILIAL = %xFilial:DUY%
	    AND DUY_GRPVEN = A1_CDRDES 
	    AND DUY.D_E_L_E_T_ = ' ' 
  	  JOIN %Table:DW3% DW3
	    ON  DW3_FILIAL = %xFilial:DW3%
	    AND DW3_CODCLI = A1_COD
	    AND DW3_LOJCLI = A1_LOJA
	    AND DW3_VEND   = A3_COD
	    AND ( DW3_TIPTRA = DC5_TIPTRA
	       OR DW3_TIPTRA = '4' )
	    AND DW3.D_E_L_E_T_ = ' '
		%Exp:cQuery2%
	  WHERE AAM_FILIAL = %xFilial:AAM%
	    AND AAM_FIMVIG = ' ' 
	    AND EXISTS(
	            SELECT 'X' 
	               FROM %Table:DVC% DVC 
	               WHERE DVC_FILIAL = %xFilial:DVC%
	                 AND DVC_CODCLI = AAM_CODCLI 
	                 AND DVC_LOJCLI = AAM_LOJA 
	                 AND DVC_TABFRE = DUX_TABFRE 
	                 AND DVC_TIPTAB = DUX.DUX_TIPTAB 
	                 AND ( DVC_SERVIC = DUX_SERVIC 
	                    OR DVC_SERVIC = ' ' ) 
	                 AND DVC.D_E_L_E_T_ = ' ')
	    AND AAM.D_E_L_E_T_ = ' ' 
		%Exp:cWhere%
		ORDER BY DUY_FILIAL,DUY_FILDES,DUX_TABFRE,DUX_TIPTAB,A1_NREDUZ
EndSql 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
If !Empty(mv_par17)
	Begin Report Query oReport:Section(1):Section(1):Section(1):Section(1)

	//-- Componentes a serem impressos
	cComp := mv_par17
	cWhere := "% AND DVE_CODPAS IN ("
	While !Empty(SubStr(cComp,1,At(",",cComp)-1))
		cWhere += "'" + SubStr(cComp,1,At(",",cComp)-1) + "',"
		cComp := SubStr(cComp,At(",",cComp)+1)
	EndDo
	cWhere += "'" + cComp + "') %"

	BeginSql Alias cAliasQry2
		SELECT DVE_CODPAS, MAX(DT3_DESCRI) DT3_DESCRI, MAX(DT3_CALPES) DT3_CALPES, MIN(COBRADO) COBRADO
		    FROM (
		    SELECT DVE_CODPAS, DT3_DESCRI, DT3_CALPES, '2' COBRADO
		      FROM %table:DVE% DVE
		      JOIN %table:DT3% DT3
		        ON DT3_FILIAL  = %xFilial:DT3%
		        AND DT3_CODPAS = DVE_CODPAS
		        AND DT3.%NotDel%
		      WHERE DVE_FILIAL = %xFilial:DVE%
		        AND DVE_TABFRE = %report_param:(cAliasQry)->DUX_TABFRE%
		        AND DVE_TIPTAB = %report_param:(cAliasQry)->DUX_TIPTAB%
		        AND DVE.%NotDel%
 				  %Exp:cWhere%
		    UNION ALL
		    SELECT DVE_CODPAS, DT3_DESCRI, DT9_CALPES, '1' COBRADO
		      FROM %table:DVE% DVE
		      JOIN %table:DT3% DT3
		        ON DT3_FILIAL  = %xFilial:DT3%
		        AND DT3_CODPAS = DVE_CODPAS
		        AND DT3.%NotDel%
		      LEFT JOIN %table:DT9% DT9
		        ON DT9_FILIAL  = %xFilial:DT9%
		        AND DT9_NCONTR = %report_param:(cAliasQry)->AAM_CONTRT%
		        AND DT9_SERVIC = %report_param:(cAliasQry)->DUX_SERVIC%
		        AND DT9_CODPAS = DVE_CODPAS
		        AND DT9.%NotDel%
		      WHERE DVE_FILIAL = %xFilial:DVE%
		        AND DVE_TABFRE = %report_param:(cAliasQry)->DUX_TABFRE%
		        AND DVE_TIPTAB = %report_param:(cAliasQry)->DUX_TIPTAB%
		        AND DVE.%NotDel%
				  %Exp:cWhere%
		        AND EXISTS( 
		            SELECT '1' 
	 			        FROM %table:DVC% DVC
					     JOIN %table:DVD% DVD
		                ON DVD_FILIAL = %xFilial:DVD%
		                AND DVD_TABFRE = DVC_TABFRE
		                AND DVD_TIPTAB = DVC_TIPTAB
		                AND DVD_CODCLI = DVC_CODCLI
		                AND DVD_LOJCLI = DVC_LOJCLI
		                AND DVD_CDRORI = DVC_CDRORI
		                AND DVD_CDRDES = DVC_CDRDES
		                AND DVD_SEQTAB = DVC_SEQTAB
		                AND DVD_SERVIC = DVC_SERVIC
		                AND DVD_CODPRO = DVC_CODPRO
		                AND DVD_SEQTAB = DVC_SEQTAB
		                AND DVD_CODPAS = DVE.DVE_CODPAS
		                AND DVD.%NotDel%
		              WHERE DVC_FILIAL = %xFilial:DVC%
		                AND DVC_CODCLI = %report_param:(cAliasQry)->AAM_CODCLI%
		                AND DVC_LOJCLI = %report_param:(cAliasQry)->AAM_LOJA%
					       AND DVC_TABFRE = %report_param:(cAliasQry)->DUX_TABFRE%
					       AND DVC_TIPTAB = %report_param:(cAliasQry)->DUX_TIPTAB%
		                AND ( DVC_SERVIC = %report_param:(cAliasQry)->DUX_SERVIC% OR DVC_SERVIC = ' ' )
		                AND DVC.%NotDel%
		                AND DVC_SEQTAB = (
		                        SELECT Max(DVC_SEQTAB)
		                          FROM %Table:DVC% DVC2
		                          WHERE DVC_FILIAL = %xFilial:DVC%
		                            AND DVC_TABFRE = %report_param:(cAliasQry)->DUX_TABFRE%
		                            AND DVC_TIPTAB = %report_param:(cAliasQry)->DUX_TIPTAB%
		                            AND DVC_CODCLI = %report_param:(cAliasQry)->AAM_CODCLI%
		                            AND DVC_LOJCLI = %report_param:(cAliasQry)->AAM_LOJA%
		                            AND ( DVC_SERVIC = %report_param:(cAliasQry)->DUX_SERVIC% OR DVC_SERVIC = ' ' )
		                            AND %NotDel%) ) ) QUERY
		GROUP BY DVE_CODPAS
	EndSql
	
	End Report Query oReport:Section(1):Section(1):Section(1):Section(1)
EndIf

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(AAM->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentQuery()

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilNeg := (cAliasQry)->DUY_FILDES
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DUY_FILDES == cFilNeg
			cTabFre := (cAliasQry)->DUX_TABFRE
			cTipTab := (cAliasQry)->DUX_TIPTAB
			oReport:Section(1):Section(1):Init()
			oReport:Section(1):Section(1):PrintLine()
			While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DUY_FILDES == cFilNeg .And. ;
															(cAliasQry)->DUX_TABFRE + (cAliasQry)->DUX_TIPTAB == cTabFre + cTipTab
				oReport:Section(1):Section(1):Section(1):Init()
				oReport:Section(1):Section(1):Section(1):PrintLine()
				lFinish := .F.
				oReport:Section(1):Section(1):Section(1):Section(1):ExecSQL()
				While !(cAliasQry2)->(Eof())
					lFinish := .T.
					oReport:Section(1):Section(1):Section(1):Section(1):Init()
					oReport:Section(1):Section(1):Section(1):Section(1):PrintLine()
					dbSelectArea(cAliasQry2)
					dbSkip()
				EndDo
				If lFinish
					oReport:Section(1):Section(1):Section(1):Finish()
				EndIf
				oReport:Section(1):Section(1):Section(1):Section(1):Finish()
				dbSelectArea(cAliasQry)
				dbSkip()
			EndDo
			If !lFinish
				oReport:Section(1):Section(1):Section(1):Finish()
			EndIf
			oReport:Section(1):Section(1):Finish()			
		EndDo
		oReport:IncMeter()
		oReport:Section(1):Finish()
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR480R3 ³ Autor ³Wellington A Dos Santos³ Data ³31/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de clientes com ajustes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tmsr480R3()

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o SetPrint () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1    := ""
Local cDesc2    := ""
Local cDesc3    := ""
Local cTamanho
Local wnrel		 := "TMSR480"
Local cString	 :="AAM"

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o Cabec () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRelatorio := ""
Local cTitulo    := ""
Local aPergs
Local aHlpPor1   := {"Favor executar antes o programa ","compatibilizador de versão U_UPDTMS11"}
Local aHlpIng1   := {"Please execute before the program ","version compatibilizer U_UPDTMS11"}
Local aHlpEsp1   := {"Por favor, ejecutar antes el prog. ","compatibiz. de version  U_UPDTMS11"}

//Ajuste de Novos Helps
PutHelp("PTMSR48001",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas para impressao do cabe‡alho e rodap‚ ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Li     := 80
Private M_Pag  := 1
Private tamanho:="G"
Private cPerg  :="TMR480"
Private cMain  := GetNextAlias()
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas pela fun‡„o SetDefault () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0001, 1,STR0002, 1, 2, 1, "",1 } //"Zebrado"###"Administração"
Private nLastKey := 0

cDesc1     := STR0003
cDesc2     := ""
cDesc3     := ""
cPerg      := "TMR480"  // Nome do grupo de perguntas
cRelatorio := "TMSR480" // Nome do relat¢rio em disco
cTitulo    := STR0004
Tamanho    := "G"
If !(FindFunction("ALIASINDIC") .And. AliasIndic("DW3"))
	Help(' ', 1, 'TMSR48001') //"Favor executar antes o programa compatibilizador de versão U_UPDTMS11"
	Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			           ³
//| mv_par01       //Filial de negociacao de 
//| mv_par02       //Filial de negociacao ate
//³ mv_par03       // Contrato (Sem reajuste / com reajuste / ambos)       ³
//³ mv_par04	   // Tipo de frete (cif/fob)			           ³
//³ mv_par05       // Tipo de transporte de                                ³
//³ mv_par06       // Tipo de transporte ate		                   ³
//³ mv_par07       // servico de                            		   ³
//| mv_par08       // servido ate      					   |
//³ mv_par09       // cliente de                          		   ³ 
//³ mv_par10       // loja    de                           		   ³
//³ mv_par11       // cliente ate                        	           ³
//³ mv_par12       // loja    ate                        	           ³
//³ mv_par13       // tabela de frete de                   	           ³
//³ mv_par14       // tipo da tabela de frete de          		   ³
//³ mv_par15       // tabela de frete ate                 	           ³
//³ mv_par16       // tipo da tabela de frete ate         		   ³
//³ mv_par17       // Componentes configurados para serem impressos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPergs := {}
Aadd(aPergs,{"Filial Neg. De ?"					,"De Sucurs. Neg."				,"From neg.branch ?"				,"mv_ch1","C",TamSx3("DUX_FILIAL")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0","033"})
Aadd(aPergs,{"Filial Neg. Até ?"					,"A Sucurs. Neg."					,"To neg. branch ?"				,"mv_ch2","C",TamSx3("DUX_FILIAL")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0","033"})
Aadd(aPergs,{"Contrato ?"							,"Contrato"							,"Contract ?"						,"mv_ch3","N",1,0,1,"C","","mv_par03","Sem reajuste","Sin reajuste","No readjust.","","","Com reajuste","Con reajuste","With readj.","","","Ambos","Ambos","Both"})
Aadd(aPergs,{"Tipo de frete ?"					,"Tipo de flete"					,"Freight type ?"					,"mv_ch4","N",1,0,1,"C","","mv_par04","CIF","CIF","CIF","","","FOB","FOB","FOB","","","Todos","Todos","All"})
Aadd(aPergs,{"Tipo de transporte de ?"			,"De Tipo de transporte"		,"From transp. type ?"			,"mv_ch5","C",TamSx3("DTC_TIPTRA")[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","DLG"})
Aadd(aPergs,{"Tipo de transporte até ?"		,"A Tipo de transporte"			,"To transp. type to ?"			,"mv_ch6","C",TamSx3("DTC_TIPTRA")[1],0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","DLG"})
Aadd(aPergs,{"Serviço de ?"						,"De Servic."						,"From service ?"					,"mv_ch7","C",TamSx3("DUX_SERVIC")[1],0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","DC5"})
Aadd(aPergs,{"Serviço até ?"						,"A Servicio"						,"To service ?"					,"mv_ch8","C",TamSx3("DUX_SERVIC")[1],0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","DC5"})
Aadd(aPergs,{"Cliente de ?"						,"De Cliente"						,"From client ?"					,"mv_ch9","C",TamSx3("DT6_CLIDEV")[1],0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPergs,{"Loja de ?"							,"De Tda."							,"From unit ?"						,"mv_cha","C",TamSx3("DT6_LOJDEV")[1],0,0,"G","","mv_par10"})
Aadd(aPergs,{"Cliente até ?"						,"A Cliente"						,"To client ?"						,"mv_chb","C",TamSx3("DT6_CLIDEV")[1],0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPergs,{"Loja até ?"							,"A Tda."							,"To unit ?"						,"mv_chc","C",TamSx3("DT6_LOJDEV")[1],0,0,"G","","mv_par12"})
Aadd(aPergs,{"Tabela de frete de ?"				,"De Tabla de flete"				,"From freight table ?"			,"mv_chd","C",TamSx3("DT0_TABFRE")[1],0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","DTL"})
Aadd(aPergs,{"Tipo de tabela de frete de ?"	,"De Tipo de tabla de flete"	,"From freight table type ?"	,"mv_che","C",TamSx3("DT0_TIPTAB")[1],0,0,"G","","mv_par14"})
Aadd(aPergs,{"Tabela de frete até ?"			,"A Tabla de flete"				,"To freight table ?"			,"mv_chf","C",TamSx3("DT0_TABFRE")[1],0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","DTL"})
Aadd(aPergs,{"Tipo da tabela de frete até ?"	,"A Tipo de tabla de flete"	,"To freight table type ?"		,"mv_chg","C",TamSx3("DT0_TIPTAB")[1],0,0,"G","","mv_par16"})
Aadd(aPergs,{"Componentes ?"						,"Componentes"						,"Components ?"					,"mv_chh","C",26,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","DT1"})
PutSXB()
AjustaSx1( cPerg, aPergs)
Pergunte ( cPerg, .F. )

wnrel:=SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho,,.F.)

If nLastKey != 27
	SetDefault ( aReturn, cString )
	RptStatus({|lEnd| Tmr480Imp(@lEnd,wnRel,cString,cTitulo,Tamanho,cRelatorio)},cTitulo)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Imp ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tmr480Imp(lEnd,wnRel,cString,cTitulo,cTamanho,cRelatorio)

Local cAliasDVE  := GetNextAlias()
Local cAliasCob  := GetNextAlias()
Local cQuery,cWhere,cOrder,cExist
Local cTabFre    := ""
Local cTiptab    := ""
Local cFilNeg    := ""
Local nSeek      := 0
Local aCompTab   := {}
Local cCabec1    := ""
Local cCabec2    := ""
Local nMax       := 7//numero maximo de compontes que podem ser impressos no relatorio
Local nTotalCif  := 0
Local nTotalFob  := 0
Local nTabCif    := 0
Local nTabFob    := 0
Local nFilCif    := 0
Local nFilFob    := 0
Local nCountMax  := 0
Local aAreaSM0   := SM0->( GetArea() )
Local nMaxLin    := 60
Local cCliente   := ''

Private cPictCGC := PesqPict("DA4","DA4_CGC")  

cWhere := " WHERE " 
cWhere += " A1_FILIAL  ='"+ xFilial("SA1") +"' AND"
cWhere += " A3_FILIAL  ='"+ xFilial("SA3") +"' AND"
cWhere += " AAM_FILIAL ='"+ xFilial("AAM") +"' AND "
cWhere += " DUY_FILIAL ='"+ xFilial("DUY") +"' AND "
cWhere += " DUX_FILIAL ='"+ xFilial("DUX") +"' AND "
cWhere += " DC5_FILIAL ='"+ xFilial("DC5") +"' AND "
cWhere += " AAM_CODCLI =A1_COD AND "
cWhere += " AAM_LOJA   =A1_LOJA AND "
cWhere += " AAM_CONTRT =DUX_NCONTR AND "
If mv_par03 <> 3
	cWhere += " AAM_REAAUT ='" + AllTrim( Str(mv_par03) )+ "' AND "
EndIf
If mv_par04 <> 3
	cWhere += " AAM_TIPFRE ='" + AllTrim( Str(mv_par04) )+ "' AND "
EndIf
If mv_par05 == mv_par06
	cWhere += " DC5_TIPTRA = '" + mv_par05 + "' AND "
Else
	cWhere += " DC5_TIPTRA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
EndIf
cWhere += " DC5_SERVIC = DUX_SERVIC AND "
If mv_par07 == mv_par08
	cWhere += " DUX_SERVIC = '" + mv_par07 + "' AND "
	cWhere += " DC5_SERVIC = '" + mv_par07 + "' AND "
Else
	cWhere += " DUX_SERVIC BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
	cWhere += " DC5_SERVIC BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
EndIf
If mv_par09 == mv_par11
	cWhere += " AAM_CODCLI ='" + mv_par09 + "' AND "
Else
	cWhere += " AAM_CODCLI BETWEEN '" + mv_par09 + "' AND '" + mv_par11 + "' AND "
EndIf
If mv_par10 == mv_par12
	cWhere += " AAM_LOJA ='" + mv_par10 + "' AND "
Else
	cWhere += " AAM_LOJA BETWEEN '" + mv_par10 + "' AND '" + mv_par12 + "' AND "
EndIf
If mv_par13 == mv_par15
	cWhere += " DUX_TABFRE = '" + mv_par13 + "' AND "
Else
	cWhere += " DUX_TABFRE BETWEEN '" + mv_par13 + "' AND '" + mv_par15 + "' AND "
EndIf
If mv_par14 == mv_par16
	cWhere += " DUX_TIPTAB ='" + mv_par14 + "' AND "
Else
	cWhere += " DUX_TIPTAB BETWEEN '" + mv_par14 + "' AND '" + mv_par16 + "' AND "
EndIf
cWhere += " AAM_FIMVIG ='       ' AND "
cWhere += " EXISTS(SELECT 'X' FROM " + RetSqlName("DVC") + " DVC WHERE DVC.DVC_FILIAL = '"+xFilial("DVC")+ "' AND  "
cWhere += " DUY_GRPVEN     = A1_CDRDES AND "
cWhere += " DVC.DVC_CODCLI = AAM.AAM_CODCLI AND "
cWhere += " DVC.DVC_LOJCLI = AAM.AAM_LOJA AND  "
cWhere += " DVC.DVC_TABFRE = DUX_TABFRE AND "
cWhere += " DVC.DVC_TIPTAB = DUX.DUX_TIPTAB AND "
cWhere += " ( DVC.DVC_SERVIC = DUX_SERVIC OR "
cWhere += " DVC.DVC_SERVIC = '" + Space(Len(DVC->DVC_SERVIC)) + "' ) AND " 
cWhere += " DVC.D_E_L_E_T_ =' ') AND "
cWhere += " SA1.D_E_L_E_T_ = ' ' AND "
cWhere += " AAM.D_E_L_E_T_ = ' ' AND "
cWhere += " SA3.D_E_L_E_T_ = ' ' AND "
cWhere += " DUY.D_E_L_E_T_ = ' ' AND "
cWhere += " DUX.D_E_L_E_T_ = ' ' "

cExist := " EXISTS(SELECT '1' FROM " + RetSqlName("DW3") + " DW3 "
cExist += " WHERE "
cExist += " DW3_FILIAL = '" + xFilial("DW3") + "' "
cExist += " AND DW3_CODCLI = A1_COD "
cExist += " AND DW3_LOJCLI = A1_LOJA"
cExist += " AND ( DW3_TIPTRA = DC5_TIPTRA "
cExist += " OR DW3_TIPTRA = '4' ) "
cExist += " AND D_E_L_E_T_ = ' ' ) "
cOrder := " ORDER BY DUY_FILDES,DUX_TABFRE,DUX_TIPTAB,A1_NREDUZ "

cQuery := " SELECT DISTINCT AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,"
cQuery += "A1_VEND,DUX_TABFRE,DUX_TIPTAB,DUX_SERVIC,DUX_FATCUB,DUY_DESCRI,DUY_EST,A3_NREDUZ, DUY_FILDES  "
cQuery += " FROM " + RetSqlName("AAM") + " AAM,"+ RetSqlName("DUX") + " DUX, " + RetSqlName("SA3") + " SA3, ";
+ RetSqlName("SA1") + " SA1," + RetSqlName("DC5") + " DC5, " + RetSqlName("DUY") + " DUY "
cQuery += cWhere
cQuery += " AND A3_COD     = A1_VEND "
cQuery += " AND NOT "
cQuery += cExist
If mv_par01 == mv_par02
	cQuery += " AND DUY_FILDES = '" + mv_par01 + "' "
Else
	cQuery += " AND DUY_FILDES BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
EndIf
cQuery += " UNION ALL "
cQuery += " SELECT DISTINCT AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,"
cQuery += "A1_VEND,DUX_TABFRE,DUX_TIPTAB,DUX_SERVIC,DUX_FATCUB,DUY_DESCRI,DUY_EST,A3_NREDUZ, DW3_FILNEG DUY_FILDES"
cQuery += " FROM " + RetSqlName("AAM") + " AAM,"+ RetSqlName("DUX") + " DUX, " + RetSqlName("SA3") + " SA3, ";
+ RetSqlName("SA1") + " SA1," + RetSqlName("DC5") + " DC5, " + RetSqlName("DUY") + " DUY ," + RetSqlName("DW3") + " DW3 " 
cQuery += cWhere
cQuery += " AND DW3_CODCLI = A1_COD "
cQuery += " AND DW3_LOJCLI = A1_LOJA "
cQuery += " AND DW3_VEND   = A3_COD "
cQuery += " AND ( DW3_TIPTRA = DC5_TIPTRA "
cQuery += " OR DW3_TIPTRA = '4' ) "
cQuery += " AND DW3.D_E_L_E_T_ = ' ' "
If mv_par01 == mv_par02
	cQuery += " AND DW3_FILNEG = '" + mv_par01 + "' "
Else
	cQuery += " AND DW3_FILNEG BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
EndIf
cQuery += cOrder
cQuery := ChangeQuery(cQuery)
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cMain,.T.,.T.)
TcSetField(cMain,"AAM_INIVIG","D",8,0)

Do While (cMain)->(!Eof() ) .And. !lEnd
	cFilNeg := (cMain)->( DUY_FILDES )
	nFilCif := 0
	nFilFob := 0
	Do While (cMain)->(!Eof() ) .And. (cMain)->( DUY_FILDES ) == cFilNeg .And. !lEnd
		cTabFre := (cMain)->DUX_TABFRE
		cTipTab := (cMain)->DUX_TIPTAB  
		//Query para buscar compontes da tabela de frete
		cQuery := " SELECT DVE_CODPAS,DT3_DESCRI,DT3_CALPES FROM " + RetSqlName("DVE") + " DVE, " + RetSqlName("DT3") + " DT3 "
		cQuery += " WHERE DVE_FILIAL = '" + xFilial("DVE") + "'  "
		cQuery += " AND DVE_TABFRE = '" + cTabFre + "'  "
		cQuery += " AND DVE_TIPTAB = '" + cTipTab + "' "
		cQuery += " AND DVE.D_E_L_E_T_ = ' ' " 
		cQuery += " AND DT3_FILIAL = '" + xFilial("DT3") + "'  "
		cQuery += " AND DT3_CODPAS = DVE_CODPAS "
		cQuery += " AND DT3.D_E_L_E_T_ = ' ' " 
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDVE,.T.,.T.)
		 //                                    1                       2                    3                           4                                5         
		//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }
		aCompTab := {}
		nCountMax:= 0
		Do While (cAliasDVE)->( !Eof() )
			AAdd( aCompTab , { (cAliasDVE)->DVE_CODPAS , .F. , AllTrim( (cAliasDVE)->DT3_DESCRI ), ;
			(cAliasDVE)->DT3_CALPES , (cAliasDVE)->DVE_CODPAS $ mv_par17 } ) //futuro campo a ser implementado} )
			(cAliasDVE)->( DbSkip() )
			If Val( (cAliasDVE)->DT3_CALPES ) > 0
				nCountMax++
			EndIF
		EndDo	
		If nCountMax > 5//quantidade maxima de componentes com peso para imprimir
			nMax := 6
		ElseIf nCountMax < 5
			nMax := 10
		EndIf
		(cAliasDVE)->( DbCloseArea() )
		aSort( aCompTab,,,{|x,y| x[1] < y[1]})
		nTabCif := 0
		nTabFob := 0
		If li >= nMaxLin
			SM0->(MsSeek(SM0->M0_CODIGO + (cMain)->DUY_FILDES ))
			cCabec1 := STR0006 + Space(2) + (cMain)->DUY_FILDES + Space(2) + SM0->M0_FILIAL
			cabec(cTitulo,cCabec1,cCabec2,cRelatorio,cTamanho,18)
		EndIf
		Tmr480Cab(aCompTab,nMax)//imprimi cabecalho do relatorio
		Do While (cMain)->(!Eof() ) .And. (cMain)->( DUX_TABFRE + DUX_TIPTAB) == cTabFre + cTipTab .And. (cMain)->( DUY_FILDES ) == cFilNeg .And. !lEnd
			If li >= nMaxLin
				SM0->(MsSeek(SM0->M0_CODIGO + (cMain)->DUY_FILDES ))
				cCabec1 := STR0006 + Space(2) + (cMain)->DUY_FILDES + Space(2) + SM0->M0_FILIAL
				cabec(cTitulo,cCabec1,cCabec2,cRelatorio,cTamanho,18)
				Tmr480Cab(aCompTab,nMax)//imprimi cabecalho do relatorio
			EndIf
          //query que verifica quais componentes sao cobrados para o cliente
			cQuery := " SELECT DVE_CODPAS,DT3_CALPES,DT9_CALPES FROM " + RetSqlName("DT3") + " DT3, ";
			+ RetSqlName("DVE") + " DVE "
			cQuery += " LEFT JOIN " + RetSqlName("DT9") + " DT9 "
			cQuery += " ON DT9_FILIAL  = '" + xFilial("DT9") + "' "
			cQuery += " AND DT9_NCONTR = '" + (cMain)->AAM_CONTRT + "' "
			cQuery += " AND DT9_SERVIC = '" + (cMain)->DUX_SERVIC + "' "
			cQuery += " AND DT9_CODPAS = DVE_CODPAS "
			cQuery += " AND DT9.D_E_L_E_T_ = ' ' "
			cQuery += " WHERE DVE_FILIAL = '"+xFilial("DVE")+"'  "
			cQuery += " AND DVE_TABFRE = '" + cTabfre + "' "
			cQuery += " AND DVE_TIPTAB = '" + cTipTab + "' "
			cQuery += " AND DVE.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT3_FILIAL     = '" + xFilial("DT3") + "'  "
			cQuery += " AND DT3_CODPAS     = DVE_CODPAS "
			cQuery += " AND DT3.D_E_L_E_T_ = ' ' " 
			cQuery += " AND EXISTS( SELECT '1' FROM " + RetSqlName("DVC") + " DVC, " + RetSqlName("DVD") + " DVD  "
			cQuery += " WHERE DVC_FILIAL = '"+xFilial("DVC")+"' "
			cQuery += " AND DVD_FILIAL = '"+xFilial("DVD")+"' "
			cQuery += " AND DVC_TABFRE = DVD_TABFRE "
			cQuery += " AND DVC_TIPTAB = DVC_TIPTAB "
			cQuery += " AND DVC_CODCLI = DVD_CODCLI "
			cQuery += " AND DVC_LOJCLI = DVD_LOJCLI "
			cQuery += " AND DVC_CDRORI = DVD_CDRORI "
			cQuery += " AND DVC_CDRDES = DVD_CDRDES "
			cQuery += " AND DVC_SEQTAB = DVD_SEQTAB "
			cQuery += " AND DVC_SERVIC = DVD_SERVIC "
			cQuery += " AND DVC_CODPRO = DVD_CODPRO "
			cQuery += " AND DVC_SEQTAB = DVD_SEQTAB "
			cQuery += " AND DVC.D_E_L_E_T_ = ' ' "
			cQuery += " AND DVD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DVD_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVD_LOJCLI = '" + (cMain)->AAM_LOJA +"'  "
			cQuery += " AND DVD_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVD_TIPTAB = '" + cTipTab + "'  "
			cQuery += " AND DVD_CODPAS = DVE_CODPAS "
  			cQuery += " AND ( DVD.DVD_SERVIC = '" + (cMain)->DUX_SERVIC + "' OR DVD.DVD_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND DVC_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVC_LOJCLI = '" + (cMain)->AAM_LOJA +"'  "
			cQuery += " AND DVC_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVC_TIPTAB = '" + cTipTab + "'  "
  			cQuery += " AND ( DVC.DVC_SERVIC = '" + (cMain)->DUX_SERVIC + "' OR DVC.DVC_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND DVC_SEQTAB = (SELECT Max(DVC_SEQTAB)  "
			cQuery += " FROM " + RetSqlName("DVC") + " DVC2  "
			cQuery += " WHERE DVC_FILIAL = '"+xFilial("DVC")+"'  "
			cQuery += " AND DVC_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVC_TIPTAB = '" + cTipTab + "'  "
			cQuery += " AND DVC_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVC_LOJCLI = '" + (cMain)->AAM_LOJA	 +"'  "
  			cQuery += " AND ( DVC.DVC_SERVIC = '" + (cMain)->DUX_SERVIC + "' OR DVC.DVC_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND D_E_L_E_T_ = ' ') ) "
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery) ),cAliasCob,.T.,.T.)
		
			Do While (cAliasCob)->( !Eof() )
				nSeek := Ascan(aCompTab, { |x| (cAliasCob)->DVE_CODPAS == Alltrim(x[1]) })
				If nSeek > 0
					aCompTab[nSeek,2] := .T.
					aCompTab[nSeek,4] := If( !Empty(DT9_CALPES),DT9_CALPES,DT3_CALPES)
				EndIf
				(cAliasCob)->( DbSkip() )
			EndDo
			(cAliasCob)->(DbCloseArea() )
	
			Tmr480Ite(aCompTab,nMax)//imprimi os itens do relatorio
			If cCliente <> (cMain)->( AAM_CODCLI + AAM_LOJA )
				If (cMain)->AAM_TIPFRE == "1"
					nTotalCif += 1
					nTabCif   += 1
					nFilCif   += 1
				ElseIf (cMain)->AAM_TIPFRE == "2"
					nTotalFob += 1
					nTabFob   += 1
					nFilFob   += 1
				Else
					nTotalFob += 1
					nTabFob   += 1
					nFilFob   += 1
					nTotalCif += 1
					nTabCif   += 1
					nFilCif   += 1
				EndIf
				cCliente := (cMain)->( AAM_CODCLI + AAM_LOJA )
			EndIf
			(cMain)->( DbSkip() )
		EndDo
	
		If ( nTabCif > 0 .Or. nTabFob > 0 ) .And. !lEnd 
			li ++
			@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			@li++,1 psay STR0007 + AllTrim( Str(nTabCif) ) + Space(9 - Len(AllTrim( Str(nTabCif) ) ) ) + STR0008 + AllTrim( Str(nTabFob) )
			@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			If li >= 57
				li := 80
			EndIf
		EndIf
	EndDo

	If ( nFilCif > 0 .Or. nFilFob > 0 ) .And. !lEnd 
		li ++
		@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		@li++,1 psay STR0009 + AllTrim( Str(nFilCif) ) + Space(9 -Len(AllTrim( Str(nFilCif) ) ) ) + STR0008 + AllTrim( Str(nFilFob) )
		@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	EndIf
	If (cMain)->( !Eof() ) .And. !lEnd
		li      := 80
	EndIf
EndDo

If ( nTotalCif > 0 .Or. nTotalFob > 0 ) .And. !lEnd 
	li ++
	@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	@li++,1 psay STR0010 + AllTrim( Str(nTotalCif) ) + Space( 9- Len(AllTrim( Str(nTotalCif) ) ) ) + STR0008 + AllTrim( Str(nTotalFob) )
	@li++,0 psay __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
EndIf

Set Device To Screen

Set Filter to

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif

(cMain)->( DbCloseArea() )

MS_FLUSH()

RestArea(aAreaSM0)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Leg ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Leg(aCompTab)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ aCompTab - Array com os componentes de frete               ³±±
±±³           ³ nMax     - Tamanho das colunas do relatorio                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tmr480Leg(aCompTab,nMax)

Local nConComp := 0
Local cLegend  := ''
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5] .And. nMax >= nConComp
		cLegend +=  AllTrim( aCompTab[nConComp,1] ) + "=" + AllTrim( aCompTab[nConComp,3] ) + Space(4)
	EndIf
Next nConComp

Return cLegend

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Cab ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Cab()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tmr480Cab(aCompTab,nMax)

Local nConComp := 0
Local nColComp := 158
Local nConCol  := nColComp
Local cDesTab  := Left( Posicione( "SX5", 1,xFilial()+"M5"+(cMain)->DUX_TIPTAB, "X5_DESCRI") , 15 )
Local cLegend  := Tmr480Leg(aCompTab,nMax)
Local cString0 := Space(3) + STR0011 + (cMain)->DUX_TABFRE + "/" + (cMain)->DUX_TIPTAB + Space(3) + cDesTab + Space(3) + STR0005 + cLegend
Local cString1 := STR0012
Local cString3 := STR0013 
Local cString4 := "+------------------------------------------------+---+-------------------------------------+--------------------+---------------------------------------------|"

@li,0 psay cString0
li ++
@li,0 psay cString1
nConCol  := nColComp
//                                    1                       2                    3                           4                                5         
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }ponente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5]  .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2"//1= peso real 2=cubado
			@li,nConCol psay Replicate('-',4) + aCompTab[nConComp,1] + Replicate('-',3) + "|"
			nConCol += 10
	   Else
			@li,nConCol psay Replicate('-',1) + aCompTab[nConComp,1] + Replicate('-',1) + "|"
			nConCol += 5
		EndIf
	EndIf
Next nConComp
nConCol := nColComp
li ++
@li,0 psay cString3
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5]  .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2"//1= peso real 2=cubado
			@li,nConCol psay STR0014
			nConCol += 10
	   Else
			@li,nConCol psay STR0015
			nConCol += 5
		EndIf
	EndIf
Next nConComp
li ++
@li,0 psay cString4

nConCol := nColComp
For nConComp := 1 To Len(aCompTab) 
	If aCompTab[nConComp,5] .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2" //1= peso real 2=cubado
			@li, nConCol psay "----+----+"
			nConCol += 10
	   Else
			@li,nConCol psay "----+"
			nConCol += 5
		EndIf
	EndIf
Next nConComp

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Ite ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Ite()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tmr480Ite(aCompTab,nMax)

Local nColComp := 157
Local nConComp := 0
Local nConCol  := nColComp
Local nColImp  := -1

li++
@li,nColImp psay "|" + (cMain)->A1_NREDUZ   //20 posicoes
@li,nColImp+ 30 psay (cMain)->A1_CGC Picture cPictCGC //18 posicoes
If (cMain)->AAM_TIPFRE == "1" 
	cTipFre := "C"
ElseIf (cMain)->AAM_TIPFRE == "2" 
	cTipFre := "F"
Else
	cTipFre := "A"
EndIf	
@li,nColImp + 50 psay "|" + Space(1) + cTipFre //1 posicao
@li,nColImp + 54 psay "|" + (cMain)->DUY_DESCRI//20 posicoes
@li,nColImp + 89 psay "|" + (cMain)->DUY_EST + "|"//2 posicoes
@li,nColImp + 93 psay (cMain)->A3_NREDUZ //15 posicoes
@li,nColImp + 113 psay "|" + (cMain)->AAM_CONTRT + "|" //15 posicoes
@li,nColImp + 130 psay (cMain)->AAM_INIVIG //10 posicoes
@li,nColImp + 140 psay "|" +(cMain)->DUX_SERVIC + Space(6 - Len((cMain)->DUX_SERVIC)) + "|" //6 posicoes
@li,nColImp + 149 psay Iif( (cMain)->AAM_REAAUT == "1","S","N" ) + Space(1) + "|" //1 posicao
@li,nColImp + 151 psay AllTrim ( Str( (cMain)->DUX_FATCUB ) ) + Space(6 - Len( AllTrim ( Str( (cMain)->DUX_FATCUB ) ) ) ) + " |" //5 posicoes
 //                                    1                       2                    3                           4                                5         
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }ponente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5] .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2" //1= peso real 2=cubado
			@li,nConCol psay Space(1) + If (aCompTab[nConComp,2] , "S" , "N") + Space(2) + "|" +If ( aCompTab[nConComp,4] == "1","Real","Cub.") + "|"
			nConCol += 10
      Else
			@li,nConCol psay Space(1) + If (aCompTab[nConComp,2] , "S" , "N")  + Space(2) + "|"
			nConCol += 5
		EndIf
	EndIf
Next nConComp

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Sel ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Selecionar os componetes a serem impressos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmsr480Sel()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tmr480Sel()

Local aLayOut  := {}
Local nCountLay:= 0
Local cSelecao := ''

DT3->( DbGoTop() )
DT3->(DbSetOrder(1))

Do While DT3->( !Eof() )
	Aadd( aLayOut, { .F., DT3->DT3_CODPAS , DT3->DT3_DESCRI  } )	
	DT3->( DbSkip() )
EndDo

If TMSABrowse( aLayOut,STR0016 ,,,,.F., { STR0017, STR0018 } )
	For nCountLay := 1 To Len(aLayOut)
		If aLayOut[nCountLay,1]
			cSelecao += aLayOut[nCountLay,2] + ","
		EndIf
	Next nCountLay
	If !Empty(cSelecao)
		cSelecao := Substr(cSelecao,1,Len(cSelecao) - 1 )
	EndIf
EndIf		

VAR_IXB := cSelecao

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PutSXB   ³ Autor ³Wellington A Santos    | Data ³06.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Filiais de negociacao por cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA999                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function PutSXB()

Local cSXB := "DT1"

//-- SXB
SXB->(dbSetOrder(1))
If SXB->(!MsSeek(cSXB + "101"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '1'
	SXB->XB_SEQ     := '01'
	SXB->XB_COLUNA  := 'RE'
	SXB->XB_DESCRI  := STR0019
	SXB->XB_CONTEM  := 'DT3'
	MsUnLock()
EndIf
If SXB->(!MsSeek(cSXB + "201"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '2'
	SXB->XB_SEQ     := '01'
	SXB->XB_COLUNA  := '01'
	SXB->XB_CONTEM  := 'Tmr480Sel()'
	MsUnLock()
EndIf
If SXB->(!MsSeek(cSXB + "501"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '5'
	SXB->XB_SEQ     := '01'
	SXB->XB_CONTEM  := 'VAR_IXB'
	MsUnLock()
EndIf

Return
