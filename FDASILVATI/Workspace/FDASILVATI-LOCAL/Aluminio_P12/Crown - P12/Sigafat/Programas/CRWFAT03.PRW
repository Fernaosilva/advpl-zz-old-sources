#INCLUDE "PROTHEUS.CH"
#INCLUDE "CRWFAT03.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 99999

STATIC aUltResult

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CRWFAT03 ³ Autor ³ Felipe Geraldo        ³ Data ³ 01/06/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Preco                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CRWFAT03                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marion       ³05/02/07³ Recalcular os valores dos precos ao             ³±±
±±³              ³        ³ confirmar a alteracao                           ³±±
±±³ Marion       ³04/12/07³ Projeto AEP - Bloq/Aprovacao das tabelas preco  ³±±
±±³ Marion       ³10/03/08³ Tratamento da funcao lCopia.                    ³±±
±±³ Marion       ³21/01/09³ Projeto Aruma - Lata 473 ML                     ³±±
±±³ Allan Bonfim ³12/11/09³ Gravar tabela PBD na alteração de tabelas de    ³±±
±±³ 			 ³		  ³ preço não aprovadas e excluir PBD na exclusão   ³±±
±±³			     ³		  ³ de tabelas de preço não aprovadas               ³±±
±±³ Allan Bonfim ³07/06/10³ Tratamento PA19 - Chamado 197981				³±±
±±³ Alberto      ³05/01/11³ Alteracao no calculo do preco de venda,quando o ³±±
±±³ 			 ³		  ³ TES possuir diferimento de ICMS.Alteracao para  ³±±
±±³ 			 ³		  ³ atender a legislacao do estado do Parana,planta ³±±
±±³ 			 ³		  ³ Ponta Grossa.Chamado 208.430                    ³±±
±±³ J.Francisco  ³17/01/11³ Projeto Produtos Novos           				³±±
±±³              ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±³ J.Francisco  ³24/01/11³ Correcao da Rotina CrwCalPr pois o Botao		³±±
±±³              ³        ³ Nao estava sendo executado corretamente         ³±±
±±³              ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±³ Alberto      ³11/05/11³ Projeto PIS/COFINS SPED. Alteracao para tratar  ³±±
±±³ 			 ³		  ³ faturamento com TES diferentes para produtos    ³±±
±±³ 			 ³		  ³ com PIS/COFINS por pauta e por aliquota.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo³25/04/12³PROJETO 012/12 - Configuracao de DANFE p/ EXPOR- ³±±
±±³CH 241662	 ³        ³TACAO - Tratamento para PIS/COFINS Isento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto  ³20/09/13³PROJETO FCI- Validacao para nao permitir inclusao³±±
±±³CH 269197	 ³        ³de um produto PA sem codigo da FCI.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto  ³24/09/13³PROJETO FCI- Inclusao de parametro CE_DTFCI para ³±±
±±³CH 269197	 ³        ³controlar a data de inicio da FCI.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³28/01/14³Exclusao do processo de FCI. sera informado agora³±±
±±³CH 288862	 ³        ³o codigo FCI na formula          .               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³12/05/15³ bloqueia quando alterado data de vigencia e     ³±±
±±³ 			 ³		  ³ alerta quando existe mais de uma tabela de preco³±±
±±³ 			 ³		  ³ vigente para o cliente. CHAMADO: 321748         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges   ³22/05/15³Chamado 322589. Correção do botão "Copiar".      ³±±
±±³Alex Borges   ³25/05/15³Chamado 322589. Na copia, a tabela deve ficar bloq±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³11/04/16³ altera calculo para considerar tes aliquota ou  ³±±
±±³ 			 ³		  ³ tes isento. CHAMADO: 344946                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³16/12/16³CH:356121, Inclui usuario de inclusao            ³±±
±±³       		 ³		  ³ ou alteracao na tabela de aprovacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³19/05/17³CH:358714, Desconsidera produto Bloqueado        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)   ³03/07/17³ Chamado: 366045                                 ³±±
±±³              ³        ³  Adicionado novo botao para aprovacao           ³±±
±±³              ³        ³  da tabela de preco                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function CRWFAT03( _nRegSZR )

	LOCAL aCores	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aRotina := { { OemToAnsi(STR0001)	, "AxPesqui"	, 0, 1 }, ;			//"Pesquisar"
						 { OemToAnsi(STR0002)	, "U_xOms010Ta"	, 0, 2 }, ;			//"Visualizar"
						 { OemToAnsi(STR0003)	, "U_xOms010Ta"	, 0, 3 }, ;			//"Incluir"
						 { OemToAnsi(STR0004)	, "U_xOms010Ta"	, 0, 4 }, ;			//"Alterar"
						 { OemToAnsi(STR0005)	, "U_xOms010Ta"	, 0, 5 }, ;			//"Excluir"
						 { OemToAnsi(STR0012)	, "U_xOms010Ta"	, 0, 6 }, ;			//"Copiar" 			// RICARDO LIMA - 12/05/15
						 { OemToAnsi(STR0020)	, "U_fTelaEMail", 0, 2 } }			//"Tela E-Mail"		// Chamado : 366045 - Data : 03/07/17 - Motivo : Adicionado nova pergunta


	//Manutencao da Tabela de Precos
	cCadastro := OemToAnsi(STR0006)

	PRIVATE _lAlteraPr	:= .F.					//Marion 04/12/17
	PRIVATE _lAltPBD	:= .f.					//Allan Bonfim 12/11/09

	If _nRegSZR <> Nil

		U_xOms010Ta('SZR',_nRegSZR,2,.f.)
		Return

	Endif

	//LEGENDA DO BROWSE
	AAdd(aCores,	{"  DTOS( ZR_DATAATE )  < DTOS( dDataBase ) .AND. !Empty( DTOS( ZR_DATAATE ) )"		, "DISABLE" } )		//Inativa
	AAdd(aCores,	{"( DTOS( ZR_DATAATE ) >= DTOS( dDataBase ) .OR.   Empty( DTOS( ZR_DATAATE ) ) )"	, "ENABLE" } )		//Ativa simples

	//HABILITA PERGUNTA
	Pergunte("OMS010", .F.)
	SetKey( VK_F12, { || Pergunte("OMS010", .T.) } )

	//CHAMA FUNCAO MBROWSE
	dbSelectArea("SZR")
	dbSetOrder( 1 )
	MSSeek( xFilial("SZR") )
	mBrowse(06, 01, 22, 75, "SZR", , , , , , aCores )

	//Restaura a Integridade da Rotina
	dbSelectArea("SZR")
	dbSetOrder( 1 )
	dbClearFilter()
	SetKey( VK_F12, Nil )

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Oms010Tab ³ Autor ³ Henry Fila            ³ Data ³ 01/04/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Manutencao da Tabela de Preco                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Tab()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN2: Numero do Registro                                     ³±±
±±³          ³ExpN3: Opcao do aRotina                                       ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function xOms010Ta(cAlias,nReg,nOpc,lConsulta)

Local aArea     := GetArea()
Local aCampos   := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aButtons  := { { "SIMULACA"  , { || CrwCalPr() }, "Atualiza os Precos da Tabela", "Atualiza"} }
Local aRecno    := {}
Local aButtonUsr:= {}
Local aStruSZS  := {}
Local nOrderSZS := 3
Local nUsado    := 0
Local nX        := 0
Local nOpcA     := 0
Local nCntFor   := 0
Local nSaveSx8  := GetSx8Len()
Local nI        := 0
Local bSavKey   := SetKey(VK_F12,Nil)
Local bWhile    := {|| !Eof()}
Local cKeySZS   := ""
Local cProduto  := ""
Local cDescricao:= ""
Local cCadastro := OemToAnsi(STR0006)	//"Manutencao da Tabela de Precos"
Local cQuery    := ""
Local cAliasSZS := "SZS"
Local lAltera   := nOpc==4              // Somente a Alteracao pode ser feita atraves do F12 por produto
Local lContinua := .T.
Local lQuery    := .F.
Local lMemo     := .F.
Local oDlg
Local oGetD

// RICARDO LIMA - 12/05/15
Local _dDatade  := ddatabase
Local _dHorade  := time()
Local _dDataate := ddatabase
Local _hHoraate := time()
Local _lCHKCD := .F.

//Andre MRC - Chamado : 366045
//Inicializando variavel
LOCAL cCodCli	:= ""
LOCAL cLojCli	:= ""
LOCAL cCPagSZR	:= ""
LOCAL nVlIsento	:= 0
LOCAL cTES		:= ""
LOCAL cTES2		:= ""
LOCAL cTESPIA	:= ""
LOCAL cIncoter	:= ""


//********************************
// Incluido por Marion em 10/03/08
//********************************
//Local lCopia    := nOpc==6
Private lCopia    := nOpc==6
//********************************
Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0],aGETS[0]
Private oGetDad

//***FELIPE
Public _lCrwCopTab := .F.

//J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10
AAdd(aButtons,{"NOVACELULA",{   || U_ALUFAT68("SZR",nReg,nOpc,aCols,M->ZR_CODTAB,_lAlteraPr) }, "Alterar Preco dos Grupos     ", "Grupos  "} )

IF LCOPIA
	_lCrwCopTab := .T.
ENDIF

//Incluido por Marion em 04/12/07
If lALtera
	_lAlteraPr := .f.
Endif

DEFAULT INCLUI := .F.
DEFAULT lConsulta:= .F.

Pergunte("OMS010",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se outro programa estiver consultando a tabela de precos a visualizacao podera ser feita atraves do produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(lConsulta) == "L"
	If lConsulta
		If !lAltera
			lAltera := .T.
		Endif
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui botoes de usuario  na enchoicebar                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ExistBlock("OS010BTN")
	aButtonUsr := ExecBlock("OS010BTN",.F.,.F.)
	If ValType(aButtonUsr) == "A"
		For nI   := 1  To  Len(aButtonUsr)
			Aadd(aButtons,aClone(aButtonUsr[nI]))
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa os parametros da rotina                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lCopia
	mv_par01 := 1
Endif

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Manutencao por Tabela                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case MV_PAR01 == 1 .Or. INCLUI

		If nOpc == 5
			lContinua := U_xOs010CanDel(SZR->ZR_CODTAB, SZR->ZR_CLIENTE)
		Endif

		If lContinua

			MV_PAR01 := 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializa as variaveis da Enchoice                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If INCLUI .Or. lCopia
				cCodCli		:= SZR->ZR_CLIENTE
				cLojCli		:= SZR->ZR_LOJACLI
				cCPagSZR	:= SZR->ZR_CONDPAG
				nVlIsento	:= SZR->ZR_A_VLIS
				cTES		:= SZR->ZR_A_TES
				cTES2		:= SZR->ZR_A_TES2
				cTESPIA		:= SZR->ZR_TESPIA
				cIncoter	:= SZR->ZR_INCOTER
				RegToMemory( "SZR", .T., .F. )

				//Andre MRC - Chamado : 366045
				//Inicializando variavel com valor do proximo registro e caso seja "copia" inicializa variaveis de memoria
				// com o valor do registro posicionado
				If lCopia
					M->ZR_CLIENTE	:= cCodCli
					M->ZR_LOJACLI	:= cLojCli
					M->ZR_CONDPAG	:= cCPagSZR
					M->ZR_A_VLIS	:= nVlIsento
					M->ZR_A_TES		:= cTES
					M->ZR_A_TES2	:= cTES2
					M->ZR_TESPIA	:= cTESPIA
					M->ZR_INCOTER	:= cIncoter
					M->ZR_PTAX		:= 0
					M->ZS_PRCVEN	:= 0
				Endif

			EndIf

			If !INCLUI .Or. lCopia
				If lCopia .Or. SoftLock("SZR")
					If !lCopia
						RegToMemory( "SZR", .F., .F. )
						// RICARDO LIMA - 12/05/15
						_dDatade  := M->ZR_DATADE
						_dHorade  := M->ZR_HORADE
						_dDataate := M->ZR_DATAATE
						_hHoraate := M->ZR_HORAATE
					EndIf


					dbSelectArea("SZS")
					dbSetOrder(3)

					If TcSrvType() <> "AS/400" .And. !lMemo

						cAliasSZS := "SZS"
						lQuery    := .T.
						aStruSZS  := SZS->( dbStruct() )
						// Ricardo Lima - 19/05/17
						cQuery := "SELECT SZS.*,SZS.R_E_C_N_O_ SZSRECNO FROM "
						cQuery += RetSqlName("SZS")+ " SZS "
						cQuery += "INNER JOIN "+ RetSqlName("SB1") +" B1 ON B1_FILIAL=ZS_FILIAL AND B1_COD=ZS_CODPRO AND B1.D_E_L_E_T_ = ' ' "
						cQuery += "WHERE "
						cQuery += "ZS_FILIAL = '"+xFilial("SZS")+"' AND "
						cQuery += "ZS_CODTAB = '"+SZR->ZR_CODTAB+"' AND "

						If INCLUI .Or. lCopia
							cQuery += "B1_MSBLQL <> '1' AND " // Ricardo Lima - 19/05/17
						Endif

						cQuery += "SZS.D_E_L_E_T_ = ' '"
						cQuery += "ORDER BY " + SqlOrder( SZS->( IndexKey() ) )

						cQuery := ChangeQuery( cQuery )

						SZS->( dbCloseArea() )

						dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery), cAliasSZS, .T., .T.)

						For nCntFor := 1 To Len(aStruSZS)
							If ( aStruSZS[nCntFor,2]<>"C" )
								TcSetField(cAliasSZS, aStruSZS[nCntFor,1], aStruSZS[nCntFor,2], aStruSZS[nCntFor,3], aStruSZS[nCntFor,4] )
							EndIf
						Next nCntFor

						bWhile := { || (cAliasSZS)->(!Eof()) }

					Else

						nOrderSZS := 3
						cKeySZS   := xFilial("SZS")+SZR->ZR_CODTAB
						bWhile    := {|| !Eof() .And. SZS->ZS_FILIAL==xFilial("SZS") .And. SZS->ZS_CODTAB == SZR->ZR_CODTAB }

					Endif

				Else
					lContinua := .F.
				EndIf
			EndIf
		Else
			Help(" ",1,"NODELETA")
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Manutencao por Produto                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case MV_PAR01 == 2

		cProduto := MV_PAR02
		SB1->(dbSetOrder(1))
		If SB1->(!MsSeek(xFilial()+cProduto))
			Help(" ",1,"OMS010TP2")
			lContinua := .F.
		Else
			cDescricao := SB1->B1_DESC
		EndIf
		nOrderSZS := 2
		cKeySZS := xFilial("SZS")+cProduto
		bWhile    := {|| !Eof() .And. SZS->ZS_FILIAL==xFilial("SZS") .And. SZS->ZS_CODPRO == cProduto }

