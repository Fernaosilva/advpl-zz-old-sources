#INCLUDE "TMSR230.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR230  ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fluxo de Carga por filial.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR230()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR230R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR230                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}
Local aAreaSM0  := SM0->(GetArea())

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
oReport:= TReport():New("TMSR230",STR0012,"TMR230", {|oReport| ReportPrint(oReport,cAliasQry)},STR0013) // "Fluxo de Carga por Filial" ### "Este relatório irá imprimir o fluxo de carga por filial."
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Filial origem De                                             ³
//³mv_par02 - Filial origem Ate                                            ³
//³mv_par03 - Data de Emissão De                                           ³
//³mv_par04 - Data de Emissão Ate                                          ³
//³mv_par05 - Docto. De                                                    ³
//³mv_par06 - Docto. Ate                                                   ³
//³mv_par07 - Tipo Transporte De                                           ³
//³mv_par08 - Tipo Transporte Ate                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Aadd( aOrdem, STR0014 ) // "Fil.Origem + Fil.Destino"

oFilial:= TRSection():New(oReport,STR0015,{"DT6"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:SetTotalInLine(.F.)
TRCell():New(oFilial,"DT6_FILDOC","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilial,"DESFILDOC" ,""   ,STR0016   ,/*Picture*/, 15         ,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDOC,"M0_FILIAL") })
TRCell():New(oFilial,"DT6_FILDES","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilial,"DESFILDES" ,""   ,STR0016   ,/*Picture*/, 15         ,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDES,"M0_FILIAL") })

oDocto:= TRSection():New(oFilial,STR0017,{"DT6"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oDocto:SetTotalInLine(.F.)
TRCell():New(oDocto,"DT6_DATEMI","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"QTDCTR"    ,""   ,STR0018   ,/*Picture*/, 4          ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_PESO"  ,"DT6",/*cTitle*/,"@E 999,999,999.9999",15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_PESOM3","DT6",/*cTitle*/,"@E 999,999,999.9999",15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_VALMER","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_QTDVOL","DT6",/*cTitle*/,"9999999", 7            ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_VALTOT","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oDocto:Cell("QTDCTR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)
TRFunction():New(oDocto:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)
TRFunction():New(oDocto:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)
TRFunction():New(oDocto:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)
TRFunction():New(oDocto:Cell("DT6_QTDVOL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)
TRFunction():New(oDocto:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilial)

RestArea( aAreaSM0 )

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DT6_FILDOC, DT6_FILDES, DT6_DATEMI, DT6_FILIAL, MAX(DT6_SERTMS) DT6_SERTMS, 
	       SUM(DT6_PESO) DT6_PESO    , SUM(DT6_PESOM3) DT6_PESOM3, SUM(DT6_VALMER) DT6_VALMER, 
	       SUM(DT6_QTDVOL) DT6_QTDVOL, SUM(DT6_VALTOT) DT6_VALTOT, COUNT(DT6_DOC) QTDCTR
	   FROM %table:DT6% DT6
	   WHERE DT6_FILIAL = %xFilial:DT6%
	     AND DT6_FILDOC BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	     AND DT6_FILDES BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	     AND DT6_DATEMI BETWEEN %Exp:DTOS(mv_par05)% AND %Exp:DTOS(mv_par06)%
	     AND DT6_SERTMS = %Exp:StrZero(2,Len(DT6->DT6_SERTMS))%
	     AND DT6.%NotDel%
	GROUP BY DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_DATEMI
	ORDER BY DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_DATEMI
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
oReport:SetMeter(DT6->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DT6_FILDOC + (cAliasQry)->DT6_FILDES == cParam },{|| (cAliasQry)->DT6_FILDOC + (cAliasQry)->DT6_FILDES })

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR230R3 ºAutor  ³Rafael M. Quadrotti º Data ³  08/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Fluxo de Carga por filial.                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR230R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local Titulo  := STR0001  //"Fluxo de Carga por Filial"
Local cDesc1  := STR0002  //"Este relatório irá imprimir o fluxo de carga por filial."
Local cDesc2  := ""
Local cDesc3  := ""

Local cString := "DT6"  // Alias utilizado na Filtragem
Local lComp   := .T.    // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .T.    // Habilita/Desabilita o Filtro
Local wnrel   := "TMSR230"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "TMSR230"  // nome do programa

Private Tamanho := "G" // P/M/G
Private Limite  := 132  // 80/132/220
Private cPerg   := "TMR230"  // Pergunta do Relatorio
Private aReturn := {STR0003, 1,STR0004, 1, 2, 1, "",1 }  //"Zebrado"###"Administração"
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Filial origem De   ³
//³mv_par02 - Filial origem Ate  ³
//³mv_par03 - Data de Emissão De ³
//³mv_par04 - Data de Emissão Ate³
//³mv_par05 - Docto. De          ³
//³mv_par06 - Docto. Ate         ³
//³mv_par07 - Tipo Transporte De ³
//³mv_par08 - Tipo Transporte Ate³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",lComp,Tamanho,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Rafael M. Quadrotti   ³ Data ³08.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Controle de cancelamento do relatorio    		  ³±±
±±³          ³ ExpC1 = Nome do arquivo utilizado no spool       		  ³±±
±±³          ³ ExpC2 = Alias principal                          		  ³±±
±±³          ³ ExpC3 = Nome do programa                         		  ³±±
±±³          ³ ExpC4 = Titulo do relatorio                      		  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo)

Local cIndDT6   := ""    // Indice do DT6
Local cCondDT6  := ""    // Filtro para IndRegua do DT6
Local nIndDT6   := ""    // auxilia na criação de indice do DT6
Local cAliasDT6 := ""    // Identifica o nome do arquivo
Local cQryTot   := ""    // Query que define a quatidade de registros do select para utilizacao do regua.
Local cCabec1   := STR0005  //"EMISSÃO QTD.CTRC PESO REAL   PESO CUBADO VAL.MERC.     VOLUMES VAL.FRETE"
Local cCabec2   := ""    //OemToAnsi("") 
Local cTrecho   := ""    //Controle da filial para quebra de impressao

Local cKeyDT6   := "DT6_FILDOC+DT6_FILDES+DTOS(DT6_DATEMI)" // Chave de idice do DT6

Local lQuery    := .F.   // Flag de controle para limpeza de dados caso utilizado Query
Local lFirst    := .T.   // Controle de imressão de cabeçalho e quebra por filial.
Local lImp      := .F.   // Indica se algo foi impresso
Local lImpLinha := .F.


Local aAreaSM0  := {}    // Salva o posicionamento do SM0 
Local aTot      := {}    // Totalizador por data

Local cBCont    := 0     // Variável para a função Roda.
Local nli       := 80    // Contador de Linhas
Local nRecTot   := 0     // Quantidade de registros para a barra de progressao

Local nQtdCTRC  := 0     // Quantidade de CTRC por data
Local nPesRea   := 0     // Quantidade de peso por data
Local nPesoM3   := 0     // Quantidade de peso cubado por data
Local nValMerc  := 0     // Valor da mercadoria  por data
Local nQtdVol   := 0     // Quantidade de volumes por data
Local nValFre   := 0     // Frete por data.
Local nx	       := 0

//array com totais para impressao
Aadd(aTot,{0,0,0,0,0,0})

dbSelectArea(cString)
dbSetOrder(1)

If TcSrvType() != "AS/400"
		
	lQuery   := .T.
		
	aStruDT6 := DT6->(dbStruct())
		
	cAliasDT6 := "TRB"
		
	cQuery := " SELECT DT6_FILDOC, DT6_DATEMI, DT6_FILDES, DT6_SERTMS, "
	cQuery += " DT6_PESO, DT6_PESOM3, DT6_VALMER, DT6_QTDVOL, DT6_VALTOT "
		
	cQuery += " FROM "+ RetSqlName("DT6")+ " DT6 "
	cQuery += " WHERE "
	cQuery+=  "		DT6.DT6_FILDOC BETWEEN '" + Mv_Par01 + "' AND '" + Mv_Par02 + "' AND "
	cQuery+=  "		DT6.DT6_FILDES BETWEEN '" + Mv_Par03 + "' AND '" + Mv_Par04 + "' AND "	
	cQuery+=  "		DT6.DT6_DATEMI BETWEEN '" + DTOS(Mv_Par05) + "' AND '" + DTOS(Mv_Par06) + "' AND "	
	cQuery += "		DT6.DT6_SERTMS = '2' AND "
	cQuery += "		DT6.D_E_L_E_T_ <> '*' "
		
	// O filtro esta montado e o ORDER BY nao esta na query entao é hora de montar o contator da regua
	// Monto o SELECT que conta e aproveito o filtro da outra query
	cQryTot := " SELECT COUNT(*) TOTAL " + SubStr(cQuery,AT("FROM",cQuery),Len(cQuery))
		
	cQuery += " ORDER BY DT6_FILDOC,DT6_FILDES,DT6_DATEMI "
		
	cQryTot := ChangeQuery(cQryTot)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQryTot), 'TRB', .F., .T.)
	nRecTot := TRB->TOTAL
	DbSelectArea("TRB")
	DbCloseArea()
			
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TRB",.f.,.t.)
		
	For nX := 1 To Len(aStruDT6)
		If aStruDT6[nX][2]!="C"
			TcSetField(cAliasDT6,aStruDT6[nX][1],aStruDT6[nX][2],aStruDT6[nX][3],aStruDT6[nX][4])
		EndIf
	Next nX
	
	DbGotop()
		
Else

	cAliasDT6 := "DT6" 
		
	DbSelectArea("DT6")
	DbSetOrder(1)
	cIndDT6 := CriaTrab(NIL,.F.)
		
	cCondDT6 += 'DT6_FILDOC >= "'+ mv_par01 +'" .And. '
	cCondDT6 += 'DT6_FILDOC <= "'+ mv_par02 +'" .And. '
	cCondDT6 += 'DT6_FILDES >= "'+ mv_par03 +'" .And. '
	cCondDT6 += 'DT6_FILDES <= "'+ mv_par04 +'" .And. '
	cCondDT6 += 'DTOS(DT6_DATEMI) >= "'+ DTOS(mv_par05) +'" .And. '
	cCondDT6 += 'DTOS(DT6_DATEMI) <= "'+ DTOS(mv_par06) +'" .And. '
	cCondDT6 += 'DT6_SERTMS = "2"'
		
	IndRegua("DT6",cIndDT6,cKeyDT6,,cCondDT6,STR0006)  //"Selecionando registros..."
		
	nIndDT6 := RetIndex("DT6")
	DbSetIndex(cIndDT6+OrdBagExT())
	DbSetOrder(nIndDT6+1)
	DbGotop()
		
	nRecTot:= (cAliasDT6)->(RecCount())
		
	DbSelectArea(cAliasDT6)
	DbGotop()

Endif

SetRegua(nRecTot)

DbSelectArea(cAliasDT6)
While !Eof()

If lFirst
	dData := DT6_DATEMI
EndIf

Incregua()
	
	If lEnd
		@ Prow()+1,001 PSAY STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Avalia quebra de pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nli > 58 )
		nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		nli++
	Endif
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Flag da impressao dos dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lImp := .T.
	
	//IMPRESSAO DAS QUEBRAS POR FILIAIS
	
	If (DT6_FILDOC+DT6_FILDES <> cTrecho) 
		cTrecho:= DT6_FILDOC+DT6_FILDES
		
		//Se nao houve quebra pela data, a linha deve ser impressao com os valores.
		//isso vale para casos onde no trecho so ha uma data. 
		If !lImpLinha .AND. !lFirst
			
	//     
	//              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
	//    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	        
	     	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica quebra de pagina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
	     	nLi++
			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif
	
	        //armazena totais
	        aTot[1,1]+= nQtdCTRC
	        aTot[1,2]+= nPesRea
	        aTot[1,3]+= nPesoM3
	        aTot[1,4]+= nValMerc
	        aTot[1,5]+= nQtdVol
	        aTot[1,6]+= nValFre                                        
	
			//Impressao da linha por data.
			@ nli,000 PSAY DTOC(dData)
			
			@ nli,021 PSAY nQtdCTRC Picture "999"
			@ nli,036 PSAY nPesRea  Picture "@E 999,999,999.9999"
			@ nli,057 PSAY nPesoM3  Picture "@E 999,999,999.9999"
			@ nli,076 PSAY nValMerc Picture PesqPict("DT6","DT6_VALMER")
			@ nli,101 PSAY nQtdVol  Picture "9999999"
			@ nli,118 PSAY nValFre  Picture PesqPict("DT6","DT6_VALTOT")
			
			lImpLinha := .T.
			//controle de data
			dData := DT6_DATEMI
			
			//zera valores para a proxima linha
			nQtdCTRC :=0
			nPesRea  :=0
			nPesoM3  :=0
			nValMerc :=0
			nQtdVol  :=0
			nValFre  :=0
		    
			nLi++
			
	
		EndIf

		
		//Impressao dos totais
		IF !lFirst
            nli+=2 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica quebra de pagina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif

			@ nli,000 PSAY __PrtThinLine()
			nLi++
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica quebra de pagina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif

			
			@ nLi,000 PSAY STR0008 //"Totais: "
			@ nli,021 PSAY aTot[1,1]  Picture "999"
			@ nli,036 PSAY aTot[1,2]  Picture "@E 999,999,999.9999"
			@ nli,057 PSAY aTot[1,3]  Picture "@E 999,999,999.9999"
			@ nli,076 PSAY aTot[1,4]  Picture PesqPict("DT6","DT6_VALMER")
			@ nli,101 PSAY aTot[1,5]  Picture "9999999"
			@ nli,118 PSAY aTot[1,6]  Picture PesqPict("DT6","DT6_VALTOT")

	
			aTot[1,1] := 0
	      aTot[1,2] := 0
	      aTot[1,3] := 0
	      aTot[1,4] := 0
	      aTot[1,5] := 0
	      aTot[1,6] := 0
	        
	    	nQtdCTRC :=0
			nPesRea  :=0
			nPesoM3  :=0
			nValMerc :=0
			nQtdVol  :=0
			nValFre  :=0

			nLi+=2
		EndIf
	
        nLi++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica quebra de pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If ( nli > 58 )
			nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			nli++
		Endif

		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Impressao das filias de Inicio e fim do trecho.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aAreaSM0:= SM0->(GetArea())
		@ nli,000 PSAY STR0009 + DT6_FILDOC + ": " +  POSICIONE("SM0",1,SM0->M0_CODIGO+DT6_FILDOC,"M0_FILIAL") //"Filial de Origem : "
		nLi++
		If ( nli > 58 )
			nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			nli++
		Endif

		@ nli,000 PSAY STR0010 + DT6_FILDES + ": " +  POSICIONE("SM0",1,SM0->M0_CODIGO+DT6_FILDES,"M0_FILIAL") //"Filial de Origem : "
		SM0->(RestArea(aAreaSM0))
		
		nLi++
		@ nli,000 PSAY __PrtFatLine()
		
	
	EndIf
	
	
	//Quebra por data
	If (dData <> DT6_DATEMI) .AND. !lFirst
		
//     
//              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//    01234577890123457789012345778901234577890123457789012345778901234577890123457789012345778901234577890123457789012345778901234577890123457789012345778901234577890123457789012345778901234577890123457789012345778901234577890
	 
     	nLi++
		If ( nli > 58 )
			nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			nli++
		Endif

        
      aTot[1,1]+= nQtdCTRC
      aTot[1,2]+= nPesRea
      aTot[1,3]+= nPesoM3
      aTot[1,4]+= nValMerc
      aTot[1,5]+= nQtdVol
      aTot[1,6]+= nValFre                                        

		@ nli,000 PSAY DTOC(dData)
		
		@ nli,021 PSAY nQtdCTRC Picture "999"
		@ nli,036 PSAY nPesRea  Picture "@E 999,999,999.9999"
		@ nli,057 PSAY nPesoM3  Picture "@E 999,999,999.9999"
		@ nli,076 PSAY nValMerc Picture PesqPict("DT6","DT6_VALMER")
		@ nli,101 PSAY nQtdVol  Picture "9999999"
		@ nli,118 PSAY nValFre  Picture PesqPict("DT6","DT6_VALTOT")
		
		lImpLinha := .T.           
		
		dData := DT6_DATEMI
		
		nQtdCTRC :=0
		nPesRea  :=0
		nPesoM3  :=0
		nValMerc :=0
		nQtdVol  :=0
		nValFre  :=0
	    
		nLi++
		

	EndIf
	
	lFirst := .F. 
	
	
	// Enquanto for a mesma data os valores serão somados.
	nQtdCTRC++
	nPesRea  +=DT6_PESO
	nPesoM3  +=DT6_PESOM3
	nValMerc +=DT6_VALMER
	nQtdVol  +=DT6_QTDVOL
	nValFre  +=DT6_VALTOT
	
	lImpLinha := .F.

	
	
	DbSelectArea(cAliasDT6)
	dbSkip()
	cbCont++
End

	
IF lImp
    
    //Impressão de linha quando existe um unico registro.
	If !lImpLinha 
     	nLi++
		If ( nli > 58 )
			nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			nli++
		Endif

        
      aTot[1,1]+= nQtdCTRC
      aTot[1,2]+= nPesRea
      aTot[1,3]+= nPesoM3
      aTot[1,4]+= nValMerc
      aTot[1,5]+= nQtdVol
      aTot[1,6]+= nValFre                                        

		@ nli,000 PSAY DTOC(dData)
		
		@ nli,021 PSAY nQtdCTRC Picture "999"
		@ nli,036 PSAY nPesRea  Picture "@E 999,999,999.9999"
		@ nli,057 PSAY nPesoM3  Picture "@E 999,999,999.9999"
		@ nli,076 PSAY nValMerc Picture PesqPict("DT6","DT6_VALMER")
		@ nli,101 PSAY nQtdVol  Picture "9999999"
		@ nli,118 PSAY nValFre  Picture PesqPict("DT6","DT6_VALTOT")

    EndIf
    
    
	nli+=2 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quebra de pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If ( nli > 58 )
		nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		nli++
	Endif

	@ nli,000 PSAY __PrtThinLine()
	nLi++
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quebra de pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If ( nli > 58 )
		nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		nli++
	Endif

	//Totais do ultimo trecho.		
	@ nLi,000 PSAY STR0008 //"Totais: "
	@ nli,021 PSAY aTot[1,1]  Picture "999"
	@ nli,036 PSAY aTot[1,2]  Picture "@E 999,999,999.9999"
	@ nli,057 PSAY aTot[1,3]  Picture "@E 999,999,999.9999"
	@ nli,076 PSAY aTot[1,4]  Picture PesqPict("DT6","DT6_VALMER")
	@ nli,101 PSAY aTot[1,5]  Picture "9999999"
 	@ nli,118 PSAY aTot[1,6]  Picture PesqPict("DT6","DT6_VALTOT")


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao do Rodape.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Roda(cbCont,"",Tamanho)
Else
	@ 005,000 PSAY STR0011 //"Não existem dados para a impressão deste relatório."
EndIf

If lQuery
	dbSelectArea("TRB")
	DbClearFilter()
	dbCloseArea()
Else
	dbSelectArea("DT6")
	Ferase(cIndDT6+OrdBagExt())
	RetIndex("DT6")
Endif

dbSelectArea("DT6")
dbSetOrder(1)

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return
