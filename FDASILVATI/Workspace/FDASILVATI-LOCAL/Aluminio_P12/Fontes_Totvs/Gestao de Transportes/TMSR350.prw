#INCLUDE "TMSR350.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR350  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Enderecos para Embarque                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR350()

Local oReport
Local aArea := GetArea()

//--Correcao no SX1
AjustaSX1()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR350R3()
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
±±³Uso       ³ TMSR350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oFilDes
Local oEnder
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()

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
oReport:= TReport():New("TMSR350",STR0014,"TMR350", {|oReport| ReportPrint(oReport,cAliasQry)},STR0015) // "Relacao de Enderecos para Embarque" ### "Emite Relacao de Enderecos para Embarque conforme os parametros informados"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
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
Aadd( aOrdem, STR0016 ) // "Filial Destino + Região Origem"

oFilDes := TRSection():New(oReport,STR0017,{"DUH"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Filial Destino"
oFilDes:SetPageBreak(.T.)
oFilDes:SetTotalInLine(.F.)
TRCell():New(oFilDes,"DUH_FILDES","DUH",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilDes,"DES.FILIAL",""   ,STR0018,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DUH_FILDES,"M0_FILIAL") }) // 'Região Origem'

oEnder := TRSection():New(oFilDes,STR0019,{"DUH","SBE","DUY","DTC"},/*Array com as Ordens do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Endereços"
oEnder:SetTotalInLine(.F.)
TRCell():New(oEnder,"DUY_DESCRI","DUY",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"DUH_LOCAL" ,"DUH",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"DUH_LOCALI","DUH",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"QTDNFC"    ," "  ,STR0020   ,/*Picture*/,4          ,/*lPixel*/,/*{|| code-block de impressao }*/) // "Notas"
TRCell():New(oEnder,"QTDDOC"    ," "  ,STR0021   ,/*Picture*/,4          ,/*lPixel*/,/*{|| code-block de impressao }*/) // "Documentos"
TRCell():New(oEnder,"DTC_QTDVOL","DTC",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"BE_DATGER" ,"SBE",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"BE_HORGER" ,"SBE",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"DTC_PESO"  ,"DTC",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnder,"DTC_VALOR" ,"DTC",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oEnder:Cell("QTDNFC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oEnder:Cell("QTDDOC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oEnder:Cell("DTC_QTDVOL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oEnder:Cell("DTC_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oEnder:Cell("DTC_VALOR" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)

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

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DUH_FILDES, MAX(DUY_DESCRI) DUY_DESCRI, DUH_LOCAL, DUH_LOCALI, 
	       SUM(DTC_QTDVOL) DTC_QTDVOL, MAX(BE_DATGER) BE_DATGER, MAX(BE_HORGER) BE_HORGER,
	       SUM(DTC_PESO) DTC_PESO, SUM(DTC_VALOR) DTC_VALOR, 
	       COUNT(QTDNFC) QTDNFC, COUNT(DTC_DOC) QTDDOC
		FROM (
		SELECT DUH_FILDES, MAX(DUY_DESCRI) DUY_DESCRI, DUH_LOCAL, DUH_LOCALI, 
		       SUM(DTC_QTDVOL) DTC_QTDVOL, MAX(BE_DATGER) BE_DATGER, MAX(BE_HORGER) BE_HORGER,
		       SUM(DTC_PESO) DTC_PESO, SUM(DTC_VALOR) DTC_VALOR, COUNT(DTC_NUMNFC) QTDNFC, DTC_DOC
			FROM (
				SELECT DUH_FILDES, MIN(DUY_DESCRI) DUY_DESCRI, DUH_LOCAL, DUH_LOCALI, 
				       SUM(DTC_QTDVOL) DTC_QTDVOL, MAX(BE_DATGER) BE_DATGER, MAX(BE_HORGER) BE_HORGER,
				       SUM(DTC_PESO) DTC_PESO, SUM(DTC_VALOR) DTC_VALOR, DTC_NUMNFC,
				       MIN(DTC_FILDOC) DTC_FILDOC, MIN(DTC_DOC) DTC_DOC, MIN(DTC_SERIE) DTC_SERIE
				  FROM %table:DUH% DUH 
				  JOIN %table:DTC% DTC 
				    ON DTC_FILIAL = %xFilial:DTC%
				    AND DTC_NUMNFC = DUH_NUMNFC 
				    AND DTC_SERNFC = DUH_SERNFC 
				    AND DTC_CLIREM = DUH_CLIREM 
				    AND DTC_LOJREM = DUH_LOJREM 
				    AND DTC_DOC   <> ' ' 
				    AND DTC_SERIE <> 'PED'
				    AND DTC.%NotDel%
				  JOIN %table:SBE% SBE 
				    ON BE_FILIAL   = %xFilial:SBE%
				    AND BE_LOCAL   = DUH_LOCAL
				    AND BE_LOCALIZ = DUH_LOCALI
				    AND SBE.%NotDel%
				  JOIN %table:DUY% DUY 
				    ON DUY_FILIAL  = %xFilial:DUY%
				    AND DUY_GRPVEN = DTC_CDRORI
				    AND DUY.%NotDel%
				  WHERE DUH_FILIAL = %xFilial:DUH%
				    AND DUH_FILDES >= %Exp:mv_par01%
				    AND DUH_FILDES <= %Exp:mv_par02%
				    AND DUH_LOCAL  >= %Exp:mv_par03%
				    AND DUH_LOCAL  <= %Exp:mv_par04%
				    AND DUH_LOCALI >= %Exp:mv_par05%
				    AND DUH_LOCALI <= %Exp:mv_par06%
				    AND DUH_STATUS = %Exp:StrZero(1,Len(DUH->DUH_STATUS))%
				    AND DUH.DUH_FILORI = %Exp:cFilAnt%
				    AND DUH.%NotDel%
				GROUP BY DUH_FILDES, DUH_LOCAL, DUH_LOCALI, DTC_NUMNFC ) QUERY
			GROUP BY DUH_FILDES, DUH_LOCAL, DUH_LOCALI, DTC_FILDOC, DTC_DOC, DTC_SERIE ) QUERY1
		GROUP BY DUH_FILDES, DUH_LOCAL, DUH_LOCALI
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

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DUH->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DUH_FILDES == cParam },{ || (cAliasQry)->DUH_FILDES })

oReport:Section(1):Print()

(cAliasQry)->(DbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR350R3³ Autor ³ Rodrigo Gomes         ³ Data ³10.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de Enderecos para Embarque                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR350()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR350R3()

Local wnrel     := "TMSR350"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1    := STR0001 //"Relacao de Enderecos para Embarque"
Local cDesc2    := STR0002 //"Emite Relacao de Enderecos para Embarque"
Local cDesc3    := STR0003 //"conforme os parametros informados"
Local cAliasTrb := ""
Local cArqTmp   := ""

Private cString := "DUH"	//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey:= 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo  := STR0001 //"Relacao de Enderecos para Embarque"
Private lEnd    := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog:= "TMSR350"
Private Tamanho := "M" 				// P/M/G
Private cPerg   := "TMR350"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Filial Destino De ?                             	  ³
//³ mv_par02  Filial Destino Ate ?                               |
//³ mv_par03  Armazem De ?                                  	  ³
//³ mv_par04  Armazem Ate ?                                      |
//³ mv_par05  Endereco De ?                                  	  ³
//³ mv_par06  Endereco Ate ?                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf


// Chamada da rotina de armazenamento de dados...
Processa({||TMSR350TRB(@cAliasTrb,@cArqTmp) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR350Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,cAliasTrb,cArqTmp)},Titulo)

(cAliasTrb)->( DbCloseArea() )

// Apaga arquivo temporario
Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR350TRB³ Autor ³Rodrigo Gomes          ³ Data ³10.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      			    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSR350TRB(cAliasTrb,cArqTmp)

Local aCampos  := {}
Local cQuery   := ""
Local cChave   := ""
Local cOrder   := ""
Local cAlias
Local cAliasDUH, cAliasSBE

DbSelectArea("DUH")
DbSelectArea("DTC")
DbSelectArea("SBE")

cAliasTrb := GetNextAlias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos, {"TRB_FILDES"  , "C", TamSX3("DUH_FILDES")[1], 0 })
AADD(aCampos, {"TRB_LOCAL"   , "C", TamSX3("DUH_LOCAL")[1], 0 })
AADD(aCampos, {"TRB_LOCALI"  , "C", TamSX3("DUH_LOCALI")[1], 0 })
AADD(aCampos, {"TRB_REGORI"  , "C", TamSX3("DUY_DESCRI")[1], 0 })
AADD(aCampos, {"TRB_DATGER"  , "D", 8, 0 })
AADD(aCampos, {"TRB_HORGER"  , "C", TamSX3("BE_HORGER")[1], 0 })
Aadd(aCampos, {"TRB_QTDNFC"  , "N", TamSX3("DTC_QTDVOL")[1] + 3, 2 })
AADD(aCampos, {"TRB_QTDDOC"  , "N", TamSX3("DTC_QTDVOL")[1] + 3, 0 }) // Quantidade de Documentos
AADD(aCampos, {"TRB_QTDVOL"  , "N", TamSX3("DTC_QTDVOL")[1] + 3, 0 }) // Somatoria dos Volumes
AADD(aCampos, {"TRB_PESO"    , "N", TamSX3("DTC_PESO")[1], 4 })   // Peso Real
AADD(aCampos, {"TRB_VALMER"  , "N", TamSX3("DTC_VALOR")[1], 2 })  // Margem de Aproveitamento do frete

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,,cArqTmp, cAliasTrb, .T., .F. )