EndCase
If lContinua

	aCampos := Iif(mv_par01 == 1,{"ZS_CODTAB","ZS_DESTAB"},{"ZS_CODPRO","ZS_DESCRI","ZS_ITEM","ZS_CODTAB"})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Array aHeader.                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If mv_par01 == 2
		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek("ZS_CODTAB")
			Aadd(aHeader, { AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			"U_xOms010Vld()",;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
			nUsado++
		Endif

		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek("ZS_ITEM")
			Aadd(aHeader, {   AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
			nUsado++
		Endif

	Endif

	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SZS")
	While !Eof() .And. SX3->X3_ARQUIVO == "SZS"
		If Ascan(aCampos,AllTrim(SX3->X3_CAMPO)) == 0 .And. X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			Aadd(aHeader, {   AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
			nUsado++
		EndIf

		If SX3->X3_TIPO == "M"
			lMemo := .T.
		Endif

		dbSelectArea("SX3")
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Array aCols.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !INCLUI

		If !lQuery
			dbSelectArea(cAliasSZS)
			dbSetOrder(nOrderSZS)
			MsSeek(cKeySZS)
		Endif

		While Eval(bWhile)
			Aadd(aCols,Array(nUsado+1))

			If !lCopia
				If !lQuery
					aadd(aRecno,(cAliasSZS)->(Recno()))
				Else
					aadd(aRecno,(cAliasSZS)->SZSRECNO)
				Endif
			Endif

			For nX := 1 To nUsado
				If ( aHeader[nX,10] !=  "V" )
					aCOLS[Len(aCols)][nX] := (cAliasSZS)->(FieldGet(FieldPos(aHeader[nX,2])))

					//Andre MRC - Chamado : 366045
					//Inicializa preco de venda zerado quando opcao "copia"
					If lCopia
						aCOLS[LEN(aCols)][4]  := 0
					Endif

				Else
					aCOLS[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
				EndIf
			Next nX
			aCols[Len(aCols)][nUsado+1] := .F.
			dbSelectArea(cAliasSZS)
			dbSkip()
		EndDo

		If lQuery
			dbSelectArea(cAliasSZS)
			dbCloseArea()
			ChkFile("SZS",.F.)
			dbSelectArea("SZR")
		EndIf

	Endif

	If Empty(aCols)
		Aadd(aCols,Array(nUsado+1))
		For nX := 1 To nUsado
			If AllTrim(aHeader[nX,2]) == "ZS_ITEM"
				aCOLS[Len(aCols)][nX] := StrZero(1,Len((cAliasSZS)->ZS_ITEM))
			Else
				aCOLS[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
			EndIf
		Next nX
		aCols[Len(aCols)][nUsado+1] := .F.
	EndIf
	dbSelectArea("SZR")

	Do Case
		Case MV_PAR01 == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz o calculo automatico de dimensoes de objetos     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSize := MsAdvSize()
			AAdd( aObjects, { 100, 100, .T., .T. } )
			AAdd( aObjects, { 200, 200, .T., .T. } )
			aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
			aPosObj 	:= MsObjSize( aInfo, aObjects,.T.)

			SZS->(dbGoto(0))

			DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
			EnChoice( "SZR", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.T.,,,,,,,,, )
			oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_xOms010LO()","AllWaysTrue()","+ZS_ITEM",.T.,,1,,MAXGETDAD)
			oGetDad := oGetD
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons )
		Case MV_PAR01 == 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz o calculo automatico de dimensoes de objetos     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSize := MsAdvSize()
			AAdd( aObjects, { 100, 020, .T., .F. } )
			AAdd( aObjects, { 300, 200, .T., .T. } )
			aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ],2,2}
			aPosObj := MsObjSize( aInfo, aObjects)

			DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
			@ aPosObj[1,1],aPosObj[1,2]+005 SAY RetTitle("ZS_CODPRO") SIZE 035,009 OF oDlg PIXEL	//"Produto"
			@ aPosObj[1,1],aPosObj[1,2]+040 MSGET oGet1 VAR cProduto	PICTURE "@!" WHEN .F.	SIZE 085,009 OF oDlg PIXEL
			@ aPosObj[1,1],aPosObj[1,2]+140 MSGET oGet2 VAR cDescricao	PICTURE "@!" WHEN .F.	SIZE 150,009 OF oDlg PIXEL
			dbSelectArea("SZS")
            oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_xOms010LO()","AllWaysTrue()",,.T.,,,,MAXGETDAD)
			oGetDad := oGetD
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, If(oGetd:TudoOk(),oDlg:End(),nOpcA := 0)},{||oDlg:End()},,aButtons)
	EndCase

	If nOpcA == 1 .And. nOpc <> 2

		//Andre MRC - Chamado : 366045
		//Definindo tabela de preço como bloqueadao quando opção de alteração
		If nOpc = 4
			M->ZR_STATUS := "B"
		Endif

		// RICARDO LIMA - 12/05/15
		IF _dDatade <> M->ZR_DATADE .OR. _dHorade <> M->ZR_HORADE .OR. _dDataate <> M->ZR_DATAATE .OR. _hHoraate <> M->ZR_HORAATE
			_lAlteraPr := .T.
		ENDIF

		//Alterado por Marion em 05/02/2007 - Recalculo dos valores ao confirmar
		CrwCalPr()

		U_xOms010Gr(nOpc-2,MV_PAR01,cProduto,aRecno)
		While (GetSx8Len() > nSaveSx8 )
			ConfirmSx8()
		EndDo
		EvalTrigger()
		_aAreaSZ := GetArea() //*** Felipe
		CrwGerDA() // *** Gera ou Atualiza DA0 e DA1 *** Felipe

		//Incluido por Marion em 04/12/2007 - Projeto AEP
		GerAprov()

		// RICARDO LIMA - 12/05/15
		_lCHKCD := CHKCLIDP(M->ZR_CLIENTE,M->ZR_LOJACLI)

		IF _lCHKCD
			MsgBox("Existe mais de uma Tabela de Preço Vigente para esse Cliente, Verifique!", "Tabela de Preços", "STOP")
		ENDIF

		RestArea(_aAreaSZ)
	Else
		If nOpc <> 2
			While (GetSx8Len() > nSaveSx8 )
				RollBackSx8()
			Enddo
		Endif
	EndIf
EndIf




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a entrada da Rotina                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

MsUnLockAll()
FreeUsedCode()
SetKey(VK_F12,bSavKey)
RestArea(aArea)
Return(nOpcA)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Oms010Grv ³ Autor ³ Henry Fila            ³ Data ³ 01/04/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Gravacao da Tabela de Preco                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Grv                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao da Gravacao sendo:                               ³±±
±±³          ³       [1] Inclusao                                           ³±±
±±³          ³       [2] Alteracao                                          ³±±
±±³          ³       [3] Exclusao                                           ³±±
±±³          ³ExpN2: Tipo de Gravacao sendo:                                ³±±
±±³          ³       [1] Tabela                                             ³±±
±±³          ³       [2] Produto                                            ³±±
±±³          ³ExpC3: Codigo do Produto para gravacao por produto            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xOms010Gr(nOpcao,nTipo,cProduto,aRecno)



Local aArea     := GetArea()
Local aTabDel   := {}
Local aRegNo    := {}
Local lGravou   := .F.
Local lTravou   := .T.
Local nX        := 0
Local nY        := 0
Local nCntfor   := 0
Local nUsado    := Len(aHeader)
Local nPosTabela:= Ascan(aHeader,{|x| Alltrim(x[2]) == "ZS_CODTAB"})
Local nPItem    := Ascan(aHeader,{|x| Alltrim(x[2]) == "ZS_ITEM"})
Local bCampo 	:= {|nCPO| Field(nCPO) }
Local cItem     := Repl("0",Len(SZS->ZS_ITEM))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa buffer                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aUltResult := Nil
Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao por Tabela                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nTipo == 1 .And. nOpcao <> 3

		For nX := 1 To Len(aCols)

			Begin Transaction

			If nX == 1

				dbSelectArea("SZR")
				dbSetOrder(1)
				If MsSeek(xFilial("SZR")+M->ZR_CODTAB)
					RecLock("SZR",.F.)
				Else
					RecLock("SZR",.T.)
				EndIf
				For nCntFor := 1 TO FCount()
					FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
				Next nCntFor
				SZR->ZR_FILIAL := xFilial("SZR")
				MsUnLock()
			Endif


			lTravou := .F.
			If nX <= Len(aRecNo)
				dbSelectArea("SZS")
				dbGoto(aRecNo[nX])
				RecLock("SZS")
				lTravou := .T.
			EndIf

			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("SZS",.T.)
				EndIf
				For nY := 1 to Len(aHeader)
					If aHeader[nY][10] <> "V"
						SZS->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					EndIf
				Next nY
				cItem := Soma1(cItem,Len(SZS->ZS_ITEM))
				SZS->ZS_FILIAL := xFilial("SZS")
				SZS->ZS_CODTAB := SZR->ZR_CODTAB
				SZS->ZS_ITEM   := cItem
				MsUnLock()
				lGravou := .T.
			Else
				If lTravou
					RecLock("SZS")
					SZS->(dbDelete())
				Endif
			EndIf

			MsUnLock()

			End Transaction

		Next nX

		If !lGravou
			dbSelectArea("SZR")
			dbSetOrder(1)
			If MsSeek(xFilial("SZR")+M->ZR_CODTAB)
				RecLock("SZR")
				dbDelete()
				MsUnLock()
			EndIf
		EndIf

		//Incluido por Allan Bonfim - 12/11/09
		If ZR_STATUS = "B"
			_lAltPBD := .T.
			GerAprov()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclusao por Tabela                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case  nTipo == 1 .And. nOpcao == 3

		Begin Transaction

		dbSelectArea("SZS")
		dbSetOrder(1)
		MsSeek(xFilial("SZS")+M->ZR_CODTAB)
		While ( !Eof() .And. xFilial("SZS") == SZS->ZS_FILIAL .And. M->ZR_CODTAB == SZS->ZS_CODTAB )


			RecLock("SZS")
			dbDelete()
			MsUnLock()

			dbSelectArea("SZS")
			dbSkip()
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		dbSelectArea("PBS")
		dbSetOrder(1)
		MsSeek(xFilial("PBS")+M->ZR_CODTAB)
		While ( !Eof() .And. xFilial("PBS") == PBS->PBS_FILIAL .And. M->ZR_CODTAB == PBS->PBS_A_CODT )


			RecLock("PBS")
			dbDelete()
			MsUnLock()

			dbSelectArea("PBS")
			dbSkip()
		EndDo

		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		dbSelectArea("SZR")
		dbSetOrder(1)
		If MsSeek(xFilial("SZR")+M->ZR_CODTAB)
			RecLock("SZR",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		//End Transaction

		//Incluido por Allan Bonfim - 12/11/09
		dbSelectArea("PBD")
		dbSetOrder(1)
		If MsSeek(xFilial("PBD")+M->ZR_CODTAB)
			RecLock("PBD",.F.)
			dbDelete()
			MsUnLock()
		EndIf
		End Transaction

		//Atualizacao por Produto

	Case  nTipo == 2 .And. nOpcao <> 3

		Begin Transaction

		For nX := 1 To Len(aCols)

			//Grava SZS
			lTravou := .F.
			If nX <= Len(aRecNo)
				dbSelectArea("SZS")
				dbGoto(aRecNo[nX])
				RecLock("SZS")
				lTravou := .T.
			EndIf

			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("SZS",.T.)
				EndIf

				For nY := 1 To nUsado
					If ( aHeader[nY][10] != "V" )
						SZS->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					EndIf
				Next nY
				SZS->ZS_FILIAL := xFilial("SZS")
				SZS->ZS_CODPRO := cProduto
				MsUnlock()
			Else
				If lTravou
					dbSelectArea("SZS")
					dbSetOrder(2)
					MsSeek(xFilial()+cProduto+aCols[nX][nPosTabela]+aCols[nX][nPItem])

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se delecao armazena para verificar se deleta cabecalho       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Ascan(aTabDel,aCols[nX][nPosTabela]) == 0
						Aadd(aTabDel,aCols[nX][nPosTabela])
					Endif

					RecLock("SZS",.F.)
					dbDelete()
					MsUnlock()
				Endif
			Endif
		Next nX


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Analisa se deleta cabecalho de acordo com os deletados       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len(aTabDel)
			SZS->(dbSetOrder(3))
			If !SZS->(MsSeek(xFilial("SZS")+aTabDel[nY]))
				SZR->(DBSetOrder(1))
				If SZR->(MsSeek(xFilial("SZR")+aTabDel[nY]))
					RecLock("SZR",.F.)
					dbDelete()
					MsUnlock()
				Endif
			Endif
		Next

		End Transaction

EndCase
Return(lGravou)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Oms010LOk ³ Autor ³ Henry Fila            ³ Data ³ 01/04/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Validacao da linha Ok                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Lok())                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xOms010Lo()



Local aArea     := GetArea()
Local lRetorno  := .T.
Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="ZS_CODPRO"})
Local nPosPrcVen:= aScan(aHeader,{|x| AllTrim(x[2])=="ZS_PRCVEN"})
Local nPosTab   := aScan(aHeader,{|x| AllTrim(x[2])=="ZS_CODTAB"})
Local nUsado    := Len(aHeader)
Local nX        := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os campos obrigatorios                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !aCols[n][nUsado+1]
	Do Case
		Case nPosPrcVen == 0
			lRetorno := .F.
			Help(" ",1,"OBRIGAT",,RetTitle("ZS_CODPRO")+","+RetTitle("ZS_PRCVEN"),4)
		Case nPosProd > 0 .And. Empty(aCols[n][nPosProd])
			lRetorno := .F.
			Help(" ",1,"OBRIGAT",,RetTitle("ZS_CODPRO"),4)
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se nao ha valores duplicados                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		If nPosTab == 0
			For nX := 1 To Len(aCols)
				If nX <> N .And. !aCols[nX][nUsado+1]
					If ( nPosProd == 0 .Or. aCols[nX][nPosProd] == aCols[N][nPosProd])
						lRetorno := .F.
						Help(" ",1,"JAGRAVADO")
					EndIf
				EndIf
			Next nX
		EndIf
	EndIf

	//Alberto -20/09/13- Chamado 269197-Projeto FCI -Validacao para nao permitir a inclusao de um produto sem codigo da FCI
//---------------------------------------------
// Adriano Guedes - chamado 288862 - Solicitado exclusao deste processo de validaçao FCI por parte do Claudinei
	/*
	If lRetorno
		If nPosTab == 0
			_cMens:=""
    	    //Alberto - 24/09/13-Chamado 269197-Inclusao de parametro para data de inicio da FCI
        	_dDataFCI := GetNewPar("CE_DTFCI"	,CTOD("01/10/2013")) //Data de inicio da FCI
	        _cMesIni := StrZero( Month(_dDataFCI), 2 )
			_cAnoIni :=	StrZero( YEAR(_dDataFCI), 4 )

			_cMesCalc	:=	StrZero( Month(M->ZR_DATAATE), 2 )
			_cAnoCalc	:=	StrZero( YEAR(M->ZR_DATAATE), 4 )
        	If _cAnoCalc+_cMesCalc>= _cAnoIni+_cMesIni

				For nX := 1 To Len(aCols)
					If !aCols[nX][nUsado+1]
						If nPosProd > 0
							_cOrigem:= GetAdvFVal("SB1","B1_ORIGEM",XFILIAL("SB1")+aCols[nX][nPosProd],1,"")
							If _cOrigem='5'
								_cFCI := GetAdvFVal("CFD","CFD_FCICOD",XFILIAL("CFD")+aCols[nX][nPosProd]+_cMesCalc+_cAnoCalc,2,"")
								If empty(_cFCI)
									lRetorno := .F.
									_cMens+=ALLTRIM(aCols[nX][nPosProd])+";"
								Endif
							Endif
						EndIf
					EndIf
				Next nX
				If !empty(_cMens)
					Alert("Codigo(s) "+_cMens+" sem codigo da FCI. Entrar em contato com departamento fiscal")
				Endif
			Endif
		EndIf
	EndIf
	*/
 //--------------------------------------------
EndIf
RestArea(aArea)
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Oms010Proc ³ Autor ³Eduardo Riera          ³ Data ³03.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processamento da tabela de preco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xOms010Pro()



Local aArea     := GetArea()
Local aParam    := {}

Local cQuery    := ""
Local cArqInd   := ""
Local cCursor   := "SZS"
Local cCursorSC6:= "SC6"
Local cUltProc  := ""

Local lQuery    := .F.
Local lContinua := .F.
Local lAtualiza := .F.
Local nIndex    := 0
Local nLoop     := 0
Local nPPrUnit  := 0
Local nPPrcVen  := 0
Local nPValDesc := 0
Local nPDesc    := 0
Local nPValor   := 0

PRIVATE aHeader := {}
PRIVATE aCols   := {}
PRIVATE N       := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis de parametrizacao de lancamentos    ³
//³                                                      ³
//³ MV_PAR01 Produto inicial?                            ³
//³ MV_PAR02 Produto final  ?                            ³
//³ MV_PAR03 Grupo inicial  ?                            ³
//³ MV_PAR04 Grupo final    ?                            ³
//³ MV_PAR05 Tipo inicial   ?                            ³
//³ MV_PAR06 Tipo final     ?                            ³
//³ MV_PAR07 Tabela inicial ?                            ³
//³ MV_PAR08 Tabela final   ?                            ³
//³ MV_PAR09 Fator          ?                            ³
//³ MV_PAR10 Numero decimais?                            ³
//³ MV_PAR11 Pedido em Carteira? Sim/Nao                 ³
//³ MV_PAR12 Reaplicar fator?                            ³
//³ MV_PAR13 Planilha       ?                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva parametros da rotina                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParam := {}
For nLoop := 1 To 20
	AAdd( aParam, &( "MV_PAR" + StrZero( nLoop, 2 ) ) )
Next nLoop
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a atualizacao da tabela de preco             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SZS")
dbSetOrder(1)

If TcSrvType()<>"AS/400"
	cCursor:= "U_xOms010Re"
	lQuery := .T.
	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("SZS")+" SZS,"
	cQuery += RetSqlName("SB1")+" SB1 "
	cQuery += "WHERE SZS.ZS_FILIAL='"+xFilial("SZS")+"' AND "
	cQuery += "SZS.ZS_CODPRO >= '"+MV_PAR01+"' AND "
	cQuery += "SZS.ZS_CODPRO <= '"+MV_PAR02+"' AND "
	cQuery += "SZS.ZS_CODTAB >= '"+MV_PAR07+"' AND "
	cQuery += "SZS.ZS_CODTAB <= '"+MV_PAR08+"' AND "
	cQuery += "SZS.D_E_L_E_T_=' ' AND "
	cQuery += "SB1.B1_COD = SZS.ZS_CODPRO AND "
	cQuery += "SB1.B1_FILIAL='"+xFilial("SB1")+"' AND "
	cQuery += "SB1.B1_GRUPO>='"+MV_PAR03+"' AND "
	cQuery += "SB1.B1_GRUPO<='"+MV_PAR04+"' AND "
	cQuery += "SB1.B1_TIPO>='"+MV_PAR05+"' AND "
	cQuery += "SB1.B1_TIPO<='"+MV_PAR06+"' AND "
	cQuery += "SB1.B1_MSBLQL <> '1' AND "
	cQuery += "SB1.D_E_L_E_T_=' ' "
	cQuery += "ORDER BY "+SqlOrder(SZS->(IndexKey()))

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCursor,.T.,.T.)

