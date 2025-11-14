#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA174   บ Autor ณGeraldo Felix Juniorบ Data ณ  21/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Familias/Usuarios                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function PLSA174(nPessoa)

PRIVATE lJuridico 	:= .F.
PRIVATE lAmbos		:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ AjustaSX3                                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX3()
AjustaSX7()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria nova opcao de pergunta para pesquisa de usuario no cadastro!   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX1->( dbSetorder(01) )
If SX1->( dbSeek("PLS174") )
	SX1->( RecLock("SX1",.F.) )
		SX1->X1_DEF03 := "Pesquisar"
	SX1->( MsUnlock() )
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Pergunta o tipo de empresa                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nPessoa == Nil
	If !Pergunte("PLS174", .T.)
		Return()
	Endif
Else
	Pergunte("PLS174", .F.)
	Mv_Par01 := nPessoa
Endif

If mv_par01 == 1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Cadastra pessoa juridica...                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lJuridico := .T.
	Plsa174Juri()
Elseif mv_par01 == 2
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Cadastra pessoa fisica...                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lJuridico := .F.
	plsa174Fisi()

Else
	lAmbos := .T.
	PLSA260()
Endif

BA1->( dbClearFilter() )
BQC->( dbClearFilter() )
BA3->( dbClearFilter() )

Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA174juri Autor ณGeraldo Felix Juniorบ Data ณ  18/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de pessoa juridico...                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSA174juri()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cFiltro
Local aRotUsr := {}
Local nRotUsr := 0
PRIVATE lPermAbr  := .T.
Private cCadastro := Fundesc() //"Cadastro de Familias - Pessoa Juridica"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta um aRotina proprio                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private aRotina := MenuDef()

PRIVATE aCdCores  	:= { 	{ 'BR_VERDE'    ,'Subcontrato Ativo' },;
							{ 'BR_VERMELHO', 'Subcontrato Bloqueado' }}

Private cString := "BQC"

If ExistBlock("PL174JBT")
	aRotUsr := ExecBlock( "PL174JBT",.F.,.F.,{aRotina} )
	For nRotUsr := 1 To Len(aRotUsr)
		aAdd(aRotina,aRotUsr[nRotUsr])
	Next
EndIf
dbSelectArea("BQC")
dbSetOrder(3)

dbSelectArea(cString)

cFiltro := "BQC_FILIAL = '"+xFilial("BQC")+"' AND D_E_L_E_T_ = ' '"
DbSelectArea("BQC")

BQC->(DbSeek(xFilial("BQC")))

BQC->(mBrowse( 6,1,22,75,cString,,"BQC->BQC_CODBLO<>Space(03)",,,,,,,,,,,,cFiltro ))


Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA174FISi Autor ณGeraldo Felix Juniorบ Data ณ  18/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de pessoa fisica...                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSA174FISI()

Local aCores := { 	{ "(nOk := Plsa660Blq()) = 4", 'BR_PRETO' },;
					{ "nOk = 3", 'BR_AMARELO' },;
	             	{ ".T.", 'BR_VERDE'} }
Local cFiltro
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE lPermAbr  := .T.
Private cCadastro := "Cadastro de Familias - Pessoa Fisica"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta um aRotina proprio                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aRotina := MenuDef()
PRIVATE aCdCores  	:= { 	{ 'BR_VERDE'    ,'Empresa OK' },;
							{ 'BR_AMARELO'  ,'Familia(s) Bloqueada(s) Parcial(s)' },;
							{ 'BR_PRETO' 	,'Familia(s) Bloqueada(s)' } }

Private cString := "BG9"
Private aIndexBG9 := {}

DbSelectArea("BG9")
dbSetOrder(1)



cFiltro := "BG9_FILIAL = '"+xFilial("BG9")+"' AND BG9_TIPO = '1' AND D_E_L_E_T_<>'*'"

dbSelectArea(cString)
dbGoTop()