IndRegua ( cAliasTrb,cArqTmp,"TRB_FILDES+TRB_LOCAL+TRB_LOCALI+DTOS(TRB_DATGER)",,,STR0006) //"SelecionAndo Registros..."
	
cAlias    := GetNextAlias()
cAliasDUH := cAlias
cAliasSBE := cAlias
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a query, que sera utilizada para gravar no DBF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "DUH_FILIAL, DUH_FILDES, DUH_LOCAL, DUH_LOCALI " // Essa variavel sera utilizada pelo ORDER BY
	
cQuery := "SELECT DISTINCT DUH.*,DTC.* , DUY_DESCRI , BE_DATGER, BE_HORGER FROM " + RetSQLName("DUH") + " DUH INNER JOIN " + RetSQLName("DTC") + " DTC ON "
	
cQuery += "DTC.DTC_NUMNFC = DUH.DUH_NUMNFC AND "
cQuery += "DTC.DTC_SERNFC = DUH.DUH_SERNFC AND "
cQuery += "DTC.DTC_CLIREM = DUH.DUH_CLIREM AND "
cQuery += "DTC.DTC_LOJREM = DUH.DUH_LOJREM AND "
cQuery += "DUH.DUH_FILORI = '" + cFilAnt + "' AND " 
cQuery += "DTC.D_E_L_E_T_ = ' ' AND "
cQuery += "DUH.D_E_L_E_T_ = ' ' "
cQuery += " JOIN " + RetSqlName("SBE") + " SBE ON "
cQuery += " BE_FILIAL     = '" + xFilial("SBE") + "' AND "
cQuery += " BE_LOCAL      = DUH_LOCAL                AND "
cQuery += " BE_LOCALIZ    = DUH_LOCALI               AND "
cQuery += " SBE.D_E_L_E_T_ = ' ' "
cQuery += " JOIN " + RetSqlName("DUY") + " DUY ON "
cQuery += " DUY_FILIAL    = '" + xFilial("DUY") + "' AND "
cQuery += " DUY_GRPVEN    = DTC_CDRORI               AND "
cQuery += " DUY.D_E_L_E_T_ = ' ' "
// Faz o filtro baseado nos parametros estabelecidos pelo usuario
cQuery += "WHERE DUH_FILIAL = '" + xFilial("DUH") + "' And "
cQuery += "DUH_FILDES >= '" + mv_par01 + "' And DUH_FILDES <= '" + mv_par02 + "' And "
cQuery += "DUH_LOCAL  >= '" + mv_par03 + "' And DUH_LOCAL  <= '" + mv_par04 + "' And "
cQuery += "DUH_LOCALI >= '" + mv_par05 + "' And DUH_LOCALI <= '" + mv_par06 + "' And "
cQuery += "DUH_STATUS = '" + StrZero(1,Len(DUH->DUH_STATUS)) + "' And "
cQuery += "DTC_DOC <> ' ' And DTC_SERIE <> 'PED' "
	
