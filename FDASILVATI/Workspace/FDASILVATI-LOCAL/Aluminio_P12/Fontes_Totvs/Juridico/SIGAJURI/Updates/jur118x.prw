#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118X
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118X( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118X", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118X" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118X" )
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
			MsgStop( "Atualização não Realizada.", "JUR118X" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118X" )

	EndIf

EndIf

Return lOk


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  11/07/2014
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
				AutoGrLog( " " )
				AutoGrLog( " Dados Thread" )
				AutoGrLog( " --------------------" )
				AutoGrLog( " Usuário da Rede....: " + aInfo[nPos][1] )
				AutoGrLog( " Estação............: " + aInfo[nPos][2] )
				AutoGrLog( " Programa Inicial...: " + aInfo[nPos][5] )
				AutoGrLog( " Environment........: " + aInfo[nPos][6] )
				AutoGrLog( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 8 )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )
			FSAtuSX3()

			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX()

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


			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6()


			oProcess:IncRegua1( "Dicionário de tabelas sistema" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX5()


			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()

			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()


			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1()


			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlpX1()


			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLog( Replicate( "-", 128 ) )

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
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  11/07/2014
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
Local cX3Campo  := ""
Local cX3Dado   := ""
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


aAdd( aSX3, {{'RD0',.T.},{'46',.T.},{'RD0_TPJUR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Part. Juri?',.T.},{'¿Part. Juri?',.T.},{'LegalPartcp?',.T.},{'Participante do Jurídico?',.T.},{'¿Particip del Juridico?',.T.},{'Legal Participator?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(131) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'RD0',.T.},{'47',.T.},{'RD0_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PrcptrAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'ExistChav("RD0",M->RD0_SIGLA,9)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(131) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'M->RD0_TPJUR == "1"',.T.},{'',.T.},{'073',.T.},{'1',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'SA2',.F.},{'J8',.F.},{'A2_IRPROG',.F.},{'C',.F.},{1,.F.},{0,.F.},{'IRRF Prog',.F.},{'IRRF Prog',.F.},{'Prog IRRF',.F.},{'Calcula IRRF Progressivo',.F.},{ 'Calcula IRRF Progresivo'												, .F. },{'Calculate ProgressiveIRRF',.F.},{'@!',.F.},{'Pertence(" 12")',.F.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.F.},{'',.F.},{1, .F. },{Chr(132) + Chr(128), .T. },{'',.F.},{'',.F.},{'',.F.},{'N',.F.},{'A',.F.},{'R',.F.},{'',.F.},{'',.F. },{'1=Sim;2=Nao',.F.},{'1=Si;2=No',.F.},{'1=Yes;2=No',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'2',.F.},{'S',.F.},{'',.F.}} ) //X3_AGRUP
aAdd( aSX3, {{'SA2',.F.},{'13',.F.},{'A2_IBGE',.F.},{'C',.F.},{11,.F.},{0,.F.},{'Cod.IBGE',.F.},{'Cod.IBGE',.F.},{'IBGE Code', .F. },{'Codigo do IBGE', .F. },{'Codigo del IBGE', .F. },{'IBGE Code', .F. },{'@!', .F. },{'FS_VLCIDEST(6).and.(vazio().or.ExistCpo("VAM"))', .F. },{Chr(128) + Chr(137) + Chr(128) + Chr(128) + Chr(128) + Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128), .T. },{'',.F.},{'AM1',.F.},{1,.F.},{Chr(214) + Chr(192),.T.},{'',.F.},{'',.F.},{'',.F.},{'N',.F.},{'A',.F.},{'R',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'',.F.},{'S',.F.},{'',.F.}} )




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
				cX3Campo := AllTrim( aEstrut[nJ][1] )
				cX3Dado  := SX3->( FieldGet( aEstrut[nJ][2] ) )

				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( cX3Dado ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1] ), " ", "" ), 250 ) .AND. ;
					( cX3Campo <>  "X3_RELACAO" .OR. ( cX3Campo == "X3_RELACAO" .AND. Empty( cX3Dado ) ) ) .AND. ;
					( cX3Campo <>  "X3_WHEN"    .OR. ( cX3Campo == "X3_WHEN"    .AND. Empty( cX3Dado ) ) ) .AND. ;
					!cX3Campo  == "X3_ORDEM"

					AutoGrLog( "Alterado campo " + aSX3[nI][nPosCpo][1] + CRLF + ;
					"   " + PadR( cX3Campo, 10 ) + " de [" + AllToChar( cX3Dado ) + "]" + CRLF + ;
					"            para [" + AllToChar( aSX3[nI][nJ][1] )           + "]" + CRLF )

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
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

AutoGrLog( "Ínicio da Atualização" + " SX6" + CRLF )

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_JADTNAT','C','Este parâmetro define a natureza utilizada para cr','Parametro que definira la modalidad que se','Parameter defining which nature','iar o título de adiantamento.','utilizada para crear el titulo de anticipo','used to create the advance bill','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JADTPAR','C','Parâmetro utilizado para informar a parcela na ger','Parametro para informar la cuota para generacion','Parameter to inform the installment to generate','ação de título de adiantamento.','de titulo de anticipo','the advance bill.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JADTPRF','C','Defina o conteúdo do parâmetro com o prefixo do tí','Parametro para indicar el prefijo del titulo','Parameter to indicate the bill prefix','tulo criado como adiantamento.','en que se creara el anticipo','to create the advance.','','','','NWF','','','S','S'} )
aAdd( aSX6, {'  ','MV_JADTTP','C','Informe qual tipo de título será criado no adianta','Parametro para informar el Tipo de Titulo','Parameter to inform the Type of Bill to be','mento. Exemplo: RA (Recebimento Antecipado)','que se creara en el anticipo','created in advance.','','','','RA','','','S','S'} )
aAdd( aSX6, {'  ','MV_JADTTPR','C','Informe qual tipo de título provisório será criado','Parametro para informar el tipo de título','Parameter used to inform the prov.type of','no adiantamento. Exemplo: PR (Provisório)','provisional que se creara en el anticipo','bill to be created during advance.','','','','PR','PR','PR','S','N'} )
aAdd( aSX6, {'  ','MV_JALCADA','C','Utiliza Controle de Alçadas do módulo Compras?  1-','Utiliza control de pertinencias del Módulo de Comp','Uses purview control of Purchase Module.','Sim; 2-Não','ras (1=Si;2=No)','(1=Yes;2=No)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JALTCT','L','Ajusta as informações do contrato, ao alterar','¿Ajusta las informaciones de contrato al modificar','Adjust contract information when changing','as informações padrão do cliente? .T. True/Verdade','las informaciones estandares del cliente?.T.True/V','customer standard information','iro - Ajusta; .F. False/Falso - Não Ajusta.','erdad - Ajusta; .F. False/Falso - No Ajusta.','i- Adjust; .F. False - Does not Adjust','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JALTDSP','C','Habilita a manipulação de despesas pelo SIGAPFS?','¿Activar el manejo de los gastos por el SIGAPFS?','Do you want to enable the use of costs by','1-Sim; 2-Não','1=Si / 2=No','SIGAPFS? 1=Yes / 2=No.','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JANDCAN','C','Restringe a manipulação de lançamentos referente a','¿Restringe la manipulacion de asientos referente','Restricts manipulation of','andamentos? 1-Sim; 2-Não','a ejecuciones? 1-Si; 2-No','processes (1=Yes;2=No)','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JAPROVE','C','Defina o grupo de aprovação padrão (default) utili','Grupo de aprobacion default que se utilizara en la','Default Approval Group to be used to approve','zado na aprovação de garantias.','aprobacion de garantias.','Guarantees.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JATLIMI','C','Exibe mensagem para confirmar a atualização dos ca','Indica si el sistema mostrara el mensaje de confir','Indicates if a confirmation message is displayed','mpos, ao cadastrar um andamento como liminar? 1-Si','mac. para actual. de campos de prelim. al','to update preliminary order fields when registerin','m; 2-Não','registrar un proceso como preliminar (1=Si; 2=No)','g a stage as a preliminary order (1=Yes;2=No)','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JAVALIA','C','Habilita a avaliação da participação de Advogados','Habilita la evaluacion de participacion de abogado','enables partipation evaluation from','Credenciados, Envolvidos e Prepostos no Follow-up?','registrados, involucrados y apoderados en follow-u','accredited lawyers, involved and follow-up represe','1-Sim; 2-Não','1-Si; 2-No','1-Yes; 2-No','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JBLQDIS','C','Bloqueia a inclusão /alteração de registro quando','Bloquea inclusion/modificacion registro con fecha','Locks insertion/edition of record with date','a data é inferior à data de distribuição? 1-Sim; 2','inferior a la fecha de distribucion (1="Si";2="No"','inferior to distribution date? 1 - Yes;','-Não','-No','2 - No.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JBLQDTF','C','Bloqueia a inclusão / alteração do registro quando','Bloquear inclusion/modificacion de registro con fe','Locks the addition/edition of record with','a data é maior que a data atual? 1-Sim; 2-Não','cha superior a la fecha actual (1=Si;2=No)','a date higher than current one. (1=Yes;2=No)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JBLQFER','C','Permite incluir follow-up aos finais de semana e f','¿Permitir que se realice la inclusion de follow-u','Allow follow-up inclusion on','eriados? 1-Sim; 2-Não','ps los fines de semana y feriados? (1=Si;2=No','weekends and holidays? (1=Yes; 2=No)','','¿Permitir que se realice la inclusion de follow-','Allow adding follow-up inclusion','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JBLQINC','L','Bloqueia a edição dos campos Prognóstico e Objeto','¿Bloquea la edicion de campos prognostico y objeto','Block edition of fields Prognostic and Object','quando o processo é um Incidente? .T. True/Verdade','cuando el proceso es un incidente?.T. True/Verdad','when the process is an incident? .T. True - Blocks','iro - Bloqueia; .F. False/Falso - Não Bloqueia','- Bloquea; .F. False/Falso - No Bloquea','.F. False - Does not Block','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JBSIZE','C','Define o percentual para o grid em uma FWMBrowse n','Define el porcentaje para el grid en una FW','Establishes percentage for the grid on a FWMBROWSE','no SIGAJURI, para as resoluções de 800,1024 e 1280','en el modulo SIGAJURI, para las resol de 800, 1024','in SIGAJURI, for resolutions 800,1024','DPIs.','y 1280 dpi','and 1280 dpi','60,70,80','60,70,80','60,70,80','S','S'} )
aAdd( aSX6, {'  ','MV_JCASO1','C','Defina a sequência da numerção do Caso. 1 - Por cl','Secuencia de numeracion del caso, por cliente o','Case numbering sequence: by customer or','iente; 2 - Independente do cliente.','indepiendente del cliente ( 1 - Por Cliente / 2 -','not considering customer (1-By customer /','','Independente de cliente )','2 - Not considering customer).','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCASO2','L','Reaproveita lacunas existentes na numeração? .T. T','¿Reaprovecha los espacios existentes en la numerac','Reutilize existing numbering gaps','rue/Verdadeiro - Reaproveita; .F. False/Falso - Nã','cion? True/Verdad - Reaprovecha; .F. False/Fal','True - Reuses,','o reaproveita.','so - No reaprovecha.','.F. - Does not Reuse.','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCASO3','L','Preserva o número do Caso de origem no remanejamen','¿Preserva el numero del Caso de Origen en la','Keep the number of the Origin Case in','to do Caso? .T. True/Verdadeiro - Preserva; .F. Fa','Redistribucion de Caso?  .T.True/Verdadero - Prese','Case Relocation? .T. True - Preserves;','lse/Falso - Não Preserva.','rva;  .F. False/Falso - No Preserva.','.F. False - Does not preserve.','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCFGFIX','L','Indique se a configuração da pesquisa tem campos F','Indica si la configuracion de la busqueda tiene ca','Indicates if the search configuration is','ixos ou Configuráveis. .T. True/Verdadeiro - Fixos','mpos fijos o configurables .T.True/ Verdadero - Fi','made by fixed or configurable fields.','.F. False/Falso - Configuráveis.','jos .F. False/Falso - Configurables.','(.T.=Fixed/.F.=Configurable)','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCISSRV','L','Realiza a integração do SIGAPFS com o SISCOSERV?','Realiza integracion del SIGAPFS con SISCOSERV','Perform integration of SIGAPFS with SISCOSERV?','','','','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCLDTFP','N','Informe a quantidade de meses anteriores à data de','Numero meses anteriores a fecha vencimiento de la','Number of previous months the due date','vencimento da outorga para calcular a data final d','otorga para calculo de la fecha fin del protocolo','is given to calculate protocol','o protocolo.','el protocolo.','end date.','12','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCLDTIP','N','Informe a quantidade de meses anteriores à data de','Numero meses anteriores a fecha vencimiento de la','Number of previous months to due date for','vencimento da outorga para calcular a data inicia','de la otorga para calculo de la fecha de inicio de','calculation of protocol .','l do protocolo.','l  protocolo.','start date.','6','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCOBDSP','L','O usuário é obrigado a informar a observação de Nã','¿Obliga usuario a completar la observacion de no','Forces the user to fill in the note of','o Cobrável da Despesa? .T. True/Verdadeiro - Obrig','cobro del gasto? .T. True/Verdad - Obligatorio; .F','cost not collectable. .T. True - Mandatory;','atório; .F. False/Falso - Não obrigatório.','. False/Falso - No obligatorio.','.F. - Not Mandatory.','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCODFAV','C','Código do favorecido utilizado na geração do compr','Codigo de favorecido utilizado para generacion','Favoured person code used to generate the','omisso a pagar do Serviço Tabelado.','del compromiso por pagar del servicio controlado','payable commitment of service with price list.','','','','000001','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCONFAT','C','Cond. de Pagamento para  geracao de titulos','Cond. de Pago para generacion de titulos','Payment Term for generation of financ.','financeiros da fatura','financieros de la factura','bills of the invoice','USO NO MODULO SIGAPFS','USO EN EL MODULO SIGAPFS','USE IN SIGAPFS','01','01','01','S','S'} )
aAdd( aSX6, {'  ','MV_JCONVDS','C','Tipo de conversão das despesas de Faturamento de S','Indica Tipo de Conversion de los Gastos Fact Serv','Enter type of Inv. Serv. Exp. Converersion','erviços. 1- Conversão pela data de emissão; 2- Con','1 - Conversion por la fecha de emision / 2 - Conve','1 - Conversion per issue date / 2 - Conversion per','versão pela data da despesa.','por fecha del gasto','expense date','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JCONVLT','C','Tipo de conversão de Lançamentos Tabelados no Fatu','Indica el Tipo de Conversion de Astos. Contr. Fact','Indicates the entry conversion type','ramento de Serviços. 1-Data de Emissão; 2-Data de','Servicis (1 - Fecha Emision / 2 - Fecha de','of Serv.Invoic.price list (1-Issue Date/2 - Add.','Inclusão; 3-Data de Conclusão.','Inclusion / 3 - Fecha de Conclusion)','Date/3-Conclusion Date).','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCOTSUG','C','Cotação sugerida na fila de emissão. 1-Pela data d','Cotizacion sugerida en la cola de emision (1=Cotiz','Quotation suggested in issue file (1=Quotation of','e emissão da Fatura; 2-Pela data de emissão da Pré','acion de la fecha de emisioin de la factura; 2 Cot','Invoice Issue Date; 2=Quotation of Pre-Invoice','-fatura.','izacion de la emision de la factura previ','Issue Date).','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCPGINT','C','Informe a condição de pagamento para a Moeda Inter','Condicion de pago para la moneda internacional.','Payment Term for International Currency','nacional.  Exemplo: 001','Ejemplo: 001','Example: 001','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCPGNAC','C','Informe a condição de pagamento para a Moeda Nacio','Condicion de pago para la moneda nacional.','Payment Term for Local Currency','nal.  Exemplo: 001','Ejemplo: 001','Example: 001','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JCRYPAS','C','Informe o caminho para exportação do pdf pelo Crys','Camino para exportacion de pdf por Crys','Path to export Crystal','tal.','tal.','pdf.','','','','\spool','\spool','\spool','S','S'} )
aAdd( aSX6, {'  ','MV_JCRYSER','L','Defina a forma de geração dos relatórios Crystal,','Indica se los informes Crystal del SIGAJURI y','Indicate if Crystal reports of SIGAJURI and','se pelo Server ou SmartClient. .T. True/Verdadeiro','SIGAPFS se generaran a partir del SERVER o','SIGAPFS will be generated from SERVER or','- Server; .F. False/Falso - SmartClient.','SMARTCLIENT   .T. - SERVER / .F. - SMARTCLIENT','SMARTCLIENT .T.-SERVER / .F. - SMARTCLIENT','.F.','.F.','.F.','S','N'} )
aAdd( aSX6, {'  ','MV_JDESCLI','C','Informe a Conta Contábil utilizada para despesas d','Informe la cuenta contable utilizada para gastos d','Ledger account used for','e Clientes.','e clientes.','customer costs.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JDFTDES','L','Diferencia a numeração das Faturas de Despesas? .T','¿Diferencia Numeracion de Facturas de Gastos?','Different Numbering of Expenses Invoices?','. True/Verdadeiro - Diferencia; .F. False/Falso Nã','. True/Verdad - Diferencia; .F. False/Falso No','. True - Differentiates; .F. False/','o diferencia.','diferencia.','Does not differentiate.','.F.','.F.','.F.','S','S'} )
aAdd( aSX6, {'  ','MV_JDFTHON','L','Diferencia a numeração de Faturas de Honorários? .','¿Diferencia Numeracion de Facturas de Honorarios?','Different numbering of Fees Invoices?','T. True/Verdadeiro - Diferencia; .F. False/Falso -','T. True/Verdad - Diferencia; .F. False/Falso -','T. True - Differentiates; .F. False -','Não diferencia.','No diferencia.','Does not Differentiate.','.F.','.F.','.F.','S','S'} )
aAdd( aSX6, {'  ','MV_JDFTINT','L','Diferencia a numeração de Faturas Internacionais?','¿Diferencia Numeracion de Facturas Internacionales','Different Numbering of International Invoices?','.T. True/Verdadeiro - Diferencia; .F. False/Falso','? .T. True/Verdad - Diferencia; .F. False/Falso','T. True - Differentiates; .F. False -','- Não diferencia.','- No diferencia.','- Does not Differentiate.','.F.','.F.','.F.','S','S'} )
aAdd( aSX6, {'  ','MV_JDIVCAS','C','Critério para divisão do valor de faturamento por','Criterio por utilizar en la division del valor de','Criteria to be used in apportion of values of','Caso na emissão da Fatura. 1- Time Sheet (TS); 2-','Facturacion por Caso en la emision de la factura','Invoicing by Case in issue of invoice','Peso do Caso.','(1=”TS”;2=”Peso del Caso”)','(1=”TS”;2=”Importance of Case”)','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JDOCUME','C','Informe qual é o tipo de integração de anexos. 1-W','Indica el tipo de integracion de anexos.','Indicates the attachments integration type','orksite; 2- Base de Conhecimento.','(1=Worksite; 2=Base de Conocimiento)','(1=Worksite; 2=Knowledge Base)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JDTAGEN','L','Utiliza a Data de Vencimento com base nas parcelas','¿Utiliza Fecha de Vencimiento con base en las cuot','Use Due Date based on installments','? .T. True/Verdadeiro - Utiliza; .F. False/Falso N','as? .T. True/Verdad - Utiliza; .F. False/Falso','T. True - Uses; .F. False -','ão utiliza.','No utiliza.','Does not Use.','.T.','.T.','.T.','S','S'} )
aAdd( aSX6, {'  ','MV_JDTCVAD','C','Informe a data usada na conversão da moeda do Adia','Fecha usada en la convers. de moneda de Anticipo','Date used during advance currency conversion','ntamento. 1-Data de inclusão do controle de adiant','(1=Fecha de Inclusion de Cont. de Anticipo;','(1=Advance Control Insertion;','amento; 2-Data de emissão da fatura.','2= Fecha de emision de factura)','2= Invoice Issue Date).','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JDTENCE','N','Informe a quantidade de dias para lançamento da da','Numero de dias para asiento de la fecha de cierre','Number of days to enter closure','ta de encerramento.','.','date','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JDTENTR','N','Informe a quantidade de dias para lançamento da da','Cant. de dias para asiento de fecha','Number of days to enter','ta de entrada.','de entrada.','the inflow date.','','','','0','','','S','S'} )
aAdd( aSX6, {'  ','MV_JDTVLMO','C','É obrigatório o preenchimento dos campos: Data, Mo','Obligar el llenado de los campos de Fecha, Moneda','Do you wanto toforce the filling of','eda e Valor?1- Sim; 2- Não.','y Valor? (1=Si;2=No)','Date, Currency and Value fields? (1=Yes;2=No)','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JEMINF','L','Informe qual será a data de emissão do Documento F','Juridico - Fecha de Emissión del Doc. Fiscal de','Legal - Issue date of outflow tax document','iscal de Saída. .T. True/Verdadeiro - Data da Fatu','Salida. .T. True/Verdad - Fecha de Factura','.T. - True - Invoice Date','ra; .F. False/Falso - Data base.','; .F. False/Falso - Data base.','.F. False - Data base.','.T.','.T.','.T.','S','N'} )
aAdd( aSX6, {'  ','MV_JENCACR','C','Define o tipo de encerramento do processo ao cadas','Indica el tipo de cierre del proceso al registrar','Indicate the type of process closing when','trar um Acordo. 1-Automático; 2-Manual.','trar un acuerdo (1-Automatico,2-Manual)','registering agreement (1=automatic,2=manual)','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JENCAUT','C','O encerramento é automático ao encerrar o processo','Cierre Automatico si se cierra proceso','Automatic closure if when concluding the process','? 1- Sim; 2- Não.','1 = Si; 2 = No','1 = Yes; 2 = No','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JENCINC','C','Encerra automaticamente os Incidentes? 1-Sim; 2- N','Cierre automatico de incidentes','Incidents Automatic closure','ão.',"1 = 'Si , 2 = 'No'",'1 = Yes, 2 = No','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JENVTAB','C','Indica se o Cadastro de Envolvidos é tabelado, obr','Indica si el registro involucrados se controlara','Determines if involved file to be booked,','igando o preenchimento de Cliente e Loja. 1-Sim; 2','obligando o no el rellenado de Cliente y Tienda','is mandatory to fill in or not Customer','- Não.','(1=Si; 2=No)','and Unit (1=Yes; 2=No).','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JEXPPTA','C','Habilita a exportação personalizada por tipo de As','Habilita la exportac. personalizada por tipo de as','Enable a personalized export by type of legal','sunto Jurídico? 1- Sim; 2- Não.','unto juridico (1=Si;2=No)','subject (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JFECAUT','L','Define se os períodos de fechamento criados são:','Define si los periodos de cierre creados son:','Defines whether closing periods are created','.T. True/Verdadeiro - Abertos; .F. False/Falso - F','.T. True/Verdad - Abiertos; .F. False/Falso - C','.T. True -Open; .F. False - F','echados.','errados.','Closed','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JFLTPED','C','O campo Pedido Verba do cadastro de Pedido com val','Indica si el campo Pedido Concepto del arch Pedido','Indicates if the field Budget Order from Order w','or, é filtrado pelo objeto do Assunto Jurídico? 1-','con Valor se filtrara poer el objeto del tema','Value folder is filtered by the','Sim; 2- Não.','juridico','legal subject','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JFSINC','C','Habilita a fila de sincronização para integração c','Habilita la fila de sincronizacion para integrac.','Enables synchronization queue for integration','om outros sistemas? 1- Sim; 2- Não.','con otros sistemas (1=Si;2=No)','with other systems (1=Yes;2=No)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JFTJURI','C','Pela integração entre o JURI e PFS é obrigatório i','Indica si hay integracion entre SIGAJURI y SIGAPFS','Indicates if there is integration between','nformar o Escritório de Faturamento e a Tabela de','obligando informar oficina de fact, tab de hon','SIGAJURI and SIGAPFS forcing to inform invoice','Honorários no Cadastro de Cliente? 1-Sim; 2-Não.','en el archivo de cliente. (1=Si;2=No)','tbl. and fee office in cust.file (1=Yes;2=No).','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDATU','C','Habilita a atualização de documentos entre bases ?','Habilita la actualizac de documentos entre bases (','Enables the update of documents between','1- Sim; 2- Não.','1=Si;2=No)','bases (1=Yes;2=No).','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDBMA','L','Há desdobramento da nota quando o valor supera o d','Permite o no desdoblamiento de la fact donde valor','Allow invoice unfold where value is','o contrato? .T. True/Verdadeiro - Pergunta ao oper','es superior al valor de contrato','higher than contract value','ador; .F. False/Falso - Não pergunta ao operador.','Si .T. preguntara al operador si sigue','If .T. it asks operator if continues','.t.','.t.','.t.','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDBME','L','Há desdobramento da nota quando o valor é inferior','Permite o no el desdoblamiento fact donde valor','Allow or not the invoice unfold where value is','ao do Contrato? .T. True/Verdadeiro - Pergunta ao','es inferior al valor de contrato','lower than contract value','operador; .F. False/Falso-Não pergunta ao operador','Si .T. preguntara al operador si sigue','If .T. asks operator if it continues','.T.','.T.','.T.','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDDAN','C','Defina o nome do Database para documentos em Andam','Defina el nombre del Database de documentos en eje','Database name of documents under','ento.','cucion.','process.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDDEN','C','Defsina o nome do Database para documentos Encerrad','Defina el nombre del Database de documentos finali','Database name of concluded','os.','zados.','documents.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDDLL','C','Defina a .dll para a integração com o GED (Worksit','Defina la .dll para integracion con GED (Worksit','DLL name to integrate with','e).','e).','GED.','','','','SIGAGEDW.dll','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDSER','C','Defina o Server GED (Worksite);','Nombre del Server GED','GED server name','','','','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JGEDTL','L','Habilita o Trust Login na integração com o GED (Wo','¿Habilita Trust Login en la integracion con GED (W','Do you want to block Trust Login','rksite)? .T. True/Verdadeiro - Habilita; .F. False','orksite)? .T. True/Verdad - Habilita; .F. False','to integrate with GED? .T. True - Enable; .F. Fals','/Falso - Não Habilita.','/Falso - No Habilita.','e - Does not Enable','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JHBPESA','C','Habilita a tela de pesquisa de Andamentos? 1-Sim;','Habilita la pantalla de busqueda de procesos (1=Si','Enable follow-up search screen (1=Yes;','2- Não.','2=No)','2=No)','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JHBPESF','C','Habilita a tela de pesquisa de Follow-ups? 1- Sim;','Habilita la pant de busqueda de follow-ups (1=Si','Enable follow-up search screen (1=Yes;','2- Não.','2=No).','2=No).','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JHBPESG','C','Habilita a tela de pesquisa de Garantias/Alvarás?','Habilita la pant. de busqueda de garantias/autoriz','Enables the search screen of warranties/','1- Sim; 2- Não.','(1=Si;2=No)','charter (1=Yes;2=No).','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JHEXPO','C','Retira o hifen e utiliza a linha de agrupamento na','Retira guion y utiliza linea de agrupacion en la','Retira Hifen e utiliza linha de agrupamento na','Exportação Personalizada? 1-Sim, 2-Não.','exportacion personalizada (1=Si, 2=No)','exportação personalizada (1=Sim, 2=Não)','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JHSTCTR','C','Informe o valor do histórico do Controle de Adiant','Utilizado para informar el valor del Historial del','Used to inform advance control','amento.','control de anticipo','history value.','','','','Solicitacao efetuada atraves da emissao da fatura','','','S','S'} )
aAdd( aSX6, {'  ','MV_JIMGFT','C','Informe o caminho para recuperar a imagem das Fatu','Informe el camino para recuperar la imagen de las','Path to recover the invoice','ras.','facturas.','image.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JIMPAUT','C','Habilita a importação automática de documentos ?','Habilita la importacion automatica de documetos','Enables documents automatic import','1-Sim; 2-Nao.','(1=Si; 2=No)','(1=Yes;2=No).','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JINSTST','C','A publicação importada para o Cadastro de Andament','Indica si la publicacion importada p/ registro de','Indicates whether the publication imported to','o como Sentença, terá o campo Instância preenchido','ejecucion como sentencia tendra campo de instancia','course register as a sentence has instance field','com a Instância atual? 1-Sim; 2-Não.','rellenado con la instancia actual (1=Si;2=No)','filled out with the current instance (1=Yes;2=No)','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JINTERH','C','Integra com o RH? 1-Sim; 2-Não.','Integracion con RH (1=Si;2=No)','Do you want to integrate with HR?','','','(1=Yes;2=No).','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JINTJUR','C','Habilita a integração jurídica de bases ? 1- Ativa','Habilita la integracion juridica de bases','Enables Legal integration of bases.','da; 2- Desativada.','Activo = 1; Desactivado = 2','Enable = 1; Disable = 2','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JINTVAL','C','Utiliza a integração de valores com os módulos Fin','Utiliza integracion de valores con Financiero y','Uses integration of Financial and','anceiro e Contábil? 1- Sim; 2- Não.','Contabilidad (1=Si;2=No)','Accounting values (1=Yes;2=No)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JKPASS','C','Defina a senha para conexão com o Webservice da Ku','Defina la contrasena para conexion al webservice','Password to connect Kurier web','rier.','de Kurier.','service.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JKURL','C','Defina a URL do Webservice da Kurier para efetuar','Defina Url de webservice de Kurier para realizar','Url of Kurier web service for','a conexão.','la conexion.','connection.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JKUSER','C','Defina o usuário na conexão com o Webservice da Ku','Defina el usuario en la conexion con Webservice  d','User to connect Kurier web','rier.','e Kurier.','service.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JLANC1','N','Defina a quantidade de dias úteis para permitir la','Cantidad de dias habiles para permitir registros','Number of running days to allow entries','nçamentos após o encerramento do Caso.','luego de la finalizacion del caso','after case closing.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JLEVGAR','C','Encerra o processo apenas quando o valor em juizo','Permitir que el proceso se finalice solo si','Allow process to be closed only if','da Garantia é igual a zero (0)? 1- Sim; 2- Não.','vlr en juicio de la Garantia es igual a cero (1=Si','value in court of Guarantee is zero (1=Yes','',';2=No), Valor Estandar: 2.',';2=No), Default Value: 2.','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JLIMTAB','N','Qual é o menor dia para encerrar o processo, para','Dia minimo de cierre del proceso para','Dia minimo de encerramento do processo para','geração de lote de Lançamentos Tabelados no mês?','generar lote de Asientos controlados del mes','gerar lote de Lancamentos Tabelados do mes','Se 99 nunca gera lote no mês de encerramento.','(99 nunca genera en el mes de cierre).','(99 nunca gera no mes de encerramento).','0','','','S','S'} )
aAdd( aSX6, {'  ','MV_JLOJFAV','C','Informe o código da Loja do Favorecido para geraçã','Codigo de la Tienda del favorecido para generacion','Unit code of favoured person to','o do documento a pagar do Serviço Tabelado.','del documento por pagar del servicio controlado','generate a payable document of a service with','','','price list.','01','','','S','S'} )
aAdd( aSX6, {'  ','MV_JMODO','C','Informe o Modo de Prestação usado na integração co','Modo de Prestacion, usado para integrar con','Provision Mode, used for integration with','m o SISCOSERV.','SISCOSERV','SISCOSERV','','','','','','','S','N'} )
aAdd( aSX6, {'  ','MV_JMOENAC','C','Informe a moeda nacional utilizada na conversão de','Indica que moneda nacional se utiliza en la','Enter national currency to use','valores do Faturamento de Serviços.','conversion de valores de la facturacion de servici','conversion of services invoicing values','','','','01','01','01','S','S'} )
aAdd( aSX6, {'  ','MV_JMOTCAN','C','É obrigatório informar o motivo de cancelamento da','Posibilitar la obligatoriedad del rellenado','Forces the filling of reason of','s faturas? 1- Sim; 2- Não.','del motivo de anulacion de las facturas.','invoices cancellation.','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JMOTREM','C','Defina o motivo padrão utilizado no remanejamento','Motivo estandar usado en el remanejo de','Standard reason used in relocation of','de Processos Encerrados.','Procesos finalizados.','closed Processes.','','','','','','','S','N'} )
aAdd( aSX6, {'  ','MV_JNATDES','C','Indica a natureza da despesa utilizada na gravação','Indica la modalidad del gasto que se utilizara en','Indicates the nature of the expense that is useful','do título no Contas a Pagar.','grabacion del titulo en el cuentas por pagar.','recording of the bill in the accounts payable.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNATFAT','C','Defina a natureza para geração de títulos financei','Modalidad para generar titulos financieros de la','Nature for financial bills generation','ros da fatura.','factura','invoice','','USO EN EL MODULO SIGAPFS','USE IN THE SIGAPFS MODULE','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNATGAR','C','Indica a natureza da garantia utilizada na gravaçã','Indica la modalidad de la garantia que se utilizar','Indicates category of warranty used during','o do título no Contas a Pagar.','a en la grabacion del titulo en cuentas por pagar.','saving of accounts payable bill.','','','','IRF','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNATUCP','C','Defina o código da Natureza utilizado na geração d','Codigo de la modalidad utilizada al generar el','Nature Code used in the generation of','o compromisso a pagar do Serviço Tabelado.','compromiso por pagar del servicio listado','payable duty of the fixed service','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNBS','C','Defina o código para a Classificação Fiscal de Ser','Codigo para clasificacion fiscal de servicios usad','Code for tax classification of services used','viço na integração das faturas do SIGAPFS com o SI','en integracion de facturas SIGAPFS con el modulo','in the integration of SIGAPFS invoices with module','SCOSERV.','SISCOSERV','SISCOSERV','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNDESPE','C','Defina a natureza usada na geração de Títulos de','Modalidad usada para generar titulos de gastos','Type used for integration of expense documents','Despesas. Esta configuração não deve gerar imposto','Esa modalidad debe configurarse para que no','This type should have configuration so that','s.','genere impuestos.','ão generates taxes.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNFTHON','C','Informe numeração diferenciada para Faturas de Hon','Informe numeracion especial para facturas de honor','Differente numbering for Fees','orários.','arios.','Invoices','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNFTINT','C','Informe numeração diferenciada para Faturas de Des','Informe numeracion diferenciada para facturas de g','Differente numbering for International','pesas.','astos.','Invoices.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNRCCAS','C','Defina o código do campo Custom do Caso GES (Works','Defina el codigo del campo Custom del Caso GES (Wo','Code of field case customiz. in GED','ite).','rksite).','(WORKSITE).','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNRCCLI','C','Defina o código do campo Custom do Cliente GED (Wo','Codigo campo custom de cliente en GED (WORKSITE','Code of field customer customization in GED','rksite).',')','(WORKSITE).','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNTDES','C','Informe numeração diferenciada para Faturas de Des','Informe numeracion diferenciada para facturas de g','Differente numbering for Expenses','pesas.','astos.','invoices.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNUCLI','L','Utiliza as lacunas na numeração de Clientes?','¿Utiliza los huecos en la numeracion de clientes?','Do you want to use customer','.T. True/Verdadeiro - Utiliza; .F. False/Falso -','.T. True/Verdad - Utiliza; .F. False/Falso -','numbering gaps?.T. True - Uses; .F. False -','Não utiliza.','No utiliza.','Does not use.','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JNUMPRO','C','Habilita travamento de inclusão duplicada para núm','Trabar la inclusion duplicada de numero de proceso','Locks the addition of process number','ero de processo?  1- Habilita; 2- Desabilita.','(1=Habilitado; 2=Inhabilitado)','(1=Enable; 2=Disable).','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JOBRENC','C','Os campos da aba Encerramento são de preenchimento','¿Obligar el rellenado de los campos de valor de','Obly filling value fields of','obrigatório? 1- Sim; 2- Não.','cierre? (1=Si;2=No)','closure? (1=Yes;2=No)','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JOBRENV','C','Está habilitada a obrigatoriedade de preenchimento','¿Esta habilitada la obligatoriedad de relleno','Forces the filling of customer and unit','dos campos Cliente e Loja no Envolvido? 1 - Habil','de los campos Cliente y Tienda en involucrado? 1','fields involved. 1-Enables;','itada; 2- Desabilitada.','Habilitada; 2- No habilitada.','2 - Disables.','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JORDENA','C','Informe a ordenação de pesquisa e relatório do pro','Ordenacion Busqueda e Informe Proceso','Orders process search and report','cesso. 1-Cliente\Loja\Caso; 2-Autor\Réu.','(1 - Cliente\Tda\Caso, 2 - Autor\Reu)','(1-Customer\Unit\Case, 2-Perpetrator\Defendant).','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JORDPAR','C','Informe a ordem para os lançamentos nas telas de O','Define el orden de los asientos en las pantallas d','Define transaction ordering on screens of','peração e Revisão de Pré-Fatura. 1-Cód do Particip','e operac.y revis.de fact.previa por el codigo del','Operat. and Review of Proforma Invoice by Code of','ante (RD0_COD); 2-Sigla (RD0_SIGLA).','del Partic. (RD0_COD)-1 ou pela Sigla (RD0_SIGLA)-','Partic. (RD0_COD)-1 or by Short (RD0_SIGLA)-2','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPACUNI','L','.T. True/Verdadeiro-Conteúdo do parâmetro MV_1DUP','Graba blancos en el campo E1_PARCELA (.F.) cuando','Grava brancos no campo E1_PARCELA (.F.) quando','(parc.a vista); .F. False/Falso-Grava brancos no c','la factura sea al contado. En caso contrario (.T.)','a fatura for a vista. Caso contrario (.T.),','ampo Parc.do Título(E1_PARCELA) para fat. a vista.','respeta el param. MV_1DUP (en cuotas./al contado)','respeita o param. MV_1DUP (parc./a vista)','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPARTSD','N','O campo Participante da divisão Time-Sheet (TS) es','Indica si el campo de Particip. de divis. de TS','Indicates if the coworker field of division of TS','tá habilitado? 1- Sim; 2- Não.','estara habilitado o no. (1=si, 2=no)','will be enable or not. (1=yes, 2=no)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPASFAT','C','Informe o caminho para guardar os relatórios de Fa','Informe el camino para guardar los informes de Fac','Path to keep the invoice','turamento.','turacion.','reports.','','','','\relatorios_faturamento\','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPASGRF','C','Pasta de Agrupamento de Faturas cria subpastas na','Carpeta de agrupamiento de Facturas','Grouping folder of Invoices','pasta Faturamento, conforme campos da tabela NXA.','Crea subcarpetas en la carp de factur. conforme','Creates subfolders in invoicing folder according','Ex.:Cód.Cliente NXA_CCLIEN + Código Loja NXA_CLOJA','campos de NXA, ej: NXA_CCLIEN + NXA_CLOJA','to NXA fields, ex: NXA_CCLIEN + NXA_CLOJA','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPASGRP','C','Pasta de Agrupam.de Pré-Faturas cria subpastas na','Carpeta de agrupam. de prefacturas','Grouping folder of Pro forma invoices','Pasta Faturamento, conforme campos da tabela NX0.','Crea subcarpetas en carp. de factur. conforme los','Creates subfolders in invoicing folder according','Ex.:Cód.Cliente NX0_CCLIEN+ Código Loja NX0_CLOJA.','campos de NX0, ej: NX0_CCLIEN + NX0_CLOJA','fields of NX0, ex: NX0_CCLIEN + NX0_CLOJA','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPASPRE','C','Informe o caminho para gravar as Pré-faturas expor','Informe el camino para grabar las prefacturas expo','Location to save the exported','tadas.','rtadas.','proforma invoices.','','','','relatorios_prefatura','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPERLEV','C','Qual é o percentual de valor permitido no levantam','Porcentaje de valor que el analisis puede ser','Percentage of value the survey can be','ento, superior ao valor da garantia.','superior al valor de la garantia','superior to guarantee value','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPREFAT','C','Informe o prefixo para a geração dos títulos finan','Prefijo para generacion de titulos financieros de','Prefix for financial bills invoice generation','ceiros da fatura.','factura','document','','USO EN EL MODULO SIGAPFS','USE IN SIGAPFS MODULE','PFS','PFS','PFS','S','S'} )
aAdd( aSX6, {'  ','MV_JPRODD','C','Informe o Produto de Despesas para a geração do Do','Producto de gastos para generar documento','Product of expenses to generate','cumento Fiscal.','fiscal','tax document','','USO EN EL MODULO SIGAPFS','USED IN SIGAPFS MODULE','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JPRODH','C','Informe o Produto de Honorários para a geração do','Producto de honorarios para generar de documento','Product of fees to generate','Documento Fiscal.','fiscal','tax document','','USO EN EL MODULO SIGAPFS','USED IN SIGAPFS MODULE','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JQMES1A','N','Quantidade de meses para cálculo da previsão de té','Numero meses para calcular prevision de conclusion','Number of months to calculate conclusion preview','rmino do processo, a partir da data da sentença de','del proceso a partir de fech sentencia de 1a','of the process as off sentence of the first','1ª instância.','instancia','instance','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JQMES2A','N','Quantidade de meses para cálculo da previsão de té','Numero eses para calcular prevision de conclusion','Number of months to calculate conclusion preview','rmino do processo, a partir da data da sentença de','del proceso a partir de fech sentencia de 2a','of the process as of the sentence fate of the 2nd','2ª instância.','instancia','instance','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JQMESDT','N','Quantidade de meses para cálculo da previsão de té','Cantidad de meses para calculo de la la prevision','Number of months to calculate the end of','rmino do processo, a partir da data da distribuiçã','de termino del proceso, a partir de la fecha de di','prevision of process from distribution','o.','stribucion.','date.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JQMESTS','N','Quantidade de meses para cálculo da previsão de té','Numero de meses para calcular la prevision de fina','Number of months to calculate the estimation of','rmino do processo, a partir da data da sentença do','lizacion del proceso a partir de la fecha de la se','process conclusion from the date','Tribunal Superior.','ntencia de tribunal superior','of high court award.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JRECTS','C','Informe a partir de qual mês-ano do lançamento dos','indica a partir de cual ano-mes de asiento de los','indica a partir de qual ano-mês de lançamento dos','Time-Sheets(TS) se fará o recálculo, na emissão','time sheets se hara el recalculo en el momento de','time sheets será feito o recálculo no momento da','da pré-fatura.','la emision de las facturas previas','emissão das pré-faturas','0000-00','','','S','S'} )
aAdd( aSX6, {'  ','MV_JRELCON','C','Informe o código do tipo de envolvimento a conside','Infomar el(los) codigo(s) de tipo(s) de envolvimie','Enter the code(s) of involvement type(s) to be','rar no relatório. Se mais de um código, separe-os','nto por considerarse en el informe. Separar por ba','considered in the report. Separate by slash','entre barras (/).','rra (/)','(/)','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JREMPRO','L','A rotina Remanejamento transfere somente os proces','¿La rutina de remanejo transferira solo','Will  the relocation routine transfer only','sos em andamento? .T. True/Verdadeiro - Sim; .F. F','los procesos en marcha?','the processes in progress?','alse/Falso - Não.','(.T. -> Si / .F. -> No)','(.T. -> Yes / .F. -> No)','.T.','','','S','N'} )
aAdd( aSX6, {'  ','MV_JRESUFW','C','Defina para a inclusão, o código padrão de resulta','Define cod. estandar del resultado del follow-up','Establishes standard code of follow-up result for','do do follow-up.','para inclusion','inclusion','','','','001','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_JRSTCAD','C','Informe se está ativa a restrição de cadastros bás','Utiliza restriccion de registros basicos','Uses restriction of standard files (1=Yes;2=No)','icos. 1 - Sim; 2 - Não.','(1=Si;2=No), Valor estandar: 2; para indicar','Standard Value: 2; to indicate if','','restriccion estará activa o no.','restriction is active or not.','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JRTPAS','C','Executa restrição por Tipo de Assunto Jurídico ao','Ejecuta restriccion de tipo de asunto juridico al','Executes restriction of legal matter type when','pesquisar processos para vínculo? 1 - Sim; 2 - Não','investigar procesos para vinculo? (1=Si, 2=No)','searching processes to association?(1=Yes, 2=No)','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JSERNF','C','Informe a série para a geração de Documentos Fisca','Juridico - Serie para generar los Documentos','Legal - Series to generate Ouflow','is de Saída.','Fiscales de Salida','Tax Documents','','','','','','','S','N'} )
aAdd( aSX6, {'  ','MV_JSOCAND','C','Informar o código do cadastro de Situação do envol','Informar el codigo del archivo de Situacion de env','Enter the code of involved party Status register','envolvido, como sendo “Em Andamento”','olvimiento como siendo “En proseguimiento”','as In Progress','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JSONOFF','N','Informe o tipo de Integração SISCOSERV. 1-On-line;','Informe el tipo de Integracion SISCOSERV. 1-Online','SiscoServ 1-ONLINE 2-OFFLINE','2- Off-line.','2- Offline.','Integration','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JSUGPRO','C','Sugere o prognostico automaticamente de acordo com','Sugiere pronostico automaticamente de acuerdo con','Suggests the prognosis automatically according to','o objeto? (1="Sim";2="Nao")','o objeto? (1="Sim";2="Nao")','the object? (1=Yes;2=No)','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JTDPEND','L','Habilita a opção "Emite Tudo Pendente" na tela de','Habilita la opcion "Emite Todo Pendiente" en pant.','Enables the option "Issues all pending items"','emissão de pré-fatura','emsiion de prefactura','in pre-invoice issue screen.','( .T. - Habilita / .F. - Desabilita )','( .T. - Habilita / .F. - Inhabilita )','( .T. - Habilita / .F. - Desabilita )','.T.','','','S','N'} )
aAdd( aSX6, {'  ','MV_JTEMPO2','C','Define unidade de lancamento da timesheet onde','Define unidad de asiento de timesheet donde','Define unidade de lancamento da timesheet onde','U=UT / F=Hora Fracionada / T=Tempo (HH:MM)','U=UT / F=Hora Fraccionada / T=Tiempo (HH:MM)','U=UT / F=Hora Fracionada / T=Tempo (HH:MM)','','','','U','','','S','N'} )
aAdd( aSX6, {'  ','MV_JTER95B','C','Informar o(s) código(s) de tipo de envolvimento pa','Informar el o los codigos de tipo de compromiso','Enter the type of envolvement code(s) to the','ra o relatório do societário, separar os dados por','para informe del societario, separar datos por','societary report, separate data by','"/". Ex: 01/02/03','"/". Ej :01/02/03','"/". Ex: 01/02/03','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTESNF','C','TES para geracao de documento','TES para generar de documento','TIO to generate document','','','','USO NO MODULO SIGAPFS','USO EN EL MODULO SIGAPFS','USED IN SIGAPFS MODULE','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTETVCO','C','Informar o(s) código(s) de tipo de envolvimento pa','Informar lo(s) codigo(s) de tipo de envolvimiento','Enter the code(s) of involvement type to lock','para trava de concessões','para traba de concesiones','concessions','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTHEDTM','C','Gravar Horas Extras na Data da 1a. Marcacao Qdo. o','Grabar Horas Extras en Fecha de 1a. Marcacion s','Save the 1st registration date overtime if the','Tipo de H.E. do Proximo dia for equivalente e o Pa','Tipo de H.E. del Proximo dia es equivalente y el','overtime type for the next day is the same and','rametro MV_APHEDTM estiver com "S": S=Sim,N=Nao','parametro MV_APHEDTM tiene "S": S=Si,N=No.','parameter MV_APHEDTM is "S": S=Yes,N=No','S','S','S','S','S'} )
aAdd( aSX6, {'  ','MV_JTIPFAT','C','Tipo do Titulo Financeiro gerado atraves de fatura','Tipo de Titulo Financiero generado a traves de fac','Type of Financial Bill generated as of the invoice','','','','','','','FT','FT','FT','S','S'} )
aAdd( aSX6, {'  ','MV_JTIPOCP','C','Codigo do tipo de codumento a pagar a ser','Codigo de tipo de dodumento por pagar por','Type of payable document code to be','gerado para o servico tabelado','por generarse para el servicio controlado','generated for tabulated service','','','','DP','DP','DP','S','S'} )
aAdd( aSX6, {'  ','MV_JTLATVR','C','Indica se o sistema abrirá a tela de 1=Valores do','Indica si el sistema abrira la pantalla de valores','Indicates whether system opens the screen of value','processo ou 2=Valores em discussão, para atualizaç','de proces. o val. en discusion para actualizacion','process in update discusstion when','ão ao se cadastrar um andamento como sentença.','al registrar un proceso como sentencia','registering ongoing sentence.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTPCONF','C','Indica a cotação utilizada nas conversões dos','Indica la cotizacion utilizada en las conversiones','Indica a cotação utilizada nas conversões dos','titulos das faturas do SIGAPFS (1=cotação usada','de los titulos de las facturas del SIGAPFS (1=coti','titulos das faturas do SIGAPFS (1=cotação usada','na Fatura; 2= cotação Diária)','zacion usada en la Factura; 2= cotizacion diaria)','na Fatura; 2= cotação Diária)','1','','','S','N'} )
aAdd( aSX6, {'  ','MV_JTPCONV','C','Indica o tipo de cotações utilizadas nas conversõe','Indica el tipo de cotizaciones usadas en las con','Indicates the type of quotations used in','s (1 = Diária; 2 = Mensal)','versiones (1 = Diaria; 2 = Mensual)','conversions (1 = Daily; 2 = Monthly)','','','','1','1','1','S','N'} )
aAdd( aSX6, {'  ','MV_JTPDOC','C','Tipo Documento Juridico: <R> Rede ou <G> GED (WORK','Tipo Documento Juridico: <R> Red o <G> GED (WORK','Type of Legal Document: <R> Net or','SITE)','SITE)','<G> GED (WORKSITE).','','','','G','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTPENAC','C','Indica o codigo do motivo de encerramento para sug','Indica el codigo del motivo de cierre para sug','Indicate the reason code of closing for suggestion','estao ao cadastrar um acordo.','erencia al registrar un acuerdo.','to register an agreement.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTPIMP','C','Tipo da importacao de arquivos (1=XML, 2=KURIER,','Tipo de importac. de archivos (1=XML, 2=KURIER,','Type of file import (1=XML, 2=KURIER,','3=AMBOS)','3=AMBOS)','3=BOTH)','','','','3','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTPLEAU','C','Codigo do Tipo que sera usado no Levantamento','Codigo del Tipo que se usara en la Recoleccion','Type of code used in','Automatico das Garantias','Automatica de Garantias','Warranty Automatic Survey.','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTPSGAR','N','Tipo de relacionamento entre garantia e alvara par','Tipo de relacion entre garantia y autorizacion par','Type of relationshop between guarantee and license','a calcular o saldo em juizo: <1> Com Vinculo ou <2','calcular el saldo en juicio: <1> Con Vinculo o <2','and calculate balance in court: <1> w relation or','> Sem Vinculo','> Sin Vinculo','<2> w/o relation','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTRFWDR','C','Bloqueia follow-up com data retroativa? (1=Sim;2=N','¿Bloquea follow-up con fecha retroactiva? (1=Si;2','Block follow-up with retroactive date (1=Yes;2=','ao)','=No)','No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTRVADT','C','Bloquear a inclusao de andamentos com data futura','¿Bloquear inclusion seguimientos con fecha futura','Block inclusion of progress with future date','ou inferior a data de distribuicao?(1=Sim;2=Nao)','o inferior a la fecha de distribucion?(1=Si;2=No','or lower than distribution date? (1=Yes;2=No)','ou inferior a data de distribuicao?(1=Sim;2=Nao)','o inferior a la fecha de distribucion?(1=Si;2=No)','or lower than distribution date? (1=Yes;2=No)','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTRVAND','C','Bloquear a inclusao de andamentos com data futura','¿Bloquear inclusion de anticipos con fecha futura','Do you want to lock the insertion of advances with','ou inferior a data de distribuicao?(1=Sim;2=Nao)','o inferior a la fecha de distribucion?(1=Si;2=No)','future or inferior distribution date? (1=Yes;2=No)','','','','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTRVEMP','C','Trava o campo "Empresa" na tela de envolvidos quan','Bloquea el campo "Empresa" en la pantalla de invol','Locks field "Company" on screen when','do a opção "Cliente" é marcada como "Não"','ucrado cuando la opcion "Cliente" se marque  " No"','option "Customer" is marked as "No".','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTVCONC','C','Habilita a trava de concessões por sócio (1=Sim;2=','Activa la traba de concesiones por socio (1=Si;2=','Enables concessions to be locked by partner (','Não)','No)','1=Yes;2=No)','','','','2','','','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENAN','C','Bloqueia as operacoes na tela de Andamento quando','Bloquea operaciones en la pantalla Seguimiento cua','Block operations in Process screen when','o processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is closed? (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENDP','C','Bloquear as operacoes na tela de Despesas quando o','¿Bloquear operaciones en la pantalla Gastos cuando','Block operations in Expenses screen when','processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is closed? (1=Yes;2=No)','processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is closed? (1=Yes;2=No)','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENFW','C','Bloqueia as operacoes na tela de Follow-up quando','¿Bloquea operac en la pantalla de Follow-up cuando','Block operations in Follow-up screen when','o processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is closed? (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENGA','C','Bloquear as operacoes na tela de Garantias quando','¿Bloquear operaciones en pantalla Garantias cuando','Block operations in Guarantees screen when','o processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is closed? (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENJF','C','Permitir alterar com justificativa as telas bloque','¿Permitir modificar con justificativa las pantalla','Allow changing with reasons blocked screens','adas no encerramento do processo? (1=Sim;2=Nao)','bloqueadas en el cierre del proceso? (1=Si;2=No)','when closing the process? (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENPD','C','Bloquear as operacoes na tela de Pedidos quando o','¿Bloquear operaciones en la pantalla Pedidos cuand','Block operations in Orders Screen when','processo estiver encerrado? (1=Sim;2=Nao)','se cierre el proceso? (1=Si;2=No)','process is concluded? (1=Yes;2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENPH','C','Bloquear as operacoes na tela de Pedidos Docs RH q','¿Bloquear oper. en la pantalla Pedidos Docs RRHH','Block operations in Orders screen when HR docs','uando o processo estiver encerrado? (1=Sim;2=Nao)','cuando se cierre el proceso? (1=Si;2=No)','when process is concluded? (1=Yes; 2=No)','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVENPR','C','Bloqueia as operacoes na tela de Processo quando o','¿Bloquea operac en la pantalla de Proceso cuando','Block operations in Process screen when','mesmo estiver encerrado?','se lo cierre?','it is closed?','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JTVRSEN','C','Indica se o sistema mostrará a mensagem de confirm','Indica si el sistema mostrara el mensaje de conf','Indicates whether system displays a message to','ação para atualização de valores ao se cadastrar u','irmacion para actual. de valores al registrar','update values when registering a sentence ongoing','m andamento como sentença (1=Sim;2=Não)','un proceso como sentencia (1=Si;2=No)','(1=Yes;2=No)','1','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURCART','C','Define no Sigaloja se o juros p/ o Cartao Credito','Define en SIGALOJA si los intereses para la tarje-','Define in Pt. of Sales if the interest rts for the','parcelado sera cobrado pela ADMINISTRADORA ( A )','ta de credito en cuotas seran cobrados por (A) la','credit card in installments will be charged by the','ou pelo ESTABELECIMENTO de venda -> ( E ).','ADMINISTRADORA o por (E) el ESTABLECIMIENTO de ven','ADMINISTRATOR (A) or by the SALES ESTABLISH. (E)','A','A','A','S','S'} )
aAdd( aSX6, {'  ','MV_JURHS1','L','Habilitar a gravacao dos historicos','Habilitar la grabacion de los historiales','Enable history saving.','','','','','','','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURHS2','L','Considerar a alteração dos cadastros ajustando o','¿Considera la modificacion de los archivos ajustan','Consider modif. of files adjusting','histórico no mês anterior?','do historial el mes anterior?','history in previous month','','','','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURHS3','L','Utilizar o histórico para participações de','Utilizar el historial para participaciones de','Use history for participations of','cliente / casos?','cliente / casos','customer / cases.','','','','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURLAN1','N','Quantidade de dias úteis para digitação de Despesa','Cantidad de dias habiles par digitacion de Gastos','Number of running days to enter the','s para casos encerrados.','para casos finalizados.','cost for concluded cases.','','','','10','','','S','S'} )
aAdd( aSX6, {'  ','MV_JUROS','N','Taxa informada para calcular o valor presente das','Tasa informada para calcular el valor presente de','Informed rate to calculate the purchase quotation','cotacoes de compra','las cotizaciones de compra.','current value.','','','','5','5','5','S','S'} )
aAdd( aSX6, {'  ','MV_JURTIPO','C','Os juros dos titulos a receber poderao ser :','Los intereses de los titulos a cobrar podran ser','Bill receivable interests can be found as:','(S)imples, somente (C)omposto ou (M)isto = Simples','<S>imples, solo <C>ompuestos o <M>ixtos = Simples','(s)imple, only (c)ompound or (m)ixed = simple','ate 30 dias de atraso e posteriormente Composto.','hasta 30 dias de atraso y despues, compuesto.','up to 30 days in arrears and posteriously compound','M','M','M','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS1','N','Define a quantidade de minutos referentes a 1 UT','Define la cantidad de minutos referentes a','establishes amount of minutes related to 1 TU','','','','','','','10','10','10','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS2','N','Indica o tipo de apontamento da hora','Indica cual es el tipo de apunte de la hora','Enter type of annotation','(1 = UT, 2 = Hora Fracionada, 3 = Tempo (HH:MM)','(1 = UT, 2 = Hora Fraccionada, 3 = Tiempo (HH:MM)','(1=TU, 2=Faccioned Hour; 3=Time (HH:MM))','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS3','L','Indica se as uts ou o tempo pode ser possuir','Indica si las uts o el tiempo puede tener','Indicates if uts or time may present','fracoes da unidade de tempo','fracciones de la unidad de tiempo','time unit fractions','','','','.T.','.T.','.T.','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS4','L','Zera o tempo revisado de atividades nao cobraveis','Pone en Ceros tiempo revisado de activ no cobrable','Zero revised time of unchargeable activities','','','','','','','.F.','.F.','.F.','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS5','C','Código do Cliente para lançamento futuro','Codigo del Cliente para registro futuro','Client Code for later entry','(Tempos Complementares - Data Futura)','(Tiempos Complementarios - Fecha Futura)','(Complementary Time - Later Date)','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS6','C','Código da loja para lançamento futuro','Codigo de la tienda para registro futuro','Store Code for later entry','(Tempos Complementares - Data Futura)','(Tiempos Complementarios - Fecha Futura)','(Complementary Time - Later Date)','','','','','','','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS7','L','Mostra o campo para vinculo do time sheet com o','Muestra el campo para vinculo del time sheet con','Presents field to relate time sheet with','lancamento tabelado?','asiento controlado?','tabulated entry?','','','','.T.','.T.','.T.','S','S'} )
aAdd( aSX6, {'  ','MV_JURTS8','L','Mostrar os Time Sheets com tempo revisado igual a','¿Exhibir los Time Sheets con tiempo revisado igual','Mostrar os Time Sheets com tempo revisado igual a','zero na pré-fatura?','a cero en la factura previa?','zero na pré-fatura?','','','','.T.','.T.','.T.','S','S'} )
aAdd( aSX6, {'  ','MV_JURXFIN','L','Habilita a integracao entre os módulos','Habilita la integracion entre los modulos','Enables integration between modules','SIGAFIN - Financeiro e SIGAPFS - Juridico','SIGAFIN - Financiero y SIGAPFS - Juridico','SIGAFIN - Financials and SIGAPFS - Legal','Padrão desabilitado.','Estandar deshabilitado.','Disables is the default.','.F.','.F.','.F.','S','S'} )
aAdd( aSX6, {'  ','MV_JUTFECH','L','Utiliza Fechamento de Periodo do Faturamento?','Utiliza Cierre de Periodo de Facturacion','Do you want to use invoice period','','','closing?','','','','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JVENINT','N','Quantidade de dias para filtro na fila de','Cantidad de dias para filtro en la fila de','Number of days for filter in queue of','impressão (Fixo/Fatura Adicional) referente ao','impresion (Fijo/Factura adicional) referente al','printing (Fixed/Additional Invoice) related to','faturamento internacional.','facturacion internacional.','international invoicing.','30','','','S','S'} )
aAdd( aSX6, {'  ','MV_JVENNAC','N','Quantidade de dias para filtro na fila de','Cantidad de dias para filtro en la fila de','Number of days for filter in queue of','impressão (Fixo/Fatura Adicional) referente ao','impresion (Fijo/Factura Adicional) referente al','printing (Fixed/Additional Invoice) related to','faturamento nacional.','facturacion nacional.','domestic invoicing.','33','','','S','S'} )
aAdd( aSX6, {'  ','MV_JVIASBO','N','Quantidade de vias do Boleto sugerida na fila de','Cantidad de copias de Boleta sugerida en la cola d','Number of Slip forms suggested in','na fila de geracao de Faturas','en la cola de generacion de Facturas','in Invoices Generation line','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JVIASCA','N','Quantidade de vias da Carta de Cobranca sugerida','Cantidad de copias de la Carta Cobranza sugerida','Number of Collection Letters forms suggested','na fila de geracao de Faturas','en la cola de generacion de Facturas','in Invoices Generation line','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JVIASRE','N','Quantidade de vias do Relatorio de Faturamento','Cantidad copias del Informe de Facturacion','Amount of Invoicing Report forms','sugerida na fila de geracao de faturas','sugerida en la cola de generacion facturas','suggested in invoices generation','','','','1','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_JVINCAF','C','Habilita o vínculo entre andamentos e follow-ups (','Habilita el vinculo entre procesos y follow-ups (','Enables the link betwee nunder proccess and','1=Sim;2=Não)','1=Si;2=No)','follow-ups (1=Yes;2=No).','','','','1','','','S','N'} )
aAdd( aSX6, {'  ','MV_JVINCTS','L','Vincular Time Sheet as faturas de fixo?','¿Vincular Time Sheet las facturas de fijo?','Do you want to link Tme Sheet to','','','fixed invoices?','','','','.T.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JVLENOB','C','Obrigar o preenchimento dos campos de valor envolv','Obligar el rellenado de los campos de valor involu','Obly filling involved value fields','ido (1=Sim;2=Nao)','crado (1=Si;2=No)','(1=Yes;2=No)','','','','2','2','2','S','S'} )
aAdd( aSX6, {'  ','MV_JVLPERJ','L','SIGAPFS Torna obrigatório que a soma do percentual','SIGAPFS Vuelve obligatorio que la suma del porcent','SIGAPFS Torna obrigatório que a soma do percentual','da Junção de Contratos seja igual a 100%','aje de la JUncion de contratos sea igual a 100%','da Junção de Contratos seja igual a 100%','(.T. = Sim, .F. = Não)','(.T. = Si, .F. = No)','(.T. = Sim, .F. = Não)','.F.','','','S','S'} )
aAdd( aSX6, {'  ','MV_JWSPESQ','C','Ativar o filtro de cliente/caso na pesquisa GED (W','Activar el filtro de cliente/caso en busq.GED (W','Do you want to activate customer/case filter in','WORKSITE)?','WORKSITE)?','GED search (WORKSITE)?','','','','2','','','S','S'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		AutoGrLog( "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]" )
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Indices

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5()
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX5->X5_FILIAL )

AutoGrLog( "Ínicio da Atualização SX5" + CRLF )

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

aAdd( aSX5, {'  ','00','JS','SITUAÇÕES DA PRÉ-FATURA','SIUTACIONES DE PREFACTURA','PRO FORMA INVOICE STATUS'} )
aAdd( aSX5, {'  ','00','JW','Tipos de Assunto Jur¡dico','Tipos de Asunto Juridico','Types of Legal Subject'} )
aAdd( aSX5, {'  ','00','JX','Status','',''} )
aAdd( aSX5, {'  ','00','JY','REGIONAL','REGIONAL','REGIONAL'} )
aAdd( aSX5, {'  ','00','JZ','DEPARTAMENTO SOLICITANTE','DEPARTAMENTO SOLICITANTE','REQUESTOR DEPARTMENT'} )
aAdd( aSX5, {'  ','00','J4','Tipo de Sociedade','Tipo de sociedad','Society Type'} )
aAdd( aSX5, {'  ','JS','1','Conferência','Verificacion','Checking'} )
aAdd( aSX5, {'  ','JS','2','Análise','Analisis','Analysis'} )
aAdd( aSX5, {'  ','JS','3','Alterada','Modificada','Changed'} )
aAdd( aSX5, {'  ','JS','4','Emitir Fatura','Emitir Factura','Issue Invoice'} )
aAdd( aSX5, {'  ','JS','5','Emitir Minuta','Emitir Minuta','Issue Record'} )
aAdd( aSX5, {'  ','JS','6','Minuta Emitida','Minuta Emitida','Record Issued'} )
aAdd( aSX5, {'  ','JS','7','Minuta Cancelada','Minuta Anulada','Recor Canceled'} )
aAdd( aSX5, {'  ','JS','8','Pré-Fatura Substítuida','Prefactura Reemplazada','Pro Forma Invoice Replaced'} )
aAdd( aSX5, {'  ','JS','9','Minuta Sócio','Minuta Socio','Partner Record'} )
aAdd( aSX5, {'  ','JS','A','Minuta Sócio Emitida','Minuta Socio Emitida','Partner Record Issued'} )
aAdd( aSX5, {'  ','JS','B','Minuta Sócio Cancelada','Minuta Socio Anulada','Partner Record Canceled'} )
aAdd( aSX5, {'  ','JW','01','Contencioso','Contencioso','Litigation'} )
aAdd( aSX5, {'  ','JW','02','Criminal','Criminal','Criminal'} )
aAdd( aSX5, {'  ','JW','03','Adminstrativo','Adminstrativo','Administrative'} )
aAdd( aSX5, {'  ','JW','04','CADE','CADE','CADE'} )
aAdd( aSX5, {'  ','JW','05','Consultivo','Consultivo','Consulting'} )
aAdd( aSX5, {'  ','JW','06','Contratos','Contratos','Contracts'} )
aAdd( aSX5, {'  ','JW','07','Procura‡äes','Procuracion','Power of Attorney'} )
aAdd( aSX5, {'  ','JW','08','Societário','Corporativo','Corporate'} )
aAdd( aSX5, {'  ','JW','09','Ofícios','Oficios','Documents'} )
aAdd( aSX5, {'  ','JW','10','Licitações','Convocaciones','Biddings'} )
aAdd( aSX5, {'  ','JW','11','Marcas e Patentes','Marcas y patentes','Brands and Patents'} )
aAdd( aSX5, {'  ','JX','01','Incidentes','Incidentes','Incidences'} )
aAdd( aSX5, {'  ','JX','02','Vinculados','Vinculados','Linked'} )
aAdd( aSX5, {'  ','JX','03','Anexos','Adjuntos','Attachment'} )
aAdd( aSX5, {'  ','JX','04','Andamentos','En proceso','Advances'} )
aAdd( aSX5, {'  ','JX','05','Follow-ups','Follow-ups','Follow-ups'} )
aAdd( aSX5, {'  ','JX','06','Valores','Valores','Values'} )
aAdd( aSX5, {'  ','JX','07','Garantias','Garantias','Guarantees'} )
aAdd( aSX5, {'  ','JX','08','Despesas','Gastos','Expenses'} )
aAdd( aSX5, {'  ','JX','09','Contrato Correspondente','Contrato Correspondiente','Related Contract'} )
aAdd( aSX5, {'  ','JX','10','Faturamento','Facturacion','Invoicing'} )
aAdd( aSX5, {'  ','JX','11','Histórico','Historial','History'} )
aAdd( aSX5, {'  ','JX','12','Exportação Personalizada','Exportacion Personalizada','Customized Export'} )
aAdd( aSX5, {'  ','JX','13','Relatório','Informe','Report'} )
aAdd( aSX5, {'  ','JX','14','Processos','Procesos','Processes'} )
aAdd( aSX5, {'  ','JX','15','Concessões','Concesiones','Concessions'} )
aAdd( aSX5, {'  ','JX','16','Correção Monetária','Correccion monetaria','Monetary Restatement'} )
aAdd( aSX5, {'  ','JX','17','Relacionados','Vinculados','Related'} )
aAdd( aSX5, {'  ','JY','01','REGIONAL','REGIONAL','REGIONAL'} )
aAdd( aSX5, {'  ','JZ','01','DEPARTAMENTO SOLICITANTE','DEPARTAMENTO SOLICITANTE','REQUESTOR DEPARTMENT'} )
aAdd( aSX5, {'  ','J4','01','Sociedades simples', 'Sociedades simples','General Partnership'} )
aAdd( aSX5, {'  ','J4','02','Sociedade (empresária) limitada','Sociedad (empresaria) limitada','Limited-liability Company'} )
aAdd( aSX5, {'  ','J4','03','Sociedade (empresária) anônima','Sociedad (empresaria) anonima','Corporation'})
aAdd( aSX5, {'  ','J4','04','Sociedade (empresária) em conta de participação','Sociedad (empresaria) en cuenta de participacion','Corporation (enterprise) in participation account'} )
aAdd( aSX5, {'  ','J4','05','Sociedade (empresária) de propósito específico','Sociedad (empresaria) de proposito especifico','Special Purpose Entity'} )
aAdd( aSX5, {'  ','J4','06','Consórcios','Consorcios','Consortium'} )
aAdd( aSX5, {'  ','J4','07','Associações','Asociaciones','Association'} )
aAdd( aSX5, {'  ','J4','08','Fundações','Fundaciones','Foundation'} )
aAdd( aSX5, {'  ','J4','09','Organizações Religiosas','Organizaciones religiosas','Religious Organizations'} )
aAdd( aSX5, {'  ','J4','10','Partidos Políticos','Partidos politicos','Political Parties'} )
aAdd( aSX5, {'  ','J4','11','Empresas individuais de responsabilidade limitada','Empresas individuales de responsabilidad limitada','Individual companies of limited responsibility'} )
aAdd( aSX5, {'  ','J4','12','Sociedade Cooperativa','Sociedad cooperativa','Cooperative'} )
aAdd( aSX5, {'  ','J4','13','Sociedade em Nome Coletivo','Sociedad en nombre colectivo','Ordinary Partnership'} )
aAdd( aSX5, {'  ','J4','14','Sociedade em Comandita Simples','Sociedad en comand. simples','Limited Partnership'} )
aAdd( aSX5, {'  ','J4','15','Sociedade em Comandita por Ações','Sociedad em comand. por acciones', 'Limited Partnership per Shares'} )


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( "Atualizando tabelas..." )

	If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
		AutoGrLog( "Item da tabela criado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] )
		RecLock( "SX5", .T. )
	Else
		AutoGrLog( "Item da tabela alterado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] )
		RecLock( "SX5", .F. )
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + "/"
	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

AutoGrLog( "Ínicio da Atualização " + cAlias + CRLF )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }
			 
aAdd( aSX1, {'JUR137','01','Filial de ?','¿De sucursal ?','Branch From ?','MV_CH1','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','02','Filial Até ?','¿A sucursal ?','Branch To ?','MV_CH2','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','03','Data de Emissao De ?','¿De fecha de emision ?','Issue Date From ?','MV_CH3','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','04','Data de Emissao Até ?','¿A fecha de emision ?','Issue Date To ?','MV_CH4','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','05','Cliente De ?','¿De cliente ?','Client From ?','MV_CH5','C',6,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','06','Loja De ?','¿De tienda ?','Store From ?','MV_CH6','C',2,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','07','Cliente Até ?','¿A cliente ?','Client To ?','MV_CH7','C',6,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137','08','Loja Até ?','¿A tienda ?','Store To ?','MV_CH8','C',2,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','01','FIlial de ?','¿De sucursal ?','Branch from ?','MV_CH1','C',2,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','02','Filial até ?','¿A sucursal ?','Branch to ?','MV_CH2','C',2,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','03','Escritório ?','¿Oficina ?','Office ?','MV_CH3','C',5,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','NS7','','','','',''} )
aAdd( aSX1, {'JUR137R','04','Fatura ?','¿Factura ?','Invoice ?','MV_CH4','C',9,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','NXA1','','','','',''} )
aAdd( aSX1, {'JUR137R','05','Data Emissão De ?','¿De fecha de emision ?','Issue Date From ?','MV_CH5','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','06','Data Emissão Até ?','¿A fecha de emision ?','Issue Date To ?','MV_CH6','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','07','Data Cancelamento De ?','¿De fecha anulacion ?','Cancelation Date From ?','MV_CH7','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JUR137R','08','Data Cancelamento Até ?','¿A fecha anulacion ?','Cancelation Date To ?','MV_CH8','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020A','1','Tipo de Importação ?','¿Tipo de Importacion ?','Import Type ?','MV_CH1','N',1,0,0,'C','','','1=XML','1=XML','1=XML','','','2=Kurier','2=Kurier','2=Kurier','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020KUR','1','Data Inicial ?','¿Fecha Inicial ?','Start Date ?','MV_CH1','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020KUR','2','Data Final ?','¿Fecha Final ?','End Date ?','MV_CH2','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020KUR','3','Palavra-Chave ?','¿Palabra Clave ?','Key Word ?','MV_CH3','C',90,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020KUR','4','Cliente ?','¿Cliente ?','Customer ?','MV_CH4','C',6,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SA1','','','','',''} )
aAdd( aSX1, {'JURA020KUR','5','Loja ?','¿Tienda ?','Store ?','MV_CH5','C',2,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020KUR','6','Área ?','¿Area ?','Area ?','MV_CH6','C',5,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','NRB','','','','',''} )
aAdd( aSX1, {'JURA020XML','1','Palavra-Chave ?','¿Palabra Clave ?','Key Word ?','MV_CH1','C',90,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA020XML','2','Nome do Documento ?','¿Nombre del Documento ?','Document Name ?','MV_CH2','C',4,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','NQZ','','','','',''} )
aAdd( aSX1, {'JURA063','1','Cliente Origem ?','¿Cliente origen ?','Origin Client ?','MV_CH1','C',6,0,0,'G','IF(!EMPTY(mv_par01),ExistCpo("SA1",mv_par01),.T.)','MV_PAR01','','','','000008','','','','','','','','','','','','','','','','','','','','','SA1','','001','','',''} )
aAdd( aSX1, {'JURA063','2','Loja Origem ?','¿Tienda origen ?','Origin Store ?','MV_CH2','C',2,0,0,'G','IF(!EMPTY(mv_par01),ExistCpo("SA1",mv_par01+mv_par02),.T.)','MV_PAR02','','','','04','','','','','','','','','','','','','','','','','','','','','','','002','','',''} )
aAdd( aSX1, {'JURA063','3','Caso Origem ?','¿Caso origen ?','Origin Case ?','MV_CH3','C',6,0,0,'G','IF(!EMPTY(mv_par03),JA063VNVE(),.T.)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','NVE','','036','','',''} )
aAdd( aSX1, {'JURA063','4','Cliente Destino ?','¿Cliente destino ?','Destination Client ?','MV_CH4','C',6,0,0,'G','IF(!EMPTY(mv_par04),ExistCpo("SA1",mv_par04),.T.)','MV_PAR04','','','','000008','','','','','','','','','','','','','','','','','','','','','SA1','','001','','',''} )
aAdd( aSX1, {'JURA063','5','Loja Destino ?','¿Tienda destino ?','Destination Store ?','MV_CH5','C',2,0,0,'G','IF(!EMPTY(mv_par04),ExistCpo("SA1",mv_par04+mv_par05),.T.)','MV_PAR05','','','','05','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA063','6','Copia Contrato ?','¿Copia contrato ?','Copy Contract ?','MV_CH6','C',1,0,0,'C','','MV_PAR06','SIM','SI','YES','','','NAO','NO','NO','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA098','01','Data Garantia de: ?','¿De fecha garantia: ?','Warranty Date from: ?','MV_CH1','D',8,0,0,'','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA098','02','Data Garantia ate: ?','¿A fecha garantia: ?','Warranty Date to: ?','MV_CH2','D',8,0,0,'','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA112','1','Mostra Lan Contabeis ?','¿Muestra Asien Contables ?','Display Accounting Entries ?','MV_CH1','C',1,0,0,'C','','MV_PAR01','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA112','2','Aglutina Lancamentos ?','¿Agrupa asientos ?','Group Entries ?','MV_CH2','C',1,0,0,'C','','MV_PAR02','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA112','3','Gerar Lancamento Por ?','¿Generar asiento por ?','Generate Entry By ?','MV_CH3','C',1,0,0,'C','','MV_PAR03','Historico','Historial','History','','','Documento','Documento','Document','','','Dia','Dia','Day','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA132','01','Data de Nota De ?','¿De fecha de factura ?','Invoice Date From ?','MV_CH1','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA132','02','Data de Nota Ate ?','¿A fecha de factura ?','Invoice Date To ?','MV_CH2','D',8,0,0,'G','naovazio()','','','','','31/12/2049','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'JURA143','01','Contabiliza on line ?','¿Contabiliza on line ?','On-line Accounting ?','MV_CH1','N',1,0,0,'C','','mv_par01','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','S','','.JURA14301.','9',''} )
aAdd( aSX1, {'JURA143','02','Mostra Lanc Contab ?','¿Muestra Asien.Contable ?','Display Acc. Entries ?','MV_CH2','N',1,0,0,'C','','mv_par02','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','S','','.JURA14302.','9',''} )
aAdd( aSX1, {'JURACTB','01','Mostra Lanc Contab ?','¿Muestra Asien.Contable ?','Display Acc. Entries ?','MV_CH1','N',1,0,0,'C','','mv_par01','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','S','','.JURACTB01.','9',''} )
aAdd( aSX1, {'JURACTB','02','Aglutina Lanctos ?','¿Agrupa asientos ?','Group Entries ?','MV_CH2','N',1,0,0,'C','','mv_par02','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','S','','.JURACTB02.','9',''} )
aAdd( aSX1, {'JURACTB','03','Filial de ?','¿De sucursal ?','Branch From ?','MV_CH3','C',2,0,0,'G','','mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.JURACTB03.','99',''} )
aAdd( aSX1, {'JURACTB','04','Filial até ?','¿A sucursal ?','Branch To ?','MV_CH4','C',2,0,0,'G','','mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.JURACTB04.','99',''} )
aAdd( aSX1, {'JURACTB','05','Data de ?','¿De fecha ?','Date From ?','MV_CH5','D',8,0,0,'G','','mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.JURACTB05.','',''} )
aAdd( aSX1, {'JURACTB','06','Data até ?','¿A fecha ?','Date To ?','MV_CH6','D',8,0,0,'G','','mv_par06','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.JURACTB06.','',''} )
aAdd( aSX1, {'JURG001','1','Quantidade de Meses ?','¿Cantidad de Meses ?','No. of Months ?','MV_CH1','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(2,12,MV_PAR01)','','','','','12','','','','','','','','','','','','','','','','','','','','','','','','','99',''} )
aAdd( aSX1, {'JURG001','2','Mes Referencia ?','¿Mes Referencia ?','Reference Month ?','MV_CH2','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(1,12,MV_PAR02)','','','','','10','','','','','','','','','','','','','','','','','','','','','','','','','99',''} )
aAdd( aSX1, {'JURG001','3','Ano Referencia ?','¿Ano Referencia ?','Reference Year ?','MV_CH3','N',4,0,0,'G','NaoVazio()','','','','','2013','','','','','','','','','','','','','','','','','','','','','','','','','9999',''} )
aAdd( aSX1, {'JURG001','4','Considerar a Data ?','¿Considera la Fecha ?','Consider Date ?','MV_CH4','C',1,0,1,'C','','','Entrada','Entrada','Inflow','1','','Inclusao','Inclusion','Addition','','','','','','','','','','','','','','','','','','','','','@',''} )
aAdd( aSX1, {'JURG001','5','Assunto Juridico ?','¿Asunto Juridico ?','Legal Subject ?','MV_CH5','C',2,0,0,'G','','','','','','01','','','','','','','','','','','','','','','','','','','','','NYB','','','','@',''} )
aAdd( aSX1, {'JURG001','6','Tipo do Grafico ?','¿Tipo de Grafico ?','Chart Type ?','MV_CH6','C',1,0,1,'C','','','Barras','Barras','Bars','1','','Linhas','Lineas','Rows','','','','','','','','','','','','','','','','','','','','','@',''} )
aAdd( aSX1, {'JURG002','1','Quantidade de Meses ?','¿Cantidad de Meses ?','No. of Months ?','MV_CH1','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(2,12,MV_PAR01)','','','','','12','','','','','','','','','','','','','','','','','','','','','','','','','99',''} )
aAdd( aSX1, {'JURG002','2','Mes Referencia ?','¿Mes Referencia ?','Reference Month ?','MV_CH2','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(1,12,MV_PAR02)','','','','','10','','','','','','','','','','','','','','','','','','','','','','','','','99',''} )
aAdd( aSX1, {'JURG002','3','Ano Referencia ?','¿Ano Referencia ?','Reference Year ?','MV_CH3','N',4,0,0,'G','NaoVazio()','','','','','2013','','','','','','','','','','','','','','','','','','','','','','','','','9999',''} )
aAdd( aSX1, {'JURG002','4','Considerar a Data ?','¿Considera la Fecha ?','Considers the Date ?','MV_CH4','C',1,0,1,'C','','','Entrada','Entrada','Inflow','01','','Inclusao','Inclusion','Addition','','','','','','','','','','','','','','','','','','','','','@',''} )
aAdd( aSX1, {'JURG002','5','Assunto Juridico ?','¿Asunto Juridico ?','Legal Subject ?','MV_CH5','C',2,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','NYB','','','','@',''} )
aAdd( aSX1, {'JURG002','6','Tipo do Grafico ?','¿Tipo de Grafico ?','Chart Type ?','MV_CH6','C',1,0,1,'C','','','Barras','Barras','Bars','1','','Linhas','Lineas','Rows','','','','','','','','','','','','','','','','','','','','','@',''} )

//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( "O tamanho da pergunta " + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				"   por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		AutoGrLog( "Pergunta Criada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .T. )
	Else
		AutoGrLog( "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL
                                   

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  18/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.4 EFS / Upd. V.4.19.10 EFS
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

aAdd( aSIX, {'RD0','9','RD0_FILIAL+RD0_SIGLA','Sigla part','Sigla part','PrcptrAcrnm','S','','','N'} )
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
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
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
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  18/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

aAdd( aSXB, {'RD0ADV','1','01','DB','Consulta Advogados','Consulta Abogados','Query Lawyers','RD0'} )
aAdd( aSXB, {'RD0ADV','2','01','01','Codigo / Nome','Codigo / Nombre','Code / Name',''} )
aAdd( aSXB, {'RD0ADV','2','02','02','Nome / Codigo','Nombre / Codigo','Name / Code',''} )
aAdd( aSXB, {'RD0ADV','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#Apda020Inc#AptxFunRd0Vis'} )
aAdd( aSXB, {'RD0ADV','4','01','01','Codigo Pessoa','Codigo Persona','Person Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0ADV','4','01','02','Nome Pessoa','Nombre Persona','Person Name','RD0_NOME'} )
aAdd( aSXB, {'RD0ADV','4','02','03','Nome Pessoa','Nombre Persona','Person Name','RD0_NOME'} )
aAdd( aSXB, {'RD0ADV','4','02','04','Codigo Pessoa','Codigo Persona','Person Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0ADV','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0ADV','6','01','','','','','RD0->RD0_IDENT=="ADV"'} )
aAdd( aSXB, {'RD0AT2','1','01','RE','Participantes Ativos','Participantes Activ.','Active Participants','RD0'} )
aAdd( aSXB, {'RD0AT2','2','01','01','','','',"JURF3RD0AT('1')"} )
aAdd( aSXB, {'RD0AT2','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0ATV','1','01','RE','Participantes Ativos','Participantes Activ','Active  Participants','RD0'} )
aAdd( aSXB, {'RD0ATV','2','01','01','','','',"JURF3RD0AT('1')"} )
aAdd( aSXB, {'RD0ATV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0FWP','1','01','DB','Cad. Particip.','Reg. Particip.','Employee Code','RD0'} )
aAdd( aSXB, {'RD0FWP','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'RD0FWP','2','02','02','Nome  Partic + Codig','Nombre  Partic + Cod','Employee Name + Code',''} )
aAdd( aSXB, {'RD0FWP','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'RD0FWP','4','01','01','Codigo','Codigo','Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0FWP','4','01','02','Nome Partic','Nombre Partic','Employee Name','RD0_NOME'} )
aAdd( aSXB, {'RD0FWP','4','02','03','Codigo','Codigo','Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0FWP','4','02','04','Nome Partic','Nombre Partic','Employee Name','RD0_NOME'} )
aAdd( aSXB, {'RD0FWP','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0HST','1','01','RE','Participantes Anomês','Participantes Anomes','Year/Month Participa','RD0'} )
aAdd( aSXB, {'RD0HST','2','01','01','','','','JA042F3HST()'} )
aAdd( aSXB, {'RD0HST','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0MEN','1','01','DB','Cad. Mentores','Arch. Orient.','Mentors File','RD0'} )
aAdd( aSXB, {'RD0MEN','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'RD0MEN','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'RD0MEN','4','01','01','Codigo Participante','Codigo Participante','Employee Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0MEN','4','01','02','Nome Participante','Nombre Participante','Employee Name','RD0_NOME'} )
aAdd( aSXB, {'RD0MEN','4','02','03','Nome Participante','Nombre Participante','Employee Name','RD0_NOME'} )
aAdd( aSXB, {'RD0MEN','4','02','04','Codigo Participante','Codigo Participante','Employee Code','RD0_CODIGO'} )
aAdd( aSXB, {'RD0MEN','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0NU9','1','01','RE','Participação cliente','Participacion client','Client participant','RD0'} )
aAdd( aSXB, {'RD0NU9','2','01','01','','','','JA148F3NU9()'} )
aAdd( aSXB, {'RD0NU9','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0REL','1','01','DB','Cadastro de Pessoas','Archivo Personas','People File','RD0'} )
aAdd( aSXB, {'RD0REL','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'RD0REL','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'RD0REL','4','01','01','Codigo da Pessoa','Cod. Persona','Person Code','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0REL','4','01','02','Nome da Pessoa','Nombre Persona','Person Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0REL','4','02','03','Nome da Pessoa','Nombre Persona','Person Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0REL','4','02','04','Codigo da Pessoa','Cod. Persona','Person Code','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0REL','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0REV','1','01','RE','Revisores / Sócios','Revisores / Socios','Reviewers / Partners','RD0'} )
aAdd( aSXB, {'RD0REV','2','01','01','','','',"JURF3RD0AT('3')"} )
aAdd( aSXB, {'RD0REV','5','01','','','','','RD0->RD0_SIGLA'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] )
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

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
						AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] )
					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  11/07/2014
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

aAdd( aSX9, {'ACY','020','NSZ','ACY_GRPVEN','NSZ_CGRCLI','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','016','NT0','ACY_GRPVEN','NT0_CGRPCL','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','006','NUE','ACY_GRPVEN','NUE_CGRPCL','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','004','NV4','ACY_GRPVEN','NV4_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','007','NVV','ACY_GRPVEN','NVV_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','008','NVY','ACY_GRPVEN','NVY_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','018','NW2','ACY_GRPVEN','NW2_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','005','NWF','ACY_GRPVEN','NWF_CGRPCL','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','009','NWM','ACY_GRPVEN','NWM_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'ACY','014','NY2','ACY_GRPVEN','NY2_CGRUP','S','1','N','','','S'} )
aAdd( aSX9, {'CC2','030','NS7','CC2_CODMUN','NS7_CMUNIC','S','1','N','','','S'} )
aAdd( aSX9, {'CC2','033','NSZ','CC2_CODMUN','NSZ_CMUNIC','S','1','N','','S','S'} )
aAdd( aSX9, {'CC2','027','NT9','CC2_CODMUN','NT9_CMUNIC','S','1','N','','S','S'} )
aAdd( aSX9, {'CC2','041','NUQ','CC2_CODMUN','NUQ_CMUNIC','S','1','N','','S','S'} )
aAdd( aSX9, {'CC2','014','NWU','CC2_CODMUN','NWU_CMUNIC','S','1','N','','S','S'} )
aAdd( aSX9, {'CC2','035','NXH','CC2_CODMUN','NXH_CODCID','S','1','N','','S','S'} )
aAdd( aSX9, {'CC2','026','NYJ','CC2_CODMUN','NYJ_CMUNIC','S','1','N','','S','S'} )
aAdd( aSX9, {'CC3','006','NSZ','CC3_COD','NSZ_CNAE','S','1','N','','S','S'} )
aAdd( aSX9, {'CC3','001','NUQ','CC3_COD','NUQ_CNAE','S','1','N','','S','S'} )
aAdd( aSX9, {'CC3','005','NYJ','CC3_COD','NYJ_CNAE','S','1','N','','S','S'} )
aAdd( aSX9, {'CT1','041','NRH','CT1_CONTA','NRH_CCONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','059','NRE','CTO_MOEDA','NRE_MOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','018','NRF','CTO_MOEDA','NRF_MOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','008','NS5','CTO_MOEDA','NS5_MOEDAT','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','021','NSQ','CTO_MOEDA','NSQ_CMOEDA','S','1','N','','','S'} )
aAdd( aSX9, {'CTO','035','NSU','CTO_MOEDA','NSU_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','064','NSY','CTO_MOEDA','NSY_CMOCON','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','020','NSZ','CTO_MOEDA','NSZ_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','022','NT0','CTO_MOEDA','NT0_CMOEF','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','063','NT2','CTO_MOEDA','NT2_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','036','NT3','CTO_MOEDA','NT3_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','034','NT9','CTO_MOEDA','NT9_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','017','NTN','CTO_MOEDA','NTN_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','060','NTS','CTO_MOEDA','NTS_MOEDAT','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','010','NTV','CTO_MOEDA','NTV_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','009','NU1','CTO_MOEDA','NU1_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','079','NU4','CTO_MOEDA','NU4_CMOEDE','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','058','NUH','CTO_MOEDA','NUH_CMOE','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','016','NUI','CTO_MOEDA','NUI_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','038','NV4','CTO_MOEDA','NV4_CMOED','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','081','NVV','CTO_MOEDA','NVV_CMOE1','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','085','NVY','CTO_MOEDA','NVY_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','025','NW2','CTO_MOEDA','NW2_CMOE','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','040','NWF','CTO_MOEDA','NWF_CMOE','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','062','NWM','CTO_MOEDA','NWM_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','041','NWZ','CTO_MOEDA','NWZ_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','024','NX9','CTO_MOEDA','NX9_CMOEFT','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','061','NXQ','CTO_MOEDA','NXQ_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','042','NXR','CTO_MOEDA','NXR_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','043','NXY','CTO_MOEDA','NXY_CMOBRA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','026','NYJ','CTO_MOEDA','NYJ_CMOCAP','S','1','N','','S','S'} )
aAdd( aSX9, {'CTO','057','NYP','CTO_MOEDA','NYP_CMOEDA','S','1','N','','S','S'} )
aAdd( aSX9, {'CTT','209','NSS','CTT_CUSTO','NSS_CC','S','1','N','','','S'} )
aAdd( aSX9, {'CTT','208','NSZ','CTT_CUSTO','NSZ_CCUSTO','S','1','N','','S','S'} )
aAdd( aSX9, {'CTT','162','NUS','CTT_CUSTO','NUS_CC','S','1','N','','S','S'} )
aAdd( aSX9, {'CTT','160','NVM','CTT_CUSTO','NVM_CC','S','1','N','','S','S'} )
aAdd( aSX9, {'EL0','004','NVE','EL0_COD','NVE_NBS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ1','001','NUQ','NQ1_COD','NUQ_CNATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ4','002','NQJ','NQ4_COD','NQJ_COBJET','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ4','001','NSZ','NQ4_COD','NSZ_COBJET','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','004','NQC','NQ6_COD','NQC_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','001','NTD','NQ6_COD','NTD_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','003','NU3','NQ6_COD','NU3_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','002','NUQ','NQ6_COD','NUQ_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','004','NQ4','NQ7_COD','NQ4_CPROG','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','001','NSY','NQ7_COD','NSY_CPROG','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','002','NSZ','NQ7_COD','NSZ_CPRHIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ9','002','NQK','NQ9_COD','NQK_CCAMPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ9','001','NQR','NQ9_CODRPT','NQR_COD','S','1','N','','','S'} )
aAdd( aSX9, {'NQA','001','NT9','NQA_COD','NT9_CTPENV','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','003','NQL','NQB_COD','NQL_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','002','NTG','NQB_COD','NTG_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','001','NWA','NQB_COD','NWA_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','001','NQE','NQC_COD','NQE_CLOC2N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','002','NTD','NQC_COD','NTD_CFORO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','003','NUQ','NQC_COD','NUQ_CLOC2N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','001','NTD','NQE_CLOC2N+NQE_COD','NTD_CFORO+NTD_CVARA','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','003','NUQ','NQE_COD','NUQ_CLOC3N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','004','NY3','NQE_COD+NQE_CLOC2N','NY3_CLOC3N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','004','NRO','NQG_COD','NRO_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','003','NRT','NQG_COD','NRT_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','001','NT4','NQG_COD','NT4_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','002','NTA','NQG_COD','NTA_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','002','NT4','NQH_COD','NT4_CJZREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','001','NTD','NQH_COD','NTD_CODJUI','S','1','N','','S','S'} )
aAdd( aSX9, {'NQI','001','NSZ','NQI_COD','NSZ_CMOENC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQL','001','NT4','NQL_COD','NT4_CASSIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','001','NRT','NQM_COD','NRT_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','002','NTA','NQM_COD','NTA_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','003','NTF','NQM_COD','NTF_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','001','NRT','NQN_COD','NRT_CRESUL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','002','NTA','NQN_COD','NTA_CRESUL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','003','NTF','NQN_COD','NTF_CRESPA','S','1','N','','S','S'} )
aAdd( aSX9, {'NQO','001','NSZ','NQO_COD','NSZ_CRITO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','002','NRO','NQQ_COD','NRO_CDECIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','003','NSY','NQQ_COD','NSY_CDECPE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','001','NUQ','NQQ_COD','NUQ_CDECIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQR','001','NQY','NQR_COD','NQY_CRPT','S','1','N','','S','S'} )
aAdd( aSX9, {'NQR','002','NTF','NQR_COD','NTF_CADVCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQS','001','NRT','NQS_COD','NRT_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NQS','002','NTA','NQS_COD','NTA_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQU','002','NTW','NQU_COD','NTW_CTIPAC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQU','001','NUQ','NQU_COD','NUQ_CTIPAC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQV','001','NU2','NQV_COD','NU2_CTIPOE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQW','001','NT2','NQW_COD','NT2_CTPGAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQX','001','NUV','NQX_COD','NUV_CMOTIV','S','1','N','','S','S'} )
aAdd( aSX9, {'NQY','001','NQK','NQY_COD','NQK_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NQY','002','NVL','NQY_COD','NVL_CODCON','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','003','NR2','NR1_COD','NR2_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','017','NR3','NR1_COD','NR3_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','005','NR4','NR1_COD','NR4_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','018','NR5','NR1_COD','NR5_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','010','NT0','NR1_COD','NT0_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','001','NT5','NR1_COD','NT5_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','011','NT7','NR1_COD','NT7_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','006','NUH','NR1_COD','NUH_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','009','NVE','NR1_COD','NVE_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','008','NVV','NR1_COD','NVV_CIDIO1','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','015','NW2','NR1_COD','NW2_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','002','NX0','NR1_COD','NX0_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','013','NXA','NR1_COD','NXA_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','012','NXL','NR1_COD','NXL_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','004','NYY','NR1_COD','NYY_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR7','001','NR8','NR7_COD','NR8_CSERVI','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','003','NT0','NR9_COD','NT0_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','002','NT1','NR9_COD','NT1_CTPFTU','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','001','NVV','NR9_COD','NVV_CTPFAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','004','NW2','NR9_COD','NW2_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','005','NXA','NR9_COD','NXA_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NRA','001','NT0','NRA_COD','NT0_CTPHON','S','1','N','','S','S'} )
aAdd( aSX9, {'NRA','002','NTH','NRA_COD','NTH_CTPHON','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','005','FJ4','NRB_COD','FJ4_GRPJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','006','NRL','NRB_COD','NRL_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','003','NRQ','NRB_COD','NRQ_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','008','NSZ','NRB_COD','NSZ_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','007','NUU','NRB_COD','NUU_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','004','NVE','NRB_COD','NVE_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','001','NVI','NRB_COD','NVI_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','009','NYL','NRB_COD','NYL_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','002','SEU','NRB_COD','EU_GRPJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','002','NR5','NRC_COD','NR5_CTATV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','004','NS1','NRC_COD','NS1_CATIVJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','005','NTJ','NRC_COD','NTJ_CTPATV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','001','NUB','NRC_COD','NUB_CTPATI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','003','NUE','NRC_COD','NUE_CATIVI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','006','NR3','NRD_COD','NR3_CITABE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','001','NS5','NRD_COD','NS5_CSERV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','004','NTS','NRD_COD','NTS_CSERV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','003','NV4','NRD_COD','NV4_CTPSRV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','005','NWM','NRD_COD','NWM_CTPSRV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','002','NXO','NRD_COD','NXO_CSRVTJ','S','1','N','','N','S'} )
aAdd( aSX9, {'NRE','002','NS5','NRE_COD','NS5_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','003','NU1','NRE_COD','NU1_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','004','NUU','NRE_COD','NUU_CTABS','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','001','NVE','NRE_COD','NVE_CTABS','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','006','NS9','NRF_COD','NS9_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','003','NSD','NRF_COD','NSD_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','008','NTR','NRF_COD','NTR_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','007','NTT','NRF_COD','NTT_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','001','NTV','NRF_COD','NTV_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','005','NUH','NRF_COD','NUH_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','009','NUU','NRF_COD','NUU_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','004','NVE','NRF_COD','NVE_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','002','NVP','NRF_COD','NVP_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','001','NUH','NRG_COD','NUH_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','004','NXA','NRG_COD','NXA_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','003','NXG','NRG_COD','NXG_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','002','NXP','NRG_COD','NXP_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','010','NR4','NRH_COD','NR4_CTDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','002','NRD','NRH_COD','NRD_CDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','001','FJ4','NRH_COD','FJ4_TIPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','003','NRM','NRH_COD','NRM_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','004','NS4','NRH_COD','NS4_CDESPJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','007','NTK','NRH_COD','NTK_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','005','NUC','NRH_COD','NUC_CTPDES','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','009','NVY','NRH_COD','NVY_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','008','NWZ','NRH_COD','NWZ_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','012','NYV','NRH_COD','NYV_TIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','011','NYY','NRH_COD','NYY_TIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','006','SEU','NRH_COD','EU_TIPDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','001','NU9','NRI_TIPO','NU9_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','005','NUD','NRI_COD','NUD_CTPORI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','004','NUK','NRI_COD','NUK_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','002','NVF','NRI_COD','NVF_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','004','NT0','NRJ_COD','NT0_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','002','NUA','NRJ_COD','NUA_CTPREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','001','NUH','NRJ_COD','NUH_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','006','NW2','NRJ_COD','NW2_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','005','NXA','NRJ_COD','NXA_TPREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','003','NXP','NRJ_COD','NXP_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','003','NRD','NRK_COD','NRD_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','002','NRE','NRK_COD','NRE_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','001','NU1','NRK_COD','NU1_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','002','NSZ','NRL_COD','NSZ_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','003','NUU','NRL_COD','NUU_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','001','NVE','NRL_COD','NVE_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','002','NR2','NRN_COD','NR2_CATPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','005','NS2','NRN_COD','NS2_CCATEJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','010','NS9','NRN_COD','NS9_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','003','NSD','NRN_COD','NSD_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','011','NTT','NRN_COD','NTT_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','009','NTU','NRN_COD','NTU_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','004','NUR','NRN_COD','NUR_CCAT','S','1','1','','','S'} )
aAdd( aSX9, {'NRN','007','NUS','NRN_COD','NUS_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','006','NV0','NRN_COD','NV0_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','001','NV1','NRN_COD','NV1_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','008','NV2','NRN_COD','NV2_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','001','NQS','NRO_COD','NQS_CSUGES','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','004','NRT','NRO_COD','NRT_CSUATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','002','NT4','NRO_COD','NT4_CATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','003','NTA','NRO_COD','NTA_CATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRP','002','NT9','NRP_COD','NT9_CCGECL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRP','001','NU0','NRP_COD','NU0_CCARGO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRS','001','NT9','NRS_CADVPC','NT9_CADVPC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','003','NRO','NRT_COD','NRO_CFWPAD','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','001','NRR','NRT_COD','NRR_CFOLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','002','NVD','NRT_COD','NVD_CTFPAD','S','1','N','','S','S'} )
aAdd( aSX9, {'NRV','001','NS2','NRV_CDOC+NRV_COD','NS2_CDOC+NS2_CCATE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','007','NRV','NRW_COD','NRV_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','004','NRX','NRW_COD','NRX_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','001','NRY','NRW_COD','NRY_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','003','NRZ','NRW_COD','NRZ_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','008','NS0','NRW_COD','NS0_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','002','NS1','NRW_COD','NS1_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','011','NS2','NRW_COD','NS2_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','009','NS3','NRW_COD','NS3_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','010','NS4','NRW_COD','NS4_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','006','NXN','NRW_COD','NXN_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','005','NXO','NRW_COD','NXO_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRX','002','NTQ','NRX_COD','NTQ_CEMP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRX','001','NUH','NRX_COD','NUH_CEMP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRY','001','NRZ','NRY_COD','NRZ_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRY','003','NUE','NRY_CFASE','NUE_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRZ','001','NUE','NRZ_CTAREF','NUE_CTAREF','S','1','N','','S','S'} )
aAdd( aSX9, {'NS0','002','NS1','NS0_CDOC+NS0_COD','NS1_CDOC+NS1_CATIV','S','1','N','','S','S'} )
aAdd( aSX9, {'NS0','001','NUE','NS0_CATIV','NUE_CTAREB','S','1','N','','S','S'} )
aAdd( aSX9, {'NS3','001','NS4','NS3_CDOC+NS3_COD','NS4_CDOC+NS4_CDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NS6','001','NT9','NS6_COD','NT9_CFUNCL','S','1','N','','S','S'} )
aAdd( aSX9, {'NS6','002','NU8','NS6_COD','NU8_CFUNC','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','002','FJ4','NS7_COD','FJ4_ESCRIT','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','015','NSE','NS7_COD','NSE_CESC','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','014','NSH','NS7_COD','NSH_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','013','NSM','NS7_COD','NSM_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','018','NSZ','NS7_COD','NSZ_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','001','NT0','NS7_COD','NT0_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','017','NT9','NS7_COD','NT9_CLTDP','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','016','NTN','NS7_COD','NTN_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','003','NTQ','NS7_COD','NTQ_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','021','NU2','NS7_COD','NU2_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','010','NUH','NS7_COD','NUH_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','009','NUR','NS7_COD','NUR_CESCR','S','1','1','','','S'} )
aAdd( aSX9, {'NS7','004','NUS','NS7_COD','NUS_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','020','NUU','NS7_COD','NUU_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','011','NVE','NS7_COD','NVE_CESCRI','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','022','NVV','NS7_COD','NVV_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','023','NW2','NS7_COD','NW2_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','007','NW9','NS7_COD','NW9_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','008','NWF','NS7_COD','NWF_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','024','NXA','NS7_COD','NXA_CESCSU','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','006','NXM','NS7_COD','NXM_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','019','NYK','NS7_COD','NYK_CESCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NS7','005','SEU','NS7_COD','EU_ESCRIT','S','1','N','','S','S'} )
aAdd( aSX9, {'NSB','001','NUE','NSB_COD','NUE_CRETIF','S','1','N','','S','S'} )
aAdd( aSX9, {'NSC','001','NX0','NSC_COD','NX0_SITCB','S','1','N','','S','S'} )
aAdd( aSX9, {'NSK','001','NSL','NSK_COD','NSL_CARM','S','1','N','','S','S'} )
aAdd( aSX9, {'NSL','001','NSN','NSL_COD','NSN_CCEL','S','1','N','','S','S'} )
aAdd( aSX9, {'NSP','001','NQJ','NSP_COD','NQJ_CPEDID','S','1','N','','S','S'} )
aAdd( aSX9, {'NSP','002','NSY','NSP_COD','NSY_CPEVLR','S','1','N','','S','S'} )
aAdd( aSX9, {'NSQ','001','NSU','NSQ_COD','NSU_CTCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NSQ','002','NU5','NSQ_COD','NU5_CTCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NSR','001','NT3','NSR_COD','NT3_CTPDES','S','1','N','','S','S'} )
aAdd( aSX9, {'NST','001','NST','NST_COD','NST_CEMPM','S','1','N','','S','S'} )
aAdd( aSX9, {'NST','002','NUH','NST_COD','NUH_CGRPEM','S','1','N','','S','S'} )
aAdd( aSX9, {'NSV','001','NSW','NSV_COD','NSW_CCLASS','S','1','N','','S','S'} )
aAdd( aSX9, {'NSV','002','NSZ','NSV_COD','NSZ_CCLASS','S','1','N','','S','S'} )
aAdd( aSX9, {'NSW','001','NSZ','NSW_COD','NSZ_CSUBCL','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','005','NSU','NSZ_COD','NSU_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','008','NSY','NSZ_COD','NSY_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','009','NT2','NSZ_COD','NT2_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','004','NT3','NSZ_COD','NT3_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','002','NT4','NSZ_COD','NT4_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','015','NT9','NSZ_COD','NT9_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','016','NTA','NSZ_COD','NTA_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','013','NTF','NSZ_COD','NTF_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','014','NUN','NSZ_COD','NUN_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','006','NUQ','NSZ_COD','NUQ_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','003','NUV','NSZ_COD','NUV_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','001','NWU','NSZ_COD','NWU_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','007','NXY','NSZ_COD','NXY_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','012','NY0','NSZ_CODCON','NY0_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','011','NYJ','NSZ_COD','NYJ_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NSZ','010','NYP','NSZ_COD','NYP_CAJURI','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','009','NT1','NT0_COD','NT1_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','001','NT5','NT0_COD','NT5_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','005','NTI','NT0_COD','NTI_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','006','NTJ','NT0_COD','NTJ_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','002','NTK','NT0_COD','NTK_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','014','NTR','NT0_COD','NTR_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','007','NTW','NT0_COD','NTW_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','008','NUT','NT0_COD','NUT_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','003','NVN','NT0_COD','NVN_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','004','NVV','NT0_COD','NVV_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','015','NW1','NT0_COD','NW1_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','011','NW3','NT0_COD','NW3_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','013','NX8','NT0_COD','NX8_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','012','NXB','NT0_COD','NXB_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT0','010','NXP','NT0_COD','NXP_CCONTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','003','NSY','NT9_COD','NSY_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','002','NT2','NT9_COD','NT2_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NT9','001','NTF','NT9_COD','NTF_CENVOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NTA','001','NTE','NTA_COD','NTE_CFLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NTA','002','NTF','NTA_COD','NTF_CFLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NTB','001','NT9','NTB_COD','NT9_CLOCTR','S','1','N','','S','S'} )
aAdd( aSX9, {'NTM','003','NTL','NTM_COD','NTL_CGRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NTM','002','NTM','NTM_COD','NTM_CGPAI','S','1','N','','S','S'} )
aAdd( aSX9, {'NTM','001','NUR','NTM_COD','NUR_CGRUPO','S','1','1','','','S'} )
aAdd( aSX9, {'NTQ','001','NRX','NTQ_CEMP','NRX_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NTV','002','NTT','NTV_CTAB+NTV_COD','NTT_CTAB+NTT_CHIST','S','1','N','','S','S'} )
aAdd( aSX9, {'NTV','001','NTU','NTV_CTAB+NTV_COD','NTU_CTAB+NTU_CHIST','S','1','N','','S','S'} )
aAdd( aSX9, {'NU1','001','NTS','NU1_CTAB+NU1_COD','NTS_CTAB+NTS_CHIST','S','1','N','','S','S'} )
aAdd( aSX9, {'NU2','001','NU3','NU2_COD','NU3_CCREDE','S','1','N','','S','S'} )
aAdd( aSX9, {'NU4','001','NU6','NU4_COD','NU6_CNOTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NU9','001','NUD','NU9_COD','NUD_CPARTI','S','1','N','','S','S'} )
aAdd( aSX9, {'NUE','001','NW0','NUE_COD','NW0_CTS','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','003','NVZ','NUF_COD','NVZ_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','002','NW0','NUF_COD','NW0_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','001','NW4','NUF_COD','NW4_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUK','001','NVF','NUK_COD','NVF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NUL','001','NUP','NUL_COD','NUP_CTPDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NUN','001','NUP','NUN_COD','NUP_CPEDRH','S','1','N','','S','S'} )
aAdd( aSX9, {'NUQ','002','NSU','NUQ_CAJURI+NUQ_INSTAN','NSU_CAJURI+NSU_INSTAN','S','1','N','','S','S'} )
aAdd( aSX9, {'NUQ','001','NT4','NUQ_COD','NT4_CINSTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NUR','001','NUS','NUR_CPART','NUS_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'NV4','001','NW4','NV4_COD','NW4_CLTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NV6','001','NV7','NV6_COD','NV7_CINTJU','S','1','N','','S','S'} )
aAdd( aSX9, {'NVA','001','NVB','NVA_COD','NVB_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVB','001','NVC','NVB_COD','NVC_CTABEL','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','012','NSZ','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NSZ_CCLIEN+NSZ_LCLIEN+NSZ_NUMCAS','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','011','NT7','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NT7_CCLIEN+NT7_CLOJA+NT7_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','003','NUE','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NUE_CCLIEN+NUE_CLOJA+NUE_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','009','NUT','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NUT_CCLIEN+NUT_CLOJA+NUT_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','004','NV4','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NV4_CCLIEN+NV4_CLOJA+NV4_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','010','FJ4','NVE_NUMCAS','FJ4_CASO','S','N','N','','S','S'} )
aAdd( aSX9, {'NVE','005','NVW','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NVW_CCLIEN+NVW_CLOJA+NVW_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','008','NVY','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NVY_CCLIEN+NVY_CLOJA+NVY_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','006','NWF','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NWF_CCLIEN+NWF_CLOJA+NWF_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','001','NWN','NVE_NUMCAS','NWN_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','007','NWZ','NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS','NWZ_CCLIEN+NWZ_CLOJA+NWZ_CCASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVE','002','SEU','NVE_NUMCAS','EU_CASO','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','004','NVA','NVG_CPESQ','NVA_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','003','NVJ','NVG_CPESQ','NVJ_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','002','NVK','NVG_CPESQ','NVK_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVG','001','NYE','NVG_CPESQ','NYE_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NVK','001','NWO','NVK_COD','NWO_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVK','002','NWP','NVK_COD','NWP_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NVY','001','NVZ','NVY_COD','NVZ_CDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NW2','001','NW3','NW2_COD','NW3_CJCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW2','002','NXA','NW2_COD','NXA_CJCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','003','NT0','NW5_COD','NT0_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','001','NW6','NW5_COD','NW6_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','004','NWL','NW5_COD','NWL_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW5','002','NWM','NW5_COD','NWM_CINDIC','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','003','NSY','NW7_COD','NSY_CCOMON','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','002','NSZ','NW7_COD','NSZ_CFCORR','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','018','NT2','NW7_COD','NT2_CCOMON','S','1','N','','S','S'} )
aAdd( aSX9, {'NW7','001','NWS','NW7_COD','NWS_CFCORR','S','1','N','','','S'} )
aAdd( aSX9, {'NWU','001','NT4','NWU_COD','NT4_CCONCE','S','1','N','','S','S'} )
aAdd( aSX9, {'NWV','001','NWX','NWV_COD','NWX_CGENER','S','1','N','','S','S'} )
aAdd( aSX9, {'NWY','001','NWU','NWY_COD','NWU_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NX0','001','NX1','NX0_COD+NX0_CCONTR','NX1_CPREFT+NX1_CCONTR','S','1','N','','','S'} )
aAdd( aSX9, {'NXA','008','NUF','NXA_CESCR+NXA_COD','NUF_CESCR+NUF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','013','NVZ','NXA_CESCR+NXA_COD','NVZ_CESCR+NVZ_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','005','NW0','NXA_CESCR+NXA_COD','NW0_CESCR+NW0_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','001','NW4','NXA_CESCR+NXA_COD','NW4_CESCR+NW4_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','006','NWC','NXA_CESCR+NXA_COD','NWC_CESCR+NWC_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','007','NWD','NXA_CESCR+NXA_COD','NWD_CESCR+NWD_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','009','NXB','NXA_CESCR+NXA_COD','NXB_CESCR+NXB_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','002','NXC','NXA_CESCR+NXA_COD','NXC_CESCR+NXC_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','011','NXD','NXA_CESCR+NXA_COD','NXD_CESCR+NXD_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','012','NXE','NXA_CESCR+NXA_COD','NXE_CESCR+NXE_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','010','NXF','NXA_CESCR+NXA_COD','NXF_CESCR+NXF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','003','NXH','NXA_CESCR+NXA_COD','NXH_CESCR+NXH_FAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','004','NXI','NXA_CESCR+NXA_COD','NXI_CESCR+NXI_CFAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NXK','001','NT0','NXK_COD','NT0_DESPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXK','002','NXL','NXK_COD','NXL_CDEPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXT','001','NT9','NXT_COD','NT9_CNEGOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NXU','001','NT9','NXU_COD','NT9_CSITUA','S','1','N','','S','S'} )
aAdd( aSX9, {'NXY','001','NT4','NXY_COD','NT4_CADITI','S','1','N','','S','S'} )
aAdd( aSX9, {'NXZ','001','NXY','NXZ_COD','NXY_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NY0','001','NSZ','NY0_COD','NSZ_CODCON','S','1','N','','S','S'} )
aAdd( aSX9, {'NY3','001','NUQ','NY3_COD','NUQ_CLOC4N','S','1','N','','S','S'} )
aAdd( aSX9, {'NY4','001','NSZ','NY4_COD','NSZ_CMODLI','S','1','N','','S','S'} )
aAdd( aSX9, {'NY5','001','NSZ','NY5_COD','NSZ_CCRIJU','S','1','N','','S','S'} )
aAdd( aSX9, {'NY6','001','NSZ','NY6_COD','NSZ_CTIPMA','S','1','N','','S','S'} )
aAdd( aSX9, {'NY7','001','NSZ','NY7_COD','NSZ_CSITMA','S','1','N','','S','S'} )
aAdd( aSX9, {'NY8','001','NSZ','NY8_COD','NSZ_CNATMA','S','1','N','','S','S'} )
aAdd( aSX9, {'NY9','001','NSZ','NY9_COD','NSZ_CAREAN','S','1','N','','S','S'} )
aAdd( aSX9, {'NYA','001','NSZ','NYA_COD','NSZ_CTPSOL','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','007','NSZ','NYB_COD','NSZ_TIPOAS','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','003','NUZ','NYB_COD','NUZ_CTAJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','004','NVJ','NYB_COD','NVJ_CASJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','008','NVL','NYB_COD','NVL_CTIPOA','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','001','NYB','NYB_COD','NYB_CORIG','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','002','NYC','NYB_COD','NYC_CTPASJ','S','1','N','','','S'} )
aAdd( aSX9, {'NYB','006','NYD','NYB_COD','NYD_CTPASJ','S','1','N','','','S'} )
aAdd( aSX9, {'NYI','001','NWU','NYI_COD','NWU_CTPOUT','S','1','N','','S','S'} )
aAdd( aSX9, {'NYJ','001','NT4','NYJ_COD','NT4_CUNIDA','S','1','N','','S','S'} )
aAdd( aSX9, {'NYQ','001','NYP','NYQ_COD','NYP_CSTATU','S','1','N','','S','S'} )
aAdd( aSX9, {'NYV','001','NYY','NYV_CODCFG+NYV_TIPO','NYY_CODCFG+NYY_TIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','027','NR6','RD0_CODIGO','NR6_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','055','NRR','RD0_CODIGO','NRR_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','016','NSD','RD0_CODIGO','NSD_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','067','NSI','RD0_CODIGO','NSI_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','059','NSS','RD0_CODIGO','NSS_CPART','S','1','N','','','S'} )
aAdd( aSX9, {'RD0','056','NSZ','RD0_CODIGO','NSZ_CPART1','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','017','NT0','RD0_CODIGO','NT0_CPART1','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','021','NTE','RD0_CODIGO','NTE_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','046','NTL','RD0_CODIGO','NTL_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','022','NTO','RD0_CODIGO','NTO_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','053','NTT','RD0_CODIGO','NTT_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','024','NTX','RD0_CODIGO','NTX_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','042','NU2','RD0_CODIGO','NU2_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','015','NU9','RD0_CODIGO','NU9_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','054','NUD','RD0_CODIGO','NUD_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','038','NUH','RD0_CODIGO','NUH_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','012','NUK','RD0_CODIGO','NUK_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','040','NUR','RD0_CODIGO','NUR_CPART','S','1','1','','',''} )
aAdd( aSX9, {'RD0','009','NUS','RD0_CODIGO','NUS_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','047','NV0','RD0_CODIGO','NV0_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','011','NV2','RD0_CODIGO','NV2_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','006','NV4','RD0_CODIGO','NV4_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','043','NV5','RD0_CODIGO','NV5_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','039','NVE','RD0_CODIGO','NVE_CPART4','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','007','NVF','RD0_CODIGO','NVF_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','010','NVM','RD0_CODIGO','NVM_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','044','NVV','RD0_CODIGO','NVV_CPART1','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','045','NVY','RD0_CODIGO','NVY_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','004','NX0','RD0_CODIGO','NX0_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'RD0','005','NX4','RD0_CODIGO','NX4_CPART','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','242','NSZ','A1_COD+A1_LOJA','NSZ_CCLIEN+NSZ_LCLIEN','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','214','NT0','A1_COD+A1_LOJA','NT0_CCLIEN+NT0_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','243','NT9','A1_COD+A1_LOJA','NT9_CEMPCL+NT9_LOJACL','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','010','NTB','A1_COD+A1_LOJA','NTB_CCLIEN+NTB_LOJACL','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','262','NTP','A1_FILIAL+A1_COD+A1_LOJA','NTP_FILIAL+NTP_CCLIEN+NTP_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','009','NU0','A1_COD+A1_LOJA','NU0_CCLIEN+NU0_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','244','NU8','A1_COD+A1_LOJA','NU8_CCLIEN+NU8_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','007','NU9','A1_COD+A1_LOJA','NU9_CCLIEN+NU9_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','098','NUA','A1_COD+A1_LOJA','NUA_CCLIEN+NUA_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','265','NUB','A1_COD+A1_LOJA','NUB_CCLIEN+NUB_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','008','NUC','A1_COD+A1_LOJA','NUC_CCLIEN+NUC_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','264','NUD','A1_COD+A1_LOJA','NUD_CCLIEN+NUD_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','180','NUH','A1_COD+A1_LOJA','NUH_COD+NUH_LOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','030','NUQ','A1_COD+A1_LOJA','NUQ_CCLIEN+NUQ_LCLIEN','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','176','NUT','A1_COD+A1_LOJA','NUT_CCLIEN+NUT_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','177','NV6','A1_COD+A1_LOJA','NV6_CCLIEN+NV6_LOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','138','NVE','A1_COD+A1_LOJA','NVE_CCLIEN+NVE_LCLIEN','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','191','NVV','A1_COD+A1_LOJA','NVV_CCLIEN+NVV_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','034','NVW','A1_COD+A1_LOJA','NVW_CCLIEN+NVW_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','232','NW2','A1_COD+A1_LOJA','NW2_CCLIEN+NW2_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','065','NWF','A1_COD+A1_LOJA','NWF_CCLIEN+NWF_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','178','NWG','A1_COD+A1_LOJA','NWG_CCLIEN+NWG_LCLIEN','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','119','NWM','A1_COD+A1_LOJA','NWM_CCLIEN+NWM_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','202','NWO','A1_COD+A1_LOJA','NWO_CCLIEN+NWO_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','033','NWZ','A1_COD+A1_LOJA','NWZ_CCLIEN+NWZ_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','207','NXG','A1_COD+A1_LOJA','NXG_CLIPG+NXG_LOJAPG','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','175','NXP','A1_COD+A1_LOJA','NXP_CLIPG+NXP_LOJAPG','S','1','N','','S','S'} )
aAdd( aSX9, {'SA1','283','NYJ','A1_COD+A1_LOJA','NYJ_CCLIEN+NYJ_LCLIEN','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','140','NSU','A2_COD+A2_LOJA','NSU_CFORNE+NSU_LFORNE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','105','NSZ','A2_COD+A2_LOJA','NSZ_CCORRE+NSZ_LCORRE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','197','NT2','A2_COD+A2_LOJA','NT2_CFORNT+NT2_LFORNT','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','142','NT3','A2_COD+A2_LOJA','NT3_CFORNT+NT3_LFORNT','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','104','NT9','A2_COD+A2_LOJA','NT9_CFORNE+NT9_LFORNE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','114','NU3','A2_COD+A2_LOJA','NU3_CCREDE+NU3_LOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','200','NU4','A2_COD+A2_LOJA','NU4_CFORNE+NU4_LFORNE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','052','NU5','A2_COD+A2_LOJA','NU5_CFORNE + NU5_LFORNE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','141','NUQ','A2_COD+A2_LOJA','NUQ_CCORRE+NUQ_LCORRE','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','113','NVI','A2_COD+A2_LOJA','NVI_CCREDE+NVI_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA2','201','NVK','A2_COD+A2_LOJA','NVK_CCORR+NVK_CLOJA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA6','064','NT2','A6_COD+A6_AGENCIA+A6_NUMCON','NT2_CBANCO+NT2_CAGENC+NT2_CCONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA6','070','NUH','A6_COD+A6_AGENCIA+A6_NUMCON','NUH_CBANCO+NUH_CAGENC+NUH_CCONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA6','045','NW2','A6_COD+A6_AGENCIA+A6_NUMCON','NW2_CBANCO+NW2_CAGENC+NW2_CCONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA6','049','NWF','A6_COD+A6_AGENCIA+A6_NUMCON','NWF_BANCO+NWF_AGENCI+NWF_CONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'SA6','061','NYP','A6_COD+A6_AGENCIA+A6_NUMCON','NYP_CBANCO+NYP_CAGENC+NYP_CCONTA','S','1','N','','S','S'} )
aAdd( aSX9, {'SAL','002','NQW','AL_COD','NQW_GRPAPR','S','1','N','','','S'} )
aAdd( aSX9, {'SB1','060','NT3','B1_COD','NT3_PRODUT','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','034','NSZ','E4_CODIGO','NSZ_CCPCON','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','054','NT3','E4_CODIGO','NT3_CONDPG','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','037','NW2','E4_CODIGO','NW2_CCDPGT','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','038','NXA','E4_CODIGO','NXA_CCDPGT','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','009','NXG','E4_CODIGO','NXG_CCDPGT','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','068','NXP','E4_CODIGO','NXP_CCDPGT','S','1','N','','S','S'} )
aAdd( aSX9, {'SE4','064','NYP','E4_CODIGO','NYP_CONDPG','S','1','N','','S','S'} )
aAdd( aSX9, {'SED','032','NT2','ED_CODIGO','NT2_CNATUT','S','1','N','','S','S'} )
aAdd( aSX9, {'SED','011','NT3','ED_CODIGO','NT3_CNATUT','S','1','N','','S','S'} )
aAdd( aSX9, {'SM4','030','NWM','M4_CODIGO','NWM_FORMUL','S','1','N','','S','S'} )
aAdd( aSX9, {'SQ3','006','NT9','Q3_CARGO','NT9_CCRGDP','S','1','N','','S','S'} )
aAdd( aSX9, {'SRJ','041','NT9','RJ_FUNCAO','NT9_CFUNDP','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','002','NRT','U5_CODCONT','NRT_CADVGC','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','019','NTA','U5_CODCONT','NTA_CADVCR','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','001','NUQ','U5_CODCONT','NUQ_CADVOG','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','013','NVN','U5_CODCONT','NVN_CCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','020','NW2','U5_CODCONT','NW2_CCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'SU5','005','NYP','U5_CODCONT','NYP_CCONT','S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','676','NS7','X5_TABELA+X5_CHAVE',"'12'+NS7_ESTADO",'S','1','N','','','S'} )
aAdd( aSX9, {'SX5','677','NSZ','X5_TABELA+X5_CHAVE',"'12'+NSZ_ESTADO",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','513','NT2','X5_TABELA+X5_CHAVE',"'05'+NT2_CTIPOT",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','104','NT3','X5_TABELA+X5_CHAVE',"'05'+NT3_CTIPOT",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','674','NT9','X5_TABELA+X5_CHAVE',"'33'+NT9_CESTCV",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','590','NTO','X5_TABELA','NTO_PERMIS','S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','105','NUQ','X5_TABELA+X5_CHAVE',"'12'+NUQ_ESTADO",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','591','NUZ','X5_TABELA+X5_CHAVE',"'JW'+NUZ_CTAJUR",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','592','NVJ','X5_TABELA+X5_CHAVE',"'JW'+NVJ_CASJUR",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','602','NWU','X5_TABELA+X5_CHAVE',"'12'+NWU_ESTADO",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','123','NX0','X5_TABELA+X5_CHAVE',"'JS'+NX0_SITUAC",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','095','NXH','X5_TABELA+X5_CHAVE',"'12'+NXH_UF",'S','1','N','','S','S'} )
aAdd( aSX9, {'SX5','724','NYJ','X5_TABELA+X5_CHAVE',"'J4'+NYJ_CTPSOC",'S','1','N','','S','S'} )
aAdd( aSX9, {'SYA','026','NS7','YA_CODGI','NS7_CPAIS','S','1','N','','S','S'} )
aAdd( aSX9, {'SYA','005','NXH','YA_CODGI','NXH_PAIS','S','1','N','','S','S'} )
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
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  11/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a contabilização será on-line' )
aAdd( aHlpPor, 'ou off-line, onde todos os lançamentos' )
aAdd( aHlpPor, 'não efetuados on-line são contabilizados' )
aAdd( aHlpPor, 'em um processo em lote.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if the accounting will be' )
aAdd( aHlpEng, 'online or offline, where are records' )
aAdd( aHlpEng, 'that do not take place online will be' )
aAdd( aHlpEng, 'accounted as a batch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la contabilizacion sera' )
aAdd( aHlpSpa, 'on-lineo off-line, donde todos los' )
aAdd( aHlpSpa, 'asientos no efectuados on-line se' )
aAdd( aHlpSpa, 'contabilizaran en un proceso en lote.' )

PutHelp( "P.JURA14301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURA14301" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o lançamento contábil deve' )
aAdd( aHlpPor, 'ser exibido, quando a contabilização' )
aAdd( aHlpPor, 'for on-line.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if accounting entry must be' )
aAdd( aHlpEng, 'displayed in online accounting.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el asiento contable debe' )
aAdd( aHlpSpa, 'exhibirse, cuando la contabilizacion sea' )
aAdd( aHlpSpa, 'on-line.' )

PutHelp( "P.JURA14302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURA14302" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o lançamento contábil será' )
aAdd( aHlpPor, 'exibido na contabilização.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if the accounting record will' )
aAdd( aHlpEng, 'be shown on accounting.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si debe mostrarse el asiento' )
aAdd( aHlpSpa, 'contable en la contabilidad' )

PutHelp( "P.JURACTB01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB01" )

aHlpPor := {}
aAdd( aHlpPor, 'Define se os lançamentos serão' )
aAdd( aHlpPor, 'aglutinados.' )
aHlpEng := {}
aAdd( aHlpEng, 'Defines if entries are grouped.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Define se agruparan los asientos.' )

PutHelp( "P.JURACTB02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB02" )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o início do intervalo de filiais' )
aAdd( aHlpPor, 'para contabilizar os lançamentos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the beginning of branch ranges to' )
aAdd( aHlpEng, 'account entries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el inicio del intervalo de' )
aAdd( aHlpSpa, 'sucursales para contabilizar los' )
aAdd( aHlpSpa, 'asientos.' )

PutHelp( "P.JURACTB03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB03" )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o final do intervalo de filiais' )
aAdd( aHlpPor, 'para contabilizar os lançamentos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the final of branch ranges to' )
aAdd( aHlpEng, 'account entries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el final del intervalo de' )
aAdd( aHlpSpa, 'sucursales para contabilizar los' )
aAdd( aHlpSpa, 'asientos.' )

PutHelp( "P.JURACTB04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB04" )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial do período para' )
aAdd( aHlpPor, 'contabilizar os lançamentos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the initial date of the period to' )
aAdd( aHlpEng, 'account entries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha inicial del periodo' )
aAdd( aHlpSpa, 'para contabilizar los asientos.' )

PutHelp( "P.JURACTB05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB05" )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final do período para' )
aAdd( aHlpPor, 'contabilizar os lançamentos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the final date of the period to' )
aAdd( aHlpEng, 'account entries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha final del periodo para' )
aAdd( aHlpSpa, 'contabilizar los asientos.' )

PutHelp( "P.JURACTB06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help de Perguntas " + "JURACTB06" )

AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF )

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
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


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

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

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

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos" Message "Marca / Desmarca"+ CRLF + "Todos" Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando" + CRLF + "máscara ( ?? )"    Of oDlg
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando" + CRLF + "máscara ( ?? )" Of oDlg
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt "Processar"  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ;
Message "Confirma a seleção e efetua" + CRLF + "o processamento" Of oDlg
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlg
oButCanc:SetCss( CSSBOTAO )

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
@since  11/07/2014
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
@since  11/07/2014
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
