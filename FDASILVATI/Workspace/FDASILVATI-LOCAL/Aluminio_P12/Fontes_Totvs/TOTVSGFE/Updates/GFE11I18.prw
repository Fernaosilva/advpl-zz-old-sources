#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11I18
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11I18( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( "Atualização Realizada.", "GFE11I18" )
				dbCloseAll()
			Else
				MsgStop( "Atualização não Realizada.", "GFE11I18" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualização Concluída." )
			Else
				Final( "Atualização não Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE11I18" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11I18" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  13/09/2013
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


			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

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
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )


			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )
			
			GFEUMANATU("U_GFE11I18")
			RpcClearEnv()

		Next nI
		
	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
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

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }


aAdd( aSX3, {{'GU3',.T.},{'91',.T.},{'GU3_VALEP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'Adiantamento de Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'1=Recebe;2=Nao recebe',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'5',.T.},{'',.T.}} )
aAdd( aSX3, {{'GV4',.T.},{'07',.T.},{'GV4_PEDAG',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Condicao Vale Pedagio',.T.},{'Condicao Vale Pedagio',.T.},{'Condicao Vale Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'1=Nao se aplica;2=Opcional;3=Obrigatorio',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'30',.T.},{'GWN_VALEP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'Situacao do Vale Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'1=Nao se aplica;2=Nao conferido;3=Conferido',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'31',.T.},{'GWN_BLOQPF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Bloq PF',.T.},{'Bloq PF',.T.},{'PI Block.',.T.},{'Bloquear para Pre-faturas',.T.},{'Bloquear para Pre-factura',.T.},{'Block for Pre-Invoice',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.F.},{'"2"',.T.},{'',.T.},{'',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'32',.T.},{'GWN_ORI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'1=Usuario;2=ERP;3=Outros;4=Sistema',.T.},{'1=Usuario;2=ERP;3=Otros',.T.},{'1=User;2=ERP;3=Others',.T.},{'',.T.},{'',.F.},{'"1"',.T.},{'',.T.},{'',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'33',.T.},{'GWN_USUIMP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Usuario',.T.},{'Usuario',.T.},{'User',.T.},{'Usuario Criacao Romaneio',.T.},{'Usuario Creacion Lista Em',.T.},{'User Manifest Creation',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'cUserName',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'cUserName',.T.},{'',.T.},{'',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'34',.T.},{'GWN_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacoes',.T.},{'Observacion',.T.},{'Notes',.T.},{'Observacoes',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'35',.T.},{'GWN_MTCALC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacao',.T.},{'Observacao',.T.},{'Observacao do calculo',.T.},{'Observacao do calculo',.T.},{'Observacao do calculo',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'36',.T.},{'GWN_RASTR',.T.},{'C',.T.},{18,.T.},{0,.T.},{'Cod Rastream',.T.},{'',.T.},{'',.T.},{'Codigo do Rastreamento',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'37',.T.},{'GWN_VPVAL',.T.},{'N',.T.},{8,.T.},{2,.T.},{'Valor Pedag',.T.},{'Valor Pedag',.T.},{'Valor Pedag',.T.},{'Valor Adiantament Pedagio',.T.},{'Valor Adiantament Pedagio',.T.},{'Valor Adiantament Pedagio',.T.},{'@E 99,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'0',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'38',.T.},{'GWN_VPNUM',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Comprov Peda',.T.},{'Comprov Peda',.T.},{'Comprov Peda',.T.},{'Comprovante Vale Pedagio',.T.},{'Comprovante Vale Pedagio',.T.},{'Comprovante Vale Pedagio',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'39',.T.},{'GWN_VPCDOP',.T.},{'C',.T.},{14,.T.},{0,.T.},{'Op Vale Ped',.T.},{'Op Vale Ped',.T.},{'Op Vale Ped',.T.},{'Operadora do Vale Pedagio',.T.},{'Operadora do Vale Pedagio',.T.},{'Operadora do Vale Pedagio',.T.},{'@!',.T.},{'GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,M->GWN_VPCDOP,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + ' .And. GU3->GU3_FORN == ' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GFE50CDOP()',.T.},{'GU3FOR',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'S',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GFE50VERVP()',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.}} )
aAdd( aSX3, {{'GWN',.T.},{'40',.T.},{'GWN_VPNMOP',.T.},{'C',.T.},{80,.T.},{0,.T.},{'Nome Op Vale',.T.},{'Nome Op Vale',.T.},{'Nome Op Vale',.T.},{'Nome Operadora Vale Pedag',.T.},{'Nome Operadora Vale Pedag',.T.},{'Nome Operadora Vale Pedag',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!EMPTY(M->GWN_VPCDOP),POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'S',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_VPCDOP,"GU3_NMEMIT")',.T.},{'',.T.},{'',.T.},{'',.T.}} )
//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If aSX3[nI][nJ][2]
				If nJ <> nPosOrd  // Ordem
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )
					dbCommit()
					MsUnLock()
				EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Ínicio da Atualização" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_GFEOVP','C','Informar qual o codigo de emitente da Operadora do','','','Vale Pedagio a ser sugerida na inclusao manual do','','','Romaneios','','','','','','S',''} )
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
		cTexto += "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
	Else
		lContinua := .T.
		lReclock  := .F.
		cTexto += "Foi alterado o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " de [" + ;
		AllTrim( SX6->X6_CONTEUD ) + "]" + " para [" + AllTrim( aSX6[nI][13] ) + "]" + CRLF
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

cTexto += CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

aAdd( aSXB, {'GU3FOR','1','01','DB','Fornecedores','Fornecedores','Fornecedores','GU3'} )
aAdd( aSXB, {'GU3FOR','2','01','01','Cod Emitente','Cod Emisor','Cod Issuer','CODIGO'} )
aAdd( aSXB, {'GU3FOR','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3FOR','2','03','03','Nome Abrev','Nombre Abrev','Name Abrev','NOME ABREV'} )
aAdd( aSXB, {'GU3FOR','2','04','07','Nr Cidade','Nr Ciudad','City No.','CIDADE'} )
aAdd( aSXB, {'GU3FOR','4','01','01','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','4','01','02','Nome Abrev','Nombre Abrev','Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3FOR','4','01','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3FOR','4','01','04','Cidade','Ciudad','City','POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3FOR','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3FOR','4','02','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','4','02','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3FOR','4','02','04','Cidade','Ciudad','City','POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3FOR','4','03','01','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','4','03','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3FOR','4','03','03','CNPJ/CPF','RFC/CPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3FOR','4','03','04','Cidade','Ciudad','City','POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3FOR','4','04','01','CNPJ/CPF','RFC/CPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3FOR','4','04','02','Cidade','Ciudad','City','POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3FOR','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','6','01','','','','','GU3->GU3_SIT == "1" .And. GU3->GU3_FORN == "1"'} )
aAdd( aSXB, {'GWN','1','01','DB','Romaneios de Carga','Romaneios de Carga','Romaneios de Carga','GWN'} )
aAdd( aSXB, {'GWN','2','01','01','Nr Romaneio','Nr Lista Emb','Manifest Nr','PK'} )
aAdd( aSXB, {'GWN','4','01','01','Nr Romaneio','Nr Lista Emb','Manifest Nr','GWN_NRROM'} )
aAdd( aSXB, {'GWN','4','01','02','Transp','Transp','Carrier','GWN_CDTRP'} )
aAdd( aSXB, {'GWN','4','01','03','Nome Transp','Transp nombre','Transp Name','POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GWN','4','01','04','Situacao','Situacion','Situation','GWN_SIT'} )
aAdd( aSXB, {'GWN','5','01','','','','','GWN->GWN_NRROM'} )
aAdd( aSXB, {'GWN','6','01','','','','','GWN->GWN_SIT=="1" .OR. GWN->GWN_SIT=="2"'} )
aAdd( aSXB, {'GWN2','1','01','DB','Romaneios de Carga','Romaneios de Carga','Romaneios de Carga','GWN'} )
aAdd( aSXB, {'GWN2','2','01','01','Nr Romaneio','Nr Lista Emb','Manifest Nr','PK'} )
aAdd( aSXB, {'GWN2','4','01','01','Filial','Sucursal','Branch','GWN_FILIAL'} )
aAdd( aSXB, {'GWN2','4','01','02','Nr Romaneio','Nr Lista Emb','Manifest Nr','GWN_NRROM'} )
aAdd( aSXB, {'GWN2','4','01','03','Transp','Transp','Carrier','GWN_CDTRP'} )
aAdd( aSXB, {'GWN2','4','01','04','Nome Transp','Transp Nombre','Transp Name','POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GWN2','4','01','05','Situacao','Situacion','Situation','GWN_SIT'} )
aAdd( aSXB, {'GWN2','5','01','','','','','GWN->GWN_NRROM'} )
aAdd( aSXB, {'GWN2','6','01','','','','','GWN->GWN_SIT=="1" .OR. GWN->GWN_SIT=="2" .OR. GWN->GWN_SIT=="3"'} )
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

				RecLock( "SXB", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Ínicio da Atualização " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }
aAdd( aSX1, {'GFER253','01','Filial de ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','033','','@!',''} )
aAdd( aSX1, {'GFER253','02','Filial ate ?','','','MV_CH0','C',12,0,0,'G','','MV_PAR02','','','','ZZ','','','','','','','','','','','','','','','','','','','','','','','033','','@!',''} )
aAdd( aSX1, {'GFER253','03','Cod Oper de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','GU3FOR','','052','','@!',''} )
aAdd( aSX1, {'GFER253','04','Cod Oper ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3FOR','','052','','@!',''} )
aAdd( aSX1, {'GFER253','05','Cod Transp de ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER253','06','Cod Transp ate ?','','','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GU3TRP','','052','','@!',''} )
aAdd( aSX1, {'GFER253','07','Numero Romaneio de ?','','','MV_CH0','C',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','GWN','','','','',''} )
aAdd( aSX1, {'GFER253','08','Numero Romaneio ate ?','','','MV_CH0','C',8,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','GWN','','','','',''} )
aAdd( aSX1, {'GFER253','09','Data Criacao de ?','','','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','19490101','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER253','10','Data Criacao ate ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','20130912','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER253','11','Data Liberacao de ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER253','12','Data Liberacao ate ?','','','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER253','13','Vale Pedagio ?','','','MV_CH1','C',1,0,1,'C','','MV_PAR13','Conferido','','','','','Nao Conferido','','','','','Ex Nao se aplic','','','','','','','','','','','','','','','','','','',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto +=  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  22/10/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'GWN_VPCDOP','001','If (!Empty(M->GWN_VPCDOP),Posicione("GU3",1,xFilial("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")','GWN_VPNMOP','P','N','',0,'','U',''} )
aAdd( aSX7, {'GWN_CDTRP','002','GFE50CDOP()','GWN_VPCDOP','P','N','',0,'','U',''} )
aAdd( aSX7, {'GWN_CDTRP','003','If (!Empty(M->GWN_VPCDOP),Posicione("GU3",1,xFilial("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")','GWN_VPNMOP','P','N','',0,'','U',''} )
aAdd( aSX7, {'GWN_CDTPOP','001','GFE50CDOP()','GWN_VPCDOP','P','N','',0,'','U',''} )
aAdd( aSX7, {'GWN_CDTPOP','002','If (!Empty(M->GWN_VPCDOP),Posicione("GU3",1,xFilial("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")','GWN_VPNMOP','P','N','',0,'','U',''} )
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
			cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .F. )
	EndIf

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

	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Transportador recebe' )
aAdd( aHlpPor, 'adiantamento de pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGU3_VALEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_VALEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a condição do vale pedágio' )
aAdd( aHlpPor, 'nos Romaneios com este Tipo de Operação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGV4_PEDAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV4_PEDAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação da conciliação manual do vale' )
aAdd( aHlpPor, 'pedágio do Romaneio em relação ao' )
aAdd( aHlpPor, 'extrato da operadora de pagamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VALEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VALEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica que se o romaneio de cargas está' )
aAdd( aHlpPor, 'bloqueado para fazer parte de' )
aAdd( aHlpPor, 'pré-faturas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_BLOQPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_BLOQPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do romaneio de carga no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_ORI   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_ORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que criou o romaneio de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registrar quaisquer observaçoes' )
aAdd( aHlpPor, 'relevantes sobre o romaneio de cargas' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do vale pedágio pago ao' )
aAdd( aHlpPor, 'Transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do protocolo de' )
aAdd( aHlpPor, 'transação que comprova o pagamento do' )
aAdd( aHlpPor, 'vale pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPNUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPNUM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emitente da' )
aAdd( aHlpPor, 'operadora de pagamento do vale-pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPCDOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPCDOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente da operadora de' )
aAdd( aHlpPor, 'pagamento do vale-pedágio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWN_VPNMOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_VPNMOP" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  13/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial inicial para selecao' )
aAdd( aHlpPor, 'dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25301" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Filial final para selecao dos' )
aAdd( aHlpPor, 'dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25302" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione a Operadora do Vale' )
aAdd( aHlpPor, 'Pedágio inicial dos Romaneios.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25303.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25303" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione a Operadora do Vale' )
aAdd( aHlpPor, 'Pedágio final dos Romaneios.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25304.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25304" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Transportador' )
aAdd( aHlpPor, 'inicial dos Romaneios.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25305.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25305" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe ou Selecione o Transportador' )
aAdd( aHlpPor, 'final dos Romaneios.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25306.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25306" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Número de Romaneio inicial' )
aAdd( aHlpPor, 'para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25307.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25307" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Número de Romaneio final para' )
aAdd( aHlpPor, 'seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25308.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25308" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Data de Criação do Romaneio' )
aAdd( aHlpPor, 'inicial para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25309.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25309" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Data de Criação do Romaneio' )
aAdd( aHlpPor, 'final para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25310.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25310" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Data de Liberação do Romaneio' )
aAdd( aHlpPor, 'inicial para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25311.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25311" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Data de Liberação do Romaneio' )
aAdd( aHlpPor, 'final para seleção dos dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25312.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25312" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione, dentre das opções acima a' )
aAdd( aHlpPor, 'situação do Vale Pedágio do Romaneio,' )
aAdd( aHlpPor, 'onde:' )
aAdd( aHlpPor, 'Conferido: Somente os registros onde a' )
aAdd( aHlpPor, 'situação do Vale Pedágio seja' )
aAdd( aHlpPor, '"Conferido"' )
aAdd( aHlpPor, 'Não Conferido: Somente os registros onde' )
aAdd( aHlpPor, 'a situação do Vale Pedágio seja "Não' )
aAdd( aHlpPor, 'Conferido"' )
aAdd( aHlpPor, 'Ex Não se Aplic: Todos os registros' )
aAdd( aHlpPor, 'exceto aqueles com a situação "Não se' )
aAdd( aHlpPor, 'Aplica"' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER25313.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER25313" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
@since  13/09/2013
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