Else

	cArqInd := CriaTrab(,.F.)

	cQuery := "ZS_FILIAL=='"+xFilial("SZS")+"' .AND. "
	cQuery += "ZS_CODPRO>='"+MV_PAR01+"' .AND. "
	cQuery += "ZS_CODPRO<='"+MV_PAR02+"' .AND. "
	cQuery += "ZS_CODTAB>='"+MV_PAR07+"' .AND. "
	cQuery += "ZS_CODTAB<='"+MV_PAR08+"'"

	IndRegua("SZS",cArqInd,IndexKey(),,cQuery)
	nIndex := RetIndex("SZS")

	dbSetIndex(cArqInd+OrdBagExt())

	dbSetOrder(nIndex+1)
	dbGotop()

EndIf

ProcRegua(SZS->(LastRec()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis de parametrizacao de lancamentos    ³
//³                                                      ³
//³ MV_PAR01 Produto inicial?                            ³
//³ MV_PAR02 Produto final  ?                            ³
//³ MV_PAR03 Grupo inicial  ?                            ³
//³ MV_PAR04 Grupo final    ?                            ³
//³ MV_PAR05 Tipo inicial   ?                            ³
//³ MV_PAR06 Tipo final     ?                            ³
//³ MV_PAR07 Tabela inicial ?                            ³
//³ MV_PAR08 Tabela final   ?                            ³
//³ MV_PAR09 Fator          ?                            ³
//³ MV_PAR10 Numero decimais?                            ³
//³ MV_PAR11 Pedido em Carteira? Sim/Nao                 ³
//³ MV_PAR12 Reaplicar fator?                            ³
//³ MV_PAR13 Planilha       ?                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva parametros da rotina                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aParam := {}
For nLoop := 1 To 20
	AAdd( aParam, &( "MV_PAR" + StrZero( nLoop, 2 ) ) )
Next nLoop

dbSelectArea(cCursor)
While ( !Eof() )
	lContinua := .F.
	If !lQuery
		If 	(cCursor)->ZS_CODPRO >= aParam[1] .And.;
			(cCursor)->ZS_CODPRO <= aParam[2] .And.;
			(cCursor)->ZS_CODTAB >= aParam[7] .And.;
			(cCursor)->ZS_CODTAB <= aPAram[8]

			dbSelectArea("SB1")
			dbSetOrder(1)
			If MsSeek(xFilial("SB1")+(cCursor)->ZS_CODPRO)
				If 	SB1->B1_GRUPO >= aParam[3] .And. ;
					SB1->B1_GRUPO <= aParam[4] .And. ;
					SB1->B1_TIPO >= aParam[5] .And. ;
					SB1->B1_TIPO <= aParam[6]

					lContinua := .T.
				EndIf
			EndIf
		EndIf
	Else
		lContinua := .T.
	EndIf
	If lContinua
		If (cCursor)->ZS_CODTAB+(cCursor)->ZS_CODPRO==cUltProc
			lContinua := .F.
		EndIf
	EndIf
	If lContinua
		U_xMaRejTabPrc((cCursor)->ZS_CODTAB,(cCursor)->ZS_CODPRO,aParam[9],aParam[10],aParam[12]==1, aParam[13])
		lAtualiza := .T.
	EndIf
	cUltProc := (cCursor)->ZS_CODTAB+(cCursor)->ZS_CODPRO
	dbSelectArea(cCursor)
	dbSkip()
	IncProc(OemtoAnsi(STR0011)+": "+(cCursor)->ZS_CODTAB)
EndDo
If lQuery
	dbSelectarea(cCursor)
	dbCloseArea()
	dbSelectArea("SZS")
Else
	dbSelectArea("SZS")
	RetIndex("SZS")
	Ferase(cArqInd+OrdBagExt())
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a atualizacao dos pedidos de venda           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aParam[11] == 1 .And. lAtualiza
	ProcRegua(SC6->(LastRec()))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do aHeader para utilizacao da funcoes do PV  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SC6")
	While ( !Eof() .And. (SX3->X3_ARQUIVO == "SC6") )
		If ( X3USO(SX3->X3_USADO) .And.;
			!(	Trim(SX3->X3_CAMPO) == "C6_NUM" ) 	.And.;
			Trim(SX3->X3_CAMPO) <> "C6_QTDEMP" 	.And.;
			Trim(SX3->X3_CAMPO) <> "C6_QTDENT" 	.And.;
			cNivel >= SX3->X3_NIVEL )
			Aadd(aHeader,{ TRIM(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo

	dbSelectArea("SC6")
	dbSetOrder(1)
	#IFDEF TOP
		lQuery := .T.
		cCursorSC6 := "U_xOMS010RE"
		cQuery := "SELECT SC6.C6_NUM,SC6.C6_FILIAL,SC6.R_E_C_N_O_ SC6RECNO,SC5.R_E_C_N_O_ SC5RECNO "
		cQuery += "FROM "+RetSqlName("SC6")+" SC6, "
		cQuery += RetSqlName("SB1")+" SB1, "
		cQuery += RetSqlName("SC5")+" SC5  "
		cQuery += "WHERE SC6.C6_FILIAL='"+xFilial("SC6")+"' AND "
		cQuery += "SC6.C6_QTDVEN-SC6.C6_QTDENT>0 AND "
		cQuery += "SC6.C6_BLQ NOT IN ('R ') AND "
		cQuery += "SC6.C6_PRUNIT <> 0 AND "
		cQuery += "SC6.C6_PRODUTO>='"+aParam[01]+"' AND "
		cQuery += "SC6.C6_PRODUTO<='"+aParam[02]+"' AND "
		cQuery += "SC6.D_E_L_E_T_ = ' ' AND "
		cQuery += "SB1.B1_FILIAL='"+xFilial("SB1")+"' AND "
		cQuery += "SB1.B1_COD = SC6.C6_PRODUTO AND "
		cQuery += "SB1.B1_GRUPO>='"+aParam[03]+"' AND "
		cQuery += "SB1.B1_GRUPO<='"+aParam[04]+"' AND "
		cQuery += "SB1.B1_TIPO>='"+aParam[05]+"' AND "
		cQuery += "SB1.B1_TIPO<='"+aParam[06]+"' AND "
		cQuery += "SB1.B1_MSBLQL <> '1' AND " // Ricardo Lima - 19/05/17
		cQuery += "SB1.D_E_L_E_T_ = ' ' AND "
		cQuery += "SC5.C5_FILIAL='"+xFilial("SC5")+"' AND "
		cQuery += "SC5.C5_NUM = SC6.C6_NUM AND "
		cQuery += "SC5.C5_TABELA>='"+aParam[07]+"' AND "
		cQuery += "SC5.C5_TABELA<='"+aParam[08]+"' AND "
		cQuery += "SC5.C5_TIPO NOT IN ('C','I','P') AND "
		cQuery += "SC5.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCursorSC6)
	#ELSE
		MsSeek(xFilial("SC6"))
	#ENDIF
	While !Eof() .And. xFilial("SC6") == (cCursorSC6)->C6_FILIAL
		lAtualiza := .F.
		If !lQuery
			If (cCursorSC6)->C6_BLQ <> 'R  ' .And.;
				(cCursorSC6)->C6_PRUNIT <> 0 .And.;
				(cCursorSC6)->C6_QTDVEN-(cCursorSC6)->C6_QTDENT > 0 .And.;
				(cCursorSC6)->C6_PRODUTO >= aParam[01] .And.;
				(cCursorSC6)->C6_PRODUTO <= aParam[02]
				SB1->(dbSetOrder(1))
				SB1->(MsSeek(xFilial("SB1")+(cCurSorSC6)->C6_PRODUTO))
				SC5->(dbSetOrder(1))
				SC5->(MsSeek(xFilial("SC5")+(cCurSorSC6)->C6_NUM))
				If !SC5->C5_TIPO $ "CIP" .And.;
					SB1->B1_GRUPO >= aParam[03] .And.;
					SB1->B1_GRUPO <= aParam[04] .And.;
					SB1->B1_TIPO >= aParam[05] .And.;
					SB1->B1_TIPO <= aParam[06] .And.;
					SC5->C5_TABELA >= aParam[07] .And.;
					SC5->C5_TABELA <= aParam[08]
					lAtualiza := .T.
				EndIf
			EndIf
		Else
			SC5->(MsGoto((cCursorSC6)->SC5RECNO))
			SC6->(MsGoto((cCursorSC6)->SC6RECNO))
			lAtualiza := .T.
		EndIf
		If lAtualiza
			Begin Transaction
			If RecLock("SC5")
				RegToMemory("SC5",.F.,.F.)
				If RecLock("SC6")
					aCols := {}
					aadd(aCols,Array(Len(aHeader)+1))
					aCols[1][Len(aHeader)+1] := .F.
					For nLoop := 1 To Len(aHeader)
						Do Case
							Case AllTrim(aHeader[nLoop][2]) == "C6_PRUNIT"
								nPPrUnit := nLoop
							Case AllTrim(aHeader[nLoop][2]) == "C6_PRCVEN"
								nPPrcVen := nLoop
							Case AllTrim(aHeader[nLoop][2]) == "C6_VALDESC"
								nPValDesc := nLoop
							Case AllTrim(aHeader[nLoop][2]) == "C6_DESCONT"
								nPDesc := nLoop
							Case AllTrim(aHeader[nLoop][2]) == "C6_VALOR"
								nPValor:= nLoop
						EndCase
						If aHeader[nLoop][10] <> "V"
							aCols[1][nLoop] := SC6->(FieldGet(FieldPos(aHeader[nLoop][2])))
						Endif
					Next nLoop
					M->C6_PRUNIT := U_xMaTabPrVen(SC5->C5_TABELA,SC6->C6_PRODUTO,1,SC5->C5_CLIENTE,SC5->C5_LOJACLI,SC5->C5_MOEDA,SC5->C5_EMISSAO)
					A410MultT("C6_PRUNIT",M->C6_PRUNIT)
					aCols[1][nPPrunit] := M->C6_PRUNIT
					SC6->C6_PRUNIT     := aCols[1][nPPrUnit]
					SC6->C6_PRCVEN     := aCols[1][nPPrcVen]
					SC6->C6_VALDESC    := aCols[1][nPValDesc]
					SC6->C6_DESCONT    := aCols[1][nPDesc]
					SC6->C6_VALOR      := aCols[1][nPValor]
				EndIf
			EndIf
			End Transaction
		EndIf
		dbSelectArea(cCursorSC6)
		dbSkip()
		IncProc(OemtoAnsi(STR0014)+": "+(cCursorSC6)->C6_NUM) //"Pedido"
	EndDo
	If lQuery
		dbSelectArea(cCursorSC6)
		dbCloseArea()
		dbSelectArea("SC6")
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaRejTabPrc³ Autor ³ Eduardo Riera         ³ Data ³07.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de reajuste da tabela de preco                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Numerico (Preco de Venda)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
±±³          ³ExpC2: Codigo do Produto                                    ³±±
±±³          ³ExpN3: Fator                                                ³±±
±±³          ³ExpN4: Decimais a serem consideradas                        ³±±
±±³          ³ExpL5: Aplica fator no preco base para calculo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xMaRejTabPrc(cCodTab,cCodPro,nFator,nDecimais,lFator,cPlanilha)



Local aArea    := GetArea()
Local aAreaSZR := SZR->(GetArea())
Local aAreaSZS := SZS->(GetArea())
Local nBase    := 0
Local nPrcAnt  := 0
Local lPReaj   := ExistBlock("OS010REJ")


DEFAULT nDecimais := TamSx3("ZS_PRCVEN")[2]
DEFAULT lFator    := .F.
DEFAULT cPlanilha := ""

If !Empty(cPlanilha)
	Pergunte("MTC010",.F.)
Endif

dbSelectArea("SZS")
dbSetOrder(1)
If MsSeek(xFilial("SZS")+cCodTab+cCodPro)

	While !Eof() .And. SZS->ZS_FILIAL == xFilial("SZS") .And.;
		SZS->ZS_CODTAB == cCodTab .And. SZS->ZS_CODPRO == cCodPro

		Begin Transaction

		nBase   := SZS->ZS_PRCVEN
		nPrcAnt := SZS->ZS_PRCVEN

		If lFator
			dbSelectArea("SB1")
			dbSetOrder(1)
			If MsSeek(xFilial("SB1")+cCodPro)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza pela planilha de formacao de precos          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cPlanilha)
					nBase := U_xMaPrcPlan(cCodPro,cPlanilha)
				Else
					nBase := SB1->B1_PRV1
				EndIf

			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza pela planilha de formacao de precos          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cPlanilha)
				nBase := U_xMaPrcPlan(cCodPro,cPlanilha)
			EndIf
		EndIf

		RecLock("SZS")
		SZS->ZS_PRCVEN := If(nFator > 0, NoRound(nBase * nFator,nDecimais), nBase )
		MsUnLock()

		End Transaction

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para atualizacao de precos           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lPReaj
			ExecBlock("OS010REJ",.F.,.F.,{nPrcAnt, SZS->ZS_PRCVEN})
		Endif

		dbSelectArea("SZS")
		dbSkip()
	EndDo

EndIf

If !Empty(cPlanilha)
	Pergunte("OMS010",.F.)
Endif

RestArea(aAreaSZS)
RestArea(aAreaSZR)
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaPrcPlan  ³ Autor ³Henry Fila             ³ Data ³03.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca preco de acordo com a planilha de precos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Produto                                              ³±±
±±³          ³ExpC2: Planilha                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Preco                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function xMaPrcPlan(cProduto,cPlanilha)



Local nPreco := 0
Local aArray := {}
Local nX     := 0

Private cArqMemo   := cPlanilha
Private lDirecao   := .T.
Private nQualCusto := 1
Private cProg      := "R430"

If !Empty(cPlanilha)
	SB1->(dbSetOrder(1))
	If SB1->(MsSeek(xFilial("SB1")+cProduto))
		cArqMemo := cPlanilha
		aArray   := MC010Forma("SB1",SB1->(RecNo()),98)
	Endif
Endif

If ValType(aArray) <> "A"
	aArray := {}
Endif

For nX := 1 To Len(aArray)
	nPos  := At("#",aArray[nX][3])
	If nPos > 0
		nPreco := aArray[nX][6]
	EndIf
Next nX

Return(nPreco)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MATABPRVEN ³ Autor ³ Henry Fila            ³ Data ³ 20.04.00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trazer preco de venda de acordo com a qtde      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Numerico (Preco de Venda)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
±±³          ³ExpC2: Codigo do Produto                                    ³±±
±±³          ³ExpN3: Quantidade                                           ³±±
±±³          ³ExpC4: Cliente                                              ³±±
±±³          ³ExpC5: Loja                                                 ³±±
±±³          ³ExpN6: Moeda a ser retornada                                ³±±
±±³          ³ExpN7: Tipo                                                 ³±±
±±³          ³       1 = Preco (Default)                                  ³±±
±±³          ³       2 = Fator de acrescimo ou desconto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xMaTabPrVen(cTabPreco,cProduto,nQtde,cCliente,cLoja,nMoeda,dDataVld,nTipo)



Static cMvEstado
Static cMvNorte

Local aArea     := GetArea()
Local aAreaSB1  := SB1->(GetArea())
Local aStruSZS  := {}

Local cTpOper   := ""
Local cQuery    := ""
Local cAliasSZS := "SZS"

Local nPrcVen   := 0
Local nResult   := 0
Local nMoedaTab := 1
Local nScan     := 0
Local nY        := 0
Local cMascara  := SuperGetMv("MV_MASCGRD")
Local nTamProd  := Len(SB1->B1_COD)
Local nFator    := 0

Local lUltResult:= .T.
Local lQuery    := .F.
Local lProcessa := .F.
Local lGrade    := MaGrade()
Local lGradeReal:= .F.
Local lPrcSZS   := .F.

DEFAULT cMvEstado := GetMv("MV_ESTADO")
DEFAULT cMvNorte  := GetMv("MV_NORTE")
DEFAULT nMoeda    := 1
DEFAULT aUltResult:= {}
DEFAULT dDataVld  := dDataBase
DEFAULT nTipo     := 1

If lGrade .And.	MatGrdPrrf(@cProduto)
	nTamProd := Val(Substr(cMascara,1,2))
	lGradeReal:= .T.
Endif

nScan := aScan(aUltResult,{|x| x[1] == cTabPreco .And.;
x[2] == cProduto .And.;
x[3] == nQtde .And.;
x[4] == cCliente .And.;
x[5] == cLoja .And.;
x[6] == nMoeda .And.;
x[7] == cFilAnt})

If nScan == 0

	If !(Empty(cCliente) .And. nQtde == 0 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acho o tipo de operacao para busca do preco de venda³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA1")
		dbSetOrder(1)
		If MsSeek(xFilial("SA1")+cCliente+cLoja)
			Do Case
				Case SA1->A1_EST == cMvEstado
					cTpOper := "1"
				Case SA1->A1_EST != cMvEstado
					If (SA1->A1_EST $ cMvNorte) .And. !(cMvEstado $ cMvNorte)
						cTpOper := "3"
					Else
						cTpOper := "2"
					EndIf
			EndCase
		EndIf
	Endif

	dbSelectarea("SZS")
	dbSetOrder(1)

	If TcSrvType() <> "AS/400"
		lQuery    := .T.
		cAliasSZS := "QRYSZS"
		aStruSZS  := SZS->(dbStruct())

		cQuery := "SELECT * "
		cQuery += "FROM "+RetSqlName("SZS")+ " SZS "
		cQuery += "WHERE "
		cQuery += "ZS_FILIAL = '"+xFilial("SZS")+"' AND "
		cQuery += "ZS_CODTAB = '"+cTabPreco+"' AND "

		If lGradeReal
			cQuery += "ZS_CODPRO LIKE '"+cProduto+"%' AND "
		Else
			cQuery += "ZS_CODPRO = '"+cProduto+"' AND "
		Endif

		cQuery += "SZS.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY "+SqlOrder(SZS->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSZS,.T.,.T.)

		For nY := 1 To Len(aStruSZS)
			If aStruSZS[nY][2]<>"C"
				TcSetField(cAliasSZS,aStruSZS[nY][1],aStruSZS[nY][2],aStruSZS[nY][3],aStruSZS[nY][4])
			EndIf
		Next nY

		If (cAliasSZS)->(!Eof())
			lProcessa := .T.
		Endif

	Else

		dbSelectarea("SZS")
		dbSetOrder(1)
		If MsSeek(xFilial("SZS")+ cTabPreco + cProduto)
			lProcessa := .T.
		Endif


	Endif


	If lProcessa

		If nQtde == 0 .And. Empty(cCliente)
			nPrcVen   := (cAliasSZS)->ZS_PRCVEN

			lPrcSZS   := .T.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busco o preco e analiso a qtde de acordo com a faixa³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAliasSZS)
			While (cAliasSZS)->(!Eof()) .And. (cAliasSZS)->ZS_FILIAL == xFilial("SZS") .And.;
				(cAliasSZS)->ZS_CODTAB == cTabPreco .And.;
				Left((cAliasSZS)->ZS_CODPRO,nTamProd) ==  cProduto

				dbSelectArea(cAliasSZS)
				dbSkip()
			Enddo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Somente atualiza com o SB1 caso nao tenha achado nenhuma tabela    ³
			//³caso contrario retornara o preco zerado                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If nTipo == 1
				If nPrcVen == 0 .And. !lPrcSZS
					dbSelectArea("SB1")
					dbSetOrder(1)
					If MsSeek(xFilial("SB1")+cProduto)
						nPrcVen := SB1->B1_PRV1
					EndIf
					lUltResult := .F.
				Endif
			Endif

		EndIf
	Else
		If nTipo == 1
			dbSelectArea("SB1")
			dbSetOrder(1)
			If MsSeek(xFilial("SB1")+cProduto)
				nPrcVen := SB1->B1_PRV1
			EndIf
		Endif
		lUltResult := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o tipo for para trazer preco converte para a moeda    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	nFator := Iif( nFator == 0, 1, nFator )

	If nTipo == 1
		nResult := xMoeda(nPrcVen,nMoedaTab,nMoeda,,TamSx3("D2_PRCVEN")[2])
	Else
		nResult	:= nFator
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda os ultimos resultados                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUltResult
		aadd(aUltResult,{cTabPreco,cProduto,nQtde,cCliente,cLoja,nMoeda,cFilAnt,nResult,nFator})
		If Len(aUltResult) > MAXSAVERESULT
			aUltResult := aDel(aUltResult,1)
			aUltResult := aSize(aUltResult,MAXSAVERESULT)
		EndIf
	EndIf
Else

	If nTipo == 1
		nResult := aUltResult[nScan][8]
	Else
		nResult := aUltResult[nScan][9]
	Endif
EndIf

If lQuery
	dbSelectArea(cAliasSZS)
	dbCloseArea()
	dbSelectArea("SZS")
Endif

RestArea(aAreaSB1)
RestArea(aArea)
Return(nResult)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaVldTabPrc³ Autor ³Eduardo Riera          ³ Data ³03.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da tabela de precos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Tabela valida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
±±³          ³ExpC2: Condicao de Pagamento                                ³±±
±±³          ³ExpN3: Help                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xMaVldTabPrc(cCodTab,cCondPag,cHelp,dDataVld)

Local aArea   := GetArea()
Local lValido := .T.

DEFAULT dDataVld := dDataBase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a vigencia da tabela de precos                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SZR")
dbSetOrder(1)
If MsSeek(xFilial("SZR")+cCodTab)
	If !( SubtHoras(dDataVld,Time(),If(Empty(SZR->ZR_DATAATE),dDataVld,SZR->ZR_DATAATE),SZR->ZR_HORAATE) > 0 .And.;
		SubtHoras(SZR->ZR_DATADE,SZR->ZR_HORADE,dDataVld,Time()) > 0 )
		If Empty(cHelp)
			Help(" ",1,"OMSTABPRC1")
		Else
			cHelp := "OMSTABPRC1"
		EndIf
		lValido := .F.
	Else
		If !Empty(cCondPag) .And. !Empty(SZR->ZR_CONDPAG) .And. cCondPag <> SZR->ZR_CONDPAG
			If Empty(cHelp)
				Help(" ",1,"OMSTABPRC2")
			Else
				cHelp := "OMSTABPRC2"
			EndIf
			lValido := .F.
		EndIf
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a tabela nao esta em branco e nao e' tabela 1              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cCodTab) .And. cCodTab <> PadR( "1", Len( SZR->ZR_CODTAB ) )
		If Empty(cHelp)
			Help(" ",1,"REGNOIS")
		Else
			cHelp := "REGNOIS"
		EndIf
		lValido := .F.
	EndIf
EndIf
RestArea(aArea)
Return(lValido)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Oms010Hora ³ Autor ³Henry Fila             ³ Data ³30.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao das horas no cabecalho da tabela de precos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xOms010Hora()

Local lRet := .T.

If !Empty( M->ZR_DATAATE ) .And. ( M->ZR_DATADE == M->ZR_DATAATE ) .And.;
	!Empty(M->ZR_HORAATE)

	If M->ZR_HORAATE < M->ZR_HORADE
		Help(" ",1,"U_xOMS010HORA")
		lRet := .F.
	Endif
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MaReleTabPrcºAutor  ³Marcelo Kotaki    º Data ³  11/26/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Essa funcao limpa o conteudo do array com os precos da      º±±
±±º          ³ultima tabela de preco                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

user function xMaReleTabPrc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa buffer                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aUltResult := Nil

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os010CanDel³ Autor ³Henry Fila             ³ Data ³07.04.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a tabela de precos pode ser excluida            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. (pode ser excluida) ou .F. (nao pode                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Codigo da tabela                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ J.Francisco  ³17/01/11   ³ Projeto Produtos Novos  A024-10            ³±±
±±³          ³               ³ Correcao de validacao de exclusao          ³±±
±±³          ³               ³ Utilizando tabela SC5                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
user function xOs010CanDel(cCodTab,_cCliente)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cAliasACO := "ACO"
Local cAliasACQ := "ACQ"
Local cAliasACT := "ACT"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _cAliasSC5 := "SC5"

Local lRet      := .T.

#IFDEF TOP
	Local cQuery    := ""
#ENDIF

#IFDEF TOP

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de desconto                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	lQuery    := .T.
	cAliasACO := "QRYACO"

	cQuery    := "SELECT COUNT(*) QTDREC FROM "
	cQuery    += RetSqlName("ACO")+ " ACO "
	cQuery    += " WHERE "
	cQuery    += "( ACO_FILIAL ='"+xFilial("ACO")+"' AND "
	cQuery    += "ACO_CODTAB = '"+cCodTab+"' AND "
	cQuery    += "ACO.D_E_L_E_T_ = ' ' ) "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasACO,.T.,.T.)

	If (cAliasACO)->QTDREC > 0
		lRet := .F.
	Endif

	(cAliasACO)->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		_cAliasSC5 := "QRYSC5"
		_cQuery    := "SELECT COUNT(*) QTDREC FROM "
		_cQuery    += RetSqlName("SC5")+ " SC5 "
		_cQuery    += " WHERE "
		_cQuery    += "( C5_FILIAL ='"+xFilial("SC5")+"' AND "
		_cQuery    += "C5_TABELA = '"+cCodTab+"' AND "
		_cQuery    += "SC5.D_E_L_E_T_ = ' ' ) "
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),_cAliasSC5,.T.,.T.)

		If (_cAliasSC5)->QTDREC > 0
			lRet := .F.
		Endif

		(_cAliasSC5)->(dbCloseArea())

	Endif

	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de bonificacao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lRet

		cAliasACQ := "QRYACQ"

		cQuery    := "SELECT COUNT(*) QTDREC FROM "
		cQuery    += RetSqlName("ACQ")+ " ACQ "
		cQuery    += " WHERE "
		cQuery    += "( ACQ_FILIAL ='"+xFilial("ACQ")+"' AND "
		cQuery    += "ACQ_CODTAB = '"+cCodTab+"' AND "
		cQuery    += "ACQ.D_E_L_E_T_ = ' ' ) "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasACQ,.T.,.T.)

		If (cAliasACQ)->QTDREC > 0
			lRet := .F.
		Endif

		(cAliasACQ)->(dbCloseArea())

	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de negocio                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet

		cAliasACT := "QRYACT"

		cQuery    := "SELECT COUNT(*) QTDREC FROM "
		cQuery    += RetSqlName("ACT")+ " ACT "
		cQuery    += " WHERE "
		cQuery    += "( ACT_FILIAL ='"+xFilial("ACT")+"' AND "
		cQuery    += "ACT_CODTAB = '"+cCodTab+"' AND "
		cQuery    += "ACT.D_E_L_E_T_ = ' ' ) "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasACT,.T.,.T.)

		If (cAliasACT)->QTDREC > 0
			lRet := .F.
		Endif

		(cAliasACT)->(dbCloseArea())

	Endif


