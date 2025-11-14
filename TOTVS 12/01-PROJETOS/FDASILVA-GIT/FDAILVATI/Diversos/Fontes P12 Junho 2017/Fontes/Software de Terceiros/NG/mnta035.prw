#Include "MNTA035.ch"
#Include "PROTHEUS.CH"

#Define _nVersao 2

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA035

Programa de Cadastro de Atraso da Execução da O.S

@author Thiago Olis Machado
@since 17/04/2001
@version 3.0
@return .T. - Verdadeiro

Alterações:
- Melhoria na identação
- Novos cabeçalhos de função
- Implementado NGBEGINPRM para declaração de variáveis padrão
@author Éwerton Cercal
@since 14/05/2015
/*/
//---------------------------------------------------------------------

Function MNTA035()

	/*--------------------------------------------------------
		Guarda conteúdo e declara variáveis padrões
	--------------------------------------------------------*/

	Local aNGBEGINPRM := NGBEGINPRM(_nVersao)
	Local cExprFilTop := ""

	Private aSMenu

	aSMenu := NGRightClick("MNTA035")

	Private aRotina := MenuDef()

	///////////////////////////////////////////////////
	//	Define o cabeçalho da tela de atualizações	//
	///////////////////////////////////////////////////
	Private cCadastro := OemToAnsi(STR0006)  //"Atraso na Execução da O.S."

	//////////////////////////////////
	//	Endereça a função de Browse	//
	/////////////////////////////////
	dbSelectArea("TPL")
	dbSetOrder(1)

	If FunName() == "MNTA400"
		//Set Filter To TPL->TPL_FILIAL == xFilial("TPL") .And. TPL->TPL_ORDEM == STJ->TJ_ORDEM
		cExprFilTop := "TPL_FILIAL = " + ValToSql(xFilial("TPL")) + " And TPL_ORDEM = " + ValToSql(STJ->TJ_ORDEM)
	EndIf

	mBrowse(6,1,22,75,"TPL",,,,,,,,,,,,,,cExprFilTop)

	/*--------------------------------------------------------
	Retorna conteúdo de variáveis padrões
	--------------------------------------------------------*/
	NGReturnPRM(aNGBEGINPRM)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA035CA

Inclusão, Alteração e Exclusão dos cadastros.

@author Elisangela Costa
@since 28/05/2003
@version 3.0
@param nOpcx - Número da operação sendo realizada
@return .T. - Verdadeiro

Alterações:
- Melhoria na identação
- Novos cabeçalhos de função
- Reestruturação de condicionais
- Alteração do nome das variáveis
@author Éwerton Cercal
@since 14/05/2015
/*/
//---------------------------------------------------------------------

Function MNT035CA(nOpcx)

	Private nRecTPL := 0

	dbSelectArea("TPL")

	bNGGRAVA := {}

	If nOpcx == 3
		bNGGRAVA := {|| NGCKINTDAT(M->TPL_ORDEM, M->TPL_CODMOT, M->TPL_DTINIC, M->TPL_HOINIC, M->TPL_DTFIM, M->TPL_HOFIM, .T., nRecTPL)}
	ElseIf nOpcx == 4
		//nRecTPL  := RecNo()
		bNGGRAVA := {|| NGCKINTDAT(M->TPL_ORDEM, M->TPL_CODMOT, M->TPL_DTINIC, M->TPL_HOINIC, M->TPL_DTFIM, M->TPL_HOFIM, .T., nRecTPL)}
	EndIf

	NGCAD01("TPL", RecNo(), nOpcx)

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGCHKVALID()

Validação que verifica se o registro já foi cadastrado.

@author
@since
@version 3.0
@return .T. - Verdadeiro

Alterações:
- Melhoria na identação
- Novos cabeçalhos de função
@author Éwerton Cercal
@since 14/05/2015
/*/
//---------------------------------------------------------------------

Function NGCHKVALID()

	dbSelectArea("TPL")
	dbSetOrder(1)

	If dbSeek(xFilial("TPL") + M->TPL_ORDEM + M->TPL_CODMOT + DTOS(M->TPL_DTINIC))

		Help("", 1, "JAGRAVADO")
		Return .F.

	EndIf

Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGCHKORD()

Valida se a O.S. foi liberada e não é finalizada

@author Elisangela Costa
@since 27/05/2003
@version 3.0
@return .T. - Verdadeiro