cQuery += "Order by " + cOrder
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrir a Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)

TCSetField(cAlias,"BE_DATGER","D",8 ,)
cQuery := ""

// Ordena os arquivos para eventuais buscas
DTC->(dbSetOrder(2))
SBE->(dbSetOrder(1))
(cAliasTrb)->( dbSetOrder(1) )

aDocs := {}

cChave  := (cAliasDUH)-> ( DUH_FILIAL + DUH_FILDES + DUH_LOCAL + DUH_LOCALI )
aDocs   := {}

// Esta While pega todos os registros do DUH
While (cAliasDUH)->( !Eof() )
	// Posiciona no Arquivo de Trabalho
	// Se achou atualiza o registro com os novos dados, senao grava um registro novo
	If (cAliasTrb)->( MsSeek( (cAliasDUH)->( DUH_FILDES + DUH_LOCAL + DUH_LOCALI ) ) )
				
	RecLock(cAliasTrb, .F. )
				
	TRB_QTDNFC += 1
	TRB_QTDVOL += (cAlias)->DTC_QTDVOL
	TRB_PESO   += (cAlias)->DTC_PESO
	TRB_VALMER += (cAlias)->DTC_VALOR
			
	Else
	RecLock( cAliasTrb,.T. )
			
	TRB_FILDES := (cAliasDUH)->DUH_FILDES
	TRB_LOCAL  := (cAliasDUH)->DUH_LOCAL
	TRB_LOCALI := (cAliasDUH)->DUH_LOCALI
	TRB_REGORI := (cAlias)->DUY_DESCRI
	TRB_DATGER := (cAliasSBE)->BE_DATGER
	TRB_HORGER := (cAliasSBE)->BE_HORGER
	TRB_QTDNFC := 1
	TRB_QTDVOL := (cAlias)->DTC_QTDVOL
	TRB_PESO   := (cAlias)->DTC_PESO
	TRB_VALMER := (cAlias)->DTC_VALOR
				
	EndIf
	// Rotina para verificar quantos documentos existem na nota
	If Ascan(aDocs, {|x| x[1] + x[2] = (cAlias)->DTC_DOC + (cAlias)->DTC_SERIE }) == 0
		Aadd( aDocs, { (cAlias)->DTC_DOC, (cAlias)->DTC_SERIE } )
		TRB_QTDDOC += 1
	EndIf
			
	(cAliasTRB)->( MsUnLock() )			
	(cAliasDUH)->(dbSkip())