#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de desconto                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	(cAliasACO)->(dbSetOrder(1))
	(cAliasACO)->(MsSeek(xFilial("ACO")))

	While (cAliasACO)->(!Eof()) .And. (cAliasACO)->ACO_FILIAL == xFilial("ACO") .And. lRet


		If (cAliasACO)->ACO_CODTAB == cCodTab
			lRet := .F.
		Endif

		ACO->(dbSkip())

	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ J.Francisco  ³17/01/11³ Projeto Produtos Novos  A024-10   			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	(_cAliasSC5)->(dbSetOrder(3))
	(_cAliasSC5)->(MsSeek(xFilial("SC5")))

	While (_cAliasSC5)->(!Eof()) .And. (_cAliasSC5)->C5_FILIAL == xFilial("SC5") .And. lRet .And. (_cAliasSC5)->C5_CLIENTE == _cCliente


		If (_cAliasSC5)->C5_CODTAB == cCodTab
			lRet := .F.
		Endif

		(_cAliasSC5)->(dbSkip())

	EndDo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de bonificacao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet

		(cAliasACQ)->(dbSetOrder(1))
		(cAliasACQ)->(MsSeek(xFilial("ACQ")))

		While (cAliasACQ)->(!Eof()) .And. (cAliasACQ)->ACQ_FILIAL == xFilial("ACQ") .And. lRet


			If (cAliasACQ)->ACQ_CODTAB == cCodTab
				lRet := .F.
			Endif

			ACQ->(dbSkip())

		EndDo

	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica regras de negocio                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet

		(cAliasACT)->(dbSetOrder(1))
		(cAliasACT)->(MsSeek(xFilial("ACT")))

		While (cAliasACT)->(!Eof()) .And. (cAliasACT)->ACT_FILIAL == xFilial("ACT") .And. lRet


			If (cAliasACT)->ACT_CODTAB == cCodTab
				lRet := .F.
			Endif

			ACT->(dbSkip())

		EndDo

	Endif


