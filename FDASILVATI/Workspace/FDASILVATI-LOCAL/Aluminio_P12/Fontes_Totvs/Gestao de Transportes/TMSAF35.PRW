#include "PROTHEUS.ch"
#include "TMSAF35.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  TMSAF35  º Autor º Richard Anderson   º Data º 14/01/07 º±±
±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º        Amortizacao de Despesas                          		      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º intaxe    º  TMSAF35()                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                         			      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorlo    º NIL                                                      º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º SIGATMS - Gestao de Transportes                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º                                                          º±±
±±º            º                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgrAmador º  Data  º BOPS º             Motivo Da Alteracao          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            º8x/xx/02ºxxxxxxº                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÌÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAF35()

Local aButtons := { {'PRECO', { || TMAF35View() }, STR0003, "Movtos." } }  //"Movimentos das Amortizaçoes"
Local bOK      := { || .T. }

//-- Ajuste dos Campos
AjustaSx3()

//-- Ajuste dos Helps

PutHelp( 'PTMSAF3501', { 'Não foi encontrado movimento de', ' amortização para esta despesa!' }, {}, {}, .F. )
PutHelp( 'PTMSAF3502', { 'Nao existem movimentos lançados!'                                   }, {}, {}, .F. )

//-- Cadastro

AxCadastro( "DFE", STR0001, "TMAF35Del()", "TMAF35TOk()",,, bOK,,,,, aButtons ) //"Amortização de Despesas"  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMAF35Del³ Autor ³ Richard Anderson      ³ Data ³14/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida antes da exclusao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMAF35Del()

Local lRet := .T.

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAF35TOk ³ Autor ³ Vitor Raspa           ³ Data ³ 29.Jan.07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos dados antes da gravacao                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMAF35TOk()

Local lRet     := .T.
Local aAreaDFF := DFF->( GetArea() )

If !Inclui

	DFF->( dbSetOrder( 1 ) )

	If DFF->( dbSeek( xFilial( 'DFF' ) + M->DFE_NUMAMZ ) )

		MsgAlert( STR0004 ) //'Existem movimentos para essa amortização!'

		lRet := .F.

	EndIf

EndIf			

RestArea( aAreaDFF )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMAF35Vld³ Autor ³ Richard Anderson      ³ Data ³14/01/2007 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄ0ÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida após edição do campo                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMAF35Vld( cCampo ) 

Local   lRet	 := .T.
Local   aAreaDFD := DFD->( GetArea() )
Default cCampo   := ReadVar()

If cCampo == "M->DFE_CODDES"

	lRet := ExistCpo( "DT7", M->DFE_CODDES, 1 ) 

	If lRet .And. !Empty( M->DFE_SERMNT )

		lRet := ExistCpo( "DFD", M->DFE_SERMNT + M->DFE_CODDES, 2 )

	EndIf

	If lRet

		M->DFE_DSCDES := Posicione( "DT7", 1, xFilial( "DT7" ) + M->DFE_CODDES, "DT7_DESCRI" )

	EndIf
	
ElseIf cCampo == "M->DFE_SERMNT"

	lRet := ExistCpo( "ST4", M->DFE_SERMNT, 1 )

	If lRet 

		M->DFE_NOSMNT := Posicione( "ST4", 1, xFilial( "ST4" ) + M->DFE_SERMNT, "T4_NOME" )

		If !Empty( M->DFE_CODDES )

			DFD->( dbSetOrder( 2 ) )

			If DFD->( dbSeek( xFilial( 'DFD' ) + M->DFE_SERMNT + M->DFE_CODDES ) )

				M->DFE_CODPRO := DFD->DFD_CODPRO
				M->DFE_DESPRO := Posicione( "SB1", 1, xFilial( "SB1" ) + M->DFE_CODPRO, "B1_DESC" )
				M->DFE_TIPAMZ := DFD->DFD_TIPAMZ
				M->DFE_PERAMZ := DFD->DFD_PERAMZ

			EndIf

		Else

			M->DFE_CODPRO := CriaVar( 'DFE_CODPRO' )
			M->DFE_DESPRO := CriaVar( 'DFE_DESPRO' )
			M->DFE_TIPAMZ := CriaVar( 'DFE_TIPAMZ' )
			M->DFE_PERAMZ := CriaVar( 'DFE_PERAMZ' )

		EndIf

	EndIf					
	
ElseIf cCampo == "M->DFE_TIPAMZ"

	If M->DFE_TIPAMZ == '0'

		M->DFE_PERAMZ := 0
		M->DFE_VLRQTA := 0

	EndIf

ElseIf cCampo == "M->DFE_PERAMZ"

	If !Empty( M->DFE_PERAMZ )

		If !Empty( M->DFE_VLRDES )

			M->DFE_VLRQTA := ( M->DFE_VLRDES / M->DFE_PERAMZ )

		EndIf

	Else

		M->DFE_VLRQTA := 0

	EndIf
		