BG9->(DbSeek(xFilial("BG9")))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Coloca o subcontrato em EOF() por causa dos inicializadores padroes ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
BQC->(dbGoto(LastRec()+1))

BG9->(mBrowse( 6,1,22,75,cString,,,,,,aCores,,,,,,,,cFiltro ))


Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Darcio R. Sporl       ณ Data ณ27/12/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ	  1 - Pesquisa e Posiciona em um Banco de Dados           ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MenuDef()
Private aRotina := {{STRPL01	 ,"AxPesqui"	,0,1		, 0, .F.} ,;
             		{STRPL02	 ,"AxVisual"	,0,2		, 0, Nil} ,;
 					{"Selecionar","PLSA260"		,0,3		, 0, Nil} ,;
  					{"Legenda"	 ,"PLSA660LEG"	,0,K_Incluir, 0, .F.}}
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณAjustaSX3  ณ Autor ณ Helio F. R. Lecchi   | Data ณ 01.10.07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณCarrega as criticas    									  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function AjustaSX3()
Local aArea := GetArea()
Local nReg	:= 0
Local cUsado:= ""

dbSelectArea("SX3")
dbSetOrder(2)

If SX3->(MsSeek("BA3_CONDPA"))
	nReg := SX3->(Recno())
	If X3Uso(SX3->X3_USADO)
		If MsSeek("BA3_FILIAL")
			cUsado := SX3->X3_USADO
		Endif

		SX3->(MsGoto(nReg))
		SX3->(RecLock("SX3"),.F.)
			SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	Endif
Endif

If SX3->(MsSeek("BTS_DATCPT")) .And. SX3->X3_RELACAO <> 'Iif(type("M->BA1_DATCPT") = "C", M->BA1_DATCPT,Iif(inclui,CtoD(""),BTS->BTS_DATCPT))'
	SX3->(RecLock("SX3"),.F.)
		SX3->X3_RELACAO := 'Iif(type("M->BA1_DATCPT") = "C", M->BA1_DATCPT,Iif(inclui,CtoD(""),BTS->BTS_DATCPT))'
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("BYY_DESPRO")) .and. ("BYY_CODPAD+BYY_CODPAD" $ SX3->X3_RELACAO)
	SX3->(RecLock("SX3",.F.))
	SX3->X3_RELACAO := 'If(Inclui,"",Posicione("BR8",1,xFilial("BR8")+BYY->(BYY_CODPAD+BYY_CODPRO),"BR8_DESCRI"))'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZP_PERCOP")) .and. X3_WHEN <> 'M->BZP_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZP_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZP_VALCOP")) .and. X3_WHEN <> 'M->BZP_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZP_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZV_PERCOP")) .and. X3_WHEN <> 'M->BZV_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZV_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZV_VALCOP")) .and. X3_WHEN <> 'M->BZV_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZV_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZU_PERCOP")) .and. X3_WHEN <> 'M->BZU_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZU_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZU_VALCOP")) .and. X3_WHEN <> 'M->BZU_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZU_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZS_PERCOP")) .and. X3_WHEN <> 'M->BZS_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZS_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZS_VALCOP")) .and. X3_WHEN <> 'M->BZS_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZS_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZ1_PERCOP")) .and. X3_WHEN <> 'M->BZ1_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZ1_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZ1_VALCOP")) .and. X3_WHEN <> 'M->BZ1_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BZ1_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BFD_PERCOP")) .and. X3_WHEN <> 'M->BFD_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BFD_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BFD_VALCOP")) .and. X3_WHEN <> 'M->BFD_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BFD_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV2_PERCOP")) .and. X3_WHEN <> 'M->BV2_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV2_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV2_VALCOP")) .and. X3_WHEN <> 'M->BV2_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV2_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV2_PERCOP")) .and. X3_WHEN <> 'M->BV2_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV2_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV5_VALCOP")) .and. X3_WHEN <> 'M->BV5_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV5_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV5_PERCOP")) .and. X3_WHEN <> 'M->BV5_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV5_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV8_VALCOP")) .and. X3_WHEN <> 'M->BV8_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV8_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BV8_PERCOP")) .and. X3_WHEN <> 'M->BV8_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BV8_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVA_VALCOP")) .and. X3_WHEN <> 'M->BVA_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVA_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVA_PERCOP")) .and. X3_WHEN <> 'M->BVA_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVA_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVM_VALCOP")) .and. X3_WHEN <> 'M->BVM_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVM_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVM_PERCOP")) .and. X3_WHEN <> 'M->BVM_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVM_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVF_VALCOP")) .and. X3_WHEN <> 'M->BVF_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVF_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVF_PERCOP")) .and. X3_WHEN <> 'M->BVF_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVF_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BFG_VALCOP")) .and. X3_WHEN <> 'M->BFG_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BFG_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BFG_PERCOP")) .and. X3_WHEN <> 'M->BFG_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BFG_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVC_VALCOP")) .and. X3_WHEN <> 'M->BVC_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVC_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVC_PERCOP")) .and. X3_WHEN <> 'M->BVC_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVC_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVJ_PERCOP")) .and. X3_WHEN <> 'M->BVJ_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVJ_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BVJ_VALCOP")) .and. X3_WHEN <> 'M->BVJ_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BVJ_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BHJ_PERCOP")) .and. X3_WHEN <> 'M->BHJ_VALCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BHJ_VALCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BHJ_VALCOP")) .and. X3_WHEN <> 'M->BHJ_PERCOP==0'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN := 'M->BHJ_PERCOP==0'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BZR_CID")) .and. X3_F3 <> 'BA9PLS'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3 := 'BA9PLS'
	SX3->(MsUnlock())