Alterações:
- Melhoria na identação
- Novos cabeçalhos de função
@author Éwerton Cercal
@since 14/05/2015
/*/
//---------------------------------------------------------------------

Function NGCHKORD()

dbSelectArea("STJ")
dbSetOrder(1)

If dbSeek(xFilial("STJ") + M->TPL_ORDEM)
	If STJ->TJ_SITUACA <> "L" .Or. STJ->TJ_TERMINO <> "N"
		MsgStop(STR0021 + CHR(13);	//"Só é permitido a inclusão de O.S com Situação = 'L'"
					+ STR0022)			//"e Término = 'N'"
		Return .F.
	EndIf
EndIf

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} NGCHKINTDAT()

Testa os intervalos aceitáveis de datas e horas para a inclusão de
motivos de atraso da O.S.

@author Elisangela Costa
@since 27/05/2003
@version 3.0
@param cOrdem		- Código da O.S.							---Obrigatório
		cMotivo	- Código do Motivo						---Obrigatório
		dVDTIni	- Data Início								---Obrigatório
		cVHIni		- Hora Início								---Obrigatório
		dVDTFim	- Data Fim									---Opcional
		cVHFim		- Hora Fim									---Opcional
		lTipSai	- Indica se há saída de erro na tela	---Obrigatório
		nReg		- Indica o endereço lógico alterado		---Obrigatório
@return .T. - Verdadeiro

Alterações:
- Melhoria na identação
- Novos cabeçalhos de função
- Modificações nos nomes de variáveis
@author Éwerton Cercal
@since 14/05/2015
/*/
//---------------------------------------------------------------------