ElseIf cCampo == "M->DFE_VLRDES"

	If !Empty( M->DFE_VLRDES )

		lRet := M->DFE_VLRDES >= M->DFE_VLRAMZ

		If lRet .And. M->DFE_PERAMZ > 0

			M->DFE_VLRQTA := ( M->DFE_VLRDES / M->DFE_PERAMZ )

		EndIf

	Else

		M->DFE_VLRQTA := 0

	EndIf

ElseIf cCampo == "M->DFE_VLRAMZ"

	If !Empty( M->DFE_VLRDES )

		lRet := M->DFE_VLRDES >= M->DFE_VLRAMZ

	EndIf

ElseIf cCampo == "M->DFE_CODVEI"

	DA3->( dbSetOrder( 1 ) )

	If DA3->( !dbSeek( xFilial( 'DA3' ) + M->DFE_CODVEI ) )

		Help( '', 1, 'REGNOIS' )

		lRet := .F.

	EndIf

	If lRet .And. DA3->DA3_FROVEI != '1' //-- Frota Propria

		MsgAlert( STR0005 ) //'Veículo não pertence a frota!'

		lRet := .F.

	EndIf

	If lRet		

		M->DFE_MODVEI := DA3->DA3_DESC

	EndIf

EndIf

RestArea( aAreaDFD )
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMAF35Whe³ Autor ³ Richard Anderson      ³ Data ³14/01/2007 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄ0ÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida antes de editar o campo.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMAF35Whe( cCampo ) 

Local   lRet   := .T.
Default cCampo := ReadVar()

If "DFE_PERAMZ" $ cCampo

	lRet := M->DFE_TIPAMZ != '0'

EndIf	

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMAF35View³ Autob ³ itor Raspa           ³ Data ³ 29.Jan.07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄDÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±³Descri‡„o ³ Visualiza os Movimentos de amortizacao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßŸ
*/

Function TMAF35View()

Local aArea   := GetArea()
Local oDlg    := NIL
Local oLstBox := NIL
Local aDados  := {}
Local cNumAmz := CriaVar( 'DFE_NUMAMZ' )

If Inclui .Or. Altera

	cNumAmz := M->DFE_NUMAMZ

Else

	cNumAmz := DFE->DFE_NUMAMZ

EndIf

//-- Selecao dos registros

DFF->( DbSetOrder( 1 ) )

If DFF->( MsSeek(xFilial( 'DFF' ) + cNumAmz ) )

	While !DFF->( EoF() ) .And. DFF->( DFF_FILIAL + DFF_NUMAMZ ) == xFilial( 'DFF' ) + cNUmAmz

		AAdd( aDados, {	        DFF->DFF_DATMOV                                    , ;
						Transf( DFF->DFF_QTDQTA, PesqPict( 'DFF', 'DFF_QTDQTA' ) ) , ;
						Transf( DFF->DFF_VLRAMZ, PesqPict( 'DFF', 'DFF_VLRAMZ' ) ) } )

		DFF->( DbSkip() )

	EndDo

	DEFINE MSDIALOG oDlg FROM 094,104 TO 380,655 TITLE STR0002 Of oMainWnd PIXEL //'Movimentos'

	@ 020,010 SAY   RetTitle('DFF_NUMAMZ')          OF oDlg PIXEL
	@ 018,050 MSGET cNumAmz                When .F. OF oDlg PIXEL

	@ 040,002 LISTBOX oLstBox FIELDS HEADER	RetTitle('DFF_DATMOV'), RetTitle('DFF_QTDQTA'), RetTitle('DFF_VLRAMZ') ;
									        	 	OF oDlg SIZE 272,100 PIXEL

	oLstBox:SetArray( aDados )
	oLstBox:bLine := { || {	aDados[ oLstBox:nAT, 1 ] , ;
							aDados[ oLstBox:nAT, 2 ] , ;
							aDados[ oLstBox:nAT, 3 ] } }

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || oDlg:End() } , ;
													  { || oDlg:End() } ) CENTERED

Else

	Help( '', 1, 'TMSAF3502' ) //-- 'Nao existem movimentos lançados!'

EndIf

RestArea( aArea )

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSx3 ³ Autor ³ Marcelo C. Coutinho   ³ Data ³ 27.09.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta os campos utilizados no cadastro Amort. de Despesas ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3()

Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )

DbSelectArea("SX3")
DbSetOrder(2)

If MsSeek(Padr("DFE_DSCDES",Len(SX3->X3_CAMPO))) .And. !("Iif(" $ SX3->X3_RELACAO)
	RecLock('SX3', .F.)
	SX3->X3_RELACAO := "Iif(Inclui, '', Posicione('DT7', 1, xFilial('DT7')+DFE->DFE_CODDES, 'DT7_DESCRI'))"
	MsUnlock()
EndIf

RestArea(aArea)
RestArea(aAreaSX3)

Return