Endif

If SX3->(MsSeek("BCP_CODDOC")) .And. (SX3->X3_F3 <> 'BD2PLS' .Or. SX3->X3_USADO <> '€€€€€€€€€€€€€€ ')
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3 := 'BD2PLS'
	SX3->X3_VISUAL := 'A'
	SX3->X3_USADO := '€€€€€€€€€€€€€€ '
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("BCP_DOCOBR")) .And. (SX3->X3_VISUAL <> 'A' .Or. SX3->X3_USADO <> '€€€€€€€€€€€€€€ ')
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := 'A'
	SX3->X3_USADO := '€€€€€€€€€€€€€€ '
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BDQ_DATDE")) .And. AllTrim(SX3->X3_VALID) <> 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial nใo pode ser maior do que a final.")'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial nใo pode ser maior do que a final.")'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BDQ_DATATE")) .And. AllTrim(SX3->X3_VALID) <> 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial nใo pode ser maior do que a final.")'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial nใo pode ser maior do que a final.")'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BA1_CPFUSR")) .And. AllTrim(SX3->X3_VALID) <> '(M->BA1_IDADE<18).AND. VAZIO() .OR.(Cgc(M->BA1_CPFUSR) .AND. PLS260VID())'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := '(M->BA1_IDADE<18).AND. VAZIO() .OR.(Cgc(M->BA1_CPFUSR) .AND. PLS260VID())'
	SX3->(MsUnlock())
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX7 บAutor  ณMicrosiga           บ Data ณ  05/02/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria SX7 para documentos (BCP)                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX7()
Local aArea   := GetArea()
Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

dbSelectArea("SX7")
SX7->(dbSetOrder(1))

If !MsSeek("BCP_CODDOC"+"001")
	aAdd(aSX7,{"BCP_CODDOC","001","BD2->BD2_DESCRI","BCP_DESCRI","P","S","BD2",1,"xFilial('BD2')+M->BCP_CODDOC","S",""})
EndIf

For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[i,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"
				dbCommit()
				MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i

RestArea(aArea)
Return