EndDo

(cAlias)->( DbCloseArea() )

DbSelectArea( "DTC" )
RetIndex("DTC" )
DbSelectArea( "SBE" )
RetIndex("SBE" )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR350Imp³ Autor ³Rodrigo Gomes          ³ Data ³10.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Relacao de Enderecos para Embarque 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR350Imp(lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,cAliasTrb)

// Variaveis para somar o total por filial de destino
Local nFDQtdVol := 0  // Total da Quantidade de Volume
Local nFDPeso   := 0  // Total do Peso Real
Local nFDQtdDoc := 0  // Somatoria da Quantidade de ducumento
Local nFDValMer := 0  // Total do Valor
Local nFDNfc    := 0  // Total da Nota

// Variaveis para somar o total geral do relatorio
Local nTotQtdVol  := 0  // Total Geral da Quantidade de Volume
Local nTotPeso    := 0  // Total geral do Peso Real
Local nTotQtdDoc  := 0  // Somatoria da Quantidade de ducumento
Local nTotValMer  := 0  // Total geral do Valor
Local nTotNfc     := 0  // Total geral da Nota
Local	cQtdNfc , cHorger , cPeso , cValor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li     := 80

//                    1         2         3         4         5         6         7         8         9       10         11        12        13
//          0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Cabec1 :=  STR0008 //"REGIAO DE ORIGEM               ARMAZEM ENDERECO        NOTAS DOCUMENTOS VOLUME DATA     HORA          PESO VALOR DA MERCADORIA "
//          XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX      X------15-----X 99999      99999  99999 99/99/99 99:99 999,999.9999      999,999,999.99

DbSelectArea(cAliasTrb)
DbGoTop()
SetRegua(RecCount())
cQtdNfc := PesqPictQt("DTC_QTDVOL")
cHorger := PesqPict("SBE", "BE_HORGER")
cPeso   := PesqPict("DTC", "DTC_PESO")
cValor  := PesqPict("DTC", "DTC_VALOR")