Function NGCKINTDAT(cOrdem, cMotivo, dVDTIni, cVHIni, dVDTFim, cVHFim, lTipSai, nReg)

	Local aVRet  := {}
	Local cMens  := ""
	Local cMena  := STR0007 //"não informada"
	Local lMens  := If(lTipSai = Nil, .T., lTipSai)
	Local lProbl := .F.

	If AllTrim(cVHFim) == ":"
		cVHFim := ""
	EndIf
	If Empty(cMens) .And. Empty(cOrdem)
		cMens := STR0009 + cMena	//"Ordem "
	EndIf

	If Empty(cMens) .And. Empty(cMotivo)
		cMens := STR0010 + cMena	//"Motivo "
	EndIf

	If Empty(cMens) .And. Empty(dVDTIni)
		cMens := STR0011 + cMena	//"Data Início "
	EndIf

	If Empty(cMens) .And. Empty(cVHIni)
		cMens := STR0012 + cMena //"Hora Início "
	EndIf

	If Empty(dVDTFim) .And. !Empty(cVHFim) .And. Empty(cMens)
		cMens := STR0013 + cMena //"Data Fim"
	EndIf

	If !Empty(dVDTFim) .And. Empty(cVHFim) .And. Empty(cMens)
		cMens := STR0014 + cMena //"Hora Fim"
	EndIf

	If Empty(cMens) .And. !Empty(dVDTIni) .And. !Empty(dVDTFim)
		If dVDTFim < dVDTIni
			cMens := STR0015	//"Data Fim deverá ser maior ou igual a Data Início. "
		ElseIf dVDTFim == dVDTIni .And. cVHFim <= cVHIni
			cMens := STR0016	//"Hora Fim deverá ser maior que a Hora Início. "
		EndIf
	EndIf

	If !Empty(cMens)
		aVRet := {.F., cMens}
	Else
		dbSelectArea("TPL")
		dbSetOrder(1)

		If dbSeek(xFilial("TPL") + cOrdem + cMotivo + DTOS(dVDTIni) + cVHIni + DTOS(dVDTFim) + cVHFim) .And. Recno() <> nReg
			aVRet := {.F., STR0017}	//"Registro informado já existe"
		Else
			aVRet := {.T., STR0018}	//"Data e hora de avaliação estão fora do Intervalo"
			If dbSeek(xFilial("TPL") + cOrdem + cMotivo)
				While !EoF() .And. TPL->TPL_FILIAL == xFILIAL("TPL") .And. TPL->TPL_ORDEM  == cOrdem .And.;
						TPL->TPL_CODMOT == cMotivo .And. !lPROBL

					If nReg > 0 .And. RecNo() = nReg
						dbSelectArea("TPL")
						dbSkip()
						Loop
					Endif

					If dVDTFim < TPL->TPL_DTFIM
						If dVDTFim == TPL->TPL_DTINIC
							If cVHFim >= TPL->TPL_HOINIC
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							EndIf
						ElseIf dVDTIni > TPL->TPL_DTINIC
							lProbl := .T.
							aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
						ElseIf dVDTFim > TPL->TPL_DTINIC
							lProbl := .T.
							aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
						EndIf
					Else
						If dVDTFim > TPL->TPL_DTFIM
							If dVDTIni == TPL->TPL_DTFIM
								If cVHIni <= TPL->TPL_HOFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							Else
								If dVDTIni < TPL->TPL_DTFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							EndIf
						Else
							If dVDTIni > TPL->TPL_DTINIC
								If dVDTFim == TPL->TPL_DTFIM
									If dVDTIni == TPL->TPL_DTFIM
										If cVHIni <= TPL->TPL_HOFIM
											lProbl := .T.
											aVRet := {.F., STR0019} //"Já existe registro dentro do período informado"
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf

					If dVDTIni < TPL->TPL_DTINIC
						If dVDTFim == TPL->TPL_DTINIC
							If cVHFim >= TPL->TPL_HOINIC
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							EndIf
						Else
							If dVDTFim == TPL->TPL_DTFIM
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							EndIf
						EndIf
					Else
						If dVDTIni > TPL->TPL_DTINIC
							If dVDTIni <> TPL->TPL_DTFIM
								If dVDTFim == TPL->TPL_DTFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
	                   	EndIf
						Else
							If dVDTIni == TPL->TPL_DTINIC
								If dVDTFim == TPL->TPL_DTINIC
								Else
									If dVDTFim < TPL->TPL_DTFIM
										lProbl := .T.
										aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf

					If dVDTIni = TPL->TPL_DTINIC .And. dVDTFim = TPL->TPL_DTFIM
						If TPL->TPL_DTINIC == TPL->TPL_DTFIM	//Datas Iguais, Mesmo Dia
							If cVHFim >= TPL->TPL_HOINIC	//Início de Arquivo
								If cVHIni < TPL->TPL_HOINIC
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							EndIf

							If cVHIni <= TPL->TPL_HOFIM	//Final de Arquivo
								If cVHFim > TPL->TPL_HOFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							EndIf

							If cVHIni >= TPL->TPL_HOINIC
								If cVHFim <= TPL->TPL_HOFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							EndIf
						Else //Datas Iguais, Dias Diferentes
							If cVHIni >= TPL->TPL_HOINIC
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							Else
								If cVHFim <= TPL->TPL_HOFIM
									lProbl := .T.
									aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
								EndIf
							EndIf

							If cVHIni <= TPL->TPL_HOINIC .And. cVHFim >= TPL->TPL_HOFIM
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							EndIf
						EndIf
					Else
						If dVDTIni == TPL->TPL_DTINIC .And. dVDTFim == TPL->TPL_DTINIC
							If cVHFim >= TPL->TPL_HOINIC
								lProbl := .T.
								aVRet := {.F., STR0019}	//"Já existe registro dentro do período informado"
							EndIf
						EndIf
					EndIf

					dbSelectArea("TPL")
					dbSkip()

				End

			EndIf
		EndIf
	EndIf

	If nReg > 0

	   dbSelectArea("TPL")
	   dbGoto(nReg)

	EndIf

	If lMens
		If !aVRET[1]

			MsgInfo(aVRET[2], STR0020) //"NÃO CONFORMIDADE"
			Return .F.

		Else

			Return .T.

		EndIf
	EndIf

Return aVRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Utilização de Menu Funcional.

@return aRotina - Array com as opções de menu.
					Parâmetros do array a Rotina:
					1. Nome a aparecer no cabeçaalho
					2. Nome da rotina associada
					3. Reservado
					4. Tipo de Transação a ser efetuada:
						1 - Pesquisa e Posiciona em um Banco de Dados
						2 - Simplesmente Mostra os Campos
						3 - Inclui registros no Bancos de Dados
						4 - Altera o registro corrente
						5 - Remove o registro corrente do Banco de Dados
					5. Nível de acesso
					6. Habilita Menu Funcional

@sample MenuDef()
@author Ricardo Dal Ponte
@since 29/11/2006
/*/
//---------------------------------------------------------------------

Static Function MenuDef()

	Local aRotina := {	{ STR0001, "AxPesqui"   , 0, 1},;		//"Pesquisar"
							{ STR0002, "MNT035CA(2)", 0, 2},;		//"Visualizar"
							{ STR0003, "MNT035CA(3)", 0, 3},;		//"Incluir"
							{ STR0004, "MNT035CA(4)", 0, 4},;		//"Alterar"
							{ STR0005, "MNT035CA(5)", 0, 5, 3}}	//"Excluir"

Return (aRotina)
