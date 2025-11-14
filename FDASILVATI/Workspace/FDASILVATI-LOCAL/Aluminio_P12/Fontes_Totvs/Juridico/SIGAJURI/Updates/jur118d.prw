#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118D
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118D( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118D", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk 
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118D" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118D" )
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
			MsgStop( "Atualização não Realizada.", "JUR118D" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118D" )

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

			oProcess:SetRegua1( 8 )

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


			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()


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

aAdd( aSX2, {'NU0',cPath,'NU0'+cEmpr,'Relação Cargo X Cliente','Relacion Cargo vs Cliente','Position x Client Relation',0,'C','','','N','NU0_FILIAL+NU0_CCARGO+NU0_CCLIEN+NU0_CLOJA','C','C',76} )
aAdd( aSX2, {'NU1',cPath,'NU1'+cEmpr,'HIST . TABELA DE SERVIÇOS','HIST . TABLA DE SERVICIOS','SERVICE TABLE HISTORY',0,'C','','','N','NU1_FILIAL+NU1_CTAB+NU1_COD','C','C',77} )
aAdd( aSX2, {'NU2',cPath,'NU2'+cEmpr,'Escritorio Credenciado','Oficina Autorizada','Accredited Firm',0,'C','','','N','NU2_FILIAL+NU2_COD','C','C',76} )
aAdd( aSX2, {'NU3',cPath,'NU3'+cEmpr,'Atuacao Advogado Credenciado','Actuacion Abogado Autorizado','Operation Registered Lawyer',0,'C','','','N','NU3_FILIAL+NU3_CCREDE+NU3_LOJA+NU3_CCOMAR','C','C',76} )
aAdd( aSX2, {'NU4',cPath,'NU4'+cEmpr,'Contas a Pagar Credenciado','Cuentas por Pagar Autorizado','Accredited P. Accounts Payable',0,'C','','','N','NU4_FILIAL+NU4_COD','C','C',76} )
aAdd( aSX2, {'NU5',cPath,'NU5'+cEmpr,'Sugestao de Contrato','Sugerencia de Contrato','Contract Suggestion',0,'C','','','N','NU5_FILIAL+NU5_CFORNE+NU5_LFORNE+NU5_CTCONT','C','C',76} )
aAdd( aSX2, {'NU6',cPath,'NU6'+cEmpr,'Contas a Pagar desdobramento','Cuentas a Pagar desdoblamiento','Breakdown Accounts Payable',0,'C','','','N','NU6_FILIAL+NU6_CNOTA+NU6_COD','C','C',76} )
aAdd( aSX2, {'NU7',cPath,'NU7'+cEmpr,'Centro de Custo','Centro de Costo','Cost Center',0,'C','','','S','','C','C',76} )
aAdd( aSX2, {'NU8',cPath,'NU8'+cEmpr,'Relação Função X Cliente','Relacion Funcion vs Cliente','Function x Client Relation',0,'C','','','N','NU8_FILIAL+NU8_CFUNC+NU8_CCLIEN+NU8_CLOJA','C','C',76} )
aAdd( aSX2, {'NU9',cPath,'NU9'+cEmpr,'PARTICIPAÇÃO DO CLIENTE','PARTICIPACION DEL CLIENTE','CUSTOMER PARTICIPATION',0,'C','','','N','NU9_FILIAL+NU9_CCLIEN+NU9_CLOJA+NU9_CPART+NU9_CTIPO','E','E',77} )
aAdd( aSX2, {'NUA',cPath,'NUA'+cEmpr,'Tipo de relatórios do cliente','Tipo de informes del cliente','Client Report Type',0,'C','','','N','NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL','E','E',77} )
aAdd( aSX2, {'NUB',cPath,'NUB'+cEmpr,'Atividades Não Cob Por Cliente','Actividades No Cob Por Client','Actv.not coll.Customer',0,'C','','','N','NUB_FILIAL+NUB_CCLIEN+NUB_CLOJA+NUB_CTPATI','E','E',77} )
aAdd( aSX2, {'NUC',cPath,'NUC'+cEmpr,'Despesas Não Cob Por Cliente','Gastos No Cob Por Cliente','Costs not coll.Customer',0,'C','','','N','NUC_FILIAL+NUC_CCLIEN+NUC_CLOJA+NUC_CTPDES','E','E',77} )
aAdd( aSX2, {'NUD',cPath,'NUD'+cEmpr,'Hist. Participacao de Cliente','Hist. Participacion de Cliente','Customer Participation History',0,'C','','','N','NUD_FILIAL+NUD_CCLIEN+NUD_CLOJA+NUD_CPART+NUD_CTPORI+NUD_AMINI+NUD_AMFIM','C','C',77} )
aAdd( aSX2, {'NUE',cPath,'NUE'+cEmpr,'LANCAMENTO DE TIME-SHEET','REGISTRO DE TIME-SHEET','TIME-SHEET ENTRY',0,'C','','','N','NUE_FILIAL+NUE_COD','C','C',77} )
aAdd( aSX2, {'NUF',cPath,'NUF'+cEmpr,'WO','WO','WO',0,'C','','','N','NUF_FILIAL+NUF_COD','C','C',76} )
aAdd( aSX2, {'NUG',cPath,'NUG'+cEmpr,'WO Casos','WO Casos','Cases WO',0,'C','','','N','NUG_FILIAL+NUG_COD','C','C',76} )
aAdd( aSX2, {'NUH',cPath,'NUH'+cEmpr,'Clientes','Clientes','Customers',0,'C','','','N','NUH_FILIAL+NUH_COD+NUH_LOJA','E','E',77} )
aAdd( aSX2, {'NUI',cPath,'NUI'+cEmpr,'Parcela de Êxito','Cuota de Exito','Success Installment',0,'C','','','N','NUI_FILIAL+NUI_CCLIEN+NUI_CLOJA+NUI_COD','C','C',77} )
aAdd( aSX2, {'NUJ',cPath,'NUJ'+cEmpr,'Condicao de Exito - Condicao','Condicion de Exito - Condicion','Success Condition - Condition',0,'C','','','N','NUJ_FILIAL+NUJ_COD+NUJ_CCLIEN+NUJ_CLOJA+NUJ_NUMCAS','C','C',77} )
aAdd( aSX2, {'NUK',cPath,'NUK'+cEmpr,'Participacao No Assunto','Participacion en el Asunto','Participation in the subject',0,'C','','','N','NUK_FILIAL+NUK_CCLIEN+NUK_CLOJA+NUK_NUMCAS+NUK_CPART+NUK_CTIPO','C','C',77} )
aAdd( aSX2, {'NUL',cPath,'NUL'+cEmpr,'Tipo documento Jurídico','Tipo documento Juridico','Legal Document Type',0,'C','','','N','NUL_FILIAL+NUL_COD','C','C',76} )
aAdd( aSX2, {'NUM',cPath,'NUM'+cEmpr,'Documentos Juridicos','Documentos Juridicos','Legal Documents',0,'C','','','N','NUM_FILIAL+NUM_COD+NUM_DOC','C','C',76} )
aAdd( aSX2, {'NUN',cPath,'NUN'+cEmpr,'PEDIDO DOCUMENTOS RH','PEDIDO DOCUMENTOS RH','HR DOCUMENT ORDER',0,'C','','','N','NUN_FILIAL+NUN_CAJURI+NUN_COD','C','C',76} )
aAdd( aSX2, {'NUO',cPath,'NUO'+cEmpr,'Tipo de Prestacao de Contas','Tipo de Prestacion de Cuentas','Type of Rendering of Accounts',0,'C','','','N','NUO_FILIAL+NUO_COD','C','C',77} )
aAdd( aSX2, {'NUP',cPath,'NUP'+cEmpr,'Relacao Pedido Rh X docs','Relacion Pedido Rh vs docs','HR Order x Doc Relation',0,'C','','','N','NUP_FILIAL+NUP_CPEDRH+NUP_COD+NUP_CTPDOC','C','C',76} )
aAdd( aSX2, {'NUQ',cPath,'NUQ'+cEmpr,'Instancias do Processo','Intancias del Proceso','Process Instances',0,'C','','','N','NUQ_FILIAL+NUQ_CAJURI+NUQ_COD','C','C',76} )
aAdd( aSX2, {'NUR',cPath,'NUR'+cEmpr,'Dados do Participante','Dados do Participante','Data of Participant',0,'C','','','N','NUR_FILIAL+NUR_CPART','C','C',77} )
aAdd( aSX2, {'NUS',cPath,'NUS'+cEmpr,'Histórico dos Participantes','Historial de los Participantes','Employee History',0,'C','','','N','NUS_FILIAL+NUS_CPART+NUS_AMINI+NUS_AMFIM','C','C',77} )
aAdd( aSX2, {'NUT',cPath,'NUT'+cEmpr,'Relac. Contrato X Casos','Relac. Contrato vs. Casos','Contract x Cases Relat.',0,'C','','','N','NUT_FILIAL+NUT_CCONTR+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO','C','C',77} )
aAdd( aSX2, {'NUU',cPath,'NUU'+cEmpr,'HISTÓRICO DO CASO','HISTORIAL DEL CASO','CASE HISTORY',0,'C','','','N','NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO+NUU_AMINI+NUU_AMFIM','C','C',77} )
aAdd( aSX2, {'NUV',cPath,'NUV'+cEmpr,'Justificativa Alteração','Justificativa Modificacion','Change Reason',0,'C','','','N','NUV_FILIAL+NUV_COD','C','C',76} )
aAdd( aSX2, {'NUW',cPath,'NUW'+cEmpr,'Hist. Exc Da Tab Honor - Cat','Hist. Exc De Tab Honor - Cat','Fee Table Book-Keep. Hist.-Cat',0,'C','','','N','NUW_FILIAL+NUW_CCLIEN+NUW_CLOJA+NUW_CCASO+NUW_CCAT+NUW_COD+NUW_AMINI','C','C',77} )
aAdd( aSX2, {'NUX',cPath,'NUX'+cEmpr,'Agrupamento Campos','Agrupacion Campos','Field Grouping',0,'C','','','N','NUX_FILIAL+NUX_TABELA+NUX_FUNCAO+NUX_CODGRP','C','C',77} )
aAdd( aSX2, {'NUY',cPath,'NUY'+cEmpr,'Campos dos Agrupamentos','Campos de las Agrupaciones','Grouping Fields',0,'C','','','N','NUY_FILIAL+NUY_TABELA+NUY_FUNCAO+NUY_CODGRP+NUY_CAMPO','C','C',77} )
aAdd( aSX2, {'NUZ',cPath,'NUZ'+cEmpr,'Tipo Assunto Jurídico / Campos','Tipo Asunto Juridico / Campos','Type Legal Subj/Fields',0,'C','','','N','NUZ_FILIAL+NUZ_CAMPO+NUZ_CTAJUR','C','C',76} )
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


aAdd( aSX3, {{'NU0',.T.},{'01',.T.},{'NU0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU0',.T.},{'02',.T.},{'NU0_CCARGO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Cargo',.T.},{'Cod. Cargo',.T.},{'Position Cd.',.T.},{'Código do Cargo',.T.},{'Codigo del Cargo',.T.},{'Position Code',.T.},{'',.T.},{"ExistCpo('NRP',M->NU0_CCARGO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU0',.T.},{'03',.T.},{'NU0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Customer Cd.',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NU0_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU0',.T.},{'04',.T.},{'NU0_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Loja',.T.},{'Cod. Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{"ExistCpo('SA1', FWFldGet('NU0_CCLIEN') +FWFldGet('NU0_CLOJA'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU0',.T.},{'05',.T.},{'NU0_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Descrição do Cliente',.T.},{'Descripcion del Cliente',.T.},{'Customer Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NU0->NU0_CCLIEN+NU0->NU0_CLOJA,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('SA1',1,XFILIAL('SA1')+NU0->NU0_CCLIEN+NU0->NU0_CLOJA,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'01',.T.},{'NU1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'02',.T.},{'NU1_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"JA041CHAV('NU1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NU1','NU1_COD',1)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'03',.T.},{'NU1_CTAB',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Tab Serviços',.T.},{'Tab Servicio',.T.},{'Service Tb.',.T.},{'Tabela de Serviços',.T.},{'Tabla de Servicios',.T.},{'Service Table',.T.},{'',.T.},{"JA041CHAV('NU1').AND.ExistCpo('NRF','NU1_CTAB',1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'04',.T.},{'NU1_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês Ini',.T.},{'Ano-mes Ini',.T.},{'St. Year-mon',.T.},{'Ano-mês inicial',.T.},{'Ano-mes inicial',.T.},{'Start Year-month',.T.},{'@R 9999-99',.T.},{"JA041VALID('NU1_AMINI')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'05',.T.},{'NU1_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês fim',.T.},{'Ano-mes fin',.T.},{'End Year-mon',.T.},{'Ano-mês final',.T.},{'Ano-mes final',.T.},{'End Year-month',.T.},{'@R 9999-99',.T.},{"JA041VALID('NU1_AMFIM')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'06',.T.},{'NU1_DTAB',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tabela',.T.},{'Desc Tabla',.T.},{'Table Desc',.T.},{'Descrição tab serviços',.T.},{'Descripcion tab servicios',.T.},{'Service Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'07',.T.},{'NU1_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Curr. Code',.T.},{'Moeda da tab de serviços',.T.},{'Moneda de la tab servicio',.T.},{'Service Table Currency',.T.},{'',.T.},{"ExistCpo('CTO',M->NU1_CMOEDA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'08',.T.},{'NU1_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Desc moeda',.T.},{'Desc moneda',.T.},{'Curr. Desc.',.T.},{'Desc moeda tab serviços',.T.},{'Desc moneda tab servicios',.T.},{'Service Tb. Currency Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NU1->NU1_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NU1->NU1_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'09',.T.},{'NU1_CTIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tipo',.T.},{'Cod tipo',.T.},{'Type Code',.T.},{'Cód tipo tab serviços',.T.},{'Cod tipo tab servicios',.T.},{'Service Tb. Type Code',.T.},{'',.T.},{"ExistCpo('NRK',M->NU1_CTIPO,1).AND.JA041TPSRV('NU1_CTIPO')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRK',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU1',.T.},{'10',.T.},{'NU1_DTIPO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc tabela',.T.},{'Desc tabla',.T.},{'Table Desc.',.T.},{'Descrição tab serviços',.T.},{'Descripcion tab servicios',.T.},{'Service Table Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRK' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRK' + DUPLAS  + ')+NU1->NU1_CTIPO,' + DUPLAS  + 'NRK_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRK",1,xFilial("NRK")+NU1->NU1_CTIPO,"NRK_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'01',.T.},{'NU2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'02',.T.},{'NU2_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Esc Credenciado',.T.},{'Codigo Ofi Autorizada',.T.},{'Accredited Firm Code',.T.},{'',.T.},{"EXITCHAV('NU2')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NU2","NU2_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'03',.T.},{'NU2_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Esc Credenciado',.T.},{'Descripcion Ofi Autorizad',.T.},{'Accredited Firm Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'04',.T.},{'NU2_CESCRI',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Esc',.T.},{'Cod Ofic',.T.},{'Firm Code',.T.},{'Codigo Escritorio',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NU2_CESCRI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NS7',1,XFILIAL('NS7')+M->NU2_CESCRI,'NU7_NOME'),'')",.T.},{'NS7',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NU2->NU2_CESCRI,'NU2_DESCRI')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'05',.T.},{'NU2_DESCRI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Esc',.T.},{'Desc Ofic',.T.},{'Firm Desc',.T.},{'Descricao Escritorio',.T.},{'Descripcion Oficina',.T.},{'Firm Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NS7',1,XFILIAL('NS7')+NU2->NU2_CESCRI,'NS7_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NU2->NU2_CESCRI,'NS7_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'06',.T.},{'NU2_CTIPOE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod TipoEsc',.T.},{'Cod Tipo Ofi',.T.},{'Firm Tp Code',.T.},{'Codigo Tipo Escritorio',.T.},{'Codigo Tipo Oficina',.T.},{'Firm Type Code',.T.},{'',.T.},{"ExistCpo('NQV',M->NU2_CTIPOE,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQV',1,XFILIAL('NQV')+M->NU2_CTIPOE,'NQV_DESCRI'),'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQV',1,XFILIAL('NQV')+NU2->NU2_CTIPOE,'NU2_DTIPOE')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'07',.T.},{'NU2_DTIPOE',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc TipoEsc',.T.},{'Desc TipoOfi',.T.},{'Firm Tp Desc',.T.},{'Descricao Tipo Escritorio',.T.},{'Descripcion Tipo Oficina',.T.},{'Firm Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQV',1,XFILIAL('NQV')+NU2->NU2_CTIPOE,'NQV_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NQV',1,XFILIAL('NQV')+NU2->NU2_CTIPOE,'NQV_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'08',.T.},{'NU2_TIPOPE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pessoa',.T.},{'Tipo Persona',.T.},{'Person Type',.T.},{'Tipo de Pessoa',.T.},{'Tipo de persona',.T.},{'Person Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fisica;2=Juridica',.T.},{'1=Fisica;2=Juridica',.T.},{'1=Individual;2=Legal Entity',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'09',.T.},{'NU2_CNPJ',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cpf/Cnpj',.T.},{'RPF/RNPJ',.T.},{'CPF/CNPJ',.T.},{'Cpf / Cnpj',.T.},{'RPF/RNPJ',.T.},{'CPF/CNPJ',.T.},{'',.T.},{'CGC(M->NU2_CNPJ)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'JURM1(M->NU2_TIPOPE)',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'10',.T.},{'NU2_UF',.T.},{'C',.T.},{2,.T.},{0,.T.},{'UF',.T.},{'EST/MUN',.T.},{'State',.T.},{'Uf Esc Credenciado',.T.},{'Est/Mun Ofi Autorizada',.T.},{'Accredited Firm State',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'11',.T.},{'NU2_CONTAT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Contato',.T.},{'Contacto',.T.},{'Contact',.T.},{'Contato Esc Credenciado',.T.},{'Contacto Ofi Autorizada',.T.},{'Accredited Firm Contact',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'12',.T.},{'NU2_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Advg Resp',.T.},{'Abog. Resp',.T.},{'Resp Lawyer',.T.},{'Codigo do Advogado Resp',.T.},{'Codigo de Abogad Resp',.T.},{'Resp. Lawyer Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NU2_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'13',.T.},{'NU2_DPART',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Advg',.T.},{'Desc Abog',.T.},{'Lawyer Desc',.T.},{'Nome do Advogado Resp',.T.},{'Nombre Abogado Resp',.T.},{'Resp. Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NU2->NU2_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NU2->NU2_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'14',.T.},{'NU2_ENDER1',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Endereco',.T.},{'Direccion',.T.},{'Address',.T.},{'Endereco Esc Credenciado',.T.},{'Direccion Ofi Autorizada',.T.},{'Accredited Firm Address',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'15',.T.},{'NU2_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Email',.T.},{'Email',.T.},{'E-mail',.T.},{'Email do Esc Credenciado',.T.},{'Email da Ofi Autorizada',.T.},{'Accredited Firm E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'16',.T.},{'NU2_TELEFO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No',.T.},{'Telefone Esc Credenciado',.T.},{'Telefono Ofi Autorizada',.T.},{'Accredited Firm Phone No',.T.},{'@R 9999-9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'17',.T.},{'NU2_FAX1',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Fax',.T.},{'Fax',.T.},{'Fax No',.T.},{'Fax Esc Credenciado',.T.},{'Fax Ofi Autorizada',.T.},{'Accredited Firm Fax No',.T.},{'@R 9999-9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'18',.T.},{'NU2_AGECIA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Agencia',.T.},{'Agencia',.T.},{'Branch',.T.},{'Agencia',.T.},{'Agencia',.T.},{'Branch',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'19',.T.},{'NU2_CFORNE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Fornec',.T.},{'Cod Provee',.T.},{'Sup. Code',.T.},{'Codigo Fornecedor',.T.},{'Codigo Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NU2_CFORNE,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'20',.T.},{'NU2_DFORNE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Fornec',.T.},{'Desc Prov',.T.},{'Sup. Desc',.T.},{'Descricao Fornecedor',.T.},{'Descripcion Proveedor',.T.},{'Supplier Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+NU2->NU2_CFORNE,'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NU2->NU2_CFORNE,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'21',.T.},{'NU2_BANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Banco',.T.},{'Banco',.T.},{'Bank',.T.},{'Banco',.T.},{'Banco',.T.},{'Bank',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'22',.T.},{'NU2_CONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Conta',.T.},{'Cuenta',.T.},{'Account',.T.},{'Conta',.T.},{'Cuenta',.T.},{'Account',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'23',.T.},{'NU2_CPF_CN',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Cpf/CnpjC',.T.},{'RPF/RNPJ',.T.},{'Acc CPF/CNPJ',.T.},{'Cpf / Cnpj Conta',.T.},{'RPF/RNPJ Cuenta',.T.},{'Account CPF/CNPJ',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'24',.T.},{'NU2_NUMERO',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Numero Banco',.T.},{'Numero Banco',.T.},{'Bank Number',.T.},{'Numero do Banco',.T.},{'Numero del Banco',.T.},{'Bank Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU2',.T.},{'25',.T.},{'NU2_TITULA',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Titular',.T.},{'Titular',.T.},{'Holder',.T.},{'Titular Conta',.T.},{'Titular Cuenta',.T.},{'Account Holder',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU3',.T.},{'01',.T.},{'NU3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU3',.T.},{'02',.T.},{'NU3_CCREDE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Esc Cred',.T.},{'Cod Ofic Aut',.T.},{'Accr Firm Cd',.T.},{'Codigo Esc Credenciado',.T.},{'Codigo Ofic Autorizado',.T.},{'Accredited Firm Code',.T.},{'@!',.T.},{"vazio() .or. ExistCpo('SA2',M->NU3_CCREDE+RTRIM(M->NU3_LOJA),,,,!EMPTY(M->NU3_LOJA))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU3',.T.},{'03',.T.},{'NU3_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja Correpondente',.T.},{'Tienda Correspondiente',.T.},{'Correspondent Store',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NU3_CCREDE+M->NU3_LOJA)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU3',.T.},{'04',.T.},{'NU3_CCOMAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Comarca',.T.},{'Cod. Jurisdi',.T.},{'Jud.Dis.Code',.T.},{'Codigo Comarca',.T.},{'Codigo Jurisdiccion',.T.},{'Judicial District Code',.T.},{'',.T.},{"ExistCpo('NQ6',M->NU3_CCOMAR,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ6',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU3',.T.},{'05',.T.},{'NU3_DCOMAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Comarca',.T.},{'Desc Jurisdi',.T.},{'Jud.Dis.Desc',.T.},{'Descricao Comarca',.T.},{'Descripcion Jurisdiccion',.T.},{'Judicial District Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQ6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQ6' + DUPLAS  + ')+NU3->NU3_CCOMAR,' + DUPLAS  + 'NQ6_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ6",1,xFilial("NQ6")+NU3->NU3_CCOMAR,"NQ6_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'01',.T.},{'NU4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'02',.T.},{'NU4_CFORNE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Forne',.T.},{'Cod Prov',.T.},{'Supplier Cd',.T.},{'Codigo Fornecedor',.T.},{'Codigo Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NU4_CFORNE,1).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA132'), SA2->A2_COD,'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'03',.T.},{'NU4_LFORNE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Forne',.T.},{'Tda Prov.',.T.},{'Sup. Store',.T.},{'Cod Loja Fornecedor',.T.},{'Cod Tienda Proveedor',.T.},{'Supplier Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack('JURA132'), SA2->A2_LOJA,'')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'04',.T.},{'NU4_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Notas',.T.},{'Cod Notas',.T.},{'Invoice Cd',.T.},{'Codigo Notas Forncedor',.T.},{'Codigo Notas Proveedor',.T.},{'Supplier Invoice Code',.T.},{'',.T.},{"ExistChav('NU4',M->NU4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NU4","NU4_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'05',.T.},{'NU4_NUMNOT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Numero Nota',.T.},{'Numero Fact',.T.},{'Invoice No',.T.},{'Numero Da Nota Fiscal',.T.},{'Numero De Factura',.T.},{'Invoice Number',.T.},{'',.T.},{'JA132TamNota(M->NU4_NUMNOT)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'06',.T.},{'NU4_PARCEL',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Nº Parcela',.T.},{'Nº Cuota',.T.},{'Inst. Number',.T.},{'Numero da Parcela',.T.},{'Numero de Cuota',.T.},{'Installment Number',.T.},{'@ 99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'07',.T.},{'NU4_DATAEM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Emissao',.T.},{'Fecha Emisio',.T.},{'Issue Date',.T.},{'Data Emissao Nota',.T.},{'Fecha Emision Factura',.T.},{'Invoice Issue Date',.T.},{'',.T.},{"JA132VldDt(Fwfldget('NU4_DATAEM')) .Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'08',.T.},{'NU4_DATAVE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Vencimento',.T.},{'Vencimiento',.T.},{'Due Date',.T.},{'Data Vencimento',.T.},{'Fecha Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'VAZIO().OR.J132VDts()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'09',.T.},{'NU4_DATARF',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Referen.',.T.},{'Fc Referen.',.T.},{'Refer Date',.T.},{'Dt Referencia',.T.},{'Fc Referencia',.T.},{'Reference Date',.T.},{'',.T.},{"JA132VldDt(Fwfldget('NU4_DATARF')) .Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'10',.T.},{'NU4_CMOEHO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moe Hono',.T.},{'Cod MonHono',.T.},{'Fee Cur Cd',.T.},{'Codigo Moeda Honorarios',.T.},{'Codigo Moneda Honorarios',.T.},{'Fee Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',FWFLDGET('NU4_CMOEHO'),1).AND.(JAVLDCAMPO('NU4DETAIL', 'NU4_CMOEHO','CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'11',.T.},{'NU4_DMOEHO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moe Hon',.T.},{'Simb MonHon',.T.},{'Fee Cur Sym',.T.},{'Simbolo Moeda Honorarios',.T.},{'Simbolo Moneda Honorarios',.T.},{'Fee Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NU4->NU4_CMOEHO,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NU4->NU4_CMOEHO,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'12',.T.},{'NU4_VLRHON',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Hon',.T.},{'Valor Hon',.T.},{'Fee Value',.T.},{'Valor Honorario',.T.},{'Valor Honorario',.T.},{'Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA132WHEN("NU4_VLRHON")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'13',.T.},{'NU4_CMOEDE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moe Des',.T.},{'Cod Mon Des',.T.},{'Exp Cur Cd',.T.},{'Codigo Moeda Despesa',.T.},{'Codigo Moneda Gasto',.T.},{'Expense Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',FWFLDGET('NU4_CMOEDE'),1).AND.(JAVLDCAMPO('NU4DETAIL', 'NU4_CMOEDE', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'14',.T.},{'NU4_DMOEDE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moe Des',.T.},{'Simb Mon Des',.T.},{'Exp Cur Sym',.T.},{'Simbolo Moeda Despesa',.T.},{'Simbolo Moneda Gasto',.T.},{'Expense Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('CTO',1,xFilial('CTO')+NU4->NU4_CMOEDE,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NU4->NU4_CMOEDE,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'15',.T.},{'NU4_VLRDES',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor Despesa',.T.},{'Valor Gasto',.T.},{'Expense Value',.T.},{'@e 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA132WHEN("NU4_VLRDES")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'16',.T.},{'NU4_VLRNOT',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Valor Nota',.T.},{'Valor Fact',.T.},{'Invoice Vl',.T.},{'Valor da Nota Fiscal',.T.},{'Valor de Factura',.T.},{'Invoice Value',.T.},{'@E 999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA132WHEN("NU4_VLRNOT")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'17',.T.},{'NU4_STSJUR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Status Pagam',.T.},{'Estatus Pago',.T.},{'Paym. Status',.T.},{'Status do Pagamento',.T.},{'Estatus del Pago',.T.},{'Payment Status',.T.},{'@!',.T.},{'Pertence("12345")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Incompleto;2=Pendente Aprovacao;3=Aprovado;4=Cancelado;5=Pago',.T.},{'1=Incompleto;2=Pendiente Aprobacion;3=Aprobado;4=Anulado;5=Pago',.T.},{'1=Outstanding;2=Pending Approval;3=Approved;4=Canceled;5=Paid',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'18',.T.},{'NU4_NOTDES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Nota Desdob?',.T.},{'¿Nota Desd?',.T.},{'Breakd. Inv?',.T.},{'Nota desdobrada?',.T.},{'¿Nota desdoblada?',.T.},{'Breakdown Invoice?',.T.},{'@!',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'19',.T.},{'NU4_CUSERA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usuário Alt',.T.},{'Usuario Alt',.T.},{'User Chg',.T.},{'Usuário de Alteração',.T.},{'Usuario de Alteracion',.T.},{'User of Change',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'20',.T.},{'NU4_DATAUL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alteração',.T.},{'Fc. Modific.',.T.},{'Change Dt',.T.},{'Data de Alteração da Obs',.T.},{'Fecha de Modif. de la Obs',.T.},{'Note Change Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'21',.T.},{'NU4_DUSERA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Usu Alt',.T.},{'Des Usu Mod.',.T.},{'Ch User Des',.T.},{'Desc usuário de alteração',.T.},{'Desc usuario de modific.',.T.},{'Change user description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'22',.T.},{'NU4_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observac.',.T.},{'Notes',.T.},{'Observações da nota',.T.},{'Observaciones de la fact.',.T.},{'Invoice notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU4',.T.},{'23',.T.},{'NU4__USUAP',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usu. Apr.',.T.},{'Usu. Apr.',.T.},{'Appr. User',.T.},{'Usuário Aprovação',.T.},{'Usuario Aprobacion',.T.},{'Approval User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'N',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'01',.T.},{'NU5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'02',.T.},{'NU5_CFORNE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Fornec',.T.},{'Cod Proveed',.T.},{'Supplier Cd',.T.},{'Codigo Fornecedor',.T.},{'Codigo Proveedor',.T.},{'Supplier Code',.T.},{'@!',.T.},{"ExistCpo('SA2',M->NU5_CFORNE,1).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'03',.T.},{'NU5_LFORNE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Fornce',.T.},{'Tienda Prove',.T.},{'Sup. Store',.T.},{'Loja do Fornecedor',.T.},{'Tienda de Proveedor',.T.},{'Supplier Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'04',.T.},{'NU5_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Sugestao',.T.},{'Codigo Sugerencia',.T.},{'Suggestion Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NU5','NU5_COD')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'05',.T.},{'NU5_CTCONT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Tipo Con',.T.},{'Cod Tipo Con',.T.},{'Co Tp Cd',.T.},{'Codigo Tipo Contrato',.T.},{'Codigo Tipo Contrato',.T.},{'Contract Type Code',.T.},{'',.T.},{"ExistCpo('NSQ',M->NU5_CTCONT,1).Or. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSQ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'06',.T.},{'NU5_DTCONT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tipo Co',.T.},{'Desc Tipo Co',.T.},{'Co Tp Desc',.T.},{'Descricao Tipo Contrato',.T.},{'Descripcion Tipo Contrato',.T.},{'Contract Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSQ',1,xFilial('NSQ')+NU5->NU5_CTCONT,'NSQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSQ',1,xFilial('NSQ')+NU5->NU5_CTCONT,'NSQ_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'07',.T.},{'NU5_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Cur. Code',.T.},{'Codigo da Moeda',.T.},{'Codigo de Moneda',.T.},{'Currency Code',.T.},{'',.T.},{"ExistCpo('CTO',FWFLDGET('NU5_CMOEDA'),1).AND.(JAVLDCAMPO('NU5DETAIL', 'NU5_CMOEDA', 'CTO', 'CTO_BLOQ', '2' )).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'08',.T.},{'NU5_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Cur. Desc.',.T.},{'Descricao Moeda',.T.},{'Descripcion Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NU5->NU5_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NU5->NU5_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'09',.T.},{'NU5_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'10',.T.},{'NU5_DETALH',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Detalhe Cont',.T.},{'Detalle Cont',.T.},{'Cont. Detail',.T.},{'Detalhamento do Contrato',.T.},{'Detalle de Contrato',.T.},{'Contract Detail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'11',.T.},{'NU5_DTREAJ',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Reajust',.T.},{'Fecha Reajte',.T.},{'Adjust. Dt.',.T.},{'Data Reajust',.T.},{'Fecha Reajuste',.T.},{'Adjustment Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU5',.T.},{'12',.T.},{'NU5_VALANT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Anterior',.T.},{'Val Anterior',.T.},{'Previous Vl',.T.},{'Vl Anterior',.T.},{'Val Anterior',.T.},{'Previous Vl',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'01',.T.},{'NU6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'02',.T.},{'NU6_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Desdobra',.T.},{'Cod Desdobla',.T.},{'Breakd. Code',.T.},{'Codigo Desdobramento',.T.},{'Codigo Desdoblamiento',.T.},{'Breakdown Code',.T.},{'',.T.},{"ExistChav('NU6',M->NU6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'03',.T.},{'NU6_CNOTA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Nota',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Código Nota',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'04',.T.},{'NU6_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desdob',.T.},{'Valor Desdob',.T.},{'Breakd.Vl.',.T.},{'Valor Desdobrado',.T.},{'Valor Desdoblado',.T.},{'Breakdown Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'05',.T.},{'NU6_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod As Jur',.T.},{'L. M. Code',.T.},{'Código Assunto Jurídico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Matter Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'06',.T.},{'NU6_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Pasta',.T.},{'Carpeta',.T.},{'Tab',.T.},{'Pasta',.T.},{'Carpeta',.T.},{'Tab',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_NUMCAS'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_NUMCAS')",.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'07',.T.},{'NU6_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Costumer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_CCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_CCLIEN')",.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'08',.T.},{'NU6_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja',.T.},{'Tienda',.T.},{'Client',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_LCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NSZ',1, xFilial('NSZ')+NU6->NU6_CAJURI, 'NSZ_LCLIEN')",.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'09',.T.},{'NU6_DCLIEN',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Client Name',.T.},{'Nome Cliente',.T.},{'Nombre Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA132NU6(NU6->NU6_CAJURI),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA132NU6(NU6->NU6_CAJURI)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'10',.T.},{'NU6_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Num',.T.},{'Número do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NUQ',2,xFilial('NUQ')+NU6->NU6_CAJURI+'1','NUQ_NUMPRO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NUQ',2,xFilial('NUQ')+NU6->NU6_CAJURI+'1','NUQ_NUMPRO')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'11',.T.},{'NU6_PATIVO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Polo Ativo Principal',.T.},{'Polo Activo Principal',.T.},{'Main Plaintiff',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NT9',3,xFilial('NT9')+NU6->NU6_CAJURI+'1'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NT9',3,xFilial('NT9')+NU6->NU6_CAJURI+'1'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'12',.T.},{'NU6_PPASSI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Polo passivo',.T.},{'Polo pasivo',.T.},{'Defendant',.T.},{'Polo Passivo Principal',.T.},{'Polo Pasivo Principal',.T.},{'Main Defendant',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NT9',3,XFilial('NT9')+NU6->NU6_CAJURI+'2'+'1','NT9_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NT9',3,XFilial('NT9')+NU6->NU6_CAJURI+'2'+'1','NT9_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'13',.T.},{'NU6_CCONTR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contacto',.T.},{'Contract Cod',.T.},{'Código Contrato',.T.},{'Codigo Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'14',.T.},{'NU6_CTCONT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Con',.T.},{'Cod Tipo Con',.T.},{'Con Type Cod',.T.},{'Código Tipo Contrato',.T.},{'Codigo Tipo Contrato',.T.},{'Contract Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'15',.T.},{'NU6_DTCONT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Con',.T.},{'Des Tipo Con',.T.},{'Con Type Des',.T.},{'Descrição Tipo Contrato',.T.},{'Descripcion Tipo Contrato',.T.},{'Contract Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NSQ',1,XFILIAL('NSQ')+NU6->NU6_CTCONT,'NSQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'16',.T.},{'NU6_INIVGN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Início Vigên',.T.},{'Inicio Vigen',.T.},{'Valid. Start',.T.},{'Início vigência contrato',.T.},{'Início vigencia contrato',.T.},{'Contract validity start',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU6',.T.},{'17',.T.},{'NU6_FIMVGN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Fim Vigência',.T.},{'Final Vigenc',.T.},{'Validity End',.T.},{'Fim Vigência Contrato',.T.},{'Final Vigencia Contrato',.T.},{'Contract Validity End',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU7',.T.},{'01',.T.},{'NU7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU7',.T.},{'02',.T.},{'NU7_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Centro Custo',.T.},{'Codigo Centro Costo',.T.},{'Cost Center Code',.T.},{'',.T.},{"ExistChav('NU7',M->NU7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU7',.T.},{'03',.T.},{'NU7_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU8',.T.},{'01',.T.},{'NU8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU8',.T.},{'02',.T.},{'NU8_CFUNC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod. Funcao',.T.},{'Cod. Funcion',.T.},{'Function Cd.',.T.},{'Codigo da Função',.T.},{'Codigo de la Funcion',.T.},{'Function Code',.T.},{'',.T.},{"ExistCpo('NS6',M->NU8_CFUNC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU8',.T.},{'03',.T.},{'NU8_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Cliente',.T.},{'Cod. Cliente',.T.},{'Cust. Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NU8_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU8',.T.},{'04',.T.},{'NU8_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Loja',.T.},{'Cod. Tienda',.T.},{'Store Code',.T.},{'Codigo Da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{"ExistCpo('SA1', FWFldGet('NU8_CCLIEN') +FWFldGet('NU8_CLOJA'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU8',.T.},{'05',.T.},{'NU8_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Descricao do Cliente',.T.},{'Descripcion del Cliente',.T.},{'Customer Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NU8->NU8_CCLIEN+NU8->NU8_CLOJA,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('SA1',1,XFILIAL('SA1')+NU8->NU8_CCLIEN+NU8->NU8_CLOJA,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'01',.T.},{'NU9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'02',.T.},{'NU9_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do participação',.T.},{'Coigo de participacion',.T.},{'Participation code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NU9","NU9_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'03',.T.},{'NU9_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Cust. code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'04',.T.},{'NU9_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Unit code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Unit code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'05',.T.},{'NU9_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcpAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NU9_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NU9_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NU9->NU9_CPART,'RD0_SIGLA'),'')",.T.},{'RD0NU9',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NU9->NU9_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'06',.T.},{'NU9_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód part',.T.},{'Cód part',.T.},{'Part. code',.T.},{'Código do participante',.T.},{'Codigo del participante',.T.},{'Participant code',.T.},{'',.T.},{"JA148CHAV('NU9').AND.ExistCpo('RD0',M->NU9_CPART,1).AND.JURRD0('NU9DETAIL','NU9_CPART',JA148TPORI())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0NU9',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'07',.T.},{'NU9_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome part',.T.},{'Nombre part',.T.},{'Part. name',.T.},{'Nome do participante',.T.},{'Nombre del participante',.T.},{'Participant name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NU9->NU9_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NU9->NU9_CPART)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'08',.T.},{'NU9_CTIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód tipo ori',.T.},{'Cod tipo ori',.T.},{'Orig. tp cd',.T.},{'Código tipo originação',.T.},{'Codigo tipo origen',.T.},{'Origin type code',.T.},{'',.T.},{"JA148CHAV('NU9').AND.ExistCpo('NRI',M->NU9_CTIPO,1).AND.JA148VLDCP('NU9_CTIPO')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRINU9',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'09',.T.},{'NU9_DTIPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc tipo',.T.},{'Desc tipo',.T.},{'Orig desc',.T.},{'Descrição tipo originação',.T.},{'Descrição tipo origen',.T.},{'Origin type description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRI' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRI' + DUPLAS  + ')+NU9->NU9_CTIPO,' + DUPLAS  + 'NRI_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRI",1,xFilial("NRI")+NU9->NU9_CTIPO,"NRI_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'10',.T.},{'NU9_PERC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'% Particip',.T.},{'% Particip',.T.},{'% Partic.',.T.},{'% de Participação',.T.},{'% de Participacion',.T.},{'% of Participation',.T.},{'@E 9,999,999,999,999.99',.T.},{'FwFldGet("NU9_PERC") <=100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'11',.T.},{'NU9_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data inicial',.T.},{'Fch inicial',.T.},{'Initial date',.T.},{'Data inicial',.T.},{'Fecha inicial',.T.},{'Initial date',.T.},{'',.T.},{"JA148VLDCP('NU9_DTINI')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'date()',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NU9',.T.},{'12',.T.},{'NU9_DTFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data fina',.T.},{'Fecha final',.T.},{'Final date',.T.},{'Data fina',.T.},{'Fecha final',.T.},{'Final date',.T.},{'',.T.},{"JA148VLDCP('NU9_DTFIM')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUA',.T.},{'01',.T.},{'NUA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUA',.T.},{'02',.T.},{'NUA_CTPREL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tipo',.T.},{'Cod tipo',.T.},{'Type Code',.T.},{'Cód do tipo de relótorio',.T.},{'Cod del tipo de informe',.T.},{'Report Type Code',.T.},{'',.T.},{"JA148CHAV('NUA').AND.ExistCpo('NRJ',M->NUA_CTPREL,1).AND.JAVLDCAMPO('NUADETAIL','NUA_CTPREL','NRJ','NRJ_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRJ',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUA',.T.},{'03',.T.},{'NUA_DTPREL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tipo',.T.},{'Desc tipo',.T.},{'Type Desc.',.T.},{'Desc do tipo de relatório',.T.},{'Desc del tipo de informe',.T.},{'Report Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NUA->NUA_CTPREL,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRJ",1,xFilial("NRJ")+NUA->NUA_CTPREL,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUA',.T.},{'04',.T.},{'NUA_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Cust. code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUA',.T.},{'05',.T.},{'NUA_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Unit code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Unit code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUB',.T.},{'01',.T.},{'NUB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUB',.T.},{'02',.T.},{'NUB_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cód Cliente',.T.},{'Cust. Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUB',.T.},{'03',.T.},{'NUB_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUB',.T.},{'04',.T.},{'NUB_CTPATI',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tip Ativ',.T.},{'Cod Tip Acti',.T.},{'Activ Tp Cd',.T.},{'Cod tipo atividade',.T.},{'Cod tipo actividad',.T.},{'Activity Type Code',.T.},{'',.T.},{"JA148CHAV('NUB').AND.ExistCpo('NRC',M->NUB_CTPATI,1).AND.JAVLDCAMPO('NUBDETAIL','NUB_CTPATI','NRC','NRC_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRC',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUB',.T.},{'05',.T.},{'NUB_DTPATI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des tip ativ',.T.},{'Des tip acti',.T.},{'Activ Tp Des',.T.},{'Desc tipo atividade',.T.},{'Desc tipo actividad',.T.},{'Activity Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRC' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NUB->NUB_CTPATI,' + DUPLAS  + 'NRC_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRC",1,xFilial("NRJ")+NUB->NUB_CTPATI,"NRC_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUC',.T.},{'01',.T.},{'NUC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUC',.T.},{'02',.T.},{'NUC_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Customer Cd.',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUC',.T.},{'03',.T.},{'NUC_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUC',.T.},{'04',.T.},{'NUC_CTPDES',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tip desp',.T.},{'Cod tip gast',.T.},{'Exp Tp Code',.T.},{'Cód tipo despesa',.T.},{'Cod tipo gasto',.T.},{'Expense Type Code',.T.},{'',.T.},{"JA148CHAV('NUC').AND.ExistCpo('NRH',M->NUC_CTPDES,1).AND.JAVLDCAMPO('NUCDETAIL','NUC_CTPDES','NRH','NRH_ATIVO','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUC',.T.},{'05',.T.},{'NUC_DTPDES',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des tip desp',.T.},{'Des tip gast',.T.},{'Exp Tp Desc',.T.},{'Desc tipo despesa',.T.},{'Desc tipo gasto',.T.},{'Expense Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRH' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NUC->NUC_CTPDES,' + DUPLAS  + 'NRH_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRH",1,xFilial("NRH")+NUC->NUC_CTPDES,"NRH_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'01',.T.},{'NUD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'02',.T.},{'NUD_CPARTI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Participação',.T.},{'Codigo de participacion',.T.},{'Participation Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUD","NUD_CPARTI")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'03',.T.},{'NUD_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano mes inic',.T.},{'Ano mes inic',.T.},{'Ini. Year Mo',.T.},{'Ano mes inicio historico',.T.},{'Ano mes inicio historial',.T.},{'History Initial Year Mont',.T.},{'@R 9999-99',.T.},{"JA148VLDCP('NUD_AMINI')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'04',.T.},{'NUD_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano mês fim',.T.},{'Ano mes fin',.T.},{'Fin. Year Mo',.T.},{'Ano mês fim do histórico',.T.},{'Ano mês fin de historial',.T.},{'History Final Year Month',.T.},{'@R 9999-99',.T.},{"JA148VLDCP('NUD_AMFIM')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'05',.T.},{'NUD_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo de Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{"JA148CHAV('NUD').AND.ExistCpo('SA1',M->NUD_CCLIEN+M->NUD_CLOJA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'06',.T.},{'NUD_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod loja',.T.},{'Store Code',.T.},{'Código da loja do cliente',.T.},{'Codigo de tienda de clien',.T.},{'Clent Store Code',.T.},{'@!',.T.},{"JA148CHAV('NUD').AND.ExistCpo('SA1',M->NUD_CCLIEN+M->NUD_CLOJA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'07',.T.},{'NUD_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NUD_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NUD_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUD->NUD_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NUD->NUD_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'08',.T.},{'NUD_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód part',.T.},{'Cod part',.T.},{'Partic. Code',.T.},{'Código do participante',.T.},{'Codigo de participante',.T.},{'Participant Code',.T.},{'',.T.},{"JA148CHAV('NUD').AND.ExistCpo('RD0',M->NUD_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'09',.T.},{'NUD_DPART',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome part',.T.},{'Nombre part',.T.},{'Partic. Name',.T.},{'Nome participante',.T.},{'Nombre participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NUD->NUD_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NUD->NUD_CPART)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'10',.T.},{'NUD_CTPORI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód tipo ori',.T.},{'Cod tipo ori',.T.},{'Orig Tp Code',.T.},{'Código do tipo originação',.T.},{'Codigo de tipo origen',.T.},{'Origin Type Code',.T.},{'',.T.},{"JA148CHAV('NUD').AND.ExistCpo('NRI',M->NUD_CTPORI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRI',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'11',.T.},{'NUD_DTPORI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des tipo ori',.T.},{'Des tipo ori',.T.},{'Orig Tp Desc',.T.},{'Descrição tipo originação',.T.},{'Descripcion tipo origen',.T.},{'Origin Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRI' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRI' + DUPLAS  + ')+NUD->NUD_CTPORI,' + DUPLAS  + 'NRI_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRI",1,XFILIAL("NRI")+NUD->NUD_CTPORI,"NRI_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'12',.T.},{'NUD_PERC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'% Particip',.T.},{'% Particip',.T.},{'Particip. %',.T.},{'% de Participação',.T.},{'% de Participacion',.T.},{'Participation %',.T.},{'@E 9,999,999,999,999.99',.T.},{'FwFldGet("NUD_PERC") <=100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'13',.T.},{'NUD_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data inicial',.T.},{'Fecha inicia',.T.},{'Start Date',.T.},{'Data inicial',.T.},{'Fecha inicial',.T.},{'Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'14',.T.},{'NUD_DTFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'Data final',.T.},{'Fecha final',.T.},{'End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUD',.T.},{'15',.T.},{'NUD_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Participação',.T.},{'Codigo de la Participac.',.T.},{'Participation Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'01',.T.},{'NUE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'02',.T.},{'NUE_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'Marcar ?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'',.T.},{'J202RTKT("NUE")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NUE_CPREFT"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'03',.T.},{'NUE_COD',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Time-Sheet',.T.},{'Codigo del Time-Sheet',.T.},{'Time-Sheet Code',.T.},{'',.T.},{'ExistChav("NUE",FWFLDGET("NUE_COD"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUE","NUE_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'04',.T.},{'NUE_DATATS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data do Time-Sheet',.T.},{'Fecha del Time-Sheet',.T.},{'Time Sheet Date',.T.},{'',.T.},{'Vazio().OR.(J144VlDTS().And.JurVldPart("NUE_DATATS"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JURA157' ) .And. INCLUI) , dDataJ157, Date() )",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_DATATS')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'05',.T.},{'NUE_SIGLA1',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Lan',.T.},{'Sig Part reg',.T.},{'Ent. Part Ac',.T.},{'Sigla part. lançado',.T.},{'Silga part. registrado',.T.},{'Entered part. Accronym',.T.},{'',.T.},{'JurVldPart("NUE_SIGLA1")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CPART1,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_SIGLA1')",.T.},{"Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'06',.T.},{'NUE_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part Lan',.T.},{'Cod Part Em',.T.},{'Ent Part Cd',.T.},{'Cód participante lançado',.T.},{'Cod participante emitido',.T.},{'Entered participant code',.T.},{'',.T.},{'Vazio().Or.JA144VLCPO("NUE_CPART1")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CPART1')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'07',.T.},{'NUE_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part L',.T.},{'Nomb Part R',.T.},{'En Part Name',.T.},{'Nome participante Lançado',.T.},{'Nombre particp. registrad',.T.},{'Entered participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART1,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'08',.T.},{'NUE_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Rev',.T.},{'Sig Part Rev',.T.},{'Rev Part Acc',.T.},{'Sigla part. Revisado',.T.},{'Sigla part. Revisado',.T.},{'Reviwed Part Accronym',.T.},{'',.T.},{'JurVldPart("NUE_SIGLA2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CPART2,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_SIGLA2')",.T.},{"Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'09',.T.},{'NUE_CPART2',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part Rev',.T.},{'Cod Part Rev',.T.},{'Rev Part Cd',.T.},{'Cód participante revisado',.T.},{'Cod participante revisado',.T.},{'Reviewed participant code',.T.},{'',.T.},{'Vazio().Or.(JA144VLCPO(' + DUPLAS  + 'NUE_CPART2' + DUPLAS  + ').AND.JA202VAL( ' + SIMPLES + 'NUE_CPART2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CPART2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'10',.T.},{'NUE_DPART2',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part R',.T.},{'Nomb Part R',.T.},{'Re Part Name',.T.},{'Nome participante revisad',.T.},{'Nombre participante revis',.T.},{'Reviewed Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NUE->NUE_CPART2,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'11',.T.},{'NUE_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grp Cli',.T.},{'Cod Grp Cli',.T.},{'Cust Grp Cd',.T.},{'Código Grupo de Clientes',.T.},{'Codigo Grupo de Clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CGRPCL')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'12',.T.},{'NUE_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grp Cli',.T.},{'Desc Grp Cli',.T.},{'Cli Grp Desc',.T.},{'Descrição grupo clientes',.T.},{'Descripcion grupo cliente',.T.},{'Customer group descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'ACY' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'ACY' + DUPLAS  + ')+NUE->NUE_CGRPCL,' + DUPLAS  + 'ACY_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY",1,XFILIAL("ACY")+NUE->NUE_CGRPCL,"ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'13',.T.},{'NUE_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do cliente',.T.},{'Codigo de cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'JA144EXECP("NUE_CCLIEN").AND.JA144VLCLI("NUE_CCLIEN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CCLIEN')",.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'14',.T.},{'NUE_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod. Tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'JA144EXECP("NUE_CLOJA").AND.JA144VLCLI("NUE_CLOJA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CLOJA')",.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'15',.T.},{'NUE_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do cliente',.T.},{'Nombre del cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS("NUE_DCLIEN"),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'16',.T.},{'NUE_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'Vazio().Or.(JA144EXECP("NUE_CCASO").and.JA144VLCLI("NUE_CCASO"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NVENUE',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CCASO')",.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'17',.T.},{'NUE_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Titulo Caso',.T.},{'Case title',.T.},{'Título do caso',.T.},{'Titulo del caso',.T.},{'Case title',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS(' + DUPLAS  + 'NUE_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DCASO")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'18',.T.},{'NUE_CATIVI',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Ativi',.T.},{'Cod Activ',.T.},{'Activ Code',.T.},{'Código da atividade',.T.},{'Codigo de actividad',.T.},{'Activity Code',.T.},{'',.T.},{'JA144VLCPO("NUE_CATIVI").And.JURA144V1("CATIVI")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURNRC',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CATIVI')",.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'19',.T.},{'NUE_DATIVI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Ativi',.T.},{'Desc Activ',.T.},{'Activity Des',.T.},{'Descrição da atividade',.T.},{'Descripcion de actividad',.T.},{'Activity description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS(' + DUPLAS  + 'NUE_DATIVI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DATIVI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'20',.T.},{'NUE_UTL',.T.},{'N',.T.},{12,.T.},{8,.T.},{'UT Lançada',.T.},{'UT emitida',.T.},{'Entered UT',.T.},{'UT Lançada',.T.},{'UT Emitida',.T.},{'Entered UT',.T.},{'@E 999.99999999',.T.},{'JURA144V1("UTL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_UTL')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'21',.T.},{'NUE_UTR',.T.},{'N',.T.},{12,.T.},{8,.T.},{'UT Revisada',.T.},{'UT Revisada',.T.},{'Reviewed UT',.T.},{'UT Revisada',.T.},{'UT Revisada',.T.},{'Reviewed UT',.T.},{'@E 999.99999999',.T.},{'JURA144V1("UTR")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_UTR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'22',.T.},{'NUE_HORAL',.T.},{'C',.T.},{5,.T.},{0,.T.},{'HH:MM Lanç',.T.},{'HH:MM reg',.T.},{'Ent HH:MM',.T.},{'Hora-Minuto lançado',.T.},{'Hora-Minuto registrado',.T.},{'Entered Hour-Minute',.T.},{'99:99',.T.},{'JURA144V1("HORAL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"00:00"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_HORAL')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'23',.T.},{'NUE_HORAR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'HH:MM Rev',.T.},{'HH:MM Rev',.T.},{'Rev. HH:MM',.T.},{'Hora-Minuto revisado',.T.},{'Hora-Minuto revisado',.T.},{'Reviewed Hour-Minute',.T.},{'99:99',.T.},{'JURA144V1("HORAR")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"00:00"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_HORAR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'24',.T.},{'NUE_TEMPOL',.T.},{'N',.T.},{12,.T.},{8,.T.},{'Hora F Lanç',.T.},{'Hora F reg',.T.},{'Ent F Hour',.T.},{'Hora fracionada lançada',.T.},{'Hora fraccionada registr.',.T.},{'Entered fractioned hour',.T.},{'@E 999.99999999',.T.},{'JURA144V1("TEMPOL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_TEMPOL')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'25',.T.},{'NUE_TEMPOR',.T.},{'N',.T.},{12,.T.},{8,.T.},{'Hora F Rev',.T.},{'Hora F Rev',.T.},{'Rev. F. Time',.T.},{'Hora fracionada revisada',.T.},{'Hora fraccionada revisada',.T.},{'Reviewed Fractional Time',.T.},{'@E 999.99999999',.T.},{'JURA144V1(' + DUPLAS  + 'TEMPOR' + DUPLAS  + ') .AND. JA202VAL( ' + SIMPLES + 'NUE_TEMPOR' + SIMPLES + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_TEMPOR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'26',.T.},{'NUE_CRETIF',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Retifica',.T.},{'Cod Rectifc',.T.},{'AdjustmentCd',.T.},{'Código da retificação',.T.},{'Codigo de rectificacion',.T.},{'Adjustment Code',.T.},{'',.T.},{'(ExistCpo(' + SIMPLES + 'NSB' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NUE_CRETIF' + DUPLAS  + '),1).OR.Vazio()).And.JA144VLCPO(' + SIMPLES + 'NUE_CRETIF' + SIMPLES + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSB',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CRETIF')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'27',.T.},{'NUE_DRETIF',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des Retifica',.T.},{'Des Rectific',.T.},{'Adjust. Desc',.T.},{'Descrição da retificação',.T.},{'Descripcion de rectificac',.T.},{'Adjustment description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NSB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NSB' + DUPLAS  + ')+NUE->NUE_CRETIF,' + DUPLAS  + 'NSB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NSB",1,xFilial("NSB")+NUE->NUE_CRETIF,"NSB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'28',.T.},{'NUE_CLTAB',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Lanç Tab',.T.},{'Cod. As.Ctrl',.T.},{'Fix Entry Cd',.T.},{'Código lanç tabelado',.T.},{'Codigo asto controlado',.T.},{'Fixed Entry Code',.T.},{'',.T.},{'Vazio().Or.JA144VLT("NUEMASTER","NUE_CLTAB")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NV4NUE',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CLTAB')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'29',.T.},{'NUE_DLTAB',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Des Lanç Tab',.T.},{'Des As Cont',.T.},{'Fix. Entry D',.T.},{'Descrição lanç tabelado',.T.},{'Desc. Asto Controlado',.T.},{'Fixed entry description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,SUBSTR(POSICIONE("NV4",1,XFILIAL("NV4")+NUE->NUE_CLTAB,"NV4->NV4_DESCRI"),1,20),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'SUBSTR(POSICIONE("NV4",1,XFILIAL("NV4")+NUE->NUE_CLTAB,"NV4->NV4_DESCRI"),1,20)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'30',.T.},{'NUE_CFASE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Fase',.T.},{'Cod Fase',.T.},{'Stage Cd',.T.},{'Cód fase doc E-billing',.T.},{'Cod fase doc E-billing',.T.},{'E-billing stage cd',.T.},{'',.T.},{'Vazio().OR.JA144VLDEB("NUE_CFASE")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRYNUE',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CFASE')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'31',.T.},{'NUE_DFASE',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Fase',.T.},{'Desc Fase',.T.},{'Phase Desc.',.T.},{'Desc fase doc E-billing',.T.},{'Desc fase doc E-billing',.T.},{'E-billing Doc Phase Desc.',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS(' + DUPLAS  + 'NUE_DFASE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DFASE")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'32',.T.},{'NUE_CTAREF',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Tarefa',.T.},{'Cod Tarea',.T.},{'Task Code',.T.},{'Cód tarefa doc E-billing',.T.},{'Cod tarea doc E-billing',.T.},{'E-billing doc task code',.T.},{'',.T.},{'Vazio().OR.JA144VLDEB("NUE_CTAREF")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRZNUE',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CTAREF')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'33',.T.},{'NUE_DTAREF',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Tarefa',.T.},{'Desc Tarea',.T.},{'Task Desc.',.T.},{'Desc tarefa doc E-billing',.T.},{'Desc tarea doc E-billing',.T.},{'E-billing Doc Task Desc.',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS(' + DUPLAS  + 'NUE_DTAREF' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DTAREF")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'34',.T.},{'NUE_CTAREB',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cod Ativ Ebi',.T.},{'Cod Activ Eb',.T.},{'EbiActiv Cod',.T.},{'Cód Atividade E-billing',.T.},{'Cod Actividad E-billing',.T.},{'E-billing Activity Code',.T.},{'',.T.},{'Vazio().OR.JA144VLDEB("NUE_CTAREB")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS0NUE',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CTAREB')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'35',.T.},{'NUE_DTAREB',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Ativ Eb',.T.},{'Desc.Act.Eb',.T.},{'Eb Act Descr',.T.},{'Desc atividade E-billing',.T.},{'Desc.actividad E-billing',.T.},{'E-Billing Activity Descr',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA144DESCS(' + DUPLAS  + 'NUE_DTAREB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA144DESCS("NUE_DTAREB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'36',.T.},{'NUE_REVISA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado?',.T.},{'¿Revisado?',.T.},{'Reviewed?',.T.},{'Revisado?',.T.},{'¿Revisado?',.T.},{'Reviewed?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JURA144W('NUE_REVISA')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'37',.T.},{'NUE_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar?',.T.},{'Cobrar',.T.},{'Collect?',.T.},{'Cobrar o lançamento?',.T.},{'Cobrar el asiento',.T.},{'Collect entry?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{"JURA144W('NUE_COBRAR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'38',.T.},{'NUE_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação do Time-Sheet',.T.},{'Situacion del Time-Sheet',.T.},{'Time-Sheet Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Finished',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'39',.T.},{'NUE_DATAIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusão',.T.},{'Fc Inclusion',.T.},{'Inclusion Dt',.T.},{'Data de inclusão',.T.},{'Fecha de Inclusion',.T.},{'Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'40',.T.},{'NUE_HORAIN',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hr Inclusão',.T.},{'Hr Inclusion',.T.},{'Inclusion Tm',.T.},{'Hora de inclusão',.T.},{'Hora de Inclusion',.T.},{'Inclusion Time',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'TIME()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'41',.T.},{'NUE_ALTDT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alteração',.T.},{'Fech.Modifi.',.T.},{'Change Dt',.T.},{'Data da Alteração',.T.},{'Fecha de modificacion',.T.},{'Date of Change',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'42',.T.},{'NUE_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Time-Sheet',.T.},{'Descrip de Time-Sheet',.T.},{'Time-Sheet description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'43',.T.},{'NUE_CUSERA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usuário Alt',.T.},{'Usuario Mod.',.T.},{'User Change',.T.},{'Usuário de Alteração',.T.},{'Usuario de modificacion',.T.},{'User of Change',.T.},{'',.T.},{'Vazio() .Or. ExistCpo("NUE",FWFLDGET("NUE_CUSERA"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURUSUARIO(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'44',.T.},{'NUE_SIGLAA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Part Alt',.T.},{'Sig Part Mod',.T.},{'Accr.Part.Ch',.T.},{'Sigla Part Alteração',.T.},{'Sigla part. modificacion',.T.},{'Accronym Part Change',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CUSERA,'RD0_SIGLA'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CUSERA,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'45',.T.},{'NUE_DUSERA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Usu Alt',.T.},{'Des Usu Mod.',.T.},{'Ch.Us.Desc.',.T.},{'Desc usuário de alteração',.T.},{'Descrip. usuario modific.',.T.},{'Change user description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CUSERA,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NUE->NUE_CUSERA,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'46',.T.},{'NUE_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda TH',.T.},{'Cod Mon TH',.T.},{'FT Curr. Cd.',.T.},{'Código da moeda tab hon',.T.},{'Codigo de moneda tab hon',.T.},{'Fee table currency code',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'CTO' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NUE_CMOEDA' + DUPLAS  + '),1).AND.JAVLDCAMPO(' + SIMPLES + 'NUEMASTER' + SIMPLES + ',' + SIMPLES + 'NUE_CMOEDA' + SIMPLES + ',' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_CMOEDA')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'47',.T.},{'NUE_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Cur. Desc.',.T.},{'Descrição da moeda',.T.},{'Descrip. de moneda',.T.},{'Currency description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NUE->NUE_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NUE->NUE_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'48',.T.},{'NUE_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{"JA202VAL( 'NUE_VALORH' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_VALORH')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'49',.T.},{'NUE_VALOR',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor do TS',.T.},{'Valor de TS',.T.},{'TS Value',.T.},{'Valor do Time-Sheet',.T.},{'Valor del Time-Sheet',.T.},{'Time Sheet Value',.T.},{'@E 9,999,999.99999999',.T.},{'JCalcTempo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_VALOR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'50',.T.},{'NUE_CMOED1',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moed PF',.T.},{'Cod Mon PF',.T.},{'PFInv C. Cd.',.T.},{'Cód. moeda da Pre-Fatura',.T.},{'Cod. moneda Prefactura',.T.},{'Pro Forma Inv Cur Code',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'CTO' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NUE_CMOED1' + DUPLAS  + '),1).AND.JAVLDCAMPO(' + SIMPLES + 'NUEMASTER' + SIMPLES + ',' + SIMPLES + 'NUE_CMOED1' + SIMPLES + ',' + SIMPLES + 'CTO' + SIMPLES + ',' + SIMPLES + 'CTO_BLOQ' + SIMPLES + ',' + SIMPLES + '2' + SIMPLES + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'51',.T.},{'NUE_DMOED1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Simb Moed PF',.T.},{'Simb Moned P',.T.},{'PF Inv Cur S',.T.},{'Simb moeda da Pre-Fatura',.T.},{'Simb moneda da Pre-Factur',.T.},{'Pro Forma Inv. Cur. Symb.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NUE->NUE_CMOED1,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NUE->NUE_CMOED1,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'52',.T.},{'NUE_VALOR1',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Vlr TS Md PF',.T.},{'Vlr TS Md PF',.T.},{'TS V PFI Cur',.T.},{'Valor Ts na moeda da pré',.T.},{'Valor Ts en moneda pre',.T.},{'TS value in currency',.T.},{'@E 9,999,999.99999999',.T.},{'JANUE_VTS ()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JURA144W('NUE_VALOR1')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'53',.T.},{'NUE_VTSANT',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Vl TS Pf Ant',.T.},{'Vl TS Pf Ant',.T.},{'PrevPfTS Amt',.T.},{'Vl TS Md Pf Anterior',.T.},{'Vl TS Md Pf Anterior',.T.},{'Previous Pf Md TS Amount',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'54',.T.},{'NUE_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-Fat',.T.},{'Cod Prefact',.T.},{'PF Inv Cd',.T.},{'Código da Pre-Fatura',.T.},{'Codigo de Prefactura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'55',.T.},{'NUE_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 1',.T.},{'Cotizac 1',.T.},{'Quotation 1',.T.},{'Valor da Cotação 1',.T.},{'Valor de Cotizac 1',.T.},{'Quotation Value 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'56',.T.},{'NUE_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 2',.T.},{'Cotizac 2',.T.},{'Quotation 2',.T.},{'Valor da Cotação 2',.T.},{'Valor de Cotizac 2',.T.},{'Quotation Value 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'57',.T.},{'NUE_TSDIV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'TS Dividido?',.T.},{'¿TS Dividido',.T.},{'Split TS?',.T.},{'Time-Sheet Dividido?',.T.},{'¿ime-Sheet Dividido?',.T.},{'Split Time Sheet?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'58',.T.},{'NUE_CODPAI',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Cód TS Pai',.T.},{'Cod TS Princ',.T.},{'Par TS Code',.T.},{'Código do Time-Sheet Pai',.T.},{'Codigo de Time-Sheet Prin',.T.},{'Parent Time-Sheet Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'59',.T.},{'NUE_ANOMES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês',.T.},{'Ano-mes',.T.},{'Year-month',.T.},{'Ano-mês do lançamento',.T.},{'Ano-mes de asiento',.T.},{'Entry year-month',.T.},{'@R 9999-99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF( (ISINCALLSTACK( 'JURA157' ) .And. INCLUI) , dDataJ157, AnoMes(Date()) )",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'60',.T.},{'NUE_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Select OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Select OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUE',.T.},{'61',.T.},{'NUE_CCATEG',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Categ Code',.T.},{'Código da categoria',.T.},{'Codigo de categoria',.T.},{'Category Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'01',.T.},{'NUF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'02',.T.},{'NUF_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do WO',.T.},{'Codigo de WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'03',.T.},{'NUF_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação do WO',.T.},{'Situacion de WO',.T.},{'Workflow Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Ativo;2=Cancelado',.T.},{'1=Activo;2=Anulado',.T.},{'1=Active;2=Cancelled',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'04',.T.},{'NUF_DTEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Emissão',.T.},{'Fecha Emissã',.T.},{'Issue Date',.T.},{'Data de emissão do WO',.T.},{'Fecha de emision de WO',.T.},{'WO Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'05',.T.},{'NUF_USREMI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr Emissão',.T.},{'Usr Emision',.T.},{'Issue User',.T.},{'Usr Emissão',.T.},{'Usr Emision',.T.},{'Issue User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'06',.T.},{'NUF_CMOTEM',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Mot Emi',.T.},{'Cod Mot Emis',.T.},{'Issue Re Cd',.T.},{'Código Motivo Emissão',.T.},{'Codigo Motivo Emision',.T.},{'Issue Reason Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'07',.T.},{'NUF_DMOTEM',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Mot Emi',.T.},{'Desc Mot Emi',.T.},{'Issue Reason',.T.},{'Descrição Motivo Emissão',.T.},{'Descrip. Motivo Emision',.T.},{'Issue Reason Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,POSICIONE('NXV',1,NUF->NUF_FILIAL+NUF->NUF_CMOTEM,'NXV_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NXV',1,NUF->NUF_FILIAL+NUF->NUF_CMOTEM,'NXV_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'08',.T.},{'NUF_OBSEMI',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Obs Emissão',.T.},{'Obs Emision',.T.},{'Issue Note',.T.},{'Observação de Emissão',.T.},{'Observacion de Emision',.T.},{'Issue Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'09',.T.},{'NUF_DTCAN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Cancela',.T.},{'Fecha Cancel',.T.},{'Cancel Date',.T.},{'Data de Cancelamento',.T.},{'Fecha de Anulacion',.T.},{'Canceling Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'10',.T.},{'NUF_USRCAN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr Cancelam',.T.},{'Usr Anulac.',.T.},{'Canc. user',.T.},{'Usuário de cancelamento',.T.},{'Usuario de anulacion',.T.},{'Canceling user',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'11',.T.},{'NUF_OBSCAN',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Obs Canc',.T.},{'Obs Anul',.T.},{'Cancel. note',.T.},{'Observação de cancelament',.T.},{'Observacion de anulacion',.T.},{'Canceling Observation',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'12',.T.},{'NUF_CMOTCA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Mot Can',.T.},{'Cod Mot Anul',.T.},{'Can Rea Cd',.T.},{'Cod Motivo Cancelamento',.T.},{'Cod Motivo Anulacion',.T.},{'Cancellation Reason Cd',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'13',.T.},{'NUF_DMOTCA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Mot Can',.T.},{'Desc Mot Anu',.T.},{'Can Reason D',.T.},{'Desc. Motivo Cancelamento',.T.},{'Desc. Motivo Anulacion',.T.},{'Cancelation Reason Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('NXV',1,NUF->NUF_FILIAL+NUF->NUF_CMOTCA,'NXV_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'14',.T.},{'NUF_DTLANC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Lanc Cont',.T.},{'Fch. As.Cont',.T.},{'Acc. Ent. Dt',.T.},{'Data do Lanc. Contábil',.T.},{'Fecha asiento contable',.T.},{'Accouting Entry Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'15',.T.},{'NUF_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Office cd',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'16',.T.},{'NUF_CFATU',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fatura',.T.},{'Cod Factura',.T.},{'Inv cd',.T.},{'Código da Fatura',.T.},{'Codigo de Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'17',.T.},{'NUF_DTEMIF',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Emi Fatur',.T.},{'Fc Emi Fact.',.T.},{'Inv Issue Dt',.T.},{'Data Emissão Fatura',.T.},{'Fecha Emision Factura',.T.},{'Invoice Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DTEMI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DTEMI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'18',.T.},{'NUF_DTVENF',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Venc Fatu',.T.},{'Fc Venc Fact',.T.},{'Inv. Due Dt',.T.},{'Data vendimento fatura',.T.},{'Fecha vencimiento factura',.T.},{'Invoice Due date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DTVENF' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DTVENF")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'19',.T.},{'NUF_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Fat',.T.},{'Cod Mond Fac',.T.},{'Inv Cur Cd',.T.},{'Código moeda fatura',.T.},{'Codigo moneda factura',.T.},{'Invoice Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_CMOEDA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_CMOEDA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'20',.T.},{'NUF_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sím Moed Fat',.T.},{'Sim Mond Fac',.T.},{'Sym Inv Cur',.T.},{'Símbolo Moeda Fatura',.T.},{'Simbolo Moneda Factura',.T.},{'Symbol Invoice Currency',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DMOEDA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DMOEDA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'21',.T.},{'NUF_VLFATH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Fat H',.T.},{'Valor Fact H',.T.},{'Fees In Vl',.T.},{'Valor Faturado Honorários',.T.},{'Valor Facturado Honorario',.T.},{'Fees Invoiced Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC("NUF_VLFATH"),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_VLFATH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'22',.T.},{'NUF_VLFATD',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Fat D',.T.},{'Valor Fact D',.T.},{'Exp Inv Valu',.T.},{'Valor Faturado Despesas',.T.},{'Valor Facturado Gastos',.T.},{'Expense Invoiced Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC("NUF_VLFATD"),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_VLFATD")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'23',.T.},{'NUF_VLACRE',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Acréscimo',.T.},{'Vl Aumento',.T.},{'Increase Val',.T.},{'Valor do Acréscimo',.T.},{'Valor del  Aumento',.T.},{'Increase Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_VLACRE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_VLACRE")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'24',.T.},{'NUF_VLDESC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desc',.T.},{'Valor Desc',.T.},{'Disc Value',.T.},{'Valor do Desconto',.T.},{'Valor de Descuento',.T.},{'Discount value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC("NUF_VLDESC"),0)',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_VLDESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'25',.T.},{'NUF_DREFIH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini H',.T.},{'Fc Ref Ini H',.T.},{'H Ini.Ref.Dt',.T.},{'Data Referência Inicial H',.T.},{'Fecha Refer. Inicial H',.T.},{'H Initial Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFIH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFIH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'26',.T.},{'NUF_DREFFH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim H',.T.},{'Fc Ref Fin H',.T.},{'H Fin.Ref.Dt',.T.},{'Data Referênca Final H',.T.},{'Fecha Refer. Final H',.T.},{'H Final Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFFH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFFH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'27',.T.},{'NUF_DREFID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini D',.T.},{'Fc Ref Ini D',.T.},{'D Ini.Ref.Dt',.T.},{'Data Referência Inicial D',.T.},{'Fecha Refer. Inicial D',.T.},{'D Initial Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFID' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFID")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'28',.T.},{'NUF_DREFFD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim D',.T.},{'Fc Ref Fin D',.T.},{'D Fin.R.Dt.',.T.},{'Data Referência Final D',.T.},{'Fecha Refer. Final D',.T.},{'D Final Ref.Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFFD' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFFD")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'29',.T.},{'NUF_DREFIT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini T',.T.},{'Fc Ref Ini C',.T.},{'T St Ref Dt',.T.},{'Dt Ref Ini Tabelados',.T.},{'Fc Ref Ini Controlados',.T.},{'Tabled Start Reference Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFIT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFIT")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'30',.T.},{'NUF_DREFFT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim T',.T.},{'Fc Ref Fin C',.T.},{'T End Ref Dt',.T.},{'Dt Ref Fim Tabelados',.T.},{'Fc Ref Fin Controlados',.T.},{'Tabled End Reference Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUFDESC(' + DUPLAS  + 'NUF_DREFFT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUFDESC("NUF_DREFFT")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUF',.T.},{'31',.T.},{'NUF_PERFAT',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Percentual',.T.},{'Percentaje',.T.},{'Percentage',.T.},{'Percentual valor de Fat',.T.},{'Porcentaje valor de Fact',.T.},{'Inv value percentage',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'01',.T.},{'NUG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'02',.T.},{'NUG_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'03',.T.},{'NUG_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód WO',.T.},{'Cod WO',.T.},{'WO Cd',.T.},{'Código do WO',.T.},{'Codigo de WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'04',.T.},{'NUG_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'05',.T.},{'NUG_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Cd',.T.},{'Código da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'06',.T.},{'NUG_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod Caso',.T.},{'Bill Cd',.T.},{'Código do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'07',.T.},{'NUG_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombr Client',.T.},{'Customer Nm',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUGDESC(' + DUPLAS  + 'NUG_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUGDESC("NUG_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'08',.T.},{'NUG_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Titulo Caso',.T.},{'Case Bill',.T.},{'Título do caso',.T.},{'Tiítulo del caso',.T.},{'Case Bill',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JANUGDESC(' + DUPLAS  + 'NUG_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JANUGDESC("NUG_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'09',.T.},{'NUG_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Cur Cd',.T.},{'Código da moeda do caso',.T.},{'Codigo moneda del caso',.T.},{'Case Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'10',.T.},{'NUG_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símb Moeda',.T.},{'Simb Moneda',.T.},{'Currency Sym',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NUG->NUG_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NUG->NUG_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUG',.T.},{'11',.T.},{'NUG_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Desp Cas',.T.},{'Vlr Gasto Cs',.T.},{'Cs Exp Val',.T.},{'Valor de Despesa no Caso',.T.},{'Valor de Gasto en Caso',.T.},{'Expense Value in Case',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'01',.T.},{'NUH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'02',.T.},{'NUH_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Cód Customer',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Código do Customer',.T.},{'@!',.T.},{'IIF(Empty(M->NUH_CLOJA),.T.,ExistChav(' + DUPLAS  + 'NUH' + DUPLAS  + ',M->NUH_COD+M->NUH_CLOJA,,' + DUPLAS  + 'EXISTCLI' + DUPLAS  + ')).AND.ExistCpo(' + SIMPLES + 'SA1' + SIMPLES + ',M->A1_COD+M->A1_LOJA,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'03',.T.},{'NUH_LOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Unit Code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{'ExistChav(' + DUPLAS  + 'NUH' + DUPLAS  + ',M->NUH_COD+M->NUH_CLOJA,,' + DUPLAS  + 'EXISTCLI' + DUPLAS  + ').AND.ExistCpo(' + SIMPLES + 'SA1' + SIMPLES + ',M->A1_COD+M->A1_LOJA,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'04',.T.},{'NUH_PERFIL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Perfil',.T.},{'Perfil',.T.},{'Profile',.T.},{'Perfil do cliente',.T.},{'Perfil del cliente',.T.},{'Client profile',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Cliente/Pagador;2=Somente pagador',.T.},{'1=Cliente/Pagador;2=Solo pagador',.T.},{'1=Client/Payer;2=Payer only',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'05',.T.},{'NUH_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Revisor',.T.},{'Sig Revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NUH_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NUH_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUH->NUH_CPART,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NUH->NUH_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'06',.T.},{'NUH_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Revisor',.T.},{'Cod Revisor',.T.},{'Reviser Code',.T.},{'Código do revisor',.T.},{'Codigo del revisor',.T.},{'Reviser Code',.T.},{'',.T.},{'(  ExistCpo(' + SIMPLES + 'RD0' + SIMPLES + ',M->NUH_CPART,1) .AND. JURRD0(' + SIMPLES + 'NUHMASTER' + SIMPLES + ',' + SIMPLES + 'NUH_CPART' + SIMPLES + ',' + DUPLAS  + '3' + DUPLAS  + ')  ) .OR. Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0REV',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'07',.T.},{'NUH_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome revisor',.T.},{'Nomb.Revisor',.T.},{'Rev.Name',.T.},{'Nome do revisor',.T.},{'Nombre de Revisor',.T.},{'Reviser Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NUH->NUH_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NUH->NUH_CPART)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'08',.T.},{'NUH_AJNV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cria casos',.T.},{'Crea casos',.T.},{'Create cases',.T.},{'Cria novos casos?',.T.},{'Crea nuevos casos',.T.},{'Create new cases',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'09',.T.},{'NUH_DSPDIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Desp discri',.T.},{'Gast. detall',.T.},{'Detail Exp.',.T.},{'Despesas Discriminadas',.T.},{'Gastos discriminados',.T.},{'Detail Expenses',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'10',.T.},{'NUH_EMFAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Envia e-mail',.T.},{'Envia e-mail',.T.},{'Send e-mail',.T.},{'Envia faturas por e-mail?',.T.},{'Envia facuras por e-mail',.T.},{'Senf invoices by e-mail',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'11',.T.},{'NUH_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód esc orig',.T.},{'Cod ofic ori',.T.},{'Src.Off.Code',.T.},{'Cód escritório originador',.T.},{'Cod oficina originadora',.T.},{'Source Office Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NUH_CESCR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7NUH',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'12',.T.},{'NUH_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des esc orig',.T.},{'Des ofi orig',.T.},{'Src.Off.Des',.T.},{'Des escritorio originador',.T.},{'Descrip. oficina orig.',.T.},{'Souce Office Descr.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NUH->NUH_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NS7','NS7_NOME',  xFilial('NS7')+NUH->NUH_CESCR)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'13',.T.},{'NUH_CESCR2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód esc fatu',.T.},{'Cod ofi fact',.T.},{'Inv.Off.Code',.T.},{'Código escritório faturar',.T.},{'Codigo oficina factur.',.T.},{'Office Code to Invoice',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('NS7',M->NUH_CESCR2,1).AND.JAVLDCAMPO('NUHMASTER','NUH_CESCR2','NS7','NS7_EMITEF','1'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'14',.T.},{'NUH_DESCR2',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des esc fatu',.T.},{'Des ofi fact',.T.},{'Inv.Off.Dec.',.T.},{'Descrição do escritório',.T.},{'Descripcion de la oficina',.T.},{'Office Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NUH->NUH_CESCR2,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"GETADVFVAL('NS7','NS7_NOME',  xFilial('NS7')+NUH->NUH_CESCR2)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'15',.T.},{'NUH_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moeda',.T.},{'Cod moneda',.T.},{'Curr.Code',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NUH_CMOE,1).AND.(JAVLDCAMPO('NUHMASTER', 'NUH_CMOE', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'16',.T.},{'NUH_DMOE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símb moeda',.T.},{'Sim moneda',.T.},{'Curr.Symb.',.T.},{'Descrição da moeda',.T.},{'Descripcion de la moneda',.T.},{'Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NUH->NUH_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NUH->NUH_CMOE,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'17',.T.},{'NUH_FPAGTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma de Pag',.T.},{'Forma de pag',.T.},{'Paym.Term',.T.},{'Forma de Pagamento',.T.},{'Forma de Pago',.T.},{'Payment Term',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito Bancario;2=Boleto',.T.},{'1=Deposito Bancario;2=Boleta',.T.},{'1=Bank Deposit ;2=Bank Bill',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'18',.T.},{'NUH_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód banco',.T.},{'Cod banco',.T.},{'Bank Code',.T.},{'Código do banco',.T.},{'Codigo del banco',.T.},{'Bank Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6JUR',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'19',.T.},{'NUH_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód agência',.T.},{'Cod agencia',.T.},{'Branch Code',.T.},{'Código da agência',.T.},{'Codigo de la agencia',.T.},{'Branch Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'20',.T.},{'NUH_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód cont fat',.T.},{'Cod cta fact',.T.},{'Acct.Cd Inv.',.T.},{'Código Conta a Faturar',.T.},{'Codigo Cta. por Facturar',.T.},{'Account Code to Invoice',.T.},{'@!',.T.},{"ExistCPO( 'SA6', M->NUH_CBANCO+M->NUH_CAGENC+M->NUH_CCONTA, 1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'21',.T.},{'NUH_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome do Banco',.T.},{'Nombre del Banco',.T.},{'Bank Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NUH->NUH_CBANCO+NUH->NUH_CAGENC+NUH->NUH_CCONTA,' + DUPLAS  + 'A6_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA6",1,XFILIAL("SA6")+NUH->NUH_CBANCO+NUH->NUH_CAGENC,"A6_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'22',.T.},{'NUH_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agência',.T.},{'Nombre Agenc',.T.},{'Branch Name',.T.},{'Nome da Agência',.T.},{'Nombre de la Agencia',.T.},{'Branch Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NUH->NUH_CBANCO+NUH->NUH_CAGENC+M->NUH_CCONTA,' + DUPLAS  + 'A6_NOMEAGE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NUH->NUH_CBANCO,NUH->NUH_CAGENC,NUH->NUH_CCONTA,"A6_NOMEAGE")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'23',.T.},{'NUH_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idio rel',.T.},{'Cod Idio inf',.T.},{'Rep.Lag.Code',.T.},{'Código Idioma relatório',.T.},{'Codigo Idioma informe',.T.},{'Report Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NUH_CIDIO,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'24',.T.},{'NUH_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio rel',.T.},{'Des Idio inf',.T.},{'Rep.Lag.Dec.',.T.},{'desc Idioma relatório',.T.},{'Desc Idioma informe',.T.},{'Report Language Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NUH->NUH_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NUH->NUH_CIDIO,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'25',.T.},{'NUH_CIDIO2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi car',.T.},{'Cod Idi car',.T.},{'Coll.Lett.C.',.T.},{'Cód Idioma carta cob',.T.},{'Cod Idioma carta cob',.T.},{'Coll.Letter Lang.Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NUH_CIDIO2,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'26',.T.},{'NUH_DIDIO2',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio car',.T.},{'Des Idio car',.T.},{'C.Lett.L.D.',.T.},{'Des Idioma carta cob',.T.},{'Des Idioma carta cob',.T.},{'Coll.Letter Lang.Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NUH->NUH_CIDIO2,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NUH->NUH_CIDIO2,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'27',.T.},{'NUH_CRELAT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód relat',.T.},{'Cod Informe',.T.},{'Rep.Code',.T.},{'Código do relatório',.T.},{'Codigo del informe',.T.},{'Report Code',.T.},{'',.T.},{"(ExistCpo('NRJ',M->NUH_CRELAT,1).AND.JA148NRJ('NUHMASTER','NUH_CRELAT')).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRJNUH',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'28',.T.},{'NUH_DRELAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des relat',.T.},{'Desc Informe',.T.},{'Rep Desc.',.T.},{'Descrição do relatório',.T.},{'Descripcion del informe',.T.},{'Report Descrip.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NUH->NUH_CRELAT,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRJ",1,xFilial("NRJ")+NUH->NUH_CRELAT,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'29',.T.},{'NUH_CCARTA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód carta',.T.},{'Cod carta',.T.},{'Letter code',.T.},{'Cód relat carta cob',.T.},{'Cod informe carta cob',.T.},{'Coll.Letter Code',.T.},{'',.T.},{"ExistCpo('NRG',M->NUH_CCARTA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRG',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'30',.T.},{'NUH_DCARTA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des carta',.T.},{'Des carta',.T.},{'C.Lett.Desc.',.T.},{'Desc carta cobrança',.T.},{'Desc carta cobro',.T.},{'Collection Letter Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRG' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRG' + DUPLAS  + ')+NUH->NUH_CCARTA,' + DUPLAS  + 'NRG_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRG",1,xFilial("NRG")+NUH->NUH_CCARTA,"NRG_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'31',.T.},{'NUH_CTABH',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód tab hon',.T.},{'Cod tab hon',.T.},{'Fee table cd',.T.},{'Código tabela honorários',.T.},{'Codigo tabla honorarios',.T.},{'Fee table code',.T.},{'',.T.},{"(ExistCpo('NRF',M->NUH_CTABH,1).AND.(JAVLDCAMPO('NUHMASTER','NUH_CTABH','NRF','NRF_ATIVO','1'))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRF',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'32',.T.},{'NUH_DTABH',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des tab hon',.T.},{'Des tab hon',.T.},{'Fee table dc',.T.},{'Desc tabela honorários',.T.},{'Desc tabla honorarios',.T.},{'Fee table description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRF' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRF' + DUPLAS  + ')+NUH->NUH_CTABH,' + DUPLAS  + 'NRF_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRF",1,xFilial("NRF")+NUH->NUH_CTABH,"NRF_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'33',.T.},{'NUH_SITCAD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sit Cadastro',.T.},{'Sit Registro',.T.},{'Reg. Status',.T.},{'Situacao do Cadastro',.T.},{'Situacion del Registro',.T.},{'Register Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Provisorio;2=Definitivo',.T.},{'1=Provisional;2=Definitivo',.T.},{'1=Interim;2=Definite',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'34',.T.},{'NUH_SITCLI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sit Cliente',.T.},{'Sit Cliente',.T.},{'Cust. Status',.T.},{'Situacao do Cliente',.T.},{'Situacion del Cliente',.T.},{'Customer Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Potencial;2=Efetivo',.T.},{'1=Potencial;2=Efectivo',.T.},{'1=Potential;2=Effective',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'35',.T.},{'NUH_DTEFT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data efetiv',.T.},{'Fecha efect',.T.},{'Registr.Date',.T.},{'Data efetivação cadastro',.T.},{'Fecha efect registro',.T.},{'Registration Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'36',.T.},{'NUH_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'37',.T.},{'NUH_DTENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data encerra',.T.},{'Fecha cierre',.T.},{'Clos. date',.T.},{'Data de encerramento',.T.},{'Fecha de cierre',.T.},{'Closing date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'38',.T.},{'NUH_UTEBIL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Utili Ebill',.T.},{'Util Ebill',.T.},{'Use E-bill',.T.},{'Utiliza Ebilling?',.T.},{'¿Utiliza Ebilling?',.T.},{'Use E-billing',.T.},{'',.T.},{'Pertence("12").AND.JA148VLDCP("NUH_UTEBIL")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'39',.T.},{'NUH_CEMP',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód em Ebill',.T.},{'Cod em Ebill',.T.},{'e-Bill. cd.',.T.},{'Cód empresa e-Billing',.T.},{'Cod empresa e-Billing',.T.},{'e-Billing company code',.T.},{'',.T.},{"ExistCpo('NRX',M->NUH_CEMP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRX',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NUH_UTEBIL=='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'40',.T.},{'NUH_DEMP',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des em Ebill',.T.},{'Des em Ebill',.T.},{'e-Bill. desc',.T.},{'Desc empresa e-Billing',.T.},{'Desc empresa e-Billing',.T.},{'e-Billing company descr.',.T.},{'@S30',.T.},{"ExistCpo('NRX',M->NUH_CEMP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRX' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRX' + DUPLAS  + ')+NUH->NUH_CEMP,' + DUPLAS  + 'NRX_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRX",1,xFilial("NRX")+NUH->NUH_CEMP,"NRX_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'41',.T.},{'NUH_ENDI',.T.},{'M',.T.},{10,.T.},{0,.T.},{'End Internac',.T.},{'Dir. Intern.',.T.},{'Intern. Addr',.T.},{'Endereço Internacional',.T.},{'Direccion Internacional',.T.},{'International Address',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'42',.T.},{'NUH_DIAVEN',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Venc',.T.},{'Dia Venc',.T.},{'Due Date',.T.},{'Dia Vencimento Faturas',.T.},{'Dia Vencim. Facturas',.T.},{'Invoices Due Date',.T.},{'@E 99',.T.},{'J148VLDCP("NUH_DIAVEN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'43',.T.},{'NUH_DIAEMI',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Dia Máx Emi',.T.},{'Dia Max Emi',.T.},{'Issue Max.Dt',.T.},{'Dia Máx Emissão Faturas',.T.},{'Dia Max Emis. Facturas',.T.},{'Invoice Issue Max.Date',.T.},{'@E 99',.T.},{'J148VLDCP("NUH_DIAEMI")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'44',.T.},{'NUH_CASAUT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cas Aut',.T.},{'Cas Aut',.T.},{'Case Auto.',.T.},{'Abertura Automatica Caso',.T.},{'Apertura Automatica Caso',.T.},{'Case Automatic Opening',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'45',.T.},{'NUH_CGRPEM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grp Emp',.T.},{'Cod Grp Emp',.T.},{'Cia.Grp.Code',.T.},{'Codigo Grupo Empresa',.T.},{'Codigo Grupo Empresa',.T.},{'Company Group Code',.T.},{'',.T.},{"ExistCpo('NST',M->NUH_CGRPEM,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'NST',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'46',.T.},{'NUH_DGRPEM',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Grp Emp',.T.},{'Desc Grp Emp',.T.},{'Comp Grp Des',.T.},{'Descricao Grupo Empresa',.T.},{'Descripcion grupo empresa',.T.},{'Company Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NST' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NST' + DUPLAS  + ')+NUH->NUH_CGRPEM,' + DUPLAS  + 'NST_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NST",1,xFilial("NST")+NUH->NUH_CGRPEM,"NST_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'47',.T.},{'NUH_OBSCAD',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Cadastro',.T.},{'Obs Registro',.T.},{'Registry Obs',.T.},{'Observação Cadastro',.T.},{'Observacion Registro',.T.},{'Register Observation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'48',.T.},{'NUH_OBSFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Fatu',.T.},{'Obs Fact',.T.},{'Invoic Obs',.T.},{'Observação Faturamento',.T.},{'Observacion Facturacion',.T.},{'Invoicing Observation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'49',.T.},{'NUH_CLIEBI',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cliente Ebil',.T.},{'Cliente Ebil',.T.},{'Ebil Custome',.T.},{'Cliente E-Billing',.T.},{'Cliente E-Billing',.T.},{'E-Billing Costumer',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUH',.T.},{'50',.T.},{'NUH_NIRE',.T.},{'C',.T.},{11,.T.},{0,.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'01',.T.},{'NUI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'02',.T.},{'NUI_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Retirar ?',.T.},{'Retirar',.T.},{'Remove?',.T.},{'Retirar ?',.T.},{'Retirar',.T.},{'Remove?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'03',.T.},{'NUI_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód. Sequenc',.T.},{'Cod Secuenc.',.T.},{'Seq.Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Seq.Code',.T.},{'',.T.},{"ExistChav('NUI',M->NUI_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUI","NUI_COD",1)',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'04',.T.},{'NUI_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Cust.Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NUI_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'05',.T.},{'NUI_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Código da loja',.T.},{'Codigo de la tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NUI_CCLIEN+M->NUI_CLOJA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'06',.T.},{'NUI_DCLIEN',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC( 'NUI_DCLIEN' ),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC( 'NUI_DCLIEN' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'07',.T.},{'NUI_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo del caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'08',.T.},{'NUI_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC( 'NUI_DCASO' ),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC( 'NUI_DCASO' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'09',.T.},{'NUI_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data venc',.T.},{'Fecha Vto',.T.},{'Due Date',.T.},{'Data venc da fatura',.T.},{'Fech Vto de la factura',.T.},{'Invoice Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NUI_SITUAC") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'10',.T.},{'NUI_PARC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Parcela',.T.},{'Cod cuota',.T.},{'Inst.Code',.T.},{'Código da Parcela',.T.},{'Codigo de la cuota',.T.},{'Install.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'11',.T.},{'NUI_VALOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor fatura',.T.},{'Valor factur',.T.},{'Inv.Value',.T.},{'Valor da fatura',.T.},{'Valor de la factura',.T.},{'Invoice Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NUI_SITUAC") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'12',.T.},{'NUI_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moeda',.T.},{'Cod moneda',.T.},{'Curr.Code',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{"ExistCpo('CTO',M->NUI_CMOEDA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTO',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NUI_SITUAC") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'13',.T.},{'NUI_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Simb moeda',.T.},{'Simb moneda',.T.},{'Curr.Symb.',.T.},{'Simbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("CTO",1,XFILIAL("CTO")+NUI->NUI_CMOEDA,"CTO_SIMB"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NUI->NUI_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'14',.T.},{'NUI_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'15',.T.},{'NUI_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluído',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Concluded',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'16',.T.},{'NUI_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-Fat',.T.},{'Cod Fact Pre',.T.},{'ProFormInvCd',.T.},{'Código da Pré-Fatura',.T.},{'Codigo Factura Previa',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NUI_SITUAC") == "1"',.T.},{'',.T.},{'071',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'17',.T.},{'NUI_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotação 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'18',.T.},{'NUI_COTAC2',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'Cotação 2',.T.},{'Cotizacion 2',.T.},{'Quotation 2',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'19',.T.},{'NUI_DTAEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Max Dt Emi',.T.},{'Max Fch Emi',.T.},{'Max Issue Dt',.T.},{'Maxima Data Emissao',.T.},{'Maxima Fecha Emision',.T.},{'Maximum Issue Date',.T.},{'',.T.},{"IF(!INCLUI,J203DTAEMI(  ),'')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J203DTAEMI(  )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUI',.T.},{'20',.T.},{'NUI_OK',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Check OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Check OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'01',.T.},{'NUJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'02',.T.},{'NUJ_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo da condicao',.T.},{'Codigo de condicion',.T.},{'Condition Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUJ","NUJ_CCLIEN+NUJ_CLOJA+NUJ_NUMCAS+NUJ_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'03',.T.},{'NUJ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Codigo do cliente',.T.},{'Codigo de Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'04',.T.},{'NUJ_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Codigo da loja do cliente',.T.},{'Codigo de tienda del clie',.T.},{'Client Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'05',.T.},{'NUJ_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Codigo do caso',.T.},{'Codigo del caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'06',.T.},{'NUJ_CTCOND',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cod tp cond',.T.},{'Cod tp cond',.T.},{'Term Tp Cd',.T.},{'Cod tipo condicao',.T.},{'Cod Tipo condicion',.T.},{'Term Type Code',.T.},{'',.T.},{'Pertence("12345")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Faixa de Valor;3=Faixa de Anos (Data de Distribuicao);4=Percentual (c/ Limite de Valor);5=Valor Fechado',.T.},{'1=Porcentaje;2=Rango de Valor;3=Rango de Anos (Fecha de Distribucion);4=Porcentaje (c/ Limite de Valor);5=Valor Total',.T.},{'1=Percentage;2=Value Range;3=Years Range (Distribution Date);4=Percentage (w/ Value Limit);5=Fixed Value',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'07',.T.},{'NUJ_VLRINI',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Vlr inicial',.T.},{'Vlr inicial',.T.},{'Initial Vl',.T.},{'Valor inicial',.T.},{'Valor inicial',.T.},{'Initial Value',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'08',.T.},{'NUJ_VLRFIN',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Vlr final',.T.},{'Vlr final',.T.},{'Final Vl',.T.},{'Valor final',.T.},{'Valor final',.T.},{'Final Value',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'09',.T.},{'NUJ_ANOINI',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Ano inicial',.T.},{'Ano inicial',.T.},{'Initial Year',.T.},{'Ano inicial',.T.},{'Ano inicial',.T.},{'Initial Year',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'10',.T.},{'NUJ_ANOFIN',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Ano Final',.T.},{'Ano Final',.T.},{'Final Year',.T.},{'Ano Final',.T.},{'Ano Final',.T.},{'Final Year',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'11',.T.},{'NUJ_PERC',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual sobre condicoo',.T.},{'Porcentaje sobre condicio',.T.},{'Percentage on Condition',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'12',.T.},{'NUJ_VLCORR',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Valor corr',.T.},{'Valor corr',.T.},{'Adjusted Vl',.T.},{'Valor corrigido pela taxa',.T.},{'Valor corregido por tasa',.T.},{'Value adjusted by rate',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'13',.T.},{'NUJ_DTBASE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data base',.T.},{'Fecha base',.T.},{'Base Date',.T.},{'Data base de correcao',.T.},{'Fecha base de correccion',.T.},{'Adjustment Base Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUJ',.T.},{'14',.T.},{'NUJ_CTAXA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod taxa',.T.},{'Cod tasa',.T.},{'Rate Code',.T.},{'Cod. taxa de correcao',.T.},{'Cod. tasa de correccion',.T.},{'Adjustment Rate Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'01',.T.},{'NUK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'02',.T.},{'NUK_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da participação',.T.},{'Codigo de participacion',.T.},{'Participation code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUK","NUK_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'03',.T.},{'NUK_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Customer cd',.T.},{'Código do cliente',.T.},{'Codigo de cliente',.T.},{'Customer code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'04',.T.},{'NUK_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'05',.T.},{'NUK_NUMCAS',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'06',.T.},{'NUK_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NUK_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NUK_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NUK->NUK_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NUK->NUK_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'07',.T.},{'NUK_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod Part',.T.},{'Empl.Code',.T.},{'Código do participante',.T.},{'Codigo del participante',.T.},{'Employee Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NUK_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'08',.T.},{'NUK_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome part',.T.},{'Nomb part',.T.},{'Employ.Name',.T.},{'Nome do participante',.T.},{'Nombre participante',.T.},{'Employee Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NUK->NUK_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1,xFilial("RD0")+NUK->NUK_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'09',.T.},{'NUK_CTIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód tipo ori',.T.},{'Cod tipo ori',.T.},{'Ori.type cod',.T.},{'Cód tipo de originação',.T.},{'Cod tipo de originacion',.T.},{'Origin Type Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRI' + SIMPLES + ',M->NUK_CTIPO,1).AND.JA070VLDCP(' + DUPLAS  + 'NUKDETAIL' + DUPLAS  + ', ' + DUPLAS  + 'NUK_CTIPO' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRINUK',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'10',.T.},{'NUK_DTIPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des tipo ori',.T.},{'Des tipo ori',.T.},{'Ori.Tp.Descr',.T.},{'Desc tipo de originação',.T.},{'Desc tipo de origen',.T.},{'Origin Type Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRI' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRI' + DUPLAS  + ')+NUK->NUK_CTIPO,' + DUPLAS  + 'NRI_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRI",1,xFilial("NRI")+NUK->NUK_CTIPO,"NRI_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'11',.T.},{'NUK_PERC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Perc Part',.T.},{'Porc Part',.T.},{'Part.Perc.',.T.},{'Percentual participação',.T.},{'Porcentaje participacion',.T.},{'Participation Percentage',.T.},{'@E 9,999,999,999,999.99',.T.},{'FwFldGet("NUK_PERC") <=100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(155) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'12',.T.},{'NUK_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data inicial',.T.},{'Fcha inicial',.T.},{'Initial Date',.T.},{'Data inicial participação',.T.},{'Fecha inicial particip.',.T.},{'Partc.Initial Date',.T.},{'',.T.},{'JValidDts("NUK_DTINI", "NUK_DTFIN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'date()',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'13',.T.},{'NUK_DTFIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data final',.T.},{'Fecha final',.T.},{'Final Date',.T.},{'Data final participação',.T.},{'Fecha final particip.',.T.},{'Partc.Final Date',.T.},{'',.T.},{'JValidDts("NUK_DTINI", "NUK_DTFIN")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUK',.T.},{'14',.T.},{'NUK_MARCA',.T.},{'C',.T.},{14,.T.},{0,.T.},{'Marca',.T.},{'Marca',.T.},{'Brand',.T.},{'Marca',.T.},{'Marca',.T.},{'Brand',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'01',.T.},{'NUL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'02',.T.},{'NUL_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Tipo documento',.T.},{'Codigo Tipo documento',.T.},{'Tp Document Code',.T.},{'',.T.},{"ExistChav('NUL',M->NUL_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NUL","NUL_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'03',.T.},{'NUL_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Tipo documento',.T.},{'Descripcion Tipo docum',.T.},{'Document Type Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'04',.T.},{'NUL_PERIOD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Periodo',.T.},{'Periodo',.T.},{'Period',.T.},{'Documento com periodo',.T.},{'Documento con periodo',.T.},{'Document with Period',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'05',.T.},{'NUL_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao do Cadastro',.T.},{'Situacion del Archivo',.T.},{'Register Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Ativo;2=Inativo',.T.},{'1=Activo;2=Inactivo',.T.},{'1=Active; 2=Inactive',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUL',.T.},{'06',.T.},{'NUL_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Email',.T.},{'Email',.T.},{'E-mail',.T.},{'Email do Responsavel',.T.},{'Email del Responsable',.T.},{'Responsible Pers. E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'01',.T.},{'NUM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'02',.T.},{'NUM_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NUM',M->NUM_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUM","NUM_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'03',.T.},{'NUM_FILENT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Fil.Entidade',.T.},{'Suc.Entidad',.T.},{'Entity Bran.',.T.},{'Filial da Entidade',.T.},{'Sucursal de la Entidad',.T.},{'Entity Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(130) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'04',.T.},{'NUM_ENTIDA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Entidade',.T.},{'Entidad',.T.},{'Entity',.T.},{'Entidade',.T.},{'Entidad',.T.},{'Entity',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'05',.T.},{'NUM_CENTID',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Cod.Entidade',.T.},{'Cod.Entidad',.T.},{'Entity Code',.T.},{'Codigo da Entidade',.T.},{'Codigo de la Entidad',.T.},{'Entity Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'06',.T.},{'NUM_DOC',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'07',.T.},{'NUM_NUMERO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Numero',.T.},{'Numero',.T.},{'Number',.T.},{'Numero',.T.},{'Numero',.T.},{'Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'08',.T.},{'NUM_DESC',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUM',.T.},{'09',.T.},{'NUM_EXTEN',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Extensao',.T.},{'Extension',.T.},{'Extension',.T.},{'Extensao',.T.},{'Extension',.T.},{'Extension',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'01',.T.},{'NUN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'02',.T.},{'NUN_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Asunto',.T.},{'Subject Code',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NUN_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(IsInCallStack( 'JURA095' ), NSZ->NSZ_COD, '' )",.T.},{'JURNSZ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'03',.T.},{'NUN_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NUN',M->NUN_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NUN","NUN_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'04',.T.},{'NUN_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Pedido',.T.},{'Fecha Pedido',.T.},{'Order Date',.T.},{'Data Pedido',.T.},{'Fecha Pedido',.T.},{'Order Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IsInCallStack('JURA154')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'05',.T.},{'NUN_DTPAUD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Proxima',.T.},{'Proxima',.T.},{'Next',.T.},{'Data Proxima Audiencia',.T.},{'Fecha Proxima Audiencia',.T.},{'Next Hearing Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JUR154PXAU(NUN->NUN_CAJURI),CTOD(' '))",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JUR154PXAU(NUN->NUN_CAJURI)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'06',.T.},{'NUN_DTENTR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Prazo',.T.},{'Plazo',.T.},{'Delivery Ter',.T.},{'Prazo de Entrega',.T.},{'Plazo de Entrega',.T.},{'Delivery Term',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IsInCallStack('JURA154')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'07',.T.},{'NUN_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'Situacao',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluido;3=Cancelado',.T.},{'1=Pendiente;2=Concluido;3=Cancelado',.T.},{'1=Pending;2=Finished;3=Cancelled',.T.},{'',.T.},{"IsInCallStack('JURA155')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUN',.T.},{'08',.T.},{'NUN_JUSTIF',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Justificacao',.T.},{'Justificac.',.T.},{'Justificat.',.T.},{'Justificativa Atraso',.T.},{'Justificativa Atraso',.T.},{'Delay Justification',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IsInCallStack('JURA155')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUO',.T.},{'01',.T.},{'NUO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUO',.T.},{'02',.T.},{'NUO_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NUO',M->NUO_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUO',.T.},{'03',.T.},{'NUO_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUO',.T.},{'04',.T.},{'NUO_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Ativo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'01',.T.},{'NUP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'02',.T.},{'NUP_CPEDRH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Pedido',.T.},{'Cod. Pedido',.T.},{'Order Code',.T.},{'Codigo do Pedido',.T.},{'Codigo del Pedido',.T.},{'Order Code',.T.},{'',.T.},{"ExistCpo('NUN',M->NUP_CPEDRH,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'03',.T.},{'NUP_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NUP',M->NUP_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NUP","NUP_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'04',.T.},{'NUP_CTPDOC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Doc',.T.},{'Cod Doc',.T.},{'Doc Code',.T.},{'Codigo do documento',.T.},{'Codigo de documento',.T.},{'Document Code',.T.},{'',.T.},{"ExistCpo('NUL',M->NUP_CTPDOC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUL',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'05',.T.},{'NUP_DTPDOC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NUL' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NUL' + DUPLAS  + ')+NUP->NUP_CTPDOC,' + DUPLAS  + 'NUL_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NUL",1,xFilial("NUL")+NUP->NUP_CTPDOC,"NUL_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'06',.T.},{'NUP_DTINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inicial',.T.},{'Fecha Inicia',.T.},{'Start Date',.T.},{'Data Inicial',.T.},{'Fecha Inicial',.T.},{'Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'07',.T.},{'NUP_DTFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'Data Final',.T.},{'Fecha Final',.T.},{'End Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUP',.T.},{'08',.T.},{'NUP_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'01',.T.},{'NUQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'02',.T.},{'NUQ_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod As Jurid',.T.},{'Leg Sub Code',.T.},{'Cod do Assunto Juridico',.T.},{'Cod del Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NUQ_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'03',.T.},{'NUQ_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Da Instância',.T.},{'Codigo de la Instancia',.T.},{'Instance Code',.T.},{'',.T.},{"ExistChav('NUQ',M->NUQ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NUQ","NUQ_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'04',.T.},{'NUQ_INSATU',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instân Atual',.T.},{'Inst. Actual',.T.},{'Current Inst',.T.},{'Instância Atual',.T.},{'Instancia Actual',.T.},{'Current Instance',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'05',.T.},{'NUQ_INSTAN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instância',.T.},{'Instância',.T.},{'Instance',.T.},{'Instância',.T.},{'Instancia',.T.},{'Instance',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=1a Instancia;2=2a Instancia;3=Tribunal Superior',.T.},{'1=Lower Court;2=Appellate Court;3=Superior Court',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'06',.T.},{'NUQ_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Núm Processo',.T.},{'Num Proceso',.T.},{'Process Numb',.T.},{'Número do Processo',.T.},{'Numero del Proceso',.T.},{'Process Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'07',.T.},{'NUQ_CNATUR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Natureza',.T.},{'Cod Modalid.',.T.},{'Class Code',.T.},{'Cód Da Natureza Juridica',.T.},{'Cod de la Modalidad Jurid',.T.},{'Legal Class Code',.T.},{'',.T.},{"ExistCpo('NQ1',M->NUQ_CNATUR,1).AND.JURA95VNQ1().And.JurVldRest('NQ1',M->NUQ_CNATUR)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUQNQ1',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'08',.T.},{'NUQ_DNATUR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des natureza',.T.},{'Des natural.',.T.},{'Leg.Form Des',.T.},{'Des Da Natureza Juridica',.T.},{'Des de la Nat. Juridica',.T.},{'Legal Form Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ1',1,xFilial('NQ1')+NUQ->NUQ_CNATUR,'NQ1_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQ1',1,xFilial('NQ1')+NUQ->NUQ_CNATUR,'NQ1_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'09',.T.},{'NUQ_CTIPAC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tip Ação',.T.},{'Cod Tip Acc.',.T.},{'Action Tp Cd',.T.},{'Código do Tipo de Ação',.T.},{'Codigo Tipo de Accion',.T.},{'Action Type Code',.T.},{'',.T.},{"ExistCpo('NQU',M->NUQ_CTIPAC,1).AND.J95VLNQU('NUQDETAIL', 'NUQ_CNATUR').AND.JurVldRest('NQU',M->NUQ_CTIPAC)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQUNUQ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'10',.T.},{'NUQ_DTIPAC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tip Ação',.T.},{'Des Tip Acc.',.T.},{'Action Tp De',.T.},{'Descricao do Tipo de Ação',.T.},{'Descripcion Tipo Accion',.T.},{'Action Type Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQU',1,xFilial('NQU')+NUQ->NUQ_CTIPAC,'NQU_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQU',1,xFilial('NQU')+NUQ->NUQ_CTIPAC,'NQU_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'11',.T.},{'NUQ_CCOMAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Comarca',.T.},{'Cod Distrito',.T.},{'District Cod',.T.},{'Código da Comarca',.T.},{'Codigo del Distrito',.T.},{'District Code',.T.},{'',.T.},{"ExistCpo('NQ6',M->NUQ_CCOMAR,1).And.JurVldRest('NQ6',M->NUQ_CCOMAR)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ6',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'12',.T.},{'NUQ_DCOMAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des comarca',.T.},{'Des Jurisdic',.T.},{'Jud.Dis.Desc',.T.},{'Descricao Da Comarca',.T.},{'Descripcion de Jurisd.',.T.},{'Judicial District Desc.',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ6',1,xFilial('NQ6')+NUQ->NUQ_CCOMAR,'NQ6_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQ6',1,xFilial('NQ6')+NUQ->NUQ_CCOMAR,'NQ6_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'13',.T.},{'NUQ_CLOC2N',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Loc 2º N',.T.},{'Cod Ubic 2º',.T.},{'2 Lvl Loc Cd',.T.},{'Cod Localizacao 2º Nivel',.T.},{'Cod ubicacion 2º Nivel',.T.},{'2nd Level Location Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NQC',M->NUQ_CLOC2N,1).AND.JURA95L2OK().And.JurVldRest('NQC',M->NUQ_CLOC2N))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQCNUQ',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'14',.T.},{'NUQ_DLOC2N',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Des loc 2o n',.T.},{'Des Ubic 2o',.T.},{'2 Lvl Loc De',.T.},{'Des Localizacao 2o Nivel',.T.},{'Des ubicacion 2o Nivel',.T.},{'2nd Level Location Desc',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQC',1,xFilial('NQC')+NUQ->NUQ_CLOC2N,'NQC_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQC',1,xFilial('NQC')+NUQ->NUQ_CLOC2N,'NQC_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'15',.T.},{'NUQ_CLOC3N',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Loc 3º N',.T.},{'Cod Ubic 3º',.T.},{'3 Lvl Loc Cd',.T.},{'Cod Localizacao 3º Nivel',.T.},{'Cod ubicacion 3º Nivel',.T.},{'3rd Level Location Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NQE',M->NUQ_CLOC3N,1).AND.JURA95L3OK())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQENUQ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'16',.T.},{'NUQ_DLOC3N',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Des loc 3o n',.T.},{'Des Ubic 3o',.T.},{'3 Lvl Loc De',.T.},{'Des Localizacao 3o Nivel',.T.},{'Des ubicacion 3o Nivel',.T.},{'3rd Level Location Desc',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQE',1,xFilial('NQE')+NUQ->NUQ_CLOC3N,'NQE_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQE',1,xFilial('NQE')+NUQ->NUQ_CLOC3N,'NQE_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'17',.T.},{'NUQ_CLOC4N',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Loc 4º N',.T.},{'Cod Loc 4º N',.T.},{'4th NoLocCd',.T.},{'Cod Localizacao 4º Nivel',.T.},{'Cod Localizac 4º Nivel',.T.},{'4th level local Code',.T.},{'',.T.},{"(Vazio().Or.(ExistCpo('NY3',M->NUQ_CLOC4N,1)).AND.JURA95L4OK())",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NY3NUQ',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'18',.T.},{'NUQ_DLOC4N',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Loc 4º',.T.},{'Desc Loc 4º',.T.},{'4th Loc Desc',.T.},{'Desc Localizacao 4º Nivel',.T.},{'Desc Localizac 4º Nivel',.T.},{'4th level local Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NY3',1,xFilial('NY3')+NUQ->NUQ_CLOC4N,'NY3_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(246) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NY3',1,xFilial('NY3')+NUQ->NUQ_CLOC4N,'NQE_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'19',.T.},{'NUQ_CCORRE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Corresp',.T.},{'Cod Corresp',.T.},{'Corresp Code',.T.},{'Código Correspondênte',.T.},{'Codigo Correspondiente',.T.},{'Correspondent Code',.T.},{'@!',.T.},{"Vazio() .OR. (ExistCpo('SA2', FWFldGet('NUQ_CCORRE'), 1) .AND. JA95VA2NSZ(M->NUQ_CCORRE))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA2NUQ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'20',.T.},{'NUQ_LCORRE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Store',.T.},{'Loja do Correspondente',.T.},{'Tienda del Correspondient',.T.},{'Correspondent Store',.T.},{'@!',.T.},{"Vazio() .OR. (ExistCpo('SA2', M->NUQ_CCORRE + M->NUQ_LCORRE) .AND. JA095VSA2(M->NUQ_CCORRE, M->NUQ_LCORRE))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'21',.T.},{'NUQ_DCORRE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Corresp',.T.},{'Nombre Corr.',.T.},{'Lawyer Name',.T.},{'Nome do Correspondente',.T.},{'Nombre del Correspondient',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+NUQ->NUQ_CCORRE+NUQ->NUQ_LCORRE,'A2_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA2',1,xFilial('SA2')+NUQ->NUQ_CCORRE+NUQ->NUQ_LCORRE,'A2_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'22',.T.},{'NUQ_CADVOG',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Advogado',.T.},{'Cod Abogado',.T.},{'Lawyer Code',.T.},{'Código do Advogado',.T.},{'Codigo del Abogado',.T.},{'Lawyer Code',.T.},{'',.T.},{"(ExistCpo('SU5',M->NUQ_CADVOG,1).AND.JA95VSU5()).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NUQ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'23',.T.},{'NUQ_DADVOG',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nom Advogado',.T.},{'Nomb Abogado',.T.},{'Lawyer Name',.T.},{'Nome do Advogado',.T.},{'Nombre de Abogado',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SU5',1,xFilial('SU5')+NUQ->NUQ_CADVOG,'U5_CONTAT'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SU5',1,xFilial('SU5')+NUQ->NUQ_CADVOG,'U5_CONTAT')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'24',.T.},{'NUQ_CDECIS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód decisão',.T.},{'Cod decision',.T.},{'Decision Cod',.T.},{'Código da Decisão',.T.},{'Codigo de Decision',.T.},{'Decision Code',.T.},{'',.T.},{"(ExistCpo('NQQ',M->NUQ_CDECIS,1).And.JurVldRest('NQQ',M->NUQ_CDECIS)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQQ',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'25',.T.},{'NUQ_DDECIS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Decisão',.T.},{'Des. Decis.',.T.},{'Decision Des',.T.},{'Descrição da Decisão',.T.},{'Descripcion de Decision',.T.},{'Decision Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQQ',1,xFilial('NQQ')+NUQ->NUQ_CDECIS,'NQQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQQ',1,xFilial('NQQ')+NUQ->NUQ_CDECIS,'NQQ_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'26',.T.},{'NUQ_DTDECI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data decisão',.T.},{'Fch. decisio',.T.},{'Decision Dt',.T.},{'Data da Decisão',.T.},{'Fecha de Decision',.T.},{'Decision Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'27',.T.},{'NUQ_OBSERV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'28',.T.},{'NUQ_EXECUC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Execução',.T.},{'Ejecucion',.T.},{'Execution',.T.},{'Execução',.T.},{'Ejecucion',.T.},{'Execution',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'29',.T.},{'NUQ_DTEXEC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Execuçã',.T.},{'Fch. Ejecuc.',.T.},{'Execution Dt',.T.},{'Data Da Execução',.T.},{'Fecha de la Ejecucion',.T.},{'Execution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'30',.T.},{'NUQ_FLAG01',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag Mail 1',.T.},{'Flag Mail 1',.T.},{'Flag Mail 1',.T.},{'Flag Mail 1',.T.},{'Flag Mail 1',.T.},{'Flag Mail 1',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Nao;2=Sim',.T.},{'1=No;2=Si',.T.},{'1=No;2=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'31',.T.},{'NUQ_DTDIST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Distribuição',.T.},{'Distribucion',.T.},{'Distribution',.T.},{'Data de distribuição',.T.},{'Fch. de distribucion',.T.},{'Distribution Date',.T.},{'',.T.},{'JA095DTDIS()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'32',.T.},{'NUQ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod.Cliente',.T.},{'Cust. Code',.T.},{'Código Cliente',.T.},{'Codigo cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'Vazio().Or.(ExistCpo("SA1",M->NUQ_CCLIEN,1).AND. J095VLDNUQ())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUQ',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'33',.T.},{'NUQ_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Cliente',.T.},{'Tienda Clien',.T.},{'Cust. Store',.T.},{'Loja Cliente',.T.},{'Tienda cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{"Vazio().OR.(ExistCpo('SA1',M->NUQ_CCLIEN+M->NUQ_LCLIEN,1).AND.J95VGCliUn().AND.JVldClRst(M->NUQ_CCLIEN,M->NUQ_LCLIEN))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'34',.T.},{'NUQ_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'Razão Social Cliente',.T.},{'Razon Social Cliente',.T.},{'Customer Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('SA1',1,xFilial('SA1')+NUQ->NUQ_CCLIEN+NUQ->NUQ_LCLIEN,'A1_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('SA1',1,xFilial('SA1')+NUQ->NUQ_CCLIEN+NUQ->NUQ_LCLIEN,'A1_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'35',.T.},{'NUQ_NOMEFT',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Nome Fantasi',.T.},{'Nombre fant.',.T.},{'Trade Name',.T.},{'Nome Fantasia',.T.},{'Nombre fantasia',.T.},{'Trade Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'36',.T.},{'NUQ_CTPSOC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Tipo Socieda',.T.},{'Tp.Sociedad',.T.},{'Society Type',.T.},{'Tipo Sociedade',.T.},{'Tipo sociedad',.T.},{'Society Type',.T.},{'',.T.},{'Vazio() .OR. ExistCPO("SX5","J4"+M->NUQ_CTPSOC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'J4',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'37',.T.},{'NUQ_DTPSOC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Tipo So',.T.},{'Desc Tipo So',.T.},{'Soc.Tp Desc.',.T.},{'Descrição Tipo Sociedade',.T.},{'Descripcion Tipo Sociedad',.T.},{'Society Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SX5' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SX5' + DUPLAS  + ')+' + DUPLAS  + 'J4' + DUPLAS  + '+NUQ-> NUQ_CTPSOC,' + DUPLAS  + 'X5_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"J4"+NUQ->NUQ_CTPSOC, "X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'38',.T.},{'NUQ_DENOM',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Denom Anteri',.T.},{'Denom.Anter.',.T.},{'Prev Denom',.T.},{'Denominações Anteriores',.T.},{'Denominaciones anteriores',.T.},{'Previous Denominations',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'39',.T.},{'NUQ_DTCONS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data constit',.T.},{'Fc.Constit.',.T.},{'Const Date',.T.},{'Data constituição',.T.},{'Fecha constitucion',.T.},{'Constitution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'40',.T.},{'NUQ_INSEST',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ins Estadual',.T.},{'Insc.E/P/R',.T.},{'State Regist',.T.},{'Inscrição Estadual',.T.},{'Inscripcion Est/Prov/Reg',.T.},{'State Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'41',.T.},{'NUQ_INSMUN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Inscrição Mu',.T.},{'Inscrip.Mun.',.T.},{'Mun Reg',.T.},{'Inscrição Municipal',.T.},{'Inscripcion Municipal',.T.},{'Municipal Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'42',.T.},{'NUQ_NIRE',.T.},{'C',.T.},{30,.T.},{0,.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'43',.T.},{'NUQ_ALVARA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Alvará',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'Alvará',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'44',.T.},{'NUQ_CNAE',.T.},{'C',.T.},{9,.T.},{0,.T.},{'CNAE Princip',.T.},{'CNAE Princip',.T.},{'Main CNAE',.T.},{'CNAE Principal',.T.},{'CNAE Principal',.T.},{'Main CNAE',.T.},{'9999-9/99',.T.},{"Vazio() .OR. ExistCpo('CC3')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC3',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'45',.T.},{'NUQ_LOGRAD',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Address',.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Address',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'46',.T.},{'NUQ_LOGNUM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Número',.T.},{'Numero',.T.},{'Number',.T.},{'Número Logadrouro',.T.},{'Numero direccion',.T.},{'Address Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'47',.T.},{'NUQ_COMPLE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Complemento',.T.},{'Complemento',.T.},{'Complement',.T.},{'Complemento',.T.},{'Complemento',.T.},{'Complement',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'48',.T.},{'NUQ_BAIRRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'49',.T.},{'NUQ_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Estado',.T.},{'E/P/R',.T.},{'State',.T.},{'Estado',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'@!',.T.},{"Vazio() .Or. J95UF('NUQDETAIL')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'010',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'50',.T.},{'NUQ_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Municípi',.T.},{'Cod.Munic.',.T.},{'City Code',.T.},{'Código Município',.T.},{'Codigo Municipio',.T.},{'City Code',.T.},{'',.T.},{"Vazio() .Or. J95UF('NUQDETAIL')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NUQ',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'51',.T.},{'NUQ_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Municíp',.T.},{'Desc Municip',.T.},{'City Desc.',.T.},{'Desc Município',.T.},{'Desc.Municipio',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE( ' + DUPLAS  + 'CC2' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'CC2' + DUPLAS  + ') + NUQ->NUQ_ESTADO + NUQ->NUQ_CMUNIC, ' + DUPLAS  + 'CC2_MUN' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'CC2', 1, XFILIAL('CC2') +NUQ->NUQ_ESTADO+NUQ->NUQ_CMUNIC)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'52',.T.},{'NUQ_CEP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUQ',.T.},{'53',.T.},{'NUQ_CCLASS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Classificac.',.T.},{'Clasificac.',.T.},{'Classificat',.T.},{'Classificacao da decisao',.T.},{'Clasificacion de decision',.T.},{'Decision Classification',.T.},{'',.T.},{"Vazio().Or.Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Favoravel;2=Desfavoravel;3=Parcialmente Favoravel',.T.},{'1=Favorable;2=Desfavorable;3=Parcialmente Favorable',.T.},{'1=Favorable;2=Disfavorable;3=Partially Favorable',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'01',.T.},{'NUR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'02',.T.},{'NUR_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Particip',.T.},{'Cod Particip',.T.},{'Part.Code',.T.},{'Código do participante',.T.},{'Codigo del participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NUR_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'03',.T.},{'NUR_APELI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Apelido',.T.},{'Apodo',.T.},{'Nickname',.T.},{'Apelido do Participante',.T.},{'Apodo del Participante',.T.},{'Participant Nickname',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'04',.T.},{'NUR_CHAPA',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Chapa',.T.},{'Matricula',.T.},{'Registration',.T.},{'Chapa do Participante',.T.},{'Matricula  Participante',.T.},{'Employee Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'05',.T.},{'NUR_ORDHIE',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hierarquia',.T.},{'Jerarquia',.T.},{'Hierarchy',.T.},{'Ordem Hierárquica',.T.},{'Orden Jerarquico',.T.},{'Hierarchy Order',.T.},{'',.T.},{"Vazio() .Or. ExistChav('NUR',M->NUR_ORDHIE,3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NURHIE',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'06',.T.},{'NUR_HRDIAD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hr Dia Disp',.T.},{'Hr Dia Disp',.T.},{'Avail Day H',.T.},{'Horas por Dia Disponível',.T.},{'Horas por dia Disponible',.T.},{'Available Hours per Day',.T.},{'99:99',.T.},{'AtVldHora(M->NUR_HRDIAD)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'AtVldHora(M->NUR_HRDIAD)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'07',.T.},{'NUR_HRDIAB',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hr Dia Bloq',.T.},{'Hr Dia Bloq',.T.},{'Block Day H',.T.},{'Horas por Dia para Bloq',.T.},{'Horas por Dia para Bloq',.T.},{'Hours per Day for Block',.T.},{'99:99',.T.},{'AtVldHora(M->NUR_HRDIAB)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'08',.T.},{'NUR_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Est Jur.',.T.},{'Office Code',.T.},{'Código do Escritório',.T.},{'Codigo Estudio Juridico',.T.},{'Office Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NUR_CESCR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7NUH',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'09',.T.},{'NUR_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Escrit',.T.},{'Des Est Jur.',.T.},{'Office Desc.',.T.},{'Descrição do Escritório',.T.},{'Descripc Estudio Juridico',.T.},{'Office Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NUR->NUR_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NUR->NUR_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'10',.T.},{'NUR_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Catg.Code',.T.},{'Código Da Categoria',.T.},{'Codigo de la Categoria',.T.},{'Category Code',.T.},{'',.T.},{"(ExistCpo('NRN',M->NUR_CCAT,1).AND.JAVLDCAMPO('NURDETAIL','NUR_CCAT','NRN','NRN_ATIVO','1')).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'11',.T.},{'NUR_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Categ',.T.},{'Des Categ',.T.},{'Categ.Descr.',.T.},{'Descrição Da Categoria',.T.},{'Descripcion de Categoria',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NUR->NUR_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NUR->NUR_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'12',.T.},{'NUR_PARTDI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Part Distrib',.T.},{'Part Distrib',.T.},{'Part. Distr.',.T.},{'Participa Distribuição?',.T.},{'Participa de Distribucion',.T.},{'Participate in Distrib.?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'13',.T.},{'NUR_APRTS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Requer ap TS',.T.},{'Requer ap TS',.T.},{'Req TS appro',.T.},{'Requer Aprov Time Sheet',.T.},{'Requerir Aprob Time Sheet',.T.},{'Require Time Sheet Approv',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'14',.T.},{'NUR_REVFAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisor Fat',.T.},{'Revisor Fact',.T.},{'Inv. Revisor',.T.},{'Revisor de Faturamento',.T.},{'Revisor de Facturacion',.T.},{'Invoicing Revisor',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'15',.T.},{'NUR_COMFAT',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Comissão',.T.},{'Comision',.T.},{'Commission',.T.},{'Comissão de Faturamento',.T.},{'Comision de Facturacion',.T.},{'Invoicing Commission',.T.},{'@E 9,999,999,999,999,999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'16',.T.},{'NUR_CGRUPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Grupo TS',.T.},{'Cod Grupo TS',.T.},{'TS Group Cd',.T.},{'Cód Grupo de Time Sheet',.T.},{'Cod Grupo de Time Sheet',.T.},{'Time Sheet Group Code',.T.},{'',.T.},{"ExistCpo('NTM',M->NUR_CGRUPO,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NTM',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'17',.T.},{'NUR_DGRUPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Grupo TS',.T.},{'Des Grupo TS',.T.},{'TS Group Des',.T.},{'Desc Grupo de Time Sheet',.T.},{'Desc Grupo de Time Sheet',.T.},{'Time Sheet Group Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NTM' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NTM' + DUPLAS  + ')+NUR->NUR_CGRUPO,' + DUPLAS  + 'NTM_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NTM",1,xFilial("NTM")+NUR->NUR_CGRUPO,"NTM_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'18',.T.},{'NUR_QTDCOR',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Dias Corte',.T.},{'Dias Corte',.T.},{'Days Cut',.T.},{'Qtd Dias Corte Time Sheet',.T.},{'Ctd Dias Corte Time Sheet',.T.},{'Numb. Days Cut Time Sheet',.T.},{'@E 9,999,999,999,999,999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'19',.T.},{'NUR_HRCOR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora Corte',.T.},{'Hora Corte',.T.},{'Time Cut',.T.},{'Hora de Corte Time Sheet',.T.},{'Hora de Corte Time Sheet',.T.},{'Time Cut Time Sheet',.T.},{'99:99',.T.},{'AtVldHora(M->NUR_HRCOR)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'20',.T.},{'NUR_CASOEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Manipula enc',.T.},{'Manipula enc',.T.},{'Handle Close',.T.},{'Manipula Em Caso Encerrad',.T.},{'Manipula En Caso Finaliza',.T.},{'Handle if Closed Case',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'21',.T.},{'NUR_PERIOD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Manipula cor',.T.},{'Manipula cor',.T.},{'Handle Court',.T.},{'Manipula Após Corte',.T.},{'Manipula tras Corte',.T.},{'Handle after Court',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'22',.T.},{'NUR_PERINC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Inclui corte',.T.},{'Incl. corte',.T.},{'Add Court',.T.},{'Permite Inc Após Corte',.T.},{'Permite Inc tras Corte',.T.},{'Allow Adding after Court',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'23',.T.},{'NUR_PERALT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Altera corte',.T.},{'Modif corte',.T.},{'Edit Court',.T.},{'Permite Alt Após Corte',.T.},{'Permite Modif Tras Corte',.T.},{'Allow Editing after Court',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'24',.T.},{'NUR_PEREXC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Exclui corte',.T.},{'Borra corte',.T.},{'Delete Court',.T.},{'Permite Excl Após Corte',.T.},{'Permite Borrar Tras Corte',.T.},{'Allow Deleting aft. Court',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'25',.T.},{'NUR_SOCIO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sócio?',.T.},{'¿Socio?',.T.},{'Partner',.T.},{'Sócio?',.T.},{'¿Socio?',.T.},{'Partner',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUR',.T.},{'26',.T.},{'NUR_LCPRE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanc Pre-Fat',.T.},{'Reg Pre-Fact',.T.},{'ProForm.Entr',.T.},{'Permite Alt Lanc com Pre',.T.},{'Permite Modif Reg con Pre',.T.},{'Allow Chang. Entry w/ Pro',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'01',.T.},{'NUS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'02',.T.},{'NUS_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod Part',.T.},{'Empl.Code',.T.},{'Código do Participante',.T.},{'Codigo de Participante',.T.},{'Employee Code',.T.},{'',.T.},{"ExistCpo('NUR',M->NUS_CPART,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUR',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'03',.T.},{'NUS_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Inic',.T.},{'Ano-Mes Inic',.T.},{'Ini.Yr-Month',.T.},{'Ano-mês inicial (yyyy-mm)',.T.},{'Ano-mes inicial (aaaa-mm)',.T.},{'Initial yr-month(yyyy-mm)',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NUS")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'04',.T.},{'NUS_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Fim',.T.},{'Ano-Mes Fin',.T.},{'Fin.Yr-Month',.T.},{'Ano-mês final (yyyy-mm)',.T.},{'Ano-mes final (aaaa-mm)',.T.},{'Final yr-month (yyyy-mm)',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NUS")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NUS_AMINI"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'05',.T.},{'NUS_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Oficina',.T.},{'Office Code',.T.},{'Código do Escritório',.T.},{'Código de Oficina',.T.},{'Office Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NUS_CESCR,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'06',.T.},{'NUS_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Escrit',.T.},{'Desc Oficina',.T.},{'Office Descr',.T.},{'Descrição do Escritório',.T.},{'Descripcion de Oficina',.T.},{'Office Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NUS->NUS_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NS7",1,xFilial("NS7")+NUS->NUS_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'07',.T.},{'NUS_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Categ.Code',.T.},{'Código Da Categoria',.T.},{'Codigo de Categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NUS_CCAT,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'08',.T.},{'NUS_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Categ',.T.},{'Des Categ',.T.},{'Categ.Descr.',.T.},{'Descrição Da Categoria',.T.},{'Descripcion de Categoria',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NUS->NUS_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NUS->NUS_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'09',.T.},{'NUS_SOCIO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sócio?',.T.},{'¿Socio?',.T.},{'Partner',.T.},{'Sócio?',.T.},{'¿Socio?',.T.},{'Partner',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'10',.T.},{'NUS_HRDIAD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hr Dia Disp',.T.},{'Hr Dia Disp',.T.},{'Avail Day H',.T.},{'Horas por Dia Disponível',.T.},{'Horas por dia Disponible',.T.},{'Available Hours per Day',.T.},{'99:99',.T.},{'AtVldHora(M->NUS_HRDIAD)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'11',.T.},{'NUS_HRDIAB',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hr Dia Bloq',.T.},{'Hr Dia Bloq',.T.},{'Block Day H',.T.},{'Horas por Dia para Bloq',.T.},{'Horas por Dia para Bloq',.T.},{'Hours per Day for Block',.T.},{'99:99',.T.},{'AtVldHora(M->NUS_HRDIAB)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'12',.T.},{'NUS_ORDHIE',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hierarquia',.T.},{'Jerarquia',.T.},{'Hierarchy',.T.},{'Ordem Hierárquica',.T.},{'Orden Jerarquico',.T.},{'Hierachical Order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NURHIE',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUS',.T.},{'13',.T.},{'NUS_CC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Centro Custo',.T.},{'Centro Costo',.T.},{'Cost Center',.T.},{'Centro de Custo',.T.},{'Centro de Costo',.T.},{'Cost Center',.T.},{'@!',.T.},{'Ctb105Cc()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'01',.T.},{'NUT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'02',.T.},{'NUT_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contr.Code',.T.},{'Codigo do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'EXISTCPO(' + SIMPLES + 'NT0' + SIMPLES + ',M->NUT_CCONTR,1).AND.J70VACONTR(' + DUPLAS  + 'V' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUTNT0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'03',.T.},{'NUT_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Contrat',.T.},{'Desc Contrat',.T.},{'Contr.Desc',.T.},{'Descricao do contrato',.T.},{'Descripcion del contrato',.T.},{'Contract Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NUT->NUT_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NUT->NUT_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'04',.T.},{'NUT_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Cust.Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{"Vazio().Or.ExistCpo('SA1',M->NUT_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURSGNUT()',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J096VerCli()',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'05',.T.},{'NUT_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Unit Code',.T.},{'Codigo Loja',.T.},{'Codigo Tienda',.T.},{'Unit Code',.T.},{'@!',.T.},{"Vazio().Or.J096VLDCP('NUT_CLOJA')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURSGNUT()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J096VerCli()',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'06',.T.},{'NUT_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Cust.Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,JURSGNUT(), '')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'IIF(IsInCallStack(' + SIMPLES + 'JURA096' + SIMPLES + '),JA096RELA(' + DUPLAS  + 'NUT_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'07',.T.},{'NUT_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Codigo do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'Vazio().Or.(J96VldCaso().and.J96VldDsc())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf(!INCLUI,IIF(IsInCallStack('JURA070'),NVE->NVE_NUMCAS, ''), '' )",.T.},{'NVENUT',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J096WhenCs().AND.J096VerCli()',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'08',.T.},{'NUT_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(!INCLUI,JA96TIT(NUT->NUT_CCLIEN, NUT->NUT_CLOJA, NUT->NUT_CCASO),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA96TIT(NUT->NUT_CCLIEN, NUT->NUT_CLOJA, NUT->NUT_CCASO )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'09',.T.},{'NUT_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig revisor',.T.},{'Sig revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Reviser Acronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI,JA96DPART1( , "RD0_SIGLA" ),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA96DPART1( , "RD0_SIGLA" )',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'10',.T.},{'NUT_CPART1',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Revisor',.T.},{'Cod. Revisor',.T.},{'Rev.Code',.T.},{'Cod. Revisor',.T.},{'Cod. Revisor',.T.},{'Revisor Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIf(!Inclui,JA96DPART1( , "RD0_CODIGO" ),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA96DPART1( , "RD0_CODIGO" )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUT',.T.},{'11',.T.},{'NUT_DPART1',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome revisor',.T.},{'Nombre revis',.T.},{'Rev.Name',.T.},{'Nome do revisor',.T.},{'Nombre del revisor',.T.},{'Revisor Name',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIf(!Inclui,JA96DPART1(),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA96DPART1()',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'01',.T.},{'NUU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'02',.T.},{'NUU_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Customer cd',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer code',.T.},{'@!',.T.},{"ExistCpo('SA1',M->NUU_CCLIEN,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'03',.T.},{'NUU_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'04',.T.},{'NUU_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'05',.T.},{'NUU_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes Inic',.T.},{'Ano-Mes Inic',.T.},{'St Year-Mon',.T.},{'Ano-mes inicial (yyyy-mm)',.T.},{'Ano-mes inicial (yyyy-mm)',.T.},{'Start Year-Month yyyy-mm',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NUU")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'06',.T.},{'NUU_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes Fim',.T.},{'Ano-Mes Fin',.T.},{'End Year-Mon',.T.},{'Ano-mes final (yyyy-mm)',.T.},{'Ano-mes final (yyyy-mm)',.T.},{'End Year-Month yyyy-mm',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NUU")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NUU_AMINI"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'07',.T.},{'NUU_CTABH',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tab Honor',.T.},{'Tab Honor',.T.},{'Fee Table',.T.},{'Tabela de Honorarios',.T.},{'Tabla de Honorarios',.T.},{'Fee Table',.T.},{'',.T.},{'JURA070VL1()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRF',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'08',.T.},{'NUU_DTABH',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tab Hon',.T.},{'Desc Tab Hon',.T.},{'Fee Tb Desc',.T.},{'Desc Tab Honorarios',.T.},{'Desc Tab Honorarios',.T.},{'Fee Table Desc.',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRF',1,xFilial('NRF')+NUU->NUU_CTABH,'NRF_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRF',1,xFilial('NRF')+NUU->NUU_CTABH,'NRF_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'09',.T.},{'NUU_CTABS',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Tab Servicos',.T.},{'Tab Servicio',.T.},{'Serv. Table',.T.},{'Tabela de Servicos',.T.},{'Tabla de Servicios',.T.},{'Service Table',.T.},{'',.T.},{"ExistCpo('NRE',M->NUU_CTABS,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRE',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'10',.T.},{'NUU_DTABS',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Tab Serv',.T.},{'Des Tab Serv',.T.},{'Serv Tab Des',.T.},{'Desc Tab de Servicos',.T.},{'Desc Tab de Servicios',.T.},{'Service Table Desc.',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRE' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRE' + DUPLAS  + ')+NUU->NUU_CTABS,' + DUPLAS  + 'NRE_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRE",1,XFILIAL("NRE")+NUU->NUU_CTABS,"NRE_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'11',.T.},{'NUU_TPHORA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Vlr H',.T.},{'Tipo Vlr H',.T.},{'Hour Vl Type',.T.},{'Tipo do Valor Hora',.T.},{'Tipo deValor Hora',.T.},{'Hour Value Type',.T.},{'',.T.},{'Pertence("12").OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fixo;2=Limite',.T.},{'1=Fijo;2=Limite',.T.},{'1=Fixed;2=Limit',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'12',.T.},{'NUU_VLHORA',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NUU_TPHORA"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'13',.T.},{'NUU_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escri',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Código Escritório',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NUU_CESCR,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'14',.T.},{'NUU_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome escrit',.T.},{'Nombre ofici',.T.},{'Firm Name',.T.},{'Nome do escritório',.T.},{'Nombre de oficina',.T.},{'Firm Name',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NS7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NS7' + DUPLAS  + ')+NUU->NUU_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NS7",1,XFILIAL("NS7")+NUU->NUU_CESCR,"NS7_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'15',.T.},{'NUU_CAREAJ',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod area jur',.T.},{'Cod area jur',.T.},{'Leg.Seg.Cd.',.T.},{'Cod area juridica',.T.},{'Cod area juridica',.T.},{'Legal Segment Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NRB',M->NUU_CAREAJ,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB2',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'16',.T.},{'NUU_DAREAJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc área',.T.},{'Desc area',.T.},{'Seg. Desc.',.T.},{'Descrição da área',.T.},{'Descripcion de area',.T.},{'Segment Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRB' + DUPLAS  + ')+NUU->NUU_CAREAJ,' + DUPLAS  + 'NRB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRB",1,xFilial("NRB")+NUU->NUU_CAREAJ,"NRB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'17',.T.},{'NUU_CSUBAR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod subarea',.T.},{'Cod subarea',.T.},{'Subseg. Code',.T.},{'Cod subarea juridica',.T.},{'Cod subarea juridica',.T.},{'Legal Subsegment Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('NRL',M->NUU_CSUBAR,1).AND.(JURNRLV('NUUDETAIL','NUU_CSUBAR','','',FWFLDGET('NUU_CAREAJ'))))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRL2',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUU',.T.},{'18',.T.},{'NUU_DSUBAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc subárea',.T.},{'Desc subarea',.T.},{'Subarea Desc',.T.},{'Descrição da subárea',.T.},{'Descripc. de subarea',.T.},{'Subarea Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRL' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRL' + DUPLAS  + ')+NUU->NUU_CSUBAR,' + DUPLAS  + 'NRL_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRL",1,xFilial("NRL")+NUU->NUU_CSUBAR,"NRL_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'01',.T.},{'NUV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'02',.T.},{'NUV_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'ExistChav("NUV",M->NUV_COD,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NUV","NUV_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'03',.T.},{'NUV_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Leg.Sub.Code',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NUV_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURA166PROC()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'04',.T.},{'NUV_USUALT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Alter',.T.},{'Usu Modif',.T.},{'Chang.User',.T.},{'Usuario Alt Proc Encerrad',.T.},{'Usuario Mod Proc Cerrad',.T.},{'Closed Proc. Chang User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'05',.T.},{'NUV_DTALT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alteracao',.T.},{'Fc Modific.',.T.},{'Chg. Date',.T.},{'Dt Alt Processo Encerrado',.T.},{'Fc Mod Proceso Cerrado',.T.},{'Closed Process Change Dt.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'06',.T.},{'NUV_CMOTIV',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Motivo',.T.},{'Cod Motivo',.T.},{'Reason Code',.T.},{'Codigo Motivo Alteracao',.T.},{'Codigo Motivo Modificacio',.T.},{'Change Reason Code',.T.},{'',.T.},{"(ExistCpo('NQX',M->NUV_CMOTIV,1).AND.JurVldRest('NQX',M->NUV_CMOTIV)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQX',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'07',.T.},{'NUV_DMOTIV',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Motivo',.T.},{'Desc Motivo',.T.},{'Reason Desc.',.T.},{'Descrição Motivo',.T.},{'Descripcion Motivo',.T.},{'Reason Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQX',1,XFILIAL('NQX')+NUV->NUV_CMOTIV,'NQX_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQX',1,xFilial('NQX')+NUV->NUV_CMOTIV,'NQX_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUV',.T.},{'08',.T.},{'NUV_JUSTIF',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Justificativ',.T.},{'Justificativ',.T.},{'Justif.',.T.},{'Justificativa',.T.},{'Justificativa',.T.},{'Justification',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'01',.T.},{'NUW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'02',.T.},{'NUW_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Cóodigo Exc Tab Honor Cat',.T.},{'Codigo Exc Tab Honor Cat',.T.},{'Cat Fee Tb Surplus Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NUW","NUW_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'03',.T.},{'NUW_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód cliente',.T.},{'Cod cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo do cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'04',.T.},{'NUW_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód loja',.T.},{'Cod tienda',.T.},{'Store Code',.T.},{'Código da loja do cliente',.T.},{'Codigo de tienda de clien',.T.},{"Client's Store Code",.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'05',.T.},{'NUW_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód caso',.T.},{'Cod caso',.T.},{'Case Code',.T.},{'Código do caso',.T.},{'Codigo de caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'06',.T.},{'NUW_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Ini',.T.},{'Ano-Mes Ini',.T.},{'Start Yr-Mon',.T.},{'Ano-Mês Inicial',.T.},{'Ano-Mes Inicial',.T.},{'Start Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NUW")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'07',.T.},{'NUW_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mês Fim',.T.},{'Ano-Mes Fin',.T.},{'End Yr-Mon',.T.},{'Ano-Mês Fim',.T.},{'Ano-Mes Fim',.T.},{'End Year-Month',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NUW")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'08',.T.},{'NUW_CCAT',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód categ',.T.},{'Cod categ',.T.},{'Categ. Code',.T.},{'Código da categoria',.T.},{'Codigo de categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistCpo('NRN',M->NUW_CCAT,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRN',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'09',.T.},{'NUW_DCAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Categ',.T.},{'Des Categ',.T.},{'Categ.Descr.',.T.},{'Descrição da categoria',.T.},{'Descripcion de categoria',.T.},{'Category description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NUW->NUW_CCAT,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NUW->NUW_CCAT,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'10',.T.},{'NUW_VALOR1',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr original',.T.},{'Vlr original',.T.},{'Original Val',.T.},{'Valor original categoria',.T.},{'Valor original categoria',.T.},{'Category original value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'11',.T.},{'NUW_REGRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Regra',.T.},{'Regla',.T.},{'Rule',.T.},{'Regra para ajuste',.T.},{'Regla para ajuste',.T.},{'Adjustment rule',.T.},{'',.T.},{'Pertence("123").And.J70ValNeg("NUW_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(247) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Percentual;2=Soma;3=Fixo',.T.},{'1=Porcentaje;2=Suma;3=Fijo',.T.},{'1=Percentage;2=Sum;3=Fixed',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'12',.T.},{'NUW_VALOR2',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Ajuste',.T.},{'Vlr Ajuste',.T.},{'Value to Adj',.T.},{'Valor  Para Ajustar',.T.},{'Valor para ajustar',.T.},{'Value to adjust',.T.},{'@E 9,999,999,999,999.99',.T.},{'J70ValNeg("NUW_VALOR2")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUW',.T.},{'13',.T.},{'NUW_VALOR3',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr ajustado',.T.},{'Vlr ajustado',.T.},{'Adjusted Val',.T.},{'Valor ajustado da categ',.T.},{'Valor ajustado de categ',.T.},{'Categ. adjusted value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'01',.T.},{'NUX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'02',.T.},{'NUX_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'03',.T.},{'NUX_FUNCAO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Função',.T.},{'Funcion',.T.},{'Function',.T.},{'Nome da Função',.T.},{'Nombre de la Funcion',.T.},{'Function Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'04',.T.},{'NUX_CODGRP',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Agrupamento',.T.},{'Codigo de la Agrupacion',.T.},{'Grouping Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'05',.T.},{'NUX_SEQ',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Sequência',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequência de Apresentação',.T.},{'Secuencia de Presentacion',.T.},{'Presentation Sequence',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'06',.T.},{'NUX_GRUPO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Agrupamento',.T.},{'Agrupacion',.T.},{'Grouping',.T.},{'Nome do Agrupamento',.T.},{'Nombre de la Agrupacion',.T.},{'Grouping Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'07',.T.},{'NUX_GRUENG',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Agrp. Inglês',.T.},{'Agrp. Ingles',.T.},{'Eng. Group.',.T.},{'Nome Agrupamento Inglês',.T.},{'Nombre Agrupacion Ingles',.T.},{'English Grouping Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'08',.T.},{'NUX_GRUSPA',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Agrp. Espanh',.T.},{'Agrp. Espano',.T.},{'Spa. Group.',.T.},{'Nome Agrupamento Espanhol',.T.},{'Nombre Agrupacion Espanol',.T.},{'Spanish Grouping Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUX',.T.},{'09',.T.},{'NUX_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo Agrupamento',.T.},{'Tipo Agrupacion',.T.},{'Grouping Type',.T.},{'@!',.T.},{'Pertence( "12" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Agrupamento;2=Separador',.T.},{'1=Agrupacion;2=Separador',.T.},{'1=Grouping; 2=Separator',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'01',.T.},{'NUY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'02',.T.},{'NUY_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'03',.T.},{'NUY_FUNCAO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Função',.T.},{'Funcion',.T.},{'Function',.T.},{'Nome da Função',.T.},{'Nombre de la Funcion',.T.},{'Function Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'04',.T.},{'NUY_CODGRP',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Agrupamento',.T.},{'Agrupacion',.T.},{'Grouping',.T.},{'Código do Agrupamento',.T.},{'Codigo de la Agrupacion',.T.},{'Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'05',.T.},{'NUY_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Descrição do Campo',.T.},{'Descripcion del Campo',.T.},{'Field Description',.T.},{'@!',.T.},{'JurExistSX3(M->NUY_CAMPO,.T.).AND.JUR118VAL(M->NUY_CAMPO)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3B',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'06',.T.},{'NUY_DESC',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Campo',.T.},{'Descripcion Campo',.T.},{'Field Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NUY->NUY_CAMPO, 'X3_TITULO' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUY',.T.},{'07',.T.},{'NUY_FOLDER',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Pasta',.T.},{'Carpeta',.T.},{'Folder',.T.},{'Pasta',.T.},{'Carpeta',.T.},{'Folder',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SXA', 1, SX3->X3_ARQUIVO + SX3->X3_FOLDER, 'XA_DESCRIC' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUZ',.T.},{'01',.T.},{'NUZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUZ',.T.},{'02',.T.},{'NUZ_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'@!',.T.},{'(JurExistSX3(M->NUZ_CAMPO) .AND. JA158VlNUZ())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NUZ',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'0',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUZ',.T.},{'03',.T.},{'NUZ_DESCPO',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Campo',.T.},{'Descripcion Campo',.T.},{'Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, RETTITLE( NUZ->NUZ_CAMPO ), '' )",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle(NUZ->NUZ_CAMPO)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUZ',.T.},{'04',.T.},{'NUZ_CTAJUR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Assunto',.T.},{'Cod Tema',.T.},{'Subject Code',.T.},{'Codigo Tipo de Assunto',.T.},{'Codigo Tipo de Tema',.T.},{'Subject Type Code',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NYB", M->NUZ_CTAJUR) .AND. ExistChav("NUZ", M->NUZ_CAMPO + M->NUZ_CTAJUR, 1))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NUZ',.T.},{'05',.T.},{'NUZ_DTAJUR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Assunto',.T.},{'Desc Tema',.T.},{'Subject Desc',.T.},{'Descricao Tipo Assunto',.T.},{'Descripcion Tipo Tema',.T.},{'Subject Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI, POSICIONE(' + DUPLAS  + 'NYB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ') + NUZ->NUZ_CTAJUR, ' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NYB", 1, xFilial("NYB") + NUZ->NUZ_CTAJUR, "NYB_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NU0','1','NU0_FILIAL+NU0_CCARGO','Cód. Cargo','Cod. Cargo','Position Cd.','S','','','S'} )
aAdd( aSIX, {'NU0','2','NU0_FILIAL+NU0_CCLIEN+NU0_CLOJA','Cód. Cliente + Cód. Loja','Cod. Cliente + Cod. Tienda','Customer Cd. + Store Code','S','','','S'} )
aAdd( aSIX, {'NU1','1','NU1_FILIAL+NU1_CTAB+NU1_COD','Tab Serviços + Código','Tab Servicio + Codigo','Service Tb. + Code','S','','','S'} )
aAdd( aSIX, {'NU1','2','NU1_FILIAL+NU1_CTAB','Tab Serviços','Tab Servicio','Service Tb.','S','','','N'} )
aAdd( aSIX, {'NU2','1','NU2_FILIAL+NU2_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NU2','2','NU2_FILIAL+NU2_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NU3','1','NU3_FILIAL+NU3_CCREDE+NU3_LOJA+NU3_CCOMAR','Cod Esc Cred + Loja + Cod Comarca','Cod Ofic Aut + Tienda + Cod. Jurisdi','Accr Firm Cd + Store + Jud.Dis.Code','S','','','S'} )
aAdd( aSIX, {'NU4','1','NU4_FILIAL+NU4_COD','Cod Notas','Cod Notas','Invoice Cd','S','','','S'} )
aAdd( aSIX, {'NU4','2','NU4_FILIAL+NU4_NUMNOT','Numero Nota','Numero Fact','Invoice No','S','','NUMNOTA','S'} )
aAdd( aSIX, {'NU5','1','NU5_FILIAL+NU5_CFORNE+NU5_LFORNE+NU5_CTCONT','Cod Fornec + Loja Fornce + Cod Tipo Con','Cod Proveed + Tienda Prove + Cod Tipo Con','Supplier Cd + Sup. Store + Co Tp Cd','S','','','S'} )
aAdd( aSIX, {'NU6','1','NU6_FILIAL+NU6_CNOTA+NU6_COD','Cód Nota + Cod Desdobra','Cod Factura + Cod Desdobla','Invoice Code + Breakd. Code','S','','','S'} )
aAdd( aSIX, {'NU7','1','NU7_FILIAL+NU7_COD','Código','Codigo','Code','S','','NU7','N'} )
aAdd( aSIX, {'NU8','1','NU8_FILIAL+NU8_CFUNC+NU8_CCLIEN+NU8_CLOJA','Cod. Funcao + Cod. Cliente + Cod. Loja','Cod. Funcion + Cod. Cliente + Cod. Tienda','Function Cd. + Cust. Code + Store Code','S','','','S'} )
aAdd( aSIX, {'NU9','1','NU9_FILIAL+NU9_CCLIEN+NU9_CLOJA+NU9_CPART+NU9_CTIPO','Cód cliente + Cód loja + Cód part + Cód tipo ori','Cod cliente + Cod tienda + Cód part + Cod tipo ori','Cust. code + Unit code + Part. code + Orig. tp cd','S','','','S'} )
aAdd( aSIX, {'NUA','1','NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL','Cód cliente + Cód loja + Cód tipo','Cod cliente + Cod tienda + Cod tipo','Cust. code + Unit code + Type Code','S','','','S'} )
aAdd( aSIX, {'NUB','1','NUB_FILIAL+NUB_CCLIEN+NUB_CLOJA+NUB_CTPATI','Cód cliente + Cód loja + Cód Tip Ativ','Cód Cliente + Cod tienda + Cod Tip Acti','Cust. Code + Store Code + Activ Tp Cd','S','','','N'} )
aAdd( aSIX, {'NUC','1','NUC_FILIAL+NUC_CCLIEN+NUC_CLOJA+NUC_CTPDES','Cód cliente + Cód loja + Cód tip desp','Cod cliente + Cod tienda + Cod tip gast','Customer Cd. + Store Code + Exp Tp Code','S','','','S'} )
aAdd( aSIX, {'NUD','1','NUD_FILIAL+NUD_CCLIEN+NUD_CLOJA+NUD_CPART+NUD_CTPORI+NUD_AMINI+NUD_AMFIM','Cód cliente + Cód loja + Cód part + Cód tipo ori + Ano mes inic + Ano','Cod cliente + Cod loja + Cod part + Cod tipo ori + Ano mes inic + Ano','Client Code + Store Code + Partic. Code + Orig Tp Code + Ini. Year Mo','S','','','S'} )
aAdd( aSIX, {'NUE','1','NUE_FILIAL+NUE_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUE','2','NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CPREFT','Cód Cliente + Cód Loja + Cód Caso + Cód Pré-Fat','Cod Cliente + Cod. Tienda + Cod Caso + Cod Prefact','Customer Cd + Store Code + Case Code + PF Inv Cd','S','','','N'} )
aAdd( aSIX, {'NUE','3','NUE_FILIAL+NUE_CPREFT','Cód Pré-Fat','Cod Prefact','PF Inv Cd','S','','','S'} )
aAdd( aSIX, {'NUE','4','NUE_FILIAL+NUE_COD+NUE_SITUAC','Código + Situação','Codigo + Situacion','Code + Status','S','','','S'} )
aAdd( aSIX, {'NUE','5','NUE_FILIAL+NUE_COD+NUE_COBRAR','Código + Cobrar?','Codigo + Cobrar','Code + Collect?','S','','','S'} )
aAdd( aSIX, {'NUE','6','NUE_FILIAL+NUE_CCASO+NUE_CCLIEN+DTOS(NUE_DATATS)+NUE_CLOJA+NUE_CLTAB+NUE_COBRAR+NUE_SITUAC','Cód Caso + Cód Cliente + Data + Cód Loja + Cód Lanç Tab + Cobrar? + Si','Cod Caso + Cod Cliente + Fecha + Cod. Tienda + Cod. As.Ctrl + Cobrar +','Case Code + Customer Cd + Date + Store Code + Fix Entry Cd + Collect?','S','','','S'} )
aAdd( aSIX, {'NUE','7','NUE_FILIAL+NUE_COD+DTOS(NUE_DATATS)+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CPART2','Código + Data + Cód Cliente + Cód Loja + Cód Caso + Cód Part Rev','Codigo + Fecha + Cod Cliente + Cod. Tienda + Cod Caso + Cod Part Rev','Code + Date + Customer Cd + Store Code + Case Code + Rev Part Cd','S','','','S'} )
aAdd( aSIX, {'NUE','8','NUE_FILIAL+NUE_CPREFT+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CATIVI+NUE_COBRAR+NUE_SITUAC','Cód Pré-Fat + Cód Cliente + Cód Loja + Cód Caso + Cód Ativi + Cobrar?','Cod Prefact + Cod Cliente + Cod. Tienda + Cod Caso + Cod Activ + Cobra','PF Inv Cd + Customer Cd + Store Code + Case Code + Activ Code + Collec','S','','','N'} )
aAdd( aSIX, {'NUE','9','NUE_FILIAL+NUE_CCASO','Cód Caso','Cod Caso','Case Code','S','','','S'} )
aAdd( aSIX, {'NUE','A','NUE_FILIAL+NUE_CGRPCL+NUE_CCLIEN+NUE_CLOJA','Cód Grp Cli + Cód Cliente + Cód Loja','Cod Grp Cli + Cod Cliente + Cod. Tienda','Cust Grp Cd + Customer Cd + Store Code','S','','','S'} )
aAdd( aSIX, {'NUE','B','NUE_FILIAL+NUE_OK+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO','Marca OK + Cód Cliente + Cód Loja + Cód Caso','Marca OK + Cod Cliente + Cod. Tienda + Cod Caso','Select OK + Customer Cd + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NUE','C','NUE_FILIAL+NUE_CCASO+DTOS(NUE_DATATS)+NUE_CPART2','Cód Caso + Data + Cód Part Rev','Cod Caso + Fecha + Cod Part Rev','Case Code + Date + Rev Part Cd','S','','','S'} )
aAdd( aSIX, {'NUE','D','NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+DTOS(NUE_DATATS)+NUE_CPART2','Cód Cliente + Cód Loja + Cód Caso + Data + Cód Part Rev','Cod Cliente + Cod. Tienda + Cod Caso + Fecha + Cod Part Rev','Customer Cd + Store Code + Case Code + Date + Rev Part Cd','S','','','S'} )
aAdd( aSIX, {'NUF','1','NUF_FILIAL+NUF_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUG','1','NUG_FILIAL+NUG_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUG','2','NUG_FILIAL+NUG_CWO','Cód WO','Cod WO','WO Cd','S','','','S'} )
aAdd( aSIX, {'NUH','1','NUH_FILIAL+NUH_COD+NUH_LOJA','Cód cliente + Cód loja','Cod cliente + Cod tienda','Cód Customer + Unit Code','S','','','N'} )
aAdd( aSIX, {'NUI','1','NUI_FILIAL+NUI_COD','Cód. Sequenc','Cod Secuenc.','Seq.Code','S','','','S'} )
aAdd( aSIX, {'NUI','2','NUI_FILIAL+NUI_CCLIEN+NUI_CLOJA+NUI_NUMCAS+NUI_PARC','Cód cliente + Cód loja + Cód caso + Cód Parcela','Cod cliente + Cod Tienda + Cod caso + Cod cuota','Cust.Code + Unit Code + Case Code + Inst.Code','S','','','S'} )
aAdd( aSIX, {'NUJ','1','NUJ_FILIAL+NUJ_CCLIEN+NUJ_CLOJA+NUJ_NUMCAS+NUJ_COD','Cod cliente + Cod loja + Cod caso + Codigo','Cod cliente + Cod tienda + Cod caso + Codigo','Client Code + Store Code + Case Code + Code','S','','','S'} )
aAdd( aSIX, {'NUK','1','NUK_FILIAL+NUK_CCLIEN+NUK_NUMCAS+NUK_CPART+NUK_CTIPO','Cód cliente + Cód caso + Cód Part + Cód tipo ori','Cod cliente + Cod caso + Cod Part + Cod tipo ori','Customer cd + Case Code + Empl.Code + Ori.type cod','S','','','S'} )
aAdd( aSIX, {'NUK','2','NUK_FILIAL+NUK_CCLIEN+NUK_CLOJA+NUK_NUMCAS','Cód cliente + Cód loja + Cód caso','Cod cliente + Cod tienda + Cod caso','Customer cd + Store Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NUK','3','NUK_FILIAL+NUK_CCLIEN+NUK_CLOJA+NUK_NUMCAS+NUK_COD','Cód cliente + Cód loja + Cód caso + Código','Cod cliente + Cod tienda + Cod caso + Codigo','Customer cd + Store Code + Case Code + Code','S','','','N'} )
aAdd( aSIX, {'NUL','1','NUL_FILIAL+NUL_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUL','2','NUL_FILIAL+NUL_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NUM','1','NUM_FILIAL+NUM_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUM','2','NUM_FILIAL+NUM_DOC','Documento','Documento','Document','S','','','S'} )
aAdd( aSIX, {'NUM','3','NUM_FILIAL+NUM_ENTIDA+NUM_CENTID','Entidade + Cod.Entidade','Entidad + Cod.Entidad','Entity + Entity Code','S','','','N'} )
aAdd( aSIX, {'NUM','4','NUM_FILIAL+NUM_DOC+NUM_ENTIDA+NUM_CENTID','Documento + Entidade + Cod.Entidade','Documento + Entidad + Cod.Entidad','Document + Entity + Entity Code','S','','','N'} )
aAdd( aSIX, {'NUN','1','NUN_FILIAL+NUN_CAJURI','Cod Assunto','Cod Asunto','Subject Code','S','','','S'} )
aAdd( aSIX, {'NUN','2','NUN_FILIAL+NUN_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUO','1','NUO_FILIAL+NUO_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUP','1','NUP_FILIAL+NUP_CPEDRH','Cod. Pedido','Cod. Pedido','Order Code','S','','','S'} )
aAdd( aSIX, {'NUP','2','NUP_FILIAL+NUP_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUP','3','NUP_FILIAL+NUP_CTPDOC','Cod Doc','Cod Doc','Doc Code','S','','','S'} )
aAdd( aSIX, {'NUQ','1','NUQ_FILIAL+NUQ_CAJURI','Cód Ass Jur','Cod As Jurid','Leg Sub Code','S','','','S'} )
aAdd( aSIX, {'NUQ','2','NUQ_FILIAL+NUQ_CAJURI+NUQ_INSATU','Cód Ass Jur + Instân Atual','Cod As Jurid + Inst. Actual','Leg Sub Code + Current Inst','S','','','N'} )
aAdd( aSIX, {'NUQ','3','NUQ_FILIAL+NUQ_NUMPRO+NUQ_CAJURI+NUQ_INSATU','Núm Processo + Cód Ass Jur + Instân Atual','Num Proceso + Cod As Jurid + Inst. Actual','Process Numb + Leg Sub Code + Current Inst','S','','','N'} )
aAdd( aSIX, {'NUQ','4','NUQ_FILIAL+NUQ_CCORRE+NUQ_LCORRE+NUQ_CADVOG','Cód Corresp + Loja + Cód Advogado','Cod Corresp + Tienda + Cod Abogado','Corresp Code + Store + Lawyer Code','S','','','N'} )
aAdd( aSIX, {'NUQ','5','NUQ_FILIAL+NUQ_CAJURI+NUQ_COD','Cód Ass Jur + Código','Cod As Jurid + Codigo','Leg Sub Code + Code','S','','','N'} )
aAdd( aSIX, {'NUR','1','NUR_FILIAL+NUR_CPART','Cód Particip','Cod Particip','Part.Code','S','','','S'} )
aAdd( aSIX, {'NUR','2','NUR_FILIAL+NUR_APELI','Apelido','Apodo','Nickname','S','','','N'} )
aAdd( aSIX, {'NUR','3','NUR_FILIAL+NUR_ORDHIE','Hierarquia','Jerarquia','Hierarchy','S','','','S'} )
aAdd( aSIX, {'NUR','4','NUR_FILIAL+NUR_CHAPA','Chapa','Matricula','Registration','S','','','S'} )
aAdd( aSIX, {'NUS','1','NUS_FILIAL+NUS_CPART+NUS_AMINI','Cód Part + Ano-Mês Inic','Cod Part + Ano-Mes Inic','Empl.Code + Ini.Yr-Month','S','','','S'} )
aAdd( aSIX, {'NUS','2','NUS_FILIAL+NUS_CPART','Cód Part','Cod Part','Empl.Code','S','','','N'} )
aAdd( aSIX, {'NUS','3','NUS_FILIAL+NUS_CPART+NUS_AMINI+NUS_AMFIM+NUS_CCAT','Cód Part + Ano-Mês Inic + Ano-Mês Fim + Cód Categ','Cod Part + Ano-Mes Inic + Ano-Mes Fin + Cod Categ','Empl.Code + Ini.Yr-Month + Fin.Yr-Month + Categ.Code','S','','','N'} )
aAdd( aSIX, {'NUT','1','NUT_FILIAL+NUT_CCONTR+NUT_CCASO','Cod Contrato + Cod Caso','Cod Contrato + Cod Caso','Contr.Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NUT','2','NUT_FILIAL+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO','Cod Cliente + Cod Loja + Cod Caso','Cod Cliente + Cod Tienda + Cod Caso','Cust.Code + Unit Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NUT','3','NUT_FILIAL+NUT_CCONTR+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO','Cod Contrato + Cod Cliente + Cod Loja + Cod Caso','Cod Contrato + Cod Cliente + Cod Tienda + Cod Caso','Contr.Code + Cust.Code + Unit Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NUU','1','NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO+NUU_AMINI+NUU_AMFIM','Cód cliente + Cód loja + Cód caso + Ano-Mes Inic + Ano-Mes Fim','Cod cliente + Cod tienda + Cod caso + Ano-Mes Inic + Ano-Mes Fin','Customer cd + Store Code + Case Code + St Year-Mon + End Year-Mon','S','','','S'} )
aAdd( aSIX, {'NUU','2','NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO','Cód cliente + Cód loja + Cód caso','Cod cliente + Cod tienda + Cod caso','Customer cd + Store Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NUU','3','NUU_FILIAL+NUU_CCLIEN+NUU_CLOJA+NUU_CCASO+NUU_AMINI+NUU_AMFIM+NUU_CTABH','Cód cliente + Cód loja + Cód caso + Ano-Mes Inic + Ano-Mes Fim + Tab H','Cod cliente + Cod tienda + Cod caso + Ano-Mes Inic + Ano-Mes Fin + Tab','Customer cd + Store Code + Case Code + St Year-Mon + End Year-Mon + Fe','S','','','N'} )
aAdd( aSIX, {'NUV','1','NUV_FILIAL+NUV_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NUV','2','NUV_FILIAL+NUV_CAJURI','Cod Ass Jur','Cod As Jur','Leg.Sub.Code','S','','','S'} )
aAdd( aSIX, {'NUW','1','NUW_FILIAL+NUW_CCLIEN+NUW_CLOJA+NUW_CCASO+NUW_CCAT+NUW_AMINI+NUW_AMFIM','Cód cliente + Cód loja + Cód caso + Cód categ + Ano-Mês Ini + Ano-Mês','Cod cliente + Cod tienda + Cod caso + Cod categ + Ano-Mes Ini + Ano-Me','Client Code + Store Code + Case Code + Categ. Code + Start Yr-Mon + En','S','','','S'} )
aAdd( aSIX, {'NUW','2','NUW_FILIAL+NUW_CCLIEN+NUW_CLOJA+NUW_CCASO','Cód cliente + Cód loja + Cód caso','Cod cliente + Cod tienda + Cod caso','Client Code + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NUW','3','NUW_FILIAL+NUW_CCLIEN+NUW_CLOJA+NUW_CCASO+NUW_COD','Cód cliente + Cód loja + Cód caso + Codigo','Cod cliente + Cod tienda + Cod caso + Codigo','Client Code + Store Code + Case Code + Code','S','','','N'} )
aAdd( aSIX, {'NUW','4','NUW_FILIAL+NUW_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NUX','1','NUX_FILIAL+NUX_TABELA+NUX_FUNCAO+NUX_CODGRP','Tabela + Função + Código','Tabla + Funcion + Codigo','Table + Function + Code','S','','','S'} )
aAdd( aSIX, {'NUX','2','NUX_FILIAL+NUX_TABELA+NUX_FUNCAO+NUX_SEQ','Tabela + Função + Sequência','Tabla + Funcion + Secuencia','Table + Function + Sequence','S','','','S'} )
aAdd( aSIX, {'NUY','1','NUY_FILIAL+NUY_TABELA+NUY_FUNCAO+NUY_CODGRP+NUY_CAMPO','Tabela + Função + Agrupamento + Campo','Tabla + Funcion + Agrupacion + Campo','Table + Function + Grouping + Field','S','','','S'} )
aAdd( aSIX, {'NUZ','1','NUZ_FILIAL+NUZ_CTAJUR+NUZ_CAMPO','Cod Assunto + Campo','Cod Tema + Campo','Subject Code + Field','S','','','S'} )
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

aAdd( aSX7, {'NU0_CCLIEN','001','SA1->A1_NOME','NU0_DCLIEN','P','S','SA1',1,"xFilial('SA1')+ FWFLDGET('NU0_CCLIEN')+Alltrim( FWFLDGET('NU0_CLOJA') )",'S',''} )
aAdd( aSX7, {'NU0_CLOJA','001','SA1->A1_NOME','NU0_DCLIEN','P','S','SA1',1,"xFilial('SA1')+ FWFLDGET('NU0_CCLIEN')+Alltrim( FWFLDGET('NU0_CLOJA') )",'S',''} )
aAdd( aSX7, {'NU1_CMOEDA','001','CTO->CTO_SIMB','NU1_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NU1_CMOEDA','S',''} )
aAdd( aSX7, {'NU1_CTIPO','001','NRK->NRK_DESC','NU1_DTIPO','P','S','NRK',1,'xFilial("NRK")+M->NU1_CTIPO','S',''} )
aAdd( aSX7, {'NU2_CESCRI','001','NS7->NS7_NOME','NU2_DESCRI','P','S','NS7',1,"xFilial('NS7')+M->NU2_CESCRI",'S',''} )
aAdd( aSX7, {'NU2_CFORNE','001','SA2->A2_NOME','NU2_DFORNE','P','S','SA2',1,"xFilial('SA2')+M->NU2_CFORNE",'S',''} )
aAdd( aSX7, {'NU2_CFORNE','002','SA2->A2_BANCO','NU2_BANCO','P','S','SA2',1,"xFilial('SA2')+M->NU2_CFORNE",'S',''} )
aAdd( aSX7, {'NU2_CFORNE','003','SA2->A2_AGENCIA','NU2_AGECIA','P','S','SA2',1,"xFilial('SA2')+M->NU2_CFORNE",'S',''} )
aAdd( aSX7, {'NU2_CFORNE','004','SA2->A2_NUMCON','NU2_CONTA','P','S','SA2',1,"xFilial('SA2')+M->NU2_CFORNE",'S',''} )
aAdd( aSX7, {'NU2_CFORNE','005','SA2->A2_CGC','NU2_CPF_CN','P','S','SA2',1,"xFilial('SA2')+M->NU2_CFORNE",'S',''} )
aAdd( aSX7, {'NU2_CPART','001','RD0->RD0_NOME','NU2_DPART','P','S','RD0',1,"xFilial('RD0')+M->NU2_CPART",'S',''} )
aAdd( aSX7, {'NU2_CTIPOE','001','NQV->NQV_DESC','NU2_DTIPOE','P','S','NQV',1,"xFilial('NQV')+M->NU2_CTIPOE",'S',''} )
aAdd( aSX7, {'NU3_CCOMAR','001','NQ6->NQ6_DESC','NU3_DCOMAR','P','S','NQ6',1,'xFilial("NQ6")+M->NU3_CCOMAR','S',''} )
aAdd( aSX7, {'NU4_CMOEDE','001','CTO->CTO_SIMB','NU4_DMOEDE','P','S','CTO',1,"xFilial('CTO')+M->NU4_CMOEDE",'S',''} )
aAdd( aSX7, {'NU4_CMOEHO','001','CTO->CTO_SIMB','NU4_DMOEHO','P','S','CTO',1,"xFilial('CTO')+M->NU4_CMOEHO",'S',''} )
aAdd( aSX7, {'NU4_VLRDES','001','FwFldGet("NU4_VLRHON")+FwFldGet("NU4_VLRDES")','NU4_VLRNOT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NU4_VLRHON','001','FwFldGet("NU4_VLRHON")+FwFldGet("NU4_VLRDES")','NU4_VLRNOT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NU5_CMOEDA','001','CTO->CTO_SIMB','NU5_DMOEDA','P','S','CTO',1,"xFilial('CTO')+M->NU5_CMOEDA",'S',''} )
aAdd( aSX7, {'NU5_CTCONT','001','NSQ->NSQ_DESC','NU5_DTCONT','P','S','NSQ',1,"xFilial('NSQ')+M->NU5_CTCONT",'S',''} )
aAdd( aSX7, {'NU5_CTCONT','002','NSQ->NSQ_CMOEDA','NU5_CMOEDA','P','','',0,'','S',''} )
aAdd( aSX7, {'NU5_CTCONT','003','NSQ->NSQ_VALOR','NU5_VALOR','P','','',0,'','S',''} )
aAdd( aSX7, {'NU6_CAJURI','001','NUQ->NUQ_NUMPRO','NU6_NUMPRO','P','S','NUQ',2,"xFilial('NUQ')+M->NU6_CAJURI+'1'",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','002',"xFilial('NT9')+M->NU6_CAJURI+'1'+'1'",'NU6_PATIVO','P','S','NT9',3,"xFilial('NT9')+M->NU6_CAJURI+'1'+'1'",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','003',"XFilial('NT9')+M->NU6_CAJURI+'2'+'1'",'NU6_PPASSI','P','S','NT9',3,"XFilial('NT9')+M->NU6_CAJURI+'2'+'1'",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','004','NSZ->NSZ_NUMCAS','NU6_NUMCAS','P','S','NSZ',1,"xFilial('NSZ')+M->NU6_CAJURI",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','005','NSZ->NSZ_CCLIEN','NU6_CCLIEN','P','S','NSZ',1,"xFilial('NSZ')+M->NU6_CAJURI",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','006','NSZ->NSZ_LCLIEN','NU6_LCLIEN','P','S','NSZ',1,"xFilial('NSZ')+M->NU6_CAJURI",'S',''} )
aAdd( aSX7, {'NU6_CAJURI','007','SA1->A1_NOME','NU6_DCLIEN','P','S','SA1',1,"xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN",'S',''} )
aAdd( aSX7, {'NU8_CCLIEN','001','SA1->A1_NOME','NU8_DCLIEN','P','S','SA1',1,"xFilial('SA1')+ FWFLDGET('NU8_CCLIEN')+Alltrim( FWFLDGET('NU8_CLOJA') )",'S',''} )
aAdd( aSX7, {'NU8_CLOJA','001','SA1->A1_NOME','NU8_DCLIEN','P','S','SA1',1,"xFilial('SA1')+ FWFLDGET('NU8_CCLIEN')+FWFLDGET('NU8_CLOJA')",'S',''} )
aAdd( aSX7, {'NU9_CPART','001','RD0->RD0_NOME','NU9_DPART','P','S','RD0',1,'xFilial("RD0")+M->NU9_CPART','S',''} )
aAdd( aSX7, {'NU9_CTIPO','001','NRI->NRI_DESC','NU9_DTIPO','P','S','NRI',1,'xFilial("NRI")+M->NU9_CTIPO','S',''} )
aAdd( aSX7, {'NU9_CTIPO','002','JA148ORIDT()','NU9_DTFIM','P','N','',0,'','S',''} )
aAdd( aSX7, {'NU9_DTINI','001','JA148ORIDT()','NU9_DTFIM','P','N','',0,'','S',''} )
aAdd( aSX7, {'NU9_SIGLA','001',"''",'NU9_DPART','P','N','',0,'','S','EMPTY(M->NU9_SIGLA)'} )
aAdd( aSX7, {'NU9_SIGLA','002','RD0->RD0_CODIGO','NU9_CPART','P','S','RD0',9,'xFilial("RD0")+M->NU9_SIGLA','S','!EMPTY(M->NU9_SIGLA)'} )
aAdd( aSX7, {'NU9_SIGLA','003','RD0->RD0_NOME','NU9_DPART','P','S','RD0',9,'xFilial("RD0")+M->NU9_SIGLA','S','!EMPTY(M->NU9_SIGLA)'} )
aAdd( aSX7, {'NUA_CTPREL','001','NRJ->NRJ_DESC','NUA_DTPREL','P','S','NRJ',1,'xFilial("NRJ")+M->NUA_CTPREL','S',''} )
aAdd( aSX7, {'NUB_CTPATI','001','NRC->NRC_DESC','NUB_DTPATI','P','S','NRC',1,'xFilial("NRJ")+M->NUB_CTPATI','S',''} )
aAdd( aSX7, {'NUC_CTPDES','001','NRH->NRH_DESC','NUC_DTPDES','P','S','NRH',1,'xFilial("NRH")+M->NUC_CTPDES','S',''} )
aAdd( aSX7, {'NUD_CPART','001','RD0->RD0_NOME','NUD_DPART','P','S','RD0',1,'xFilial("RD0")+M->NUD_CPART','S',''} )
aAdd( aSX7, {'NUD_CTPORI','001','NRI->NRI_DESC','NUD_DTPORI','P','S','NRI',1,'xFilial("NRI")+M->NUD_CTPORI','S',''} )
aAdd( aSX7, {'NUD_SIGLA','001','""','NUD_DPART','P','N','',0,'','S','EMPTY(M->NUD_SIGLA)'} )
aAdd( aSX7, {'NUD_SIGLA','002','RD0->RD0_CODIGO','NUD_CPART','P','S','RD0',9,'xFilial("RD0")+M->NUD_SIGLA','S','!EMPTY(M->NUD_SIGLA)'} )
aAdd( aSX7, {'NUD_SIGLA','003','RD0->RD0_NOME','NUD_DPART','P','S','RD0',9,'xFilial("RD0")+M->NUD_SIGLA','S','!EMPTY(M->NUD_SIGLA)'} )
aAdd( aSX7, {'NUE_CATIVI','001','JA144NRC()','NUE_DATIVI','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CATIVI','002','JA144TxtTS()','NUE_DESC','P','N','',0,'','S','EMPTY(FWFLDGET("NUE_DESC"))'} )
aAdd( aSX7, {'NUE_CCASO','001','NVE->NVE_TITULO','NUE_DCASO','P','S','NVE',1,"xFilial('NVE')+M->NUE_CCLIEN+M->NUE_CLOJA+M->NUE_CCASO",'S',''} )
aAdd( aSX7, {'NUE_CCASO','002','""','NUE_CLTAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CCASO','003','JLimpa()','NUE_CMOEDA','P','N','',0,'','S','Empty(M->NUE_CCASO)'} )
aAdd( aSX7, {'NUE_CCLIEN','001','SA1->A1_NOME','NUE_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NUE_CCLIEN+M->NUE_CLOJA','S',''} )
aAdd( aSX7, {'NUE_CCLIEN','002','""','NUE_CCASO','P','N','',0,'','S',"GETMV('MV_JCASO1') ==  '1'"} )
aAdd( aSX7, {'NUE_CCLIEN','003','""','NUE_CLTAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CCLIEN','004','JLimpa()','NUE_CMOEDA','P','N','',0,'','S','Empty(M->NUE_CCASO)'} )
aAdd( aSX7, {'NUE_CFASE','001','NRY->NRY_DESC','NUE_DFASE','P','S','NRY',5,'XFILIAL("NRY")+M->NUE_CFASE','S',''} )
aAdd( aSX7, {'NUE_CFASE','002','""','NUE_CTAREF','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CFASE','003','""','NUE_DTAREF','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','001','ACY->ACY_DESCRI','NUE_DGRPCL','P','S','ACY',1,'xFilial("ACY")+M->NUE_CGRPCL','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','002','""','NUE_CCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','003','""','NUE_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','004','""','NUE_CCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','005','""','NUE_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','006','""','NUE_CLTAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CGRPCL','007','""','NUE_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CLOJA','001','SA1->A1_NOME','NUE_DCLIEN','P','S','SA1',1,'xFilial("SA1")+M->NUE_CCLIEN+M->NUE_CLOJA','S',''} )
aAdd( aSX7, {'NUE_CLOJA','002','""','NUE_CCASO','P','N','',0,'','S',"GETMV('MV_JCASO1') ==  '1'"} )
aAdd( aSX7, {'NUE_CLOJA','003','""','NUE_CLTAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CLOJA','004',"''",'NUE_DLTAB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CLOJA','005','JLimpa()','NUE_CMOEDA','P','N','',0,'','S','Empty(M->NUE_CCASO)'} )
aAdd( aSX7, {'NUE_CLTAB','001','SUBSTR(NV4->NV4_DESCRI, 1, 20)','NUE_DLTAB','P','S','NV4',1,'xFilial(' + SIMPLES + 'NV4' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'NUE_CLTAB' + DUPLAS  + ')','S',''} )
aAdd( aSX7, {'NUE_CMOED1','001','CTO->CTO_SIMB','NUE_DMOED1','P','S','CTO',1,'XFILIAL("CTO")+M->NUE_CMOED1','S',''} )
aAdd( aSX7, {'NUE_CMOEDA','001','CTO->CTO_SIMB','NUE_DMOEDA','P','S','CTO',1,'XFILIAL("CTO")+M->NUE_CMOEDA','S',''} )
aAdd( aSX7, {'NUE_CPART1','001','RD0->RD0_NOME','NUE_DPART1','P','S','RD0',1,'xFilial("RD0")+M->NUE_CPART1','S',''} )
aAdd( aSX7, {'NUE_CPART2','001','RD0->RD0_NOME','NUE_DPART2','P','S','RD0',1,'xFilial("RDO")+M->NUE_CPART2','S',''} )
aAdd( aSX7, {'NUE_CRETIF','001','NSB->NSB_DESC','NUE_DRETIF','P','S','NSB',1,'XFILIAL("NSB")+M->NUE_CRETIF','S',''} )
aAdd( aSX7, {'NUE_CTAREB','001',"JA144DESFA('NUE_DTAREB')",'NUE_DTAREB','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CTAREF','001',"JA144DESFA('NUE_DTAREF')",'NUE_DTAREF','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUE_CUSERA','001','RD0->RD0_SIGLA','NUE_SIGLAA','P','S','RD0',9,'XFILIAL("RD0")+NUE->NUE_CUSERA','S','!EMPTY(NUE->NUE_CUSERA)'} )
aAdd( aSX7, {'NUE_SIGLA1','001','""','NUE_DPART1','P','N','',0,'','S','EMPTY(M->NUE_SIGLA1)'} )
aAdd( aSX7, {'NUE_SIGLA1','002','RD0->RD0_CODIGO','NUE_CPART1','P','S','RD0',9,'xFilial("RD0")+M->NUE_SIGLA1','S','!EMPTY(M->NUE_SIGLA1)'} )
aAdd( aSX7, {'NUE_SIGLA1','003','RD0->RD0_NOME','NUE_DPART1','P','S','RD0',9,'xFilial("RD0")+M->NUE_SIGLA1','S','!EMPTY(M->NUE_SIGLA1)'} )
aAdd( aSX7, {'NUE_SIGLA1','004','M->NUE_SIGLA1','NUE_SIGLA2','P','N','',0,'','S','!EMPTY(M->NUE_SIGLA1)'} )
aAdd( aSX7, {'NUE_SIGLA2','001','""','NUE_DPART2','P','N','',0,'','S','EMPTY(M->NUE_SIGLA2)'} )
aAdd( aSX7, {'NUE_SIGLA2','002','RD0->RD0_CODIGO','NUE_CPART2','P','S','RD0',9,'xFilial("RD0")+M->NUE_SIGLA2','S','!EMPTY(M->NUE_SIGLA2)'} )
aAdd( aSX7, {'NUE_SIGLA2','003','RD0->RD0_NOME','NUE_DPART2','P','S','RD0',9,'xFilial("RD0")+M->NUE_SIGLA2','S','!EMPTY(M->NUE_SIGLA2)'} )
aAdd( aSX7, {'NUE_SIGLA2','004','JLimpa()','NUE_CMOEDA','P','N','',0,'','S','Empty(M->NUE_SIGLA2)'} )
aAdd( aSX7, {'NUE_SIGLAA','001','RD0->RD0_NOME','NUE_DUSERA','P','S','RD0',9,'XFILIAL("RD0")+NUE->NUE_SIGLAA','S','!EMPTY(NUE->NUE_SIGLAA)'} )
aAdd( aSX7, {'NUH_ATIVO','001',"IF(M->NUH_ATIVO=='2', Date(), cTod(''))",'NUH_DTENC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUH_CAGENC','001','SA6->A6_NOMEAGE','NUH_DAGENC','P','S','SA6',2,"xFilial('SA6')+M->NUH_CBANCO+M->NUH_CAGENC",'S',''} )
aAdd( aSX7, {'NUH_CBANCO','001','SA6->A6_NOME','NUH_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NUH_CBANCO",'S',''} )
aAdd( aSX7, {'NUH_CCARTA','001','NRG->NRG_DESC','NUH_DCARTA','P','S','NRG',1,'xFilial("NRG")+M->NUH_CCARTA','S',''} )
aAdd( aSX7, {'NUH_CCONTA','001','SA6->A6_NOMEAGE','NUH_DAGENC','P','S','SA6',1,"xFilial('SA6')+M->NUH_CBANCO+M->NUH_CAGENC+M->NUH_CCONTA",'S',''} )
aAdd( aSX7, {'NUH_CCONTA','002','SA6->A6_NOME','NUH_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NUH_CBANCO+M->NUH_CAGENC+M->NUH_CCONTA",'S',''} )
aAdd( aSX7, {'NUH_CEMP','001','NRX->NRX_DESC','NUH_DEMP','P','S','NRX',1,'XFILIAL("NRX")+M->NUH_CEMP','S',''} )
aAdd( aSX7, {'NUH_CESCR','001','NS7->NS7_NOME','NUH_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NUH_CESCR','S',''} )
aAdd( aSX7, {'NUH_CESCR2','001','NS7->NS7_NOME','NUH_DESCR2','P','S','NS7',1,'xFilial("NS7")+M->NUH_CESCR2','S',''} )
aAdd( aSX7, {'NUH_CGRPEM','001','NST->NST_DESC','NUH_DGRPEM','P','S','NST',1,'xFilial("NST")+M->NUH_CGRPEM','S',''} )
aAdd( aSX7, {'NUH_CIDIO','001','NR1->NR1_DESC','NUH_DIDIO','P','S','NR1',1,'xFilial("NR1")+M->NUH_CIDIO','S',''} )
aAdd( aSX7, {'NUH_CIDIO2','001','NR1->NR1_DESC','NUH_DIDIO2','P','S','NR1',1,'xFilial("NR1")+M->NUH_CIDIO2','S',''} )
aAdd( aSX7, {'NUH_CMOE','001','CTO->CTO_SIMB','NUH_DMOE','P','S','CTO',1,'xFilial("CTO")+M->NUH_CMOE','S',''} )
aAdd( aSX7, {'NUH_CPART','001','RD0->RD0_NOME','NUH_DPART','P','S','RD0',1,'xFilial("RD0")+M->NUH_CPART','S',''} )
aAdd( aSX7, {'NUH_CRELAT','001','NRJ->NRJ_DESC','NUH_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+m->NUH_CRELAT','S',''} )
aAdd( aSX7, {'NUH_CTABH','001','NRF->NRF_DESC','NUH_DTABH','P','S','NRF',1,'xFilial("NRF")+M->NUH_CTABH','S',''} )
aAdd( aSX7, {'NUH_OBSFAT','001',"IF(M->NUH_ATIVO=='2', Date(), cTod(''))",'NUH_DTENC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUH_SIGLA','001','""','NUH_DPART','P','N','',0,'','S','EMPTY(M->NUH_SIGLA)'} )
aAdd( aSX7, {'NUH_SIGLA','002','RD0->RD0_CODIGO','NUH_CPART','P','S','RD0',9,'xFilial("RD0")+M->NUH_SIGLA','S','!EMPTY(M->NUH_SIGLA)'} )
aAdd( aSX7, {'NUH_SIGLA','003','RD0->RD0_NOME','NUH_DPART','P','S','RD0',9,'xFilial("RD0")+M->NUH_SIGLA','S','!EMPTY(M->NUH_SIGLA)'} )
aAdd( aSX7, {'NUI_CMOEDA','001','CTO->CTO_SIMB','NUI_DMOEDA','P','S','CTO',1,'xFilial("CTO")+M->NUI_CMOEDA','S',''} )
aAdd( aSX7, {'NUK_CPART','001','RD0->RD0_NOME','NUK_DPART','P','S','RD0',1,'xFilial("RD0")+M->NUK_CPART','S',''} )
aAdd( aSX7, {'NUK_CTIPO','001','NRI->NRI_DESC','NUK_DTIPO','P','S','NRI',1,'xFilial("NRI")+M->NUK_CTIPO','S',''} )
aAdd( aSX7, {'NUK_SIGLA','001','""','NUK_DPART','P','N','',0,'','S','EMPTY(M->NUK_SIGLA)'} )
aAdd( aSX7, {'NUK_SIGLA','002','RD0->RD0_CODIGO','NUK_CPART','P','S','RD0',9,'xFilial("RD0")+M->NUK_SIGLA','S','!EMPTY(M->NUK_SIGLA)'} )
aAdd( aSX7, {'NUK_SIGLA','003','RD0->RD0_NOME','NUK_DPART','P','S','RD0',9,'xFilial("RD0")+M->NUK_SIGLA','S','!EMPTY(M->NUK_SIGLA)'} )
aAdd( aSX7, {'NUN_CAJURI','001','JUR154PXAU(M->NUN_CAJURI)','NUN_DTPAUD','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUP_CTPDOC','001','NUL->NUL_DESC','NUP_DTPDOC','P','S','NUL',1,'xFilial("NUL")+M->NUP_CTPDOC','S',''} )
aAdd( aSX7, {'NUQ_CADVOG','001','SU5->U5_CONTAT','NUQ_DADVOG','P','S','SU5',1,"xFilial('SU5')+ FWFLDGET('NUQ_CADVOG')",'S',''} )
aAdd( aSX7, {'NUQ_CCLIEN','001','""','NUQ_LCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCLIEN','002','""','NUQ_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCLIEN','003','SA1->A1_LOJA','NUQ_LCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NUQ_CCLIEN",'S',''} )
aAdd( aSX7, {'NUQ_CCLIEN','004','SA1->A1_NOME','NUQ_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NUQ_CCLIEN+M->NUQ_LCLIEN",'S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','001','""','NUQ_CLOC2N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','002','""','NUQ_DLOC2N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','003','""','NUQ_CLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','004','""','NUQ_DLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','005','""','NUQ_CLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','006','""','NUQ_DLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','007','""','NUQ_DCOMAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CCOMAR','008','NQ6->NQ6_DESC','NUQ_DCOMAR','P','S','NQ6',1,"XFILIAL('NQ6')+M->NUQ_CCOMAR",'S','!EMPTY(M->NUQ_CCOMAR)'} )
aAdd( aSX7, {'NUQ_CCORRE','001','SA2->A2_NOME','NUQ_DCORRE','P','S','SA2',1,"xFilial('SA2')+FWFLDGET('NUQ_CCORRE')+Alltrim(FWFLDGET('NUQ_LCORRE'))",'S',''} )
aAdd( aSX7, {'NUQ_CCORRE','002','""','NUQ_CADVOG','P','N','',0,'','S','EMPTY(M->NUQ_CCORRE)'} )
aAdd( aSX7, {'NUQ_CDECIS','001','NQQ->NQQ_DESC','NUQ_DDECIS','P','S','NQQ',1,"XFILIAL('NQQ')+M->NUQ_CDECIS",'S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','001','""','NUQ_DLOC2N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','002','""','NUQ_CLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','003','""','NUQ_DLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','004','""','NUQ_CLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','005','""','NUQ_DLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC2N','006','NQC->NQC_DESC','NUQ_DLOC2N','P','S','NQC',1,"XFILIAL('NQC')+M->NUQ_CLOC2N",'S','!EMPTY(M->NUQ_CLOC2N)'} )
aAdd( aSX7, {'NUQ_CLOC3N','001','""','NUQ_DLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC3N','002','""','NUQ_CLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC3N','003','""','NUQ_DLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC3N','004','NQE->NQE_DESC','NUQ_DLOC3N','P','S','NQE',1,"XFILIAL('NQE')+M->NUQ_CLOC3N",'S','!EMPTY(M->NUQ_CLOC3N)'} )
aAdd( aSX7, {'NUQ_CLOC4N','001','""','NUQ_DLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CLOC4N','002','NY3->NY3_DESC','NUQ_DLOC4N','P','S','NY3',1,"XFILIAL('NY3')+M->NUQ_CLOC4N",'S','!Empty(M->NUQ_CLOC4N)'} )
aAdd( aSX7, {'NUQ_CMUNIC','001','CC2->CC2_MUN','NUQ_DMUNIC','P','S','CC2',1,"xFilial('CC2')+M->NUQ_ESTADO+M->NUQ_CMUNIC",'S',''} )
aAdd( aSX7, {'NUQ_CMUNIC','002',"''",'NUQ_DMUNIC','P','N','',0,'','S','EMPTY(M->NSZ_CMUNIC)'} )
aAdd( aSX7, {'NUQ_CNATUR','001','NQ1->NQ1_DESC','NUQ_DNATUR','P','S','NQ1',1,"XFILIAL('NQ1')+M->NUQ_CNATUR",'S',''} )
aAdd( aSX7, {'NUQ_CNATUR','002','""','NUQ_CTIPAC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CNATUR','003','""','NUQ_DTIPAC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_CTIPAC','001','NQU->NQU_DESC','NUQ_DTIPAC','P','S','NQU',1,"XFILIAL('NQU')+M->NUQ_CTIPAC",'S',''} )
aAdd( aSX7, {'NUQ_CTPSOC','001',"Tabela('J4', M->NUQ_CTPSOC)",'NUQ_DTPSOC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_ESTADO','001','CC2->CC2_MUN','NUQ_CMUNIC','P','S','CC2',1,"xFilial('CC2')+M->NUQ_ESTADO+ALLTRIM(M->NUQ_CMUNIC)",'S',''} )
aAdd( aSX7, {'NUQ_ESTADO','002',"''",'NUQ_CMUNIC','P','N','',0,'','S','EMPTY(M->ESTADO)'} )
aAdd( aSX7, {'NUQ_ESTADO','003',"''",'NUQ_DMUNIC','P','N','',0,'','S','EMPTY(M->ESTADO)'} )
aAdd( aSX7, {'NUQ_INSTAN','001','""','NUQ_CCOMAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','002','""','NUQ_DCOMAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','003','""','NUQ_CLOC2N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','004','""','NUQ_DLOC2N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','005','""','NUQ_CLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','006','""','NUQ_DLOC3N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','007','""','NUQ_CLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_INSTAN','008','""','NUQ_DLOC4N','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUQ_LCLIEN','001','SA1->A1_NOME','NUQ_DCLIEN','P','S','SA1',1,"xFilial('SA1')+M->NUQ_CCLIEN+M->NUQ_LCLIEN",'S',''} )
aAdd( aSX7, {'NUQ_LCORRE','001','SA2->A2_NOME','NUQ_DCORRE','P','S','SA2',1,"xFilial('SA2')+FWFLDGET('NUQ_CCORRE')+FWFLDGET('NUQ_LCORRE')",'S',''} )
aAdd( aSX7, {'NUR_CCAT','001','NRN->NRN_DESC','NUR_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NUR_CCAT','S',''} )
aAdd( aSX7, {'NUR_CESCR','001','NS7->NS7_NOME','NUR_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NUR_CESCR','S',''} )
aAdd( aSX7, {'NUR_CGRUPO','001','NTM->NTM_DESC','NUR_DGRUPO','P','S','NTM',1,'xFilial("NTM")+M->NUR_CGRUPO','S',''} )
aAdd( aSX7, {'NUS_CCAT','001','NRN->NRN_DESC','NUS_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NUS_CCAT','S',''} )
aAdd( aSX7, {'NUS_CESCR','001','NS7->NS7_NOME','NUS_DESCR','P','S','NS7',1,'xFilial("NS7")+M->NUS_CESCR','S',''} )
aAdd( aSX7, {'NUT_CCASO','001','J70GATICASO()','NUT_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCASO','002','JA96DPART1(2)','NUT_DPART1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCASO','003',"JA96DPART1(2, 'RD0_SIGLA')",'NUT_SIGLA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCLIEN','001',"SPACE(TAMSX3('NUT_CLOJA')[1])",'NUT_CLOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCLIEN','002',"SPACE(TAMSX3('NUT_DCLIEN')[1])",'NUT_DCLIEN','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCLIEN','003',"SPACE(TAMSX3('NUT_CCASO')[1])",'NUT_CCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCLIEN','004',"SPACE(TAMSX3('NUT_DCASO')[1])",'NUT_DCASO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUT_CCONTR','001','NT0->NT0_CPART1','NUT_CPART1','P','S','NT0',1,'XFILIAL("NT0")+M->NUT_CCONTR','S',''} )
aAdd( aSX7, {'NUT_CCONTR','002','NT0->NT0_NOME','NUT_DCONTR','P','S','NT0',1,'XFILIAL("NT0")+M->NUT_CCONTR','S',''} )
aAdd( aSX7, {'NUT_CLOJA','001','SA1->A1_NOME','NUT_DCLIEN','P','S','SA1',1,'xFilial(' + DUPLAS  + 'SA1' + DUPLAS  + ')+FwFldGet(' + SIMPLES + 'NUT_CCLIEN' + SIMPLES + ')+FwFldGet(' + SIMPLES + 'NUT_CLOJA' + SIMPLES + ')','S',''} )
aAdd( aSX7, {'NUT_CLOJA','002',"SPACE(TAMSX3('NUT_CCASO')[1])",'NUT_CCASO','P','N','',0,'','S',"SuperGetMV('MV_JCASO1',,'1')=='1'"} )
aAdd( aSX7, {'NUT_CLOJA','003',"SPACE(TAMSX3('NUT_DCASO')[1])",'NUT_DCASO','P','N','',0,'','S',"SuperGetMV('MV_JCASO1',,'1')=='1'"} )
aAdd( aSX7, {'NUT_CPART1','001','RD0->RD0_SIGLA','NUT_SIGLA','P','S','RD0',1,'XFILIAL("RD0")+M->NUT_CPART1','S',''} )
aAdd( aSX7, {'NUT_CPART1','002','RD0->RD0_NOME','NUT_DPART1','P','S','RD0',1,'XFILIAL("RD0")+M->NUT_CPART1','S',''} )
aAdd( aSX7, {'NUU_CAREAJ','001','NRB->NRB_DESC','NUU_DAREAJ','P','S','NRB',1,'xFilial("NRB")+M->NUU_CAREAJ','S',''} )
aAdd( aSX7, {'NUU_CAREAJ','002',"Space(TamSx3('NUU_CSUBAR')[1])",'NUU_CSUBAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUU_CAREAJ','003',"Space(TamSx3('NUU_DSUBAR')[1])",'NUU_DSUBAR','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUU_CESCR','001','NS7->NS7_NOME','NUU_DESCR','P','s','NS7',1,'xFilial("NS7")+M->NUU_CESCR','S',''} )
aAdd( aSX7, {'NUU_CSUBAR','001','NRL->NRL_DESC','NUU_DSUBAR','P','S','NRL',1,'xFilial("NRL")+M->NUU_CSUBAR','S',''} )
aAdd( aSX7, {'NUU_CTABH','001','NRF->NRF_DESC','NUU_DTABH','P','S','NRF',1,'xFilial("NUU")+M->NUU_CTABH','S',''} )
aAdd( aSX7, {'NUU_CTABS','001','NRE->NRE_DESC','NUU_DTABS','P','S','NRE',1,'xFilial("NUU")+M->NUU_CTABS','S',''} )
aAdd( aSX7, {'NUU_TPHORA','001','IIF(Empty(FwFldGet(' + DUPLAS  + 'NUU_TPHORA' + DUPLAS  + ')), ' + SIMPLES + '' + SIMPLES + ', FwFldGet(' + DUPLAS  + 'NUU_VLHORA' + DUPLAS  + '))','NUU_VLHORA','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUV_CMOTIV','001','NQX->NQX_DESC','NUV_DMOTIV','P','S','NQX',1,"xFilial('NQX')+M->NUV_CMOTIV",'S',''} )
aAdd( aSX7, {'NUW_CCAT','001','NRN->NRN_DESC','NUW_DCAT','P','S','NRN',1,'xFilial("NRN")+M->NUW_CCAT','S',''} )
aAdd( aSX7, {'NUW_CCAT','002','JURA070VL0("NUW")','NUW_VALOR1','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUW_REGRA','001','J70AtuCateg(,"NV2"), J70VLRAJUST("NUW")','NUW_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUW_VALOR2','001','J70AtuCateg(,"NV2"), J70VLRAJUST("NUW")','NUW_VALOR3','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUY_CAMPO','001','RetTitle(M->NUY_CAMPO)','NUY_DESC','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUY_CAMPO','002',"GetAdvFval( 'SXA', 'XA_DESCRIC', SX3->X3_ARQUIVO + SX3->X3_FOLDER, 1 )",'NUY_FOLDER','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUZ_CAMPO','001','RetTitle(M->NUZ_CAMPO)','NUZ_DESCPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NUZ_CTAJUR','001','NYB->NYB_DESC','NUZ_DTAJUR','P','S','NYB',1,'xFilial("NYB") + M->NUZ_CTAJUR','S',''} )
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
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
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

aAdd( aSXB, {'ACY','1','01','DB','Grupos de Clientes','Grupos de Clientes','Customer Groups','ACY'} )
aAdd( aSXB, {'ACY','2','01','01','Grupo','Grupo','Group','01'} )
aAdd( aSXB, {'ACY','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'ACY','4','01','01','Grupo','Grupo','Group','ACY_GRPVEN'} )
aAdd( aSXB, {'ACY','4','01','02','Descricao','Descripcion','Description','ACY_DESCRI'} )
aAdd( aSXB, {'ACY','5','01','','','','','ACY->ACY_GRPVEN'} )
aAdd( aSXB, {'CC2NUQ','1','01','DB','Municípios Unidades','Municipios unidades','Unit Cities','CC2'} )
aAdd( aSXB, {'CC2NUQ','2','01','02','Município','Municipio','Cities',''} )
aAdd( aSXB, {'CC2NUQ','2','02','03','Cod IBGE','Cod. IBGE','IBGE Code',''} )
aAdd( aSXB, {'CC2NUQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'CC2NUQ','4','01','01','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NUQ','4','01','02','Código ibge','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NUQ','4','01','03','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NUQ','4','02','04','Cod IBGE','Cod. IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NUQ','4','02','05','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NUQ','4','02','06','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NUQ','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NUQ','6','01','','','','','CC2->CC2_EST==M->NUQ_ESTADO'} )
aAdd( aSXB, {'CC3','1','01','DB','CNAE','CNAE','CNAE','CC3'} )
aAdd( aSXB, {'CC3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'CC3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'CC3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'CC3','4','01','01','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','4','01','02','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','03','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','04','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','5','01','','','','','CC3_COD'} )
aAdd( aSXB, {'CTO','1','01','DB','Moedas','Monedas','Currencies','CTO'} )
aAdd( aSXB, {'CTO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTO','3','01','01','Cadastra Nova','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CTO','4','01','01','Moeda','Monedas','Currencies','CTO_MOEDA'} )
aAdd( aSXB, {'CTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'CTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'CTT','1','01','DB','Centro Custo','Centro Costo','Cost Center','CTT'} )
aAdd( aSXB, {'CTT','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTT','2','02','04','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'CTT','2','03','03','Cod. Reduzido','Cod. Reducido','Reduced Code',''} )
aAdd( aSXB, {'CTT','3','01','01','Cadastra Novo','Registra Nuevo','Add New','#CtbA030Inc'} )
aAdd( aSXB, {'CTT','4','01','01','Codigo','Codigo','Code','CTT_CUSTO'} )
aAdd( aSXB, {'CTT','4','01','02','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','4','02','01','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','4','02','02','Codigo','Codigo','Code','CTT_CUSTO'} )
aAdd( aSXB, {'CTT','4','03','01','Cod. Reduzido','Cod. Reducido','Reduced Code','CTT_RES'} )
aAdd( aSXB, {'CTT','4','03','02','Descricao','Descripcion','Description','CTT_DESC01'} )
aAdd( aSXB, {'CTT','5','01','','','','','CTT->CTT_CUSTO'} )
aAdd( aSXB, {'JURCTO','1','01','DB','Moedas do Jurídico','Monedas del Juridico','Currencies of Legal','CTO'} )
aAdd( aSXB, {'JURCTO','2','01','01','Moeda','Moneda','Currency',''} )
aAdd( aSXB, {'JURCTO','4','01','01','Moeda','Moneda','Currency','CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'JURCTO','4','01','03','Descricao','Descripcion','Description','CTO_DESC'} )
aAdd( aSXB, {'JURCTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','6','01','','','','',"CTO->CTO_BLOQ == '2'"} )
aAdd( aSXB, {'JURNRC','1','01','DB','Tipo de Atividade','Tipo de Actividad','Activity Type','NRC'} )
aAdd( aSXB, {'JURNRC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'JURNRC','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'JURNRC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'JURNRC','4','01','01','Código','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'JURNRC','4','01','02','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'JURNRC','4','02','03','Código','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'JURNRC','4','02','04','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'JURNRC','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'JURNRC','6','01','','','','','@#J144NRC()'} )
aAdd( aSXB, {'JURNSZ','1','01','DB','Assuntos Jurídicos','Asuntos juridicos','Legal Matters','NSZ'} )
aAdd( aSXB, {'JURNSZ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'JURNSZ','4','01','01','Codigo','Codigo','Code','NSZ_COD'} )
aAdd( aSXB, {'JURNSZ','4','01','02','Cod  cliente','Cod cliente','Customer Code','NSZ_CCLIEN'} )
aAdd( aSXB, {'JURNSZ','4','01','03','Loja cliente','Tienda cliente','Customer Unit','NSZ_LCLIEN'} )
aAdd( aSXB, {'JURNSZ','4','01','04','Razao Social','Razon social','Trade Name',"Posicione('SA1',1,xFilial('SA1')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,'A1_NOME')"} )
aAdd( aSXB, {'JURNSZ','4','01','05','Numero caso','Numero caso','Case Number','NSZ_NUMCAS'} )
aAdd( aSXB, {'JURNSZ','4','01','06','Titulo caso','Titulo caso','Case Titlte',"Posicione('NVE',1,xFilial('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO')"} )
aAdd( aSXB, {'JURNSZ','4','01','07','Numero Processo','Numero proceso','Process Number','Posicione(' + DUPLAS  + 'NUQ' + DUPLAS  + ',2,xFilial(' + DUPLAS  + 'NUQ' + DUPLAS  + ')+NSZ->NSZ_COD+' + SIMPLES + '1' + SIMPLES + ',' + SIMPLES + 'NUQ_NUMPRO' + SIMPLES + ')'} )
aAdd( aSXB, {'JURNSZ','4','01','08','Polo Ativo Princ','Polo activo princ.','Main Activity',"Posicione('NT9',3,xFilial('NT9')+NSZ->NSZ_COD+'1'+'1','NT9_NOME')"} )
aAdd( aSXB, {'JURNSZ','5','01','','','','','NSZ->NSZ_COD'} )
aAdd( aSXB, {'JURNSZ','6','01','','','','','JA162F3NSZ()'} )
aAdd( aSXB, {'JUSX3B','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3B','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+M->NVX_TABELA+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3B','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NQ6','1','01','DB','Comarca Juridica','Jurisdiccion','Judicial District','NQ6'} )
aAdd( aSXB, {'NQ6','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ6','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ6','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ6','4','01','01','Codigo','Codigo','Code','NQ6_COD'} )
aAdd( aSXB, {'NQ6','4','01','02','Descricao','Descripcion','Description','NQ6_DESC'} )
aAdd( aSXB, {'NQ6','4','02','03','Codigo','Codigo','Code','NQ6_COD'} )
aAdd( aSXB, {'NQ6','4','02','04','Descrição','Descripcion','Description','NQ6_DESC'} )
aAdd( aSXB, {'NQ6','5','01','','','','','NQ6->NQ6_COD'} )
aAdd( aSXB, {'NQ6','9','01','AC','','','','JURA005'} )
aAdd( aSXB, {'NQCNUQ','1','01','DB','Loc 2nv Instancia','Loc 2nv Instancia','2nd Lvl.Loc.Instance','NQC'} )
aAdd( aSXB, {'NQCNUQ','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQCNUQ','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQCNUQ','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','4','01','02','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNUQ','4','02','03','Código','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','4','02','04','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNUQ','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','6','01','','','','','@#JURA95NQC()'} )
aAdd( aSXB, {'NQENUQ','1','01','DB','Loc 3nv Instancia','Loc 3nv Instancia','3rd Instance Loc','NQE'} )
aAdd( aSXB, {'NQENUQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQENUQ','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENUQ','4','01','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENUQ','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQENUQ','6','01','','','','','@#JURA95NQE()'} )
aAdd( aSXB, {'NQQ','1','01','DB','Sentenca do Processo','Sentencia de Proceso','Process Sentence','NQQ'} )
aAdd( aSXB, {'NQQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQQ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQQ','4','01','01','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','01','02','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','4','02','03','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','02','04','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','5','01','','','','','NQQ->NQQ_COD'} )
aAdd( aSXB, {'NQUNUQ','1','01','RE','Tipo de Ação Instanc','Tipo de Accion Insta','Action Type of Insta','NQU'} )
aAdd( aSXB, {'NQUNUQ','2','01','01','','','',"J95F3NQU('NUQDETAIL','NUQ_CNATUR')"} )
aAdd( aSXB, {'NQUNUQ','5','01','','','','','NQU->NQU_COD'} )
aAdd( aSXB, {'NQX','1','01','DB','Just. Alteracao Proc','Just. Modificac. Pro','Proc. Change Just.','NQX'} )
aAdd( aSXB, {'NQX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQX','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQX','3','01','01','Cadastra Nova','Nuevo Registro','New Register','01'} )
aAdd( aSXB, {'NQX','4','01','01','Codigo','Codigo','Code','NQX_COD'} )
aAdd( aSXB, {'NQX','4','01','02','Descricao','Descripcion','Description','NQX_DESC'} )
aAdd( aSXB, {'NQX','4','02','01','Codigo','Codigo','Code','NQX_COD'} )
aAdd( aSXB, {'NQX','4','02','02','Descricao','Descripcion','Description','NQX_DESC'} )
aAdd( aSXB, {'NQX','5','01','','','','','NQX->NQX_COD'} )
aAdd( aSXB, {'NR1','1','01','DB','Idioma de Faturament','Idioma de Facturac.','Invoicing Language','NR1'} )
aAdd( aSXB, {'NR1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NR1','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NR1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NR1','4','01','01','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','01','02','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','4','02','03','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','02','04','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','5','01','','','','','NR1->NR1_COD'} )
aAdd( aSXB, {'NRB2','1','01','DB','Áreas Jurídicas','Areas juridicas','Legal areas','NRB'} )
aAdd( aSXB, {'NRB2','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRB2','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRB2','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRB2','4','01','01','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB2','4','01','02','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB2','4','01','03','Ativo?','¿Activo?','Active?','NRB_ATIVO'} )
aAdd( aSXB, {'NRB2','4','02','04','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB2','4','02','05','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB2','4','02','06','Ativo?','¿Activo?','Active?','NRB_ATIVO'} )
aAdd( aSXB, {'NRB2','5','01','','','','','NRB->NRB_COD'} )
aAdd( aSXB, {'NRC','1','01','DB','Tipo de Atividade TS','Tipo de Actividad TS','Type of Activity TS','NRC'} )
aAdd( aSXB, {'NRC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRC','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRC','4','01','01','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC','4','01','02','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC','4','02','03','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC','4','02','04','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRC','6','01','','','','','NRC->NRC_ATIVO == "1"'} )
aAdd( aSXB, {'NRC','9','01','AC','','','','JURA039'} )
aAdd( aSXB, {'NRE','1','01','DB','Tabela de Servicos','Tabla de Servicios','Service Table','NRE'} )
aAdd( aSXB, {'NRE','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRE','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRE','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRE','4','01','01','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','01','02','Desc Tabela','Desc Tabla','Table Desc.','NRE_DESC'} )
aAdd( aSXB, {'NRE','4','02','01','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','02','02','Desc Tabela','Desc Tabla','Table Description','NRE_DESC'} )
aAdd( aSXB, {'NRE','4','02','03','Cod tipo','Cod tipo','Type Code','NRE_COD'} )
aAdd( aSXB, {'NRE','4','02','04','Desc Tabela','Desc Tabla','Table Desc.','NRE_DESC'} )
aAdd( aSXB, {'NRE','5','01','','','','','NRE->NRE_COD'} )
aAdd( aSXB, {'NRF','1','01','DB','Tabela de Honorarios','Tabla de honorarios','Fee Table','NRF'} )
aAdd( aSXB, {'NRF','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRF','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRF','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRF','4','01','01','Código','Codigo','Code','NRF_COD'} )
aAdd( aSXB, {'NRF','4','01','02','Descrição','Descripcion','Description','NRF_DESC'} )
aAdd( aSXB, {'NRF','4','02','03','Código','Codigo','Code','NRF_COD'} )
aAdd( aSXB, {'NRF','4','02','04','Descrição','Descripcion','Description','NRF_DESC'} )
aAdd( aSXB, {'NRF','5','01','','','','','NRF->NRF_COD'} )
aAdd( aSXB, {'NRF','6','01','','','','',"NRF->NRF_ATIVO =='1'"} )
aAdd( aSXB, {'NRG','1','01','DB','Tipo de Carta de Cob','Tipo de Carta de Cob','Type of Coll. Letter','NRG'} )
aAdd( aSXB, {'NRG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRG','2','02','01','Descricao','Descrip.','Description',''} )
aAdd( aSXB, {'NRG','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NRG','4','01','01','Codigo','Codigo','Code','NRG_COD'} )
aAdd( aSXB, {'NRG','4','01','02','Descricao','Descrip.','Description','NRG_DESC'} )
aAdd( aSXB, {'NRG','4','02','01','Codigo','Codigo','Code','NRG_COD'} )
aAdd( aSXB, {'NRG','4','02','02','Descricao','Descrip.','Description','NRG_DESC'} )
aAdd( aSXB, {'NRG','5','01','','','','','NRG->NRG_COD'} )
aAdd( aSXB, {'NRH','1','01','DB','Tipo de despesas','Tipo de gastos','Expense Type','NRH'} )
aAdd( aSXB, {'NRH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRH','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRH','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRH','4','01','01','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH','4','01','02','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH','4','02','03','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH','4','02','04','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRH','6','01','','','','','NRH->NRH_ATIVO=="1"'} )
aAdd( aSXB, {'NRH','9','01','AC','','','','JURA044'} )
aAdd( aSXB, {'NRI','1','01','DB','Tipo de Originacao','Tipo de Origen','Type of Origination','NRI'} )
aAdd( aSXB, {'NRI','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRI','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRI','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRI','4','01','01','Codigo','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRI','4','01','02','Descricao','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRI','4','02','03','Codigo','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRI','4','02','04','Descricao','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRI','5','01','','','','','NRI->NRI_COD'} )
aAdd( aSXB, {'NRI','6','01','','','','','NRI->NRI_ATIVO=="1"'} )
aAdd( aSXB, {'NRI','9','01','AC','','','','JURA045'} )
aAdd( aSXB, {'NRINU9','1','01','DB','Originação Cliente','Origen Cliente','Client Origination','NRI'} )
aAdd( aSXB, {'NRINU9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRINU9','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRINU9','4','01','01','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINU9','4','01','02','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINU9','4','02','03','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINU9','4','02','04','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINU9','5','01','','','','','NRI->NRI_COD'} )
aAdd( aSXB, {'NRINU9','6','01','','','','','NRI->NRI_ATIVO=="1".AND.(NRI->NRI_TIPO=="1".OR.NRI->NRI_TIPO=="3")'} )
aAdd( aSXB, {'NRINU9','9','01','AC','','','','JURA045'} )
aAdd( aSXB, {'NRINUK','1','01','DB','Originação Caso','Origen Caso','Case Origin','NRI'} )
aAdd( aSXB, {'NRINUK','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRINUK','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRINUK','4','01','01','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINUK','4','01','02','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINUK','4','02','03','Código','Codigo','Code','NRI_COD'} )
aAdd( aSXB, {'NRINUK','4','02','04','Descrição','Descripcion','Description','NRI_DESC'} )
aAdd( aSXB, {'NRINUK','5','01','','','','','NRI->NRI_COD'} )
aAdd( aSXB, {'NRINUK','6','01','','','','','NRI->NRI_ATIVO=="1".AND.(NRI->NRI_TIPO=="2".OR.NRI->NRI_TIPO=="3")'} )
aAdd( aSXB, {'NRJ','1','01','DB','Tipos Relat. Fatura','Tipos Inf. Factura','Invoice Relat. Types','NRJ'} )
aAdd( aSXB, {'NRJ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRJ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRJ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRJ','4','01','01','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJ','4','01','02','Desc relat','Desc informe','Relat. Desc.','NRJ_DESC'} )
aAdd( aSXB, {'NRJ','4','02','03','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJ','4','02','04','Desc Relat','Desc Informe','Relat. Desc.','NRJ_DESC'} )
aAdd( aSXB, {'NRJ','5','01','','','','','NRJ->NRJ_COD'} )
aAdd( aSXB, {'NRJ','6','01','','','','','NRJ->NRJ_ATIVO=="1"'} )
aAdd( aSXB, {'NRJ','9','01','AC','','','','JURA046'} )
aAdd( aSXB, {'NRJNUH','1','01','RE','Relatórios Cliente','Informes Cliente','Customer Report','NRJ'} )
aAdd( aSXB, {'NRJNUH','2','01','01','','','','JA148F3NRJ()'} )
aAdd( aSXB, {'NRJNUH','5','01','','','','','NRJ->NRJ_COD'} )
aAdd( aSXB, {'NRK','1','01','DB','Tipo da tab. serv ta','Tipo de tab. serv ta','Ta Serv Tab Type','NRK'} )
aAdd( aSXB, {'NRK','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRK','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRK','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRK','4','01','01','Código','Codigo','Code','NRK_COD'} )
aAdd( aSXB, {'NRK','4','01','02','Desc tabela','Desc tabla','Table Description','NRK_DESC'} )
aAdd( aSXB, {'NRK','4','02','03','Código','Codigo','Code','NRK_COD'} )
aAdd( aSXB, {'NRK','4','02','04','Descrição','Descripcion','Description','NRK_DESC'} )
aAdd( aSXB, {'NRK','5','01','','','','','NRK->NRK_COD'} )
aAdd( aSXB, {'NRL2','1','01','RE','Subáreas Jurídicas','Subareas juridicas','Legal Sub-areas','NRL'} )
aAdd( aSXB, {'NRL2','2','01','01','','','',"JURNRLF3('', '')"} )
aAdd( aSXB, {'NRL2','5','01','','','','','NRL->NRL_COD'} )
aAdd( aSXB, {'NRN','1','01','DB','Categ participantes','Categ participantes','Professional Categ.','NRN'} )
aAdd( aSXB, {'NRN','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRN','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRN','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRN','4','01','01','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN','4','01','02','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN','4','02','03','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN','4','02','04','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN','5','01','','','','','NRN->NRN_COD'} )
aAdd( aSXB, {'NRN','6','01','','','','','NRN->NRN_ATIVO=="1"'} )
aAdd( aSXB, {'NRX','1','01','DB','Empresas de E-billin','Empresas de E-billin','E-billing Companies','NRX'} )
aAdd( aSXB, {'NRX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRX','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRX','3','01','01','Cadastra Novo','Registra Nuevo','New Register','01'} )
aAdd( aSXB, {'NRX','4','01','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','01','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','4','02','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','02','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','5','01','','','','','NRX->NRX_COD'} )
aAdd( aSXB, {'NRYNUE','1','01','DB','F EBill Time-Sheet','F EBill Time-Sheet','Time Sheet EBill F','NRY'} )
aAdd( aSXB, {'NRYNUE','2','01','05','Cód Fase','Cod Fase','Stage Code',''} )
aAdd( aSXB, {'NRYNUE','2','02','03','Desc Fase','Desc Fase','Stage Description',''} )
aAdd( aSXB, {'NRYNUE','4','01','01','Cód Fase','Cod Fase','Stage Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','4','01','02','Desc Fase','Desc Fase','Stage Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUE','4','02','03','Cód Fase','Cod Fase','Stage Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','4','02','04','Desc Fase','Desc Fase','Stage Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUE','5','01','','','','','NRY->NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','6','01','','','','',"NRY->NRY_CDOC==JAEMPEBILL(FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'))"} )
aAdd( aSXB, {'NRZNUE','1','01','DB','T EBill Time-Sheet','T EBill Time-Sheet','Time Sheet EBill T','NRZ'} )
aAdd( aSXB, {'NRZNUE','2','01','02','Cód+Fase+Tarefa','Cod+Fase+Tarefa','Code+Stage+Task',''} )
aAdd( aSXB, {'NRZNUE','2','02','03','Cód+Fase+Desc','Cod+Fase+Desc','Code+Stage+Task',''} )
aAdd( aSXB, {'NRZNUE','4','01','01','Cód Tarefa','Cod Tarea','Task Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUE','4','01','02','Desc tarefa','Desc Tarea','Task Description','NRZ_DESC'} )
aAdd( aSXB, {'NRZNUE','4','02','03','Código','Codigo','Code','NRZ_COD'} )
aAdd( aSXB, {'NRZNUE','4','02','04','Cód Tarefa','Cod Tarea','Task Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUE','4','02','05','Desc tarefa','Desc tarea','Task Description','NRZ_DESC'} )
aAdd( aSXB, {'NRZNUE','5','01','','','','','NRZ->NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUE','6','01','','','','',"JA144VTAEB(NRZ->NRZ_CDOC,NRZ->NRZ_CFASE,FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'))"} )
aAdd( aSXB, {'NS0NUE','1','01','DB','Atividade E-Billing','Actividad E-Billing','E-Billing Activity','NS0'} )
aAdd( aSXB, {'NS0NUE','2','01','02','Cod Padrao+cod Ativi','Cod Estand+cod Activ','Default Cd+Activ. Cd',''} )
aAdd( aSXB, {'NS0NUE','4','01','01','Desc Ativ','Desc Activ','Activ. Desc.','NS0_DESC'} )
aAdd( aSXB, {'NS0NUE','4','01','02','Cód Atividad','Cod Actividad','Activity Code','NS0_CATIV'} )
aAdd( aSXB, {'NS0NUE','5','01','','','','','NS0->NS0_CATIV'} )
aAdd( aSXB, {'NS0NUE','6','01','','','','',"NS0->NS0_CDOC==JAEMPEBILL(FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'))"} )
aAdd( aSXB, {'NS7','1','01','DB','Escritório','Oficina','Office','NS7'} )
aAdd( aSXB, {'NS7','2','01','01','Cod Escrit.','Cod. oficina','Office Code',''} )
aAdd( aSXB, {'NS7','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NS7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS7','4','01','01','Cod Escrit.','Cod. oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7','4','01','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7','4','02','03','Cod Escrit.','Cod. oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7','4','02','04','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7','5','01','','','','','NS7->NS7_COD'} )
aAdd( aSXB, {'NS7','6','01','','','','',"NS7_EMITEF='1'"} )
aAdd( aSXB, {'NS7NUH','1','01','DB','Escritório (Todos)','Oficina (Todos)','Office (All)','NS7'} )
aAdd( aSXB, {'NS7NUH','2','01','01','Cód Escrit.','Cod Oficina','Office Code',''} )
aAdd( aSXB, {'NS7NUH','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NS7NUH','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NS7NUH','4','01','01','Cód Escrit.','Cod Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7NUH','4','01','02','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7NUH','4','02','03','Cód Escrit.','Cod Oficina','Office Code','NS7_COD'} )
aAdd( aSXB, {'NS7NUH','4','02','04','Nome','Nombre','Name','NS7_NOME'} )
aAdd( aSXB, {'NS7NUH','5','01','','','','','NS7->NS7_COD'} )
aAdd( aSXB, {'NSB','1','01','DB','Retificacao de Time','Rectificacion Time','Team Adjustment','NSB'} )
aAdd( aSXB, {'NSB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSB','4','01','01','Codigo','Codigo','Code','NSB_COD'} )
aAdd( aSXB, {'NSB','4','01','02','Descricao','Descripcion','Description','NSB_DESC'} )
aAdd( aSXB, {'NSB','4','02','03','Descricao','Descripcion','Description','NSB_DESC'} )
aAdd( aSXB, {'NSB','4','02','04','Codigo','Codigo','Code','NSB_COD'} )
aAdd( aSXB, {'NSB','5','01','','','','','NSB->NSB_COD'} )
aAdd( aSXB, {'NSB','6','01','','','','','NSB->NSB_ATIVO =="1"'} )
aAdd( aSXB, {'NSQ','1','01','DB','Tipo de Contrato','Tipo de Contrato','Contract Type','NSQ'} )
aAdd( aSXB, {'NSQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSQ','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NSQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSQ','4','01','01','Codigo','Codigo','Code','NSQ_COD'} )
aAdd( aSXB, {'NSQ','4','01','02','Descrição','Descripcion','Description','NSQ_DESC'} )
aAdd( aSXB, {'NSQ','4','02','03','Codigo','Codigo','Code','NSQ_COD'} )
aAdd( aSXB, {'NSQ','4','02','04','Descrição','Descripcion','Description','NSQ_DESC'} )
aAdd( aSXB, {'NSQ','5','01','','','','','NSQ->NSQ_COD'} )
aAdd( aSXB, {'NST','1','01','DB','Grupo de Empresa','Grupo de Empresa','Company Group','NST'} )
aAdd( aSXB, {'NST','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NST','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NST','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NST','4','01','01','Código','Codigo','Code','NST_COD'} )
aAdd( aSXB, {'NST','4','01','02','Descrição','Descripcion','Description','NST_DESC'} )
aAdd( aSXB, {'NST','4','01','03','Cód Emp Mãe','Cod Emp Principal','Parent Comp Cd','NST_CEMPM'} )
aAdd( aSXB, {'NST','4','02','04','Código','Codigo','Code','NST_COD'} )
aAdd( aSXB, {'NST','4','02','05','Descrição','Descripcion','Description','NST_DESC'} )
aAdd( aSXB, {'NST','4','02','06','Cód Emp Mãe','Cod Emp Principal','Parent Comp Cd','NST_CEMPM'} )
aAdd( aSXB, {'NST','5','01','','','','','NST->NST_COD'} )
aAdd( aSXB, {'NTM','1','01','DB','Grupos de Revisores','Grupos de Revisores','Reviewer Groups','NTM'} )
aAdd( aSXB, {'NTM','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NTM','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NTM','3','01','01','Cadastra Novo','Registra Nuevo','New Registration','01'} )
aAdd( aSXB, {'NTM','4','01','01','Codigo','Codigo','Code','NTM_COD'} )
aAdd( aSXB, {'NTM','4','01','02','Descricao','Descripcion','Description','NTM_DESC'} )
aAdd( aSXB, {'NTM','4','02','01','Codigo','Codigo','Code','NTM_COD'} )
aAdd( aSXB, {'NTM','4','02','02','Descricao','Descripcion','Description','NTM_DESC'} )
aAdd( aSXB, {'NTM','5','01','','','','','NTM->NTM_COD'} )
aAdd( aSXB, {'NUL','1','01','DB','Tipo doc Juridico','Tipo doc Juridico','Legal Doc. Type','NUL'} )
aAdd( aSXB, {'NUL','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NUL','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NUL','3','01','01','Cadastra Novo','Registra Nuevo','Register New','01'} )
aAdd( aSXB, {'NUL','4','01','01','Codigo','Codigo','Code','NUL_COD'} )
aAdd( aSXB, {'NUL','4','01','02','Descricao','Descripcion','Description','NUL_DESC'} )
aAdd( aSXB, {'NUL','4','02','01','Codigo','Codigo','Code','NUL_COD'} )
aAdd( aSXB, {'NUL','4','02','02','Descricao','Descripcion','Description','NUL_DESC'} )
aAdd( aSXB, {'NUL','5','01','','','','','NUL->NUL_COD'} )
aAdd( aSXB, {'NUL','6','01','','','','',"NUL->NUL_ATIVO=='1'"} )
aAdd( aSXB, {'NUM','1','01','DB','Documentos Juridicos','Documentos Juridicos','Legal Documents','NUM'} )
aAdd( aSXB, {'NUM','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NUM','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NUM','3','01','01','Cadastra Nova','Registro Nueva','New Register','01'} )
aAdd( aSXB, {'NUM','4','01','01','Codigo','Codigo','Code','NUM_COD'} )
aAdd( aSXB, {'NUM','4','01','02','Documento','Documento','Document','NUM_DOC'} )
aAdd( aSXB, {'NUM','4','02','01','Codigo','Codigo','Code','NUM_COD'} )
aAdd( aSXB, {'NUM','4','02','02','Documento','Documento','Document','NUM_DOC'} )
aAdd( aSXB, {'NUM','5','01','','','','','NUM->NUM_COD'} )
aAdd( aSXB, {'NUM','5','02','','','','','NUM->NUM_DOC'} )
aAdd( aSXB, {'NUQNQ1','1','01','DB','Natureza Instância','Naturaleza Instancia','Instance class','NQ1'} )
aAdd( aSXB, {'NUQNQ1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NUQNQ1','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NUQNQ1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NUQNQ1','4','01','01','Código','Codigo','Code','NQ1_COD'} )
aAdd( aSXB, {'NUQNQ1','4','01','02','Descrição','Descripcion','Description','NQ1_DESC'} )
aAdd( aSXB, {'NUQNQ1','4','02','03','Código','Codigo','Code','NQ1_COD'} )
aAdd( aSXB, {'NUQNQ1','4','02','04','Descrição','Descripcion','Description','NQ1_DESC'} )
aAdd( aSXB, {'NUQNQ1','5','01','','','','','NQ1->NQ1_COD'} )
aAdd( aSXB, {'NUQNQ1','6','01','','','','','JURA95NQ1()'} )
aAdd( aSXB, {'NUQNT4','1','01','DB','Instancias','Instancias','Instances','NUQ'} )
aAdd( aSXB, {'NUQNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NUQNT4','4','01','01','Codigo','Codigo','Code','NUQ_COD'} )
aAdd( aSXB, {'NUQNT4','4','01','02','Instancia Atual','Instancia Actual','Current Instance','NUQ_INSATU'} )
aAdd( aSXB, {'NUQNT4','4','01','03','Instancia','Instancia','Instance','NUQ_INSTAN'} )
aAdd( aSXB, {'NUQNT4','4','01','04','Numero Processo','Numero Proceso','Process Number','NUQ_NUMPRO'} )
aAdd( aSXB, {'NUQNT4','4','01','05','Natureza Tipo Acao','Modalidad Tp Accion','Action Type Class',"Posicione('NQ1',1,xFilial('NQ1')+NUQ->NUQ_CNATUR,'NQ1_DESC')"} )
aAdd( aSXB, {'NUQNT4','4','01','06','Descricao Comarca','Descripcion Comarca','District Description',"Posicione('NQ6',1,xFilial('NQ6')+NUQ->NUQ_CCOMAR,'NQ6_DESC')"} )
aAdd( aSXB, {'NUQNT4','5','01','','','','','NUQ_COD'} )
aAdd( aSXB, {'NUQNT4','6','01','','','','',"(NUQ->NUQ_FILIAL==xFilial('NUQ')).And.(NUQ->NUQ_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NUR','1','01','DB','Dados Participante','Datos Participante','Employee Data','NUR'} )
aAdd( aSXB, {'NUR','2','01','01','Cod Part','Codigo Participante','Employee Code',''} )
aAdd( aSXB, {'NUR','4','01','01','Cod Part','Codigo Participante','Employee Code','NUR_CPART'} )
aAdd( aSXB, {'NUR','4','01','02','Apelido','Apodo','Last Name','NUR_APELI'} )
aAdd( aSXB, {'NUR','5','01','','','','','NUR->NUR_CPART'} )
aAdd( aSXB, {'NURHIE','1','01','RE','Consulta Hierarquia','Consulta Jerarquia','Hierarchy Query','NUR'} )
aAdd( aSXB, {'NURHIE','2','01','01','','','','JURF3NURHIE()'} )
aAdd( aSXB, {'NURHIE','5','01','','','','','""'} )
aAdd( aSXB, {'NURORD','1','01','DB','Participante Hierarq','Participante Jerarqu','Employee Hierarchy','NUR'} )
aAdd( aSXB, {'NURORD','2','01','01','Cod Part','Cod Participante','Employee Code',''} )
aAdd( aSXB, {'NURORD','4','01','01','Hiererquia','Jerarquia','Hierarchy','NUR_ORDHIE'} )
aAdd( aSXB, {'NURORD','4','01','02','Cod Part','Codigo Participante','Employee Code','NUR_CPART'} )
aAdd( aSXB, {'NURORD','4','01','03','Apelido','Apodo','Last Name','NUR_APELI'} )
aAdd( aSXB, {'NURORD','5','01','','','','','NUR->NUR_ORDHIE'} )
aAdd( aSXB, {'NUTNT0','1','01','DB','Contratos do Faturam','Contratos de Fact','Invoicing Contracts','NT0'} )
aAdd( aSXB, {'NUTNT0','2','01','05','Cód Cliente+Cód Loja','Cod Cliente+Cod Tda','Client Cd.+Store Cd.',''} )
aAdd( aSXB, {'NUTNT0','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NUTNT0','2','03','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NUTNT0','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NUTNT0','4','01','01','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','4','01','02','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','01','03','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','01','04','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','01','05','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','02','06','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','02','07','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','02','08','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','02','09','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','02','10','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','4','03','11','Código','Codigo','Code','NT0_COD'} )
aAdd( aSXB, {'NUTNT0','4','03','12','Descrição','Descripcion','Description','NT0_NOME'} )
aAdd( aSXB, {'NUTNT0','4','03','13','Cód Grp Cli','Cod Grp Cli','Cli. Grp. Cd.','NT0_CGRPCL'} )
aAdd( aSXB, {'NUTNT0','4','03','14','Cód Cliente','Cod Cliente','Client Cd.','NT0_CCLIEN'} )
aAdd( aSXB, {'NUTNT0','4','03','15','Cód Loja','Cod Tienda','Store Cd.','NT0_CLOJA'} )
aAdd( aSXB, {'NUTNT0','5','01','','','','','NT0->NT0_COD'} )
aAdd( aSXB, {'NUTNT0','9','01','AC','','','','JURA096'} )
aAdd( aSXB, {'NUZ','1','01','RE','Campos','Campos','Fields',''} )
aAdd( aSXB, {'NUZ','2','01','01','','','','JA158F3CPO("1")'} )
aAdd( aSXB, {'NUZ','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NV4NUE','1','01','RE','Lanc Tab Time Sheet','Asto ConTime Sheet','Time Sheet Tab Entry','NV4'} )
aAdd( aSXB, {'NV4NUE','2','01','01','','','','JA144F3NV4()'} )
aAdd( aSXB, {'NV4NUE','5','01','','','','','NV4->NV4_COD'} )
aAdd( aSXB, {'NVENUE','1','01','DB','Caso Time-Sheet','Caso Time-Sheet','Time-sheet case','NVE'} )
aAdd( aSXB, {'NVENUE','2','01','01','Cod Cliente+cod Loja','Cod.Cliente+Cod.Tien','Customer+Store Code',''} )
aAdd( aSXB, {'NVENUE','2','02','03','Núm Caso','Num.Caso','Case Number',''} )
aAdd( aSXB, {'NVENUE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NVENUE','4','01','01','Cód cliente','Cod.Cliente','Client Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENUE','4','01','02','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENUE','4','01','03','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','4','01','04','Título','Titulo','Document','NVE_TITULO'} )
aAdd( aSXB, {'NVENUE','4','02','05','Cód cliente','Cod.Cliente','Customer Code','NVE_CCLIEN'} )
aAdd( aSXB, {'NVENUE','4','02','06','Cód loja','Cod.Tienda','Store Code','NVE_LCLIEN'} )
aAdd( aSXB, {'NVENUE','4','02','07','Núm caso','Num.Caso','Case Number','NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','4','02','08','Título','Titulo','Title','NVE_TITULO'} )
aAdd( aSXB, {'NVENUE','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NVENUE','6','01','','','','','@#JA144NVE("NUEMASTER","NUE_CGRPCL","NUE_CCLIEN","NUE_CLOJA")'} )
aAdd( aSXB, {'NVENUT','1','01','RE','Casos','Casos','Cases','NVE'} )
aAdd( aSXB, {'NVENUT','2','01','01','','','','J096NVENUT()'} )
aAdd( aSXB, {'NVENUT','5','01','','','','','NVE->NVE_NUMCAS'} )
aAdd( aSXB, {'NY3NUQ','1','01','DB','Loc 4Nivel Instancia','Loc 4Nivel Instancia','Loc 4Level Instance','NY3'} )
aAdd( aSXB, {'NY3NUQ','2','01','01','Cod. Subvara','Cod. Subjurisd','Sub court',''} )
aAdd( aSXB, {'NY3NUQ','4','01','01','Cod. Subvara','Cod. Subjurisd','Sub court','NY3_COD'} )
aAdd( aSXB, {'NY3NUQ','4','01','02','Desc Subvara','Desc. Subjuris','Sub court','NY3_DESC'} )
aAdd( aSXB, {'NY3NUQ','5','01','','','','','NY3->NY3_COD'} )
aAdd( aSXB, {'NY3NUQ','6','01','','','','','@#JURA95NY3()'} )
aAdd( aSXB, {'RD0','1','01','DB','Cad. Particip.','Arch. Particip.','Particip. Record','RD0'} )
aAdd( aSXB, {'RD0','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'RD0','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'RD0','3','01','01','Cadastra Novo','Registra Nuevo','New Record','01#Apda020Inc#Apda020Vis("RD0",RD0->(RECNO()))'} )
aAdd( aSXB, {'RD0','4','01','01','Codigo Participante','Codigo Participante','Participant Codee','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0','4','01','02','Nome do Participante','Nombre Participante','Participant Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0','4','02','03','Nome do Participante','Nombre Participante','Participant Name','RD0->RD0_NOME'} )
aAdd( aSXB, {'RD0','4','02','04','Codigo Participante','Codigo Participante','Participant Code','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0','5','01','','','','','RD0->RD0_CODIGO'} )
aAdd( aSXB, {'RD0ATV','1','01','RE','Participantes Ativos','Participantes Activ','Active  Participants','RD0'} )
aAdd( aSXB, {'RD0ATV','2','01','01','','','',"JURF3RD0AT('1')"} )
aAdd( aSXB, {'RD0ATV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0NU9','1','01','RE','Participação cliente','Participacion client','Client participant','RD0'} )
aAdd( aSXB, {'RD0NU9','2','01','01','','','','JA148F3NU9()'} )
aAdd( aSXB, {'RD0NU9','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'RD0REV','1','01','RE','Revisores / Sócios','Revisores / Socios','Reviewers / Partners','RD0'} )
aAdd( aSXB, {'RD0REV','2','01','01','','','',"JURF3RD0AT('3')"} )
aAdd( aSXB, {'RD0REV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'SA1','1','01','DB','Cliente','Cliente','Customer','SA1'} )
aAdd( aSXB, {'SA1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SA1','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA1','2','03','03','CNPJ/CPF','RCPJ/RFC','CNPJ/CPF',''} )
aAdd( aSXB, {'SA1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA1','4','01','01','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1','4','01','02','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1','4','01','03','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','4','02','04','Codigo','Codigo','Code','A1_COD'} )
aAdd( aSXB, {'SA1','4','02','05','Loja','Tienda','Store','A1_LOJA'} )
aAdd( aSXB, {'SA1','4','02','06','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','4','03','07','CNPJ/CPF','RCPJ/RFC','CNPJ/CPF','A1_CGC'} )
aAdd( aSXB, {'SA1','4','03','08','Nome','Nombre','Name','A1_NOME'} )
aAdd( aSXB, {'SA1','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA1NUH','1','01','RE','Clientes','Clientes','Clients','SA1'} )
aAdd( aSXB, {'SA1NUH','2','01','01','','','','JURSA1PFL()'} )
aAdd( aSXB, {'SA1NUH','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NUH','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA1NUQ','1','01','RE','Clientes da Unidades','Clientes de Unidades','Unit Customers','SA1'} )
aAdd( aSXB, {'SA1NUQ','2','01','01','','','','J095CliNUQ()'} )
aAdd( aSXB, {'SA1NUQ','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NUQ','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA2','1','01','DB','Fornecedor','Proveedor','Supplier','SA2A'} )
aAdd( aSXB, {'SA2','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SA2','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA2','2','03','03','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF',''} )
aAdd( aSXB, {'SA2','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA2','4','01','01','Código','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2','4','01','02','Loja','Tienda','Store','A2_LOJA'} )
aAdd( aSXB, {'SA2','4','01','03','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2','4','02','04','Código','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2','4','02','05','Loja','Tienda','Store','A2_LOJA'} )
aAdd( aSXB, {'SA2','4','02','06','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2','4','03','07','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','A2_CGC'} )
aAdd( aSXB, {'SA2','4','03','08','Nome','Nombre','Name','Substr(A2_NOME,1,30)'} )
aAdd( aSXB, {'SA2','5','01','','','','','SA2->A2_COD'} )
aAdd( aSXB, {'SA2NUQ','1','01','DB','Correspondente','Correspondiente','Related','SA2'} )
aAdd( aSXB, {'SA2NUQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SA2NUQ','2','02','02','Razao Social','Razon social','Company Name',''} )
aAdd( aSXB, {'SA2NUQ','4','01','01','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2NUQ','4','01','02','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','4','01','03','Razao Social','Razon social','Company Name','A2_NOME'} )
aAdd( aSXB, {'SA2NUQ','4','02','04','Codigo','Codigo','Code','A2_COD'} )
aAdd( aSXB, {'SA2NUQ','4','02','05','Loja','Tienda','Unit','A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','4','02','06','Razao Social','Razon social','Company Name','A2_NOME'} )
aAdd( aSXB, {'SA2NUQ','5','01','','','','','SA2->A2_COD'} )
aAdd( aSXB, {'SA2NUQ','5','02','','','','','SA2->A2_LOJA'} )
aAdd( aSXB, {'SA2NUQ','6','01','','','','','@#JA95SA2NUQ()'} )
aAdd( aSXB, {'SA6JUR','1','01','DB','Banco não Bloqueados','Banco no Bloqueados','Bank not Blocked','SA6'} )
aAdd( aSXB, {'SA6JUR','2','01','01','Codigo + Nro Agencia','Codigo + Nr Agencia','Code + Branch No.',''} )
aAdd( aSXB, {'SA6JUR','4','01','01','Codigo','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6JUR','4','01','02','Nro Agencia','Nr Agencia','Branch No.','A6_AGENCIA'} )
aAdd( aSXB, {'SA6JUR','4','01','03','Nro Conta','Nr Cuenta','Account No.','A6_NUMCON'} )
aAdd( aSXB, {'SA6JUR','4','01','04','Nome Red.Bco','Nombre Red.Bco','Bank Name','A6_NREDUZ'} )
aAdd( aSXB, {'SA6JUR','4','01','05','Nome Agencia','Nombre Agencia','Branch Name','A6_NOMEAGE'} )
aAdd( aSXB, {'SA6JUR','5','01','','','','','SA6->A6_COD'} )
aAdd( aSXB, {'SA6JUR','5','02','','','','','SA6->A6_AGENCIA'} )
aAdd( aSXB, {'SA6JUR','5','03','','','','','SA6->A6_NUMCON'} )
aAdd( aSXB, {'SA6JUR','6','01','','','','','M->A6_BLOCKED=="2"'} )
aAdd( aSXB, {'SU5NUQ','1','01','RE','Advg do Corresponden','Abog de Correspond','Contracted Attorney','SU5'} )
aAdd( aSXB, {'SU5NUQ','2','01','01','','','','JA95F3SU5()'} )
aAdd( aSXB, {'SU5NUQ','5','01','','','','','SU5->U5_CODCONT'} )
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

aAdd( aSX9, {'NU1','001','NTS','NU1_CTAB+NU1_COD','NTS_CTAB+NTS_CHIST','S','1','N','','S','S'} )
aAdd( aSX9, {'NU2','001','NU3','NU2_COD','NU3_CCREDE','S','1','N','','S','S'} )
aAdd( aSX9, {'NU4','001','NU6','NU4_COD','NU6_CNOTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NU9','001','NUD','NU9_COD','NUD_CPARTI','S','1','N','','S','S'} )
aAdd( aSX9, {'NUE','001','NW0','NUE_COD','NW0_CTS','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','001','NW4','NUF_COD','NW4_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','002','NW0','NUF_COD','NW0_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUF','003','NVZ','NUF_COD','NVZ_CWO','S','1','N','','S','S'} )
aAdd( aSX9, {'NUK','001','NVF','NUK_COD','NVF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NUL','001','NUP','NUL_COD','NUP_CTPDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NUN','001','NUP','NUN_COD','NUP_CPEDRH','S','1','N','','S','S'} )
aAdd( aSX9, {'NUQ','001','NT4','NUQ_COD','NT4_CINSTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NUQ','002','NSU','NUQ_CAJURI+NUQ_INSTAN','NSU_CAJURI+NSU_INSTAN','S','1','N','','S','S'} )
aAdd( aSX9, {'NUR','001','NUS','NUR_CPART','NUS_CPART','S','1','N','','S','S'} )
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
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNU0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Cargo' )

PutHelp( "PNU0_CCARGO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU0_CCARGO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Cliente' )

PutHelp( "PNU0_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU0_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Da Loja' )

PutHelp( "PNU0_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU0_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição do Cliente' )

PutHelp( "PNU0_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU0_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Hist . Tabela de' )
aAdd( aHlpPor, 'Serviços' )

PutHelp( "PNU1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do histórico' )

PutHelp( "PNU1_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Tabela de Serviços' )

PutHelp( "PNU1_CTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_CTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês inicial' )

PutHelp( "PNU1_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês final' )

PutHelp( "PNU1_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Serviços' )

PutHelp( "PNU1_DTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_DTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda da Tabela de serviços' )

PutHelp( "PNU1_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda da tabela de' )
aAdd( aHlpPor, 'serviços' )

PutHelp( "PNU1_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo da tabela de serviços' )

PutHelp( "PNU1_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo da tabela de serviços' )

PutHelp( "PNU1_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU1_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNU2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Esc Credenciado' )

PutHelp( "PNU2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Esc Credenciado' )

PutHelp( "PNU2_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Escritorio' )

PutHelp( "PNU2_CESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Escritorio' )

PutHelp( "PNU2_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo Escritorio' )

PutHelp( "PNU2_CTIPOE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CTIPOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Escritorio' )

PutHelp( "PNU2_DTIPOE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_DTIPOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de Pessoa' )

PutHelp( "PNU2_TIPOPE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_TIPOPE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cpf / Cnpj' )

PutHelp( "PNU2_CNPJ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CNPJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Uf Esc Credenciado' )

PutHelp( "PNU2_UF    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_UF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contato Esc Credenciado' )

PutHelp( "PNU2_CONTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CONTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Advogado Resp' )

PutHelp( "PNU2_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Advogado Resp' )

PutHelp( "PNU2_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Endereco Esc Credenciado' )

PutHelp( "PNU2_ENDER1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_ENDER1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Email do Esc Credenciado' )

PutHelp( "PNU2_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Telefone Esc Credenciado' )

PutHelp( "PNU2_TELEFO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_TELEFO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Fax Esc Credenciado' )

PutHelp( "PNU2_FAX1  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_FAX1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Agencia' )

PutHelp( "PNU2_AGECIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_AGECIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fornecedor' )

PutHelp( "PNU2_CFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Fornecedor' )

PutHelp( "PNU2_DFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_DFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Banco' )

PutHelp( "PNU2_BANCO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_BANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Conta' )

PutHelp( "PNU2_CONTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cpf / Cnpj Conta' )

PutHelp( "PNU2_CPF_CN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_CPF_CN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero do Banco' )

PutHelp( "PNU2_NUMERO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_NUMERO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titular Conta' )

PutHelp( "PNU2_TITULA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU2_TITULA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNU3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Forncedor' )

PutHelp( "PNU3_CCREDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU3_CCREDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Fornecedor.' )

PutHelp( "PNU3_LOJA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU3_LOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Comarca' )

PutHelp( "PNU3_CCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU3_CCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Comarca' )

PutHelp( "PNU3_DCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU3_DCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNU4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fornecedor' )

PutHelp( "PNU4_CFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_CFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Loja Fornecedor' )

PutHelp( "PNU4_LFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_LFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Notas Forncedor' )

PutHelp( "PNU4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero Da Nota Fiscal' )

PutHelp( "PNU4_NUMNOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_NUMNOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Numero da Parcela' )

PutHelp( "PNU4_PARCEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_PARCEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Emissao Nota' )

PutHelp( "PNU4_DATAEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DATAEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Vencimento' )

PutHelp( "PNU4_DATAVE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DATAVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Dt Referencia' )

PutHelp( "PNU4_DATARF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DATARF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Moeda Honorarios' )

PutHelp( "PNU4_CMOEHO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_CMOEHO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo Moeda Honorarios' )

PutHelp( "PNU4_DMOEHO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DMOEHO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Honorario' )

PutHelp( "PNU4_VLRHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_VLRHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Moeda Despesa' )

PutHelp( "PNU4_CMOEDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_CMOEDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Simbolo Moeda Despesa' )

PutHelp( "PNU4_DMOEDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DMOEDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Despesa' )

PutHelp( "PNU4_VLRDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_VLRDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor da Nota Fiscal' )

PutHelp( "PNU4_VLRNOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_VLRNOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Status do Pagamento' )

PutHelp( "PNU4_STSJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_STSJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nota desdobrada?' )

PutHelp( "PNU4_NOTDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_NOTDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuário de Alteração da Observação' )

PutHelp( "PNU4_CUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_CUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da última alteração na observação' )

PutHelp( "PNU4_DATAUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DATAUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do usuário de alteração' )

PutHelp( "PNU4_DUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_DUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Observações da nota' )

PutHelp( "PNU4_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Aprovacao' )

PutHelp( "PNU4__USUAP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU4__USUAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNU5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fornecedor' )

PutHelp( "PNU5_CFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_CFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja do Fornecedor' )

PutHelp( "PNU5_LFORNE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_LFORNE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Sugestao' )

PutHelp( "PNU5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Tipo Contrato' )

PutHelp( "PNU5_CTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_CTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Tipo Contrato' )

PutHelp( "PNU5_DTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_DTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNU5_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Moeda' )

PutHelp( "PNU5_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor' )

PutHelp( "PNU5_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Detalhamento do Contrato' )

PutHelp( "PNU5_DETALH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_DETALH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Data Reajuste' )

PutHelp( "PNU5_DTREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_DTREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Anterior' )

PutHelp( "PNU5_VALANT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU5_VALANT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNU6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Desdobramento' )

PutHelp( "PNU6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Nota' )

PutHelp( "PNU6_CNOTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_CNOTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Desdobrado' )

PutHelp( "PNU6_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNU6_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Pasta' )

PutHelp( "PNU6_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod. Cliente' )

PutHelp( "PNU6_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja' )

PutHelp( "PNU6_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Cliente' )

PutHelp( "PNU6_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNU6_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Ativo Principal' )

PutHelp( "PNU6_PATIVO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_PATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Polo Passivo Principal' )

PutHelp( "PNU6_PPASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_PPASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do contrato.' )

PutHelp( "PNU6_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Tipo Contrato' )

PutHelp( "PNU6_CTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_CTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Tipo Contrato' )

PutHelp( "PNU6_DTCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_DTCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Início vigência contrato' )

PutHelp( "PNU6_INIVGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_INIVGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Fim Vigência Contrato' )

PutHelp( "PNU6_FIMVGN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU6_FIMVGN" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial' )

PutHelp( "PNU7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequêncial' )

PutHelp( "PNU7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do centro de custo.' )

PutHelp( "PNU7_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU7_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNU8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Função Escritório Jurídico' )

PutHelp( "PNU8_CFUNC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU8_CFUNC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente' )

PutHelp( "PNU8_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU8_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja' )

PutHelp( "PNU8_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU8_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Cliente' )

PutHelp( "PNU8_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU8_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNU9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participação' )

PutHelp( "PNU9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNU9_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja' )

PutHelp( "PNU9_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNU9_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante' )

PutHelp( "PNU9_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNU9_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de originação' )

PutHelp( "PNU9_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de originação' )

PutHelp( "PNU9_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentagem da participação' )

PutHelp( "PNU9_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial da participação' )

PutHelp( "PNU9_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data final da participação' )

PutHelp( "PNU9_DTFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NU9_DTFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNUA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de relatório' )

PutHelp( "PNUA_CTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUA_CTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de relatório' )

PutHelp( "PNUA_DTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUA_DTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNUA_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUA_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja' )

PutHelp( "PNUA_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUA_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNUB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNUB_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUB_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja' )

PutHelp( "PNUB_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUB_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de ativididade' )

PutHelp( "PNUB_CTPATI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUB_CTPATI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de atividade' )

PutHelp( "PNUB_DTPATI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUB_DTPATI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNUC_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUC_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja' )

PutHelp( "PNUC_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUC_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód do tipo de despesa' )

PutHelp( "PNUC_CTPDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUC_CTPDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de despesa' )

PutHelp( "PNUC_DTPDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUC_DTPDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da participação' )

PutHelp( "PNUD_CPARTI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_CPARTI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano mês de inicio do histórico' )

PutHelp( "PNUD_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano mês de término do histórico' )

PutHelp( "PNUD_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do cliente' )

PutHelp( "PNUD_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja do cliente' )

PutHelp( "PNUD_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNUD_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante' )

PutHelp( "PNUD_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNUD_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo originação' )

PutHelp( "PNUD_CTPORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_CTPORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do  tipo originação' )

PutHelp( "PNUD_DTPORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_DTPORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentagem da Participação' )

PutHelp( "PNUD_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Inicial da participação' )

PutHelp( "PNUD_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data final da participação' )

PutHelp( "PNUD_DTFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_DTFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Participação' )

PutHelp( "PNUD_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUD_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNUE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Marcar' )

PutHelp( "PNUE_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Time-Sheet' )

PutHelp( "PNUE_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data do Time-Sheet' )

PutHelp( "PNUE_DATATS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DATATS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'lançado através da sigla.' )

PutHelp( "PNUE_SIGLA1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_SIGLA1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod participante lancado' )

PutHelp( "PNUE_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome participante Lancado' )

PutHelp( "PNUE_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisado através da sigla.' )

PutHelp( "PNUE_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod participante revisado' )

PutHelp( "PNUE_CPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome participante revisad' )

PutHelp( "PNUE_DPART2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DPART2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Grupo de Clientes' )

PutHelp( "PNUE_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao grupo clientes' )

PutHelp( "PNUE_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do cliente' )

PutHelp( "PNUE_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da loja' )

PutHelp( "PNUE_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do cliente' )

PutHelp( "PNUE_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do caso' )

PutHelp( "PNUE_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do caso' )

PutHelp( "PNUE_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da atividade' )

PutHelp( "PNUE_CATIVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CATIVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da atividade' )

PutHelp( "PNUE_DATIVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DATIVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da UT Lancada' )

PutHelp( "PNUE_UTL   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_UTL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da UT Revisada' )

PutHelp( "PNUE_UTR   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_UTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora-Minuto lancado' )

PutHelp( "PNUE_HORAL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_HORAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora-Minuto revisado' )

PutHelp( "PNUE_HORAR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_HORAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora fracionada lancada' )

PutHelp( "PNUE_TEMPOL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_TEMPOL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora fracionada revisada' )

PutHelp( "PNUE_TEMPOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_TEMPOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da retificacao' )

PutHelp( "PNUE_CRETIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CRETIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da retificacao' )

PutHelp( "PNUE_DRETIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DRETIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo lanc tabelado' )

PutHelp( "PNUE_CLTAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CLTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao lanc tabelado' )

PutHelp( "PNUE_DLTAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DLTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod fase doc E-billing' )

PutHelp( "PNUE_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da fase doc E-billing' )

PutHelp( "PNUE_DFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod tarefa doc E-billing' )

PutHelp( "PNUE_CTAREF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CTAREF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tarefa doc E-billing' )

PutHelp( "PNUE_DTAREF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DTAREF" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da atividade e-billing' )

PutHelp( "PNUE_CTAREB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CTAREB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tarefa do documento padrão' )
aAdd( aHlpPor, 'de E-Billing.' )

PutHelp( "PNUE_DTAREB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DTAREB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Revisado' )

PutHelp( "PNUE_REVISA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_REVISA" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição da Cobrar o lancamento' )

PutHelp( "PNUE_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao do Time-Sheet' )

PutHelp( "PNUE_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de inclusao' )

PutHelp( "PNUE_DATAIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DATAIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora de inclusao' )

PutHelp( "PNUE_HORAIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_HORAIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de alteração do time-sheet' )

PutHelp( "PNUE_ALTDT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_ALTDT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Time-Sheet' )

PutHelp( "PNUE_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuário de alteraçao do time-sheet' )

PutHelp( "PNUE_CUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do participante de alteração do' )
aAdd( aHlpPor, 'time-sheet' )

PutHelp( "PNUE_SIGLAA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_SIGLAA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do usuário de alteração do' )
aAdd( aHlpPor, 'time-sheet' )

PutHelp( "PNUE_DUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da moeda tab hon' )

PutHelp( "PNUE_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da moeda' )

PutHelp( "PNUE_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Hora' )

PutHelp( "PNUE_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor do Time-Sheet' )

PutHelp( "PNUE_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod. moeda da Pre-Fatura' )

PutHelp( "PNUE_CMOED1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CMOED1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simb moeda da Pre-Fatura' )

PutHelp( "PNUE_DMOED1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_DMOED1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Ts na moeda da pre' )

PutHelp( "PNUE_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Pre-Fatura' )

PutHelp( "PNUE_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Cotacao 1' )

PutHelp( "PNUE_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor da Cotacao 2' )

PutHelp( "PNUE_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Time-Sheet Dividido' )

PutHelp( "PNUE_TSDIV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_TSDIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Time-Sheet Pai' )

PutHelp( "PNUE_CODPAI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CODPAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ano-mes do lancamento' )

PutHelp( "PNUE_ANOMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_ANOMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Marca OK' )

PutHelp( "PNUE_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria do participante.' )

PutHelp( "PNUE_CCATEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUE_CCATEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNUF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do WO' )

PutHelp( "PNUF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Situação do WO' )

PutHelp( "PNUF_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de emissão do WO' )

PutHelp( "PNUF_DTEMI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DTEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuário de emissão' )

PutHelp( "PNUF_USREMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_USREMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do motivo de emissão para WO.' )

PutHelp( "PNUF_CMOTEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_CMOTEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo de emissão para WO.' )

PutHelp( "PNUF_DMOTEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DMOTEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observação de Emissão' )

PutHelp( "PNUF_OBSEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_OBSEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de Cancelamento' )

PutHelp( "PNUF_DTCAN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DTCAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuário de cancelamento' )

PutHelp( "PNUF_USRCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_USRCAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observação de cancelament' )

PutHelp( "PNUF_OBSCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_OBSCAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do motivo de cancelamento de WO.' )

PutHelp( "PNUF_CMOTCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_CMOTCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo cancelamento do WO.' )

PutHelp( "PNUF_DMOTCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DMOTCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data em que o WO do Lançamento' )
aAdd( aHlpPor, 'foi contabilizado.' )

PutHelp( "PNUF_DTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Escritório' )

PutHelp( "PNUF_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Fatura' )

PutHelp( "PNUF_CFATU ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_CFATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Emissão Fatura' )

PutHelp( "PNUF_DTEMIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DTEMIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data vendimento fatura' )

PutHelp( "PNUF_DTVENF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DTVENF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código moeda fatura' )

PutHelp( "PNUF_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Símbolo Moeda Fatura' )

PutHelp( "PNUF_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor Faturado Honorários' )

PutHelp( "PNUF_VLFATH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_VLFATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da despesa faturada.' )

PutHelp( "PNUF_VLFATD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_VLFATD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor do Desconto' )

PutHelp( "PNUF_VLDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_VLDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Referência Inicial H' )

PutHelp( "PNUF_DREFIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DREFIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Referênca Final H' )

PutHelp( "PNUF_DREFFH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DREFFH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Referência Inicial D' )

PutHelp( "PNUF_DREFID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DREFID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data Referência Final D' )

PutHelp( "PNUF_DREFFD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_DREFFD" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual do valor da Fatura que sofreu' )
aAdd( aHlpPor, 'WO.' )

PutHelp( "PNUF_PERFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUF_PERFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNUG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código' )

PutHelp( "PNUG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do WO' )

PutHelp( "PNUG_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do cliente' )

PutHelp( "PNUG_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Loja' )

PutHelp( "PNUG_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Caso' )

PutHelp( "PNUG_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNUG_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Título do caso' )

PutHelp( "PNUG_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da moeda do caso' )

PutHelp( "PNUG_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Símbolo da moeda' )

PutHelp( "PNUG_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor do WO para o caso' )

PutHelp( "PNUG_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUG_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial' )

PutHelp( "PNUH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente' )

PutHelp( "PNUH_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Loja' )

PutHelp( "PNUH_LOJA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_LOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Perfil do cliente' )

PutHelp( "PNUH_PERFIL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_PERFIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla' )

PutHelp( "PNUH_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Sócio Responsável' )

PutHelp( "PNUH_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Sócio Responsável' )

PutHelp( "PNUH_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Permitir a criação de novos Assuntos' )
aAdd( aHlpPor, 'Jurídicos?' )

PutHelp( "PNUH_AJNV  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_AJNV" )

aHlpPor := {}
aAdd( aHlpPor, 'Mostra as despesas discriminadas no' )
aAdd( aHlpPor, 'relatório?' )

PutHelp( "PNUH_DSPDIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DSPDIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Envia faturas por e-mail?' )

PutHelp( "PNUH_EMFAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_EMFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório Originador' )

PutHelp( "PNUH_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Escritório Originador' )

PutHelp( "PNUH_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório a Faturar' )

PutHelp( "PNUH_CESCR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CESCR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Escritório' )

PutHelp( "PNUH_DESCR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DESCR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Moeda' )

PutHelp( "PNUH_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda' )

PutHelp( "PNUH_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Pagamento das Faturas (1 -' )
aAdd( aHlpPor, 'Depósito Bancário / 2 - Boleto)' )

PutHelp( "PNUH_FPAGTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_FPAGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do Banco para Faturamento' )

PutHelp( "PNUH_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Número da Agência para Faturamento' )

PutHelp( "PNUH_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Número da Conta Corrente para' )
aAdd( aHlpPor, 'Faturamento' )

PutHelp( "PNUH_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Banco para Faturamento' )

PutHelp( "PNUH_DBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Agência para Faturamento' )

PutHelp( "PNUH_DAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma do Relatório' )

PutHelp( "PNUH_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma do Relatório' )

PutHelp( "PNUH_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma da Carta de Cobrança' )

PutHelp( "PNUH_CIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma da Carta de Cobrança' )

PutHelp( "PNUH_DIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Relatório' )

PutHelp( "PNUH_CRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Relatório' )

PutHelp( "PNUH_DRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Relatório da Carta de Cobrança' )

PutHelp( "PNUH_CCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Carta de Cobrança' )

PutHelp( "PNUH_DCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tabela de Honorários' )

PutHelp( "PNUH_CTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Honorários' )

PutHelp( "PNUH_DTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Cadastro (Provisório /' )
aAdd( aHlpPor, 'Definitivo)' )

PutHelp( "PNUH_SITCAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_SITCAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Cliente (Potencial /' )
aAdd( aHlpPor, 'Efetivo)' )

PutHelp( "PNUH_SITCLI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_SITCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Efetivação do Cadastro' )

PutHelp( "PNUH_DTEFT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DTEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Incica se o cadastro está ativo' )

PutHelp( "PNUH_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Encerramento' )

PutHelp( "PNUH_DTENC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DTENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Utiliza Eletronic Billing?' )

PutHelp( "PNUH_UTEBIL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_UTEBIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Empresa de Eletronic Billing' )

PutHelp( "PNUH_CEMP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CEMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Empresa de Eletronic' )
aAdd( aHlpPor, 'Billing' )

PutHelp( "PNUH_DEMP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DEMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Endereço Internacional utiliza na carta' )
aAdd( aHlpPor, 'de cobrança do faturamento de serviços' )

PutHelp( "PNUH_ENDI  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_ENDI" )

aHlpPor := {}
aAdd( aHlpPor, 'Dia de Vencimento do Cliente' )

PutHelp( "PNUH_DIAVEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DIAVEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Dia Máximo para emissão das faturas' )

PutHelp( "PNUH_DIAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DIAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se será criado casos' )
aAdd( aHlpPor, 'automaticamente pelo SIGAJURI' )

PutHelp( "PNUH_CASAUT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CASAUT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Grupo de Empresa' )

PutHelp( "PNUH_CGRPEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CGRPEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do grupo de empresa' )

PutHelp( "PNUH_DGRPEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_DGRPEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação de Cadastro' )

PutHelp( "PNUH_OBSCAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_OBSCAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação de Faturamento' )

PutHelp( "PNUH_OBSFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_OBSFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente E-Billing' )

PutHelp( "PNUH_CLIEBI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_CLIEBI" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero de Identificacao do registro da' )
aAdd( aHlpPor, 'empresa na junta comercial.' )

PutHelp( "PNUH_NIRE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUH_NIRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Retirar ?' )

PutHelp( "PNUI_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Sequencial' )

PutHelp( "PNUI_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNUI_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja' )

PutHelp( "PNUI_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNUI_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNUI_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de NUI_DCASO' )

PutHelp( "PNUI_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento da fatura' )

PutHelp( "PNUI_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Parcela' )

PutHelp( "PNUI_PARC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_PARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da fatura' )

PutHelp( "PNUI_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da moeda' )

PutHelp( "PNUI_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo da moeda' )

PutHelp( "PNUI_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da parcela de exito que sera' )
aAdd( aHlpPor, 'impresso no relatorio de faturamento' )

PutHelp( "PNUI_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Situacao' )

PutHelp( "PNUI_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Pre-Fatura' )

PutHelp( "PNUI_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Cotacao 1' )

PutHelp( "PNUI_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Cotacao 2' )

PutHelp( "PNUI_COTAC2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_COTAC2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Maxima Data Emissao' )

PutHelp( "PNUI_DTAEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_DTAEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Marca OK' )

PutHelp( "PNUI_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUI_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNUJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da condicao' )

PutHelp( "PNUJ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do cliente' )

PutHelp( "PNUJ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da loja do cliente' )

PutHelp( "PNUJ_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do caso' )

PutHelp( "PNUJ_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod tipo condicao' )

PutHelp( "PNUJ_CTCOND", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_CTCOND" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor inicial' )

PutHelp( "PNUJ_VLRINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_VLRINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor final' )

PutHelp( "PNUJ_VLRFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_VLRFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ano inicial' )

PutHelp( "PNUJ_ANOINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_ANOINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ano Final' )

PutHelp( "PNUJ_ANOFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_ANOFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual sobre condicoo' )

PutHelp( "PNUJ_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor corrigido pela taxa' )

PutHelp( "PNUJ_VLCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_VLCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data base de correcao' )

PutHelp( "PNUJ_DTBASE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_DTBASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod. taxa de correcao' )

PutHelp( "PNUJ_CTAXA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUJ_CTAXA" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNUK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Participacao no caso' )

PutHelp( "PNUK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNUK_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja' )

PutHelp( "PNUK_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNUK_NUMCAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_NUMCAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNUK_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do participante' )

PutHelp( "PNUK_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do participante' )

PutHelp( "PNUK_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do tipo de originacao' )

PutHelp( "PNUK_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do tipo de originacao' )

PutHelp( "PNUK_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de participacao' )

PutHelp( "PNUK_PERC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_PERC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial da participacao' )

PutHelp( "PNUK_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Data final da participacao' )

PutHelp( "PNUK_DTFIN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_DTFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Marca' )

PutHelp( "PNUK_MARCA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUK_MARCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo Documento' )
aAdd( aHlpPor, 'Jurídico' )

PutHelp( "PNUL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Tipo Documento' )

PutHelp( "PNUL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Tipo Documento' )

PutHelp( "PNUL_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Documento com periodo' )

PutHelp( "PNUL_PERIOD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_PERIOD" )

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Cadastro' )

PutHelp( "PNUL_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Email do Responsável' )

PutHelp( "PNUL_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUL_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNUM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código' )

PutHelp( "PNUM_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial da Entidade' )

PutHelp( "PNUM_FILENT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_FILENT" )

aHlpPor := {}
aAdd( aHlpPor, 'Entidade' )

PutHelp( "PNUM_ENTIDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_ENTIDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Entidade' )

PutHelp( "PNUM_CENTID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_CENTID" )

aHlpPor := {}
aAdd( aHlpPor, 'Documento' )

PutHelp( "PNUM_DOC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_DOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do Documento' )

PutHelp( "PNUM_NUMERO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_NUMERO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNUM_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Extensão' )

PutHelp( "PNUM_EXTEN ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUM_EXTEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNUN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Assunto Juridico' )

PutHelp( "PNUN_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNUN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Pedido' )

PutHelp( "PNUN_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Proxima Audiencia' )

PutHelp( "PNUN_DTPAUD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_DTPAUD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçã do Prazo de Entrega' )

PutHelp( "PNUN_DTENTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_DTENTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNUN_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Justificativa Atraso' )

PutHelp( "PNUN_JUSTIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUN_JUSTIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )

PutHelp( "PNUO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNUO_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUO_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNUO_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUO_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ativo' )

PutHelp( "PNUO_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUO_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNUP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Pedido' )

PutHelp( "PNUP_CPEDRH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_CPEDRH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNUP_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do documento' )

PutHelp( "PNUP_CTPDOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_CTPDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Documento' )

PutHelp( "PNUP_DTPDOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_DTPDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Inicial' )

PutHelp( "PNUP_DTINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Final' )

PutHelp( "PNUP_DTFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_DTFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Observacao' )

PutHelp( "PNUP_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUP_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNUQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod do Assunto Juridico' )

PutHelp( "PNUQ_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Instancia' )

PutHelp( "PNUQ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Instancia Atual' )

PutHelp( "PNUQ_INSATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_INSATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Instancia' )

PutHelp( "PNUQ_INSTAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_INSTAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero do Processo' )

PutHelp( "PNUQ_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Da Natureza Juridica' )

PutHelp( "PNUQ_CNATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CNATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Da Natureza Juridica' )

PutHelp( "PNUQ_DNATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DNATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Tipo de Acao' )

PutHelp( "PNUQ_CTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Ação' )

PutHelp( "PNUQ_DTIPAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTIPAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Comarca' )

PutHelp( "PNUQ_CCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Da Comarca' )

PutHelp( "PNUQ_DCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Localizacao 2º Nivel' )

PutHelp( "PNUQ_CLOC2N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CLOC2N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Localizacao 2o Nivel' )

PutHelp( "PNUQ_DLOC2N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DLOC2N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Localizacao 3º Nivel' )

PutHelp( "PNUQ_CLOC3N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CLOC3N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Localizacao 3o Nivel' )

PutHelp( "PNUQ_DLOC3N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DLOC3N" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo de Localização do 4º Nível' )

PutHelp( "PNUQ_CLOC4N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CLOC4N" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Localização do 4º Nível' )

PutHelp( "PNUQ_DLOC4N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DLOC4N" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Correspondente' )

PutHelp( "PNUQ_CCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja do Correspondente' )

PutHelp( "PNUQ_LCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_LCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Correspondente' )

PutHelp( "PNUQ_DCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Codigo do Advogado' )

PutHelp( "PNUQ_CADVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CADVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Advogado' )

PutHelp( "PNUQ_DADVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DADVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da decisao' )

PutHelp( "PNUQ_CDECIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CDECIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Da decisao' )

PutHelp( "PNUQ_DDECIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DDECIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Da decisao' )

PutHelp( "PNUQ_DTDECI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTDECI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Observacao' )

PutHelp( "PNUQ_OBSERV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_OBSERV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Execucao' )

PutHelp( "PNUQ_EXECUC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_EXECUC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Da Execucao' )

PutHelp( "PNUQ_DTEXEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTEXEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Flag mail 1' )

PutHelp( "PNUQ_FLAG01", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_FLAG01" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de distribuicao' )

PutHelp( "PNUQ_DTDIST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTDIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do cliente da unidade' )

PutHelp( "PNUQ_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código da loja da unidade' )

PutHelp( "PNUQ_LCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_LCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a razão social do cliente da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o nome fantasia da unidade' )

PutHelp( "PNUQ_NOMEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_NOMEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de sociedade (simples,' )
aAdd( aHlpPor, 'limitada, anônima, etc.) da unidade' )

PutHelp( "PNUQ_CTPSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CTPSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a descrição do tipo de sociedade' )
aAdd( aHlpPor, 'da unidade' )

PutHelp( "PNUQ_DTPSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTPSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica as denominações anteriores da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_DENOM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DENOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data de constituição da unidade' )

PutHelp( "PNUQ_DTCONS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DTCONS" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a inscrição estadual da unidade' )

PutHelp( "PNUQ_INSEST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_INSEST" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a inscrição municipal da unidade' )

PutHelp( "PNUQ_INSMUN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_INSMUN" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica Número de Identificação do' )
aAdd( aHlpPor, 'Registro de Empresas na Junta Comercial' )
aAdd( aHlpPor, 'da unidade' )

PutHelp( "PNUQ_NIRE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_NIRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número do alvará da unidade' )

PutHelp( "PNUQ_ALVARA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_ALVARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a classificação nacional de' )
aAdd( aHlpPor, 'atividade econômica da unidade' )

PutHelp( "PNUQ_CNAE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CNAE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o endereço de logradouro da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_LOGRAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_LOGRAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o número do endereço de' )
aAdd( aHlpPor, 'logradouro da unidade' )

PutHelp( "PNUQ_LOGNUM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_LOGNUM" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o complemento do endereço de' )
aAdd( aHlpPor, 'logradouro da unidade' )

PutHelp( "PNUQ_COMPLE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_COMPLE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o nome do bairro do logradouro da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_BAIRRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_BAIRRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o nome do estado da unidade' )

PutHelp( "PNUQ_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do município da unidade' )

PutHelp( "PNUQ_CMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a descrição do município da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_DMUNIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_DMUNIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do endereço postal da' )
aAdd( aHlpPor, 'unidade' )

PutHelp( "PNUQ_CEP   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUQ_CEP" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNUR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante' )

PutHelp( "PNUR_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Apelido do Participante' )

PutHelp( "PNUR_APELI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_APELI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Ordem Hierárquica (Não é' )
aAdd( aHlpPor, 'possível repetir), normalmente' )
aAdd( aHlpPor, 'utilizado no resumo dos relatórios de' )
aAdd( aHlpPor, 'faturamento' )

PutHelp( "PNUR_ORDHIE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_ORDHIE" )

aHlpPor := {}
aAdd( aHlpPor, 'Horas por Dia Disponível' )

PutHelp( "PNUR_HRDIAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_HRDIAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Horas por dia para bloqueio' )

PutHelp( "PNUR_HRDIAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_HRDIAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNUR_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Escritório' )

PutHelp( "PNUR_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Da Categoria' )

PutHelp( "PNUR_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Da Categoria' )

PutHelp( "PNUR_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o participante participa da' )
aAdd( aHlpPor, 'distribuição de lucros?' )

PutHelp( "PNUR_PARTDI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_PARTDI" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o profissional requer' )
aAdd( aHlpPor, 'aprovação do Time Sheet' )

PutHelp( "PNUR_APRTS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_APRTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o participante será revisor' )
aAdd( aHlpPor, 'de faturamento.' )

PutHelp( "PNUR_REVFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_REVFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Comissão de Faturamento' )

PutHelp( "PNUR_COMFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_COMFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Grupo de Time Sheet' )

PutHelp( "PNUR_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Grupo de Time Sheet' )

PutHelp( "PNUR_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de Dias de Corte do Time' )
aAdd( aHlpPor, 'Sheet' )

PutHelp( "PNUR_QTDCOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_QTDCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Corte do Time Sheet' )

PutHelp( "PNUR_HRCOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_HRCOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Permitir manipulação de Lançamentos em' )
aAdd( aHlpPor, 'Casos Encerrados ou sem permissão no' )
aAdd( aHlpPor, 'Tipo de Lançamento no Caso? (Opções Sim' )
aAdd( aHlpPor, 'ou Não)' )

PutHelp( "PNUR_CASOEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_CASOEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Permite manipulação de Lançamentos após' )
aAdd( aHlpPor, 'o corte do faturamento? (Opções Sim ou' )
aAdd( aHlpPor, 'Não)' )

PutHelp( "PNUR_PERIOD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_PERIOD" )

aHlpPor := {}
aAdd( aHlpPor, 'Permite somente a inclusão de' )
aAdd( aHlpPor, 'Lançamentos após o corte do' )
aAdd( aHlpPor, 'faturamento? (Opções Sim ou Não)' )

PutHelp( "PNUR_PERINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_PERINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Permite somente a alteração de' )
aAdd( aHlpPor, 'Lançamentos após o corte do' )
aAdd( aHlpPor, 'faturamento? (Opções Sim ou Não)' )

PutHelp( "PNUR_PERALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_PERALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Permite somente a exclusão de' )
aAdd( aHlpPor, 'Lançamentos após o corte do' )
aAdd( aHlpPor, 'faturamento? (Opções Sim ou Não)' )

PutHelp( "PNUR_PEREXC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_PEREXC" )

aHlpPor := {}
aAdd( aHlpPor, 'indica se o participante é sócio do' )
aAdd( aHlpPor, 'escritório' )

PutHelp( "PNUR_SOCIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_SOCIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Permite Alt Lanc com Pre' )

PutHelp( "PNUR_LCPRE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUR_LCPRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNUS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Participante' )

PutHelp( "PNUS_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes inicial' )

PutHelp( "PNUS_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes final' )

PutHelp( "PNUS_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNUS_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Escritório' )

PutHelp( "PNUS_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Categoria' )

PutHelp( "PNUS_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Categoria' )

PutHelp( "PNUS_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o participante é sócio do' )
aAdd( aHlpPor, 'escritório' )

PutHelp( "PNUS_SOCIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_SOCIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Horas por Dia Disponível' )

PutHelp( "PNUS_HRDIAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_HRDIAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Horas por dia para bloqueio' )

PutHelp( "PNUS_HRDIAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_HRDIAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Ordem Hierarquica do' )
aAdd( aHlpPor, 'participante no escritório' )

PutHelp( "PNUS_ORDHIE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_ORDHIE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Centro de Custo' )

PutHelp( "PNUS_CC    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUS_CC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNUT_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do contrato' )

PutHelp( "PNUT_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNUT_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Loja' )

PutHelp( "PNUT_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Desccrição de Nome do Cliente' )

PutHelp( "PNUT_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNUT_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Caso' )

PutHelp( "PNUT_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNUT_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod. Revisor' )

PutHelp( "PNUT_CPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_CPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do revisor' )

PutHelp( "PNUT_DPART1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUT_DPART1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial de Sistema' )

PutHelp( "PNUU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNUU_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja do cliente' )

PutHelp( "PNUU_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNUU_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes inicial' )

PutHelp( "PNUU_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mes final' )

PutHelp( "PNUU_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Tabela de Honorarios' )

PutHelp( "PNUU_CTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Honorarios' )

PutHelp( "PNUU_DTABH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_DTABH" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Tabela de Servicos' )

PutHelp( "PNUU_CTABS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CTABS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Servicos' )

PutHelp( "PNUU_DTABS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_DTABS" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Valor Hora (1=Fixo, 2=Limite)' )

PutHelp( "PNUU_TPHORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_TPHORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Hora' )

PutHelp( "PNUU_VLHORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_VLHORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Escritorio' )

PutHelp( "PNUU_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do escritorio' )

PutHelp( "PNUU_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da area juridica' )

PutHelp( "PNUU_CAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da area juridica' )

PutHelp( "PNUU_DAREAJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_DAREAJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da subarea juridica' )

PutHelp( "PNUU_CSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_CSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da subarea juridica' )

PutHelp( "PNUU_DSUBAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUU_DSUBAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNUV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Assunto Juridico' )

PutHelp( "PNUV_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Alt Proc Encerrad' )

PutHelp( "PNUV_USUALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_USUALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Dt Alt Processo Encerrado' )

PutHelp( "PNUV_DTALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_DTALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Motivo Alteracao' )

PutHelp( "PNUV_CMOTIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_CMOTIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Motivo' )

PutHelp( "PNUV_DMOTIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_DMOTIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Justificativa' )

PutHelp( "PNUV_JUSTIF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUV_JUSTIF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNUW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Coodigo Excecao Tabela de Honorarios por' )
aAdd( aHlpPor, 'Categoria' )

PutHelp( "PNUW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do cliente' )

PutHelp( "PNUW_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da loja do cliente' )

PutHelp( "PNUW_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do caso' )

PutHelp( "PNUW_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-Mes Inicial' )

PutHelp( "PNUW_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-Mes Fim' )

PutHelp( "PNUW_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da categoria' )

PutHelp( "PNUW_CCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_CCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da categoria' )

PutHelp( "PNUW_DCAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_DCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor original da categoria no periodo' )

PutHelp( "PNUW_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Regra para o desconto/acrescimo (1 -' )
aAdd( aHlpPor, 'Percentual / 2 - Valor / 3 - Fixo)' )

PutHelp( "PNUW_REGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_REGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor para Ajustar conforme a regra' )

PutHelp( "PNUW_VALOR2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_VALOR2" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Ajustado conforme a regra:Adiciona' )
aAdd( aHlpPor, 'o Percentual informado ao valor da' )
aAdd( aHlpPor, 'categoria, Soma o valor informado ao' )
aAdd( aHlpPor, 'valor da categoria, ou utiliza somente o' )
aAdd( aHlpPor, 'valor Fixo informado.' )

PutHelp( "PNUW_VALOR3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUW_VALOR3" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Agrupamento de' )
aAdd( aHlpPor, 'Campos' )

PutHelp( "PNUX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela' )

PutHelp( "PNUX_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo Função' )

PutHelp( "PNUX_FUNCAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_FUNCAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CodGrp' )

PutHelp( "PNUX_CODGRP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_CODGRP" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de exibição do grupo na tela' )

PutHelp( "PNUX_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descritivo do Agrupamento' )

PutHelp( "PNUX_GRUPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_GRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Agrupamento em Ingles' )

PutHelp( "PNUX_GRUENG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_GRUENG" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Agrupamento em Espanhol' )

PutHelp( "PNUX_GRUSPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_GRUSPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo' )
aAdd( aHlpPor, '1 - Agrupamento' )
aAdd( aHlpPor, '2 - Separador' )

PutHelp( "PNUX_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUX_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Campos do' )
aAdd( aHlpPor, 'Agrupamento' )

PutHelp( "PNUY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de tabela' )

PutHelp( "PNUY_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'função' )

PutHelp( "PNUY_FUNCAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_FUNCAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo de agrupamento.' )

PutHelp( "PNUY_CODGRP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_CODGRP" )

aHlpPor := {}
aAdd( aHlpPor, 'Campos do Sistema' )

PutHelp( "PNUY_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNUY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de pasta do campo' )

PutHelp( "PNUY_FOLDER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUY_FOLDER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNUZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo' )

PutHelp( "PNUZ_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUZ_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de descpo' )

PutHelp( "PNUZ_DESCPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUZ_DESCPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de catjur' )

PutHelp( "PNUZ_CTAJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUZ_CTAJUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de DTAJUR' )

PutHelp( "PNUZ_DTAJUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NUZ_DTAJUR" )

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