While !Eof()
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	cFilDes := (cAliasTRB)->TRB_FILDES
	
	// Posiciona no arquivo SM0 para obter a descricao da Filial de Destino
	Posicione("SM0", 1, cEmpAnt + cFilDes, "M0_FILIAL")
	
	// Atribui a Descricao da Filial de Destino
	@ li, 000 PSay STR0009  + cFilDes + STR0010 +  SM0->M0_FILIAL //"FILIAL DE DESTINO: "###" - "
	li += 2
	
	// Zera as Variaveis para somatizar a proxima filial de destino
	nFDQtdVol := 0
	nFDQtdDoc := 0
	nFDNfc    := 0
	nFDPeso   := 0
	nFDValMer := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este While faz a quebra por Filial de Destino e pega todos os³
	//³registros que estiverem na mesma filial de destino           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	While !Eof() .And. (cAliasTrb)->TRB_FILDES == cFilDes
		
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		IncRegua()
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
		
		// ********** Impressao dos campos da Tabela Temporaria ********** \\
		@ li, 000 PSay (cAliasTrb)->TRB_REGORI
		@ li, 031 PSay (cAliasTrb)->TRB_LOCAL
		@ li, 039 PSay (cAliasTrb)->TRB_LOCALI
		@ li, 055 PSay Transform((cAliasTrb)->TRB_QTDNFC , cQtdNfc)
		@ li, 066 PSay Transform((cAliasTrb)->TRB_QTDDOC , cQtdNfc)
		@ li, 073 PSay Transform((cAliasTrb)->TRB_QTDVOL , cQtdNfc)
		@ li, 079 PSay (cAliasTrb)->TRB_DATGER
  		@ li, 088 PSay Transform((cAliasTrb)->TRB_HORGER , cHorger)
		@ li, 094 PSay Transform((cAliasTrb)->TRB_PESO   , cPeso)
		@ li, 112 PSay Transform((cAliasTrb)->TRB_VALMER , cValor)
		
		li++
		
		// Soma o total por Filial de Destino
		nFDQtdVol += (cAliasTrb)->TRB_QTDVOL // Total da Quantidade de Volume
		nFDQtdDoc += (cAliasTrb)->TRB_QTDDOC // Somatoria da Quantidade de ducumento
		nFDNfc    += (cAliasTrb)->TRB_QTDNFC // Total da Nota
		nFDPeso   += (cAliasTrb)->TRB_PESO   // Total do Peso Real
		nFDValMer += (cAliasTrb)->TRB_VALMER // Total do Valor
		
		(cAliasTrb)->(dbSkip())
	EndDo
	
	// Total Geral do Relatorio
	nTotQtdVol  += nFDQtdVol // Total Geral da Quantidade de Volume
	nTotQtdDoc  += nFDQtdDoc    // Somatoria da Quantidade de ducumento
	nTotNfc     += nFDNfc // Total geral da Nota
	nTotPeso    += nFDPeso // Total geral do Peso Real
	nTotValMer  += nFDValMer   // Total geral do Valor
	
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	// Impressao do total do tipo de veiculo
	li ++
	@ li, 000 PSay STR0012 //"TOTAL POR FILIAL DE DESTINO ===> "
	@ li, 055 PSay Transform(nFDNfc   , cQtdNfc)
	@ li, 066 PSay Transform(nFDQtdDoc, cQtdNfc)
	@ li, 073 PSay Transform(nFDQtdVol, cQtdNfc)
	@ li, 094 PSay Transform(nFDPeso  , cPeso)
	@ li, 112 PSay Transform(nFDValMer, cValor)
	
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li += 2
	liT := li
	li  := 100	//provocar o salto de pagina pela filial de destino
	
EndDo

If Li != 80
	
	If liT > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	Else
		li := liT
	EndIf
	
	
	@ li, 000 PSay STR0013 //"TOTAL GERAL DO RELATORIO ===> "
	@ li, 055 PSay Transform(nTotNfc   , cQtdNfc)
	@ li, 066 PSay Transform(nTotQtdDoc, cQtdNfc)
	@ li, 073 PSay Transform(nTotQtdVol, cQtdNfc)
	@ li, 094 PSay Transform(nTotPeso  , cPeso)
	@ li, 112 PSay Transform(nTotValMer, cValor)
	
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	
	//	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ------------¿
//³ Apaga arquivos tempor rios e os indices ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ------------Ù
DbSelectArea( "DUH" )
RetIndex("DUH" )
DbSelectArea( "DTC" )
RetIndex("DTC" )
DbSelectArea( "SBE" )
RetIndex("SBE" )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Rodolfo K. Rosseto  ³ Data ³ 18/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Correcao de Perguntas                              		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aArea    := GetArea()

SX1->(DbSetOrder(1))
If SX1->( DbSeek(Padr("TMR350",Len(SX1->X1_GRUPO),' ')+"04")) .And. Alltrim(SX1->X1_PERGUNT) != "Armazem Até ?"
	Reclock("SX1",.F.)
	SX1->X1_PERGUNT := "Armazem Até ?"
	SX1->(MsUnLock())
EndIf

RestArea(aArea)

Return Nil