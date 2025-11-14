#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118Y
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118Y( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118Y", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk 
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118E" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118E" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "JUR118E" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118E" )

	EndIf

EndIf

Return lOk


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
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

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( " Dados Ambiente" )
			AutoGrLog( " --------------------" )
			AutoGrLog( " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt )
			AutoGrLog( " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " DataBase...........: " + DtoC( dDataBase ) )
			AutoGrLog( " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time() )
			AutoGrLog( " Environment........: " + GetEnvServer()  )
			AutoGrLog( " StartPath..........: " + GetSrvProfString( "StartPath", "" ) )
			AutoGrLog( " RootPath...........: " + GetSrvProfString( "RootPath" , "" ) )
			AutoGrLog( " Versão.............: " + GetVersao(.T.) )
			AutoGrLog( " Usuário TOTVS .....: " + __cUserId + " " +  cUserName )
			AutoGrLog( " Computer Name......: " + GetComputerName() )

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLOg( " " )
				AutoGrLOg( " Dados Thread" )
				AutoGrLOg( " --------------------" )
				AutoGrLOg( " Usuário da Rede....: " + aInfo[nPos][1] )
				AutoGrLOg( " Estação............: " + aInfo[nPos][2] )
				AutoGrLOg( " Programa Inicial...: " + aInfo[nPos][5] )
				AutoGrLOg( " Environment........: " + aInfo[nPos][6] )
				AutoGrLOg( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLOg( Replicate( "-", 128 ) )
			AutoGrLOg( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 6 )

			KillFld()  //Apaga campos
			KillInd()  //Apaga Indices

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )
			FSAtuSX3()

			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX()

			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2()

			// Alteração física dos arquivos
			__SetX31Mode( .F. )

			If FindFunction(cTCBuild)
				cTopBuild := &cTCBuild.()
			EndIf

			For nX := 1 To Len( aArqUpd )

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
						!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
						TcInternal( 25, "CLOB" )
					EndIf
				EndIf

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7()

			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()


			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLOg( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

			Activate MsDialog oDlg Center

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, {'NVG',cPath,'NVG'+cEmpr,'Layout dos Campos de Pesquisa','Layout de los Campos de Invest','Layout of Search Fields',0,'C','','','N','NVG_FILIAL+NVG_COD','C','C',76} )
aAdd( aSX2, {'NVH',cPath,'NVH'+cEmpr,'Config Campos de Pesquisa','Config Campos de Investigacion','Research Field Config.',0,'C','','','N','NVH_FILIAL+NVH_COD','C','C',76} )
aAdd( aSX2, {'NVJ',cPath,'NVJ'+cEmpr,'Tipo Assunto X Pesquisa','Tipo Asunto X Busqueda','Subject Type x Search',0,'C','','','N','NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ','C','C',76} )
aAdd( aSX2, {'NVK',cPath,'NVK'+cEmpr,'USUARIO X PESQUISA','USUARIO vs INVESTIGACION','USER X SEARCH',0,'C','','','N','NVK_FILIAL+NVK_COD','C','C',76} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( "Foi incluída a tabela " + aSX2[nI][1] )
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
		EndIf

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX3" + CRLF )

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


aAdd( aSX3, {{'NVG',.T.},{'01',.T.},{'NVG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'02',.T.},{'NVG_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVG',M->NVG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVG","NVG_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'03',.T.},{'NVG_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código da Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(INCLUI, GETSXENUM("NVG", "NVG_CPESQ"), "")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'04',.T.},{'NVG_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'05',.T.},{'NVG_CCAMPO',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Campo',.T.},{'Cod. Campo',.T.},{'Field Code',.T.},{'Codigo do Campo',.T.},{'Codigo del Campo',.T.},{'Field Code',.T.},{'',.T.},{"ExistCpo('NVH',M->NVH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'06',.T.},{'NVG_SUGEST',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Sugestao',.T.},{'Sugerencia',.T.},{'Suggestion',.T.},{'Sugestao dos Campos',.T.},{'Sugerencia de los Campos',.T.},{'Field Suggestion',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'07',.T.},{'NVG_VISIVE',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Cpo Visivel?',.T.},{'¿Cpo Visibl?',.T.},{'Visible Fld?',.T.},{'Campo Visivel?',.T.},{'¿Campo Visible?',.T.},{'Visible Field?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.T.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'08',.T.},{'NVG_ENABLE',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Habilitado?',.T.},{'¿Habilitado?',.T.},{'Enabled?',.T.},{'Habilitado?',.T.},{'¿Habilitado?',.T.},{'Enabled?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.T.',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVG',.T.},{'09',.T.},{'NVG_TPPESQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pesq.',.T.},{'Tipo Invest.',.T.},{'Search Tp',.T.},{'Tipo de Pesquisa',.T.},{'Tipo de Investigacion',.T.},{'Type of Search',.T.},{'@!',.T.},{'Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )


aAdd( aSX3, {{'NVH',.T.},{'01',.T.},{'NVH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'02',.T.},{'NVH_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVH',M->NVH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVH","NVH_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'03',.T.},{'NVH_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'04',.T.},{'NVH_TABELA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Nome Tabela',.T.},{'Nombre Tabla',.T.},{'Table Name',.T.},{'Nome Tabela',.T.},{'Nombre Tabla',.T.},{'Table Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'05',.T.},{'NVH_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Nome Campo',.T.},{'Nombre Campo',.T.},{'Field Name',.T.},{'Nome Campo',.T.},{'Nome Campo',.T.},{'Field Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'06',.T.},{'NVH_WHERE',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Condicao',.T.},{'Condicion',.T.},{'Term',.T.},{'Condicao do Campo',.T.},{'Condicion de Campo',.T.},{'Field Term',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'07',.T.},{'NVH_PROPRI',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Proprietario',.T.},{'Proprietario',.T.},{'Owner',.T.},{'Campo Proprietario',.T.},{'Campo Proprietario',.T.},{'Owner Field',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'08',.T.},{'NVH_F3DIF',.T.},{'L',.T.},{1,.T.},{0,.T.},{'F3 Dif',.T.},{'F3 Dif',.T.},{'Distin. F3',.T.},{'F3 Diferenciado',.T.},{'F3 Diferenciado',.T.},{'Distinguished F3',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'09',.T.},{'NVH_F3CONS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'F3 Consulta',.T.},{'F3 Consulta',.T.},{'F3 Query',.T.},{'F3 Nome Consulta Padrao',.T.},{'F3 Nome Consulta Estandar',.T.},{'Standard Query Name F3',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'10',.T.},{'NVH_RETF3',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Retorno F3',.T.},{'Retorno F3',.T.},{'F3 Return',.T.},{'Retorno do F3',.T.},{'Retorno del F3',.T.},{'F3 Return',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'11',.T.},{'NVH_F3MULT',.T.},{'L',.T.},{1,.T.},{0,.T.},{'F3 múltiplo?',.T.},{'¿F3multiple?',.T.},{'Multiple F3',.T.},{'F3 com retorno múltiplo?',.T.},{'¿F3 con resp.multiple?',.T.},{'F3 with multiple return',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVH',.T.},{'12',.T.},{'NVH_TPPESQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pesq',.T.},{'Tipo Invest',.T.},{'Search Type',.T.},{'Tipo de Pesquisa',.T.},{'Tipo de Investigacion',.T.},{'Type of Search',.T.},{'@!',.T.},{"Pertence('1234')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'#LstPesq()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )

aAdd( aSX3, {{'NVJ',.T.},{'01',.T.},{'NVJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'02',.T.},{'NVJ_CASJUR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Tema',.T.},{'Subject Code',.T.},{'Codigo Tipo de Assunto',.T.},{'Codigo Tipo de Tema',.T.},{'Subject Type Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NYB", M->NVJ_CASJUR) .AND. ExistChav("NVJ", M->NVJ_CASJUR + M->NVJ_CPESQ, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'03',.T.},{'NVJ_DASJUR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Assunto',.T.},{'Desc Asunto',.T.},{'Subj. Desc.',.T.},{'Descricao Tipo Assunto',.T.},{'Descripcion Tipo Asunto',.T.},{'Descr. of Subject Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ') + NVJ->NVJ_CASJUR, ' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NYB", 1, xFilial("NYB") + NVJ->NVJ_CASJUR, "NYB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'04',.T.},{'NVJ_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NVG", M->NVJ_CPESQ))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVGCPE',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVJ',.T.},{'05',.T.},{'NVJ_PESQUI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Pesquisa',.T.},{'Busqueda',.T.},{'Search',.T.},{'Descrição Pesquisa',.T.},{'Descripcion Busqueda',.T.},{'Search Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NVG', 1, XFILIAL('NVG') + NVJ->NVJ_CPESQ, 'NVG_DESC'), '')",.T.},{'NVGDES',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NVG', 1, XFILIAL('NVG') + NVJ->NVJ_CPESQ, 'NVG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )

aAdd( aSX3, {{'NVK',.T.},{'01',.T.},{'NVK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'02',.T.},{'NVK_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NVK',M->NVK_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NVK","NVK_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'03',.T.},{'NVK_CUSER',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuário',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Código do Usuário',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'Vazio().Or. UsrExist(M->NVK_CUSER)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'USR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'04',.T.},{'NVK_DUSER',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Usuário',.T.},{'Desc Usuario',.T.},{'User Desc',.T.},{'Descrição Usuário',.T.},{'Descripcion Usuario',.T.},{'User Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,USRRETNAME(M->NVK_CUSER),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'UsrRetName(NVK->NVK_CUSER)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'05',.T.},{'NVK_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NVG", M->NVK_CPESQ, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVGCPE',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'06',.T.},{'NVK_PESQ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Pesquisa',.T.},{'Investigacio',.T.},{'Search',.T.},{'Descricao da Pesquisa',.T.},{'Descripcion de la Invest',.T.},{'Search Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, POSICIONE('NVG', 1, XFILIAL('NVG') + NVK->NVK_CPESQ, 'NVG_DESC'), '')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NVG', 1, XFILIAL('NVG') + NVK->NVK_CPESQ, 'NVG_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'07',.T.},{'NVK_CCORR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Corresp',.T.},{'Cód Corresp',.T.},{'Rel.Code',.T.},{'Código Correspondente',.T.},{'Cod.Correspondiente',.T.},{'Related Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NVK_CCORR,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2NUQ',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'08',.T.},{'NVK_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corresp',.T.},{'Tienda Corre',.T.},{'Rel.Unit',.T.},{'Loja Correspondente',.T.},{'TiendaCorrespondiente',.T.},{'Related Unit',.T.},{'@!',.T.},{"(ExistCpo('SA2',FWFldGet('NVK_CCORR')+FWFldGet('NVK_CLOJA')).AND.JurValSA2('NVK_CCORR','NVK_CLOJA')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NVK',.T.},{'09',.T.},{'NVK_DCORR',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome Correspondente',.T.},{'Nombre Correspondiente',.T.},{'Related Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NVK->NVK_CCORR+NVK-> NVK_CLOJA,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1] /*+x[nPosCpo][1] */ < y[nPosArq][1]+y[nPosOrd][1] /*+y[nPosCpo][1]*/ } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo][1] )

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
					AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF + ;
					"   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF )
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If aSX3[nI][nJ][2]
				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
					( AllTrim( aEstrut[nJ][1] ) <>  'X3_RELACAO' .OR. ( AllTrim( aEstrut[nJ][1] ) == 'X3_RELACAO' .AND. Empty( SX3->( FieldGet( aEstrut[nJ][2] ) ) ) ) ) .AND. ;
					( AllTrim( aEstrut[nJ][1] ) <>  'X3_WHEN'    .OR. ( AllTrim( aEstrut[nJ][1] ) == 'X3_WHEN'    .AND. Empty( SX3->( FieldGet( aEstrut[nJ][2] ) ) ) ) ) .AND. ;
					!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"

					AutoGrLog( "Alterado campo " + aSX3[nI][nPosCpo][1] + CRLF + ;
					"   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF + ;
					"            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF )

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
					MsUnLock()
				EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


aAdd( aSIX, {'NVG','1','NVG_FILIAL+NVG_CPESQ+NVG_CCAMPO','Cód Pesquisa + Cod. Campo','Cod.Busqueda + Cod. Campo','Search Code + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','2','NVG_FILIAL+NVG_COD+NVG_CPESQ+NVG_CCAMPO','Codigo + Cód Pesquisa + Cod. Campo','Codigo + Cod.Busqueda + Cod. Campo','Code + Search Code + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','3','NVG_FILIAL+NVG_COD+NVG_DESC+NVG_CCAMPO','Codigo + Descricao + Cod. Campo','Codigo + Descripcion + Cod. Campo','Code + Description + Field Code','S','','','N'} )
aAdd( aSIX, {'NVG','4','NVG_FILIAL+NVG_CPESQ+NVG_COD','Cód Pesquisa + Codigo','Cod.Busqueda + Codigo','Search Code + Code','S','','','N'} )
aAdd( aSIX, {'NVG','5','NVG_FILIAL+NVG_DESC','Descricao','Descripcion','Description','S','','','N'} )
aAdd( aSIX, {'NVH','1','NVH_FILIAL+NVH_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVH','2','NVH_FILIAL+NVH_DESC+NVH_TPPESQ','Descricao + Tipo Pesq','Descripcion + Tipo Invest','Description + Search Type','S','','','N'} )
aAdd( aSIX, {'NVH','3','NVH_FILIAL+NVH_CAMPO+NVH_TPPESQ','Nome Campo + Tipo Pesq','Nombre Campo + Tipo Invest','Field Name + Search Type','S','','','S'} )
aAdd( aSIX, {'NVJ','1','NVJ_FILIAL+NVJ_CASJUR+NVJ_CPESQ','Cod Assunto + Cód Pesquisa','Cod Tema + Cod.Busqueda','Subject Code + Search Code','S','','','S'} )
aAdd( aSIX, {'NVJ','2','NVJ_FILIAL+NVJ_CPESQ','Cód Pesquisa','Cod.Busqueda','Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','1','NVK_FILIAL+NVK_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NVK','2','NVK_FILIAL+NVK_CUSER+NVK_CPESQ','Cód Usuário + Cód Pesquisa','Cod Usuario + Cod.Busqueda','User Code + Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','3','NVK_FILIAL+NVK_CPESQ','Cód Pesquisa','Cod.Busqueda','Search Code','S','','','S'} )
aAdd( aSIX, {'NVK','4','NVK_FILIAL+NVK_CCORR+NVK_CLOJA','Cód Corresp + Loja Corresp','Cód Corresp + Tienda Corre','Rel.Code + Rel.Unit','S','','','S'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		AutoGrLog( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7()
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX7" + CRLF )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'NVJ_CASJUR','001','NYB->NYB_DESC','NVJ_DASJUR','P','S','NYB',1,'xFilial("NVG") + M->NVJ_CASJUR','S',''} )
aAdd( aSX7, {'NVJ_CASJUR','002','""','NVJ_DASJUR','P','N','',0,'EMPTY(NVJ_CASJUR)','S','EMPTY(NVJ_CASJUR)'} )
aAdd( aSX7, {'NVJ_CPESQ','001','NVG->NVG_DESC','NVJ_PESQUI','P','S','NVG',1,'xFilial("NVG") + M->NVJ_CPESQ','S',''} )
aAdd( aSX7, {'NVK_CCORR','001','SA2->A2_NOME','NVK_DCORR','P','S','SA2',1,"xFilial('SA2')+FWFLDGET(' NVK_CCORR')+Alltrim(FWFLDGET(' NVK_CLOJA'))",'S',''} )
aAdd( aSX7, {'NVK_CLOJA','001','SA2->A2_NOME','NVK_DCORR','P','S','SA2',1,"xFilial('SA2')+FWFLDGET(' NVK_CCORR')+Alltrim(FWFLDGET(' NVK_CLOJA'))",'S',''} )
aAdd( aSX7, {'NVK_CPESQ','001','NVG->NVG_DESC','NVK_PESQ','P','S','NVG',1,'xFilial("NVG") + M->NVK_CPESQ','S',''} )
aAdd( aSX7, {'NVK_CUSER','001','USRRETNAME(M->NVK_CUSER)','NVK_DUSER','P','N','',0,'','S',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			AutoGrLog( "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
		EndIf

		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		If SX3->( dbSeek( SX7->X7_CAMPO ) )
			RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			MsUnLock()
		EndIf

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

AutoGrLog( CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL




//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

AutoGrLog( "Ínicio da Atualização" + " SX9" + CRLF )

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

aAdd( aSX9, {'NVG','001','NYE','NVG_CPESQ','NYE_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','002','NVK','NVG_CPESQ','NVK_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','003','NVJ','NVG_CPESQ','NVJ_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','004','NVA','NVG_CPESQ','NVA_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVK','001','NWO','NVK_COD','NWO_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVK','002','NWP','NVK_COD','NWP_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVY','001','NVZ','NVY_COD','NVZ_CDESP','S','1','N','','S','S'} )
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

		AutoGrLog( "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] )

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )


PutHelp( "PNVJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do Tipo de Assunto' )
aAdd( aHlpPor, 'Jurídico' )

PutHelp( "PNVJ_CASJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_CASJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de Descricao Tipo Assunto' )
aAdd( aHlpPor, 'Jurídico.' )

PutHelp( "PNVJ_DASJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_DASJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da pesquisa' )

PutHelp( "PNVJ_PESQUI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVJ_PESQUI" )


aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNVK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNVK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNVK_CUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Usuario' )

PutHelp( "PNVK_DUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_DUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Pesquisa' )

PutHelp( "PNVK_PESQ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_PESQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do correspondente da restrição' )

PutHelp( "PNVK_CCORR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Correspondente da restrição' )

PutHelp( "PNVK_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do correspondente da restrição' )

PutHelp( "PNVK_DCORR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NVK_DCORR" )

AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}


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
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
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


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet


/////////////////////////////////////////////////////////////////////////////


//--------------------------------------------------------------------
/*/{Protheus.doc} KillFld
Outros tratamentos especificos

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function KillFld()
Local aArea   := GetArea()
Local nI      := 0
Local aCampos := {'NVJ_CUSER','NVJ_DUSER'}

SX3->( dbSetOrder( 2 ) )

For nI := 1 To Len( aCampos )
	If SX3->( dbSeek( PadR( aCampos[nI], 10 ) ) )
		RecLock( 'SX3', .f. )
		dbDelete()
		MsUnlock()
	EndIf
Next

RestArea( aArea )
Return NIL

/////////////////////////////////////////////////////////////////////////////
Static Function KillInd()
Local aTabs := {"NVJ","NVK","NVG"}
Local nI, nX   
Local cLit  := '123456789ABCDEFGHIJKLMNOPRSTUWXYZ'
    
dbSelectArea( 'SIX' )
dbSetOrder( 1 )
                           
For nI := 1 To Len( aTabs )

	
	If SIX->( dbSeek( aTabs[nI] ) )
	
		For nX := 1 To Len( cLit )
			cSqlname := RetSqlName( aTabs[nI] )
			TcInternal( 60, cSqlname + "|" + cSqlname + SubStr( cLit, nX, 1 )  )
		Next
		
		/*
		While !SIX->( EOF() ) .AND. SIX->INDICE == aTabs[nI]
		cSqlname := RetSqlName( SIX->INDICE )
		TcInternal( 60, cSqlname + "|" + cSqlname + SIX->ORDEM )
		SIX->( dbSkip() )
		End
		
		SIX->( dbSeek( aTabs[nI]) )
		*/
		While !SIX->( EOF() ) .AND. SIX->INDICE == aTabs[nI]
			RecLock( 'SIX', .F. )
			dbDelete()
			MsUnlock()
			SIX->( dbSkip() )
		End
	EndIf
Next

Return NIL