#ENDIF

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Oms010Vld ³ Autor ³ Henry Fila            ³ Data ³ 01/04/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da tabela quando for por produto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Oms010Vld()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function xOms010Vld()

Local aArea      := GetArea()
Local aAreaSZS   := SZS->(GetArea())
Local aAreaSZR   := SZR->(GetArea())
Local aItens     := {}

Local cItem      := ""

Local nX         := 0
Local nPosCod    := Ascan(aHeader,{|x| Alltrim(x[2]) == "ZS_CODTAB"})
Local nPosTabela := Ascan(aHeader,{|x| Alltrim(x[2]) == "ZS_DESTAB"})
Local nPosItem   := Ascan(aHeader,{|x| Alltrim(x[2]) == "ZS_ITEM"})
Local lRet       := .T.

SB1->(dbSetOrder(1))
If SB1->(MsSeek(xFilial("SB1")+mv_par02))
	//felipe	aCols[n][nPosPrc] := SB1->B1_PRV1
Endif

SZR->(dbsetOrder(1))
If SZR->(MsSeek(xFilial("SZR")+M->ZS_CODTAB))
	aCols[n][nPosTabela] := SZR->ZR_DESCRI

	SZS->(dbSetORder(3))
	MsSeek(xFilial("SZS")+M->ZS_CODTAB+"ZZZZ",.T.)
	dbSkip(-1)
	cItem := Soma1(SZS->ZS_ITEM)

	If aScan(aCols,{|x| Upper(Alltrim(x[nPosCod])) == M->ZS_CODTAB})	> 0

		For nX := 1 to Len(aCols)
			If !aCols[nX][Len(aHeader)+1]
				If aCols[nX][nPosCod] == M->ZS_CODTAB .And. n <> nX
					Aadd(aItens,aCols[nX][nPosItem])
				Endif
			Endif
		Next nX

		If Len(aItens) > 0
			aItens := aSort(aItens)
			cItem  := Soma1(aItens[Len(aItens)])
		Endif
	Endif

	aCols[n][nPosItem] := cItem

