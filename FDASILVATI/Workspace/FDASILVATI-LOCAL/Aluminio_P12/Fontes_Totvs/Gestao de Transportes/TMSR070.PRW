#INCLUDE "TMSR070.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR070   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³31/05/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Emissao da Relacao do Cadastro de Solicitantes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR070()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR070R3()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local oSolic
Local oProd
Local cAliasQry   := GetNextAlias()
Local aOrdem      := {}

Aadd( aOrdem, STR0053) // 'DDD + Telefone'
Aadd( aOrdem, STR0024) // 'Nome'

oReport := TReport():New("TMSR070",STR0019,"TMR070", {|oReport| ReportPrint(oReport,cAliasQry)},STR0020)
oReport:SetTotalInLine(.F.)
Pergunte("TMR070",.F.)

oSolic:= TRSection():New(oReport,STR0021,{"DUE"},aOrdem/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSolic:SetTotalInLine(.F.)
oSolic:SetLineBreak(.T.) //Pular linha quando execeder o numero de campos em uma linha
TRCell():New(oSolic,"DUE_DDD"		,"DUE",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_TEL"		,"DUE",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_NOME"	,"DUE",STR0024,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_NREDUZ"	,"DUE",STR0025,/*Picture*/,10,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_END"		,"DUE",STR0026,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_MUN"		,"DUE",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_EST"		,"DUE",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_BAIRRO"	,"DUE",STR0029,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_CEP"		,"DUE",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_PONREF"	,"DUE",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_CGC"		,"DUE",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_INSCR"	,"DUE",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_CONTAT"	,"DUE",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_EMAIL"	,"DUE",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_DATCAD"	,"DUE",STR0036,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_TIPTRA"	,"DUE",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DESCTIPTRA"	,"   ",STR0038,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DUE_TIPTRA',.F.) })
TRCell():New(oSolic,"DUE_TIPCOL"	,"DUE",STR0039,/*Picture*/,10,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"SEGUNDA"		,"   ",STR0040,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLSEG == "1",STR0015,STR0016) })
TRCell():New(oSolic,"TERCA"		,"   ",STR0041,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLTER == "1",STR0015,STR0016) })
TRCell():New(oSolic,"QUARTA"		,"   ",STR0042,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLQUA == "1",STR0015,STR0016) })
TRCell():New(oSolic,"QUINTA"		,"   ",STR0043,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLQUI == "1",STR0015,STR0016) })
TRCell():New(oSolic,"SEXTA"		,"   ",STR0044,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLSEX == "1",STR0015,STR0016) })
TRCell():New(oSolic,"SABADO"		,"   ",STR0045,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLSAB == "1",STR0015,STR0016) })
TRCell():New(oSolic,"DOMINGO"		,"   ",STR0046,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DUE_COLDOM == "1",STR0015,STR0016) })
TRCell():New(oSolic,"DUE_HORCOI"	,"DUE",STR0047,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_HORCOF"	,"DUE",STR0048,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oProd:= TRSection():New(oSolic,STR0049,{"DVJ","SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oProd:SetTotalInLine(.F.)
TRCell():New(oProd,"DVJ_CODPRO"	,"DVJ",STR0049,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProd,"B1_DESC"		,"SB1",STR0050,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProd,"DVJ_CODEMB"	,"DVJ",STR0051,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProd,"DESCEMB"		,"   ",STR0052,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Tabela("MG", (cAliasQry)->DVJ_CODEMB, .F.) })

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasQry)

Local cOrder := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatorio da secao Rodovias                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):BeginQuery()

If oReport:Section(1):GetOrder() == 1
	cOrder := "%, DUE_DDD, DUE_TEL%"
Else
	cOrder := "%, DUE_NOME%"
EndIf

	BeginSql Alias cAliasQry
	
	SELECT DUE_DDD, DUE_TEL, DUE_NOME, DUE_NREDUZ, DUE_END, DUE_MUN, DUE_EST, DUE_BAIRRO, DUE_CEP, DUE_PONREF,
		    DUE_CGC, DUE_INSCR, DUE_CONTAT, DUE_EMAIL, DUE_DATCAD, DUE_TIPTRA, DUE_TIPCOL, DUE_HORCOI, DUE_HORCOF,
		    DUE_COLSEG, DUE_COLTER, DUE_COLQUA, DUE_COLQUI, DUE_COLSEX, DUE_COLSAB, DUE_COLDOM, DUE_FILIAL,
		    DVJ_CODPRO, B1_DESC, DVJ_CODEMB

	FROM %table:DUE% DUE

	JOIN %table:DVJ% DVJ ON
	DVJ_FILIAL = %xFilial:DVJ%
	AND DVJ_DDD = DUE_DDD
	AND DVJ_TEL = DUE_TEL
	AND DVJ.%NotDel%
	
	JOIN %table:SB1% SB1 ON
	B1_FILIAL = %xFilial:SB1%
	AND B1_COD = DVJ_CODPRO
	AND SB1.%NotDel%

	WHERE DUE_FILIAL = %xFilial:DUE%
		AND DUE_DDD >= %Exp:mv_par01%
		AND DUE_DDD <= %Exp:mv_par03%
		AND DUE_TEL >= %Exp:mv_par02%
		AND DUE_TEL <= %Exp:mv_par04%
		AND DUE.%NotDel%
		
	ORDER BY DUE_FILIAL%Exp:cOrder%

	EndSql

