#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.CH"

#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 999

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATA0 ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de aprovacao de Tabela de Preco Compartilhada   		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 Tabela Precos Compartilhada - Chamado 296733 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFATA0()

//Variaveis Locais
Local aCores      := {}
Local _cFiltraPC9 := ""

//Variaveis Privadas
Private aRotina     := FATA0MNU() //Menu de opcoes
Private cCadastro   := "Aprova Tabela de Preços Centralizada"
Private _cUserTpr   := RetCodUsr()
Private	_cName      := UsrRetName(_cUserTpr)
Private	_bFilPC9Brw := {|| Nil}
Private	_aIndexPC9	:= {}

//Abre o SX1
VerPerg()

//Se confirmou
If Pergunte("Z____FATA0",.T.)

    //Abre a tabela PC9
	dbSelectArea("PC9")
	dbSetOrder(1)

	//Filtra conforme o parametro
	If mv_par01 == 1
		_cFiltraPC9 := "PC9_FILIAL == '" + xFilial("PC9") + "' .And. PC9_APROVA == 'N' "
	ElseIf mv_par01 == 2
		_cFiltraPC9 := "PC9_FILIAL == '" + xFilial("PC9") + "' .And. PC9_APROVA == 'S' "
	Else
		_cFiltraPC9 := "PC9_FILIAL == '" + xFilial("PC9") + "'"
	EndIf

	//Verifica as cores da MBrowse
	Aadd(aCores,{"PC9_APROVA<>'S'" , "BR_VERMELHO"})
	Aadd(aCores,{"PC9_APROVA=='S'" , "BR_VERDE"})

	//Cria o filtro na mBrowse utilizando a função FilBrowse
	_bFilPC9Brw := {|| FilBrowse("PC9",@_aIndexPC9,@_cFiltraPC9) }
	Eval(_bFilPC9Brw)

	//Posiona no primeiro registro da filial
	dbSelectArea("PC9")
	dbSetOrder(1)
	dbSeek(xFilial("PC9"))

	//Endereca para a funcao MBrowse
	mBrowse(06,01,22,75,"PC9",,,,,,aCores)

	//Deleta o filtro utilizado na função FilBrowse
	EndFilBrw("PC9",_aIndexPC9)

EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ FATA0MNU ³ Autor ³ Felipe Geraldo	    ³ Data ³ 04.07.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum				                            	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum				                            	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FATA0MNU()


Local _aRotina := {	{ "Pesquisar"	, "AxPesqui"	,0,1,0,.F.},;
					{ "Visualizar"	, "U_FAT95TAB"	,0,2,,.T.},;
					{ "Aprovar"		, "U_FATA0APR"	,0,2,,.T.},;
					{ "Legenda"		, "U_FATA0LEG"	,0,2,,.T.}}

Return(_aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FATA0APR ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Aprovacao Tabela de Preco           				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN1: Numero do Registro                                     ³±±
±±³          ³ExpN2: Opcao do aRotina                                       ³±±
±±³          ³ExpL1: Comanda visualiz:se por outra rotina atraves do produto³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum				                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FATA0APR(cAlias,nReg,nOpc)

//Variaveis Locais
Local aArea     := GetArea()
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aButtons  := {} //{{"PESQUISA",{|| GdSeek(oGetDad,OemtoAnsi("Busca PA"),,,.T.) }, OemtoAnsi("Busca PA"), OemtoAnsi("Busca") }}
Local aStruPCA  := {}
Local nStyle    := 0
Local nOpcA     := 0
Local nOpc      := 2
Local cQuery    := ""
Local cAliasPCA := "PCA"
Local lContinua := .T.
Local lQuery    := .F.
Local oDlg
Local oGetD

//Variaveis Privadas
Private aHeader  := {}
Private aCols    := {}
Private aTELA[0][0]
Private aGETS[0]
Private oGetDad

//Valida se o usuario tem permissao para aprovar tabelas
If lContinua .AND. !_cUserTpr $ GetMv("CE_USERTPR")
	MsgInfo("Usuário sem permissão para aprovar tabela de preços. Parametro CE_USERTPR" , "APROVADOR" )
	lContinua := .F.
Endif

//Valida se a tabela ja esta aprovada
If lContinua .AND. PC9->PC9_APROVA == "S"
	MsgInfo("Tabela já aprovada!!!" , "JAAPROVADA" )
	lContinua := .F.
EndIf

//Valida se a tabela ja foi fechada
If lContinua .AND. PC9->PC9_CLOSED <> "S"
	MsgInfo("Tabela ainda não foi fechada e não pode ser aprovada!!!" , "NAOFECHADA" )
	lContinua := .F.
EndIf

//Se continua
If lContinua

	//Atualiza as variaveis de memoria
	RegToMemory( "PC9" , .F., .F. )

	//Itens da tabela de preco
	dbSelectArea("PCA")
	dbSetOrder(1)

	//Guarda a Estrutura da PCA
	aStruPCA  := PCA->(dbStruct())
	cAliasPCA := "PCA"

	//Busca os itens da tabela
	lQuery := .T.
	cQuery := " SELECT PCA.* FROM "
	cQuery += RetSqlName("PCA")+ " PCA "
	cQuery += " WHERE "
	cQuery += " PCA.PCA_FILIAL = '" + xFilial("PCA") + "' AND "
	cQuery += " PCA.PCA_CODTAB = '" + PC9->PC9_CODTAB + "' AND "
	cQuery += " PCA.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY " + SqlOrder(PCA->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	PCA->(dbCloseArea())

	//Monta aHeader e aCols utilizando a funcao FillGetDados
	FillGetDados(nOpc,"PCA",1,,,,,,,cQuery,,,aHeader,aCols, ,,, "PCA")

	If lQuery
		dbSelectArea(cAliasPCA)
		dbCloseArea()
		ChkFile("PCA",.F.)
		dbSelectArea("PC9")
	EndIf

	//Faz o calculo automatico de dimensoes de objetos
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( "PC9", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )
	oGetD := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nStyle,,,,,,MAXGETDAD,,/*cSuperDel*/,/*cDelOk*/,oDlg,@aHeader,@aCols)
	oGetDad := oGetD
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||aCols:=oGetD:Acols,nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons )

	//Se confirmou
	If nOpcA == 1

		//Grava a aprovacao tabela de precos
		Processa({||FATA0GRV()}, "Aguarde, Aprovando as Tabelas de Preços..." )

	EndIf