Else
	Help(" ",1,"REGNOIS")
	lRet := .F.
Endif

RestArea(aAreaSZR)
RestArea(aAreaSZS)
RestArea(aArea)

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CrwCalPr ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/05/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula os precos e atualiza na Acols                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CrwCalPr()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J.Francisco   ³17/01/11³      ³ alterado Projeto Produtos Novos  A024-10 ³±±
±±³              ³        ³      ³ chamado 208014                           ³±±
±±³ J.Francisco  ³24/01/11³ Correcao da Rotina CrwCalPr pois o Botao		³±±
±±³              ³        ³ Nao estava sendo executado corretamente         ³±±
±±³              ³        ³ Chamado : 208014 Projeto A024/10                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CrwCalPr()

_cAlias  := GetArea()
_cFil    := xFilial()
_cCodTab := M->ZR_CODTAB
//Alberto - 11/05/11 - Projeto PIS/COFINS SPED.
//_cCodTes := M->ZR_A_TES
_cCodRejA:=""
_cCodRejP:=""
_cCodRejI:=""
_cRejPISP:=""
_cRejCOFP:=""
_cRejPISA:=""
_cRejCOFA:=""
_cRejPISI:=""
_cRejCOFI:=""
_n       := 1

For _nCont := 1 to Len(aCols)
	_cPosCod  := aScan(aHeader,{|x| Alltrim(x[2])=="ZS_CODPRO"})
	_cCodPro  := aCols[_n,_cPosCod]
	//Alberto - 11/05/11 - Projeto PIS/COFINS SPED.
	_cGrupo   := Posicione("SB1",1,xFilial("SB1")+_cCodPro, "B1_GRUPO")
	_cPauta   := Posicione("SBM",1,xFilial("SBM")+_cGrupo, "BM_A_PCPTA")

	 // RICARDO LIMA - 11/04/16
	if M->ZR_A_VLIS = "S"
	 _cPauta := 'I'
	endif

	If !ALLTRIM(SB1->B1_TIPO) $ "ME/AF"
		If _cPauta == 'S'
			_cCodTes := M->ZR_A_TES1   //TES com PIS/COFINS por pauta
			If empty(_cCodTES)
				_cCodRejP+=ALLTRIM(_cCodPro)+","
			Endif
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
			If !_cCstPIS $ GetMv("CE_CSTPISP")
				_cRejPISP:= _cCstPIS
			Endif
			If !_cCstCOF $ GetMv("CE_CSTCOFP")
				_cRejCOFP:= _cCstCOF
			Endif

			//Felipe Geraldo - 25/04/12 - Tratamento para PIS/COFINS Isento
		ElseIf _cPauta == 'I'
			_cCodTes := M->ZR_A_TES2   //TES com Isencao de PIS/COFINS
			If empty(_cCodTES)
				_cCodRejI+=ALLTRIM(_cCodPro)+","
			Endif
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
			If !_cCstPIS $ GetMv("CE_CSTPISI")
				_cRejPISI:= _cCstPIS
			Endif
			If !_cCstCOF $ GetMv("CE_CSTCOFI")
				_cRejCOFI:= _cCstCOF
			Endif

		Else
			_cCodTes := M->ZR_A_TES    //TES com PIS/COFINS por aliquota
			If empty(_cCodTES)
				_cCodRejA+=ALLTRIM(_cCodPro)+","
			Endif
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF   := Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
			If !_cCstPIS $ GetMv("CE_CSTPISA")
				_cRejPISA:= _cCstPIS
			Endif
			If !_cCstCOF $ GetMv("CE_CSTCOFA")
				_cRejCOFA:= _cCstCOF
			Endif
		Endif
	Endif

	//Felipe Geraldo - 25/04/12 - Tratamento para PIS/COFINS Isento
	If !empty(_cCodTes) .and. empty(_cRejPISP) .and. empty(_cRejCOFP) .and. empty(_cRejPISA) .and. empty(_cRejCOFA) .and. empty(_cRejPISI) .and. empty(_cRejCOFI)
		_nPrcVen  := U_CRWFAT04(_cCodPro,_cCodTes)
	Else
		_nPrcVen  := 0
	Endif
	aCols[_n,4]    := _nPrcVen
	_n++
Next
If !empty(_cCodRejP)
	MsgAlert("Os produtos "+_cCodRejP+" utilizam calculo do PIS/COFINS por pauta e o campo TES Pauta nao esta preenchido. !")
Endif
If !empty(_cCodRejA)
	MsgAlert("Os produtos "+_cCodRejA+" utilizam calculo do PIS/COFINS por aliquota e o campo TES Aliquota nao esta preenchido. !")
Endif

//Felipe Geraldo - 25/04/12 - Tratamento para PIS/COFINS Isento
If !empty(_cCodRejI)
	MsgAlert("O(s) grupo(s) do(s) produto(s) "+_cCodRejI+" são isentos do calculo do PIS/COFINS e o campo TES Isento não está preenchido. !")
Endif

//Verifica se o campo de situacao tribuaria  eh valido
If !empty(_cRejPISP)
	MsgAlert("TES de Pauta utilizado invalido.Codigo de situacao tributaria do PIS("+_cRejPISP+") nao esta correto. ")
Endif
If !empty(_cRejCOFP)
	MsgAlert("TES de Pauta utilizado invalido.Codigo de situacao tributaria do COFINS("+_cRejCOFP+") nao esta correto")
Endif
If !empty(_cRejPISA)
	MsgAlert("TES de aliquota utilizado invalido.Codigo de situacao tributaria do PIS("+_cRejPISA+") nao esta correto")
Endif
If !empty(_cRejCOFA)
	MsgAlert("TES de aliquota utilizado invalido.Codigo de situacao tributaria do COFINS("+_cRejCOFA+") nao esta correto")
Endif

//Felipe Geraldo - 25/04/12 - Tratamento para PIS/COFINS Isento
If !empty(_cRejPISI)
	MsgAlert("TES Isento utilizado inválido. Código de situação tributária do PIS("+_cRejPISI+") não está correto")
Endif
If !empty(_cRejCOFI)
	MsgAlert("TES Isento utilizado inválido. Código de situação tributária do COFINS("+_cRejCOFI+") nã está correto")
Endif

RestArea(_cAlias)

Return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CrwValDA ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/05/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o codigo da tabela digitada, olhando DA0 e DA1         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CrwValDA()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CrwValDA()

_aAreaAnt := GetArea()

If Inclui
	dbSelectArea("DA0")
	dbSetOrder(1)
	If dbSeek(xFilial("DA0")+M->ZR_CODTAB)
		MsgAlert("Esse codigo foi encontrado na tabela DA0. Favor alterar !")
		RestArea(_aAreaAnt)
		Return .F.
	EndIf

ElseIf Altera .AND. !_lCrwCopTab
	If M->ZR_CODTAB <> SZR->ZR_CODTAB
		MsgAlert("O codigo da tabela nao pode ser alterado. Deve ser mantido o codigo anterior!")
		RestArea(_aAreaAnt)
		Return .F.
	EndIf

ElseIf Altera .AND. _lCrwCopTab
	dbSelectArea("DA0")
	dbSetOrder(1)
	If dbSeek( xFilial("DA0") + M->ZR_CODTAB )
		MsgAlert("Esse codigo foi encontrado na tabela DA0. Favor alterar !")
		RestArea( _aAreaAnt )
		Return .F.
	EndIf
EndIf

RestArea(_aAreaAnt)
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CrwGerDA ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/05/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Integracao com as tabelas DA0 e DA1. Inclui, exclui e altera  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CrwGerDA()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CrwGerDA()

_cFil := SM0->M0_CODFIL

//If Inclui //Alex Borges - 22/05/15 - Chamado 322589
If Inclui .OR. _lCrwCopTab
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := M->ZR_CODTAB
	DA0->DA0_DESCRI := M->ZR_DESCRI
	DA0->DA0_DATDE  := M->ZR_DATADE
	DA0->DA0_HORADE := M->ZR_HORADE
	DA0->DA0_DATATE := M->ZR_DATAATE
	DA0->DA0_HORATE := M->ZR_HORAATE
	DA0->DA0_CONDPG := M->ZR_CONDPAG
	DA0->DA0_ATIVO  := "1"
	DA0->DA0_TPHORA := "1"
	DA0->DA0_A_PTX  := M->ZR_PTAX
	MsUnlock()

	For _nCont := 1 to Len(aCols)
		Reclock("DA1",.T.)
		DA1->DA1_FILIAL := xFilial("DA1")
		DA1->DA1_ITEM   := aCols[_nCont,1]
		DA1->DA1_CODTAB := M->ZR_CODTAB
		DA1->DA1_CODPRO := aCols[_nCont,2]
		DA1->DA1_PRCVEN := aCols[_nCont,4]
		DA1->DA1_ATIVO  := "1"
		DA1->DA1_TPOPER := "4"
		DA1->DA1_QTDLOT := 999999.99
		DA1->DA1_MOEDA  := 1
		MsUnlock()
	Next

ElseIf Altera .AND. !_lCrwCopTab //Funcao Altera
	DbSelectArea("DA0")
	DbSetOrder(1)
	If DbSeek(xFilial("DA0") + SZR->ZR_CODTAB)
		Reclock("DA0",.F.)
		DA0->DA0_DESCRI := M->ZR_DESCRI
		DA0->DA0_DATDE  := M->ZR_DATADE
		DA0->DA0_HORADE := M->ZR_HORADE
		DA0->DA0_DATATE := M->ZR_DATAATE
		DA0->DA0_HORATE := M->ZR_HORAATE
		DA0->DA0_CONDPG := M->ZR_CONDPAG
		DA0->DA0_ATIVO  := "1"
		DA0->DA0_TPHORA := "1"
		DA0->DA0_A_PTX  := M->ZR_PTAX
		MsUnlock()
		DbSelectArea("DA1")
		DbSetOrder(3)
		If DbSeek(xFilial("DA1") + SZR->ZR_CODTAB)
			While SZR->ZR_CODTAB = DA1->DA1_CODTAB .AND. DA1->DA1_FILIAL = _cFil
				Reclock("DA1",.F.)
				DA1->(DbDelete())
				MsUnlock()
				DbSkip()
				Loop
			End
			For _nCont := 1 to Len(aCols)
				Reclock("DA1",.T.)
				DA1->DA1_FILIAL := xFilial("DA1")
				DA1->DA1_ITEM   := aCols[_nCont,1]
				DA1->DA1_CODTAB := SZR->ZR_CODTAB
				DA1->DA1_CODPRO := aCols[_nCont,2]
				DA1->DA1_PRCVEN := aCols[_nCont,4]
				DA1->DA1_ATIVO  := "1"
				DA1->DA1_TPOPER := "4"
				DA1->DA1_QTDLOT := 999999.99
				DA1->DA1_MOEDA  := 1
				MsUnlock()
			Next
		Else
			MsgAlert("Inconsistencia na alteracao. Nao foi encontrado registro na tabela de itens (DA1)!")
		EndIf
	Else
		MsgAlert("Inconsistencia na alteracao. Nao foi encontrado registro na tabela de cabecalho (DA0)!")
	EndIf

