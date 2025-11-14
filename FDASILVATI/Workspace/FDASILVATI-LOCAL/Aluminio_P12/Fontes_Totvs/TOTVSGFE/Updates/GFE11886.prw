#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11886
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  14/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11886( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL
Private lMan      := lAuto

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

If lAuto
	lOk := .T.
Else
	FormBatch(  cTitulo,  aSay,  aButton )
EndIf

If lOk
	If lAuto
		aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
	Else
		aMarcadas := EscEmpresa()
	EndIf

	If !Empty( aMarcadas )
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11886", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  14/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := MyOpenSm0(.F.) )
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9( @cTexto )
GFEUMANATU("U_GFE11886")

			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  14/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += "Ínicio da Atualização" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta GU3
//

//
// Consulta GU3TRP
//
aAdd( aSXB, {'GU3TRP','1','01','DB','Transportadores','Transportadores','Carriers','GU3'} )
aAdd( aSXB, {'GU3TRP','2','01','01','Cod Emitente','Cod. emitente','Issuer Code',''} )
aAdd( aSXB, {'GU3TRP','2','02','02','Nome do Emitente','Nombre del emitente','Issuer Name',''} )
aAdd( aSXB, {'GU3TRP','2','03','03','Nome Abrev','Nombre abrevia.','Short Name',''} )
aAdd( aSXB, {'GU3TRP','2','04','11','Cnpj/Cpf','Rfc/Cpf','Cnpj/Cpf','IDFEDERAL'} )
aAdd( aSXB, {'GU3TRP','2','05','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3TRP','2','06','13','Cod Tran Erp','Cod Tran Erp','Cod Tran Erp','CODTRPERP'} )
aAdd( aSXB, {'GU3TRP','4','01','01','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','02','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','01','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','01','05','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','01','06','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','01','07','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','02','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','03','Nome Abrev','Nombre/Abrev','Issuer Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','02','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','02','05','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','02','06','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','02','07','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','03','01','Nome Abrev','Nombre/Abrev','Issuer Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','03','02','Cod Emitente','Cod Emisor','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','03','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','03','04','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','03','05','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','03','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','03','07','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','03','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','04','01','CNPJ/CPF','RFC/CPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','04','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','04','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','04','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','05','01','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','05','02','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','05','03','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','05','04','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','05','05','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','05','06','Cidade','Cidade','Cidade','posicione("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','06','01','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','06','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','06','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','06','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','06','05','Cidade','Cidade','Cidade','posicione("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','06','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','06','07','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','6','01','','','','','GU3->GU3_SIT=="1".AND.(GU3->GU3_TRANSP=="1".OR. GU3->GU3_AUTON=="1")'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )
//Apaga as consultas padrão GU3TRP.

dbSelectArea( "SXB" )
dbGoTop()
If dbSeek("GU3TRP")
	While !SXB->( Eof() ) .And. SXB->XB_ALIAS == "GU3TRP"
		RecLock("SXB", .F.)
			SXB->( dbDelete() )
		MsUnlock()
	SXB->( dbSkip() )
	EndDo
EndIf

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrão " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  14/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += "Ínicio da Atualização" + " SX9" + CRLF + CRLF

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

//
// Domínio GU3
//
aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'GVA'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GVA_CDEMIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'GWN'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GWN_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'GW1'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GW1_EMISDC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'GW1'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GW1_CDREM'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'GW1'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GW1_CDDEST'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'GUN'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GUN_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'GUN'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GUN_CDREM'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'GWD'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GWD_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'GWV'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GWV_CDEMIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'GU2'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GU2_CDEMIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'GWU'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GWU_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'GW3'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GW3_CDCONS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'GW6'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GW6_EMIFAT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'GUU'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GUU_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'GVL'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GVL_CDEMIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'GUN'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GUN_CDDEST'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'GX3'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GX3_CDEMIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'GUC'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GUC_EMICOM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'GU8'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GU8_CDPROP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'GWJ'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GWJ_CDTRP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'GU3'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'GU3'																	, ; //X9_CDOM
	'GU3_CDEMIT'															, ; //X9_EXPDOM
	'GU3_CDEMFT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aSalvAmb := GetArea()
Local   aSalvSM0 := {}
Local   aRet     := {}
Local   aVetor   := {}
Local   oDlg     := NIL
Local   oChkMar  := NIL
Local   oLbx     := NIL
Local   oMascEmp := NIL
Local   oMascFil := NIL
Local   oButMarc := NIL
Local   oButDMar := NIL
Local   oButInv  := NIL
Local   oSay     := NIL
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ""
Local   cNomEmp  := ""
Local   cMascEmp := "??"
Local   cMascFil := "??"

Local   aMarcadas  := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  14/11/2014
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
