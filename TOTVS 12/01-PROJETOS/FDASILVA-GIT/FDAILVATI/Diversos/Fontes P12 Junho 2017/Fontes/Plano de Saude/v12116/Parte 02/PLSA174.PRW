#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA174   º Autor ³Geraldo Felix Juniorº Data ³  21/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Familias/Usuarios                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA174(nPessoa)

PRIVATE lJuridico 	:= .F.
PRIVATE lAmbos		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AjustaSX3                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()
AjustaSX7()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria nova opcao de pergunta para pesquisa de usuario no cadastro!   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetorder(01) )
If SX1->( dbSeek("PLS174") )
	SX1->( RecLock("SX1",.F.) )
		SX1->X1_DEF03 := "Pesquisar"
	SX1->( MsUnlock() )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pergunta o tipo de empresa                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPessoa == Nil
	If !Pergunte("PLS174", .T.)
		Return()
	Endif
Else
	Pergunte("PLS174", .F.)
	Mv_Par01 := nPessoa
Endif

If mv_par01 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastra pessoa juridica...                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lJuridico := .T.
	Plsa174Juri()
Elseif mv_par01 == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cadastra pessoa fisica...                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA174juri Autor ³Geraldo Felix Juniorº Data ³  18/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de pessoa juridico...                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA174juri()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFiltro
Local aRotUsr := {}
Local nRotUsr := 0
PRIVATE lPermAbr  := .T.
Private cCadastro := Fundesc() //"Cadastro de Familias - Pessoa Juridica"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aRotina := MenuDef()

PRIVATE aCdCores := { ;
	{ 'BR_VERDE'   ,'Subcontrato Ativo' },;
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA174FISi Autor ³Geraldo Felix Juniorº Data ³  18/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de pessoa fisica...                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA174FISI()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFiltro
Local aCores := { ;
	{"(nOk := Plsa660Blq()) = 4", 'BR_PRETO'},;
	{"nOk = 3", 'BR_AMARELO'},;
	{".T.", 'BR_VERDE'}}

Private cString := "BG9"
Private cCadastro := "Cadastro de Familias - Pessoa Fisica"
Private aRotina := MenuDef()
PRIVATE aCdCores := { ;
	{'BR_VERDE'  ,'Empresa OK'},;
	{'BR_AMARELO','Familia(s) Bloqueada(s) Parcial(s)'},;
	{'BR_PRETO'  ,'Familia(s) Bloqueada(s)'}}

(cString)->(dbSetOrder(1))
cFiltro := "BG9_FILIAL = '"+xFilial("BG9")+"' AND BG9_TIPO = '1' AND D_E_L_E_T_ = ' '"
(cString)->(DbSeek(xFilial()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Coloca o subcontrato em EOF() por causa dos inicializadores padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BQC->(dbGoto(LastRec()+1))
mBrowse(6, 1, 22, 75, cString,,,,,, aCores,,,,,,,, cFiltro)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³27/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := { ;
	{STRPL01     ,"AxPesqui"  ,0, 1		, 0, .F.} ,;
  {STRPL02     ,"AxVisual"  ,0, 2		, 0, Nil} ,;
 	{"Selecionar","PLSA260"   	,0, 3		, 0, Nil} ,;
  {"Legenda"   ,"PLSA660LEG",0, K_Incluir, 0, .F.}}
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3  ³ Autor ³ Helio F. R. Lecchi   | Data ³ 01.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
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

If SX3->(MsSeek("BCP_DOCOBR")) .And. (SX3->X3_VISUAL <> 'A' .Or. SX3->X3_USADO <> '€€€€€€€€€€€€€€ ')
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VISUAL := 'A'
	SX3->X3_USADO := '€€€€€€€€€€€€€€ '
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BDQ_DATDE")) .And. AllTrim(SX3->X3_VALID) <> 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial não pode ser maior do que a final.")'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial não pode ser maior do que a final.")'
	SX3->(MsUnlock())
EndIf

If SX3->(dbSeek("BDQ_DATATE")) .And. AllTrim(SX3->X3_VALID) <> 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial não pode ser maior do que a final.")'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := 'PLSAValDat(M->BDQ_DATDE,M->BDQ_DATATE,"A data de validade inicial não pode ser maior do que a final.")'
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX7 ºAutor  ³Microsiga           º Data ³  05/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria SX7 para documentos (BCP)                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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