ElseIf Altera .AND. _lCrwCopTab // Funcao Copia
	Reclock("DA0",.T.)
	DA0->DA0_FILIAL := xFilial("DA0")
	DA0->DA0_CODTAB := M->ZR_CODTAB
	DA0->DA0_DESCRI := M->ZR_DESCRI
	DA0->DA0_DATDE  := M->ZR_DATADE
	DA0->DA0_HORADE := M->ZR_HORADE
	DA0->DA0_DATATE := M->ZR_DATAATE
	DA0->DA0_HORATE := M->ZR_HORAATE
	DA0->DA0_CONDPG := M->ZR_CONDPAG
	DA0->DA0_ATIVO  := "1"
	DA0->DA0_TPHORA := "1"
	DA0->DA0_A_PTX  := M->ZR_PTAX
	MsUnlock()

	For _nCont := 1 to Len(aCols)
		Reclock("DA1",.T.)
		DA1->DA1_FILIAL := xFilial("DA1")
		DA1->DA1_ITEM   := aCols[_nCont,1]
		DA1->DA1_CODTAB := M->ZR_CODTAB
		DA1->DA1_CODPRO := aCols[_nCont,2]
		DA1->DA1_PRCVEN := aCols[_nCont,4]
		DA1->DA1_ATIVO  := "1"
		DA1->DA1_TPOPER := "4"
		DA1->DA1_QTDLOT := 999999.99
		DA1->DA1_MOEDA  := 1
		MsUnlock()
	Next

Else // Exclui
	DbSelectArea("DA0")
	DbSetOrder(1)
	If DbSeek(xFilial("DA0") + M->ZR_CODTAB)
		Reclock("DA0",.F.)
		DA0->(DbDelete())
		MsUnlock()

		DbSelectArea("DA1")
		DbSetOrder(3)
		If DbSeek(xFilial("DA1") + M->ZR_CODTAB)
			While M->ZR_CODTAB = DA1->DA1_CODTAB .AND. DA1->DA1_FILIAL = _cFil
				Reclock("DA1",.F.)
				DA1->(DbDelete())
				MsUnlock()
				DbSkip()
				Loop
			End
		Else
			MsgStop("A tabela nao foi encontrada no DA1 (ITENS). Favor verificar cadastro de tabelas padrao Microsiga!")
		EndIf
	Else
		MsgStop("A tabela nao foi encontrada no DA0 (CABECALHO). Favor verificar cadastro de tabelas padrao Microsiga!")
	EndIf
EndIf

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GerAprov ³ Autor ³ Adriano Marion        ³ Data ³ 04/12/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Integracao com a tabelas PBD (Aprovacao tabela de preco).     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerAprov()

Local _cSequen,_cQryPBD := ""

_cQryPBD  := "SELECT MAX(PBD_SEQUEN) PROXSEQ FROM " + RetSqlName("PBD")
_cQryPBD  += " WHERE PBD_FILIAL = '" + xFilial("PBD") + "'"
_cQryPBD  += " AND   PBD_CODTAB = '" + M->ZR_CODTAB + "'"
_cQryPBD  += " AND   D_E_L_E_T_ = ' '"
_cQryPBD  := ChangeQuery(_cQryPBD)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQryPBD), "TRBPBD", .F., .F. )
DbSelectArea("TRBPBD")
Do While !Eof()
	_cSequen := StrZero(Val(TRBPBD->PROXSEQ)+1,3)
	Exit
Enddo
DbCloseArea()

//If Inclui // Alex Borges - 25/05/15 - Chamado 322589
If Inclui .OR. lcopia
	Reclock("PBD",.T.)
	PBD->PBD_FILIAL := xFilial("PBD")
	PBD->PBD_CODTAB := M->ZR_CODTAB
	PBD->PBD_SEQUEN := _cSequen
	PBD->PBD_DESCRI := M->ZR_DESCRI
	PBD->PBD_DATADE := M->ZR_DATADE
	PBD->PBD_DATAAT := M->ZR_DATAATE
	PBD->PBD_DATA   := DDATABASE
	PBD->PBD_PTAX   := M->ZR_PTAX
	PBD->PBD_CLIENT := M->ZR_CLIENTE
	PBD->PBD_LOJACL := M->ZR_LOJACLI
	PBD->PBD_PR_CER := M->ZR_PR_CERV
	PBD->PBD_PR_REF := M->ZR_PR_REFR
	PBD->PBD_PR_OUT := M->ZR_PR_OUTR
	PBD->PBD_PR_TPB := M->ZR_PR_TAMP
	PBD->PBD_PR_TPC := M->ZR_PR_TAM1
	PBD->PBD_PR_TPP := M->ZR_PR_TAM2
	//------------------------------------------------
	// Alterado por Marion em 21/01/09 - Projeto Aruma
	//------------------------------------------------
	PBD->PBD_A_PRC4 := M->ZR_A_PRCE4
	PBD->PBD_A_PRR4 := M->ZR_A_PRRE4
	PBD->PBD_A_PRO4 := M->ZR_A_PROU4
	PBD->PBD_A_PCEP := M->ZR_A_PCEPR
	PBD->PBD_A_PC4P := M->ZR_A_PC4PR
	PBD->PBD_A_PREP := M->ZR_A_PREPR
	PBD->PBD_A_PR4P := M->ZR_A_PR4PR
	PBD->PBD_A_POUP := M->ZR_A_POUPR
	PBD->PBD_A_PO4P := M->ZR_A_PO4PR
	//------------------------------------------------
	PBD->PBD_TPACAO := "I"  // Ricardo Lima - 16/12/16
	PBD->PBD_USERAL := ALLTRIM(SubStr(CUSERNAME,1,15))  // Ricardo Lima - 16/12/16

	MsUnlock()
	Reclock("SZR",.F.)
	SZR->ZR_STATUS := "B"
	MsUnlock()
ElseIf Altera
	//********************************
	// Alterado por Marion em 10/03/08
	//********************************
	//If _lAlteraPr
	If _lAlteraPr .or. lCopia .or. _lAltPBD
		//********************************
		If SZR->ZR_STATUS == "B"
			DbSelectArea("PBD")
			DbSetOrder(1)
			DbSeek(xFilial("PBD") + SZR->ZR_CODTAB)
			Do While !Eof() .and. PBD->PBD_FILIAL == xFilial("PBD") .and. PBD->PBD_CODTAB == SZR->ZR_CODTAB
				If PBD->PBD_DTAPRO == Ctod("00/00/00")
					Reclock("PBD",.F.)
					PBD->PBD_DESCRI := M->ZR_DESCRI
					PBD->PBD_DATADE := M->ZR_DATADE
					PBD->PBD_DATAAT := M->ZR_DATAATE
					PBD->PBD_DATA   := DDATABASE
					PBD->PBD_PTAX   := M->ZR_PTAX
					PBD->PBD_CLIENT := M->ZR_CLIENTE
					PBD->PBD_LOJACL := M->ZR_LOJACLI
					PBD->PBD_PR_CER := M->ZR_PR_CERV
					PBD->PBD_PR_REF := M->ZR_PR_REFR
					PBD->PBD_PR_OUT := M->ZR_PR_OUTR
					PBD->PBD_PR_TPB := M->ZR_PR_TAMP
					PBD->PBD_PR_TPC := M->ZR_PR_TAM1
					PBD->PBD_PR_TPP := M->ZR_PR_TAM2
					//------------------------------------------------
					// Alterado por Marion em 21/01/09 - Projeto Aruma
					//------------------------------------------------
					PBD->PBD_A_PRC4 := M->ZR_A_PRCE4
					PBD->PBD_A_PRR4 := M->ZR_A_PRRE4
					PBD->PBD_A_PRO4 := M->ZR_A_PROU4
					PBD->PBD_A_PCEP := M->ZR_A_PCEPR
					PBD->PBD_A_PC4P := M->ZR_A_PC4PR
					PBD->PBD_A_PREP := M->ZR_A_PREPR
					PBD->PBD_A_PR4P := M->ZR_A_PR4PR
					PBD->PBD_A_POUP := M->ZR_A_POUPR
					PBD->PBD_A_PO4P := M->ZR_A_PO4PR
					//------------------------------------------------
					PBD->PBD_TPACAO := "A"  // Ricardo Lima - 16/12/16
					PBD->PBD_USERAL := ALLTRIM(SubStr(CUSERNAME,1,15))  // Ricardo Lima - 16/12/16

					//Andre MRC - Chamado : 366045
					//Zerando variaveis para tratamento de nova aprovacao
					PBD->PBD_APROVA	:= " "
					PBD->PBD_DTAPRO	:= CTOD("  /  /  ")

					MsUnlock()
					Reclock("SZR",.F.)
					SZR->ZR_STATUS := "B"
					MsUnlock()
				Else
					Reclock("PBD",.F.)
					//Andre MRC - Chamado : 366045
					//Zerando variaveis para tratamento de nova aprovacao
					PBD->PBD_APROVA	:= " "
					PBD->PBD_DTAPRO	:= CTOD("  /  /  ")
					MsUnlock()
				Endif
				DbSelectArea("PBD")
				DbSkip()
			Enddo
		Else
			Reclock("PBD",.T.)
			PBD->PBD_FILIAL := xFilial("PBD")
			PBD->PBD_CODTAB := M->ZR_CODTAB
			PBD->PBD_SEQUEN := _cSequen
			PBD->PBD_DESCRI := M->ZR_DESCRI
			PBD->PBD_DATADE := M->ZR_DATADE
			PBD->PBD_DATAAT := M->ZR_DATAATE
			PBD->PBD_DATA   := DDATABASE
			PBD->PBD_PTAX   := M->ZR_PTAX
			PBD->PBD_CLIENT := M->ZR_CLIENTE
			PBD->PBD_LOJACL := M->ZR_LOJACLI
			PBD->PBD_PR_CER := M->ZR_PR_CERV
			PBD->PBD_PR_REF := M->ZR_PR_REFR
			PBD->PBD_PR_OUT := M->ZR_PR_OUTR
			PBD->PBD_PR_TPB := M->ZR_PR_TAMP
			PBD->PBD_PR_TPC := M->ZR_PR_TAM1
			PBD->PBD_PR_TPP := M->ZR_PR_TAM2
			//------------------------------------------------
			// Alterado por Marion em 21/01/09 - Projeto Aruma
			//------------------------------------------------
			PBD->PBD_A_PRC4 := M->ZR_A_PRCE4
			PBD->PBD_A_PRR4 := M->ZR_A_PRRE4
			PBD->PBD_A_PRO4 := M->ZR_A_PROU4
			PBD->PBD_A_PCEP := M->ZR_A_PCEPR
			PBD->PBD_A_PC4P := M->ZR_A_PC4PR
			PBD->PBD_A_PREP := M->ZR_A_PREPR
			PBD->PBD_A_PR4P := M->ZR_A_PR4PR
			PBD->PBD_A_POUP := M->ZR_A_POUPR
			PBD->PBD_A_PO4P := M->ZR_A_PO4PR
			//------------------------------------------------
			PBD->PBD_TPACAO := "A"  // Ricardo Lima - 16/12/16
			PBD->PBD_USERAL := ALLTRIM(SubStr(CUSERNAME,1,15))  // Ricardo Lima - 16/12/16

			//Andre MRC - Chamado : 366045
			//Zerando variaveis para tratamento de nova aprovacao
			PBD->PBD_APROVA	:= " "
			PBD->PBD_DTAPRO	:= CTOD("  /  /  ")
			MsUnlock()

			Reclock("SZR",.F.)
			SZR->ZR_STATUS := "B"
			MsUnlock()
		Endif

		//Incluido por Allan Bonfim - 12/11/09
		_lAltPBD := .F.

	Endif
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CHKCLIDP ³ Autor ³ RICARDO LIMA          ³ Data ³ 12/05/15   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ VERIFICA SE EXISTE MAIS DE UMA TABELA DE PRECO VIGENTE PARA O³±±
±±³          ³ PERIODO; CHAMADO:  321748                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION CHKCLIDP(ZRCLIENTE, ZRLOJACLI)

	LOCAL lRet := .F.
	LOCAL cQryPBD := ""
	LOCAL nRegs := 0

	cQryPBD  := " SELECT * FROM " + RetSqlName("SZR")
	cQryPBD  += " WHERE ZR_CLIENTE = '"+ ZRCLIENTE +"' AND ZR_LOJACLI = '" + ZRLOJACLI + "' "
	cQryPBD  += " AND ZR_DATAATE >= '" + Alltrim(Str(Year(DATE()))) + Alltrim(StrZero(Month(DATE()),2)) + "01' AND ZR_DATAATE <= '" + Alltrim(Str(Year(DATE()))) + Alltrim(StrZero(Month(DATE()),2)) + "31' "
	cQryPBD  += " AND ZR_FILIAL = '" + xFilial("SZR") + "' AND D_E_L_E_T_ = ' '

	cQryPBD  := ChangeQuery(cQryPBD)
	DbUseArea( .T., "TopConn", TCGenQry(,,cQryPBD), "TRBSZR", .F., .F. )
	DbSelectArea("TRBSZR")

	WHILE TRBSZR->(!EOF())

	 nRegs := nRegs + 1
	 dbskip()

	ENDDO

	if nRegs > 1
		lRet := .T.
	endif

	DbCloseArea()