oReport:Section(1):EndQuery()

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DUE_DDD+(cAliasQry)->DUE_TEL == cParam },{ || (cAliasQry)->DUE_DDD+(cAliasQry)->DUE_TEL })

oReport:Section(1):Print()

oReport:SetMeter(DUE->(LastRec()))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR070R3 º Autor ³ Rodrigo Gomes      º Data ³ 23/09/02    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Emiss„o da Rela‡„o do Cadastro de Solicitantes              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gernerico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR070R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local titulo  := STR0001   //"Relacao do Cadastro de Solicitantes"
Local cDesc1  := STR0002   //"Emissao do Cadastro de Solicitantes"
Local cDesc2  := STR0003   //"Ira imprimir os dados do Cadastro de Solicitantes"
Local cDesc3  := STR0004   //"de acordo com a configuracao do usuario."
Local nLin    := 80
Local cPict   := ""
Local Cabec1  := STR0005 //"Relacao do Cadastro de Solicitantes"
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {STR0013,STR0014} //"Por DDD + Telefone"###"Por Nome"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "TMSR070" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0006, 1, STR0007, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private cPerg        := "TMR070"
Private wnrel        := "TMSR070" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "DUE"

dbSelectArea(cString)
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // DDD De  ?                                        ³
//³ mv_par02 // Telefone De ?                                    ³
//³ mv_par03 // DDD Ate ?                                        ³         
//³ mv_par04 // Telefone Ate ?                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³Rodrigo Gomes       º Data ³ 23/09/02    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem   := aReturn[8]
Local cCond, cChave
Local nIndDUE 
Local lVer811	:= DT8->(FieldPos('DT8_CODPRO'))>0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define layout do relatorio.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                   1         2         3         4         5         6         7         8         9         100       110       120       130       140       150       160       170       180       200       210       220
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0008 //" DDD Telefone        Nome            Nome Fantas.    Endereco        Municipio       UF  Bairro          Cep       Referencia      CNPJ/CPF       Inscricao"

If	lVer811
	//          x-x x-----15------x x------15-----x x------15-----x x------15-----x x------15-----x x-  x------15-----x x---8--x         x------15-----x x------14----x x------15-----x
	Cabec2 := STR0012 //" Contato             E-Mail          Dt. de Cad.     Tipo Transp.    Desc. Tipo      Tipo   Seg. Ter. Qua.  Qui. Sex. Sab.  Dom            Hr Ini. Hr Fim"
	//                    x-----15------x     x-----15------x x---8--x        x x-x x       x------15-----x   x      x    x    x     x    x    x     x              x--x    x--x
	DVJ->(dbSetOrder(1))
Else
	//          x-x x-----15------x x------15-----x x------15-----x x------15-----x x------15-----x x-  x------15-----x x---8--x         x------15-----x x------14----x x------15-----x
	Cabec2 := STR0009 //" Contato             E-Mail          Dt. de Cad.     Produto         Desc. Prod.     Emb Tipo Transp.    Desc. Tipo      Tipo   Seg. Ter. Qua.  Qui. Sex. Sab.  Dom            Hr Ini. Hr Fim"
	//          x-----15------x     x-----15------x x---8--x        x------15-----x x------15-----x x-x x               x------15-----x x      x    x    x     x    x    x     x              x--x    x--x
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario p/ o Arquivo DUE.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cString)

cIndDUE := CriaTrab(Nil, .F.)
cChave  := Iif(nOrdem == 1, "DUE_FILIAL+DUE_DDD+DUE_TEL", "DUE_FILIAL+DUE_NOME")
cCond   :=         'DUE_FILIAL  == "' +xFilial("DUE")+'" .And. '
cCond   := cCond + 'DUE_DDD >= "' + mv_par01 + '" .And. '
cCond   := cCond + 'DUE_DDD <= "' + mv_par03 + '" .And. '
cCond   := cCond + 'DUE_TEL >= "' + mv_par02 + '" .And. '
cCond   := cCond + 'DUE_TEL <= "' + mv_par04 + '"'

IndRegua("DUE",cIndDUE,cChave,,cCond,STR0010) //"Criando Indice..."
nIndDUE := RetIndex("DUE")
DbSetOrder(nIndDUE+1)
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())
  
