#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT76 ³ Autor ³ Jose Francisco                       ³ Data ³ 17/01/11    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de aprovacao de Tabela de Preco                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUFAT76                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Depto. Comercial                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado ³ Motivo da Alteracao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³ 208014 ³ Projeto A024/10                                          ³±±
±±³Cristiane   ³17/01/13³ 258932 ³ Mostrar o browser apos aprovar                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³18/01/13³ 258935 ³ Mostrar a Cond.Pagto                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³01/02/13³ 262613 ³ Substitui filtro na PBS por Query                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³05/02/16³ 337747 ³ Valida se o aprovador foi quem incluiu a tabela de preco ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³03/07/17³ 366045 ³ Adicionado condicao para retornar somente TB mes vigente ³±±
±±             ³        ³        ³ Projeto A018_16 Melhoria Comercial                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³William Rod ³11/01/18³ #367775³ Realizado Ajuste no filtro para considerar data DE/ATE   ³±±
±±             ³        ³        ³ da vigencia da tabela                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ALUFAT76()

	LOCAL _cFiltraPBD
	LOCAL _cFitroUs		:= ""
	LOCAL aCores		:= {}

	PRIVATE _cXFiltraPBD
	PRIVATE _aIndexPBD	:= {}
	PRIVATE _bFilPBDBrw := {|| Nil}
	PRIVATE _cUSERTPR	:= RetCodUsr()
	PRIVATE	_cName		:= UsrRetName( _cUSERTPR )

	PRIVATE aRotina := { { OemToAnsi("Pesquisar")      , "AxPesqui"     , 0, 1}, ;		//"Pesquisar"
	{ OemToAnsi("Consulta Tabela"), "u_FAT76Visual", 0, 2}, ;		//"Consulta tabela"
	{ OemToAnsi("Aprovar")        , "u_FAT76Libera", 0, 4} }		//"Aprovar tabela"

	PRIVATE _cCadastro := OemToAnsi("Aprovação - Tabela de Preço")

	VerPerg()

	//Cristiane - 17/01/2013
	If Pergunte("FAT076", .T.)

		dbSelectArea("PBD")
		dbSetOrder( 1 )

		Do Case
			/*
			// #367775.bo - William Rodrigues
			Case mv_par01 == 1

			_cFiltraPBD := "PBD_FILIAL== '" + xFilial("PBD") + "' .And. Empty(PBD_DTAPRO) "

			//Andre MRC - Chamado : 366045
			//Data    : 03/07/17
			//Motivo  : Adicionado filtro para apresentar somente tabela vigente
			If MV_PAR03 = 1
			_cFiltraPBD := _cFiltraPBD + " .AND. Month2Str( PBD_DATA ) = '" + Month2Str( dDatabase ) + "' .AND. Year2Str( PBD_DATA ) = '" + Year2Str( dDatabase ) + "'"
			Endif

			Case mv_par01 == 2

			_cFiltraPBD := "PBD_FILIAL=='" + xFilial("PBD") + "' .And. !Empty(PBD_DTAPRO) "

			//Andre MRC - Chamado : 366045
			//Data    : 03/07/17
			//Motivo  : Adicionado filtro para apresentar somente tabela vigente
			If MV_PAR03 = 1
			_cFiltraPBD := _cFiltraPBD + " .AND. Month2Str( PBD_DATA ) = '" + Month2Str( dDatabase ) + "' .AND. Year2Str( PBD_DATA ) = '" + Year2Str( dDatabase ) + "'"
			Endif

			Case mv_par01 == 3

			_cFiltraPBD := "PBD_FILIAL=='" +xFilial("PBD") +"'"

			//Andre MRC - Chamado : 366045
			//Data    : 03/07/17
			//Motivo  : Adicionado filtro para apresentar somente tabela vigente
			If MV_PAR03 = 1
			_cFiltraPBD := _cFiltraPBD + " .AND. Month2Str( PBD_DATA ) = '" + Month2Str( dDatabase ) + "' .AND. Year2Str( PBD_DATA ) = '" + Year2Str( dDatabase ) + "'"
			Endif

			OtherWise

			_cFiltraPBD := "PBD_FILIAL=='" +xFilial("PBD") +"'"

			//Andre MRC - Chamado : 366045
			//Data    : 03/07/17
			//Motivo  : Adicionado filtro para apresentar somente tabela vigente
			If MV_PAR03 = 1
			_cFiltraPBD := _cFiltraPBD + " .AND. Month2Str( PBD_DATA ) = '" + Month2Str( dDatabase ) + "' .AND. Year2Str( PBD_DATA ) = '" + Year2Str( dDatabase ) + "'"
			Endif

			EndCase
			// #367775.bo - William Rodrigues
			*/
			// #367775.bn - William Rodrigues
			Case mv_par01 == 1

			_cFiltraPBD := "PBD_FILIAL== '" + xFilial("PBD") + "' .And. Empty(PBD_DTAPRO) "

			Case mv_par01 == 2

			_cFiltraPBD := "PBD_FILIAL=='" + xFilial("PBD") + "' .And. !Empty(PBD_DTAPRO) "

			Case mv_par01 == 3

			_cFiltraPBD := "PBD_FILIAL=='" +xFilial("PBD") +"'"

			OtherWise

			_cFiltraPBD := "PBD_FILIAL=='" +xFilial("PBD") +"'"

		EndCase

		If MV_PAR03 = 1
			_cFiltraPBD := _cFiltraPBD + " .AND. PBD_DATADE <= CTOD('" +  DTOC(dDatabase)  + "') .AND. PBD_DATAAT >= CTOD('" + DTOC(dDatabase)  + "') "
		Endif

		// #367775.en - William Rodrigues

		//Cores da Legenda
		AAdd(aCores, {"PBD_DTAPRO == CTOD('00/00/00')", "DISABLE"}	)	//Tabela Aprovada
		AAdd(aCores, {"PBD_DTAPRO <> CTOD('00/00/00')", "ENABLE"}	)   //Tabela Pendente de aprovacao

		//Cria o filtro na mBrowse utilizando a função FilBrowse
		_bFilPBDBrw := {|| FilBrowse("PBD", @_aIndexPBD, @_cFiltraPBD ) }
		Eval( _bFilPBDBrw )

		//Endereca a mBrowse
		dbSelectArea("PBD")
		PBD->( dbGoTop() )
		mBrowse( 06, 01, 22, 75, "PBD", , , , , , aCores )

		//Deleta o filtro utilizado na função FilBrowse
		EndFilBrw("PBD", _aIndexPBD)

	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FAT76Visual³Autor ³ Jose Francisco        ³ Data ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza de Tabela de Preco                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Depto. Comercial                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function FAT76Visual(cAlias, nReg, nOpcx)

	LOCAL _cSavAlias  := Alias()
	LOCAL _cSavOrd    := IndexOrd()
	LOCAL _cSavReg    := RecNo()

	dbSelectArea("SZR")
	dbSetOrder(1)
	If MsSeek(xFilial("SZR") + PBD->PBD_CODTAB )
		U_CRWFAT03( Recno("SZR") )
	EndIf

	Pergunte("FAT076", .F.)
	dbSelectArea( _cSavAlias )
	dbSetOrder( _cSavOrd )
	dbGoto( _cSavReg )

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FAT76Libera³Autor ³ Jose Francisco        ³ Data ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Libera Tabela de Preco                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Depto. Comercial                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³J.Francisco   ³10/02/11³Chamado : 208014 Projeto A024/10                 ³±±
±±³              ³        ³Correcao pra deixar PA e PI para faturamento     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)   ³03/07/17³Chamado: 366045 - Projeto A18/16 Melhoria Comer. ³±±
±±³              ³        ³Adicionado novos campos                          ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function FAT76Libera(cAlias, nReg, nOpcx)

	LOCAL _aArea	  := GetArea()
	LOCAL _aCposObrig := {"PBD_CODTAB", "PBD_SEQUEN", "PBD_DATA", "********* TESTE MARION LINHA 147 ****************"}
	LOCAL _aHeadCpos  := {}
	LOCAL _aHeadSize  := {}
	LOCAL _aCampos    := {}
	LOCAL _aDadosPBS  := {}
	LOCAL _lContinua  := .T.
	LOCAL _cQuery     := ""
	LOCAL _oDlg

	If !_cUSERTPR $ GetMv("CE_USERTPR")
		Alert("Usuario sem permissao para aprovar tabela de precos. Parametro CE_USERTPR")
		Return
	Endif

	If _lContinua .And. DTOS( PBD->PBD_DTAPRO ) <> ' '
		Alert("Atencao! Esta tabela ja foi aprovada anteriormente. Somente as tabelas que estao aguardando aprovacao (destacado em vermelho no Browse) poderao ser aprovadas.")
		_lContinua := .F.
	EndIf

	If _lContinua

		dbSelectArea("SX3")
		dbSetOrder( 2 )
		For nx	:= 1 to LEN( _aCposObrig )
			If MsSeek(_aCposObrig[nx])
				AAdd( _aHeadCpos	, AllTrim( X3Titulo() ) )
				AAdd( _aHeadSize	, CalcFieldSize( SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE, X3Titulo() ) )
				AAdd( _aCampos	, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_CONTEXT, SX3->X3_PICTURE } )
			Else
				AAdd( _aHeadCpos	, "Divergencia" )
				AAdd( _aCampos		, {" ", "C"}	)
			EndIf
		Next

		DbSelectArea("SZR")
		DbSetOrder( 1 )
		DbSeek(xFilial("SZR") + PBD->PBD_CODTAB )

		// Ricardo Lima - 05/02/16
		If UsrRetName( _cUSERTPR ) = FWLeUserlg("ZR_USERLGI")
			MsgBox("O Usuário Que Incluiu a Tabela de Preço, Não tem Permissão para Aprovar.", "Alerta", "Alert" )
			Return
		Endif
		If UsrRetName( _cUSERTPR ) = FWLeUserlg("ZR_USERLGA")
			MsgBox("O Usuário Que Incluiu a Tabela de Preço, Não tem Permissão para Aprovar.", "Alerta", "Alert" )
			Return
		Endif

		DbSelectArea("SA1")
		DbSetOrder( 1 )
		DbSeek( xFilial("SA1") + SZR->ZR_CLIENTE + SZR->ZR_LOJACLI )

		DEFINE MSDIALOG _oDlg FROM 0,0 TO 700,450 TITLE OemToAnsi("Aprovacao de tabela de preco") PIXEL
		@ 0.5,01  TO 54,224		LABEL "" 		OF _oDlg PIXEL
		@ 45,01   TO 250,224	LABEL ""		OF _oDlg PIXEL
		@ 07,06   Say OemToAnsi("Tabela")		OF _oDlg PIXEL Size 53,20
		@ 19,06   Say OemToAnsi("Cliente")		OF _oDlg PIXEL Size 53,20
		@ 31,06   Say OemToAnsi("Vigencia")		OF _oDlg PIXEL Size 53,20
		@ 31,70   Say OemToAnsi("a")			OF _oDlg PIXEL Size 53,20
		@ 31,110  Say OemToAnsi("Cond.Pagto")	OF _oDlg PIXEL Size 53,20  // Cristiane 18/01/13

		//Andre MRC - Chamado : 366045
		//Data    : 03/07/17
		//Motivo  : Adicionado campo TES
		@ 31,170  Say OemToAnsi("TES") OF _oDlg PIXEL Size 53,20

		@ 55,06   Say OemToAnsi("PTAX") OF _oDlg PIXEL Size 53,20
		@ 07,30   MSGET PBD->PBD_CODTAB			When .F. SIZE 015,09 OF _oDlg PIXEL
		@ 19,30   MSGET SA1->A1_NOME 			When .F. SIZE 160,09 OF _oDlg PIXEL
		@ 31,30   MSGET DTOC(SZR->ZR_DATADE)	When .F. SIZE 025,09 OF _oDlg PIXEL
		@ 31,80   MSGET DTOC(SZR->ZR_DATAATE)	When .F. SIZE 025,09 OF _oDlg PIXEL
		@ 31,145  MSGET SZR->ZR_CONDPAG			When .F. SIZE 015,09 OF _oDlg PIXEL // Cristiane 18/01/13

		//Andre MRC - Chamado : 366045
		//Data    : 03/07/17
		//Motivo  : Adicionado campo TES
		@ 31,195  MSGET SZR->ZR_A_TES When .F. SIZE 25,9 OF _oDlg PIXEL

		@ 55,60   MSGET Transform(PBD->PBD_PTAX  ,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL

		If mv_par02 == 2
			@ 067,06  Say OemToAnsi("Pr.Lt.Cerveja")		OF _oDlg PIXEL Size 53,20
			@ 079,06  Say OemToAnsi("Pr.Lt.Refri")			OF _oDlg PIXEL Size 53,20
			@ 091,06  Say OemToAnsi("Pr.Lt.Outros")			OF _oDlg PIXEL Size 53,20
			@ 103,06  Say OemToAnsi("Pr.Tp.Basica")			OF _oDlg PIXEL Size 53,20
			@ 115,06  Say OemToAnsi("Pr.Tp.Color")			OF _oDlg PIXEL Size 53,20
			@ 127,06  Say OemToAnsi("Pr.Lt.Promo")			OF _oDlg PIXEL Size 53,20
			@ 139,06  Say OemToAnsi("Pr.Lt.Cer 473     ") 	OF _oDlg PIXEL Size 53,20
			@ 151,06  Say OemToAnsi("Pr.Lt.Ref 473     ") 	OF _oDlg PIXEL Size 53,20
			@ 163,06  Say OemToAnsi("Pr.Lt.Out 473     ") 	OF _oDlg PIXEL Size 53,20
			@ 175,06  Say OemToAnsi("Pr.Lt.Cer Prom    ") 	OF _oDlg PIXEL Size 53,20
			@ 187,06  Say OemToAnsi("Pr.Lt.Cer 473 Prom") 	OF _oDlg PIXEL Size 53,20
			@ 199,06  Say OemToAnsi("Pr.Lt.Ref Prom    ")	OF _oDlg PIXEL Size 53,20
			@ 211,06  Say OemToAnsi("Pr.Lt.Ref 473 Prom") 	OF _oDlg PIXEL Size 53,20
			@ 223,06  Say OemToAnsi("Pr.Lt.Out Prom    ") 	OF _oDlg PIXEL Size 53,20
			@ 235,06  Say OemToAnsi("Pr.Lt.Out 473 Prom") 	OF _oDlg PIXEL Size 53,20

			@ 067,60  MSGET Transform(PBD->PBD_PR_CER,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 079,60  MSGET Transform(PBD->PBD_PR_REF,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 091,60  MSGET Transform(PBD->PBD_PR_OUT,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 103,60  MSGET Transform(PBD->PBD_PR_TPB,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 115,60  MSGET Transform(PBD->PBD_PR_TPC,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 127,60  MSGET Transform(PBD->PBD_PR_TPP,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 139,60  MSGET Transform(PBD->PBD_A_PRC4,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 151,60  MSGET Transform(PBD->PBD_A_PRR4,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 163,60  MSGET Transform(PBD->PBD_A_PRO4,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 175,60  MSGET Transform(PBD->PBD_A_PCEP,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 187,60  MSGET Transform(PBD->PBD_A_PC4P,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 199,60  MSGET Transform(PBD->PBD_A_PREP,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 211,60  MSGET Transform(PBD->PBD_A_PR4P,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 223,60  MSGET Transform(PBD->PBD_A_POUP,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
			@ 235,60  MSGET Transform(PBD->PBD_A_PO4P,"@E 9,999.99999") When .F. SIZE 40,9 OF _oDlg PIXEL
		Else

			//Felipe - 01/02/13 - Substitui filtro na PBS por Query
			If SELECT("PBSTMP") > 0
				PBSTMP->( dbCloseArea() )
			EndIf

			//Query para buscar os dados
			_cQuery := " SELECT * "
			_cQuery += " FROM " + RetSqlName("PBS") + " PBS "
			_cQuery += " WHERE PBS_FILIAL = '" + xFilial("PBS") + "' "
			_cQuery += " AND PBS_A_CODT  = '" + PBD->PBD_CODTAB + "' "
			_cQuery += " AND PBS_A_TIPG IN ('PA','PI') "
			_cQuery += " AND PBS.D_E_L_E_T_ = ' ' "
			_cQuery += " ORDER BY PBS.PBS_FILIAL,PBS.PBS_A_CODT,PBS.PBS_A_CODG "
			MemoWrite("\SYSTEM\QUERY\ALUFAT76_PBS.SQL",_cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"PBSTMP",.T.,.T.)

			//Adiciona Registros no array
			dbSelectArea("PBSTMP")
			PBSTMP->( dbGoTop() )
			While PBSTMP->( !Eof() )

				//Andre MRC - Chamado : 366045
				//Data    : 03/07/17
				//Motivo  : Adicionado novos campos
				//De      : aAdd( _aDadosPBS, { PBSTMP->PBS_A_CODG , Alltrim(PBSTMP->PBS_A_DESG) , PBSTMP->PBS_A_PVUS , PBSTMP->PBS_A_PVRL })
				AAdd( _aDadosPBS, { PBSTMP->PBS_A_CODG, Alltrim( PBSTMP->PBS_A_DESG ), PBSTMP->PBS_A_VLPR, PBSTMP->PBS_A_VLFR, PBSTMP->PBS_A_PVUS, PBSTMP->PBS_A_PVRL, PBSTMP->PBS_A_TPFR } )
				PBSTMP->( dbSkip() )
			Enddo

			_oBrowse := msBrGetDBase():New( 70, 02, 222, 175, , , , _oDlg, , , , , , , , , , , , .F., "", .T., , .F., , , )
			_oBrowse:SetArray( _aDadosPBS )
			_oBrowse:AddColumn( TCColumn():New("Grupo"      , { || _aDadosPBS[ _oBrowse:nAt, 1 ] }, , , , "LEFT" ,	, .F., .F., , , , .F., ) )
			_oBrowse:AddColumn( TCColumn():New("Descrição"  , { || _aDadosPBS[ _oBrowse:nAt, 2 ] }, , , , "LEFT" ,	, .F., .F., , , , .F., ) )

			//Andre MRC - Chamado : 366045
			//Data    : 03/07/17
			//Motivo  : Adicionado novos campos
			_oBrowse:AddColumn( TCColumn():New("Vlr.Produto "	, { || _aDadosPBS[ _oBrowse:nAt, 3 ] }, PesqPict("PBS", "PBS_A_VLPR" ), , , "RIGHT" , , .F., .F., , , , .F., ) )
			_oBrowse:AddColumn( TCColumn():New("Valor Frete "	, { || _aDadosPBS[ _oBrowse:nAt, 4 ] }, PesqPict("PBS", "PBS_A_VLFR" ), , , "RIGHT" , , .F., .F., , , , .F., ) )
			_oBrowse:AddColumn( TCColumn():New("Pr.Venda US$"	, { || _aDadosPBS[ _oBrowse:nAt, 5 ] }, PesqPict("PBS", "PBS_A_PVUS" ), , , "RIGHT" , , .F., .F., , , , .F., ) )
			_oBrowse:AddColumn( TCColumn():New("Pr.Venda R$ "	, { || _aDadosPBS[ _oBrowse:nAt, 6 ] }, PesqPict("PBS", "PBS_A_PVRL" ), , , "RIGHT" , , .F., .F., , , , .F., ) )
			_oBrowse:AddColumn( TCColumn():New("Tp. Frete   "	, { || _aDadosPBS[ _oBrowse:nAt, 7 ] }, PesqPict("PBS", "PBS_A_TPFR" ), , , "RIGHT" , , .F., .F., , , , .F., ) )

			_oBrowse:Refresh()

		Endif

		@ 250,80  BUTTON OemToAnsi("Aprova")	SIZE 40 ,11  FONT _oDlg:oFont ACTION ( AprovaTab(), _oDlg:End() ) 	OF _oDlg PIXEL
		@ 250,121 BUTTON OemToAnsi("Cancela")	SIZE 40 ,11  FONT _oDlg:oFont ACTION _oDlg:End() 					OF _oDlg PIXEL
		ACTIVATE MSDIALOG _oDlg CENTERED

		//Verifica se o alias ja nao esta em uso
		If SELECT("PBSTMP") > 0
			PBSTMP->( dbCloseArea() )
		EndIf

		dbSelectArea("PBD")
		dbSetOrder( 1 )
		PBD->( Eval( _bFilPBDBrw ) )

	Endif

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AprovaTab³ Autor ³ Jose Francisco        ³ Data ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aprova Tabela de Preco                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Depto. Comercial                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Andre (MCR)  ³18/07/17³Chamado : 366045 A018_16 Melhoria Comercial      ³±±
±±³              ³        ³          Adicionando codigo do usr aprovador    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function AprovaTab()

	RecLock("PBD",.f.)
	PBD->PBD_DTAPRO := dDataBase
	PBD->PBD_APROVA := SubStr(cUsuario, 07, 15)
	MsUnlock()

	DbSelectArea("SZR")
	DbSetOrder(1)
	DbSeek(xFilial("SZR") + PBD->PBD_CODTAB)
	RecLock("SZR",.f.)
	SZR->ZR_STATUS  := "A"

	//Andre MRC - Chamado : 366045
	//Adicionando codigo do usuario que aprovou a tabela
	SZR->ZR_USRAPR	:= RetCodUsr()
	MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerPerg  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC)   ³03/07/17³      ³ Chamado: 366045 Projeto A018/16 Melhoria ³±±
±±³              ³        ³      ³ Comercial. Adicionado nova pergunta      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function VerPerg()

	PutSX1("FAT076","01","Exibir Tabelas?    ","Exibir Tabelas?    ","Exibir Tabelas?    ","mv_ch1","N",01,0,0,"C","","","",,"mv_par01","Nao Aprovadas","","","","Aprovadas","","","","Todas","","","","","","","",{"Tipo de Seleção de Dados"})
	PutSX1("FAT076","02","Tabela Nova ?      ","Tabela Nova ?      ","Tabela Nova ?      ","mv_ch2","N",01,0,0,"C","","","",,"mv_par02","Sim"          ,"","","","Não"      ,"","","",""     ,"","","","","","","",{"Utiliza informacoes ","da Tabela Nova ou Antiga"})

	//Andre MRC - Chamado : 366045
	//Data    : 03/07/17
	//Motivo  : Adicionado nova pergunta
	PutSX1("FAT076","03","Apenas Mes Vigente?","Apenas Mes Vigente?","Apenas Mes Vigente?","mv_ch3","N",01,0,0,"C","","","",,"mv_par03","Sim"          ,"","","","Não"      ,"","","",""     ,"","","","","","","",{"Retorna apenas tabel","a do mes vigente ou nao "})

Return