EndIf

//Restaura a entrada da Rotina
MsUnLockAll()
FreeUsedCode()
RestArea(aArea)

Return(nOpcA)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FATA0GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Gravacao da Tabela de Preco                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao da Gravacao sendo:                               ³±±
±±³          ³       [1] Inclusao                                           ³±±
±±³          ³       [2] Alteracao                                          ³±±
±±³          ³       [3] Exclusao                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum				                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)   ³19/07/17³      ³ Chamado: 366045 Projeto A018/16 Melhoria ³±±
±±³              ³        ³      ³ Comercial. Adicionado campo usuario aprv ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FATA0GRV()

//Variaveis locais
Local _aAreaAtu := GetArea()
Local _cUpdate  := ""
Local _aEmpr    := {}

//Array de empresas
dbSelectArea("PCB")
dbSetOrder(1)
PCB->(dbGoTop())
While PCB->(!Eof())
	If aScan( _aEmpr, { |x|  x == PCB->PCB_EMP } ) <= 0
		aAdd(_aEmpr,PCB->PCB_EMP)
	EndIf
	PCB->(dbSkip())
End

//Tamanho da regua de processamento
ProcRegua(Len(_aEmpr))

//Grava aprovacao na PC9
RecLock("PC9",.F.)
PC9->PC9_APROVA := "S"
PC9->PC9_USRAPR := Alltrim(_cName)
PC9->PC9_HORAPR := Time()
PC9->PC9_DATAPR := ddatabase
PC9->(MsUnLock())

For _ni:=1 To Len(_aEmpr)

	//Regua Processamento
	IncProc( "Liberando as tabelas na empresa " + _aEmpr[_ni] )

	//Update PBD
	_cUpdate := " UPDATE PBD" + _aEmpr[_ni] + "0 SET PBD_APROVA = '" + Alltrim(_cName) + "' , PBD_DTAPRO = '" + dToS(ddatabase) + "' "
	_cUpdate += " WHERE PBD_PRETAB = '" + PC9->PC9_CODTAB + "' "
	_cUpdate += " AND D_E_L_E_T_ = ' ' "

	//Executa update
	TcSqlExec( _cUpdate )

	//Comita
	TcSqlExec( "COMMIT" )

	//Update SZR

	//Andre MRC - Chamado : 366045
	//Data    : 03/07/17
	//Motivo  : Adicionado campo codigo de usuario aprovador para rastreabilidade
	_cUpdate := " UPDATE SZR" + _aEmpr[_ni] + "0 SET ZR_STATUS = 'A'" + ", ZR_USRAPR = '" + RetCodUsr() + "'"
	_cUpdate += " WHERE ZR_PRETAB = '" + PC9->PC9_CODTAB + "' "
	_cUpdate += " AND D_E_L_E_T_ = ' ' "

	//Executa update
	TcSqlExec( _cUpdate )

	//Comita
	TcSqlExec( "COMMIT" )

Next

//Restaura areas
RestArea(_aAreaAtu)

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FATA0LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda das tabelas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FATA0LEG()

Local aLegenda := {{"BR_VERMELHO" , "Bloqueada"},;
				   {"BR_VERDE"    , "Liberada"}}

BrwLegenda( cCadastro, "Status" , aLegenda )

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VERPERG  ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda das tabelas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VerPerg()

PutSX1("Z____FATA0","01","Exibir Tabelas?","Exibir Tabelas?","Exibir Tabelas?","mv_ch1","N",01,0,0,"C","","","",,"mv_par01","Nao Aprovadas","","","","Aprovadas","","","","Todas","","","","","","","",{"Tipo de Seleção de Dados"})

Return