While !Eof()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 55 // Salto de Pagina. Neste caso o formulario tem 55 linhas...
		If	lVer811
			nLin:=Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Else
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		EndIf
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAbortPrint
		@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	
	nLin += 1
	@ nLin, 001 PSay DUE->DUE_DDD
	@ nLin, 005 PSay DUE->DUE_TEL
	@ nLin, 021 PSay Left(DUE->DUE_NOME,15)
	@ nLin, 037 PSay Left(DUE->DUE_NREDUZ,15)
	@ nLin, 053 PSay Left(DUE->DUE_END,15)
	@ nLin, 069 PSay Left(DUE->DUE_MUN,15)
	@ nLin, 085 PSay DUE->DUE_EST
	@ nLin, 089 PSay Left(DUE->DUE_BAIRRO,15)
	@ nLin, 105 PSay DUE->DUE_CEP
	@ nLin, 121 PSay Left(DUE->DUE_PONREF,15)
	@ nLin, 137 PSay DUE->DUE_CGC
	@ nLin, 152 PSay Left(DUE->DUE_INSCR,15)
	nLin += 1
	@ nLin, 001 PSay DUE->DUE_CONTAT
	@ nLin, 021 PSay Left(DUE->DUE_EMAIL,15)
	@ nLin, 037 PSay dDataBase

	If lVer811
		@ nLin, 053 PSay DUE->DUE_TIPTRA
		@ nLin, 069 PSay Left(TMSValField("DUE->DUE_TIPTRA",.F.),15)
		@ nLin, 085 PSay DUE->DUE_TIPCOL
		@ nLin, 092 PSay Iif(DUE->DUE_COLSEG == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 097 PSay Iif(DUE->DUE_COLTER == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 102 PSay Iif(DUE->DUE_COLQUA == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 108 PSay Iif(DUE->DUE_COLQUI == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 113 PSay Iif(DUE->DUE_COLSEX == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 118 PSay Iif(DUE->DUE_COLSAB == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 124 PSay Iif(DUE->DUE_COLDOM == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 139 PSay Transform(DUE->DUE_HORCOI, PesqPict("DUE", "DUE_HORCOI"))
		@ nLin, 147 PSay Transform(DUE->DUE_HORCOF, PesqPict("DUE", "DUE_HORCOF"))
	
		nLin+=2
		@ nLin, 000 PSay Padr(STR0017,68) + STR0018 //"PRODUTOS: " ### "EMBALAGENS: "
		nLin+=1	
		DVJ->(MsSeek(cSeek:=xFilial('DVJ')+DUE->DUE_DDD+DUE->DUE_TEL))
		Do While !DVJ->(Eof()) .And. DVJ->(DVJ_FILIAL+DVJ_DDD+DVJ_TEL) == cSeek	
			@ nLin, 009 PSay DVJ->DVJ_CODPRO
			@ nLin, 029 PSay Posicione("SB1",1,xFilial("SB1")+DVJ->DVJ_CODPRO,'B1_DESC')
			@ nLin, 079 PSay DVJ->DVJ_CODEMB 
			@ nLin, 084 PSay Tabela("MG", DVJ->DVJ_CODEMB, .F.)
			nLin+=1		
			DVJ->(dbSkip())
		EndDo	
		@ nLin,000 PSay Padc("",limite,'=') 
	Else
		@ nLin, 053 PSay DUE->DUE_CODPRO
		@ nLin, 069 PSay Left(Posicione("SB1",1,xFilial("SB1")+DUE->DUE_CODPRO,"B1_DESC"),15)
		@ nLin, 085 PSay DUE->DUE_CODEMB
		@ nLin, 089 PSay DUE->DUE_TIPTRA
		@ nLin, 105 PSay Left(TMSValField("DUE->DUE_TIPTRA",.F.),15)
		@ nLin, 121 PSay DUE->DUE_TIPCOL
		@ nLin, 128 PSay Iif(DUE->DUE_COLSEG == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 133 PSay Iif(DUE->DUE_COLTER == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 138 PSay Iif(DUE->DUE_COLQUA == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 144 PSay Iif(DUE->	DUE_COLQUI == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 149 PSay Iif(DUE->DUE_COLSEX == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 154 PSay Iif(DUE->DUE_COLSAB == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 160 PSay Iif(DUE->DUE_COLDOM == "1",STR0015,STR0016) //"SIM"###"NAO"
		@ nLin, 175 PSay Transform(DUE->DUE_HORCOI, PesqPict("DUE", "DUE_HORCOI"))
		@ nLin, 183 PSay Transform(DUE->DUE_HORCOF, PesqPict("DUE", "DUE_HORCOF"))
	EndIf
	
	nLin := nLin + 2 // Avanca a linha de impressao
	
	dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o Arquivo DUE.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("DUE")
RetIndex("DUE")
FErase(cIndDUE + OrdBagExt())
dbSelectArea(1)

If	nLin != 80
	Roda(cbCont,cbTxt,Tamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return nil