Return( lRet )



// ##########################################################################################
// Projeto: A018/16 - Melhorias Comercial
// Modulo : SIGAFAT
// Fonte  : fTelaEMail
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/07/17 | Andre (MRC)       | Funcao responsavel por retornar os e-mail  | 366045
//          |                   | cadastrado na tabela sx5                   |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fTelaEMail()

	LOCAL nIndice		:= 1
	LOCAL nListaEMail	:= SPACE( 01 )
	LOCAL aAprTabela	:= {}

	PRIVATE aListaEMail	:= {}

	SetPrvt("oWindow", "oSAYAprv", "oCBList", "oBTNEnviar", "oBTNCancelar")

	//SOMENTE MONTA TELA QUANDO TABELA DE PRECO ESTA BLOQUEADA
	If SZR->ZR_STATUS = "B"

		//Retornando lista de e-mail com base no cadastro de usuarios protheus
		aAprTabela	:= SEPARA( GetMV("CE_USRAPRT"), ",", .F. )

		aListaEMail	:= Array( LEN( aAprTabela ) )

		FOR nCont := 1 TO LEN( aAprTabela )

			aListaEMail[ nCont ] := aAprTabela[ nCont ] + " - " + UsrFullName( aAprTabela[ nCont ] )

		Next

		oWindow			:= MSDialog():New( 091, 232, 264, 598, "Envio de Workflow", , , .F., , , , , , .T., , , .T. )

		oSAYAprv		:= TSay():New( 020, 012, { | | "Aprovadores"}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )

		oCBList			:= TComboBox():New( 020, 056,{ |u| If( PCount() > 0, nListaEMail := u, nListaEMail ) }, aListaEMail, 112, 010, oWindow, , , , CLR_BLACK, CLR_WHITE, .T., , "", , , , , , , nListaEMail )

		oBTNEnviar		:= TButton():New( 060, 088, "Enviar"	, oWindow, { || fEnviaWF( UsrRetMail( Substr( nListaEMail, 01, 06 ) ), Substr( nListaEMail, 01, 06 ) )	, oWindow:End() }	, 037, 012, , , , .T., , "", , , , .F. )
		oBTNCancelar	:= TButton():New( 060, 132, "Cancelar"	, oWindow, { || .F., oWindow:End() }																						, 037, 012, , , , .T., , "", , , , .F. )

		oWindow:Activate( , , , .T. )
	Else

		MsgInfo("Tabela de Preço já aprovada...", "A T E N Ç Ã O")

	Endif

Return



// ##########################################################################################
// Projeto: A018/16 - Melhorias Comercial
// Modulo : SIGAFAT
// Fonte  : fEnviaWF
// Param  : cParam01 = Contem o endereço de e-mail para envio do workflow
// Param  : cParam02 = Contem o codigo do usuario protheus
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/07/17 | Andre (MRC)       | Funcao responsavel por enviar e-mail para  | 366045
//          |                   | aprovação da tabela de preço               |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fEnviaWF( cParam01, cParam02 )

	LOCAL lAmbOfic		:= IIf( Alltrim( UPPER( GetEnvServer() ) ) $ Alltrim( UPPER( GetNewPar("CE_AMBOFWF", "") ) ), .T., .F. )
	LOCAL cURL			:= Alltrim( GetNewPar( IIf( lAmbOfic, "CE_URLPROD", "CE_URLTEST"), "" ) )
	LOCAL cQuery		:= ""

	PRIVATE oProcess
	PRIVATE cProdID

	//VALIDANDO SE O USUARIO QUE INCLUI A TABELA É O MESMO QUE VAI APROVAR. CASO SEJA, NAO ENVIA WF
	If cParam02 = RetCodUsr()
		MsgInfo("O Usuário que incluiu a Tabela de Preço não tem Permissão para Aprovar" + CRLF+CRLF + "Selecione outro aprovador", "A T E N Ç Ã O")
		Return
	Endif

	//MONTANDO ESTRUTURA DO WORKFLOW
	oProcess			:= TWFProcess():New("101123", "Aprovação Tabela de Preço")
	oProcess:NewTask("APROVACAO TABELA DE PRECO" + SZR->ZR_CODTAB, "\Workflow\HTML\CRWFAT03.htm" )

	oProcess:cSubject	:= "Aprovação Tabela de Preço - " + SZR->ZR_CODTAB
	oProcess:UserSiga	:= RetCodUsr()
	cProcID 			:= oProcess:fProcessID
	oProcess:bReturn	:= "U_fRetorno()"

	oHtml				:= oProcess:oHtml

	oHtml:ValByName("CAB_TABELA"	, SZR->ZR_CODTAB																								)
	oHtml:ValByName("CAB_FILIAL"	, SZR->ZR_FILIAL 																								)
	oHtml:ValByName("CAB_DESC"		, AllTrim( SZR->ZR_DESCRI ) 																					)
	oHtml:ValByName("CAB_DTINI"		, DTOC( SZR->ZR_DATADE ) 																						)
	oHtml:ValByName("CAB_DTFIM"		, DTOC( SZR->ZR_DATAATE )																						)
	oHtml:ValByName("CAB_CONDPAG"	, SZR->ZR_CONDPAG + " - " + AllTrim( GetAdvFVal("SE4", "E4_DESCRI", xFilial("SE4") + SZR->ZR_CONDPAG, 1, "" ) )	)
	oHtml:ValByName("CAB_PTAX"		, Transform( SZR->ZR_PTAX, "@E 999,999,999.99999" )																)
	oHtml:ValByName("CAB_CODCLI"	, AllTrim( SZR->ZR_CLIENTE ) 																					)
	oHtml:ValByName("CAB_LOJCLI"	, SZR->ZR_LOJACLI 																								)
	oHtml:ValByName("CAB_DESCLI"	, AllTrim( GetAdvFVal("SA1", "A1_NOME", xFilial("SA1") + SZR->ZR_CLIENTE + SZR->ZR_LOJACLI ) )					)
	oHtml:ValByName("CAB_TES"		, SZR->ZR_A_TES 																								)
	oHtml:ValByName("CAB_USRAPR"	, AllTrim( cParam02 ) 																							)

	//ADICIONAR ITENS DA TABELA PBS
	If SELECT("PBSTMP") > 0
		dbSelectArea("PBSTMP")
		dbCloseArea()
	EndIf

	cQuery := " SELECT * "
	cQuery += " FROM " + RetSQLName("PBS") + " PBS "
	cQuery += " WHERE "
	cQuery += "     PBS.PBS_FILIAL  = '" + xFilial("PBS") + "' "
	cQuery += " AND PBS.PBS_A_CODT  = '" + SZR->ZR_CODTAB + "' "
	cQuery += " AND PBS.PBS_A_TIPG IN ('PA','PI') "
	cQuery += " AND PBS.D_E_L_E_T_  = ' ' "
	cQuery += " ORDER BY "
	cQuery += "     PBS.PBS_FILIAL, PBS.PBS_A_CODT, PBS.PBS_A_CODG "
	cQuery := ChangeQuery( cQuery )

	MemoWrite("\SYSTEM\QUERY\CRWFAT03.SQL", cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(, , cQuery ), "PBSTMP", .T., .F. )

	dbSelectArea("PBSTMP")
	dbGoTop()
	While !EOF()

		AAdd( oHtml:ValByName("IT.1"), PBSTMP->PBS_A_CODG  												)
		AAdd( oHtml:ValByName("IT.2"), Alltrim( PBSTMP->PBS_A_DESG ) 									)
		AAdd( oHtml:ValByName("IT.3"), Transform( PBSTMP->PBS_A_VLPR, PesqPict("PBS", "PBS_A_VLPR") 	) 	)
		AAdd( oHtml:ValByName("IT.4"), Transform( PBSTMP->PBS_A_VLFR, PesqPict("PBS", "PBS_A_VLFR") 	)	)
		AAdd( oHtml:ValByName("IT.5"), Transform( PBSTMP->PBS_A_PVUS, PesqPict("PBS", "PBS_A_PVUS") 	)	)
		AAdd( oHtml:ValByName("IT.6"), Transform( PBSTMP->PBS_A_PVRL, PesqPict("PBS", "PBS_A_PVRL") 	)	)
		AAdd( oHtml:ValByName("IT.7"), Transform( PBSTMP->PBS_A_TPFR, PesqPict("PBS", "PBS_A_TPFR") 	)	)

		dbSelectArea("PBSTMP")
		dbSkip()
	Enddo

	//INICIANDO PROCESSO, ENVIANDO E-MAIL
	cMailID		:= oProcess:Start("\WORKFLOW\CROWN")

	cHtmlFile	:= cMailID + ".htm"
	cMailTo		:= "mailto:" + AllTrim( GetMV("MV_WFMAIL") )
	cHtmlTexto	:= WFLoadFile("\WORKFLOW\CROWN\" + cHtmlFile )
	cHtmlTexto	:= StrTran(cHtmlTexto, cMailTo, "WFHTTPRET.APL" )

	WFSaveFile("\WORKFLOW\CROWN\" + cHtmlFile, cHtmlTexto )

	//LINK PARA APROVACAO
	oProcess:NewTask("LINK", "\WORKFLOW\HTML\link_.htm")
	oProcess:oHtml:ValByName("CNOMAPROV"	, cParam02 + " - " + UsrFullName( Substr( cParam02, 01, 06 ) ) + " você esta recebendo este e-mail para APROVAÇÃO da TABELA DE PREÇO gerada pelo usuário " + UPPER( UsrFullName( RetCodUsr() ) ) )
	oProcess:oHtml:ValByName("CNOMEPROCESSO", cURL + "/workflow/" + cMailID + ".htm"		)
	oProcess:cTo := cParam01
	oProcess:Start()

	MsgInfo("Workflow enviado para aprovação !!!", "ATENÇÃO")

Return



// ##########################################################################################
// Projeto: A018/16 - Melhorias Comercial
// Modulo : SIGACOM
// Fonte  : fRetorno
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/07/17 | Andre (MRC)       | Funcao utilizada para retornar dados do    | 366045
//          |                   | workflow e atualizar campos da tabela ZA4  |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fRetorno( oParam01 )

	LOCAL cCodTab	:= ""
	LOCAL cFilSZR	:= ""
	LOCAL cEMail	:= ""

	oHtml	:= oParam01:oHtml

	cFilSZR	:= oHtml:RetByName("CAB_FILIAL")
	cCodTab	:= oHtml:RetByName("CAB_TABELA")
	cUsrApr	:= oHtml:RetByName("CAB_USRAPR")

	dbSelectArea("SZR")
	dbSetOrder( 1 )
	If dbSeek( cFilSZR + cCodTab )
		If SZR->ZR_STATUS = "B"
			If RecLock("SZR")
				SZR->ZR_STATUS := "A"
				SZR->ZR_USRAPR := AllTrim( cUsrApr )
				MsUnLock()

				dbSelectArea("PBD")
				dbSetOrder(1)
				If dbSeek( xFilial("PBD") + cCodTab )
					If RecLock("PBD", .F.)
						PBD->PBD_APROVA	:= UsrRetName( cUsrApr )
						PBD->PBD_DTAPRO	:= dDatabase
						MsUnLock()
					Endif
				EndIf

				ConOut("Tabela de Preço Aprovado - " + cCodTab )

			Endif
		Else

			ConOut("Tabela de Preço já Aprovado por outro processo - " + cCodTab )

		Endif
	Endif

Return()