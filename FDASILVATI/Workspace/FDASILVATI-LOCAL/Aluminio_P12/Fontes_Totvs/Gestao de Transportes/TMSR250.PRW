#INCLUDE 'TMSR250.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR250  ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Contratos Emitidos por Tipo de Frota                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR250()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR250R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}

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
oReport:= TReport():New("TMSR250",STR0017,"TMR250", {|oReport| ReportPrint(oReport,cAliasQry)},STR0018) // "Relatorio Diario de Contratos Emitidos" ### "Este programa ira emitir o relatorio diario de contratos emitidos de acordo com os parametros escolhidos pelo usuario"
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Data Fechamento De	                          ³
//³ mv_par02	 // Data Fechamento Ate                           ³
//³ mv_par03	 // Filial Origem De                              ³
//³ mv_par04	 // Filial Origem Ate                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Aadd( aOrdem, STR0019 ) // "Data Contr. + Fil. Origem"

oData:= TRSection():New(oReport,STR0020,{"DTY"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oData:SetTotalInLine(.F.)
oData:SetPageBreak(.T.)
TRCell():New(oData,"DTY_DATCTC","DTC",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oFilOri:= TRSection():New(oData,STR0021,{"DTY"},/*Ordem do reltatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFilOri:SetTotalInLine(.F.)
oFilOri:SetTotalText(STR0027)//-- "Total da Filial"
TRCell():New(oFilOri,"DTY_FILORI","DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oFrota:= TRSection():New(oFilOri,STR0022,{"DA3"},/*Ordem do reltatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFrota:SetTotalInLine(.F.)
oFrota:SetTotalText(STR0026) //-- "Total do Tipo"
TRCell():New(oFrota,"DA3_FROVEI","DA3",/*cTitle*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oContrato:= TRSection():New(oFrota,STR0023,{"DTY","DTQ","DA3"},/*Ordem do reltatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oContrato:SetTotalInLine(.F.)
TRCell():New(oContrato,"DTY_NUMCTC","DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DTQ_FILDES","DTQ",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DTY_FILORI","DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DTY_VIAGEM","DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DTY_VALFRE","DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DTY_PESO"  ,"DTY",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"DA3_CAPACM","DA3",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oContrato,"KMPERC"    ,""   ,STR0024   ,PesqPict("DUV","DUV_ODOENT"),TamSx3("DUV_ODOENT")[1],/*lPixel*/, {|| Tmsr250Km((cAliasQry)->DTY_FILORI,(cAliasQry)->DTY_VIAGEM) })
TRCell():New(oContrato,"CUSTO"     ,""   ,STR0025   ,PesqPict("DTY","DTY_VALFRE"),TamSx3("DTY_VALFRE")[1],/*lPixel*/, {|| Iif( (cAliasQry)->DTY_PESO>0, ((cAliasQry)->DTY_VALFRE/(cAliasQry)->DTY_PESO)*1000,0) })

TRFunction():New(oContrato:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oContrato:Cell("DTY_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oContrato:Cell("DA3_CAPACM"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oContrato:Cell("KMPERC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oContrato:Cell("CUSTO"     ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oFrota)

TRFunction():New(oContrato:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilOri)
TRFunction():New(oContrato:Cell("DTY_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilOri)
TRFunction():New(oContrato:Cell("DA3_CAPACM"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilOri)
TRFunction():New(oContrato:Cell("KMPERC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilOri)
TRFunction():New(oContrato:Cell("CUSTO"     ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilOri)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR430                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cWhere  := " "

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cWhere := "%"
If mv_par07 == 1 // Frota Terceiro
	cWhere += " AND DA3_FROVEI = '2'"
ElseIf mv_par07 == 2 // Frota Agregado
	cWhere += " AND DA3_FROVEI = '3'"
EndIf
cWhere += "%"

BeginSql Alias cAliasQry
	SELECT DTY_DATCTC, DTY_FILORI, DTY_NUMCTC, DTQ_FILDES, DTY_VIAGEM , DTY_VALFRE, DTY_PESO, DA3_CAPACM, DA3_FROVEI
	   FROM %table:DTY% DTY
	   JOIN %table:DTQ% DTQ
	     ON  DTQ_FILIAL = %xFilial:DTQ%
	     AND DTQ_FILORI = DTY_FILORI 
	     AND DTQ_VIAGEM = DTY_VIAGEM 
		  AND DTQ_FILDES >= %Exp:mv_par05%
		  AND DTQ_FILDES <= %Exp:mv_par06%
	     AND DTQ_SERTMS >= %Exp:mv_par08%
	     AND DTQ_SERTMS <= %Exp:mv_par09%	     	     
	     AND DTQ.%NotDel%
	   JOIN %table:DUP% DUP
	     ON  DUP_FILIAL = %xFilial:DUP%
	     AND DUP_FILORI = DTY_FILORI 
	     AND DUP_VIAGEM = DTY_VIAGEM 
	     AND DUP_CODMOT = DTY_CODMOT 
	     AND DUP.%NotDel%
	   JOIN %table:DA3% DA3  
	     ON DA3_FILIAL = %xFilial:DA3%
	     AND DA3_COD = DUP_CODVEI 
	     AND DA3.%NotDel%
		  %Exp:cWhere%
	   WHERE DTY_FILIAL = %xFilial:DTY%
			AND DTY_DATCTC >= %Exp:Dtos(mv_par01)%
			AND DTY_DATCTC <= %Exp:Dtos(mv_par02)%
			AND DTY_FILORI >= %Exp:mv_par03%
			AND DTY_FILORI <= %Exp:mv_par04%
			AND DTY.%NotDel%
	ORDER BY DTY_FILIAL, DTY_DATCTC, DTY_FILORI, DA3_FROVEI, DTY_NUMCTC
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
oReport:SetMeter(DTY->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DTY_DATCTC == cParam  }, {|| (cAliasQry)->DTY_DATCTC }   )

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( {|cParam| DtoS((cAliasQry)->DTY_DATCTC)+(cAliasQry)->DTY_FILORI == cParam  }, {|| DtoS((cAliasQry)->DTY_DATCTC)+(cAliasQry)->DTY_FILORI }   )

oReport:Section(1):Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):Section(1):SetParentFilter( {|cParam| DtoS((cAliasQry)->DTY_DATCTC)+(cAliasQry)->DTY_FILORI+(cAliasQry)->DA3_FROVEI == cParam  }, {|| DtoS((cAliasQry)->DTY_DATCTC)+(cAliasQry)->DTY_FILORI+(cAliasQry)->DA3_FROVEI }   )

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR250R3 ³ Autor ³ Henry Fila            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Contratos Emitidos por Tipo de Frota                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR250R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local Titulo   := STR0001 //"Relatorio Diario de Contratos Emitidos"
Local cDesc1   := STR0002 //"Este programa ira emitir o relatorio diario de con-"
Local cDesc2   := STR0003  //"tratos emitidos de acordo com os parametros escolhi-"
Local cDesc3   := STR0004 //"dos pelo usuario"
Local cString  := "DTY"  // Alias utilizado na Filtragem
Local lDic     := .F. // Habilita/Desabilita Dicionario
Local lComp    := .T. // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro  := .T. // Habilita/Desabilita o Filtro
Local wnrel    := "TMSR250"  // Nome do Arquivo utilizado no Spool
Local nomeprog := "TMSR250"  // nome do programa

Private Tamanho := "M" // P/M/G
Private Limite  := 132 // 80/132/220
Private cPerg   := "TMR250"  // Pergunta do Relatorio
Private aReturn := {STR0005, 1,STR0006, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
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
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,,lComp,Tamanho,lFiltro)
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
±±³Program   ³ ImpDet   ³ Autor ³ Henry Fila            ³ Data ³24.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo)

Local aStruQRY  := {}
Local nx        := 0
Local cArqTRB   := ""
Local cQuery    := "" 
Local cCabec1   := STR0007//"CONTRATO DESTINO  NUMERO            VALOR           PESO     CAPACIDADE           KM        CUSTO POR"
Local cCabec2   := STR0008//"                  VIAGEM          CARRETO         TRANSP.     VEICULO     PERCORRIDO         TONELADA"
Local cIndDTY   := ""             
Local cIndDTQ   := ""             
Local cKeyDTY   := ""
Local cCondDTY  := ""
Local cCondDTQ  := ""
Local cAliasDTY := "DTY"
Local cAliasDTQ := "DTQ"
Local cAliasDUP := "DUP"
Local cAliasDA3 := "DA3"
Local cFilCtrl  := ""
Local cTipoCtrl := ""
Local nCusto    := 0 
Local dDataCtrl := Ctod("//")
Local lQuery    := .F.
Local lSkip     := .F.
Local li        := 100 // Contador de Linhas
Local nIndDTY   := 0
Local nIndDTQ   := 0
Local nAcuFrete := 0
Local nAcuPeso  := 0
Local nAcuVeic  := 0
Local nAcuKm    := 0
Local nAcuCusto := 0
Local nTotFrete := 0
Local nTotPeso  := 0
Local nTotVeic  := 0
Local nTotKm    := 0
Local nTotCusto := 0
Local nKmViagem := 0

dbSelectArea(cString)
dbSetOrder(1)

If TcSrvType() != "AS/400"	

	lQuery   := .T.
		
	cAliasDTY := "TRBCTC"
	cAliasDTQ := cAliasDTY
	cAliasDA3 := cAliasDTY   
	cAliasDUP := cAliasDUP   

	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("DTY_DATCTC")
	aadd(aStruQry,{"TRB_DATA",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})			

	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("DTY_VALFRE")
	aadd(aStruQry,{"TRB_VALFRE",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})			

	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("DTY_PESO")
	aadd(aStruQry,{"TRB_PESO",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})			

	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("DA3_CAPACM")
	aadd(aStruQry,{"TRB_CAPACM",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})			

	cQuery := "SELECT DTY_DATCTC TRB_DATA, DTY_FILORI TRB_FILORI ,DTY_NUMCTC TRB_NUMCTC, DTQ_FILDES TRB_FILDES, "
	cQuery += "DTY_VIAGEM TRB_VIAGEM ,DTY_VALFRE TRB_VALFRE, DTY_PESO TRB_PESO, DA3_CAPACM TRB_CAPACM, DA3_FROVEI TRB_FROVEI"		
	cQuery += " FROM "+RetSqlName("DTY")+" DTY, "
	cQuery += RetSqlName("DTQ")+" DTQ, "
	cQuery += RetSqlName("DUP")+" DUP , "		
	cQuery += RetSqlName("DA3")+" DA3 "		
	cQuery += " WHERE "
	cQuery += "DTY_FILIAL = '"+xFilial("DTY")+"' AND "
	cQuery += "DTY_DATCTC >= '"+Dtos(mv_par01)+"' AND "
	cQuery += "DTY_DATCTC <= '"+Dtos(mv_par02)+"' AND "
	cQuery += "DTY_FILORI >= '"+mv_par03+"' AND "
	cQuery += "DTY_FILORI <= '"+mv_par04+"' AND "
	cQuery += "DTY.D_E_L_E_T_ = ' ' AND "
		
	cQuery += "DTQ_FILIAL = '"+xFilial("DTQ")+"' AND "
	cQuery += "DTQ_FILORI = DTY_FILORI AND "
	cQuery += "DTQ_VIAGEM = DTY_VIAGEM AND "		
	cQuery += "DTQ_FILDES >= '"+mv_par05+"' AND "
	cQuery += "DTQ_FILDES <= '"+mv_par06+"' AND "				
	cQuery += "DTQ_SERTMS >= '"+mv_par08+"' AND "
	cQuery += "DTQ_SERTMS <= '"+mv_par09+"' AND "				
	cQuery += "DTQ.D_E_L_E_T_ = ' ' AND "
		
	cQuery += "DUP_FILIAL = '"+xFilial("DUP")+"' AND "
	cQuery += "DUP_FILORI = DTY_FILORI AND "
	cQuery += "DUP_VIAGEM = DTY_VIAGEM AND "
	cQuery += "DUP_CODMOT = DTY_CODMOT AND "
	cQuery += "DUP.D_E_L_E_T_ = ' ' AND "
		
	cQuery += "DA3_FILIAL = '"+xFilial("DA3")+"' AND "
	cQuery += "DA3_COD = DUP_CODVEI AND "
	If mv_par07 == 1 // Frota Terceiro
		cQuery += "DA3_FROVEI = '2' AND "  
	ElseIf mv_par07 == 2 // Frota Agregado
		cQuery += "DA3_FROVEI = '3' AND "
   EndIf
	cQuery += "DA3.D_E_L_E_T_ = ' ' "
	
	cQuery += "ORDER BY DTY_DATCTC,DTY_FILORI,DA3_FROVEI,DTY_NUMCTC"

	cQuery := ChangeQuery(cQuery)
	
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TRBCTC",.f.,.t.)		
 		
	For nX := 1 To Len(aStruQry)
		If ( aStruQry[nX][2] <> "C" )
			TcSetField("TRBCTC",aStruQry[nX][1],aStruQry[nX][2],aStruQry[nX][3],aStruQry[nX][4])
		EndIf
	Next nX

	dbGotop()
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta arquivo temporario                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Tmsr250Trb(cArqTrb)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria indregua no DTY                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DTY")
	dbSetOrder(1)  
	cKeyDTY := "Dtos(DTY_DATCTC)+DTY_FILORI+DTY_NUMCTC"
	cIndDTY := CriaTrab(NIL,.F.)

	cCondDTY += 'DTY_FILIAL == "'+xFilial("DTY")+'" .And.' 
	cCondDTY += 'Dtos(DTY_DATCTC) >= "'+Dtos(mv_par01)+'" .And. Dtos(DTY_DATCTC) <= "'+Dtos(mv_par02)+'" .And.'
	cCondDTY += 'DTY_FILORI >= "'+mv_par03+'" .And. DTY_FILORI <= "'+mv_par04+'" ' 
			
	IndRegua("DTY",cIndDTY,cKeyDTY,,cCondDTY) //"Selecionando Registros ..."    
		
	nIndDTY := RetIndex("DTY")
	dbSetIndex(cIndDTY+OrdBagExT())
	dbSetOrder(nIndDTY+1)       
	dbGotop()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria indregua no DTQ                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DTQ")
	dbSetOrder(2)  

	cIndDTQ := CriaTrab(NIL,.F.)

	cCondDTQ += 'DTQ_FILIAL == "'+xFilial("DTQ")+'" .And.' 
	cCondDTQ += 'DTQ_FILDES >= "'+mv_par05+'" .And. DTQ_FILDES <= "'+mv_par06+'" .And.' 
	cCondDTQ += 'DTQ_SERTMS >= "'+mv_par08+'".And. DTQ_SERTMS <= "'+mv_par09+'" ' 
			
	IndRegua("DTQ",cIndDTQ,IndexKey(),,cCondDTQ) //"Selecionando Registros ..."    
		
	nIndDTQ := RetIndex("DTQ")
	dbSetIndex(cIndDTQ+OrdBagExT())
	dbSetOrder(nIndDTQ+1)       
	dbGotop()

	While (cAliasDTY)->(!Eof())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca veiculo utilizado                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasDUP)->(dbSetOrder(2))
		If (cAliasDUP)->(MsSeek(cSeek:=xFilial("DUP")+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_VIAGEM+(cAliasDTY)->DTY_CODMOT))
			(cAliasDA3)->(dbSetOrder(1))
			If (cAliasDA3)->(MsSeek(xFilial("DA3")+(cAliasDUP)->DUP_CODVEI))	
			   // Frota Terceiro ou Frota Agregado
				If ( mv_par07 == 1 .And. DA3_FROVEI <> '2' ) .Or. (mv_par07 == 2 .And. DA3_FROVEI <> '3')
					(cAliasDTY)->(dbSkip())	
		      EndIf						                     
			EndIf     
	   EndIf
		   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca viagem                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		(cAliasDTQ)->(	dbSetOrder(nIndDTQ+1))
		If (cAliasDTQ)->(MsSeek(xFilial("DTQ")+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_VIAGEM))			                     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava TRB                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("TRBCTC",.T.)
			TRBCTC->TRB_DATA   := (cAliasDTY)->DTY_DATCTC
			TRBCTC->TRB_FILORI := (cAliasDTY)->DTY_FILORI						
			TRBCTC->TRB_FROVEI := (cAliasDA3)->DA3_FROVEI
			TRBCTC->TRB_NUMCTC := (cAliasDTY)->DTY_NUMCTC
			TRBCTC->TRB_FILDES := (cAliasDTQ)->DTQ_FILDES
			TRBCTC->TRB_VIAGEM := (cAliasDTY)->DTY_VIAGEM
			TRBCTC->TRB_VALFRE := (cAliasDTY)->DTY_VALFRE
			TRBCTC->TRB_PESO   := (cAliasDTY)->DTY_PESO
			TRBCTC->TRB_CAPACM := (cAliasDA3)->DA3_CAPACM
			TRBCTC->TRB_KMPERC := 0
			MsUnlock()				
		EndIf                                                                                     
			
		(cAliasDTY)->(dbSkip())																				
		
	Enddo

	dbSelectArea("TRBCTC")
	dbGotop()

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do relatorio                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//           1         2         3         4         5         6         7         8         9         10        11        12        13
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"CONTRATO DESTINO  NUMERO            VALOR           PESO           PESO           KM        CUSTO POR
//"                  VIAGEM          CARRETO         TRANSP.    CONTRATADO    PECORRIDO         TONELADA
//"XXXXXX   XXXXXX   XXX-XXXX  99,999,999.99  99,999,999.99  99,999,999.99   9999999999    99,999,999.99

dbSelectArea("TRBCTC")

While TRBCTC->(!Eof())

	lSkip := .F.

	If lEnd
		@ Prow()+1,001 PSAY STR0009 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If ( li > 53 )
		li := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		li++
	Endif

	dDataCtrl := TRBCTC->TRB_DATA
	@ li,000 PSAY STR0010 //"DATA EMISSAO :" 
	@ li,015 PSAY dDataCtrl 
	li += 2

	While TRBCTC->(!Eof()) .And. TRBCTC->TRB_DATA == dDataCtrl

		If ( li > 53 )
			li := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			li++
		Endif
	
		lSkip     := .F.   		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera variaveis acumuladoras                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotFrete := 0
		nTotPeso  := 0
		nTotVeic  := 0
		nTotKm    := 0
		nTotCusto := 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime cabecalho da filial de origem        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	cFilCtrl  := TRBCTC->TRB_FILORI
		@ li,000 PSAY STR0011 //"FILIAL ORIGEM :" 
		@ li,016 PSAY cFilCtrl
		li += 1 
   	
   	While TRBCTC->(!Eof()) .And. TRBCTC->TRB_DATA == dDataCtrl .And. ;
										   	TRBCTC->TRB_FILORI == cFilCtrl

			If ( li > 53 )
				li := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				li++
			Endif
		
			lSkip := .F.   	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera variaveis acumuladoras                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nAcuFrete := 0
			nAcuPeso  := 0
			nAcuVeic  := 0
			nAcuKm    := 0
			nAcuCusto := 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime cabecalho do tipo da frota           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  

			li++			
			@ li,000 PSAY __PrtThinLine()
			li++			
			cTipoCtrl := TRBCTC->TRB_FROVEI        			
			@ li,000 PSAY STR0012 //"TIPO FROTA :" 
			@ li,013 PSAY cTipoCtrl+"-"+Iif(cTipoCtrl == "2",STR0013,STR0014) //
			li += 2 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime dados do tipo na filial              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   		While TRBCTC->(!Eof()) .And. TRBCTC->TRB_DATA == dDataCtrl .And. ;
			   									TRBCTC->TRB_FILORI == cFilCtrl .And. ;
   												TRBCTC->TRB_FROVEI == cTipoCtrl

				nKmViagem := Tmsr250Km(TRBCTC->TRB_FILORI,TRBCTC->TRB_VIAGEM)
   		                      
				If TRBCTC->TRB_PESO > 0 // Custo por Tonelada
					nCusto  := (TRBCTC->TRB_VALFRE / TRBCTC->TRB_PESO) * 1000
				Else                                                  
					nCusto  := 0
				EndIf	
   		   		
				@ li,000 PSAY TRBCTC->TRB_NUMCTC
				@ li,009 PSAY TRBCTC->TRB_FILDES
				@ li,018 PSAY TRBCTC->TRB_FILORI+"-"+TRBCTC->TRB_VIAGEM
				@ li,028 PSAY TRBCTC->TRB_VALFRE Picture "@E 99,999,999.99"
				@ li,043 PSAY TRBCTC->TRB_PESO   Picture "@E 99,999,999.99"   	
				@ li,059 PSAY TRBCTC->TRB_CAPACM Picture "@E 99,999,999.99"   	
				@ li,074 PSAY nKmViagem          Picture "9999999999"   					
				@ li,088 PSAY nCusto             Picture "@E 99,999,999.99"   					
				li++

				nAcuFrete += TRBCTC->TRB_VALFRE
				nAcuPeso  += TRBCTC->TRB_PESO
				nAcuVeic  += TRBCTC->TRB_CAPACM
				nAcuKm    += nKmViagem
				nAcuCusto += nCusto
				
				TRBCTC->(dbSkip())
				lSkip := .T.
				
			Enddo
			li+=2
			@ li,000 PSAY STR0015 //"TOTAL DO TIPO ==>>"
			@ li,028 PSAY nAcuFrete Picture "@E 99,999,999.99"
			@ li,043 PSAY nAcuPeso  Picture "@E 99,999,999.99"   	
			@ li,059 PSAY nAcuVeic  Picture "@E 99,999,999.99"   	
			@ li,074 PSAY nAcuKm    Picture "9999999999"   					
			@ li,088 PSAY nAcuCusto Picture "@E 99,999,999.99"   					
			li+=2

			nTotFrete += nAcuFrete
			nTotPeso  += nAcuPeso
			nTotVeic  += nAcuVeic
			nTotKm    += nAcuKm
			nTotCusto += nAcuCusto
			
			If !lSkip
				TRBCTC->(dbSkip())
				lSkip := .T.
			Endif	
   	
   	Enddo      
   	
   	li+=5
   	
		@ li,000 PSAY STR0016 //"TOTAL DA FILIAL ==>>"

		@ li,028 PSAY nTotFrete Picture "@E 99,999,999.99"
		@ li,043 PSAY nTotPeso  Picture "@E 99,999,999.99"   	
		@ li,059 PSAY nTotVeic  Picture "@E 99,999,999.99"   	
		@ li,074 PSAY nTotKm    Picture "9999999999"   					
		@ li,088 PSAY nTotCusto Picture "@E 99,999,999.99"   					
		li++

		If !lSkip
			TRBCTC->(dbSkip())
			lSkip := .T.
		Endif	

	Enddo 

	If !lSkip
		TRBCTC->(dbSkip())
		lSkip := .T.
	Endif	
           
	li:= 100

Enddo

dbSelectArea("TRBCTC")
dbClearFilter()
dbCloseArea()

If !lQuery	     
	dbSelectArea("DTY")
	Ferase(cIndDTY+OrdBagExt())
	RetIndex("DTY")

	dbSelectArea("DTQ")
	Ferase(cIndDTQ+OrdBagExt())
	RetIndex("DTQ")	
Endif

dbSelectArea("DTY")
dbSetOrder(1)	

If aReturn[5] == 1
	Set Printer to
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR250Trb  ºAutor  ³Henry Fila          º Data ³  21/06/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario para a impressao                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Nome do arquivo que sera gerado por referencia       º±±
±±º          ³ExpN2: Ordem dos produtos a serem listados                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSR250                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR250Trb(cArqTrb)

Local aCampos := {}
Local cAlias  := ""

AADD(aCampos,{"TRB_DATA"   ,"D",08,0}) 
AADD(aCampos,{"TRB_FILORI" ,"C",02,0}) 
AADD(aCampos,{"TRB_FROVEI" ,"C",01,0}) 
AADD(aCampos,{"TRB_NUMCTC" ,"C",06,0}) 
AADD(aCampos,{"TRB_FILDES" ,"C",02,0}) 
AADD(aCampos,{"TRB_VIAGEM" ,"C",06,0}) 
AADD(aCampos,{"TRB_VALFRE" ,"N",12,2}) 
AADD(aCampos,{"TRB_PESO"   ,"N",12,2}) 
AADD(aCampos,{"TRB_CAPACM" ,"N",12,2}) 
AADD(aCampos,{"TRB_KMPERC" ,"N",12,2}) 

cAlias  := "TRBCTC"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRBCTC",cArqTrb,"Dtos(TRB_DATA)+TRB_FILORI+TRB_FROVEI+TRB_NUMCTC")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR250Km   ºAutor  ³Henry Fila          º Data ³  21/06/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Traz kilometragem percorrida da viagem                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Nome do arquivo que sera gerado por referencia       º±±
±±º          ³ExpN2: Ordem dos produtos a serem listados                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSR250                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tmsr250Km(cFilOri,cViagem)

Local aArea     := GetArea()
Local aAreaDUV  := DUV->(GetArea())
Local nKmViagem := 0

DUV->(dbSetOrder(1))
If DUV->(MsSeek(xFilial("DUV")+cFilOri+cViagem))
	While DUV->(!Eof()) .And. DUV->DUV_FILIAL == xFilial("DUV") .And. ;	
										DUV->DUV_FILORI == cFilOri .And. ;
										DUV->DUV_VIAGEM == cViagem

		nKmViagem += DUV->DUV_ODOSAI - DUV->DUV_ODOENT
	  	DUV->(dbSkip())
	Enddo												
Endif																

RestArea(aAreaDUV)
RestArea(aArea)

Return(nKmViagem)
