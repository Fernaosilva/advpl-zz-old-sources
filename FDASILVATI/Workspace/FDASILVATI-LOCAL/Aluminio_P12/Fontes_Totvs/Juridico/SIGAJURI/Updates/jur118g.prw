#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118G
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118G( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118G", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118G" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118G" )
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
			MsgStop( "Atualização não Realizada.", "JUR118G" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118G" )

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

aAdd( aSX2, {'NX0',cPath,'NX0'+cEmpr,'PRE-FATURA','PRE-FACTURA','PRO FORMA INVOICE',0,'C','','','N','NX0_FILIAL+NX0_COD','C','C',77} )
aAdd( aSX2, {'NX1',cPath,'NX1'+cEmpr,'Pre-fatura Caso','Pre-Factura Caso','Case Pro Forma Invoice',0,'C','','','N','NX1_FILIAL+NX1_CPREFT+NX1_CCONTR+NX1_CJCONT+NX1_CCLIEN+NX1_CLOJA+NX1_CCASO','C','C',77} )
aAdd( aSX2, {'NX2',cPath,'NX2'+cEmpr,'PRE-FATURA PARTICIPANTE','PRE-FACTURA PARTICIPANTE','PARTICIPANT PRO FORMA INVOICE',0,'C','','','N','NX2_FILIAL+NX2_CPREFT+NX2_CPART+NX2_CCLIEN+NX2_CLOJA+NX2_CCONTR+NX2_CCASO+NX2_CODSEQ','C','C',77} )
aAdd( aSX2, {'NX3',cPath,'NX3'+cEmpr,'Tabelas para o migrador','Tablas para el migrador','Tables for Migrator',0,'C','','','N','NX3_FILIAL+NX3_COD','C','C',77} )
aAdd( aSX2, {'NX4',cPath,'NX4'+cEmpr,'Historico de Cobranca','Historial de Cobro','Collection History',0,'C','','','N','NX4_FILIAL+NX4_COD','C','C',77} )
aAdd( aSX2, {'NX5',cPath,'NX5'+cEmpr,'Fila de Geracao de Faturas','Fila de Generacion de Facturas','Pro Forma Invoice Gen Queue',0,'C','','','N','NX5_FILIAL+NX5_COD','C','C',77} )
aAdd( aSX2, {'NX6',cPath,'NX6'+cEmpr,'Câmbios Da Fatura','Cambios de la Factura','Invoice Exchange',0,'C','','','N','NX6_FILIAL+NX6_CFILA+NX6_CMOEDA','C','C',77} )
aAdd( aSX2, {'NX7',cPath,'NX7'+cEmpr,'CASOS FILA GERACAO DE FATURA','CASOS FILA GENER. DE FACTURA','INVOICE GENERATION QUEUE CASES',0,'C','','','N','NX7_FILIAL+NX7_CFILA+NX7_CCLIEN+NX7_CLOJA+NX7_CCASO','C','C',77} )
aAdd( aSX2, {'NX8',cPath,'NX8'+cEmpr,'Contratos Da Pre-fatura','Contratos de Pre-Factura','Pro Forma Invoice Contracts',0,'C','','','N','NX8_FILIAL+NX8_CPREFT+NX8_CCONTR','C','C',77} )
aAdd( aSX2, {'NX9',cPath,'NX9'+cEmpr,'Contratos Temp Para Pre-fatura','Contratos Temp Para Pre-factur','Temp Contracts for PF Invoice',0,'C','','','N','NX9_FILIAL+NX9_CODUSR+NX9_CCLIEN+NX9_CLOJA+NX9_CCONTR+NX9_CJCONT+NX9_CFTADC','C','C',77} )
aAdd( aSX2, {'NXA',cPath,'NXA'+cEmpr,'Fatura','Factura','Invoice',0,'C','','','N','NXA_FILIAL+NXA_CESCR+NXA_COD','C','C',77} )
aAdd( aSX2, {'NXB',cPath,'NXB'+cEmpr,'Contratos Da Fatura','Contratos de Factura','Invoice Contracts',0,'C','','','N','NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCLIEN+NXB_CLOJA+NXB_CCONTR','C','C',77} )
aAdd( aSX2, {'NXC',cPath,'NXC'+cEmpr,'Casos Da Fatura','Casos de Factura','Invoice Cases',0,'C','','','N','NXC_FILIAL+NXC_CESCR+NXC_CFATUR+NXC_CCLIEN+NXC_CLOJA+NXC_CCONTR+NXC_CCASO','C','C',77} )
aAdd( aSX2, {'NXD',cPath,'NXD'+cEmpr,'Participantes Da Fatura','Participantes de Factura','Invoice Partcipants',0,'C','','','N','NXD_FILIAL+NXD_CFATUR+NXD_CESCR+NXD_CCLIEN+NXD_CLOJA+NXD_CCASO+NXD_CPART+NXD_CSEQ','C','C',77} )
aAdd( aSX2, {'NXE',cPath,'NXE'+cEmpr,'Resumo de despesas Da Fatura','Resumen de gastos de Factura','Summary of PF Inv Expenses',0,'C','','','N','NXE_FILIAL+NXE_CFATUR+NXE_CESCR+NXE_FILIAD+NXE_CCLIEN+NXE_CLOJA+NXE_CCASO+NXE_CTPDSP','C','C',77} )
aAdd( aSX2, {'NXF',cPath,'NXF'+cEmpr,'CAMBIOS UTILIZADOS NA FATURA','CAMBIOS UTILIZADOS EN LA FACT.','EXCHANGE USED IN INVOICE',0,'C','','','N','NXF_COD+NXF_CFATUR+NXF_CESCR+NXF_CMOEDA','C','C',77} )
aAdd( aSX2, {'NXG',cPath,'NXG'+cEmpr,'Pagadores','Pagadores','Payer',0,'C','','','N','','C','C',77} )
aAdd( aSX2, {'NXH',cPath,'NXH'+cEmpr,'Protocólo','Protocolo','Receipt',0,'C','','','N','NXH_FILIAL+NXH_COD','C','C',77} )
aAdd( aSX2, {'NXI',cPath,'NXI'+cEmpr,'Faturas do Protocólo','Facturas del Protocolo','Protocol Invoices',0,'C','','','N','NXI_FILIAL+NXI_CPROT+NXI_CESCR+NXI_CFAT','C','C',77} )
aAdd( aSX2, {'NXJ',cPath,'NXJ'+cEmpr,'Vias do Protocolo','Copias de Protocolo','Copy of receipt',0,'C','','','N','NXJ_FILIAL+NXJ_COD+NXJ_CPROT','C','C',77} )
aAdd( aSX2, {'NXK',cPath,'NXK'+cEmpr,'Tipo Parcela','Tipo Cuota','Type Installment',0,'C','','','N','NXK_FILIAL+NXK_COD','C','C',77} )
aAdd( aSX2, {'NXL',cPath,'NXL'+cEmpr,'Descrição de Parcela p/ Idioma','Descripcion de Cuota p/Idioma','Install.Desc.by/Language',0,'C','','','N','NXL_FILIAL+NXL_COD+NXL_CDEPAR+NXL_CIDIOM','C','C',77} )
aAdd( aSX2, {'NXM',cPath,'NXM'+cEmpr,'DOCS RELACIONADOS A FATURA','DOCS. RELACIONADOS CON LA FACT','DOCS RELATED TO INVOICE',0,'C','','','S','','C','C',77} )
aAdd( aSX2, {'NXN',cPath,'NXN'+cEmpr,'SERVIÇOS TABELADOS E-BILLING	','SERV. ESTIPULADOS E-BILLING','FIXED E-BILLING SERVICES',0,'C','','','N','NXN_FILIAL+NXN_CDOC+NXN_COD','C','C',77} )
aAdd( aSX2, {'NXO',cPath,'NXO'+cEmpr,'Serv Tab E-Billing (de/para)','Serv Tab E-Billing (de/a)','E-Billing Tab Serv (from/to)',0,'C','','','N','NXO_FILIAL+NXO_CDOC+NXO_CSRVTB+NXO_CSRVTJ','C','C',77} )
aAdd( aSX2, {'NXP',cPath,'NXP'+cEmpr,'Pagadores','Pagadores','Payers',0,'C','','','N','','C','C',77} )
aAdd( aSX2, {'NXQ',cPath,'NXQ'+cEmpr,'Cotações Mensais','Cotizaciones mensuales','Monthly Quotation',0,'C','','','N','NXQ_FILIAL+NXQ_ANOMES+NXQ_CMOEDA','C','C',77} )
aAdd( aSX2, {'NXR',cPath,'NXR'+cEmpr,'CAMBIOS DA PRE-FATURA','CAMBIOS DA PREFACTURA','PRE INVOICE EXCHANGES',0,'C','','','N','NXR_FILIAL+NXR_CPREFT+NXR_CMOEDA','C','C',77} )
aAdd( aSX2, {'NXT',cPath,'NXT'+cEmpr,'NEGOCIACAO','NEGOCIACION','NEGOTIATION',0,'C','','','S','NXT_FILIAL+NXT_COD','C','C',76} )
aAdd( aSX2, {'NXU',cPath,'NXU'+cEmpr,'SITUACAO ENVOLVIDO','SITUACION INVOLUCRADO','PERSON STATUS',0,'C','','','S','NXU_FILIAL+NXU_COD','C','C',76} )
aAdd( aSX2, {'NXV',cPath,'NXV'+cEmpr,'CADASTRO DE MOTIVO DE WO','ARCHIVO DE MOTIVO DE WO','WO REASON FILE',0,'C','','','S','NXV_FILIAL+NXV_COD','C','C',77} )
aAdd( aSX2, {'NXW',cPath,'NXW'+cEmpr,'HISTORICO OBS CORRESPONDENTE','HISTORIAL OBS CORRESPOND.','CORR.NOTE HISTORY',0,'C','','','S','NXW_FILIAL+NXW_COD','C','C',76} )
aAdd( aSX2, {'NXX',cPath,'NXX'+cEmpr,'Assuntos Relacionados','Asuntos Relacionados','Related Subjects',0,'C','','','S','NXX_FILIAL+NXX_CAJURO+NXX_CAJURD','C','C',76} )
aAdd( aSX2, {'NXY',cPath,'NXY'+cEmpr,'ADITIVOS','ADICIONALES','AMENDMENT',0,'C','','','S','NXY_FILIAL+NXY_CAJURI+NXY_COD','C','C',76} )
aAdd( aSX2, {'NXZ',cPath,'NXZ'+cEmpr,'Tipo de Aditivo','Tipo de Adicional','Additve Type',0,'C','','','S','NXZ_FILIAL+NXZ_COD','C','C',76} )
aAdd( aSX2, {'NY0',cPath,'NY0'+cEmpr,'Tipo de Contrato','Tipo de Contrato','Contract Type',0,'C','','','S','NY0_FILIAL+NY0_COD','C','C',76} )
aAdd( aSX2, {'NY1',cPath,'NY1'+cEmpr,'HISTÓRICO REMANEJAMENTO CASO','HISTORIAL REMANEJO CASO','CASE RECOMPOSITION HISTORY',0,'C','','','S','NY1_FILIAL+NY1_CCLIEN+NY1_CLOJA+NY1_CCASO+STR(NY1_SEQ)','C','C',77} )
aAdd( aSX2, {'NY2',cPath,'NY2'+cEmpr,'Restrição Grupo de Clientes','Restriccion Grupo de Clientes','Customer Group Restriction',0,'C','','','S','NY2_FILIAL+NY2_CCONF+NY2_CGRUP','C','C',76} )
aAdd( aSX2, {'NY3',cPath,'NY3'+cEmpr,'LOCALIZACAO 4º NIVEL','UBICACION 4º NIVEL','LOCALIZATION 4th LEVEL',0,'C','','','S','NY3_FILIAL+NY3_COD','C','C',76} )
aAdd( aSX2, {'NY4',cPath,'NY4'+cEmpr,'Modalidade de Licitação','Modalidade de licitação','Bidding Modality',0,'C','','','S','NY4_FILIAL+NY4_COD','C','C',76} )
aAdd( aSX2, {'NY5',cPath,'NY5'+cEmpr,'Critério de Julgamento','Critério de julgamento','Judgement Criteria',0,'C','','','S','NY5_FILIAL+NY5_COD','C','C',76} )
aAdd( aSX2, {'NY6',cPath,'NY6'+cEmpr,'Marcas e Patentes','Marcas e patentes','Trademarks and Patents',0,'C','','','N','NY6_FILIAL+NY6_COD','C','C',76} )
aAdd( aSX2, {'NY7',cPath,'NY7'+cEmpr,'Situação Marca','Situacion marca','Brand Status',0,'C','','','S','NY7_COD+NY7_DESC','C','C',76} )
aAdd( aSX2, {'NY8',cPath,'NY8'+cEmpr,'Natureza de Marca','Modalidad de marca','Brand Class',0,'C','','','S','NY8_FILIAL+NY8_COD','C','C',76} )
aAdd( aSX2, {'NY9',cPath,'NY9'+cEmpr,'ÁREA DE NEGÓCIO','AREA DE NEGOCIO','BUSINESS AREA',0,'C','','','N','NY9_FILIAL+NY9_COD','C','C',76} )
aAdd( aSX2, {'NYA',cPath,'NYA'+cEmpr,'TIPO DE SOLICITAÇÃO','TIPO DE SOLICITUD','TYPE OF REQUEST',0,'C','','','N','NYA_FILIAL+NYA_COD','C','C',76} )
aAdd( aSX2, {'NYB',cPath,'NYB'+cEmpr,'TIPOS DE ASSUNTOS JURÍDICOS','TIPOS DE ASUNTOS JURIDICOS','Legal subject types',0,'C','','','N','NYB_FILIAL+NYB_COD','C','C',76} )
aAdd( aSX2, {'NYC',cPath,'NYC'+cEmpr,'Tipos Assunt Jurídicos X Guias','Tipos Asunt Juridicos vs Form','Legal subject types x forms',0,'C','','','N','NYC_FILIAL+NYC_CTPASJ+NYC_TABELA','C','C',76} )
aAdd( aSX2, {'NYD',cPath,'NYD'+cEmpr,'EXCEÇÕES DE CAMPO','EXCEPCIONES DE CAMPO','FIELD EXEMPT.',0,'C','','','N','NYD_FILIAL+NYD_CTPASJ+NYD_CAMPO','C','C',76} )
aAdd( aSX2, {'NYE',cPath,'NYE'+cEmpr,'TABELAS CONFIG GRID PESQUISA','TABLAS CONFIG.GRILLA BUSQUEDA','SEARCH GRID CONF.TABLES',0,'C','','','N','NYE_FILIAL+NYE_CPESQ+NYE_TABELA','C','C',76} )
aAdd( aSX2, {'NYF',cPath,'NYF'+cEmpr,'TABELAS RELAC CONFIG GRID PESQ','TABLAS VINC.CONFIG.GRILLA BUSQ','SRCH GRID CONFIG RELAT TABLES',0,'C','','','N','NYF_FILIAL+NYF_CTABPR+NYF_TABELA+NYF_APELID','C','C',76} )
aAdd( aSX2, {'NYG',cPath,'NYG'+cEmpr,'CAMPOS CONFIG GRID PESQUISA','CAMPOS CONFIG.GRILLA BUSQUEDA','SEARCH GRID CONFIG FIELDS',0,'C','','','N','NYG_FILIAL+NYG_CTABPR+NYG_CTABRE+NYG_CAMPO','C','C',76} )
aAdd( aSX2, {'NYH',cPath,'NYH'+cEmpr,'ORDEM CAMPOS GRID PESQUISA','ORDEN CAMPOS GRILLA BUSQUEDA','SEARCH GRID FIELD ORDER',0,'C','','','N','NYH_FILIAL+NYH_CPESQ+NYH_APELID+NYH_CAMPO','C','C',76} )
aAdd( aSX2, {'NYI',cPath,'NYI'+cEmpr,'Tipo de Outorga','Tipo de Otorgamiento','Grant Type',0,'C','','','S','NYI_FILIAL+NYI_COD','C','C',76} )
aAdd( aSX2, {'NYJ',cPath,'NYJ'+cEmpr,'Unidades','Unidades','Units',0,'C','','','S','NYJ_FILIAL+NYJ_COD','C','C',76} )
aAdd( aSX2, {'NYK',cPath,'NYK'+cEmpr,'Restrição de Escritório','Restriccion de oficina','Firm Restriction',0,'C','','','S','NYK_FILIAL+NYK_CCONF+NYK_CESCR','C','C',76} )
aAdd( aSX2, {'NYL',cPath,'NYL'+cEmpr,'Restrição de Área','Restriccion de area','Area Restriction',0,'C','','','S','NYL_FILIAL+NYL_CCONF+NYL_CAREA','C','C',76} )
aAdd( aSX2, {'NYM',cPath,'NYM'+cEmpr,'Textos','Textos','Texts',0,'C','','','S','NYM_FILIAL+NYM_NOME','C','C',76} )
aAdd( aSX2, {'NYN',cPath,'NYN'+cEmpr,'Variáveis','Variables','Variable',0,'C','','','S','NYN_FILIAL+NYN_NOME','C','C',76} )
aAdd( aSX2, {'NYO',cPath,'NYO'+cEmpr,'Configuração X Variáveis X Txt','ConfiguracionXVariablesX Txt','Configuration x Variable x Txt',0,'C','','','S','NYO_FILIAL+NYO_CODCON+NYO_NOMVAR','C','C',76} )
aAdd( aSX2, {'NYP',cPath,'NYP'+cEmpr,'Acordos','Acuerdos','Agreements',0,'C','','','S','NYP_FILIAL+NYP_CAJURI+NYP_COD','C','C',76} )
aAdd( aSX2, {'NYQ',cPath,'NYQ'+cEmpr,'Status Acordo','Estatus Acuerdo','Agreement Status',0,'C','','','S','NYQ_FILIAL+NYQ_COD','C','C',76} )
aAdd( aSX2, {'NYR',cPath,'NYR'+cEmpr,'Parâmetros Sincronização','Parametros Sincronizacion','Synchronization Parameters',0,'C','','','S','NYR_FILIAL+NYR_PARAM','C','C',76} )
aAdd( aSX2, {'NYS',cPath,'NYS'+cEmpr,'Fila de Sincronização','Fila de Sincronizacion','Synchronization Queue',0,'C','','','S','NYS_FILIAL+NYS_CODIGO','C','C',76} )
aAdd( aSX2, {'NYT',cPath,'NYT'+cEmpr,'Equitrac - Configuração Geral','Equitrac - Configuracion gral.','Equitrac - General Config.',0,'C','','','N','NYT_FILIAL+NYT_COD+NYT_ATIVO','C','C',76} )
aAdd( aSX2, {'NYU',cPath,'NYU'+cEmpr,'Equitrac - Config. Arquivos','Equitrac - Config. archivos','Equitrac - File Config.',0,'C','','','N','NYU_FILIAL+NYU_CODCFG+NYU_COD','C','C',76} )
aAdd( aSX2, {'NYV',cPath,'NYV'+cEmpr,'Equitrac - Config Despesas','Equitrac - Config Gastos','Equitrac - Expense Config.',0,'C','','','N','NYV_FILIAL+NYV_CODCFG+NYV_TIPO','C','C',76} )
aAdd( aSX2, {'NYW',cPath,'NYW'+cEmpr,'EQUITRAC - ARQUIVOS','EQUITRAC - ARCHIVOS','EQUITRAC - FILES',0,'C','','','N','NYW_FILIAL+NYW_DATA+NYW_TIPO','C','C',76} )
aAdd( aSX2, {'NYX',cPath,'NYX'+cEmpr,'EQUITRAC - ARQUIVOS DETALHES','EQUITRAC - ARCHIVOS DETALLES','EQUITRAC - FILES DETAILS',0,'C','','','N','NYX_CODARQ+NYX_COD+NYX_CCLIEN+NYX_CLOJA+NYX_CCASO+STR(NYX_VALOR)','C','C',76} )
aAdd( aSX2, {'NYY',cPath,'NYY'+cEmpr,'Equitrac-Config-Descr. Idioma','Equitrac-Config-Descr. Idioma','Equitrac-Config-Language Descr',0,'C','','','N','NYY_FILIAL+NYY_CODCFG+NYY_TIPO+NYY_CIDIOM','C','C',76} )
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


aAdd( aSX3, {{'NX0',.T.},{'01',.T.},{'NX0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'02',.T.},{'NX0_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação da Pré-Fatura',.T.},{'Situacion Prefactura',.T.},{'Pre Invoice Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'JS',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'03',.T.},{'NX0_DSITUA',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Des Situação',.T.},{'Desc. situac',.T.},{'Status Desc.',.T.},{'Descrição Situação',.T.},{'Descripcion de situacion',.T.},{'Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,tabela( ' + SIMPLES + 'JS' + SIMPLES + ', NX0->NX0_SITUAC, .F. ),' + DUPLAS  + '' + DUPLAS  + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"tabela( 'JS', NX0->NX0_SITUAC, .F. )",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'04',.T.},{'NX0_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-Fat',.T.},{'Cod Fact Pre',.T.},{'PF Inv. Code',.T.},{'Código da Pré-Fatura',.T.},{'Codigo de Factura Previa',.T.},{'Pro Forma Inv. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'05',.T.},{'NX0_DTEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Emissão',.T.},{'Fch Emision',.T.},{'Issue Date',.T.},{'Data de Emissão',.T.},{'Fecha de Emision',.T.},{'Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'06',.T.},{'NX0_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Curr. Code',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'07',.T.},{'NX0_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DMOEDA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DMOEDA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'08',.T.},{'NX0_VLFATH',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Hon',.T.},{'Valor Hon',.T.},{'Fee Vl',.T.},{'Valor de Honorários',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'09',.T.},{'NX0_VLFATD',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor de Despesa',.T.},{'Valor de Gastos',.T.},{'Expense Value',.T.},{'@E 99,999,999,999.99',.T.},{'JANX0_VDES()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NX0_DESP")=="1".And.FwFldGet("NX0_ALTPER")=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'10',.T.},{'NX0_DESCON',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Desc Lin.',.T.},{'V Desc Lin.',.T.},{'Lin.Disc.Vl.',.T.},{'Valor de desconto Linear',.T.},{'Valor de descuento lineal',.T.},{'Linear Discount Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'11',.T.},{'NX0_TPDESC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Descont',.T.},{'Tipo Desc',.T.},{'Disc. Type',.T.},{'Tipo de Desconto Especial',.T.},{'Tipo de Dto. Especial',.T.},{'Type of Special Discount',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor;2=Percentual',.T.},{'1=Valor;2=Porcentaje',.T.},{'1=Value;2=Percentage',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'12',.T.},{'NX0_DESCH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Desc Espec',.T.},{'V Desc Espec',.T.},{'Sp. Disc. Vl',.T.},{'Valor Desconto Especial',.T.},{'Valor descuento especial',.T.},{'Special Discount Value',.T.},{'@E 999,999,999.99',.T.},{'J202DscAcr("NX0_DESCH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'13',.T.},{'NX0_PDESCH',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Desc Espec',.T.},{'% Desc Espec',.T.},{'Spec.Disc. %',.T.},{'Percentual Desc Especial',.T.},{'Porcentaje Desc Especial',.T.},{'Special Disc. Percentage',.T.},{'@E 9,999,999.99999999',.T.},{'J202DscAcr("NX0_PDESCH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'14',.T.},{'NX0_VDESCT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'V Total Desc',.T.},{'V Total Desc',.T.},{'Disc.Tot. Vl',.T.},{'Valor total de desconto',.T.},{'Valor total de descuento',.T.},{'Discount Total Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'15',.T.},{'NX0_TPACRE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Acresc',.T.},{'Tipo Aumento',.T.},{'Add Type',.T.},{'Tipo de Acréscimo',.T.},{'Tipo de Aumento',.T.},{'Addition type',.T.},{'',.T.},{"Pertence('12').Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valor;2=Percentual',.T.},{'1=Valor;2=Porcentaje',.T.},{'1=Value;2=Percentage',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'16',.T.},{'NX0_ACRESH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Acrs Honor',.T.},{'V Acrs Honor',.T.},{'FeeAddValue',.T.},{'Valor Acrésc Honorários',.T.},{'Valor Aum Honorarios',.T.},{'Fee Additional Value',.T.},{'@E 999,999,999.99',.T.},{'J202DscAcr("NX0_ACRESH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'17',.T.},{'NX0_PACREH',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Acrs Honor',.T.},{'% Acrs Honor',.T.},{'AddedHonor%',.T.},{'Percentual Acresc Honor',.T.},{'Porcentaje Acrec.Honor.',.T.},{'Added Honor Percentage',.T.},{'@E 9,999,999.99999999',.T.},{'J202DscAcr("NX0_PACREH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'18',.T.},{'NX0_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit',.T.},{'Cod Ofic.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'19',.T.},{'NX0_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nombr Ofic',.T.},{'Firm Name',.T.},{'Nome do Escritório',.T.},{'Nombre de Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DESCR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DESCR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'20',.T.},{'NX0_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'21',.T.},{'NX0_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contrat',.T.},{'Nombre Cont',.T.},{'Contract Nam',.T.},{'Nome do Contrato',.T.},{'Nombre de Contrato',.T.},{'Contract Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DCONTR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DCONTR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'22',.T.},{'NX0_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Junc Con',.T.},{'Cod Junc Con',.T.},{'Grouping Cd',.T.},{'Código Junção Contratos',.T.},{'Codigo Juncion Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'23',.T.},{'NX0_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Rev',.T.},{'Sigla Rev',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NX0_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NX0_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NX0->NX0_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NX0->NX0_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'24',.T.},{'NX0_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Revisor',.T.},{'Cod Revisor',.T.},{'Reviewer Cd',.T.},{'Codigo do Revisor',.T.},{'Codigo de Revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'25',.T.},{'NX0_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Revisor',.T.},{'Nombre Revis',.T.},{'Reviewer Nam',.T.},{'Nome do Revisor',.T.},{'Nombre de Revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DPART' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DPART")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'26',.T.},{'NX0_DINITS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ini TS',.T.},{'Fecha Ini TS',.T.},{'Start TS Dt',.T.},{'Data Inicial Time Sheet',.T.},{'Fecha Inicial Time Sheet',.T.},{'Start Time Sheet Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'27',.T.},{'NX0_DFIMTS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim TS',.T.},{'Fecha Fin TS',.T.},{'End TS Dt',.T.},{'Data Final Time Sheet',.T.},{'Fecha Final Time Sheet',.T.},{'End Time Sheet Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'28',.T.},{'NX0_DINIDP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ini Des',.T.},{'Fecha Ini Ga',.T.},{'Start Exp Dt',.T.},{'Data Início Despesas',.T.},{'Fecha Inicio Gastos',.T.},{'Start Expense Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'29',.T.},{'NX0_DFIMDP',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim Des',.T.},{'Fecha Fin Ga',.T.},{'End Exp Dt',.T.},{'Data Final das Despesas',.T.},{'Fecha Final de Gastos',.T.},{'End Expense Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'30',.T.},{'NX0_DINITB',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Ini Tab',.T.},{'Fecha Ini Co',.T.},{'Fix.Ent.S.Dt',.T.},{'Data Início Lanc Tabelado',.T.},{'Fecha Inicio Asto Control',.T.},{'Fixed Entry Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'31',.T.},{'NX0_DFIMTB',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Fim Tab',.T.},{'Fecha Fin Co',.T.},{'Fix.Ent.E.Dt',.T.},{'Data Final Lanc Tabelado',.T.},{'Fecha Final Reg Cont',.T.},{'End Date of Fixed Entry',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'32',.T.},{'NX0_DFIMFX',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Fim Fixo',.T.},{'Fc Fin Fijo',.T.},{'End Fixed Dt',.T.},{'Data Final do Fixo',.T.},{'Fecha Final de Fijo',.T.},{'End Fixed Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'33',.T.},{'NX0_DINIFX',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ini Fixo',.T.},{'Fc Ini Fijo',.T.},{'St Fixed Dt',.T.},{'Data Início do Fixo',.T.},{'Fecha Inicial del Fijo',.T.},{'Fixed Start Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'34',.T.},{'NX0_USRALT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part Alt',.T.},{'Cod Part Mod',.T.},{'Ch.Par.Cd.',.T.},{'Cód Part Alteração',.T.},{'Cod Part modificacion',.T.},{'Change Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'35',.T.},{'NX0_DTALT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Alt',.T.},{'Fecha Mod',.T.},{'Chg.Date',.T.},{'Últ data alteração pré',.T.},{'Ult. fecha modific. prev',.T.},{'Prev. change last date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'36',.T.},{'NX0_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Time Sheet?',.T.},{'Time Sheet',.T.},{'Time Sheet?',.T.},{'Existe Time Sheet na pré',.T.},{'Existe Time Sheet en pre',.T.},{'There is Time Sheet in pr',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'37',.T.},{'NX0_DESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Despesa?',.T.},{'Gasto',.T.},{'Expense?',.T.},{'Existe Despesa na pré',.T.},{'Existe Gasto en la pre',.T.},{'Expense in the PF Inv.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'38',.T.},{'NX0_LANTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanc Tab?',.T.},{'Ast Cont.',.T.},{'Fixed Entry?',.T.},{'Existe Lanc Tabelado pré?',.T.},{'Existe Asto Contr.pre',.T.},{'Prev Fixed Table Entry?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'39',.T.},{'NX0_FIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fixo?',.T.},{'Fijo',.T.},{'Fixed?',.T.},{'Existe Hon Fixo na pré?',.T.},{'Existe Hon Fijo en pre',.T.},{'Is there Prev Fix Time?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'40',.T.},{'NX0_FATADC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fat Adic ?',.T.},{'Fact Adic',.T.},{'Add. Inv.?',.T.},{'Pré-Fatura de Fat Adic ?',.T.},{'Prefactura de Fact Adic',.T.},{'Add Inv Pro forma?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'41',.T.},{'NX0_CODEXI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Êxito?',.T.},{'Exito',.T.},{'Success',.T.},{'Pré-Fatura de Êxito?',.T.},{'Prefactura de Exito',.T.},{'Sucess Proforma?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'42',.T.},{'NX0_CGRUPO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Grupo',.T.},{'Cod Grupo',.T.},{'Group Code',.T.},{'Código Grupo de Clientes',.T.},{'Codigo Grupo de Clientes',.T.},{'Customer Group Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'43',.T.},{'NX0_DGRUPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Group Desc',.T.},{'Descrição Grupo Clientes',.T.},{'Descripcion Grupo Cliente',.T.},{'Customer Group Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DGRUPO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DGRUPO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'44',.T.},{'NX0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'45',.T.},{'NX0_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'46',.T.},{'NX0_DCLIEN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'47',.T.},{'NX0_CFTADC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad',.T.},{'Add Inv Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'48',.T.},{'NX0_CPAREX',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Êxito',.T.},{'Cod Exito',.T.},{'Succ Code',.T.},{'Código de Êxito',.T.},{'Codigo de Exito',.T.},{'Success Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'49',.T.},{'NX0_CCONTA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contato',.T.},{'Cod Contacto',.T.},{'Contact Code',.T.},{'Código do Contato',.T.},{'Codigo del Contacto',.T.},{'Contact Code',.T.},{'',.T.},{"(ExistCpo('SU5',M->NX0_CCONTA,1).And.JA202VSU5()).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SU5NX0',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'! empty(NX0_CCLIEN)',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'50',.T.},{'NX0_DCONTA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nombre Cont',.T.},{'Contact Name',.T.},{'Nome do Contato',.T.},{'Nombre de Contato',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DCONTA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DCONTA")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'51',.T.},{'NX0_CTPHON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo de Hon',.T.},{'Tipo de Hon',.T.},{'Fee Type',.T.},{'Tipo de Honorários',.T.},{'Tipo de Honorarios',.T.},{'Fee Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_CTPHON' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_CTPHON")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'52',.T.},{'NX0_DTPHON',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tp Hon',.T.},{'Desc Tp Hon',.T.},{'Fee Type Des',.T.},{'Descrição do Tipo de Hon',.T.},{'Descrip. Tipo de Honor.',.T.},{'Fee Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DTPHON' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DTPHON")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'53',.T.},{'NX0_SITCB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Sit. Cob Pré',.T.},{'Sit. Cob Pre',.T.},{'Pre Coll Sta',.T.},{'Situação Cobrança Pré',.T.},{'Situac. Cobro Pre',.T.},{'Pre Collection Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSC',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'54',.T.},{'NX0_DSITCB',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Sit Cob',.T.},{'Desc Sit Cob',.T.},{'Col. St. Des',.T.},{'Descrição Situação Cob',.T.},{'Descrip. Situac. Cobr',.T.},{'Cob Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DSITCB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DSITCB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'55',.T.},{'NX0_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inc Pré',.T.},{'Fc Inc Pre',.T.},{'Prev. Add Dt',.T.},{'Data de Inclusão da Pré',.T.},{'Fecha Inclusion de Pre',.T.},{'Prev. Addition Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'56',.T.},{'NX0_REVIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Pré Revisada',.T.},{'Pre Revisada',.T.},{'Reviewed Pre',.T.},{'Pré-Fatura Revisada?',.T.},{'Prefactura Revisada',.T.},{'Pre-Invoice Reviewed?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'57',.T.},{'NX0_DTLIB',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Lib Rev',.T.},{'Fecha Ap Rev',.T.},{'Rev Rel Date',.T.},{'Data de Liberação Revisão',.T.},{'Fecha Liberac. Revision',.T.},{'Review Release Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'58',.T.},{'NX0_TPEMI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Emi Pré',.T.},{'Tp Emi Pre',.T.},{'PFI Iss. Tp.',.T.},{'Tipo de Emissão da Pré',.T.},{'Tipo de Emis.de Pre',.T.},{'P forma invoice issue tp',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fatura;2=Minuta;3=Aguardar',.T.},{'1=Factura;2=Minuta;3=Aguardar',.T.},{'1=Invoice;2=Draft;3=Wait',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'59',.T.},{'NX0_OBSFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Fat',.T.},{'Obs Fact',.T.},{'Invoic. Note',.T.},{'Observação Faturamento',.T.},{'Observacion Facturacion',.T.},{'Invoicing Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'60',.T.},{'NX0_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód User',.T.},{'Cod User',.T.},{'User Code',.T.},{'Cód do Usuário',.T.},{'Cod del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'61',.T.},{'NX0_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'62',.T.},{'NX0_ALTPER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp de Ajuste',.T.},{'Tp de Ajuste',.T.},{'Adjustm.Type',.T.},{'Tipo de Ajuste',.T.},{'Tipo de Ajuste',.T.},{'Type of Adjustment',.T.},{'',.T.},{"Pertence('123').or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Tempo;2=Ultimo;3=Todos',.T.},{'1=Tiempo;2=Último;3=Todos',.T.},{'1=Time;2=Last;3=All',.T.},{'',.T.},{'JURA202W("NX0_ALTPER")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'63',.T.},{'NX0_VTS',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor TS',.T.},{'Valor TS',.T.},{'TS Value',.T.},{'Valor de Time Sheet',.T.},{'Valor de Time Sheet',.T.},{'Time Sheet Value',.T.},{'@E 99,999,999,999.99',.T.},{'JANX0_VTS ()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NX0_TS") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'64',.T.},{'NX0_DMAXEM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Máx Emi',.T.},{'Fch Max Emi',.T.},{'Issue Max Dt',.T.},{'Data Máxima de Emissão',.T.},{'Fecha Maxima de Emision',.T.},{'Issue Maximum Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'65',.T.},{'NX0_VTSANT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Vlr TS Anter',.T.},{'Val TS Anter',.T.},{'RoundPrevTS',.T.},{'Vlr TS Anterior Arredonda',.T.},{'Val TS Anterior redondea',.T.},{'Round Previous TS Amount',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'66',.T.},{'NX0_PERFAT',.T.},{'N',.T.},{6,.T.},{2,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual do valor',.T.},{'Porcentaj del valor',.T.},{'Value Percentage',.T.},{'@E 999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'100',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'67',.T.},{'NX0_VLRHFA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Hon Fa',.T.},{'Valor Hon Fa',.T.},{'Inv Fee Vl',.T.},{'Valor Honorário da Fatura',.T.},{'Valor Honorario de Factur',.T.},{'Invoice Fee Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'68',.T.},{'NX0_VLRDFA',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor Des Fa',.T.},{'Valor Gast F',.T.},{'Inv Exp Vl',.T.},{'Valor Despesa da Fatura	',.T.},{'Valor gasto de Factura',.T.},{'Invoice Expense Value',.T.},{'@E 99,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'69',.T.},{'NX0_FATOLD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fat Anti',.T.},{'Cod Fact Ad',.T.},{'OldInvCode',.T.},{'Cód Fatura Antiga (Canc)',.T.},{'Cod Factura Antig (Anul)',.T.},{'Old Invoice Code (Canc)',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'70',.T.},{'NX0_ESCOLD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Esc Anti',.T.},{'Cod Esc Anti',.T.},{'Old EscCode',.T.},{'Cód Esc Fat Ant(Canc)',.T.},{'Cod Esc Fac Ant (Anul)',.T.},{'Old Inv. Off Code(Canc)',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'71',.T.},{'NX0_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi Rel',.T.},{'Cod Idi Inf',.T.},{'R Lang Code',.T.},{'Código Idioma Relatório',.T.},{'Codigo Idioma Informe',.T.},{'Report Language Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'72',.T.},{'NX0_USUEMI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part Emi',.T.},{'Cod Part Em',.T.},{'Is.Par.Cd.',.T.},{'Cód Participante Emissão',.T.},{'Cod Participante Emision',.T.},{'Issue Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'73',.T.},{'NX0_DUSUEM',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nm Part Emi',.T.},{'Nm Part Emi',.T.},{'Is.Par.Nm.',.T.},{'Nome Part Emissão',.T.},{'Nombre part emision',.T.},{'Issue Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1, XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ') + NX0->NX0_USUEMI  , ' + DUPLAS  + 'RD0_NOME' + DUPLAS  + ' ),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1, xFilial("RD0") + NX0->NX0_USUEMI  , "RD0_NOME" )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'74',.T.},{'NX0_OBSREV',.T.},{'M',.T.},{8,.T.},{0,.T.},{'OBS Revisor',.T.},{'OBS Revisor',.T.},{'ReviewerNote',.T.},{'Observação do Revisor',.T.},{'Observacion del Revisor',.T.},{'Reviewer Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'75',.T.},{'NX0_OBSRED',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Obs Redator',.T.},{'Obs Redactor',.T.},{'Cwriter Note',.T.},{'Observação do Redator',.T.},{'Observacion de Redactor',.T.},{'Copywriter Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'76',.T.},{'NX0_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idi Rel',.T.},{'Desc Idi Rel',.T.},{'Rel Idi Desc',.T.},{'Desc Idi Rel',.T.},{'Desc Idi Rel',.T.},{'Rel Idi Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX0_DIDIO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX0_DIDIO")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'77',.T.},{'NX0_DUSRAL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nm Usr Alter',.T.},{'Nm Usr Modif',.T.},{'Ch.Par.Nm.',.T.},{'Nome Part Alteração',.T.},{'Nombre art modificacion',.T.},{'Change Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1, xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ') + NX0->NX0_USRALT  , ' + DUPLAS  + 'RD0_NOME' + DUPLAS  + ' ),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1, xFilial("RD0") + NX0->NX0_USRALT  , "RD0_NOME" )',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'78',.T.},{'NX0_USRCAN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usr Canc',.T.},{'Cod Usr Anul',.T.},{'Canc.Par.Cd.',.T.},{'Cód Part Cancelemento',.T.},{'Cod Part Anulacion',.T.},{'Cancellation Partic. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX0',.T.},{'79',.T.},{'NX0_DUSRCA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nm Part Canc',.T.},{'Nm Part Anul',.T.},{'Canc.Par.Nm.',.T.},{'Nome Part Cancelamento',.T.},{'Nombre part. anulacion',.T.},{'Cancellation Partic. Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1, xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ') + NX0->NX0_USRCAN  , ' + DUPLAS  + 'RD0_NOME' + DUPLAS  + ' ),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1, xFilial("RD0") + NX0->NX0_USRCAN  , "RD0_NOME" )',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'01',.T.},{'NX1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'02',.T.},{'NX1_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'',.T.},{'J202TKTDS("NX1").And.JA202Refr()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'03',.T.},{'NX1_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Codigo Pre',.T.},{'Codigo Pre',.T.},{'PF Inv Cd',.T.},{'Codigo Pre-fatura',.T.},{'Codigo Pre-factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'04',.T.},{'NX1_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'05',.T.},{'NX1_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'06',.T.},{'NX1_DCLIEN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'07',.T.},{'NX1_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'08',.T.},{'NX1_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao Contrato',.T.},{'Descripcion Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DCONTR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DCONTR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'09',.T.},{'NX1_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'10',.T.},{'NX1_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Título Caso',.T.},{'Título Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Título del Caso',.T.},{'Case Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'11',.T.},{'NX1_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Junção',.T.},{'Cod Juncion',.T.},{'Grouping Cd',.T.},{'Código Junção Contratos',.T.},{'Codigo Juncion Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'12',.T.},{'NX1_DJCONT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Junção',.T.},{'Desc Juncion',.T.},{'Grouping Des',.T.},{'Desc Junção Contratos',.T.},{'Desc. Juncion Contratos',.T.},{'Contract Grouping Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DJCONT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DJCONT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'13',.T.},{'NX1_VDESP',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gastos',.T.},{'Expense Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'JANX1_VDES()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NX1_DESP")=="1".And.FwFldGet("NX0_ALTPER")=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'14',.T.},{'NX1_VTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Tab',.T.},{'Valor Cont',.T.},{'Fixed Value',.T.},{'Valor Tabelado',.T.},{'Valor Controlado',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'15',.T.},{'NX1_VLDESC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Desc Espec',.T.},{'V Desc Espec',.T.},{'Spec.Disc.Vl',.T.},{'Valor Desconto Especial',.T.},{'Valor descuento especial',.T.},{'Special Discount Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'JA202VDESC("NX1_VLDESC")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'16',.T.},{'NX1_PCDESC',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Desc Espec',.T.},{'% Desc Espec',.T.},{'% Spec Disc',.T.},{'% Desconto Especial',.T.},{'% Descuento especial',.T.},{'% Special Discount',.T.},{'@E 9,999,999.99999999',.T.},{'JA202VDESC("NX1_PCDESC")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'17',.T.},{'NX1_VDESCO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Desc Lin.',.T.},{'V Desc Lin.',.T.},{'Lin.Disc.Vl.',.T.},{'Valor de desconto Linear',.T.},{'Valor de descuento lineal',.T.},{'Linear Discount Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'18',.T.},{'NX1_VDESCT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Total Desc',.T.},{'V Total Desc',.T.},{'Disc.Tot. Vl',.T.},{'Valor total de desconto',.T.},{'Valor total de descuento',.T.},{'Discount Total Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'19',.T.},{'NX1_PDESCH',.T.},{'N',.T.},{12,.T.},{8,.T.},{'% Desc Lin.',.T.},{'% Desc Lin.',.T.},{'Linear Disc%',.T.},{'Perc. de desconto Linear',.T.},{'Porc. de descuento lineal',.T.},{'Liner Discount Perc.',.T.},{'@E 999.99999999',.T.},{'JA202VDESC("NX1_PDESCH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'20',.T.},{'NX1_VEXITO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exito',.T.},{'Vl Exito',.T.},{'Success Vl',.T.},{'Valor de Êxito',.T.},{'Valor de Exito',.T.},{'Success Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'21',.T.},{'NX1_VFIXO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fixed Value',.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'22',.T.},{'NX1_VTS',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS',.T.},{'Vl TS',.T.},{'TS Value',.T.},{'Valor dos Time Sheets',.T.},{'Valor de Time Sheets',.T.},{'Time Sheet Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'JANX1_VTS ()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'23',.T.},{'NX1_VTSTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS Tab',.T.},{'Vl TS Cont',.T.},{'Tb TS Vl',.T.},{'Valor de Ts Com Tabelado',.T.},{'Valor de Ts Com Control.',.T.},{'TS Value with Tb',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'24',.T.},{'NX1_VTSVIN',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS Vinc',.T.},{'Vlr TS Vinc',.T.},{'Assoc.TS.Vl.',.T.},{'Valor TS Vinculados',.T.},{'Valor TS Vinculados',.T.},{'Associated TS Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'25',.T.},{'NX1_VTSANT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS Anter',.T.},{'Val TS Anter',.T.},{'RoundPrevTS',.T.},{'Vlr TS Anterior Arredonda',.T.},{'Val TS Anterior redondea',.T.},{'Round Previous TS Amount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'26',.T.},{'NX1_CMOETH',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moe TabH',.T.},{'Cod Mon TabH',.T.},{'TTabCurCode',.T.},{'Código Moeda Tabela Hon',.T.},{'Codigo Moneda Tabla Hon',.T.},{'Fees Table Curr Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'27',.T.},{'NX1_DMOETH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moe TabH',.T.},{'Des Mon TabH',.T.},{'Fee Tb Cur D',.T.},{'Desc Moeda Tabela Hon',.T.},{'Desc Monda Tabla Hon',.T.},{'Fee Table Currency Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DMOETH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DMOETH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'28',.T.},{'NX1_REDAC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Redação',.T.},{'Redaccion',.T.},{'Wording',.T.},{'Redação',.T.},{'Redaccion',.T.},{'Wording',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'29',.T.},{'NX1_TSREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'TS Rev',.T.},{'TS Rev',.T.},{'Rev TS',.T.},{'Time Sheet Revisado',.T.},{'Time Sheet Revisado',.T.},{'Reviewed Time Sheet',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'30',.T.},{'NX1_DSPREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Desp Rev',.T.},{'Gasto Rev',.T.},{'Rev Exp',.T.},{'Despesa Revisada',.T.},{'Gasto Revisado',.T.},{'Reviewed Expense',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'31',.T.},{'NX1_TABREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanç Tab Rev',.T.},{'Ast Cont Rev',.T.},{'FixEntTab',.T.},{'Lanç Tabelado Revisado',.T.},{'Asto Control.Revisado',.T.},{'Rev. Fixed Table Entry',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'32',.T.},{'NX1_CPAREX',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Parc Êxi',.T.},{'Cod Cta Exi',.T.},{'SuccInsCode',.T.},{'Código Parcela Êxito',.T.},{'Codigo Cuota Exito',.T.},{'Succ Instalment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'33',.T.},{'NX1_CODEXI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cond Êxito?',.T.},{'¿Cond Exit?',.T.},{'SuccesCond',.T.},{'Fatura de Cond Êxito?',.T.},{'¿Factura de Cond Exito?',.T.},{'Succ Cond Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'34',.T.},{'NX1_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Time Sheet?',.T.},{'¿Time Sheet?',.T.},{'Time Sheet?',.T.},{'Fatura de Time Sheet?',.T.},{'¿Factura de Time Sheet?',.T.},{'Time Sheet Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'35',.T.},{'NX1_DESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Despesa?',.T.},{'¿Gasto?',.T.},{'Expense?',.T.},{'Fatura de despesas?',.T.},{'¿Factura de gastos?',.T.},{'Expense Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'36',.T.},{'NX1_LANTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanç Tab?',.T.},{'Reg. Contr',.T.},{'Fix Entry?',.T.},{'Fatura de Lanç Tabelado?',.T.},{'Factura de Reg Controlado',.T.},{'Fixed Table Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'37',.T.},{'NX1_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Revisor',.T.},{'Sig Revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NX1_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+FWFLDGET(' + DUPLAS  + 'NX1_SIGLA' + DUPLAS  + '),' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_SIGLA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'RD0REV',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_SIGLA")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'38',.T.},{'NX1_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Revisor',.T.},{'Cod Revisor',.T.},{'Rev Code',.T.},{'Código do Revisor',.T.},{'Codigo del Revisor',.T.},{'Revisor Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'39',.T.},{'NX1_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Revisor',.T.},{'Nombre Rev',.T.},{'Reviewer Nam',.T.},{'Nome do Revisor',.T.},{'Nombre del Revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DPART' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DPART")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'40',.T.},{'NX1_VEXLIM',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Limit',.T.},{'Vl Exc Limit',.T.},{'Lim Surp Vl',.T.},{'Valor Exc Limite',.T.},{'Valor Exc Limite',.T.},{'Limit Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'41',.T.},{'NX1_VFXFAT',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Faixa Fat',.T.},{'Vl Rango Fac',.T.},{'Inv Rng Vl',.T.},{'Valor Faixa Fat',.T.},{'Valor Rango Fact',.T.},{'Inv Range Value',.T.},{'@E 999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'42',.T.},{'NX1_VUTFAT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Uti Fat',.T.},{'Vl Uti Fac',.T.},{'Inv Vl Used',.T.},{'Valor Utilizado Faturas',.T.},{'Valor Utilizado Facturas',.T.},{'Invoice Value Used',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'43',.T.},{'NX1_VSLDPX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Sldo Prox',.T.},{'Vl Sldo Prox',.T.},{'Bl.Vl N. Inv',.T.},{'Valor Saldo Prox Faturas',.T.},{'Valor Saldo Prox Facturas',.T.},{'Balance Value of Next Inv',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'44',.T.},{'NX1_DTPREL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tp Rel',.T.},{'Desc Tp Inf',.T.},{'Rep Tp Desc',.T.},{'Desc Tipo de Relatorio',.T.},{'Desc Tipo de Informe',.T.},{'Report Type Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX1_DTPREL' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX1_DTPREL")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'45',.T.},{'NX1_CTPREL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tipo Rel',.T.},{'Cod Tipo Inf',.T.},{'Rep. Type Cd',.T.},{'Cód Tipo de Relatório',.T.},{'Cod Tipo de Informe',.T.},{'Report Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX1',.T.},{'46',.T.},{'NX1_VHON',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr Honor',.T.},{'Val Honor',.T.},{'Fee Vl.',.T.},{'Valor Honorários',.T.},{'Valor Honorarios',.T.},{'Fees Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'01',.T.},{'NX2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'02',.T.},{'NX2_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'',.T.},{'J202TKTDS("NX2").And.JA202Refr()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'03',.T.},{'NX2_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PrtcptrAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_SIGLA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_SIGLA")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'04',.T.},{'NX2_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Pre-Fact',.T.},{'PF Inv Code',.T.},{'Codigo Da Pre-fatura',.T.},{'Codigo De Pre-factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'05',.T.},{'NX2_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Part',.T.},{'Cod Part',.T.},{'Part Code',.T.},{'Codigo do Participante',.T.},{'Codigo de Participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'06',.T.},{'NX2_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part',.T.},{'Nomb Part',.T.},{'Part Name',.T.},{'Nome do Participante',.T.},{'Nombre de Participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DPART' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DPART")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'07',.T.},{'NX2_CCATEG',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Categ',.T.},{'Cod Categ',.T.},{'Categ Code',.T.},{'Codigo da categoria',.T.},{'Codigo de categoria',.T.},{'Category Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'08',.T.},{'NX2_DCATEG',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Categ',.T.},{'Desc Categ',.T.},{'Categ Desc',.T.},{'Descricao da categoria',.T.},{'Descripcion de categoria',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DCATEG' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DCATEG")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'09',.T.},{'NX2_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cliente',.T.},{'Cod Cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo de Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'10',.T.},{'NX2_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo Da Loja',.T.},{'Codigo De Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'11',.T.},{'NX2_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'12',.T.},{'NX2_DCLIEN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'13',.T.},{'NX2_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao Contrato',.T.},{'Descripcion Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DCONTR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DCONTR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'14',.T.},{'NX2_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Caso',.T.},{'Cod Caso',.T.},{'Case Code',.T.},{'Codigo do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'15',.T.},{'NX2_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Titulo do Caso',.T.},{'Titulo del Caso',.T.},{'Case Title',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DCASO' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DCASO")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'16',.T.},{'NX2_CODSEQ',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Seq Part',.T.},{'Cod SecPart',.T.},{'Part Seq Cd',.T.},{'Cod Sequencial por Partic',.T.},{'Cod Secuencial por Partic',.T.},{'Sequential Code per Part',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'17',.T.},{'NX2_UTCLI',.T.},{'N',.T.},{16,.T.},{8,.T.},{'UT Part Cli',.T.},{'UT Part Cli',.T.},{'Cli Part UT',.T.},{'Ut Particip Direta Client',.T.},{'Ut Particip Directa Clien',.T.},{'Client Direct Particip UT',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'18',.T.},{'NX2_HRCLI',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Hr Min Part',.T.},{'Hr Min Part',.T.},{'Part Hr-Min',.T.},{'Hora Minuto Part Direta',.T.},{'Hora Minuto Part Directa',.T.},{'Direct Part Hour-Minute',.T.},{'9999:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'19',.T.},{'NX2_HFCLI',.T.},{'N',.T.},{14,.T.},{8,.T.},{'Hr Frac Part',.T.},{'Hr Frac Part',.T.},{'Part Frac Ti',.T.},{'Hora Frac Part Direta',.T.},{'Hora Frac Part Directa',.T.},{'Direct Particip Frac Time',.T.},{'@E 99,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'20',.T.},{'NX2_UTLANC',.T.},{'N',.T.},{16,.T.},{8,.T.},{'UT Part Lanc',.T.},{'UT Part Reg',.T.},{'Ent Part UT',.T.},{'Ut Lancada Sem Part',.T.},{'Ut Registrada Sin Part',.T.},{'Entered UT without Part',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'21',.T.},{'NX2_HRLANC',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Hr Min Lanc',.T.},{'Hr Min Reg',.T.},{'Ent Hr-Min',.T.},{'Hora Minuto Lancada',.T.},{'Hora Minuto Registrada',.T.},{'Entered Hour-Minute',.T.},{'9999:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'22',.T.},{'NX2_HFLANC',.T.},{'N',.T.},{14,.T.},{8,.T.},{'Hr Frac Lanc',.T.},{'Hr Frac Reg',.T.},{'Ent F Time',.T.},{'Hora Frac Sem Part',.T.},{'Hora Frac Sin Part',.T.},{'Frac Time without Part',.T.},{'@E 99,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'23',.T.},{'NX2_UTR',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Ut Revisada',.T.},{'Ut Revisada',.T.},{'Reviewed UTs',.T.},{'Uts Revisadas',.T.},{'Uts Revisadas',.T.},{'Reviewed UTs',.T.},{'@E 9,999,999.99999999',.T.},{"JA202VAL( 'NX2_UTR'    )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA202NX2W('NX2_UTR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'24',.T.},{'NX2_HORAR',.T.},{'C',.T.},{7,.T.},{0,.T.},{'HH:MM Rev',.T.},{'HH:MM Rev',.T.},{'Rev HH:MM',.T.},{'Hora-Minuto revisado',.T.},{'Hora-Minuto revisado',.T.},{'Reviewed Hour-Minute',.T.},{'9999:99',.T.},{"JA202VAL( 'NX2_HORAR'  )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA202NX2W('NX2_HORAR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'25',.T.},{'NX2_TEMPOR',.T.},{'N',.T.},{14,.T.},{8,.T.},{'Hora F Rev',.T.},{'Hora F Rev',.T.},{'Rev F Time',.T.},{'Hora fracionada revisada',.T.},{'Hora fraccionada revisada',.T.},{'Reviewed Fractional Time',.T.},{'@E 99,999.99999999',.T.},{"JA202VAL( 'NX2_TEMPOR' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA202NX2W('NX2_TEMPOR')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'26',.T.},{'NX2_VALORH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'@E 9,999,999,999,999.99',.T.},{"JA202VAL( 'NX2_VALORH' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'27',.T.},{'NX2_CMOTBH',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moe Tab',.T.},{'Cod Mon Tab',.T.},{'Tb Cur. Cd.',.T.},{'Codigo Moeda Tab Honor',.T.},{'Codigo Moneda Tab Honor',.T.},{'Fee Table Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'28',.T.},{'NX2_DMOTBH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moe Tab',.T.},{'Des Mon Tab',.T.},{'Tb Cur. Desc',.T.},{'Descricao Moeda Tab Honor',.T.},{'Descripcion Mond Tab Hon',.T.},{'Fee Table Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DMOTBH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DMOTBH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'29',.T.},{'NX2_VLHTBH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Moe Tab H',.T.},{'Vl Mon Tab H',.T.},{'Fee Tb Cur V',.T.},{'Valor Moeda Tab Honor',.T.},{'Valor Moneda Tab Honor',.T.},{'Fee Table Currency Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'30',.T.},{'NX2_CLTAB',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cod Lanc Tab',.T.},{'Cod As Cont',.T.},{'Fix Entry Cd',.T.},{'Codigo do Lanc. Tabelado',.T.},{'Codigo do Asto Control.',.T.},{'Fixed Entry Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'31',.T.},{'NX2_CMOPRE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moe Pre',.T.},{'Cod Mon Pre',.T.},{'PF Inv Cur C',.T.},{'Codigo Moeda Pre-fatura',.T.},{'Codigo Moneda Pre-factura',.T.},{'PF Inv. Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'32',.T.},{'NX2_DMOPRE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moe Pré',.T.},{'Des Mon Fac',.T.},{'Pre Curr Des',.T.},{'Descrição Moeda Pré-Fatur',.T.},{'Descripc. Moneda Fact. Pr',.T.},{'Pre-Inv Currency Descript',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX2_DMOPRE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX2_DMOPRE")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX2',.T.},{'33',.T.},{'NX2_VALOR1',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Vlr ts md pf',.T.},{'Vlr ts md pf',.T.},{'TS Vl PFI Cu',.T.},{'Valor Ts na moeda da pre',.T.},{'Valor Ts en mon de pre',.T.},{'TS Value in PF Inv. Cur.',.T.},{'@E 9,999,999.99999999',.T.},{'JANX2_VTS()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'01',.T.},{'NX3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'02',.T.},{'NX3_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequêncial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NX3' + SIMPLES + ',FWFLDGET(' + DUPLAS  + 'NX3_COD' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{"GETSXENUM('NX3','NX3_COD')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'03',.T.},{'NX3_NEW',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tbl Protheus',.T.},{'Tab Protheus',.T.},{'Protheus Tb.',.T.},{'Nome tabela no Protheus',.T.},{'Nomb. tabla en Protheus',.T.},{'Table Name in Protheus',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'04',.T.},{'NX3_OLD',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Tbl Legado',.T.},{'Tab. Legado',.T.},{'Legacy Tb.',.T.},{'Nome tabela no Legado',.T.},{'Nomb. tabla en Legado',.T.},{'Table Name in Legacy',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'05',.T.},{'NX3_MDL',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Model',.T.},{'Modelo',.T.},{'Model',.T.},{'Modelo de dados',.T.},{'Modelo de datos',.T.},{'Data Model',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'06',.T.},{'NX3_ENVTOP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'DB/Alias Top',.T.},{'DB/Alias Top',.T.},{'DB/Alias Top',.T.},{'DB/Alias Top',.T.},{'DB/Alias Top',.T.},{'DB/Alias Top',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'07',.T.},{'NX3_MIGRA',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Migrado?',.T.},{'Migrado',.T.},{'Migrated?',.T.},{'Migrado?',.T.},{'Migrado',.T.},{'Migrated?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX3',.T.},{'08',.T.},{'NX3_XML',.T.},{'M',.T.},{10,.T.},{0,.T.},{'XML Layout',.T.},{'XML Layout',.T.},{'XML Layout',.T.},{'XML Layout',.T.},{'XML Layout',.T.},{'XML Layout',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'01',.T.},{'NX4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'02',.T.},{'NX4_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Hist Cob',.T.},{'Cod Hist Cob',.T.},{'Col.Hist.Cd.',.T.},{'Cod Historico Da Cobranca',.T.},{'Cod Historial de Cobro',.T.},{'Collection History Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NX4','NX4_COD')",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'03',.T.},{'NX4_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Pre-Fact',.T.},{'PF Inv Code',.T.},{'Cod Da Pre-fatura',.T.},{'Cod de Pre-factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'04',.T.},{'NX4_DTINC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Inc',.T.},{'Fecha Inc',.T.},{'Inclus. Date',.T.},{'Data de Inclusao',.T.},{'Fecha de Inclusion',.T.},{'Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'05',.T.},{'NX4_HRINC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hora Inc',.T.},{'Hora Inc',.T.},{'Inclus. Time',.T.},{'Hora de Inclusao',.T.},{'Hora de Inclusion',.T.},{'Inclusion Time',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'TIME()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'06',.T.},{'NX4_HIST',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'Historico',.T.},{'Historial',.T.},{'History',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'07',.T.},{'NX4_USRINC',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuar Inc',.T.},{'Usuar Inc',.T.},{'Inclus. User',.T.},{'Usuario de Inclusao',.T.},{'Usuario de Inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'08',.T.},{'NX4_DTSAID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Saida Pre',.T.},{'Fc Salida Pr',.T.},{'PFI Out Dt',.T.},{'Data Saida Pre-fatura',.T.},{'Fecha Salida Pre-factura',.T.},{'Outflow Date - PF Invoice',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'09',.T.},{'NX4_HRSAID',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hr Saida Pre',.T.},{'Hr Salida Pr',.T.},{'PFI Out Time',.T.},{'Hora Saida Pre-fatura',.T.},{'Hora Salida Pre-factura',.T.},{'Outflow Time - PF Invoice',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'10',.T.},{'NX4_DTRET',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ret Pre',.T.},{'Fc Ret Pre',.T.},{'PFI Ret Dt',.T.},{'Data Retorno Pre-fatura',.T.},{'Fecha Retorno Pre-factura',.T.},{'Return Date - PF Invoice',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'11',.T.},{'NX4_HRRET',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Hr Ret Pre',.T.},{'Hr Ret Pre',.T.},{'PFI Ret Time',.T.},{'Hora Retorno Pre-fatura',.T.},{'Hora Retorno Pre-factura',.T.},{'Return Time - PF Invoice',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'12',.T.},{'NX4_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla rev',.T.},{'Sigla rev',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NX4_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NX4_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NX4->NX4_CPART,'RD0_SIGLA'),'')",.T.},{'RD0REV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NX4->NX4_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'13',.T.},{'NX4_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Revisor',.T.},{'Cod Revisor',.T.},{'Reviewer Cd',.T.},{'Codigo do Revisor',.T.},{'Codigo del Revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0REV',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX4',.T.},{'14',.T.},{'NX4_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Revisor',.T.},{'Desc Revisor',.T.},{'Reviewer Des',.T.},{'Descricao do Revisor',.T.},{'Descripcion del Revisor',.T.},{'Reviewer Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX4_DPART' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX4_DPART")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'01',.T.},{'NX5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'02',.T.},{'NX5_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'03',.T.},{'NX5_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód grp cli',.T.},{'Cod grp cli',.T.},{'Cli Grp Cd',.T.},{'Código grupo de clientes',.T.},{'Codigo grupo de clientes',.T.},{'Client Group Code',.T.},{'',.T.},{'J070ValCpo().Or.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JuraIsOpera(3)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'04',.T.},{'NX5_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc grp cli',.T.},{'Desc grp cli',.T.},{'Cli Grp Des',.T.},{'Descrição grupo cliente',.T.},{'Descripcion grupo cliente',.T.},{'Client Group Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NX5->NX5_CGRPCL,1,"")  ,"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("ACY","ACY_DESCRI",XFILIAL("ACY")+NX5->NX5_CGRPCL,1,"")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'05',.T.},{'NX5_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'06',.T.},{'NX5_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'07',.T.},{'NX5_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clte',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'if(!INCLUI,Posicione(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NX5->NX5_CCLIEN+NX5->NX5_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SA1",1,xFilial("SA1")+NX5->NX5_CCLIEN+NX5->NX5_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'08',.T.},{'NX5_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'09',.T.},{'NX5_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao do Contrato',.T.},{'Descripcion del Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,Posicione(' + DUPLAS  + 'NT0' + DUPLAS  + ',1, xFilial(' + DUPLAS  + 'NT0' + DUPLAS  + ') + NX5->NX5_CCONTR , ' + DUPLAS  + 'NT0_NOME' + DUPLAS  + ' ),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NT0",1, xFilial("NT0") + NX5->NX5_CCONTR , "NT0_NOME" )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'10',.T.},{'NX5_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Junção',.T.},{'Cod. Juncion',.T.},{'Grouping Cd',.T.},{'Código Junção Contrato',.T.},{'Codigo Juncion Contrato',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'11',.T.},{'NX5_DJCONT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc. Junção',.T.},{'Desc. Junc',.T.},{'Grouping Des',.T.},{'Desc Junção Contratos',.T.},{'Desc juncion Contratos',.T.},{'Contract Grouping Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,Posicione(' + DUPLAS  + 'NW2' + DUPLAS  + ',1, xFilial(' + DUPLAS  + 'NW2' + DUPLAS  + ') + NX5->NX5_CJCONT , ' + DUPLAS  + 'NW2_DESC' + DUPLAS  + ' ),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NW2",1, xFilial("NW2") + NX5->NX5_CJCONT , "NW2_DESC" )',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'12',.T.},{'NX5_NPARC',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Núm. Parcela',.T.},{'Num. Cuota',.T.},{'Inst. No.',.T.},{'Número Da Parcela',.T.},{'Numero de Cuota',.T.},{'Installment Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'13',.T.},{'NX5_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Vencto',.T.},{'Fc Vto',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'M->NX5_DTVENC>=msdate()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'14',.T.},{'NX5_DESCH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Desconto Hon',.T.},{'Descto Hon',.T.},{'Fee Discount',.T.},{'Desconto Honorarios',.T.},{'Descuento Honorarios',.T.},{'Fee Discount',.T.},{'@E 999,999,999.99',.T.},{'JA203VDESC("NX5_DESCH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Empty(NX5->NX5_CPREFT)',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'15',.T.},{'NX5_PDESCH',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Desc Hon',.T.},{'% Desc.Hon.',.T.},{'Fee Disc %',.T.},{'Perc desconto honorários',.T.},{'Perc descuento honorarios',.T.},{'Fee discount percentage',.T.},{'@E 9,999,999.99999999',.T.},{'JA203VDESC("NX5_PDESCH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'16',.T.},{'NX5_ACRESH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'V Acrs Honor',.T.},{'V Acrs Honor',.T.},{'FeeAddValue',.T.},{'Valor Acrésc Honorários',.T.},{'Valor Aum Honorarios',.T.},{'Fee Additional Value',.T.},{'@E 999,999,999.99',.T.},{'JA203VACRS("NX5_ACRESH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'17',.T.},{'NX5_PACREH',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Acrés Hon',.T.},{'% Aum Hon',.T.},{'Fee Add %',.T.},{'Perc acréscimo honorários',.T.},{'Porc aumento honorarios',.T.},{'Fee additional percentage',.T.},{'@E 9,999,999.99999999',.T.},{'JA203VACRS("NX5_PACREH")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'18',.T.},{'NX5_VLFIXH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Fixo Hon',.T.},{'Vl Fijo Hon',.T.},{'Fix. Fee Vl',.T.},{'Valor Fixo Honorarios',.T.},{'Valor Fijo Honorarios',.T.},{'Fixed Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'19',.T.},{'NX5_VLFATH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Honor',.T.},{'Val Honor.',.T.},{'Fee Vl',.T.},{'Valor de Honorarios',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'20',.T.},{'NX5_VLFIXD',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Fixo Desp',.T.},{'Vl Fijo Desp',.T.},{'Fix. Exp. Vl',.T.},{'Valor Fixo despesas',.T.},{'Valor Fijo Gastos',.T.},{'Fixed Expense Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'21',.T.},{'NX5_VLFATD',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Desp',.T.},{'Val Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gasto',.T.},{'Expense Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J203HABCPO("NX5_VLFATD")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'22',.T.},{'NX5_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Ofic.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'23',.T.},{'NX5_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Escrit',.T.},{'Nomb Ofic.',.T.},{'Firm Name',.T.},{'Nome do Escritório',.T.},{'Nombre de Oficina',.T.},{'Firm Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + SIMPLES + 'NS7' + SIMPLES + ',1,XFILIAL(' + SIMPLES + 'NS7' + SIMPLES + ')+NX5->NX5_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + SIMPLES + 'NS7' + SIMPLES + ',1,XFILIAL(' + SIMPLES + 'NS7' + SIMPLES + ')+NX5->NX5_CESCR,' + DUPLAS  + 'NS7_NOME' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'24',.T.},{'NX5_CMOEFT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Curr. Code',.T.},{'Codigo da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'25',.T.},{'NX5_DMOEFT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Símb Moeda',.T.},{'Simb Moneda',.T.},{'Curr. Symbol',.T.},{'Símbolo Moeda',.T.},{'Simbolo Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NX5->NX5_CMOEFT,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NX5->NX5_CMOEFT,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'26',.T.},{'NX5_DTLRES',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Lim Resp',.T.},{'Fc Lim Resp',.T.},{'Resp P Lim D',.T.},{'Data Lim Resp Minuta',.T.},{'Fecha Lim Resp Minuta',.T.},{'Draft Resp P Lim Dt',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'27',.T.},{'NX5_VLADIA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Adiant',.T.},{'Vl Adelanto',.T.},{'Advance Vl',.T.},{'Valor Adiantamento',.T.},{'Valor Adelanto',.T.},{'Advance Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'28',.T.},{'NX5_TEMADI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Tem Adiantam',.T.},{'Tiene Adel',.T.},{'Has Advance',.T.},{'Cliente tem Adiantamento?',.T.},{'¿Cliente tiene Adelanto?',.T.},{'Customer has Advance?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC('NX5_TEMADI'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC('NX5_TEMADI')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'29',.T.},{'NX5_CALDIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc Vl Disp',.T.},{'Calc Vl Disp',.T.},{'Calc Av. Vl',.T.},{'Calcula Vlr Disponivel',.T.},{'Calcula Val Disponible',.T.},{'Calculates Available Vl',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J203HABCPO("NX5_CALDIS")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'30',.T.},{'NX5_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem TS',.T.},{'Tiene TS',.T.},{'Has TS',.T.},{'Tem Time Sheet',.T.},{'Tiene Time Sheet',.T.},{'Has Time Sheet',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J203HABCPO("NX5_TS")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'31',.T.},{'NX5_DES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem DS',.T.},{'Tiene Gasto',.T.},{'Has Expense',.T.},{'Tem despesa',.T.},{'Tiene gasto',.T.},{'Has Expense',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J203HABCPO("NX5_DES")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'32',.T.},{'NX5_TAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem TAB',.T.},{'Tiene CONT',.T.},{'Has Table',.T.},{'Tem Tabelado',.T.},{'Tiene control',.T.},{'Has Table',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'J203HABCPO("NX5_TAB")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'33',.T.},{'NX5_FIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Fixo',.T.},{'Tiene Fijo',.T.},{'Has Fixed',.T.},{'Tem Fixo',.T.},{'Tiene fijo',.T.},{'Has Fixed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'34',.T.},{'NX5_FATADC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Fat Adic',.T.},{'Tiem Fact Ad',.T.},{'Has Add. Inv',.T.},{'Tem Fatura Adicional',.T.},{'Tiene Factura Adicional',.T.},{'Has Additional Invoice',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'35',.T.},{'NX5_EXITO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Êxito',.T.},{'Tiene Exito',.T.},{'Take Off',.T.},{'Tem Êxito',.T.},{'Tiene Exito',.T.},{'Take Off',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'36',.T.},{'NX5_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód. Pré-fat',.T.},{'Cod. Prefact',.T.},{'PF Inv. Code',.T.},{'Código Da Pré-fatura',.T.},{'Codigo de Prefactura',.T.},{'Pro Forma Inv. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'37',.T.},{'NX5_CFIXO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Par Fixo',.T.},{'Cod Cta Fija',.T.},{'Fx.Inst;cd.',.T.},{'Código Parcela Fixo',.T.},{'Codigo Cuota Fija',.T.},{'Fixed Instll.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'38',.T.},{'NX5_CFATAD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad',.T.},{'Add Inv Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'39',.T.},{'NX5_CEXITO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Par Êxit',.T.},{'Cod Cta Exit',.T.},{'SuccInstCode',.T.},{'Código Parcela de Êxito',.T.},{'Codigo Cuota de Exito',.T.},{'Succ Instalment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'40',.T.},{'NX5_DREFIH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini H',.T.},{'Fc Ref Ini H',.T.},{'Fee St R Dt',.T.},{'Dt Ref Ini Honorarios',.T.},{'Fc Ref Ini Honorarios',.T.},{'Fee Start Ref Date',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFIH" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFIH')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'41',.T.},{'NX5_DREFFH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim H',.T.},{'Fc Ref Fin H',.T.},{'Fee End R Dt',.T.},{'Dt Ref Fim Honorarios',.T.},{'Fc Ref Fin Honorarios',.T.},{'Fee End Ref Date',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFFH" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFFH')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'42',.T.},{'NX5_DREFID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini D',.T.},{'Fc Ref Ini D',.T.},{'Exp St R Dt',.T.},{'Dt Ref Ini despesas',.T.},{'Fc Ref Ini gastos',.T.},{'Expense Start Ref Date',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFID" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFID')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'43',.T.},{'NX5_DREFFD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim D',.T.},{'Fc Ref Fin D',.T.},{'Exp End R Dt',.T.},{'Dt Ref Fim despesas',.T.},{'Fc Ref Fin gastos',.T.},{'Expense End Ref Date',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFFD" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFFD')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'44',.T.},{'NX5_DREFIT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini T',.T.},{'Fc Ref Ini C',.T.},{'FTab StarDt',.T.},{'Dt Ref Ini Tabelados',.T.},{'Fc Ref Ini Controlados',.T.},{'Fixed Table Start Ref Dat',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFIT" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFIT')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'45',.T.},{'NX5_DREFFT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim T',.T.},{'Fc Ref Fin C',.T.},{'FTab Ref Dt',.T.},{'Dt Ref Fim Tabelados',.T.},{'Fc Ref Fin Controlados',.T.},{'Fixed Table End Ref Date',.T.},{'',.T.},{'JA203DTREF( "NX5_DREFFT" )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J203HABCPO('NX5_DREFFT')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'46',.T.},{'NX5_TEXFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Texto Fatura',.T.},{'Texto Factur',.T.},{'Invoice Text',.T.},{'Texto Fatura',.T.},{'Texto Factura',.T.},{'Invoice Text',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'47',.T.},{'NX5_QVIAC',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Qtde Cartas',.T.},{'Cant Cartas',.T.},{'Letter Qty',.T.},{'Qtde de Vias Da Carta',.T.},{'Cant de copias de la cart',.T.},{'Number of Letter Copies',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'48',.T.},{'NX5_QVIAB',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Qtde Boleto',.T.},{'Ctd.Boleta',.T.},{'Bank Bill Qt',.T.},{'Qtde de Vias Da Boleto',.T.},{'Cant de Copias de Boleto',.T.},{'Bank bill copies amt',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'49',.T.},{'NX5_QVIAR',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Qtde Relat',.T.},{'Cant Informe',.T.},{'Report Qty',.T.},{'Qtde de Vias do Relat',.T.},{'Cant Copias Informe',.T.},{'Number of Report Copies',.T.},{'99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX5',.T.},{'50',.T.},{'NX5_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuário',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Código do Usuário.',.T.},{'Codigo del Usuario.',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'01',.T.},{'NX6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'02',.T.},{'NX6_CFILA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Fila',.T.},{'Cod. Fila',.T.},{'Queue Code',.T.},{'Código Fila Impressão',.T.},{'Codigo Fila Impresion',.T.},{'Print Queue Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'03',.T.},{'NX6_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moeda',.T.},{'Cod. Moneda',.T.},{'Currency Cd.',.T.},{'Código Moeda',.T.},{'Codigo Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NX6_CFILA"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'04',.T.},{'NX6_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NX6->NX6_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NX6->NX6_CMOEDA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'05',.T.},{'NX6_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação 1',.T.},{'Cotizac. 1',.T.},{'Quotation 1',.T.},{'Valor da Cotação 1',.T.},{'Valor de la Cotizacion 1',.T.},{'Quotation 1 Value',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NX6_CFILA"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX6',.T.},{'06',.T.},{'NX6_ORIGEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem Cotac',.T.},{'Origen Cotiz',.T.},{'Quot. Origin',.T.},{'Origem da Cotação',.T.},{'Origen de la Cotizacion',.T.},{'Quotation Origin',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'01',.T.},{'NX7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'02',.T.},{'NX7_CFILA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Fila',.T.},{'Cod Fila',.T.},{'Queue Code',.T.},{'Cód Fila Geração Fatura',.T.},{'Cod Fila Generac. Factura',.T.},{'Invoice Gener. Queue Cd.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'03',.T.},{'NX7_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'04',.T.},{'NX7_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'05',.T.},{'NX7_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clien',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC('NX7_DCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC('NX7_DCLIEN')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'06',.T.},{'NX7_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX7',.T.},{'07',.T.},{'NX7_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Titulo Caso',.T.},{'Titulo Caso',.T.},{'Case Title',.T.},{'Título do Caso',.T.},{'Titulo de Caso',.T.},{'Case Title',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA203DESC('NX7_DCASO'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA203DESC('NX7_DCASO')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'01',.T.},{'NX8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'02',.T.},{'NX8_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'Marcar ?',.T.},{'¿Marcar ?',.T.},{'Select?',.T.},{'',.T.},{'J202TKTDS("NX8").And.JA202Refr()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'.F.',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'03',.T.},{'NX8_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód. Pré-fat',.T.},{'Cod. Prefact',.T.},{'PF Inv. Code',.T.},{'Código Pré-fatura',.T.},{'Codigo Prefactura',.T.},{'Pro Forma Inv. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'04',.T.},{'NX8_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'05',.T.},{'NX8_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'06',.T.},{'NX8_DCLIEN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_DCLIEN' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_DCLIEN")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'07',.T.},{'NX8_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(190) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'08',.T.},{'NX8_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao Contrato',.T.},{'Descripcion Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_DCONTR' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_DCONTR")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'09',.T.},{'NX8_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Junção',.T.},{'Cod. Juncion',.T.},{'Grouping Cd',.T.},{'Código Junção Contratos',.T.},{'Codigo Juncion Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'10',.T.},{'NX8_DJCONT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc. Junção',.T.},{'Desc. Junc',.T.},{'Grouping Des',.T.},{'Desc Junção Contratos',.T.},{'Desc juncion Contratos',.T.},{'Contract Grouping Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_DJCONT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_DJCONT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'11',.T.},{'NX8_VHON',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Honor',.T.},{'Valor Honor',.T.},{'Fee Value',.T.},{'Valor de Honorarios',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'12',.T.},{'NX8_VDESP',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gastos',.T.},{'Expense Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'JANX8_VDES()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NX8_DESP")=="1".And.FwFldGet("NX0_ALTPER")=="2"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'13',.T.},{'NX8_VTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Tab',.T.},{'Valor Tab',.T.},{'Fixed Value',.T.},{'Valor Tabelado',.T.},{'Valor Controlado',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'14',.T.},{'NX8_VLLTLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite LT',.T.},{'Vl Limite LT',.T.},{'TE Limit Vl',.T.},{'Valor Limite de LT',.T.},{'Valor Limite de LT',.T.},{'LT Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'15',.T.},{'NX8_VLDESC',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Desc Espec',.T.},{'V Desc Espec',.T.},{'Spec.Disc.Vl',.T.},{'Valor Desconto Especial',.T.},{'Valor descuento especial',.T.},{'Special Discount Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'16',.T.},{'NX8_VDESCO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Desc Lin.',.T.},{'V Desc Lin.',.T.},{'Lin.Disc.Vl.',.T.},{'Valor de desconto Linear',.T.},{'Valor de descuento lineal',.T.},{'Linear Discount Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'17',.T.},{'NX8_VDESCT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'V Total Desc',.T.},{'V Total Desc',.T.},{'Disc.Tot. Vl',.T.},{'Valor total de desconto',.T.},{'Valor total de descuento',.T.},{'Discount Total Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'18',.T.},{'NX8_VFIXO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Fixo',.T.},{'Val Fijo',.T.},{'Fixed Value',.T.},{'Valor do Fixo',.T.},{'Valor del Fijo',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'19',.T.},{'NX8_VLFXLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite FX',.T.},{'Vl Limite FJ',.T.},{'FX Limit Vl',.T.},{'Valor Limite de FX',.T.},{'Valor Limite de FX',.T.},{'FX Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'20',.T.},{'NX8_VTS',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS',.T.},{'Val TS',.T.},{'TS Value',.T.},{'Valor dos Time Sheets',.T.},{'Valor de los Time Sheets',.T.},{'Time Sheet Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'JANX8_VTS ()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'FwFldGet("NX8_TS") == "1"',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'21',.T.},{'NX8_VLTSLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite TS',.T.},{'Vl Limite TS',.T.},{'TS Limit Vl',.T.},{'Valor Limite de TS',.T.},{'Valor Limite de TS',.T.},{'TS Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'22',.T.},{'NX8_VTSANT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS Anter',.T.},{'Vl TS Anter',.T.},{'RndPrevTS Am',.T.},{'Vl TS Anterior Arredonda',.T.},{'Vl TS Anterior redondea',.T.},{'Round Previous TS Amount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'23',.T.},{'NX8_VTSVIN',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS Vinc',.T.},{'Vlr TS Vinc',.T.},{'Assoc.TS.Vl.',.T.},{'Valor TS Vinculados',.T.},{'Valor TS Vinculados',.T.},{'Associated TS Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'24',.T.},{'NX8_VTSTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS Tab',.T.},{'Val TS Tab',.T.},{'Tb TS Vl',.T.},{'Valor de Ts Com Tabelado',.T.},{'Valor de Ts Con Control',.T.},{'TS Value with Tb',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'25',.T.},{'NX8_VEXLIM',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Limit',.T.},{'Val Exc Limi',.T.},{'Lim Surp Vl',.T.},{'Valor Exc Limite',.T.},{'Valor Exc Limite',.T.},{'Limit Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'26',.T.},{'NX8_VEXFX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Fixo',.T.},{'Val Exc Fijo',.T.},{'Fix Surp Vl',.T.},{'Valor Exc Fixo',.T.},{'Valor Exc Fijo',.T.},{'Fixed Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'27',.T.},{'NX8_VEXHR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Hora',.T.},{'Val Exc Hora',.T.},{'Hr Surp Vl',.T.},{'Valor Exc Hora',.T.},{'Valor Exc Hora',.T.},{'Hour Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'28',.T.},{'NX8_VFXFAT',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Faixa Fat',.T.},{'Val Rango Fa',.T.},{'Inv Rng Vl',.T.},{'Valor Faixa Fat',.T.},{'Valor Rango Fact',.T.},{'Inv Range Value',.T.},{'@E 999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'29',.T.},{'NX8_VLFALM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite FA',.T.},{'Vl Limite FA',.T.},{'AI Limit Vl',.T.},{'Valor Limite de Fat Adic',.T.},{'Valor Limite de Fact Adic',.T.},{'Adi Inv Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'30',.T.},{'NX8_VUTFAT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Uti Fat',.T.},{'Vl Uti Fact',.T.},{'Inv Vl Used',.T.},{'Valor Utilizado Faturas',.T.},{'Valor Utilizado Facturas',.T.},{'Invoice Value Used',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'31',.T.},{'NX8_VSLDPX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Sldo Prox',.T.},{'Vl Sldo Prox',.T.},{'Bl.Vl N. Inv',.T.},{'Valor Saldo Prox Faturas',.T.},{'Valor Saldo Prox Facturas',.T.},{'Balance Value of Next Inv',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'32',.T.},{'NX8_CMOETH',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moe TabH',.T.},{'Cod Mon TabH',.T.},{'FTabCurCode',.T.},{'Código Moeda Tabela Hon',.T.},{'Codigo Moneda Tabla Hon',.T.},{'Fees Table Curr Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'33',.T.},{'NX8_DMOETH',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moe TabH',.T.},{'Des Mon TabH',.T.},{'Fee Tb Cur D',.T.},{'Desc Moeda Tabela Hon',.T.},{'Desc Moneda Tabla Hon',.T.},{'Fee Table Currency Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_DMOETH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_DMOETH")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'34',.T.},{'NX8_TSREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'TS Rev',.T.},{'TS Rev',.T.},{'Rev TS',.T.},{'Time Sheet Revisado',.T.},{'Time Sheet Revisado',.T.},{'Reviewed Time Sheet',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'35',.T.},{'NX8_DSPREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Desp Rev',.T.},{'Gasto Rev',.T.},{'Rev Exp',.T.},{'Despesa Revisada',.T.},{'Gasto Revisado',.T.},{'Reviewed Expense',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'36',.T.},{'NX8_TABREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanç Tab Rev',.T.},{'Ast Cont Rev',.T.},{'FixEntTab',.T.},{'Lanç Tabelado Revisado',.T.},{'Asto.Control.Revisado',.T.},{'Rev. Fixed Table Entry',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'37',.T.},{'NX8_CPARFX',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Parc Fxo',.T.},{'Cod Cta Fija',.T.},{'Fix.Inst.Cd.',.T.},{'Código Parcela Fixo',.T.},{'Codigo Cuota Fija',.T.},{'Fixed Installment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'38',.T.},{'NX8_CFTADC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad',.T.},{'Add Inv Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'39',.T.},{'NX8_FIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fixo?',.T.},{'¿Fijo?',.T.},{'Fixed?',.T.},{'Fatura de Fixo?',.T.},{'¿Factura de Fijo?',.T.},{'Fixed Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'40',.T.},{'NX8_FATADC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fat Adic?',.T.},{'¿Fact Adic?',.T.},{'Add. Inv.?',.T.},{'Fatura de Fat Adic?',.T.},{'¿Factura de Fact Adic?',.T.},{'Add. Inv. Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'41',.T.},{'NX8_CODEXI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cond Exito?',.T.},{'¿Cond Exito?',.T.},{'Succ. Term?',.T.},{'Fatura de Cond Exito?',.T.},{'¿Factura de Cond Exito?',.T.},{'Success Term Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'42',.T.},{'NX8_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Time Sheet?',.T.},{'¿Time Sheet?',.T.},{'Time Sheet?',.T.},{'Fatura de Time Sheet?',.T.},{'¿Factura de Time Sheet?',.T.},{'Time Sheet Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'43',.T.},{'NX8_DESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Despesa?',.T.},{'¿Gasto?',.T.},{'Expense?',.T.},{'Fatura de despesas?',.T.},{'¿Factura de gastos?',.T.},{'Expense Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'44',.T.},{'NX8_LANTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanç Tab?',.T.},{'Reg. Contr',.T.},{'Fix Entry?',.T.},{'Fatura de Lanç Tabelado?',.T.},{'Factura de Reg Controlado',.T.},{'Fixed Table Invoice?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'45',.T.},{'NX8_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sig Revisor',.T.},{'Sig Revisor',.T.},{'ReviserAcrnm',.T.},{'Sigla do Revisor',.T.},{'Sigla del Revisor',.T.},{'Acronym of Reviser',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_SIGLA' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_SIGLA")',.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'46',.T.},{'NX8_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Revisor',.T.},{'Cod Revisor',.T.},{'Rev Code',.T.},{'Código do Revisor',.T.},{'Codigo del Revisor',.T.},{'Revisor Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'47',.T.},{'NX8_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Revisor',.T.},{'Nomb Revisor',.T.},{'Reviewer Nam',.T.},{'Nome do Revisor',.T.},{'Nombre del  Revisor',.T.},{'Reviewer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'If(!INCLUI,JA202DESCS(' + DUPLAS  + 'NX8_DPART ' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA202DESCS("NX8_DPART")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'48',.T.},{'NX8_TPCOBH',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob. Hora?',.T.},{'Cob. Hora',.T.},{'Collec Hour?',.T.},{'Tipo de cobrança por hora',.T.},{'Tipo de cobro por hora',.T.},{'Collection per hour type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'J202NX8TP("NX8_TPCOBH")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'49',.T.},{'NX8_TPCOBF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob Fixo?',.T.},{'Cob Fixo',.T.},{'Fixed Collec',.T.},{'Tipo de Cob Fixo',.T.},{'Tipo de Cob Fijo',.T.},{'Fixed Collec Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'J202NX8TP("NX8_TPCOBF")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX8',.T.},{'50',.T.},{'NX8_TPNCOB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Não Cob?',.T.},{'No Cob',.T.},{'No Collec?',.T.},{'Tipo de Honorários N Cob',.T.},{'Tipo de Honorarios N Cob',.T.},{'Type of Fees Not Collecte',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'J202NX8TP("NX8_TPNCOB")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'01',.T.},{'NX9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'02',.T.},{'NX9_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo de Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'03',.T.},{'NX9_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo Da Loja',.T.},{'Codigo de Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'04',.T.},{'NX9_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Codigo do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'05',.T.},{'NX9_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod. Juncao',.T.},{'Cod. Reunion',.T.},{'Grouping Cd',.T.},{'Codigo Juncao Contratos',.T.},{'Codigo Reunion Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'06',.T.},{'NX9_VHON',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Honor',.T.},{'Valor Honor',.T.},{'Fee Vl',.T.},{'Valor de Honorarios',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'07',.T.},{'NX9_VDESP',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gastos',.T.},{'Expense Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'08',.T.},{'NX9_VTAB',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Tab',.T.},{'Valor Cont',.T.},{'Table Vl',.T.},{'Valor Tabelado',.T.},{'Valor Controlado',.T.},{'Table Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'09',.T.},{'NX9_VLDESC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Desc',.T.},{'Valor Desc',.T.},{'Discount Vl',.T.},{'Valor de desconto',.T.},{'Valor de descuento',.T.},{'Discount Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'10',.T.},{'NX9_VDESCO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Desc Orig',.T.},{'Vl Desc Orig',.T.},{'Orig Disc Vl',.T.},{'Valor desconto Original',.T.},{'Valor descuento Original',.T.},{'Original Discount Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'11',.T.},{'NX9_VFIXO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Fixo',.T.},{'Vl Fijo',.T.},{'Fixed Vl',.T.},{'Valor do Fixo',.T.},{'Valor del Fijo',.T.},{'Fixed Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'12',.T.},{'NX9_VTS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl TS',.T.},{'Vl TS',.T.},{'TS Vl',.T.},{'Valor dos Time Sheets',.T.},{'Valor de Time Sheets',.T.},{'Time Sheet Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'13',.T.},{'NX9_VTSTAB',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl TS Tab',.T.},{'Vl TS Cont',.T.},{'Tb TS Vl',.T.},{'Valor de Ts Com Tabelado',.T.},{'Valor de Ts Con Control',.T.},{'TS Value with Tb',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'14',.T.},{'NX9_VEXLIM',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Limit',.T.},{'Vl Exc Limit',.T.},{'Lim Surp Vl',.T.},{'Valor Exc Limite',.T.},{'Valor Exc Limite',.T.},{'Limit Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'15',.T.},{'NX9_VEXFX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Fixo',.T.},{'Vl Exc Fijo',.T.},{'Fix Surp Vl',.T.},{'Valor Exc Fixo',.T.},{'Valor Exc Fijo',.T.},{'Fixed Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'16',.T.},{'NX9_VEXHR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Hora',.T.},{'Vl Exc Hora',.T.},{'Hr Surp Vl',.T.},{'Valor Exc Hora',.T.},{'Valor Exc Hora',.T.},{'Hour Surplus Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'17',.T.},{'NX9_VFXFAT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Faixa Fat',.T.},{'Vl Rango Fac',.T.},{'Inv Rng Vl',.T.},{'Valor Faixa Fat',.T.},{'Valor Rango Fact',.T.},{'Inv Range Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'18',.T.},{'NX9_VUTFAT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Uti Fat',.T.},{'Vl Uti Fact',.T.},{'Inv Vl Used',.T.},{'Valor Utilizado Faturas',.T.},{'Valor Utilizado Facturas',.T.},{'Invoice Value Used',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'19',.T.},{'NX9_VSLDPX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Sldo Prox',.T.},{'Vl Sldo Prox',.T.},{'Bl.Vl N. Inv',.T.},{'Valor Saldo Prox Faturas',.T.},{'Valor Saldo Prox Facturas',.T.},{'Balance Value of Next Inv',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'20',.T.},{'NX9_CODUSR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Usuario',.T.},{'Cod Usuario',.T.},{'User Code',.T.},{'Codigo do Usuario',.T.},{'Codigo de Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'21',.T.},{'NX9_CPARFX',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Parc Fxo',.T.},{'Cod Cuota Fj',.T.},{'Fix Inst Cd',.T.},{'Codigo Parcela Fixo',.T.},{'Codigo Cuota Fijo',.T.},{'Fixed Installment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'22',.T.},{'NX9_CFTADC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Fat Adic',.T.},{'Cod Fact Adi',.T.},{'Add Inv Code',.T.},{'Codigo Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'23',.T.},{'NX9_FIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fixo?',.T.},{'¿Fijo?',.T.},{'Fixed?',.T.},{'Fatura de Fixo?',.T.},{'¿Factura de Fijo?',.T.},{'Fixed Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'24',.T.},{'NX9_FATADC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Fat Adic?',.T.},{'¿Fact Adic?',.T.},{'Add. Inv.?',.T.},{'Fatura de Fat Adic?',.T.},{'¿Factura de Fact Adic?',.T.},{'Add. Inv. Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'25',.T.},{'NX9_CODEXI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cond Exito?',.T.},{'¿Cond Exito?',.T.},{'Succ. Term?',.T.},{'Fatura de Cond Exito?',.T.},{'¿Factura de Cond Exito?',.T.},{'Success Term Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'26',.T.},{'NX9_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Time Sheet?',.T.},{'¿Time Sheet?',.T.},{'Time Sheet?',.T.},{'Fatura de Time Sheet?',.T.},{'¿Factura de Time Sheet?',.T.},{'Time Sheet Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'27',.T.},{'NX9_DESP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Despesa?',.T.},{'¿Gasto?',.T.},{'Expense?',.T.},{'Fatura de despesas?',.T.},{'¿Factura de gastos?',.T.},{'Expense Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'28',.T.},{'NX9_LANTAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanc Tab?',.T.},{'¿Reg. Cont?',.T.},{'Fixed Entry?',.T.},{'Fatura de Lanc Tabelado?',.T.},{'¿Factura de Regist Cont?',.T.},{'Fixed Entry Invoice?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'29',.T.},{'NX9_CTPREL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo Relat',.T.},{'Tipo Informe',.T.},{'Report Type',.T.},{'Tipo de Relatorio',.T.},{'Tipo de Informe',.T.},{'Report Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'30',.T.},{'NX9_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Revisor',.T.},{'Cod Revisor',.T.},{'Reviewer Cd',.T.},{'Codigo do Revisor',.T.},{'Codigo de Revisor',.T.},{'Reviewer Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'31',.T.},{'NX9_CMOEFT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Fatura',.T.},{'Moneda Fact',.T.},{'Inv Currency',.T.},{'Codigo da Moeda da Fatura',.T.},{'Codigo de Moneda Factura',.T.},{'Invoice Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NX9',.T.},{'32',.T.},{'NX9_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cod Pre-Fat',.T.},{'Cod Pre-Fact',.T.},{'PF Inv Code',.T.},{'Codigo da Pre-Fatura',.T.},{'Codigo de Pre-Factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'01',.T.},{'NXA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'02',.T.},{'NXA_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Ofic.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'03',.T.},{'NXA_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Código Da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'04',.T.},{'NXA_TIPO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo de Registro',.T.},{'Tipo de Registro',.T.},{'Record Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'05',.T.},{'NXA_DTEMI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Emissão',.T.},{'Fch Emision',.T.},{'Issue Date',.T.},{'Data Emissão',.T.},{'Fecha Emision',.T.},{'Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'06',.T.},{'NXA_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Vencto',.T.},{'Fecha Vto.',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de Vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'J204Venc()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"!(NXA->NXA_SITUAC=='2')",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'07',.T.},{'NXA_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'Situação',.T.},{'Situacion',.T.},{'Status',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Valida;2=Cancelada',.T.},{'1=Valida;2=Cancelada',.T.},{'1=Validates;2=Cancelled',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'08',.T.},{'NXA_DTCANC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Cancto',.T.},{'Fecha Cancel',.T.},{'Canc. Date',.T.},{'Data de Cancelamento',.T.},{'Fecha de Cancelacion',.T.},{'Cancellation Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'09',.T.},{'NXA_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moeda',.T.},{'Cod. Moneda',.T.},{'Currency Cd.',.T.},{'Código Da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'10',.T.},{'NXA_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Sigla Moeda',.T.},{'Sigla Moneda',.T.},{'Currency Sym',.T.},{'Sigla Da Moeda',.T.},{'Sigla de Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NXA->NXA_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'Posicione("CTO",1,xFilial("CTO")+NXA->NXA_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'11',.T.},{'NXA_VALLIQ',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Líquid',.T.},{'Valor Neto',.T.},{'Net Value',.T.},{'Valor Líquido',.T.},{'Valor Neto',.T.},{'Net Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA204ValMN('NXA_VALLIQ',0)",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204ValMN('NXA_VALLIQ',0)",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'12',.T.},{'NXA_VLFATH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Honor',.T.},{'Val Honor',.T.},{'Fee Value',.T.},{'Valor de Honorarios',.T.},{'Valor de Honorarios',.T.},{'Fee Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'13',.T.},{'NXA_VLFATD',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Desp',.T.},{'Val Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de Gastos',.T.},{'Expense Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'14',.T.},{'NXA_VLDESC',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Des Total',.T.},{'Des Total',.T.},{'Total Des',.T.},{'Desconto Total',.T.},{'Descuento Total',.T.},{'Total Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'15',.T.},{'NXA_VLACRE',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Acréscimo',.T.},{'Vl Acrécimo',.T.},{'IncreaseValu',.T.},{'Valor do Acréscimo',.T.},{'Valor del Aumento',.T.},{'Amount of Increase',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'16',.T.},{'NXA_PIRRF',.T.},{'N',.T.},{5,.T.},{2,.T.},{'Porc IRRF',.T.},{'Porc IRRF',.T.},{'IRRF Perc',.T.},{'Porcentual IRRF',.T.},{'Porcentaje IRRF',.T.},{'IRRF Percentage',.T.},{'@E 99.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'17',.T.},{'NXA_IRRF',.T.},{'N',.T.},{12,.T.},{2,.T.},{'IRRF',.T.},{'IRRF',.T.},{'IRRF',.T.},{'IRRF',.T.},{'IRRF',.T.},{'IRRF',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'18',.T.},{'NXA_PPIS',.T.},{'N',.T.},{5,.T.},{2,.T.},{'Porc PIS',.T.},{'Porc PIS',.T.},{'PIS Perc',.T.},{'Porcentual PIS',.T.},{'Porcentaje PIS',.T.},{'PIS Percentage',.T.},{'@E 99.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'19',.T.},{'NXA_PIS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'PIS',.T.},{'PIS',.T.},{'PIS',.T.},{'PIS',.T.},{'PIS',.T.},{'PIS',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'20',.T.},{'NXA_PCOFIN',.T.},{'N',.T.},{5,.T.},{2,.T.},{'Porc COFINS',.T.},{'Porc COFINS',.T.},{'COFINS Perc',.T.},{'Porcentual COFINS',.T.},{'Porcentaje COFINS',.T.},{'COFINS Percentage',.T.},{'@E 99.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'21',.T.},{'NXA_COFINS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'COFINS',.T.},{'COFINS',.T.},{'COFINS',.T.},{'COFINS',.T.},{'COFINS',.T.},{'COFINS',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'22',.T.},{'NXA_PCSLL',.T.},{'N',.T.},{5,.T.},{2,.T.},{'Porc CSLL',.T.},{'Porc CSLL',.T.},{'CSLL Perc',.T.},{'Porcentual CSLL',.T.},{'Porcentaje CSLL',.T.},{'CSLL Percentage',.T.},{'@E 99.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'23',.T.},{'NXA_CSLL',.T.},{'N',.T.},{12,.T.},{2,.T.},{'CSLL',.T.},{'CSLL',.T.},{'CSLL',.T.},{'CSLL',.T.},{'CSLL',.T.},{'CSLL',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'24',.T.},{'NXA_PINSS',.T.},{'N',.T.},{5,.T.},{2,.T.},{'Porc INSS',.T.},{'Porc INSS',.T.},{'INSS Perc',.T.},{'Porcentual INSS',.T.},{'Porcentaje INSS',.T.},{'INSS Percentage',.T.},{'@E 99.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'25',.T.},{'NXA_INSS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'INSS',.T.},{'INSS',.T.},{'INSS',.T.},{'INSS',.T.},{'INSS',.T.},{'INSS',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'26',.T.},{'NXA_ISS',.T.},{'N',.T.},{12,.T.},{2,.T.},{'ISS',.T.},{'ISS',.T.},{'ISS',.T.},{'ISS',.T.},{'ISS',.T.},{'ISS',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'27',.T.},{'NXA_CGRPCL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód grp cli',.T.},{'Cod grp cli',.T.},{'Cli Grp Cd',.T.},{'Código grupo de clientes',.T.},{'Codigo grupo de clientes',.T.},{'Client Group Code',.T.},{'',.T.},{'Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurIsOpera(3)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'28',.T.},{'NXA_DGRPCL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc grp cli',.T.},{'Desc grp cli',.T.},{'Cust Grp Des',.T.},{'Descricao grupo clientes',.T.},{'Descripcion grupo client',.T.},{'Customer Group Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("ACY",1,XFILIAL("ACY")+NXA->NXA_CGRPCL,"ACY_DESCRI") ,"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("ACY",1,XFILIAL("ACY")+NXA->NXA_CGRPCL,"ACY_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'29',.T.},{'NXA_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'30',.T.},{'NXA_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'31',.T.},{'NXA_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Junção',.T.},{'Cod. Juncion',.T.},{'Grouping Cd',.T.},{'Código Junção Contratos',.T.},{'Codigo Juncion Contratos',.T.},{'Contract Grouping Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'32',.T.},{'NXA_DJCONT',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc. Juncao',.T.},{'Desc Reunion',.T.},{'Grp Desc',.T.},{'Desc Juncao Contratos',.T.},{'Desc Reunion Contratos',.T.},{'Contract Grouping Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NW2' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NW2' + DUPLAS  + ')+NXA->NXA_CJCONT,' + DUPLAS  + 'NW2_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'POSICIONE("NW2",1,XFILIAL("NW2")+NXA->NXA_CJCONT,"NW2_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'33',.T.},{'NXA_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'34',.T.},{'NXA_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Contrato',.T.},{'Des Contrato',.T.},{'Contract Des',.T.},{'Descricao do Contrato',.T.},{'Descripcion del Contrato',.T.},{'Contract Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NXA->NXA_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NXA->NXA_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'35',.T.},{'NXA_WO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'WO?',.T.},{'¿WO?',.T.},{'WO?',.T.},{'Cancelado por WO?',.T.},{'¿Cancelado por WO?',.T.},{'Cancelled by WO?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'36',.T.},{'NXA_DREFIH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini H',.T.},{'Fc Ref Ini H',.T.},{'Fee St R Dt',.T.},{'Dt Ref Ini Honorarios',.T.},{'Fc Ref Ini Honorarios',.T.},{'Fee Start Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'37',.T.},{'NXA_DREFFH',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim H',.T.},{'Fc Ref Ini H',.T.},{'Fee End R Dt',.T.},{'Dt Ref Fim Honorarios',.T.},{'Fc Ref Fim Honorarios',.T.},{'Fee End Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'38',.T.},{'NXA_DREFID',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini D',.T.},{'Fc Ref Ini H',.T.},{'Exp St R Dt',.T.},{'Dt Ref Ini despesas',.T.},{'Fc Ref Ini gastos',.T.},{'Expense Start Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'39',.T.},{'NXA_DREFFD',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim D',.T.},{'Fc Ref Fin D',.T.},{'Exp End R Dt',.T.},{'Dt Ref Fim despesas',.T.},{'Fc Ref Fin gastos',.T.},{'Expense End Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'40',.T.},{'NXA_DREFIT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Ini T',.T.},{'Fc Ref Ini C',.T.},{'FTab StarDt',.T.},{'Dt Ref Ini Tabelados',.T.},{'Fc Ref Ini Controlados',.T.},{'Fixed Table Start Ref Dat',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'41',.T.},{'NXA_DREFFT',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Ref Fim T',.T.},{'Fc Ref Fin C',.T.},{'FTab Ref Dt',.T.},{'Dt Ref Fim Tabelados',.T.},{'Fc Ref Fin Controlados',.T.},{'Fixed Table End Ref Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'42',.T.},{'NXA_TS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem TS',.T.},{'Tiem TS',.T.},{'Has TS',.T.},{'Tem Time Sheet',.T.},{'Tiem Time Sheet',.T.},{'Has Time Sheet',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'43',.T.},{'NXA_DES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem DS',.T.},{'Tiem DS',.T.},{'Has Exp',.T.},{'Tem despesa',.T.},{'Tiem gasto',.T.},{'Has Expense',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'44',.T.},{'NXA_TAB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem TAB',.T.},{'Tiem CONT',.T.},{'Has Tb',.T.},{'Tem Tabelado',.T.},{'Tiem Controlado',.T.},{'Has Table',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'45',.T.},{'NXA_FIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Fixo',.T.},{'Tiem Fijo',.T.},{'Has Fixed',.T.},{'Tem Fixo',.T.},{'Tiem Fijo',.T.},{'Has Fixed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'46',.T.},{'NXA_EXITO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Êxito',.T.},{'Tiene Exito',.T.},{'Take Off',.T.},{'Tem Êxito',.T.},{'Tiene Exito',.T.},{'Take Off',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'47',.T.},{'NXA_FATADC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tem Fat Adic',.T.},{'Tiem Fact Ad',.T.},{'Has Add.Inv.',.T.},{'Tem Fatura Adicional',.T.},{'Tiem Factura Adicional',.T.},{'Has Additional Invoice',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'48',.T.},{'NXA_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Resp',.T.},{'Sigla Resp',.T.},{'RespnsblAcrn',.T.},{'Sigla do Responsavél',.T.},{'Sigla del Responsable',.T.},{'Acronym Person in Charge',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NXA->NXA_CPART,'RD0_SIGLA'),'')",.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{"Posicione('RD0',1,xFilial('RD0')+NXA->NXA_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'49',.T.},{'NXA_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Resp Fatura',.T.},{'Resp Factura',.T.},{'Inv Resp.P.',.T.},{'Reponsavel Da Fatura',.T.},{'Responsable de Factura',.T.},{'Invoice Responsible Party',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'50',.T.},{'NXA_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Resp',.T.},{'Nombre Respo',.T.},{'Resp.P. Name',.T.},{'Nome Resp Da Fatura',.T.},{'Nome Resp De Factura',.T.},{'Invoice Resp Party Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NXA->NXA_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'Posicione("RD0",1,xFilial("RD0")+NXA->NXA_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'51',.T.},{'NXA_OBS',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"NXA->NXA_SITUAC=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'52',.T.},{'NXA_RAZSOC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Razão Social',.T.},{'Razon Social',.T.},{'Comp. Name',.T.},{'Razão Social Na Fatura',.T.},{'Razon Social en Factura',.T.},{'Invoice Company Name',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'53',.T.},{'NXA_ENDENT',.T.},{'C',.T.},{254,.T.},{0,.T.},{'End Internac',.T.},{'Dir. Intern.',.T.},{'Intern Addre',.T.},{'Endereço Internacional',.T.},{'Direccion Internacional',.T.},{'International Address',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'54',.T.},{'NXA_TPPAG',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tp Pagador',.T.},{'Tp Pagador',.T.},{'Payer Type',.T.},{'Tipo de Pagador',.T.},{'Tipo de Pagador',.T.},{'Payer Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Juridica;2=Fisica',.T.},{'1=Juridica;2=Fisica',.T.},{'1=Legal Entity;2=Individual',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'55',.T.},{'NXA_CGCCPF',.T.},{'C',.T.},{20,.T.},{0,.T.},{'CNPJ/CPF',.T.},{'RCPJ/RFC',.T.},{'CNPJ/CPF',.T.},{'CNPJ/CPF',.T.},{'RCPJ/RFC',.T.},{'CNPJ/CPF',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'56',.T.},{'NXA_PAIS',.T.},{'C',.T.},{60,.T.},{0,.T.},{'País',.T.},{'Pais',.T.},{'Country',.T.},{'País de Entrega Da Fatura',.T.},{'Pais de Entrega de Fact.',.T.},{'Invoice Delivery Country',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'57',.T.},{'NXA_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Estado',.T.},{'Estado',.T.},{'State',.T.},{'Estado de Entrega Fatura',.T.},{'Estado de Entrega Factura',.T.},{'Invoice Delivery State',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'010',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'58',.T.},{'NXA_CIDADE',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'Cidade de Entrega Fatura',.T.},{'Ciudad de Entrega Factura',.T.},{'Invoice Delivery City',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'59',.T.},{'NXA_BAIRRO',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Bairro',.T.},{'Bairro',.T.},{'District',.T.},{'Bairro de Entrega Fatura',.T.},{'Barrio de Entrega Factura',.T.},{'Invoice Delivery District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'60',.T.},{'NXA_CEP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'CEP',.T.},{'CP',.T.},{'Postal Code',.T.},{'Cep de Entrega Da Fatura',.T.},{'CP de Entrega de Factura',.T.},{'Invoice Delivery PostalCd',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'61',.T.},{'NXA_LOGRAD',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Public Area',.T.},{'Logradouro de Entrega Fat',.T.},{'Direccion Entrega Factura',.T.},{'Inv. Delivery Public Area',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'62',.T.},{'NXA_INSEST',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Ins Estadual',.T.},{'Ins Estatal',.T.},{'State Reg.',.T.},{'Inscricao Estadual',.T.},{'Inscripcion Estatal',.T.},{'State Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'63',.T.},{'NXA_INSMUN',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Inscr Munic',.T.},{'Inscr Munic',.T.},{'City Reg.',.T.},{'Inscricao Municipal',.T.},{'Inscripcion Municipal',.T.},{'City Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'64',.T.},{'NXA_VLFIXH',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Valor Fixo H',.T.},{'Valor Fijo H',.T.},{'Fixed Fee Vl',.T.},{'Valor Fixo Honorários?',.T.},{'Valor Fijo Honorarios',.T.},{'Fee Fixed Value?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'65',.T.},{'NXA_VLORIH',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Orig Hon',.T.},{'Vl Orig Hon',.T.},{'Orig Fee Vl',.T.},{'Valor Original Honorarios',.T.},{'Valor Original Honorarios',.T.},{'Original Fee Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'66',.T.},{'NXA_VLFIXO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Valor Fixo D',.T.},{'Valor Fijo G',.T.},{'Fixed Exp.Vl',.T.},{'Valor Fixo Despesa?',.T.},{'¿Valor Fijo Gasto?',.T.},{'Fixed Expense Value?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'67',.T.},{'NXA_VLORID',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Orig Desp',.T.},{'Vl Orig Gas',.T.},{'Orig Exp Vl',.T.},{'Valor Original despesas',.T.},{'Valor Original gastos',.T.},{'Original Expense Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'68',.T.},{'NXA_CMOTCA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Mot Cancto',.T.},{'Mot Cancel.',.T.},{'Canc. Reason',.T.},{'Motivo de Cancelamento',.T.},{'Motivo de Cancelacion',.T.},{'Cancellation Reason',.T.},{'',.T.},{'JA204VLDCPO("NXA_CMOTCA")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSA',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"NXA->NXA_SITUAC=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'69',.T.},{'NXA_DMOTCA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Mot Can',.T.},{'Desc Mot Can',.T.},{'Canc.Re.Desc',.T.},{'Desc Mot Can',.T.},{'Desc Mot Can',.T.},{'Canc. Reason Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + SIMPLES + 'NSA' + SIMPLES + ',1,XFILIAL(' + SIMPLES + 'NSA' + SIMPLES + ') + NXA->NXA_CMOTCA, ' + DUPLAS  + 'NSA_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE(' + SIMPLES + 'NSA' + SIMPLES + ',1,xFilial(' + SIMPLES + 'NSA' + SIMPLES + ') + NXA->NXA_CMOTCA, ' + DUPLAS  + 'NSA_DESC' + DUPLAS  + ')',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'70',.T.},{'NXA_TXTFAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Texto Fatura',.T.},{'Texto Factur',.T.},{'Invoice Text',.T.},{'Texto Fatura',.T.},{'Texto Factura',.T.},{'Invoice Text',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'71',.T.},{'NXA_CALDIS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Calc Vl Disp',.T.},{'Calc Vl Gas',.T.},{'Calc Av Vl',.T.},{'Calcula Vlr Disponivel',.T.},{'Calcula Vlr Disponible',.T.},{'Calculate Available Value',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'72',.T.},{'NXA_VUADIA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Uti Adian',.T.},{'Vl Uti Adel',.T.},{'Adv. Us. Vl.',.T.},{'Valor Util Adiantamento',.T.},{'Valor Util Adelanto',.T.},{'Advance Useful Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'73',.T.},{'NXA_VSADIA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Sol Adian',.T.},{'Vl Sol Adel',.T.},{'Adv Req Vl',.T.},{'Valor Solic Adiantamento',.T.},{'Valor Solic Adelanto',.T.},{'Advance Request Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'74',.T.},{'NXA_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'E-Mail Envio',.T.},{'E-Mail Envio',.T.},{'E-Mail Send',.T.},{'E-Mail Envio',.T.},{'E-Mail Envio',.T.},{'E-Mail Sending',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"NXA->NXA_SITUAC=='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'75',.T.},{'NXA_CRTENV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Carta Env',.T.},{'Carta Env',.T.},{'Letter Sent',.T.},{'Carta de Cobrança Enviada',.T.},{'Carta de Cobranza Enviada',.T.},{'Collection Letter Sent',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'76',.T.},{'NXA_RELENV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Relat Env',.T.},{'Informe Env',.T.},{'Report Sent',.T.},{'Relatório Enviado',.T.},{'Informe Enviado',.T.},{'Report sent',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'77',.T.},{'NXA_RECENV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Recibo Env',.T.},{'Recibo Env',.T.},{'Receipt Sent',.T.},{'Recibo Enviado',.T.},{'Recibo Enviado',.T.},{'Receipt Sent',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'78',.T.},{'NXA_MAILEN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'E-mail Env',.T.},{'E-mail Env',.T.},{'E-mail Sent',.T.},{'E-mail Enviado',.T.},{'E-mail Enviado',.T.},{'E-mail Sent',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'79',.T.},{'NXA_SIGLA4',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Cancel',.T.},{'Sigla Cancel',.T.},{'Cancel Acron',.T.},{'Sigla Cancelamento Fatu',.T.},{'Sigla Cncelacion Fact',.T.},{'Invoice Cancellation Acro',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+M->NXA_USRCAN,'RD0_SIGLA')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{"Posicione('RD0',1,xFilial('RD0')+NXA->NXA_USRCAN,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'80',.T.},{'NXA_USRCAN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usuário Canc',.T.},{'Usuar.anulac',.T.},{'Canc. User',.T.},{'Usuário Que Cancelou Fat',.T.},{'Usuario que Cancelo Fact',.T.},{'Invoice cancelation user',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'81',.T.},{'NXA_DUSRCA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Cancela',.T.},{'Nomb Cancel',.T.},{'Cancel. Name',.T.},{'Nome Part Cancelamento',.T.},{'Nombre Part Cancelacion',.T.},{'Cancellation Part Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NXA->NXA_USRCAN,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,xFilial("RD0")+NXA->NXA_USRCAN,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'82',.T.},{'NXA_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Pré-fat',.T.},{'Cod Fact Pre',.T.},{'PF Inv. Code',.T.},{'Código Da Pré-fatura',.T.},{'Codigo de Factura Previa',.T.},{'Pro Forma Inv. Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'83',.T.},{'NXA_FPAGTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma Pgto',.T.},{'Forma pago',.T.},{'Paym. Term',.T.},{'Forma de pag das faturas',.T.},{'Forma de pag de las fact',.T.},{'Invoice Payment Term',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito;2=Boleto',.T.},{'1=Deposito;2=Boleto',.T.},{'1=Deposit;2=Bank Bill',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'84',.T.},{'NXA_CFTADC',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad',.T.},{'Add Inv Code',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'85',.T.},{'NXA_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Banco',.T.},{'Banco',.T.},{'Bank',.T.},{'Codigo Banco',.T.},{'Codigo Banco',.T.},{'Bank Code',.T.},{'@!',.T.},{'J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'86',.T.},{'NXA_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Agência',.T.},{'Agencia',.T.},{'Branch',.T.},{'Código Agência',.T.},{'Codigo Agencia',.T.},{'Branch Office Code',.T.},{'@!',.T.},{'J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'87',.T.},{'NXA_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Conta',.T.},{'Cuenta',.T.},{'Account',.T.},{'Codigo Conta',.T.},{'Codigo Cuenta',.T.},{'Account Code',.T.},{'@!',.T.},{'J033ValCpo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'88',.T.},{'NXA_CESCSU',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Esc Subs',.T.},{'Cod Esc Subs',.T.},{'SubsEscCode',.T.},{'Cód Esc Fat Subs',.T.},{'Cod Esc Fact Subs',.T.},{'Subs Inv Off Code',.T.},{'',.T.},{"Vazio().OR.ExistCpo('NS7',M->NXA_CESCSU,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"NXA->NXA_SITUAC=='2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'89',.T.},{'NXA_CFTSUB',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Fatura Subst',.T.},{'Factura Subs',.T.},{'Replaced Inv',.T.},{'Fatura Substituída',.T.},{'Factura Sustituida',.T.},{'Substituted Invoice',.T.},{'',.T.},{'Vazio().OR.ExistCpo("NXA",M->NXA_CESCSU+M->NXA_CFTSUB,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"NXA->NXA_SITUAC=='2'",.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'90',.T.},{'NXA_VLIQMN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Líq Moe Nac',.T.},{'Net Mon.Nac.',.T.},{'Nat Curr Net',.T.},{'Vl Líquido Moeda Nacional',.T.},{'Vl Neto Moneda Nacional',.T.},{'National Curr Net Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA204VALMN('NXA_VLIQMN',0)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204VALMN('NXA_VLIQMN',0)",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'91',.T.},{'NXA_FATHMN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Hon Moe Nac',.T.},{'Hon MonNac',.T.},{'Nac Cur Fee',.T.},{'Honorarios Moeda Nacional',.T.},{'Honorarios Moneda Naciona',.T.},{'National Currency Fees',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'92',.T.},{'NXA_FATDMN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Desp Moe Nac',.T.},{'Gast Mon Na',.T.},{'Nac Cur Exp',.T.},{'Despesas Moeda Nacional',.T.},{'Gastos Moneda Nacional',.T.},{'National Currency Expense',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'93',.T.},{'NXA_DESCMN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Desc Moe Nac',.T.},{'Desc Mon Na',.T.},{'Nac Cur Disc',.T.},{'Desconto Moeda Nacional',.T.},{'Descuento Moneda Nacional',.T.},{'National Curren. Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'94',.T.},{'NXA_ACREMN',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Acre Moe Nac',.T.},{'Aum.Mone.Nac',.T.},{'NtnlCrrncAdd',.T.},{'Acréscimo Moeda Nacional',.T.},{'Aumento Moneda Nac.',.T.},{'Additional National Curre',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'95',.T.},{'NXA_OK',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'Marca OK',.T.},{'Marca OK',.T.},{'Brand OK',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'96',.T.},{'NXA_CFILA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Fila',.T.},{'Cod Fila',.T.},{'Spool Code',.T.},{'Código da Fila de Geração',.T.},{'Codigo de Fila de Generac',.T.},{'Generation Spool Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'97',.T.},{'NXA_CLIPG',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Clie Pagador',.T.},{'Clie.Pagador',.T.},{'PayngCustomr',.T.},{'Cliente Pagador',.T.},{'Cliente Pagador',.T.},{'Paying Customer',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'98',.T.},{'NXA_LOJPG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Pagador',.T.},{'Tienda Pagad',.T.},{'Payer Store',.T.},{'Loja Pagador',.T.},{'Tienda Pagador',.T.},{'Payer Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'99',.T.},{'NXA_DCLIPG',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Nome pag',.T.},{'Nomb pag',.T.},{'Payer Name',.T.},{'Nome pagador',.T.},{'Nombre pagador',.T.},{'Payer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NXA->NXA_CLIPG+NXA->NXA_LOJPG  ,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NXA->NXA_CLIPG+NXA->NXA_LOJPG  ,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A0',.T.},{'NXA_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contato',.T.},{'Cod Contacto',.T.},{'Contact Code',.T.},{'Código do Contato',.T.},{'Codigo del Contacto',.T.},{'Contact Code',.T.},{'',.T.},{'JURCONTOK(' + SIMPLES + 'SA1' + SIMPLES + ',M->NXA_CCONT, xFilial(' + DUPLAS  + 'SA1' + DUPLAS  + ')+M->NXA_CLIPG+M->NXA_LOJPG ,' + DUPLAS  + 'SU5->U5_ATIVO==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' ).OR.VAZIO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NXA',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A1',.T.},{'NXA_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nomb Contact',.T.},{'Contact Name',.T.},{'Nome do Contato',.T.},{'Nombre del Contacto',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NXA->NXA_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'POSICIONE("SU5",1,XFILIAL("SU5")+NXA->NXA_CCONT,"U5_CONTAT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A2',.T.},{'NXA_NFGER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'NF Gerada?',.T.},{'¿Fac Gener?',.T.},{'Inv Gener.?',.T.},{'Nota Fiscal Gerada?',.T.},{'¿Factura Generada?',.T.},{'Invoice Generated?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'"2"',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A3',.T.},{'NXA_CCDPGT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cond Pagto',.T.},{'Cond Pago',.T.},{'Payment Term',.T.},{'Codigo Condiçao Pagamento',.T.},{'Codigo Condicion Pago',.T.},{'Payment Term Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A4',.T.},{'NXA_DCDPGT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Des Cnd Pgto',.T.},{'Des Cnd Pgo',.T.},{'P.Term Desc',.T.},{'Descr Condicao Pagamento',.T.},{'Descr Condicion Pago',.T.},{'Payment Term Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SE4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SE4' + DUPLAS  + ')+NXA->NXA_CCDPGT,' + DUPLAS  + 'E4_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SE4",1,XFILIAL("SE4")+NXA->NXA_CCDPGT,"E4_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A5',.T.},{'NXA_DOC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Doc Fiscal',.T.},{'Doc Fiscal',.T.},{'Tax Doc',.T.},{'Doc Fiscal',.T.},{'Doc Fiscal',.T.},{'Tax Doc',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A6',.T.},{'NXA_SERIE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Série D.Fisc',.T.},{'Serie D.Fisc',.T.},{'Tax D. Serie',.T.},{'Série Documento Fiscal',.T.},{'Serie Documento Fiscal',.T.},{'Tax Document Series',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A7',.T.},{'NXA_TITGER',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Título Gerad',.T.},{'Titulo Gener',.T.},{'Generated Ti',.T.},{'Título Gerado?',.T.},{'Titulo Generado',.T.},{'Title Generated?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Sim;2=Nao',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A8',.T.},{'NXA_PERFAT',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Percentual',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Percentual valor da Pré',.T.},{'Porcentaje valor de Pre',.T.},{'Value percentage of Pre',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'100',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'A9',.T.},{'NXA_FATATU',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Fatura Atual',.T.},{'Factura act',.T.},{'Current Inv.',.T.},{'Fatura Atual (Substituta)',.T.},{'Factura Actual (Substitut',.T.},{'Current Invoice (Repl.)',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B0',.T.},{'NXA_CCARTA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód carta',.T.},{'Cod carta',.T.},{'Lett Code',.T.},{'Cód carta cobrança',.T.},{'Cod carta cobranza',.T.},{'Collection Letter Code',.T.},{'',.T.},{'ExistCpo("NRG", M->NXA_CCARTA,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRG',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"ExistCpo('NRG',M->NXA_CCARTA,1).OR.Vazio()",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B1',.T.},{'NXA_ESCATU',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Escr. Atual',.T.},{'Escr. Actual',.T.},{'Current Firm',.T.},{'Escritorio Atual (subst.)',.T.},{'Oficina Actual (subst)',.T.},{'Current Firm (Repl.)',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B2',.T.},{'NXA_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi Rel',.T.},{'Cod Idi Inf',.T.},{'R Lang Code',.T.},{'Código Idioma Relatório',.T.},{'Codigo Idioma Informe',.T.},{'Letter Language Code',.T.},{'',.T.},{'ExistCpo("NR1", M->NXA_CIDIO,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B3',.T.},{'NXA_CIDIO2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idi Cart',.T.},{'Cod Idi Cart',.T.},{'L Lang Code',.T.},{'Código Idioma Carta',.T.},{'Codigo Idioma Carta',.T.},{'Letter Language Code',.T.},{'',.T.},{'ExistCpo("NR1", M->NXA_CIDIO2,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B4',.T.},{'NXA_CTPFAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo de Fatu',.T.},{'Tipo de Fact',.T.},{'Invoicing Tp',.T.},{'Tipo de Faturamento',.T.},{'Tipo de Facturacion',.T.},{'Invoicing Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Litisconsorcio;2=Multipayer',.T.},{'1=Litisconsorcio;2=Multipayer',.T.},{'1=Joinder;2=Multipayer',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B5',.T.},{'NXA_TPREL',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo Rel Fat',.T.},{'Tipo Inf Fac',.T.},{'Inv Rep Tp',.T.},{'Tp de Relat Para a Fatura',.T.},{'Tp de Informe para Fact',.T.},{'Report Tp for Invoice',.T.},{'',.T.},{'Vazio() .or. (ExistCpo(' + SIMPLES + 'NRJ' + SIMPLES + ',M->NXA_TPREL,1).and.J096VldRel(' + DUPLAS  + 'NXA' + DUPLAS  + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRJCTR',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B6',.T.},{'NXA_CTIPOF',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tipo Fatura',.T.},{'Tipo Factura',.T.},{'Invoice Type',.T.},{'Código do Tipo de Fatura.',.T.},{'Codigo del Tipo de Factur',.T.},{'Code of Invoice Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR9',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JA204BxSe1()',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B7',.T.},{'NXA_SIGLA2',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Emi',.T.},{'Sigla Emi',.T.},{'Issue Accron',.T.},{'Sigla Part. Emi',.T.},{'Sigla Part. Emi',.T.},{'Iss Part. Accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"Posicione('RD0',1,xFilial('RD0')+M->NXA_USUEMI,'RD0_SIGLA')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NXA->NXA_USUEMI,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B8',.T.},{'NXA_USUEMI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usuário Emi',.T.},{'Usuario Emi',.T.},{'Iss. User',.T.},{'Usuário Emissão da Fatura',.T.},{'Usuario Emision de Factur',.T.},{'Invoice issue user',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'B9',.T.},{'NXA_DUSUEM',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Usu Emi',.T.},{'Nomb.Usu.Em',.T.},{'IssueUsrName',.T.},{'Nome Usuário Emissão',.T.},{'Nombre Usuario Emision',.T.},{'Issue User Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NXA->NXA_USUEMI,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,xFilial("RD0")+NXA->NXA_USUEMI,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C0',.T.},{'NXA_SIGLA3',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Altera',.T.},{'Sigla Modif',.T.},{'Amend.  Acro',.T.},{'Sigla Part Alteração',.T.},{'Sigla Part Modificacion',.T.},{'Amend. Acro',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+M->NXA_USRALT,'RD0_SIGLA')",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NXA->NXA_USRALT,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C1',.T.},{'NXA_USRALT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr Alt Venc',.T.},{'Usr Alt Venc',.T.},{'DueDTChUser',.T.},{'Usuário alteraçao vencto',.T.},{'Usuario modif.vencimiento',.T.},{'Due date change user',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C2',.T.},{'NXA_DUSRAL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Alt Ven',.T.},{'NombreAltVen',.T.},{'DueDtChName',.T.},{'Nome alteraçao Vencto',.T.},{'Nombre Alterac. Vento.',.T.},{'Expiration change Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NXA->NXA_USRALT,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("RD0",1,xFilial("RD0")+NXA->NXA_USRALT,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C3',.T.},{'NXA_DTALVE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alt Venct',.T.},{'FchAlt Venci',.T.},{'DueDtChange',.T.},{'Data Alteracao Vencto',.T.},{'Fecha Alt.Vencimiento',.T.},{'Changed Due Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C4',.T.},{'NXA_VLDSCL',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Des Linear',.T.},{'Des Lineal',.T.},{'Linear Disc',.T.},{'Desconto Linear',.T.},{'Descuento Lineal',.T.},{'Linear Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C5',.T.},{'NXA_VLDSCE',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Des Especial',.T.},{'Des Especial',.T.},{'Special Disc',.T.},{'Desconto Especial',.T.},{'Descuento Especial',.T.},{'Payer Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C6',.T.},{'NXA_VLDSCP',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Des Pagador',.T.},{'Des Pagador',.T.},{'Payer Disc',.T.},{'Desconto Pagador',.T.},{'Descuento Pagador',.T.},{'Payer Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C7',.T.},{'NXA_DIDIO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc idioma',.T.},{'Desc idioma',.T.},{'Language Des',.T.},{'Descrição Idioma',.T.},{'Descrip. Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXA->NXA_CIDIO  ,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXA->NXA_CIDIO  ,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C8',.T.},{'NXA_DIDIO2',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang Desc',.T.},{'Descrição Idioma',.T.},{'Descripcion Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXA->NXA_CIDIO2  ,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXA->NXA_CIDIO2  ,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'C9',.T.},{'NXA_DCARTA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc carta',.T.},{'Desc carta',.T.},{'Letter Desc',.T.},{'Descrição tipo carta',.T.},{'Descripcion tipo carta',.T.},{'Letter Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRG' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRG' + DUPLAS  + ')+NXA->NXA_CCARTA  ,' + DUPLAS  + 'NRG_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRG",1,XFILIAL("NRG")+NXA->NXA_CCARTA  ,"NRG_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D0',.T.},{'NXA_DTPREL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tip rel',.T.},{'Desc tip inf',.T.},{'Rep Tp Desc',.T.},{'Descrição tipo relatório',.T.},{'Descripcion tipo informe',.T.},{'Report Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NXA->NXA_TPREL  ,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NRJ",1,XFILIAL("NRJ")+NXA->NXA_TPREL  ,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D1',.T.},{'NXA_DTIPOF',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tp fatu',.T.},{'Desc tp fac.',.T.},{'Inv Tp Desc',.T.},{'Descrição tipo fatura',.T.},{'Descripcion tipo factura',.T.},{'Invoice Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR9' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR9' + DUPLAS  + ')+NXA->NXA_CTIPOF  ,' + DUPLAS  + 'NR9_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR9",1,XFILIAL("NR9")+NXA->NXA_CTIPOF  ,"NR9_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D2',.T.},{'NXA_CFIXO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fixo',.T.},{'Cod Fijo',.T.},{'Fixed Code',.T.},{'Código da parcela de fixo',.T.},{'Codigo de la cuota de fij',.T.},{'Fixed Install.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'.F.',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D3',.T.},{'NXA_SISCOE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Emi SISCO',.T.},{'Fc Emi SISCO',.T.},{'Dt Iss SISCO',.T.},{'Data de emissao SISCOSERV',.T.},{'Fecha de emision SISCOSER',.T.},{'SISCOSERV Issue Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D4',.T.},{'NXA_SISCOC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Can SISCO',.T.},{'Fc CanSISCO',.T.},{'Dt Can SISCO',.T.},{'Data de cancto SISCOSERV',.T.},{'Fecha anulac. SISCOSERV',.T.},{'SISCOSERV canc. Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXA',.T.},{'D5',.T.},{'NXA_SISLOG',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Log SISCO',.T.},{'Log SISCO',.T.},{'Log SISCO',.T.},{'Log de erro SISCOSERV',.T.},{'Log de error SISCOSERV',.T.},{'SISCOSERV Error Log',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'01',.T.},{'NXB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'02',.T.},{'NXB_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Ofic.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'03',.T.},{'NXB_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Código Da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'04',.T.},{'NXB_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'05',.T.},{'NXB_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'06',.T.},{'NXB_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nombre Clte',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXB_DCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXB_DCLIEN')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'07',.T.},{'NXB_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cod',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'08',.T.},{'NXB_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contrat',.T.},{'Nomb.Contrat',.T.},{'Contract Nam',.T.},{'Nome do Contrato',.T.},{'Nombre de Contrato',.T.},{'Contract Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NXB->NXB_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NXB->NXB_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'09',.T.},{'NXB_VLFATH',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Fat Hon',.T.},{'Vl Fact Hon',.T.},{'Fee Inv Vl',.T.},{'Vlr Faturado Honor Caso',.T.},{'Val Fact Honor Caso',.T.},{'Case Fee Invoiced Vl',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'10',.T.},{'NXB_VLTSLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite TS',.T.},{'Vl Limite TS',.T.},{'TS Limit Vl',.T.},{'Vl Limite de Time Sheet',.T.},{'Vl Limite de Time Sheet',.T.},{'Time Sheet Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'11',.T.},{'NXB_VTS',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS',.T.},{'Vlr TS',.T.},{'TS Value',.T.},{'Vlr Time Sheets',.T.},{'Vlr Time Sheets',.T.},{'Time Sheet Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'12',.T.},{'NXB_VLLTLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite LT',.T.},{'Vl Limite AT',.T.},{'TE Limit Vl',.T.},{'Vl Limite de Lanc Tab',.T.},{'Vl Limite de As Tab',.T.},{'Table Entry Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'13',.T.},{'NXB_VTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Tabelado',.T.},{'Vl Control.',.T.},{'Fixed Value',.T.},{'Vlr Tabelado',.T.},{'Vlr Controlado',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'14',.T.},{'NXB_VLFXLM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite FX',.T.},{'Vl Limite FJ',.T.},{'FX Limit Vl',.T.},{'Valor Limite de Fixo',.T.},{'Valor Limite de Fijo',.T.},{'Fixed Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'15',.T.},{'NXB_VTSTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS Tab',.T.},{'Vl TS Cont',.T.},{'Tab TS Val',.T.},{'Valor de TSs com Tabelado',.T.},{'Valor TSs con Controlado',.T.},{'TSs Value with Tabled',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'16',.T.},{'NXB_VLFALM',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Limite FA',.T.},{'Vl Limite FA',.T.},{'AI Limit Vl',.T.},{'Valor Limite de Fat Adic',.T.},{'Valor Limite de Fac Adic',.T.},{'Adi Inv Limit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'17',.T.},{'NXB_VTSVIN',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS Vinc',.T.},{'Vlr TS Vinc',.T.},{'Assoc.TS.Vl.',.T.},{'Valor TS Vinculados',.T.},{'Valor TS Vinculados',.T.},{'Associated TS Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'18',.T.},{'NXB_VLFATD',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Fat Desp',.T.},{'Vl Fact Gast',.T.},{'Exp Inv Vl',.T.},{'Vlr Faturado desp Caso',.T.},{'Vlr Facturado gasto Caso',.T.},{'Case Exp Invoiced Vl',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'19',.T.},{'NXB_SLDANT',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo Ant',.T.},{'Saldo Ant',.T.},{'Previous Bal',.T.},{'Saldo Anterior Usado Fat',.T.},{'Saldo Anterior Usado Fact',.T.},{'Inv Previous Balance Used',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'20',.T.},{'NXB_SLDPRO',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo Prox',.T.},{'Saldo Prox',.T.},{'Next Balance',.T.},{'Saldo Proximas Faturas',.T.},{'Saldo Proximas Facturas',.T.},{'Next Invoice Balance',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'21',.T.},{'NXB_VLHFV',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Hon FV',.T.},{'Vl Hon FV',.T.},{'Fee Vl-Vl Rn',.T.},{'Valor Honorarios - Fx Val',.T.},{'Valor Honorarios - Fx Val',.T.},{'Fee Value - Vl Range',.T.},{'@E 999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'22',.T.},{'NXB_SLDLF',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Saldo LimFat',.T.},{'Saldo LimFac',.T.},{'Inv Lim Bal',.T.},{'Saldo Atual Limite Fatura',.T.},{'Saldo Actual Limite Factu',.T.},{'Invoice Current Limit Bal',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'23',.T.},{'NXB_DVLLIM',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Desc Vl Lim',.T.},{'Desc Vl Lim',.T.},{'Lim Vl Disc',.T.},{'Desconto Valor Limite',.T.},{'Descuento Valor Limite',.T.},{'Limit Value Discount',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'24',.T.},{'NXB_DRATF',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Desc Rat Fat',.T.},{'Desc Pror Fa',.T.},{'Inv Appor Tp',.T.},{'Desc Rateado Da Fatura',.T.},{'Desc Prorrateado Factura',.T.},{'Invoice Apportionment Des',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'25',.T.},{'NXB_CTPHON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo Hon',.T.},{'Cod Tipo Hon',.T.},{'Fee Tp. Cd',.T.},{'Cód Tipo Honorários',.T.},{'Cod Tipo Honorarios',.T.},{'Fee Type Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'26',.T.},{'NXB_ARATF',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Acre Rat Fat',.T.},{'Aum.Pror.Fac',.T.},{'InvProratAdd',.T.},{'Acréscimo Rat da Fatura',.T.},{'Aum. Prorrat. Factura',.T.},{'Invoice Proration Additio',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'27',.T.},{'NXB_DRATL',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Linear',.T.},{'Des Lineal',.T.},{'Linear Disc',.T.},{'Desconto Linear',.T.},{'Descuento Lineal',.T.},{'Linear Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'28',.T.},{'NXB_DRATE',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Especial',.T.},{'Des Especial',.T.},{'Special Disc',.T.},{'Desconto Especial',.T.},{'Descuento Especial',.T.},{'Special Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'29',.T.},{'NXB_DRATP',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Pagador',.T.},{'Des Pagador',.T.},{'Payer Disc',.T.},{'Desconto pagador',.T.},{'Descuento pagador',.T.},{'Payer Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'30',.T.},{'NXB_VFIXO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fix Value',.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'31',.T.},{'NXB_VEXFX',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Fixo',.T.},{'Vl Exc Fijo',.T.},{'Fixed Exc.Vl',.T.},{'Valor Excedente Fixo',.T.},{'Valor Excedente Fijo',.T.},{'Fixed Exceeding Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXB',.T.},{'32',.T.},{'NXB_VEXHR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vl Exc Hora',.T.},{'Vl Exc Hora',.T.},{'Time Exc.Vl.',.T.},{'Valor Excedente Hora',.T.},{'Valor Excedente Hora',.T.},{'Time Exceeding Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'01',.T.},{'NXC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'02',.T.},{'NXC_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Ofic.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'03',.T.},{'NXC_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fatura',.T.},{'Cod Factura',.T.},{'Incoice Code',.T.},{'Código da Fatura',.T.},{'Codigo de Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'04',.T.},{'NXC_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'05',.T.},{'NXC_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'06',.T.},{'NXC_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXC_DCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXC_DCLIEN')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'07',.T.},{'NXC_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'08',.T.},{'NXC_DCONTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contrat',.T.},{'Nomb Contrat',.T.},{'Contract Nam',.T.},{'Nome do Contrato',.T.},{'Nombre del Contrato',.T.},{'Contract Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NT0' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NT0' + DUPLAS  + ')+NXC->NXC_CCONTR,' + DUPLAS  + 'NT0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NT0",1,XFILIAL("NT0")+NXC->NXC_CCONTR,"NT0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'09',.T.},{'NXC_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Caso',.T.},{'Cod. Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'10',.T.},{'NXC_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descr Caso',.T.},{'Desc Caso',.T.},{'Case Desc.',.T.},{'Descricao do Caso',.T.},{'Descripcion del Caso',.T.},{'Case Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXC_DCASO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXC_DCASO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'11',.T.},{'NXC_VLTS',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl TS',.T.},{'Vl TS',.T.},{'TS Value',.T.},{'Valor de Time Sheets',.T.},{'Valor de Time Sheets',.T.},{'Time Sheet Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'12',.T.},{'NXC_VLDESP',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Despesas',.T.},{'Val Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gastos',.T.},{'Expense Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'13',.T.},{'NXC_VFIXO',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fixed Value',.T.},{'Valor Fixo',.T.},{'Valor Fijo',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'14',.T.},{'NXC_VLTAB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Tab',.T.},{'Vl Contr',.T.},{'Fixed Value',.T.},{'Valor de Tabelado',.T.},{'Valor de Controlado',.T.},{'Fixed Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'15',.T.},{'NXC_DRATF',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Desc Rat Fat',.T.},{'Dec Pror Fac',.T.},{'App Inv Disc',.T.},{'Desc Rateado Da Fatura',.T.},{'Desc Prorrateado Factura',.T.},{'Apportioned Invoice Disc',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'16',.T.},{'NXC_REDAC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Redação Caso',.T.},{'Redacc. Caso',.T.},{'Case Wording',.T.},{'Redação do Caso P/ Fatura',.T.},{'Redacc de Caso p/Factura',.T.},{'Case Wording f/ Invoice',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'17',.T.},{'NXC_VTSVIN',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr TS Vinc',.T.},{'Vlr TS Vinc',.T.},{'Assoc.TS.Vl.',.T.},{'Valor TS Vinculados',.T.},{'Valor TS Vinculados',.T.},{'Associated TS Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'18',.T.},{'NXC_VLEXIT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl Êxito',.T.},{'Vl Exito',.T.},{'Vl Success',.T.},{'Valor de Êxito',.T.},{'Valor de Exito',.T.},{'Success Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'19',.T.},{'NXC_VLHFV',.T.},{'N',.T.},{15,.T.},{2,.T.},{'Vl Faixa Fat',.T.},{'Vl Rango Fac',.T.},{'Vl Range Inv',.T.},{'Valor Faixa Fat',.T.},{'Valor Rango Fact',.T.},{'Inv Range Value',.T.},{'@E 999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'20',.T.},{'NXC_VLTSTB',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor TS Tab',.T.},{'Valor TS Tab',.T.},{'Tb TS Value',.T.},{'Valor Time Sheet Com Tab',.T.},{'Valor Time Sheet Com Tab',.T.},{'Time Sheet Value with Tb',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'21',.T.},{'NXC_VLHFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl H Fat',.T.},{'Vl.H.Fact.',.T.},{'Inv.Hon.Valu',.T.},{'Valor Honorários Faturado',.T.},{'Valor Honorarios Facturad',.T.},{'Invoiced Fees Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'22',.T.},{'NXC_VLDFAT',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vl D Fat',.T.},{'Vl.Gas.Fact.',.T.},{'Inv.Exp.Valu',.T.},{'Valor Despesas Faturado',.T.},{'Valor facturado de gastos',.T.},{'Invoiced Expenses Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'23',.T.},{'NXC_ARATF',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Acre Rat Fat',.T.},{'Aum.Prorr.Fa',.T.},{'InvProrAddtn',.T.},{'Acréscimo Rat da Fatura',.T.},{'Aum. Prorrat. Factura',.T.},{'Invoice Proration Additio',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'24',.T.},{'NXC_DRATL',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Linear',.T.},{'Des Lineal',.T.},{'Linear Disc',.T.},{'Desconto Linear',.T.},{'Descuento Lineal',.T.},{'Linear Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'25',.T.},{'NXC_DRATE',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Especial',.T.},{'Des Especial',.T.},{'Special Disc',.T.},{'Desconto Especial',.T.},{'Descuento Especial',.T.},{'Special Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'26',.T.},{'NXC_DRATP',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Des Pagador',.T.},{'Des Pagador',.T.},{'Pay  Des',.T.},{'Desconto Pagador',.T.},{'Descuento Pagador',.T.},{'Payer Discount',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXC',.T.},{'27',.T.},{'NXC_PDESCH',.T.},{'N',.T.},{12,.T.},{8,.T.},{'% Desc lin',.T.},{'% Desc lin',.T.},{'Linear Disc%',.T.},{'% Desconto linear',.T.},{'% Descuento lineal',.T.},{'Linear Discount %',.T.},{'@E 999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'01',.T.},{'NXD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'02',.T.},{'NXD_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Fatura',.T.},{'Cod Factura',.T.},{'Invoice Code',.T.},{'Codigo Da Fatura',.T.},{'Codigo de Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'03',.T.},{'NXD_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Escrit.',.T.},{'Cod Oficina',.T.},{'Firm Code',.T.},{'Codigo do Escritorio',.T.},{'Codigo de Oficina',.T.},{'Firm Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'04',.T.},{'NXD_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Contrato',.T.},{'Cod Contrato',.T.},{'Contr.Code',.T.},{'Código do Contrato',.T.},{'Codigo de Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'05',.T.},{'NXD_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Codigo do Cliente',.T.},{'Codigo del Cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'06',.T.},{'NXD_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Codigo Da Loja',.T.},{'Codigo de la tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'07',.T.},{'NXD_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nome del Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXD_DCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXD_DCLIEN')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'08',.T.},{'NXD_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Caso',.T.},{'Cod. Caso',.T.},{'Case Code',.T.},{'Codigo do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'09',.T.},{'NXD_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descr Caso',.T.},{'Descr Caso',.T.},{'Case Desc.',.T.},{'Descricao do Caso',.T.},{'Descripcion del Caso',.T.},{'Case Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXD_DCASO'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXD_DCASO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'10',.T.},{'NXD_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'PartcptrAcrn',.T.},{'Sigla do Participante',.T.},{'Sigla del Participante',.T.},{'Acronym of Participator',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NXD_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NXD_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NXD->NXD_CPART,'RD0_SIGLA'),'')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NXD->NXD_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'11',.T.},{'NXD_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Partici',.T.},{'Cod. Partici',.T.},{'Partic. Code',.T.},{'Codigo do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'12',.T.},{'NXD_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nom Particip',.T.},{'Nom Particip',.T.},{'Partic. Name',.T.},{'Nome do Participante',.T.},{'Nombre del Participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'RD0' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'RD0' + DUPLAS  + ')+NXD->NXD_CPART,' + DUPLAS  + 'RD0_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1,xFilial("RD0")+NXD->NXD_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'13',.T.},{'NXD_CCATEG',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Categ Code',.T.},{'Código da categoria',.T.},{'Codigo de la categoria',.T.},{'Category Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'14',.T.},{'NXD_DCATEG',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Categ',.T.},{'Desc Categ',.T.},{'Categ Desc',.T.},{'Descrição da categoria',.T.},{'Descrip.de la categoria',.T.},{'Category description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXD_DCATEG'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXD_DCATEG')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'15',.T.},{'NXD_CSEQ',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Sequen',.T.},{'Cod Secuen',.T.},{'Seq. Code',.T.},{'Codigo Seq Por Partic',.T.},{'Codigo Sec Por Partic',.T.},{'Seq Code per Partic',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'16',.T.},{'NXD_UTCLI',.T.},{'N',.T.},{14,.T.},{4,.T.},{'UT Part Cli',.T.},{'UT Part Cli',.T.},{'Cli Part UT',.T.},{'Ut Particip Direta Client',.T.},{'Ut Particip Directa Clien',.T.},{'Client Direct Particip UT',.T.},{'@E 999,999,999.9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'17',.T.},{'NXD_HRCLI',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Hr Min Part',.T.},{'Hr Min Part',.T.},{'Part Hr-Min',.T.},{'Hora Minuto Part Direta',.T.},{'Hora Minuto Part Directa',.T.},{'Direct Part Hour-Minute',.T.},{'9999:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'18',.T.},{'NXD_HFCLI',.T.},{'N',.T.},{14,.T.},{4,.T.},{'Hr Frac Part',.T.},{'Hr Frac Part',.T.},{'Part Frac Ti',.T.},{'Hora Frac Part Direta',.T.},{'Hora Frac Part Directa',.T.},{'Direct Part Frac Time',.T.},{'@E 999,999,999.9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'19',.T.},{'NXD_HRLANC',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Hr Min Lanc',.T.},{'Hr Min Reg',.T.},{'Ent Hr-Min',.T.},{'Hora Minuto Lancada',.T.},{'Hora Minuto Registrada',.T.},{'Entered Hour-Minute',.T.},{'9999:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'20',.T.},{'NXD_HFLANC',.T.},{'N',.T.},{14,.T.},{4,.T.},{'Hr Frac Lanc',.T.},{'Hr Frac Reg',.T.},{'Ent Frac Tim',.T.},{'Hora Frac Sem Part',.T.},{'Hora Frac Sin Part',.T.},{'Frac Time without Part',.T.},{'@E 999,999,999.9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'21',.T.},{'NXD_UTLANC',.T.},{'N',.T.},{16,.T.},{6,.T.},{'UT Part Lanc',.T.},{'UT Part Reg',.T.},{'Ent Part UT',.T.},{'Ut Lancada Sem Part',.T.},{'Ut Registrada Sin Part',.T.},{'Entered UT without Part',.T.},{'@E 999,999,999.999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'22',.T.},{'NXD_UTREV',.T.},{'N',.T.},{16,.T.},{6,.T.},{'UT Part Rev',.T.},{'UT Part Rev',.T.},{'Rev Part UT',.T.},{'Ut Revisada Sem Part',.T.},{'Ut Revisada Sin Part',.T.},{'Reviewed UT without Part',.T.},{'@E 999,999,999.999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'23',.T.},{'NXD_HRREV',.T.},{'C',.T.},{7,.T.},{0,.T.},{'Hr Min Rev',.T.},{'Hr Min Rev',.T.},{'Rev Hr-Min',.T.},{'Hora Minuto Rev Sem Part',.T.},{'Hora Minuto Rev Sin Part',.T.},{'Rev Hour-Minute w/o Part',.T.},{'9999:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'24',.T.},{'NXD_HFREV',.T.},{'N',.T.},{14,.T.},{4,.T.},{'Hr Frac Rev',.T.},{'Hr Frac Rev',.T.},{'Rev Frac Tim',.T.},{'Hora Frac Rev Sem Part',.T.},{'Hora Frac Rev Sin Part',.T.},{'Rev Frac Time w/o Part',.T.},{'@E 999,999,999.9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'25',.T.},{'NXD_CMOEDT',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Moeda',.T.},{'Cod. Moneda',.T.},{'Currency Cd',.T.},{'Codigo Moeda Da Tab Honor',.T.},{'Codigo Moneda Tab Honor',.T.},{'Fee Table Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'26',.T.},{'NXD_VLHORA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'Valor Hora',.T.},{'Valor Hora',.T.},{'Hour Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'27',.T.},{'NXD_VLADVG',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Vl Particip',.T.},{'Val Particip',.T.},{'Particip. Vl',.T.},{'Valor do Participante',.T.},{'Valor del Participante',.T.},{'Participant Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'28',.T.},{'NXD_CODTAB',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Lanc Tab',.T.},{'Cod As. Cont',.T.},{'Fix. Ent. Cd',.T.},{'Codigo Lancto Tabelado',.T.},{'Codigo Asiento Contr',.T.},{'Fixed Entry Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'29',.T.},{'NXD_CMOEDF',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Moeda',.T.},{'Cod Moneda',.T.},{'Currency Cd',.T.},{'Codigo Da Moeda Da Fatura',.T.},{'Codigo Moneda Factura',.T.},{'Invoice Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'30',.T.},{'NXD_VLCORR',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Valor Corr',.T.},{'Valor Corr',.T.},{'Adjust. Vl',.T.},{'Valor Corrigido',.T.},{'Valor corregido',.T.},{'Adjusted Value',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'31',.T.},{'NXD_DESCTO',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Desconto',.T.},{'Descuento',.T.},{'Discount',.T.},{'Desconto',.T.},{'Descuento',.T.},{'Discount',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXD',.T.},{'32',.T.},{'NXD_ACRESC',.T.},{'N',.T.},{16,.T.},{8,.T.},{'Acrescimo',.T.},{'Aumento',.T.},{'Addition',.T.},{'Acrescimo rateado',.T.},{'Aumento prorrateado',.T.},{'Prorated addition',.T.},{'@E 9,999,999.99999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'01',.T.},{'NXE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'02',.T.},{'NXE_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Código Da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'03',.T.},{'NXE_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Escrit F',.T.},{'Cod Ofic. F.',.T.},{'Inv Off Cd',.T.},{'Código do Escritório Fat',.T.},{'Codigo de la Oficina Fact',.T.},{'Inv Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'04',.T.},{'NXE_FILIAD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Escrit D',.T.},{'Cod Ofic. G',.T.},{'Disp Off. Cd',.T.},{'Código do Escritório Desp',.T.},{'Codigo de la Oficina Gast',.T.},{'Disp Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'05',.T.},{'NXE_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Cliente',.T.},{'Cod. Cliente',.T.},{'Customer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'06',.T.},{'NXE_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código Da Loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'07',.T.},{'NXE_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Client Name',.T.},{'Nome do Cliente',.T.},{'Nombre de Cliente',.T.},{'Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,JA204DESCS('NXE_DCLIEN'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IF(!INCLUI,JA204DESCS('NXE_DCASO'),'')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'08',.T.},{'NXE_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Caso',.T.},{'Cod. Caso',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo del Caso',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'09',.T.},{'NXE_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descr Caso',.T.},{'Descr Caso',.T.},{'Case Desc.',.T.},{'Descrição do Caso',.T.},{'Descripcion de Caso',.T.},{'Case Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"JA204DESCS('NXE_DCLIEN')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"JA204DESCS('NXE_DCASO')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'10',.T.},{'NXE_CTPDSP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo Desp',.T.},{'Tipo Gasto',.T.},{'Expense Type',.T.},{'Tipo de despesa',.T.},{'Tipo de gasto',.T.},{'Expense Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'11',.T.},{'NXE_CMOEDE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda Escr',.T.},{'Moneda Ofic',.T.},{'Firm Curren.',.T.},{'Moeda Escrit despesa',.T.},{'Moneda Oficina gasto',.T.},{'Expense Firm Currency',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXE',.T.},{'12',.T.},{'NXE_VLDESP',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'Expense Vl',.T.},{'Valor de despesas',.T.},{'Valor de gastos',.T.},{'Expense Value',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'01',.T.},{'NXF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'02',.T.},{'NXF_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código Seq',.T.},{'Codigo Sec',.T.},{'Seq Code',.T.},{'Código Seq',.T.},{'Codigo Sec',.T.},{'Seq Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXF","NXF_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'03',.T.},{'NXF_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'04',.T.},{'NXF_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit',.T.},{'Cod. Escrit',.T.},{'Office Code',.T.},{'Cód. Escrit.',.T.},{'Cod. Escrit.',.T.},{'Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'05',.T.},{'NXF_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moeda',.T.},{'Cod. Moneda',.T.},{'Currency Cod',.T.},{'Código da Moeda',.T.},{'Codigo de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'06',.T.},{'NXF_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NXF->NXF_CMOEDA,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CTO",1,xFilial("CTO")+NXF->NXF_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXF',.T.},{'07',.T.},{'NXF_COTAC1',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'Cotacao 1',.T.},{'Cotizacion 1',.T.},{'Quotation 1',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'01',.T.},{'NXG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'02',.T.},{'NXG_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{"ExistChav('NXG',M->NXG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NXG","NXG_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'03',.T.},{'NXG_CPREFT',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Pre-fatura',.T.},{'Pre-factura',.T.},{'Pro Forma In',.T.},{'Codigo Pre-fatura',.T.},{'Codigo Pre-factura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'071',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'04',.T.},{'NXG_FILA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Fila',.T.},{'Cod Fila',.T.},{'Queue Code',.T.},{'Código fila de impressão',.T.},{'Codigo Fila de Impresion',.T.},{'Print Queue Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'05',.T.},{'NXG_CLIPG',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Cli Paga',.T.},{'Cod Cli Paga',.T.},{'Pay Cli Cd',.T.},{'Cod Cliente Pagador',.T.},{'Cod Cliente Pagador',.T.},{'Payer Client Code',.T.},{'@!',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'06',.T.},{'NXG_LOJAPG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja Pag',.T.},{'Cod Tienda P',.T.},{'Payer St. Cd',.T.},{'Cód Loja Pagadora',.T.},{'Cod Tienda Pagadora',.T.},{'Payer Store Code',.T.},{'@!',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'07',.T.},{'NXG_DCLIPG',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cli Pag',.T.},{'Nome Cli Pag',.T.},{'Pay Cli Name',.T.},{'Nome Cliente Pagador',.T.},{'Nombre Cliente Pagador',.T.},{'Payer Client Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NXG->NXG_CLIPG+NXG->NXG_LOJAPG,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NXG->NXG_CLIPG+NXG->NXG_LOJAPG,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'08',.T.},{'NXG_PERCEN',.T.},{'N',.T.},{6,.T.},{2,.T.},{'% Divisao',.T.},{'% Division',.T.},{'Division %',.T.},{'% de Divisao',.T.},{'% de División',.T.},{'Division Percentage',.T.},{'@E 999.99',.T.},{'FwFldGet("NXG_PERCEN") <= 100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'09',.T.},{'NXG_DESPAD',.T.},{'N',.T.},{16,.T.},{8,.T.},{'% Desc Padr',.T.},{'% Desc.Estan',.T.},{'Std.Disc.%',.T.},{'% Desconto Padrão',.T.},{'% Descuento estandar',.T.},{'Std. Discount %',.T.},{'@E 9,999,999.99999999',.T.},{'FwFldGet("NXG_DESPAD")>=0.And.FwFldGet("NXG_DESPAD")<=100',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'0',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'10',.T.},{'NXG_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Contato',.T.},{'Cod. Contact',.T.},{'Contact Code',.T.},{'Código do Contato',.T.},{'Codigo del Contacto',.T.},{'Contact Code',.T.},{'',.T.},{'Vazio().or.J202VALCON()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NXG',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'11',.T.},{'NXG_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nombre Conta',.T.},{'Contact Name',.T.},{'Nome do Contato',.T.},{'Nombre del Contacto',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NXG->NXG_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SU5",1,XFILIAL("SU5")+NXG->NXG_CCONT,"U5_CONTAT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'12',.T.},{'NXG_FPAGTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma pgto',.T.},{'Forma Pago',.T.},{'Paym.Mode',.T.},{'Forma de Pagamento',.T.},{'Forma de Pago',.T.},{'Payment Mode',.T.},{'',.T.},{'Vazio().or.Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito;2=Boleto',.T.},{'1=Deposito;2=Boleta',.T.},{'1=Deposit;2=Slip Paym.',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'13',.T.},{'NXG_CCDPGT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cond. Pagto',.T.},{'Cond.Pago',.T.},{'Paym.Cond.',.T.},{'Condicao de Pagamento',.T.},{'Condición de Pago',.T.},{'Payment Condition',.T.},{'',.T.},{'Vazio().Or.(ExistCpo(' + SIMPLES + 'SE4' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXG_CCDPGT' + DUPLAS  + '),1).and.JA203VENC())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'14',.T.},{'NXG_DCDPGT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Desc Cd Pgto',.T.},{'Desc Cd Pago',.T.},{'Paym.C.D',.T.},{'Desc Condicao Pagamento',.T.},{'Desc.Condición Pago',.T.},{'Payment Cond.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SE4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SE4' + DUPLAS  + ')+NXG->NXG_CCDPGT,' + DUPLAS  + 'E4_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SE4",1,XFILIAL("SE4")+NXG->NXG_CCDPGT,"E4_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'15',.T.},{'NXG_DTVENC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Vencto',.T.},{'Fch Vencim',.T.},{'Due Date',.T.},{'Data de Vencimento',.T.},{'Fecha de vencimiento',.T.},{'Due Date',.T.},{'',.T.},{'J203VLDT()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J203WVENC()',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'16',.T.},{'NXG_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Banco',.T.},{'Cod. Banco',.T.},{'Bank Code',.T.},{'Codigo do Banco',.T.},{'Código del Banco',.T.},{'Bank Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6JUR',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'17',.T.},{'NXG_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Agência',.T.},{'Cod. Agencia',.T.},{'Branch Cd',.T.},{'Código da Agência',.T.},{'Codigo de la Agencia',.T.},{'Branch Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'18',.T.},{'NXG_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Conta',.T.},{'Cod.Cuenta',.T.},{'Acct.Code',.T.},{'Codigo da Conta',.T.},{'Código de la Cuenta',.T.},{'Account Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'19',.T.},{'NXG_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome do Banco',.T.},{'Nombre del Banco',.T.},{'Bank Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NXG->NXG_CBANCO+NXG->NXG_CAGENC+NXG->NXG_CCONTA,' + DUPLAS  + 'A6_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NXG->NXG_CBANCO,NXG->NXG_CAGENC,NXG->NXG_CCONTA,"A6_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'20',.T.},{'NXG_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agencia',.T.},{'Nombre Agenc',.T.},{'Branch Name',.T.},{'Nome da Agencia',.T.},{'Nombre de la Agencia',.T.},{'Bank Branch Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NXG->NXG_CBANCO+NXG->NXG_CAGENC+NXG->NXG_CCONTA,' + DUPLAS  + 'A6_NOMEAGE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NXG->NXG_CBANCO,NXG->NXG_CAGENC,NXG->NXG_CCONTA,"A6_NOMEAGE")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'21',.T.},{'NXG_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Moeda',.T.},{'Cod.Moneda',.T.},{'Curr.Code',.T.},{'Codigo da Moeda',.T.},{'Código de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'Vazio().or.(ExistCpo(' + SIMPLES + 'CTO' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXG_CMOE' + DUPLAS  + '),1).and.JA203COT())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'22',.T.},{'NXG_DMOE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc. Moeda',.T.},{'Desc.Moneda',.T.},{'Curr.Sym.',.T.},{'Simbolo da Moeda',.T.},{'Símbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NXG->NXG_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'23',.T.},{'NXG_CRELAT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod. Relat',.T.},{'Cod.Informe',.T.},{'Rep.Code',.T.},{'Codigo do Relatorio',.T.},{'Código del Informe',.T.},{'Report Code',.T.},{'',.T.},{'Vazio() .or. (ExistCpo(' + SIMPLES + 'NRJ' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXG_CRELAT' + DUPLAS  + '),1).and.J096VldRel(' + DUPLAS  + 'NXG' + DUPLAS  + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRJCTR',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'24',.T.},{'NXG_DRELAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc. Relat',.T.},{'Desc.Informe',.T.},{'Rep.Desc.',.T.},{'Descricao do Relatorio',.T.},{'Descripción del Informe',.T.},{'Report Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NXG->NXG_CRELAT,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRJ",1,xFilial("NRJ")+NXG->NXG_CRELAT,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'25',.T.},{'NXG_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Idio Rel',.T.},{'Cod Idio Rel',.T.},{'RelLangCode',.T.},{'Codigo do Idioma do Relat',.T.},{'Código Idioma del Informe',.T.},{'Relat. Language Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NR1' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXG_CIDIO' + DUPLAS  + '),1).OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'26',.T.},{'NXG_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio Rel',.T.},{'Des Idio Rel',.T.},{'RelLangDescr',.T.},{'Descricao do Idioma Relat',.T.},{'Descripción Idioma Inform',.T.},{'Relat. Language Descript.',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXG->NXG_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXG->NXG_CIDIO,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'27',.T.},{'NXG_CCARTA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód carta',.T.},{'Cod carta',.T.},{'Letter code',.T.},{'Cód carta cobrança',.T.},{'Cod carta cobranza',.T.},{'Collection letter code',.T.},{'',.T.},{"ExistCpo('NRG',M->NXG_CCARTA,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRG',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'28',.T.},{'NXG_DCARTA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc carta',.T.},{'Desc carta',.T.},{'Letter desc',.T.},{'Desc carta cobrança',.T.},{'Desc carta cobranza',.T.},{'Collection letter desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRG' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRG' + DUPLAS  + ')+NXG->NXG_CCARTA,' + DUPLAS  + 'NRG_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRG",1,xFilial("NRG")+NXG->NXG_CCARTA,"NRG_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'29',.T.},{'NXG_CIDIO2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Idio Car',.T.},{'Cod Idio Car',.T.},{'LettLangCode',.T.},{'Codigo do Idioma Carta',.T.},{'Código Idioma Carta',.T.},{'Letter Language Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NR1' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXG_CIDIO2' + DUPLAS  + '),1).OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'30',.T.},{'NXG_DIDIO2',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio Car',.T.},{'Des Idio Car',.T.},{'DescLettLang',.T.},{'Descricao do Idioma Carta',.T.},{'Descripción Idioma Carta',.T.},{'Descript.Letter Language',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXG->NXG_CIDIO2,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXG->NXG_CIDIO2,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'31',.T.},{'NXG_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Contrato',.T.},{'Contrato',.T.},{'Contract',.T.},{'Código do Contrato',.T.},{'Codigo del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'32',.T.},{'NXG_CFIXO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Par Fixo',.T.},{'Cod Cuota Fi',.T.},{'Fixed Inst C',.T.},{'Código Parcela Fixo',.T.},{'Codigo Cuota Fija',.T.},{'Fixed Installment Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'33',.T.},{'NXG_CFATAD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Fat Adic',.T.},{'Cod Fact Ad.',.T.},{'Add Inv Cd',.T.},{'Código Fatura Adicional',.T.},{'Codigo Factura Adicional',.T.},{'Additional Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'34',.T.},{'NXG_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Código da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'35',.T.},{'NXG_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Oficina',.T.},{'Office Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXG',.T.},{'36',.T.},{'NXG_CWO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód WO',.T.},{'Cod WO',.T.},{'WO Code',.T.},{'Código do WO',.T.},{'Codigo del WO',.T.},{'WO Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'01',.T.},{'NXH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'02',.T.},{'NXH_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do protocolo',.T.},{'Codigo del protocolo',.T.},{'Protocol Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXH","NXH_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'03',.T.},{'NXH_CTIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Codigo Tipo',.T.},{'Codigo Tipo',.T.},{'Tp.Code',.T.},{'Codigo Tipo de Protocolo',.T.},{'Codigo Tipo de Protocolo',.T.},{'Protc.Tp.Code',.T.},{'',.T.},{"vazio().or.ExistCpo('NSO',M->NXH_CTIPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NSO',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'04',.T.},{'NXH_DTIPO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tipo',.T.},{'Desc Tipo',.T.},{'Tp.Desc.',.T.},{'Desc do tipo de protocolo',.T.},{'Desc del tipo de protocol',.T.},{'Protc.Tp.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NSO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NSO' + DUPLAS  + ')+NXH->NXH_CTIPO,' + DUPLAS  + 'NSO_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NSO",1,xFilial("NSO")+NXH->NXH_CTIPO,"NSO_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'05',.T.},{'NXH_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Escrit',.T.},{'Cod.Oficina',.T.},{'Offc.Code',.T.},{'Codigo escritorio',.T.},{'Codigo oficina',.T.},{'Office Code',.T.},{'',.T.},{"ExistCpo('NXA',FWFLDGET('NXH_CESCR'),1).OR.VAZIO()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXANXI',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'06',.T.},{'NXH_FAT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod Fatura',.T.},{'Cod Factura',.T.},{'Inv.Code',.T.},{'Codigo Fatura',.T.},{'Codigo Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'VAZIO().OR.JA074SUGES()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'07',.T.},{'NXH_RZSOC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Razao Social',.T.},{'Razon Soci',.T.},{'Comp.Name',.T.},{'Razao Social',.T.},{'Razon Social',.T.},{'Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'08',.T.},{'NXH_LOGRAD',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Address',.T.},{'Logradouro do cliente',.T.},{'Direccion del cliente',.T.},{'Customer Address',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'09',.T.},{'NXH_BAIRRO',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro do cliente',.T.},{'Barrio del cliente',.T.},{'Customer District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'10',.T.},{'NXH_UF',.T.},{'C',.T.},{2,.T.},{0,.T.},{'UF',.T.},{'Est/Prv/Reg',.T.},{'ST',.T.},{'UF do cliente',.T.},{'Est/Prov/Reg del cliente',.T.},{'Customer  ST',.T.},{'',.T.},{'Vazio().Or.ExistCpo("SX5","12"+M->NXH_UF)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'11',.T.},{'NXH_CODCID',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Cidade',.T.},{'Cod. Ciudad',.T.},{'City Code',.T.},{'Código da Cidade',.T.},{'Codigo de Ciudad',.T.},{'City Code',.T.},{'',.T.},{'Vazio().Or.ExistCpo("CC2",M->NXH_UF+M->NXH_CODCID)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NXH',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'12',.T.},{'NXH_CID',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'Cidade do cliente',.T.},{'Ciudad del cliente',.T.},{'Customer City',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'13',.T.},{'NXH_CPAIS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. País',.T.},{'Cod. Pais',.T.},{'Country Code',.T.},{'Código do País',.T.},{'Codigo de Pais',.T.},{'Country Code',.T.},{'',.T.},{'Vazio().Or.ExistCpo("SYA",M->NXH_CPAIS)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SYANXH',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'14',.T.},{'NXH_PAIS',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Pais',.T.},{'Pais',.T.},{'Country',.T.},{'Pais do cliente',.T.},{'Pais del cliente',.T.},{'Customer Country',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'15',.T.},{'NXH_CEP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'CEP',.T.},{'Cod Postal',.T.},{'ZIP CODE',.T.},{'CEP do cliente',.T.},{'Cod. Postal del cliente',.T.},{'Customer ZIP CODE',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'16',.T.},{'NXH_CONTAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Contato',.T.},{'Contacto',.T.},{'Contact',.T.},{'Contato do cliente',.T.},{'Contacto del cliente',.T.},{'Customer Contact',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXH',.T.},{'17',.T.},{'NXH_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observacione',.T.},{'Notes',.T.},{'Observações',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXI',.T.},{'01',.T.},{'NXI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXI',.T.},{'02',.T.},{'NXI_CPROT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Protocol',.T.},{'Cod Protocol',.T.},{'Protocol Cd.',.T.},{'Código do Protocolo',.T.},{'Codigo del Protocolo',.T.},{'Protocol Code',.T.},{'',.T.},{"ExistCpo('NXH',M->NXI_CPROT,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXI',.T.},{'03',.T.},{'NXI_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Escrit.',.T.},{'Cod. Escrit.',.T.},{'Firm Code',.T.},{'Código do Escritório',.T.},{'Codigo de la Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NXA',FWFLDGET('NXI_CESCR'),1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXANXI',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXI',.T.},{'04',.T.},{'NXI_CFAT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Fatura',.T.},{'Cod Fatura',.T.},{'Invoice Code',.T.},{'Código da fatura',.T.},{'Codigo de la factura',.T.},{'Invoice Code',.T.},{'',.T.},{"ExistCpo('NXA',FWFLDGET('NXI_CESCR')+FWFLDGET('NXI_CFAT'),1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'01',.T.},{'NXJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'02',.T.},{'NXJ_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código Via',.T.},{'Codigo copia',.T.},{'Copy Code',.T.},{'Código da Via',.T.},{'Codigo de la copia',.T.},{'Copy Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'03',.T.},{'NXJ_CPROT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód Protocol',.T.},{'Cod Protocol',.T.},{'ProtocolCode',.T.},{'Código do protocolo',.T.},{'Codigo do protocolo',.T.},{'Protocol Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'04',.T.},{'NXJ_DTENV',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Envio',.T.},{'Fecha Envio',.T.},{'Send.Date',.T.},{'Data de envio',.T.},{'Fecha de envio',.T.},{'Date of Sending',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Date()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'05',.T.},{'NXJ_DTREC',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Receb.',.T.},{'Fecha Receb.',.T.},{'Rec.Date',.T.},{'Data de recebimento',.T.},{'Fecha de recebimiento',.T.},{'Receiving Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'06',.T.},{'NXJ_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXJ',.T.},{'07',.T.},{'NXJ_QUEMRE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Quem recebeu',.T.},{'Quien recibi',.T.},{'Who received',.T.},{'Quem recebeu',.T.},{'Quien recibio',.T.},{'Who received',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXK',.T.},{'01',.T.},{'NXK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Bramch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXK',.T.},{'02',.T.},{'NXK_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Desc Parcela',.T.},{'Codigo da Desc Cuota',.T.},{'Installment Desc Code',.T.},{'',.T.},{"ExistChav('NXK',M->NXK_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXK","NXK_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXK',.T.},{'03',.T.},{'NXK_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Parcela',.T.},{'Descripcion de la Cuota',.T.},{'Installment Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXK',.T.},{'04',.T.},{'NXK_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'Activo',.T.},{'Active',.T.},{'Ativo?',.T.},{'Activo',.T.},{'Active',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'01',.T.},{'NXL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'02',.T.},{'NXL_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Desc Parcela p/Idioma',.T.},{'Cod Desc Cuota p/Idioma',.T.},{'Inst f/ Language Desc Cod',.T.},{'',.T.},{"ExistChav('NXL',M->NXL_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXL","NXL_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'03',.T.},{'NXL_CDEPAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Des Parc',.T.},{'Cod Des Cuot',.T.},{'I.Des.Code',.T.},{'Codigo Descricao Parcela',.T.},{'Codigo Descripcion Cuota',.T.},{'Inst.Desc.Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NXK' + SIMPLES + ',M->NXL_CDEPAR,1).AND.JA029VLATI(' + DUPLAS  + 'NXK' + DUPLAS  + ',' + DUPLAS  + 'NXK_ATIVO' + DUPLAS  + ',M->NR5_CDEPAR)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXK',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'04',.T.},{'NXL_DESPAR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Parcela',.T.},{'Desc. Cuota',.T.},{'Inst.Desc.',.T.},{'Descrição Parcela',.T.},{'Descripcion Cuota',.T.},{'Installment Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NXK' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NXK' + DUPLAS  + ')+NXL->NXL_CDEPAR,' + DUPLAS  + 'NXL_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NXK",1,XFILIAL("NXK")+NXL->NXL_CDEPAR,"NXL_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'05',.T.},{'NXL_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idioma',.T.},{'Cod Idioma',.T.},{'Lang Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NXL_CIDIOM,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'06',.T.},{'NXL_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lng.Desc.',.T.},{'Descrição do Idioma',.T.},{'Descripcion del Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXL->NXL_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NXL->NXL_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXL',.T.},{'07',.T.},{'NXL_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Parcela p/Idioma',.T.},{'Desc cuota p/Idioma',.T.},{'Lang. Install. Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'01',.T.},{'NXM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'02',.T.},{'NXM_TKRET',.T.},{'L',.T.},{1,.T.},{0,.T.},{'Marcar?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'Marcar?',.T.},{'¿Marcar?',.T.},{'Select?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'03',.T.},{'NXM_NOMARQ',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Arquivo',.T.},{'Nomb Archivo',.T.},{'File Name',.T.},{'Nome do Arquivo',.T.},{'Nombre del Archivo',.T.},{'File Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J204PDFWhen("NXM_NOMARQ")',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'04',.T.},{'NXM_EMAIL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'E-mail?',.T.},{'¿E-mail?',.T.},{'E-mail?',.T.},{'Envia E-mail?',.T.},{'¿Envia E-mail?',.T.},{'Send E-mail?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'05',.T.},{'NXM_ORDEM',.T.},{'N',.T.},{2,.T.},{0,.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'Ordem de Junção',.T.},{'Orden de Juncion',.T.},{'Junction Order',.T.},{'@E99',.T.},{'J204PDFVal("NXM_ORDEM")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'99',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'06',.T.},{'NXM_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Esc Fat',.T.},{'Cod Ofic Fac',.T.},{'Inv Off Code',.T.},{'Cód Escritório da Fatura',.T.},{'Cod Oficina de la Factura',.T.},{'Invoice Office Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J204PDFWhen("NXM_CESCR")',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'07',.T.},{'NXM_CFATUR',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cód. Fatura',.T.},{'Cod. Factura',.T.},{'Invoice Code',.T.},{'Código da Fatura',.T.},{'Codigo de la Factura',.T.},{'Invoice Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J204PDFWhen("NXM_CFATUR")',.T.},{'',.T.},{'072',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'08',.T.},{'NXM_CTIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Arquivo',.T.},{'Tipo archivo',.T.},{'File Type',.T.},{'Tipo de Arquivo',.T.},{'Tipo de Archivo',.T.},{'File Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sistema;2=Usuario',.T.},{'1=Sistema;2=Usuario',.T.},{'1=System;2=Users',.T.},{'',.T.},{'J204PDFWhen("NXM_CTIPO")',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'09',.T.},{'NXM_NOMORI',.T.},{'C',.T.},{101,.T.},{0,.T.},{'Nome Fisico',.T.},{'Nomb Fisico',.T.},{'Physical Nam',.T.},{'Nome Fisico do Arquivo',.T.},{'Nombre Fisico del Archivo',.T.},{'File Physical Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXM',.T.},{'10',.T.},{'NXM_CPATH',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Caminho Arq',.T.},{'Camino Arc.',.T.},{'File Path',.T.},{'Caminho Original Arquivo',.T.},{'Camino Original Archivo',.T.},{'File Original Path',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXN',.T.},{'01',.T.},{'NXN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXN',.T.},{'02',.T.},{'NXN_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Padrão',.T.},{'Cod Estandar',.T.},{'Default Code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling Default Doc Code',.T.},{'',.T.},{'ExistCpo("NRW",FwFldGet("NXN_CDOC"),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXN',.T.},{'03',.T.},{'NXN_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXN","NXN_COD")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXN',.T.},{'04',.T.},{'NXN_CSRVTB',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Tabl',.T.},{'Cod Estip.',.T.},{'Fixed Code',.T.},{'Código Serviço Tabelado',.T.},{'Codigo Serv. Estipulado',.T.},{'Fixed Service Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXN',.T.},{'05',.T.},{'NXN_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Tabl',.T.},{'Desc  Estip.',.T.},{'Fixed Desc',.T.},{'Desc Serv Tabelado',.T.},{'Desc Serv Estipulado',.T.},{'Fixed Service Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'01',.T.},{'NXO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'02',.T.},{'NXO_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod. Estand.',.T.},{'Default Code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod Doc Estandar ebilling',.T.},{'Ebilling Default Doc Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'03',.T.},{'NXO_CSRVTB',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tab Ebil',.T.},{'Cod Tab Ebil',.T.},{'Ebil Fix Cd',.T.},{'Código Serv Tab ebilling',.T.},{'Codigo Serv Tab ebilling',.T.},{'Ebilling Fix. Serv. Cdoe',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'04',.T.},{'NXO_CSRVTJ',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód tab jur',.T.},{'Cod tab jur',.T.},{'Leg Fix Code',.T.},{'Cód tabelado jurídico',.T.},{'Cod tabla jurídica',.T.},{'Legal Fixed Code',.T.},{'',.T.},{'ExistCpo("NRD",FWFLDGET("NXO_CSRVTJ"),1) .And. JA057CHAV("NXO_CSRVTJ")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRD1',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'05',.T.},{'NXO_DSRVTJ',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tab Jur',.T.},{'Desc Cont Ju',.T.},{'Leg Fix Desc',.T.},{'Desc tabelado jurídico',.T.},{'Desc cont juridico',.T.},{'Legal fixed description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRD' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRD' + DUPLAS  + ')+NXO->NXO_CSRVTJ,' + DUPLAS  + 'NRD_DESCH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRD",1,xFilial("NRD")+NXO->NXO_CSRVTJ,"NRD_DESCH")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXO',.T.},{'06',.T.},{'NXO_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXO","NXO_COD")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'01',.T.},{'NXP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Filial',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Filial del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'02',.T.},{'NXP_COD',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Código',.T.},{'Código',.T.},{'Code',.T.},{'Código sequencial',.T.},{'Código Secuencia',.T.},{'Seq.Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NXP","NXP_COD")',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'03',.T.},{'NXP_CJCONT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Junção',.T.},{'Cód.Junta',.T.},{'JunctionCode',.T.},{'Código da Junção',.T.},{'Codigo de la junta',.T.},{'Junction Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'04',.T.},{'NXP_CCONTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contrato',.T.},{'Cod Contrato',.T.},{'Contract Cd.',.T.},{'Código do Contrato',.T.},{'Código del Contrato',.T.},{'Contract Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'05',.T.},{'NXP_CLIPG',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente Pag.',.T.},{'Cliente Pag.',.T.},{'Pay.Customer',.T.},{'Cliente Pagador',.T.},{'Cliente Pagante',.T.},{'Payer Customer',.T.},{'@!',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NUH',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'06',.T.},{'NXP_LOJAPG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Pag.',.T.},{'Tienda Pagan',.T.},{'Paying Store',.T.},{'Loja Pagadora',.T.},{'Tienda Pagante',.T.},{'Paying Store',.T.},{'@!',.T.},{'Vazio().or.J96SA1NT0V()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'07',.T.},{'NXP_DCLIPG',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cli Pg',.T.},{'Nomb.Cli.Pag',.T.},{'Pay.C.Name',.T.},{'Nome do Cliente Pagador',.T.},{'Nombre Cliente Pagante',.T.},{'Payer Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NXP->NXP_CLIPG+NXP->NXP_LOJAPG,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NXP->NXP_CLIPG+NXP->NXP_LOJAPG,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'08',.T.},{'NXP_PERCEN',.T.},{'N',.T.},{6,.T.},{2,.T.},{'% Divisao',.T.},{'% Division',.T.},{'Div.%',.T.},{'% de Divisao',.T.},{'% de División',.T.},{'Div.%',.T.},{'@E 999.99',.T.},{'(Positivo().Or.Vazio() ) .and. J096ValDiv()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'09',.T.},{'NXP_DESPAD',.T.},{'N',.T.},{13,.T.},{2,.T.},{'% Desc Padr',.T.},{'% Desc.Estan',.T.},{'Std.Disc.%',.T.},{'% Desconto Padrão',.T.},{'% Descuento Estandar',.T.},{'Std.Discount %',.T.},{'@E 9,999,999,999.99',.T.},{'POSITIVO()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'0',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'10',.T.},{'NXP_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Contato',.T.},{'Cód. Contato',.T.},{'Cont.Code',.T.},{'Código do Contato',.T.},{'Código del Contrato',.T.},{'Contact Code',.T.},{'',.T.},{'Vazio().or.JA96VALCON()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5NXP',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'11',.T.},{'NXP_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nombre Contr',.T.},{'Cont.Name',.T.},{'Nome do Contato',.T.},{'Nombre del Contrato',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NXP->NXP_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SU5",1,XFILIAL("SU5")+NXP->NXP_CCONT,"U5_CONTAT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'12',.T.},{'NXP_FPAGTO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma Pgto',.T.},{'Forma Pago',.T.},{'Paym.Term',.T.},{'Forma de Pagamento',.T.},{'Forma de Pago',.T.},{'Payment Term',.T.},{'',.T.},{'Vazio().or.Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito;2=Boleto',.T.},{'1=Deposito;2=Boleta',.T.},{'1=Deposit;2=Payment Slip',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'13',.T.},{'NXP_CCDPGT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cond. Pagto',.T.},{'Cond.Pago',.T.},{'Paym.Cond.',.T.},{'Condição de Pagamento',.T.},{'Condicion de Pago',.T.},{'Payment Condition',.T.},{'',.T.},{'Vazio().OR.ExistCpo(' + SIMPLES + 'SE4' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXP_CCDPGT' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'14',.T.},{'NXP_DCDPGT',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Desc Cd Pgto',.T.},{'Desc.Cd.Pago',.T.},{'Pay.Cd.Des.',.T.},{'Desc Condição Pagamento',.T.},{'Desc. Condicion Pago',.T.},{'Payment Code Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SE4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SE4' + DUPLAS  + ')+NXP->NXP_CCDPGT,' + DUPLAS  + 'E4_DESCRI' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SE4",1,XFILIAL("SE4")+NXP->NXP_CCDPGT,"E4_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'15',.T.},{'NXP_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Banco',.T.},{'Cód. Banco',.T.},{'Bank Code',.T.},{'Código do Banco',.T.},{'Código del Banco',.T.},{'Bank Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6JUR',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'16',.T.},{'NXP_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Agencia',.T.},{'Cód. Agencia',.T.},{'Branch Code',.T.},{'Código da Agencia',.T.},{'Código de la Agencia',.T.},{'Bank Branch Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'17',.T.},{'NXP_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód. Conta',.T.},{'Cód.Cuenta',.T.},{'Account Code',.T.},{'Código da Conta',.T.},{'Código de la Cuenta',.T.},{'Account Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'18',.T.},{'NXP_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome do Banco',.T.},{'Nombre del Banco',.T.},{'Bank Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NXP->NXP_CBANCO+NXP->NXP_CAGENC+NXP->NXP_CCONTA,' + DUPLAS  + 'A6_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NXP->NXP_CBANCO,NXP->NXP_CAGENC,NXP->NXP_CCONTA,"A6_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'19',.T.},{'NXP_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agencia',.T.},{'Nombr.Agenci',.T.},{'Branch Nm.',.T.},{'Nome da Agencia',.T.},{'Nombre de la Agencia',.T.},{'Bank Branch Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'SA6' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'SA6' + DUPLAS  + ')+NXP->NXP_CBANCO+NXP->NXP_CAGENC+NXP->NXP_CCONTA,' + DUPLAS  + 'A6_NOMEAGE' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurSA6(NXP->NXP_CBANCO,NXP->NXP_CAGENC,NXP->NXP_CCONTA,"A6_NOMEAGE")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'20',.T.},{'NXP_CMOE',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moeda',.T.},{'Cod.Moneda',.T.},{'Curr.Code',.T.},{'Código da Moeda',.T.},{'Código de la Moneda',.T.},{'Currency Code',.T.},{'',.T.},{'Vazio().or.ExistCpo(' + SIMPLES + 'CTO' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXP_CMOE' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'21',.T.},{'NXP_DMOE',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc. Moeda',.T.},{'Desc.Moneda',.T.},{'Curr.Symb.',.T.},{'Símbolo da Moeda',.T.},{'Simbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'CTO' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'CTO' + DUPLAS  + ')+NXP->NXP_CMOE,' + DUPLAS  + 'CTO_SIMB' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NXP->NXP_CMOE,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'22',.T.},{'NXP_CRELAT',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Relat',.T.},{'Cód.Informe',.T.},{'Rep.Code',.T.},{'Código do Relatório',.T.},{'Código del Informe',.T.},{'Report Code',.T.},{'',.T.},{'Vazio() .or. (ExistCpo(' + SIMPLES + 'NRJ' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXP_CRELAT' + DUPLAS  + '),1).and.J096VldRel(' + DUPLAS  + 'NXP' + DUPLAS  + '))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRJCTR',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'23',.T.},{'NXP_DRELAT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc. Relat',.T.},{'Descr.Inform',.T.},{'Rep.Desc.',.T.},{'Descrição do Relatório',.T.},{'Descripción del Informe',.T.},{'Report Descript.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRJ' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRJ' + DUPLAS  + ')+NXP->NXP_CRELAT,' + DUPLAS  + 'NRJ_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRJ",1,xFilial("NRJ")+NXP->NXP_CRELAT,"NRJ_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'24',.T.},{'NXP_CIDIO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idio Rel',.T.},{'C.Idioma Inf',.T.},{'RelLangCode',.T.},{'Código do Idioma do Relat',.T.},{'Código Idioma del Informe',.T.},{'Relat. Language Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NR1' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXP_CIDIO' + DUPLAS  + '),1).OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'25',.T.},{'NXP_DIDIO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio Rel',.T.},{'Des.Idiom.In',.T.},{'RelLangDescr',.T.},{'Descrição do Idioma Relat',.T.},{'Descrip.Idioma Informe',.T.},{'Relat. Language Descript.',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXP->NXP_CIDIO,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXP->NXP_CIDIO,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'26',.T.},{'NXP_CIDIO2',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Idio Car',.T.},{'Cod Idio Car',.T.},{'LettLangCode',.T.},{'Código do Idioma Carta',.T.},{'Código Idioma Carta',.T.},{'Letter Language Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NR1' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXP_CIDIO2' + DUPLAS  + '),1).OR.Vazio()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'27',.T.},{'NXP_CCARTA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód carta',.T.},{'Cod carta',.T.},{'Letter Code',.T.},{'Cód carta cobrança',.T.},{'Cod carta cobranza',.T.},{'Collection Letter Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRG',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"ExistCpo('NRG',M->NXP_CCARTA,1).OR.Vazio()",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'28',.T.},{'NXP_DIDIO2',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Idio Car',.T.},{'Des Idio Car',.T.},{'DescLettLang',.T.},{'Descrição do Idioma Carta',.T.},{'Descripc.Idioma Carta',.T.},{'Descript.Letter Language',.T.},{'@S15',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NXP->NXP_CIDIO2,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("NR1",1,XFILIAL("NR1")+NXP->NXP_CIDIO2,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXP',.T.},{'29',.T.},{'NXP_DCARTA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc carta',.T.},{'Desc carta',.T.},{'Letter Desc',.T.},{'Desc carta cobrança',.T.},{'Desc carta cobranza',.T.},{'Collection Letter Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRG' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRG' + DUPLAS  + ')+NXP->NXP_CCARTA,' + DUPLAS  + 'NRG_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRG",1,xFilial("NRG")+NXP->NXP_CCARTA,"NRG_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXQ',.T.},{'01',.T.},{'NXQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXQ',.T.},{'02',.T.},{'NXQ_ANOMES',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-mês',.T.},{'Ano-mes',.T.},{'Year-month',.T.},{'Mês da cotação',.T.},{'Mes de la cotizacion',.T.},{'Quotation Month',.T.},{'@R 9999-99',.T.},{"ExistChav('NXQ', M->NXQ_ANOMES+M->NXQ_CMOEDA)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXQ',.T.},{'03',.T.},{'NXQ_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód. Moeda',.T.},{'Cod. Moneda',.T.},{'Currency Cd',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{"ExistChav('NXQ',M->NXQ_ANOMES+M->NXQ_CMOEDA) .AND.ExistCpo('CTO',M->NXQ_CMOEDA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXQ',.T.},{'04',.T.},{'NXQ_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Currency Des',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("CTO",1,XFILIAL("CTO")+NXQ->NXQ_CMOEDA,"CTO_SIMB"),"")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NXQ->NXQ_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXQ',.T.},{'05',.T.},{'NXQ_COTAC',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação',.T.},{'Cotizacion',.T.},{'Quotation',.T.},{'Cotação Mensal',.T.},{'Cotizacion Mensual',.T.},{'Monthly Quotation',.T.},{'@E 99.99999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'01',.T.},{'NXR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'02',.T.},{'NXR_CPREFT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod PréFat',.T.},{'Cod Prefact',.T.},{'PF Inv. Cd',.T.},{'Código da pré-fatura',.T.},{'Codigo de prefactura',.T.},{'Pro Forma Invoice Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NXR' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NX0_COD' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXR_CMOEDA' + DUPLAS  + ')).AND.ExistCpo(' + SIMPLES + 'NX0' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NX0_COD' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'072',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'03',.T.},{'NXR_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moeda',.T.},{'Cod Moneda',.T.},{'Curr. Code',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NXR' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NX0_COD' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXR_CMOEDA' + DUPLAS  + ')).AND.ExistCpo(' + SIMPLES + 'CTO' + SIMPLES + ',FwFldGet(' + DUPLAS  + 'NXR_CMOEDA' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'04',.T.},{'NXR_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curr. Desc.',.T.},{'Descrição da Moeda',.T.},{'Descripcion de la Moneda',.T.},{'Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("CTO",1,XFILIAL("CTO")+NXR->NXR_CMOEDA,"CTO_SIMB"),"")',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NXR->NXR_CMOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'05',.T.},{'NXR_COTAC',.T.},{'N',.T.},{8,.T.},{5,.T.},{'Cotação',.T.},{'Cotizacion',.T.},{'Quotation',.T.},{'Cotação',.T.},{'Cotizacion',.T.},{'Quotation',.T.},{'@E 99.99999',.T.},{'J202AltC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'06',.T.},{'NXR_ORIGEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem Cotac',.T.},{'Origen Cotiz',.T.},{'Quot. Origin',.T.},{'Origem Cotação',.T.},{'Origen Cotizacion',.T.},{'Quotation Origin',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXR',.T.},{'07',.T.},{'NXR_ALTCOT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Alterac',.T.},{'Tipo Mod.',.T.},{'Change Type',.T.},{'Tipo de alteração',.T.},{'Tipo de modific.',.T.},{'Change Type',.T.},{'',.T.},{"Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Usuário;2=Não Alterada;3=Cancelamento de Fatura',.T.},{'1=Usuario;2=No Modificada;3=Anulacion de Factura',.T.},{'1=User;2=Not changed;3=Invoice Cancelation',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXT',.T.},{'01',.T.},{'NXT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXT',.T.},{'02',.T.},{'NXT_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXT","NXT_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXT',.T.},{'03',.T.},{'NXT_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXU',.T.},{'01',.T.},{'NXU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXU',.T.},{'02',.T.},{'NXU_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NXU','NXU_COD')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXU',.T.},{'03',.T.},{'NXU_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXV',.T.},{'01',.T.},{'NXV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXV',.T.},{'02',.T.},{'NXV_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do motivo de WO',.T.},{'Codigo del motivo de WO',.T.},{'WO reason code',.T.},{'',.T.},{"ExistChav('NXV',M->NXV_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NXV','NXV_COD')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXV',.T.},{'03',.T.},{'NXV_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do Motivo de WO',.T.},{'Tipo del Motivo de WO',.T.},{'WO Reason Type',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Emissão;2=Cancelamento',.T.},{'1=Emision;2=Anulacion',.T.},{'1=Issue;2=Cancelation',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXV',.T.},{'04',.T.},{'NXV_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do motivo de WO',.T.},{'Descrip. del motivo de WO',.T.},{'WO reason description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'01',.T.},{'NXW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'02',.T.},{'NXW_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Histórico',.T.},{'Codigo del Historial',.T.},{'History Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'GETSXENUM("NXW","NXW_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'03',.T.},{'NXW_NOTA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód. Nota',.T.},{'Cod. Fact',.T.},{'NoteCode',.T.},{'Cód Nota Correspondente',.T.},{'Cod Fact Correspondiente',.T.},{'Correspondent Invoice Cod',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'04',.T.},{'NXW_CODCR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Corres',.T.},{'Cod Corres',.T.},{'Corr Code',.T.},{'Codigo do Correspondente',.T.},{'Codigo Correspondiente',.T.},{'Correspondent Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'05',.T.},{'NXW_LOJACR',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Corres',.T.},{'Tda Corres',.T.},{'Corresp Stor',.T.},{'Loja do Correspondente',.T.},{'Tienda del Correspondient',.T.},{'Correspondent Store',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'06',.T.},{'NXW_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observacione',.T.},{'Notes',.T.},{'Observações',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'07',.T.},{'NXW_DATAUL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Alteração',.T.},{'Fch Modif.',.T.},{'Edit Dt',.T.},{'Data de Alteração da Obs',.T.},{'Fecha Modif. Observacion',.T.},{'Note Change Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'08',.T.},{'NXW_CUSERA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usuario Alt',.T.},{'Usuario Mod.',.T.},{'Edit User',.T.},{'Usuario de Alteração',.T.},{'Usuario de modificacion',.T.},{'Change User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXW',.T.},{'09',.T.},{'NXW_DUSERA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des Usu Alt',.T.},{'Des Usu Mod',.T.},{'Edt Usu Des',.T.},{'Desc usuario de alteracao',.T.},{'Desc usuario de modificac',.T.},{'Change User Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXX',.T.},{'01',.T.},{'NXX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXX',.T.},{'02',.T.},{'NXX_CAJURO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Origem',.T.},{'Cod Origen',.T.},{'Src Code',.T.},{'Codigo Origem',.T.},{'Codigo Origen',.T.},{'Source Code',.T.},{'',.T.},{"ExistCpo('NSZ', NXX_CAJURO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXX',.T.},{'03',.T.},{'NXX_CAJURD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Destino',.T.},{'Cod Destino',.T.},{'Target Cd',.T.},{'Codigo Destino',.T.},{'Codigo Destino',.T.},{'Target Code',.T.},{'',.T.},{"ExistCpo('NSZ', NXX_CAJURD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'01',.T.},{'NXY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'02',.T.},{'NXY_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod As Jur',.T.},{'Leg Sub Cod',.T.},{'Codigo Assunto Juridico',.T.},{'Codigo asunto juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ', NXY_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'03',.T.},{'NXY_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NXY',M->NXY_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'04',.T.},{'NXY_ADITIV',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Aditivo',.T.},{'Aditivo',.T.},{'Additive',.T.},{'Aditivo',.T.},{'Aditivo',.T.},{'Additive',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'05',.T.},{'NXY_DTASSI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Assinat',.T.},{'Fecha firma',.T.},{'Sign Dt',.T.},{'Data Assinatura',.T.},{'Fecha firma',.T.},{'Signature Date',.T.},{'',.T.},{"JA095DTNXY(Fwfldget('NXY_DTASSI')).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'06',.T.},{'NXY_OBJETO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Objeto',.T.},{'Objeto',.T.},{'Object',.T.},{'Objeto',.T.},{'Objeto',.T.},{'Object',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'07',.T.},{'NXY_CTIPO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod. Tipo',.T.},{'Cod. Tipo',.T.},{'Tp.Code',.T.},{'Codigo Tipo',.T.},{'Codigo tipo',.T.},{'Type Code',.T.},{'',.T.},{"(ExistCpo('NXZ',M->NXY_CTIPO,1).And.JurVldRest('NXZ',M->NXY_CTIPO)).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NXZ',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'08',.T.},{'NXY_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc. Tipo',.T.},{'Desc. Tipo',.T.},{'Tp Desc',.T.},{'Descricao tipo',.T.},{'Descripcion tipo',.T.},{'Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, POSICIONE(' + SIMPLES + 'NXZ' + SIMPLES + ',1,XFILIAL(' + DUPLAS  + 'NXZ' + DUPLAS  + ')+NXY->NXY_CTIPO,' + SIMPLES + 'NXZ_DESC' + SIMPLES + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'09',.T.},{'NXY_NUMCON',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Numero Contr',.T.},{'Numero Contr',.T.},{'Contrac Numb',.T.},{'Numero do Contrato',.T.},{'Numero del contrato',.T.},{'Contract Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'10',.T.},{'NXY_CAPTEC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Capac Tecnic',.T.},{'Capac Tecnic',.T.},{'Tech Capac',.T.},{'Capacidade Técnica',.T.},{'Capacidad Tecnica',.T.},{'Technical Capacity',.T.},{'',.T.},{"Vazio().OR.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Atende;2=Não Atende',.T.},{'1=Atiende;2=No Atiende',.T.},{'1=Service;2=No Service',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'11',.T.},{'NXY_CMOBRA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Obr',.T.},{'Cod Mon Obr',.T.},{'Wrk Crcy Cd',.T.},{'Código Moeda Obra',.T.},{'Codigo Moneda Obra',.T.},{'Work Currency Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('CTO',M->NXY_CMOBRA,1).AND.(JAVLDCAMPO('NXYDETAIL', 'NXY_CMOBRA', 'CTO', 'CTO_BLOQ', '2' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'12',.T.},{'NXY_DMOBRA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moed Obr',.T.},{'Des Mon Obl',.T.},{'Wrk Crcy Dsc',.T.},{'Descrição Moeda Obra',.T.},{'Descripcion Moneda Obra',.T.},{'Work Currency Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NXY->NXY_CMOBRA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('CTO',1,xFilial('CTO')+NXY->NXY_CMOBRA,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'13',.T.},{'NXY_VLOBRA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor Obra',.T.},{'Valor Obra',.T.},{'Work Value',.T.},{'Valor da Obra',.T.},{'Valor de la Obra',.T.},{'Work Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'14',.T.},{'NXY_DTABER',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Abertura',.T.},{'Fc  Apertura',.T.},{'Opening Date',.T.},{'Data Abertura',.T.},{'Fecha  Apertura',.T.},{'Opening Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'15',.T.},{'NXY_DTVISI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Visita',.T.},{'Fecha Visita',.T.},{'Visit Date',.T.},{'Data Visita',.T.},{'Fecha Visita',.T.},{'Visit Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'16',.T.},{'NXY_CMOGAR',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Gar',.T.},{'Cod Mon Gar',.T.},{'Grt Crcy Cd',.T.},{'Código Moeda Garantia',.T.},{'Codigo Moneda Garantia',.T.},{'Guarantee Currency Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('CTO',M->NXY_CMOGAR,1).AND.(JAVLDCAMPO('NXYDETAIL', 'NXY_CMOGAR ', 'CTO', 'CTO_BLOQ', '2' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'17',.T.},{'NXY_DMOGAR',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moed Gar',.T.},{'Des Mon Gar',.T.},{'Grt Crcy Dsc',.T.},{'Descrição Moeda Garantia',.T.},{'Descrip. Moneda Garantia',.T.},{'Guarantee Currency Descri',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NXY->NXY_CMOGAR,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('CTO',1,XFILIAL('CTO')+NXY->NXY_CMOGAR,'CTO_SIMB')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXY',.T.},{'18',.T.},{'NXY_VLGARA',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr Garantia',.T.},{'Vlr Garantia',.T.},{'Guarant. Vl.',.T.},{'Valor Garantia',.T.},{'Valor Garantia',.T.},{'Guarantee Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXZ',.T.},{'01',.T.},{'NXZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXZ',.T.},{'02',.T.},{'NXZ_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NXZ',M->NXZ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NXZ","NXZ_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NXZ',.T.},{'03',.T.},{'NXZ_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY0',.T.},{'01',.T.},{'NY0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY0',.T.},{'02',.T.},{'NY0_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NY0',M->NY0_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NY0","NY0_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY0',.T.},{'03',.T.},{'NY0_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'01',.T.},{'NY1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'02',.T.},{'NY1_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod Cliente',.T.},{'Customer Cd',.T.},{'Código do Cliente',.T.},{'Codigo del Cliente',.T.},{'Customer Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'03',.T.},{'NY1_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Loja',.T.},{'Cod Tienda',.T.},{'Store Code',.T.},{'Código da loja',.T.},{'Codigo de la Tienda',.T.},{'Store Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'04',.T.},{'NY1_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Cliente',.T.},{'Nomb Cliente',.T.},{'Customer Nam',.T.},{'Nome do Cliente',.T.},{'Nombre del Cliente',.T.},{'Customer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SA1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SA1' + DUPLAS  + ')+NY1->NY1_CCLIEN+NY1->NY1_CLOJA,' + DUPLAS  + 'A1_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NY1->NY1_CCLIEN+NY1->NY1_CLOJA,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'05',.T.},{'NY1_DCASO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Caso',.T.},{'Desc Caso',.T.},{'Case Desc',.T.},{'Descrição do Caso',.T.},{'Descripcion del Caso',.T.},{'Case Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI, JGETTITCASO(NY1->NY1_CCLIEN, NY1->NY1_CLOJA, NY1->NY1_CCASO), '')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JGetTitCaso(NY1->NY1_CCLIEN, NY1->NY1_CLOJA, NY1->NY1_CCASO)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'06',.T.},{'NY1_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Caso',.T.},{'Cod. Causa',.T.},{'Case Code',.T.},{'Código do Caso',.T.},{'Codigo de la Causa',.T.},{'Case Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'07',.T.},{'NY1_DTREM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data remanej',.T.},{'Fch. remanej',.T.},{'Reloc Date',.T.},{'Data remanejamento',.T.},{'Fch. remanejo',.T.},{'Relocation Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'08',.T.},{'NY1_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla',.T.},{'Sigla',.T.},{'Accronym',.T.},{'Sigla do usuário',.T.},{'Sigla del usuario',.T.},{'User accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NY1->NY1_CPART,'RD0_SIGLA'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NY1->NY1_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'09',.T.},{'NY1_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part',.T.},{'Cod. Part.',.T.},{'Part Code',.T.},{'Código do participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'10',.T.},{'NY1_DPART',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Partic',.T.},{'Nomb Partic.',.T.},{'Partic Name',.T.},{'Nome do Participante',.T.},{'Nombre del participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NY1->NY1_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NY1->NY1_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'11',.T.},{'NY1_PERINI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Período Ini',.T.},{'Periodo Ini',.T.},{'Ini Period',.T.},{'Período inicial',.T.},{'Periodo inicial',.T.},{'Initial Period',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'12',.T.},{'NY1_PERFIM',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Período fim',.T.},{'Periodo Fin',.T.},{'Final period',.T.},{'Período fim',.T.},{'Periodo final',.T.},{'Final period',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'13',.T.},{'NY1_REVISA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Revisado?',.T.},{'Revisado',.T.},{'Reviewed?',.T.},{'Caso Revisado?',.T.},{'Caso Revisado',.T.},{'Reviewed Case?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"J070POSREV('NVE_REVISA',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{"J070POSREV('NVE_REVISA',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'14',.T.},{'NY1_DTREVI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Revisado',.T.},{'Fch Revisado',.T.},{'Reviewed Dt',.T.},{'Data Revisado',.T.},{'Fecha Revisado',.T.},{'Reviewed Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"J070POSREV('NVE_DTREVI',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J070POSREV('NVE_DTREVI',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'15',.T.},{'NY1_SGLREV',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla Part R',.T.},{'Sigla Part R',.T.},{'R Part Accro',.T.},{'Sigla Part Revisado',.T.},{'Sigla Part Revisado',.T.},{'Reviewd Part Accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_SIGLA'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'16',.T.},{'NY1_CPARTR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Part R',.T.},{'Cod Part R',.T.},{'R Part Code',.T.},{'Cód Part Revisor',.T.},{'Cod Part Revisor',.T.},{'Reviewer Part Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"J070POSREV('NVE_CPARTR',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J070POSREV('NVE_CPARTR',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'17',.T.},{'NY1_DPARTR',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part R',.T.},{'Nomb Part R',.T.},{'Rev Part Nam',.T.},{'Nome Participante Revisor',.T.},{'Nomb Participante Revisor',.T.},{'Reviwer Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE('RD0',1,XFILIAL('RD0')+NVE->NVE_CPARTR,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'18',.T.},{'NY1_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observação',.T.},{'Observacion',.T.},{'Note',.T.},{'Observação do Histórico',.T.},{'Observacion del Historial',.T.},{'History Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"J070POSREV('NVE_OBSREV',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"J070POSREV('NVE_OBSREV',NY1->NY1_CCLIEN,NY1->NY1_CLOJA,NY1->NY1_CCASO)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY1',.T.},{'19',.T.},{'NY1_SEQ',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Sequência',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequência do histórioco',.T.},{'Secuencia del historioal',.T.},{'History Sequence',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY2',.T.},{'01',.T.},{'NY2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY2',.T.},{'02',.T.},{'NY2_CCONF',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Config',.T.},{'Cod. Config',.T.},{'Config. Cd.',.T.},{'Codigo Configuracao',.T.},{'Codigo Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistCpo('NVK',M->NY2_CCONF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY2',.T.},{'03',.T.},{'NY2_CGRUP',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Grupo',.T.},{'Cod. Grupo',.T.},{'Group Cd.',.T.},{'Codigo Grupo de Clientes',.T.},{'Codigo Grupo de Clientes',.T.},{'Costumer Group Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('ACY',M->NY2_CGRUP,1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ACY',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NY2',1, xFilial('NY2')+NY2->NY2_CGRUP ,'NY2_CGRUP')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY2',.T.},{'04',.T.},{'NY2_DGRUP',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Grupo',.T.},{'Desc Grupo',.T.},{'Group Desc',.T.},{'Descricao Grupo Clientes',.T.},{'Descripcion Grupo Cliente',.T.},{'Costumer Group Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('ACY',1,XFILIAL('ACY')+NY2->NY2_CGRUP,'ACY_DESCRI'),'')",.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('ACY',1,xFilial('ACY')+NY2->NY2_CGRUP,'ACY_DESCRI')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY3',.T.},{'01',.T.},{'NY3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal  del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY3',.T.},{'02',.T.},{'NY3_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Subvara',.T.},{'Codigo Subjurisdiccion',.T.},{'Subcourt Code',.T.},{'',.T.},{"ExistChav('NY3',M->NY3_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NY3","NY3_COD")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"ExistChav('NY3',M->NY3_COD,1)",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY3',.T.},{'03',.T.},{'NY3_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc. SubVar',.T.},{'Desc. Subjur',.T.},{'SubCourt Des',.T.},{'Descricao SubVara',.T.},{'Descripcion Subjurisdic.',.T.},{'SubCourt Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY3',.T.},{'04',.T.},{'NY3_CLOC3N',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod 3o.Nivel',.T.},{'Cod 3º Nivel',.T.},{'3rd Level Cd',.T.},{'Cod Localizacao 3o. Nivel',.T.},{'Cod Ubicacion 3º Nivel',.T.},{'3rd Level Localization Cd',.T.},{'',.T.},{"ExistCpo('NQE',M->NY3_CLOC3N,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQE',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{"ExistCpo('NQE',M->NY3_CLOC3N,1)",.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY4',.T.},{'01',.T.},{'NY4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY4',.T.},{'02',.T.},{'NY4_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NY4',M->NY4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NY4","NY4_COD")',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY4',.T.},{'03',.T.},{'NY4_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Modalidade',.T.},{'Descripcion de modalidad',.T.},{'Modality Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY5',.T.},{'01',.T.},{'NY5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(160),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY5',.T.},{'02',.T.},{'NY5_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NY5',M->NY5_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NY5","NY5_COD")',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY5',.T.},{'03',.T.},{'NY5_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do critério',.T.},{'Descripcion del criterio',.T.},{'Criteria Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY6',.T.},{'01',.T.},{'NY6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY6',.T.},{'02',.T.},{'NY6_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do tipo de marca',.T.},{'Codigo de tipo de marca',.T.},{'Brand Type Code',.T.},{'',.T.},{"ExistChav('NY6',M->NY6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NY6","NY6_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY6',.T.},{'03',.T.},{'NY6_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição tipo de marca',.T.},{'Descripcion tipo de marca',.T.},{'Brand Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY7',.T.},{'01',.T.},{'NY7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY7',.T.},{'02',.T.},{'NY7_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NY7',M->NY7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NY7","NY7_COD")',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY7',.T.},{'03',.T.},{'NY7_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição situação marca',.T.},{'Descripcion situac. marca',.T.},{'Brand Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY8',.T.},{'01',.T.},{'NY8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY8',.T.},{'02',.T.},{'NY8_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NY8',M->NY8_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NY8","NY8_COD")',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY8',.T.},{'03',.T.},{'NY8_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY9',.T.},{'01',.T.},{'NY9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch of System',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY9',.T.},{'02',.T.},{'NY9_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Área Negócio',.T.},{'Codigo Area Negocio',.T.},{'Business Area Code',.T.},{'',.T.},{"ExistChav('NY9', M->NY9_COD, 1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NY9',.T.},{'03',.T.},{'NY9_DESC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYA',.T.},{'01',.T.},{'NYA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del  Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYA',.T.},{'02',.T.},{'NYA_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Tipo Solicitação',.T.},{'Codigo Tipo Solicitud',.T.},{'Request Type Code',.T.},{'',.T.},{"ExistChav('NYA', M->NYA_COD, 1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NYA", "NYA_COD")',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYA',.T.},{'03',.T.},{'NYA_DESC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Solicitação',.T.},{'Descripcion Solicitud',.T.},{'Request Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYB',.T.},{'01',.T.},{'NYB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYB',.T.},{'02',.T.},{'NYB_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NYB', M->NYB_COD, 1) .AND. M->NYB_COD>'050'",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JA158NEWCPQ()',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'IIF(INCLUI, .F. , .F.)',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYB',.T.},{'03',.T.},{'NYB_DESC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"IIF(!INCLUI,IIF(M->NYB_COD<='050',.F.,.T.),.T.)",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYB',.T.},{'04',.T.},{'NYB_CORIG',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Origem',.T.},{'Cod Origen',.T.},{'Origin Code',.T.},{'Código Tipo Origem',.T.},{'Codigo tipo de origen',.T.},{'Origin Type Code',.T.},{'',.T.},{"Vazio() .OR. (M->NYB_CORIG >= '001' .AND. M->NYB_CORIG <= '050' .AND. ExistCpo('NYB', M->NYB_CORIG, 1))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYB',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"(INCLUI) .AND. (M->NYB_COD > '050')",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYB',.T.},{'05',.T.},{'NYB_DORIG',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do tipo origem',.T.},{'Descripcion tipo origen',.T.},{'Source Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI, JurGetDados(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NYB' + DUPLAS  + ')+NYB-> NYB_CORIG,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'JurGetDados("NYB",1,XFILIAL("NYB")+ NYB-> NYB_CORIG,"NYB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYC',.T.},{'01',.T.},{'NYC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYC',.T.},{'02',.T.},{'NYC_CTPASJ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'Código Tipo',.T.},{'Codigo Tipo',.T.},{'Type Code',.T.},{'',.T.},{"ExistCpo('NYB', M->NYC_CTPASJ, 1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYC',.T.},{'03',.T.},{'NYC_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'',.T.},{'Vazio() .OR. JA158VlNYC()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYCSX2',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYC',.T.},{'04',.T.},{'NYC_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Tabela',.T.},{'Desc Tabla',.T.},{'Table Desc',.T.},{'Descrição Tabela',.T.},{'Descripcion tabla',.T.},{'Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, Posicione(' + DUPLAS  + 'SX2' + DUPLAS  + ', 1, NYC->NYC_TABELA, ' + DUPLAS  + 'X2_NOME' + DUPLAS  + '), ' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYD',.T.},{'01',.T.},{'NYD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYD',.T.},{'02',.T.},{'NYD_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'',.T.},{'Vazio() .OR. (JurExistSX3(M->NYD_CAMPO) .AND. JA158VlNYD())',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYD',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYD',.T.},{'03',.T.},{'NYD_DCAMPO',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do campo',.T.},{'Descripcion del campo',.T.},{'Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, RETTITLE( NYD->NYD_CAMPO ), '' )",.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYD',.T.},{'04',.T.},{'NYD_CTPASJ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'Código Tipo Assunto',.T.},{'Codigo tipo de asunto',.T.},{'Type Code Subject',.T.},{'',.T.},{'Vazio() .OR. (ExistCPO("NYB", M->NYD_CTPASJ))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'01',.T.},{'NYE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'02',.T.},{'NYE_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código sequencial',.T.},{'Codigo secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NYE","NYE_COD")',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'03',.T.},{'NYE_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Pesquisa',.T.},{'Cod.Busqueda',.T.},{'Search Code',.T.},{'Código Pesquisa',.T.},{'Codigo busqueda',.T.},{'Search Code',.T.},{'',.T.},{"ExistCpo('NVG',M->NYE_CPESQ,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF(INCLUI,J160getPesq(),'')",.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'04',.T.},{'NYE_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'05',.T.},{'NYE_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Tabela',.T.},{'Desc.Tabla',.T.},{'Table Desc',.T.},{'Descrição Tabela',.T.},{'Descripcion tabla',.T.},{'Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NYE->NYE_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SX2",1,NYE->NYE_TABELA,"X2_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYE',.T.},{'06',.T.},{'NYE_APELID',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelido',.T.},{'Apodo',.T.},{'Nickname',.T.},{'Apelido tabela',.T.},{'Apodo tabla',.T.},{'Table Nickname',.T.},{'',.T.},{"ExistChav('NYE',M->NYE_CPESQ+M->NYE_TABELA+M->NYE_APELID,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'01',.T.},{'NYF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'02',.T.},{'NYF_CTABPR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Tabela',.T.},{'Cod.Tabla',.T.},{'Table Code',.T.},{'Código Tabela Principal',.T.},{'Codigo tabla principal',.T.},{'Main Table Code',.T.},{'',.T.},{"ExistCpo('NYE',M->NYF_CTABPR,3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'03',.T.},{'NYF_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código sequencial',.T.},{'Codigo secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GetSXENum('NYF','NYF_COD')",.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'04',.T.},{'NYF_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'',.T.},{"ExistCpo('SX2',FwFldGet('NYF_TABELA'),1).AND.JURVLDSX2(FwFldGet('NYE_TABELA'),FwFldGet('NYF_TABELA'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX9A',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'05',.T.},{'NYF_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Desc Tabela',.T.},{'Desc.Tabla',.T.},{'Table Desc',.T.},{'Descrição Tabela',.T.},{'Descripcion tabla',.T.},{'Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SX2' + DUPLAS  + ',1,NYF->NYF_TABELA,' + DUPLAS  + 'X2_NOME' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'06',.T.},{'NYF_APELID',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelido',.T.},{'Apodo',.T.},{'Nickname',.T.},{'Apelido Tabela',.T.},{'Apodo tabla',.T.},{'Table Nickname',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYF',.T.},{'07',.T.},{'NYF_FILTRO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYG',.T.},{'01',.T.},{'NYG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial de sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYG',.T.},{'02',.T.},{'NYG_CTABPR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Tabela Princ',.T.},{'Tabla Princ',.T.},{'Main Table',.T.},{'Tabela Principal',.T.},{'Tabla Principal',.T.},{'Main Table',.T.},{'',.T.},{"ExistCpo('NYE',M->NYG_CTABPR,3)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYG',.T.},{'03',.T.},{'NYG_CTABRE',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código tabela relacionada',.T.},{'Codigo tabla vinculada',.T.},{'Related table Code',.T.},{'',.T.},{"ExistCpo('NYF',M->NYG_CTABRE,2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYG',.T.},{'04',.T.},{'NYG_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'',.T.},{"JurExistSX3(M->NYG_CAMPO,.F.) .AND. J160VLCAMPO(M->NYG_CAMPO,'NYF_TABELA')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3K',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYG',.T.},{'05',.T.},{'NYG_DCAMPO',.T.},{'C',.T.},{25,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYH',.T.},{'01',.T.},{'NYH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYH',.T.},{'02',.T.},{'NYH_APELID',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelido',.T.},{'Apodo',.T.},{'Nickname',.T.},{'Apelido Tabela',.T.},{'Apodo tabla',.T.},{'Table Nickname',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYH',.T.},{'03',.T.},{'NYH_CPESQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Pesquisa',.T.},{'Busqueda',.T.},{'Search',.T.},{'Cód Pesquisa',.T.},{'Cod. Busqueda',.T.},{'Search Code',.T.},{'',.T.},{"ExistCpo('NVG', M->NYH_CPESQ, 1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYH',.T.},{'04',.T.},{'NYH_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'',.T.},{'JurExistSX3(M->NYH_CAMPO,.F.)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYH',.T.},{'05',.T.},{'NYH_ORDEM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'Ordem do campo',.T.},{'Orden del campo',.T.},{'Field order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYI',.T.},{'01',.T.},{'NYI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branc',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYI',.T.},{'02',.T.},{'NYI_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Tipo Outorga',.T.},{'Codigo Tipo Otorgamiento',.T.},{'Grant Type Code',.T.},{'',.T.},{"ExistChav('NYI', M->NYI_COD, 1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NYI","NYI_COD")',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYI',.T.},{'03',.T.},{'NYI_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descriçao Tipo Outorga',.T.},{'Descr. Tipo Otorgamiento',.T.},{'Grant Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'01',.T.},{'NYJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'02',.T.},{'NYJ_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Unidade',.T.},{'Codigo de la Unidad',.T.},{'Unit Code',.T.},{'',.T.},{"ExistChav('NYJ',M->NYJ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NYJ","NYJ_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'03',.T.},{'NYJ_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod.As.Jur.',.T.},{'Leg.Sub.Cd.',.T.},{'Cod do Assunto Juridico',.T.},{'Cod. del  Asunto Juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ', NXY_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'04',.T.},{'NYJ_UNIDAD',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Unidade',.T.},{'Unidad',.T.},{'Unit',.T.},{'Unidade',.T.},{'Unidad',.T.},{'Unit',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Matriz;2=Filial',.T.},{'1=Matriz;2=Sucursal',.T.},{'1=Head Office;2=Branch',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'05',.T.},{'NYJ_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Cliente',.T.},{'Cod. Cliente',.T.},{'Client Code',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Client Code',.T.},{'@!',.T.},{'Vazio().Or.ExistCpo("SA1",M->NYJ_CCLIEN,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA1NYJ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'06',.T.},{'NYJ_LCLIEN',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja Cliente',.T.},{'Tienda Clien',.T.},{'Cust. Store',.T.},{'Loja Cliente',.T.},{'Tienda Cliente',.T.},{'Customer Store',.T.},{'@!',.T.},{'Vazio().Or.ExistCpo("SA1",M->NYJ_CCLIEN+M->NYJ_LCLIEN,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'07',.T.},{'NYJ_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Razao Soc',.T.},{'Razon social',.T.},{'Comp. Name',.T.},{'Razao Social Cliente',.T.},{'Razon social Cliente',.T.},{'Client Company Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI, POSICIONE("SA1",1,XFILIAL("SA1")+NYJ->NYJ_CCLIEN+NYJ->NYJ_LCLIEN,"A1_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SA1",1,XFILIAL("SA1")+NYJ->NYJ_CCLIEN+NYJ->NYJ_LCLIEN,"A1_NOME")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'08',.T.},{'NYJ_NOMEFT',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Nome Fantas',.T.},{'Nomb Fantas',.T.},{'Trade Name',.T.},{'Nome Fantasia',.T.},{'Nombre Fantasia',.T.},{'Trade Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'09',.T.},{'NYJ_TIPOP',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Pessoa',.T.},{'T. Persona',.T.},{'Person Type',.T.},{'Tipo Pessoa',.T.},{'Tipo Persona',.T.},{'Person Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Fisica;2=Juridica',.T.},{'1=Fisica;2=Juridica',.T.},{'1=Individual;2=Legal Entity',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'10',.T.},{'NYJ_CGC',.T.},{'C',.T.},{14,.T.},{0,.T.},{'CNPJ/CPF',.T.},{'RCPJ/RCPF',.T.},{'CNPJ/CPF',.T.},{'Cnpj/Cpf da Unidade',.T.},{'RCPJ/RCPF de la Unidad',.T.},{'Unit CNPJ/CPF',.T.},{'',.T.},{'Vazio() .OR. CGC(M->NYJ_CGC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'JUR95CGCUN()',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'11',.T.},{'NYJ_CTPSOC',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Tp Sociedade',.T.},{'Tp Sociedad',.T.},{'Society Tp.',.T.},{'Tipo de Sociedade',.T.},{'Tipo de Sociedad',.T.},{'Society Type',.T.},{'',.T.},{'Vazio() .or. ExistCpo("SX5","J4"+M->NYJ_CTPSOC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'J4',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'12',.T.},{'NYJ_DTPSOC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'D Sociedade',.T.},{'Desc. Soc.',.T.},{'Society Desc',.T.},{'Descricao Tipo Sociedade',.T.},{'Descripcion Tipo Sociedad',.T.},{'Society Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF( !INCLUI, POSICIONE("SX5",1,XFILIAL("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI"),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'13',.T.},{'NYJ_DENOM',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Denom. Ante.',.T.},{'Denom. Ante.',.T.},{'Prev Denom.',.T.},{'Denominacoes Anteriores',.T.},{'Denominaciones Anteriores',.T.},{'Previous Denominations',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'14',.T.},{'NYJ_DTCONS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Constit',.T.},{'Fecha Consti',.T.},{'Const Date',.T.},{'Data Constituicao',.T.},{'Fecha Constitucion',.T.},{'Constitution Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'15',.T.},{'NYJ_INSEST',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Ins Estadual',.T.},{'Inscr.Estad.',.T.},{'State Reg.',.T.},{'Inscricao Estadual',.T.},{'Inscripcion Estadual',.T.},{'State Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'16',.T.},{'NYJ_INSMUN',.T.},{'C',.T.},{30,.T.},{0,.T.},{'In Municipal',.T.},{'Inscr.Munic.',.T.},{'City Reg.',.T.},{'Inscricao Municipal',.T.},{'Inscripcion de Municipio',.T.},{'City Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'17',.T.},{'NYJ_NIRE',.T.},{'C',.T.},{30,.T.},{0,.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'NIRE',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'18',.T.},{'NYJ_ALVARA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Alvara',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'Alvara',.T.},{'Autorizacion',.T.},{'Permit',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'19',.T.},{'NYJ_CNAE',.T.},{'C',.T.},{9,.T.},{0,.T.},{'CNAE Princ.',.T.},{'CNAE Princ.',.T.},{'Main CNAE',.T.},{'CNAE Principal',.T.},{'Clas.Nac.Act.Econ.Princ.',.T.},{'Main CNAE',.T.},{'',.T.},{'Vazio() .or. ExistCpo("CC3")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC3',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'20',.T.},{'NYJ_LOGRAD',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Public Area',.T.},{'Logradouro',.T.},{'Direccion',.T.},{'Public Area',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'21',.T.},{'NYJ_LOGNUM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Número',.T.},{'Numero',.T.},{'Number',.T.},{'Número do Logradouro',.T.},{'Numero de la Direccion',.T.},{'Public Area Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'22',.T.},{'NYJ_COMPLE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Complemento',.T.},{'Inf. Compl.',.T.},{'Complement',.T.},{'Complemento Número Lograd',.T.},{'Inform. Complem.Dirección',.T.},{'Public Area No. Complem.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'23',.T.},{'NYJ_BAIRRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'Bairro',.T.},{'Barrio',.T.},{'District',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'24',.T.},{'NYJ_ESTADO',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Estado',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'Sigla Estado',.T.},{'Sigla Est/Prov/Reg',.T.},{'State Acronym',.T.},{'',.T.},{'Vazio().Or.ExistCpo("SX5","12"+M->NYJ_ESTADO)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'25',.T.},{'NYJ_CMUNIC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Municip',.T.},{'Cod.Est/Prov',.T.},{'City Code',.T.},{'Codigo Municipio',.T.},{'Codigo Est/Prov/Reg',.T.},{'City Code',.T.},{'',.T.},{'Vazio().Or.ExistCpo("CC2",M->NYJ_ESTADO+M->NYJ_CMUNIC)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CC2NYJ',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'26',.T.},{'NYJ_DMUNIC',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Desc Municip',.T.},{'Descr.Munic.',.T.},{'City Desc',.T.},{'Descrição Município',.T.},{'Descripcion Est/Prov/Reg',.T.},{'City Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IIF(!INCLUI, POSICIONE("CC2",1,XFILIAL("CC2")+NYJ->NYJ_ESTADO+NYJ->NYJ_CMUNIC,"CC2_MUN"), "")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("CC2",1,xFilial("CC2")+NYJ->NYJ_ESTADO+NYJ->NYJ_CMUNIC,"CC2_MUN")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'27',.T.},{'NYJ_CEP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'CEP',.T.},{'Cod. Postal',.T.},{'Postal Code',.T.},{'CEP',.T.},{'Codigo postal',.T.},{'Postal Code',.T.},{'@R 99999-999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'28',.T.},{'NYJ_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observac.',.T.},{'Notes',.T.},{'Observações',.T.},{'Observaciones',.T.},{'Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'29',.T.},{'NYJ_DTABER',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Abertur',.T.},{'Fecha Apert.',.T.},{'Opening Date',.T.},{'Data Abertura',.T.},{'Fecha Apertura',.T.},{'Opening Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'30',.T.},{'NYJ_DTENCE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Encerra',.T.},{'Fecha Final.',.T.},{'Closing Date',.T.},{'Data Encerramento',.T.},{'Fecha Finalizacion',.T.},{'Closing Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'31',.T.},{'NYJ_DTFGTS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data FGTS',.T.},{'Fecha FGTS',.T.},{'FGTS Date',.T.},{'Data Inscrição FGTS',.T.},{'Fecha Inscripcion FGTS',.T.},{'FGTS Registration Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'32',.T.},{'NYJ_DTINSS',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data INSS',.T.},{'Fecha INSS',.T.},{'INSS Date',.T.},{'Data Inscrição INSS',.T.},{'Fecha Inscripcion INSS',.T.},{'INSS Registration Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'33',.T.},{'NYJ_DTNIRE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data NIRE',.T.},{'Fecha NIRE',.T.},{'NIRE Date',.T.},{'Data NIRE',.T.},{'Fecha NIRE',.T.},{'NIRE Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'34',.T.},{'NYJ_FGTS',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Inscr. FGTS',.T.},{'Inscr. FGTS',.T.},{'FGTS Reg.',.T.},{'Inscrição FGTS',.T.},{'Inscripcion FGTS',.T.},{'FGTS Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'35',.T.},{'NYJ_INSS',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Inscr. INSS',.T.},{'Inscr. INSS',.T.},{'INSS Reg.',.T.},{'Inscrição INSS',.T.},{'Inscripcion INSS',.T.},{'INSS Registration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'36',.T.},{'NYJ_DTCAPI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Capital',.T.},{'Fch Capital',.T.},{'Capital Dt',.T.},{'Data Capital',.T.},{'Fecha Capital',.T.},{'Capital Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'37',.T.},{'NYJ_CMOCAP',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Moed Cap',.T.},{'Cod Mon Cap',.T.},{'Cap Crcy Cd',.T.},{'Código Moeda Capital',.T.},{'Codigo Moneda Capital',.T.},{'Capital Currency Code',.T.},{'',.T.},{"Vazio().OR.(ExistCpo('CTO',M->NYJ_CMOCAP,1).AND.(JAVLDCAMPO('NYJDETAIL', 'NYJ_CMOCAP', 'CTO', 'CTO_BLOQ', '2' )))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'38',.T.},{'NYJ_DMOCAP',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Des Moed Cap',.T.},{'Des Mon Cap',.T.},{'Cap Crcy Cd',.T.},{'Descrição Moeda Capital',.T.},{'Descripcion MonedaCapital',.T.},{'Capital Currency Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NYJ->NYJ_CMOCAP,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYJ',.T.},{'39',.T.},{'NYJ_VLCAPI',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Vlr Capital',.T.},{'Vlr Capital',.T.},{'Capital Val',.T.},{'Valor Capital',.T.},{'Valor Capital',.T.},{'Capital Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYK',.T.},{'01',.T.},{'NYK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYK',.T.},{'02',.T.},{'NYK_CCONF',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Config',.T.},{'Cod. Config',.T.},{'Config. Code',.T.},{'Codigo Configuracao',.T.},{'Codigo Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistCpo('NVK',M->NYK_CCONF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYK',.T.},{'03',.T.},{'NYK_CESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Escrit',.T.},{'Cod. Oficina',.T.},{'Firm Code',.T.},{'Codigo Escritorio',.T.},{'Codigo Oficina',.T.},{'Firm Code',.T.},{'',.T.},{"ExistCpo('NS7',M->NYK_CESCR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NS7NUH',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYK',.T.},{'04',.T.},{'NYK_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Escrit',.T.},{'Desc Oficina',.T.},{'Firm Desc.',.T.},{'Descricao Escritorio',.T.},{'Descripcion Oficina',.T.},{'Firm Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NS7',1,XFILIAL('NS7')+NYK->NYK_CESCR,'NS7_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NS7',1,xFilial('NS7')+NYK->NYK_CESCR,'NS7_NOME')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYL',.T.},{'01',.T.},{'NYL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYL',.T.},{'02',.T.},{'NYL_CCONF',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Cod. Config',.T.},{'Cod. Config',.T.},{'Config. Code',.T.},{'Codigo Configuracao',.T.},{'Codigo Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistCpo('NVK',M->NYL_CCONF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYL',.T.},{'03',.T.},{'NYL_CAREA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod. Area',.T.},{'Cod. Area',.T.},{'Area Code',.T.},{'Codigo Area',.T.},{'Codigo Area',.T.},{'Area Code',.T.},{'',.T.},{"ExistCpo('NRB',M->NYL_CAREA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYL',.T.},{'04',.T.},{'NYL_DAREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Área',.T.},{'Descripcion del Area',.T.},{'Area Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NRB',1,XFILIAL('NRB')+NYL->NYL_CAREA,'NRB_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRB',1,xFilial('NRB')+NYL->NYL_CAREA,'NRB_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYM',.T.},{'01',.T.},{'NYM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYM',.T.},{'02',.T.},{'NYM_NOME',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Descritivo do texto',.T.},{'Descriptivo del texto',.T.},{'Text Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYM',.T.},{'03',.T.},{'NYM_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do texto',.T.},{'Descripcion del texto',.T.},{'Text Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYM',.T.},{'04',.T.},{'NYM_TEXTO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Texto',.T.},{'Texto',.T.},{'Text',.T.},{'Texto da petição',.T.},{'Texto de la peticion',.T.},{'Petition Text',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYN',.T.},{'01',.T.},{'NYN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYN',.T.},{'02',.T.},{'NYN_NOME',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Nome Var',.T.},{'Nombre Var',.T.},{'Var Name',.T.},{'Nome da variável',.T.},{'Nombre de la variable',.T.},{'Variable Name',.T.},{'',.T.},{'J167VldNom()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYN',.T.},{'03',.T.},{'NYN_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Variável',.T.},{'Descripcion de Variable',.T.},{'Variable Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYN',.T.},{'04',.T.},{'NYN_FORM',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Fórmula Var',.T.},{'Formula Var',.T.},{'Var Formula',.T.},{'Fórmula da variável',.T.},{'Formula de la variable',.T.},{'Variable Formula',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYN',.T.},{'05',.T.},{'NYN_OBS',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observações',.T.},{'Observacione',.T.},{'Notes',.T.},{'Observações sobre fórmula',.T.},{'Observac. sobre formula',.T.},{'Formula Notes',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYO',.T.},{'01',.T.},{'NYO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYO',.T.},{'02',.T.},{'NYO_CODCON',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód. Config.',.T.},{'Cod. Config.',.T.},{'Config. Code',.T.},{'Código da Configuração',.T.},{'Codigo de Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYO',.T.},{'03',.T.},{'NYO_NOMVAR',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Variável',.T.},{'Variable',.T.},{'Variable',.T.},{'Variável',.T.},{'Variable',.T.},{'Variable',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYO',.T.},{'04',.T.},{'NYO_FLAG',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Flag de Tipo',.T.},{'Flag de Tipo',.T.},{'Type Flag',.T.},{'Flag de Tipo',.T.},{'Flag de Tipo',.T.},{'Type Flag',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Variável;2=Texto',.T.},{'1=Variable;2=Texto',.T.},{'1=Variable;2=Text',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'01',.T.},{'NYP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'02',.T.},{'NYP_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Ass Jur',.T.},{'Cod Asu Jur',.T.},{'Leg.Subj.Cd.',.T.},{'Codigo assunto juridi',.T.},{'Codigo asunto juridico',.T.},{'Legal Subject Code',.T.},{'',.T.},{"ExistCpo('NSZ',M-> NYP_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'03',.T.},{'NYP_COD',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NYP', M->NYP_CAJURI+M->NYP_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NYP','NYP_COD')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'04',.T.},{'NYP_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data do acordo',.T.},{'Fecha del acuerdo',.T.},{'Agreement Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'05',.T.},{'NYP_CMOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda',.T.},{'Moneda',.T.},{'Currency',.T.},{'Moeda Acordo',.T.},{'Moneda Acuerdo',.T.},{'Agreement Currency',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('CTO',M->NYP_CMOEDA,1).AND.(JAVLDCAMPO('NYPDETAIL','NYP_CMOEDA','CTO','CTO_BLOQ','2')))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'06',.T.},{'NYP_DMOEDA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Simb Moeda',.T.},{'Simb Moneda',.T.},{'Currency Sym',.T.},{'Simbolo da Moeda',.T.},{'Simbolo de la Moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('CTO',1,XFILIAL('CTO')+NYP->NYP_CMOEDA,'CTO_SIMB'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'07',.T.},{'NYP_VALOR',.T.},{'N',.T.},{12,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor do acordo',.T.},{'Valor del acuerdo',.T.},{'Agreement Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'08',.T.},{'NYP_CONDPG',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cond Pgto',.T.},{'Cond Pago',.T.},{'Paym. Term',.T.},{'Codigo Condicao Pgto',.T.},{'Codigo Condicion Pago',.T.},{'Payment Term Code',.T.},{'',.T.},{'Vazio().Or. ExistCpo("SE4")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SE4',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'09',.T.},{'NYP_QTPARC',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Qtde Parcela',.T.},{'Ctd Cuota',.T.},{'Amount Inst.',.T.},{'Quantidade de parcela',.T.},{'Cantidad de cuota',.T.},{'Installment amount',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'10',.T.},{'NYP_CBANCO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Banco',.T.},{'Cod Banco',.T.},{'Bank Code',.T.},{'Codigo Banco',.T.},{'Codigo Banco',.T.},{'Bank Code',.T.},{'@!',.T.},{'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SA6',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'007',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'11',.T.},{'NYP_CAGENC',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Agencia',.T.},{'Cod Agencia',.T.},{'Branch Code',.T.},{'Codigo Agencia',.T.},{'Codigo Agencia',.T.},{'Branch Code',.T.},{'@!',.T.},{'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO+M->NYP_CAGENC,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'008',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'12',.T.},{'NYP_CCONTA',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Conta',.T.},{'Cod Cuenta',.T.},{'Account Code',.T.},{'Codigo Conta',.T.},{'Codigo Cuenta',.T.},{'Account Code',.T.},{'@!',.T.},{'Vazio().or.ExistCpo("SA6",M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'009',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'13',.T.},{'NYP_DBANCO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'Nome Banco',.T.},{'Nombre Banco',.T.},{'Bank Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURSA6(NYP->NYP_CBANCO,NYP->NYP_CAGENC,NYP->NYP_CCONTA,"A6_NOME")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'14',.T.},{'NYP_DAGENC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Nome Agencia',.T.},{'Nombre Agenc',.T.},{'Branch Name',.T.},{'Nome Agencia',.T.},{'Nombre Agencia',.T.},{'Branch Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JURSA6(NYP->NYP_CBANCO,NYP->NYP_CAGENC,NYP->NYP_CCONTA,"A6_NOMEAGE")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'15',.T.},{'NYP_DATALI',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Limite',.T.},{'Fecha Limite',.T.},{'Limit Date',.T.},{'Data Limite',.T.},{'Fecha Limite',.T.},{'Limit Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'16',.T.},{'NYP_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo Acordo',.T.},{'Tipo Acuerdo',.T.},{'Agreement Type',.T.},{'',.T.},{"Vazio().Or.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Proposta;2=Contra Proposta',.T.},{'1=Propuesta;2=Contrapropuesta',.T.},{'1=Proposal;2=Counterproposal',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'17',.T.},{'NYP_REALIZ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Realizado?',.T.},{'Realizado',.T.},{'Realized?',.T.},{'Acordo Realizado?',.T.},{'Acuerdo Realizado',.T.},{'Realized Agreement',.T.},{'',.T.},{"Vazio().Or.Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'18',.T.},{'NYP_OBSERV',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'19',.T.},{'NYP_CCONT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Contato',.T.},{'Cod Contacto',.T.},{'Contract Cd.',.T.},{'Codigo Contato',.T.},{'Codigo Contacto',.T.},{'Contract Code',.T.},{'',.T.},{'ExistCpo(' + DUPLAS  + 'SU5' + DUPLAS  + ',M->NYP_CCONT) .And. (Posicione(' + SIMPLES + 'SU5' + SIMPLES + ',1,xFilial(' + SIMPLES + 'SU5' + SIMPLES + ')+M->NYP_CCONT,' + SIMPLES + 'U5_ATIVO' + SIMPLES + ') == ' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5JUR',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'20',.T.},{'NYP_DCONT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Contato',.T.},{'Nomb. Contac',.T.},{'Contact Name',.T.},{'Nome Contato',.T.},{'Nombre Contacto',.T.},{'Contact Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NYP->NYP_CCONT,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'21',.T.},{'NYP_FONE',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone Number',.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'22',.T.},{'NYP_EMAIL',.T.},{'C',.T.},{40,.T.},{0,.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'23',.T.},{'NYP_CSTATU',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Status',.T.},{'Cod Estatus',.T.},{'Status Code',.T.},{'Codigo Status',.T.},{'Codigo Estatus',.T.},{'Status Code',.T.},{'',.T.},{"Vazio().Or.(ExistCpo('NYQ',M->NYP_CSTATU,1) .And.JurVldRest('NYQ',M->NYP_CSTATU))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYQ',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'24',.T.},{'NYP_DSTATU',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Status',.T.},{'Desc Estatus',.T.},{'Status Desc.',.T.},{'Descricao Status',.T.},{'Descripcion Estatus',.T.},{'Status Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NYQ",1,XFILIAL("NYQ")+NYP->NYP_CSTATU,"NYQ_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'25',.T.},{'NYP_DATAIN',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt Inclusao',.T.},{'Fch Inclusio',.T.},{'Inc. Date',.T.},{'Data Inclusao',.T.},{'Fecha Inclusion',.T.},{'Inclusion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'26',.T.},{'NYP_USUIN',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Inclusao',.T.},{'Usu Inclusio',.T.},{'Inc. User',.T.},{'Usuario Inclusao',.T.},{'Usuario Inclusion',.T.},{'Inclusion User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'27',.T.},{'NYP_DATAAL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt alteracao',.T.},{'Fch Modific.',.T.},{'Change Date',.T.},{'Data alteracao',.T.},{'Fecha modificacion',.T.},{'Change Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DATE()',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYP',.T.},{'28',.T.},{'NYP_USUAL',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usu Alteraca',.T.},{'Usu Modific',.T.},{'Change User',.T.},{'Usuario Alteracao',.T.},{'Usuario Modificacion',.T.},{'Change User',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'USRRETNAME(__CUSERID)',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYQ',.T.},{'01',.T.},{'NYQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Suc. del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYQ',.T.},{'02',.T.},{'NYQ_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo acordo',.T.},{'Codigo acuerdo',.T.},{'Agreement Code',.T.},{'',.T.},{"ExistChav('NYQ',M->NYQ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NYQ','NYQ_COD')",.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYQ',.T.},{'03',.T.},{'NYQ_DESC',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao acordo',.T.},{'Descripcion acuerdo',.T.},{'Agreement Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYQ',.T.},{'04',.T.},{'NYQ_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo Status',.T.},{'Tipo Estatus',.T.},{'Status Type',.T.},{'',.T.},{'Vazio().Or.Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(133) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Acordo;2=Recusa;3=Proposta',.T.},{'1=Acuerdo;2=Rechazo;3=Propuesta',.T.},{'1=Agreem;2=Refusal;3=Proposal',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYR',.T.},{'01',.T.},{'NYR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYR',.T.},{'02',.T.},{'NYR_PARAM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Parâmetro',.T.},{'Parametro',.T.},{'Parameter',.T.},{'Parâmetro',.T.},{'Parametro',.T.},{'Parameter',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYR',.T.},{'03',.T.},{'NYR_DESCRI',.T.},{'C',.T.},{250,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Parâmetro',.T.},{'Descripcion Parametro',.T.},{'Parameter Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J171PDESC(NYR->NYR_PARAM),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J171PDesc(NYR->NYR_PARAM)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYR',.T.},{'04',.T.},{'NYR_CONTEU',.T.},{'C',.T.},{250,.T.},{0,.T.},{'Conteúdo',.T.},{'Contenido',.T.},{'Content',.T.},{'Conteúdo Parâmetro',.T.},{'Contenido Parametro',.T.},{'Parameter Content',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J171PCONTE(NYR->NYR_PARAM),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J171PConte(NYR->NYR_PARAM)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYR',.T.},{'05',.T.},{'NYR_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do Parâmetro',.T.},{'Tipo de Parametro',.T.},{'Parameter Type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,J171PTIPO(NYR->NYR_PARAM),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J171PTipo(NYR->NYR_PARAM)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'01',.T.},{'NYS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'02',.T.},{'NYS_CODIGO',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'@!',.T.},{"ExistChav('NYS',M->NYS_CODIGO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NYS","NYS_CODIGO")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'03',.T.},{'NYS_MODELO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Modelo',.T.},{'Modelo',.T.},{'Model',.T.},{'Modelo Origem',.T.},{'Modelo Origen',.T.},{'Source Model',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'04',.T.},{'NYS_CHAVE',.T.},{'C',.T.},{160,.T.},{0,.T.},{'Chave',.T.},{'Clave',.T.},{'Key',.T.},{'Chave Tabela',.T.},{'Clave Tabla',.T.},{'Table Key',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'05',.T.},{'NYS_OPERAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Operação',.T.},{'Operacion',.T.},{'Operation',.T.},{'Operação Realizada',.T.},{'Operacion Realizada',.T.},{'Operation Performed',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'06',.T.},{'NYS_TSTAMP',.T.},{'C',.T.},{17,.T.},{0,.T.},{'TimeStamp',.T.},{'TimeStamp',.T.},{'TimeStamp',.T.},{'TimeStamp operação',.T.},{'TimeStamp operacion',.T.},{'TimeStamp Operation',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'JurTime(.T.,.F.)',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYS',.T.},{'07',.T.},{'NYS_STATUS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Status',.T.},{'Estatus',.T.},{'Status',.T.},{'Status Sincronização',.T.},{'Estatus Sincronizacion',.T.},{'Synchronization Status',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Conclulído',.T.},{'1=Pendiente;2=Concluido',.T.},{'1=Pending;2=Completed',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYT',.T.},{'01',.T.},{'NYT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'FILIAL',.T.},{'SUCURSAL',.T.},{'System Branc',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYT',.T.},{'02',.T.},{'NYT_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Setting Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NYT","NYT_COD")',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYT',.T.},{'03',.T.},{'NYT_SISTEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sistema',.T.},{'Sistema',.T.},{'System',.T.},{'Sistema utilizado',.T.},{'Sistema utilizado',.T.},{'System used',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=System4;2=Dmate',.T.},{'1=System4;2=Dmate',.T.},{'1=System4;2=Reg.',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYT',.T.},{'04',.T.},{'NYT_IDPART',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Identif part',.T.},{'Identif part',.T.},{'Part identif',.T.},{'Identif. participante',.T.},{'Identif. participante',.T.},{"Participant's identif.",.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sigla;2=Chapa',.T.},{'1=Sigla;2=Matricula',.T.},{'1=Short;2=Plate',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYT',.T.},{'05',.T.},{'NYT_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Actvie?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'01',.T.},{'NYU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'FILIAL',.T.},{'SUCURSAL',.T.},{'BRANCH',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'02',.T.},{'NYU_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Setting Code',.T.},{'@S8',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NYU","NYU_COD")',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'03',.T.},{'NYU_CODCFG',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código Geral',.T.},{'Codigo Gener',.T.},{'General Cd',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Setting Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'04',.T.},{'NYU_CAMPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo da configuração',.T.},{'Campo de la configuracion',.T.},{'Setting Field',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Caso;2=Cliente;3=Profissional',.T.},{'1=Caso;2=Cliente;3=Profesional',.T.},{'1=Case;2=Customer;3=Professional',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'05',.T.},{'NYU_DESCR',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da configuração',.T.},{'Descripcion configuracion',.T.},{'Setting Description',.T.},{'@S50',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'06',.T.},{'NYU_ARQUI',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Arquivo',.T.},{'Archivo',.T.},{'File',.T.},{'Arquivo',.T.},{'Archivo',.T.},{'File',.T.},{'@S80',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'07',.T.},{'NYU_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYU',.T.},{'08',.T.},{'NYU_SQL',.T.},{'M',.T.},{10,.T.},{0,.T.},{'SQL',.T.},{'SQL',.T.},{'SQL',.T.},{'Instrução SQL',.T.},{'Instruccion SQL',.T.},{'SQL Instruction',.T.},{'',.T.},{'AvaliaQry(M->NYU_SQL)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'01',.T.},{'NYV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'FILIAL',.T.},{'SUCURSAL',.T.},{'BRANCH',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'02',.T.},{'NYV_CODCFG',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Setting Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'03',.T.},{'NYV_TIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo despesa',.T.},{'Tipo gasto',.T.},{'Exp Type',.T.},{'Tipo de despesa',.T.},{'Tipo de gasto',.T.},{'Expense Type',.T.},{'',.T.},{'Vazio().Or.(ExistCpo(' + SIMPLES + 'NRH' + SIMPLES + ',M->NYV_TIPO,1).AND.JA029VLATI(' + DUPLAS  + 'NRH' + DUPLAS  + ',' + DUPLAS  + 'NRH_ATIVO' + DUPLAS  + ',M->NYV_TIPO))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'04',.T.},{'NYV_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tp desp',.T.},{'Desc tp gast',.T.},{'Exp Type Dsc',.T.},{'Descrição tipo de despesa',.T.},{'Descripcion tipo de gasto',.T.},{'Expense type description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("NRH", 1, XFILIAL("NRH")+NYV->NYV_TIPO, "NRH_DESC"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'05',.T.},{'NYV_DIAIMP',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Diret. Impor',.T.},{'Direct. Impo',.T.},{'Dircty Imprt',.T.},{'Diretório a importar',.T.},{'Directorio a importar',.T.},{'Import directory',.T.},{'@S80',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'06',.T.},{'NYV_ARQIMP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Arq. a Impor',.T.},{'Arq. por Imp',.T.},{'File import',.T.},{'Arquivo a importar',.T.},{'Archivo por importar',.T.},{'File to import',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'07',.T.},{'NYV_ARQERR',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Arq c/ Erros',.T.},{'Arc c/ Erro.',.T.},{'File w/ errs',.T.},{'Arquivo com erros',.T.},{'Archivo de errores',.T.},{'File with errors',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'08',.T.},{'NYV_DIRIMP',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Dir importa',.T.},{'Dir importa',.T.},{'Dircrt Imprt',.T.},{'Diretório importados',.T.},{'Directorios importados',.T.},{'Directory imported',.T.},{'@S80',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'09',.T.},{'NYV_PICTDT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Formato data',.T.},{'Formato fch',.T.},{'Date Format',.T.},{'Formato da data',.T.},{'Formato de la fecha',.T.},{'Date Format',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'10',.T.},{'NYV_TAXA',.T.},{'N',.T.},{12,.T.},{0,.T.},{'% Taxa adm',.T.},{'% Tasa adm',.T.},{'% Adm Fee',.T.},{'% Taxa administrativa',.T.},{'% Tasa administrativa',.T.},{'% Administrative Fee',.T.},{'@E 999,999,999,999',.T.},{'Positivo() .And. M->NYV_TAXA <= 100',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'11',.T.},{'NYV_INICLI',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início Clien',.T.},{'Clie. inici.',.T.},{'Cstmr Start',.T.},{'Início Cliente',.T.},{'Cliente inicial',.T.},{'Customer start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'12',.T.},{'NYV_FIMCLI',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim cliente',.T.},{'Cliente fin.',.T.},{'Customer End',.T.},{'Fim cliente',.T.},{'Cliente final',.T.},{'Customer end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'13',.T.},{'NYV_INILOJ',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início loja',.T.},{'Inicio tiend',.T.},{'Unit Start',.T.},{'Início loja',.T.},{'Tienda inicial',.T.},{'Unit start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'14',.T.},{'NYV_FIMLOJ',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim loja',.T.},{'Tienda final',.T.},{'Store end',.T.},{'Fim loja',.T.},{'Tienda final',.T.},{'Unit end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'15',.T.},{'NYV_INICAS',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início caso',.T.},{'Caso inicial',.T.},{'Start case',.T.},{'Início caso',.T.},{'Caso inicial',.T.},{'Case start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'16',.T.},{'NYV_FIMCAS',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim caso',.T.},{'Final caso',.T.},{'Case End',.T.},{'Fim caso',.T.},{'Final caso',.T.},{'Case end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'17',.T.},{'NYV_INISIG',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início sigla',.T.},{'Inicio sigla',.T.},{'Accronym St',.T.},{'Início sigla',.T.},{'Inicio sigla',.T.},{'Accronym start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'18',.T.},{'NYV_FIMSIG',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim sigla',.T.},{'Sigla final',.T.},{'Accronym end',.T.},{'Fim sigla',.T.},{'Sigla final',.T.},{'Accronym end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'19',.T.},{'NYV_INIRAM',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início ramal',.T.},{'Inicio ramal',.T.},{'Extsn Start',.T.},{'Início ramal',.T.},{'Extension inicial',.T.},{'Extension start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'20',.T.},{'NYV_FIMRAM',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim ramal',.T.},{'Exten. final',.T.},{'Extensn end',.T.},{'Fim ramal',.T.},{'Extension final',.T.},{'Extension end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'21',.T.},{'NYV_INITEL',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início fone',.T.},{'Inicio tel',.T.},{'Phone Start',.T.},{'Início fone',.T.},{'Inicio tel',.T.},{'Phone start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'22',.T.},{'NYV_FIMTEL',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim fone',.T.},{'Telef. final',.T.},{'Phone end',.T.},{'Fim fone',.T.},{'Telefono final',.T.},{'Phone end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'23',.T.},{'NYV_INIDTA',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início data',.T.},{'Fecha inici.',.T.},{'Start Date',.T.},{'Início data',.T.},{'Fecha final',.T.},{'Date start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'24',.T.},{'NYV_FIMDTA',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim data',.T.},{'Fin fecha',.T.},{'Date end',.T.},{'Fim data',.T.},{'Fecha final',.T.},{'Date end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'25',.T.},{'NYV_INIVAL',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início valor',.T.},{'Inicio valor',.T.},{'Value St',.T.},{'Início valor',.T.},{'Inicio valor',.T.},{'Value start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'26',.T.},{'NYV_FIMVAL',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim valor',.T.},{'Valor final',.T.},{'Value end',.T.},{'Fim valor',.T.},{'Valor final',.T.},{'Value end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'27',.T.},{'NYV_INIHOR',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início hora',.T.},{'Inicio hora',.T.},{'Time Start',.T.},{'Início hora',.T.},{'Hora inicial',.T.},{'Time start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'28',.T.},{'NYV_FIMHOR',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim hora',.T.},{'Hora final',.T.},{'Time end',.T.},{'Fim hora',.T.},{'Hora final',.T.},{'Time end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'29',.T.},{'NYV_INIDES',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início desc',.T.},{'Desc. inici.',.T.},{'Desc Start',.T.},{'Início descrição',.T.},{'Descripcion final',.T.},{'Description start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'30',.T.},{'NYV_FIMDES',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim desc',.T.},{'Fin desc',.T.},{'Desc end',.T.},{'Fim descrição',.T.},{'Descripcion final',.T.},{'Description end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'31',.T.},{'NYV_INIESC',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início escr',.T.},{'Inicio ofi',.T.},{'Office St',.T.},{'Início escritório',.T.},{'Oficina inicial',.T.},{'Office start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'32',.T.},{'NYV_FIMESC',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim escrit.',.T.},{'Oficina fin.',.T.},{'Office end',.T.},{'Fim escritório',.T.},{'Oficina final',.T.},{'Office end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'33',.T.},{'NYV_INIQTD',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início qtde',.T.},{'Inicio ctd',.T.},{'Amt Start',.T.},{'Início quantidade',.T.},{'Cantidad inicial',.T.},{'Amount start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'34',.T.},{'NYV_FIMQTD',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim qtde',.T.},{'Ctd. final',.T.},{'Amt end',.T.},{'Fim quantidade',.T.},{'Cantidad final',.T.},{'Amount end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'35',.T.},{'NYV_INITPD',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início tipo',.T.},{'Inicio tipo',.T.},{'Type Start',.T.},{'Início tipo de despesa',.T.},{'Inicio tipo de gasto',.T.},{'Expense type start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'36',.T.},{'NYV_FIMTPD',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim tipo',.T.},{'Tipo final',.T.},{'Type end',.T.},{'Fim tipo de despesa',.T.},{'Tipo de gasto final',.T.},{'Expense type end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'37',.T.},{'NYV_INIDUR',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Início dura',.T.},{'Durac. inici',.T.},{'Duration St',.T.},{'Início duração telefônica',.T.},{'Duracion telefonica final',.T.},{'Telephone duration start',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYV',.T.},{'38',.T.},{'NYV_FIMDUR',.T.},{'N',.T.},{12,.T.},{0,.T.},{'Fim dura',.T.},{'Dura. final',.T.},{'Duration end',.T.},{'Fim duração telefônica',.T.},{'Duracion telefonica final',.T.},{'Telephone duration end',.T.},{'@E 999999999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'01',.T.},{'NYW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'02',.T.},{'NYW_COD',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NYW", "NYW_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'03',.T.},{'NYW_DATA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Data hora',.T.},{'Fecha hora',.T.},{'Time Date',.T.},{'Data e hora do arquivo',.T.},{'Fecha y hora del archivo',.T.},{'Date and time of file',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'04',.T.},{'NYW_TIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo desp',.T.},{'Tipo gasto',.T.},{'Exp Type',.T.},{'Tipo da despesa',.T.},{'Tipo de gasto',.T.},{'Expense type',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'05',.T.},{'NYW_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tp desp',.T.},{'Desc tp gast',.T.},{'Exp Type Dsc',.T.},{'Descrição tipo de despesa',.T.},{'Descripcion tipo gasto',.T.},{'Expense type description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("NRH", 1, XFILIAL("NRH")+NYW->NYW_TIPO, "NRH_DESC"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYW',.T.},{'06',.T.},{'NYW_ARQUI',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome arquivo',.T.},{'Nombre archi',.T.},{'File Name',.T.},{'Nome do arquivo importado',.T.},{'Nombre del archivo import',.T.},{'Import file name',.T.},{'@S80',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'01',.T.},{'NYX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'02',.T.},{'NYX_CODARQ',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Código arq',.T.},{'Codigo arc',.T.},{'File Code',.T.},{'Código arquivo',.T.},{'Codigo archivo',.T.},{'File code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'03',.T.},{'NYX_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código seq',.T.},{'Codigo sec',.T.},{'Seq Code',.T.},{'Código sequencial',.T.},{'Codigo secuencial',.T.},{'Sequential code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'04',.T.},{'NYX_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data da despesa',.T.},{'Fecha del gasto',.T.},{'Expense date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'05',.T.},{'NYX_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Customer',.T.},{'Código do cliente',.T.},{'Codigo del cliente',.T.},{'Customer code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'001',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'06',.T.},{'NYX_CLOJA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.},{'Loja',.T.},{'Tienda',.T.},{'Unit',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'002',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'07',.T.},{'NYX_CCASO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Caso',.T.},{'Caso',.T.},{'Case',.T.},{'Caso',.T.},{'Caso',.T.},{'Case',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'036',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'08',.T.},{'NYX_MOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda',.T.},{'Moneda',.T.},{'Currency',.T.},{'Código da moeda',.T.},{'Codigo de la moneda',.T.},{'Currency code',.T.},{'',.T.},{'ExistCpo("CTO", M->NYX_MOEDA, 1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'09',.T.},{'NYX_VALOR',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Valor Desp',.T.},{'Valor Gasto',.T.},{'ExpenseValue',.T.},{'Valor da despesa',.T.},{'Valor del gasto',.T.},{'Expense value',.T.},{'@E 9,999,999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'10',.T.},{'NYX_TPDESP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo Despesa',.T.},{'Tipo Gasto',.T.},{'Expense Type',.T.},{'Código do tipo despesa',.T.},{'Codigo del tipo gasto',.T.},{'Expense týpe code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'11',.T.},{'NYX_QTDE',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Amount',.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Amount',.T.},{'@E 999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'12',.T.},{'NYX_SIGLA',.T.},{'C',.T.},{16,.T.},{0,.T.},{'Sigla Partic',.T.},{'Sigla Partic',.T.},{'Empl. Accr.',.T.},{'Sigla participante',.T.},{'Sigla participante',.T.},{'Employee accronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'13',.T.},{'NYX_DESCR',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Despesa',.T.},{'Descripcion del Gasto',.T.},{'Expense description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'14',.T.},{'NYX_DESP',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Cód Despesa',.T.},{'Cod Gasto',.T.},{'Exp Code',.T.},{'Código da despesa',.T.},{'Codigo del gasto',.T.},{'Expense code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'15',.T.},{'NYX_RAMAL',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Ramal',.T.},{'Ramal',.T.},{'Expension',.T.},{'Número do ramal',.T.},{'Numero de extension',.T.},{'Extension No.',.T.},{'@E 9,999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'16',.T.},{'NYX_TELEFO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No.',.T.},{'Número do telefone',.T.},{'Numero del telefono',.T.},{'Phone No.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'17',.T.},{'NYX_DURTEL',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Tempo Liga',.T.},{'Tiempo Llama',.T.},{'Time On',.T.},{'Tempo da Ligação em Seg',.T.},{'Tiempo de Llamada en Seg',.T.},{'Call Time in Secs',.T.},{'@E 9,999,999,999,999,999',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'18',.T.},{'NYX_ESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Escritório',.T.},{'Oficina',.T.},{'Office',.T.},{'Código do escritório',.T.},{'Codigo de la oficina',.T.},{'Office code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'19',.T.},{'NYX_TAXA',.T.},{'N',.T.},{12,.T.},{0,.T.},{'% Taxa Adm',.T.},{'% Tasa Adm',.T.},{'% Adm Fee',.T.},{'% Taxa administrativa',.T.},{'% Tasa administrativa',.T.},{'% Administrative fee',.T.},{'@E 999,999,999,999',.T.},{'Positivo() .AND. M->NYX_TAXA <= 100',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYX',.T.},{'20',.T.},{'NYX_DESCR1',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descr Real',.T.},{'Descr Real',.T.},{'Real Desc',.T.},{'Descrição real arquivo',.T.},{'Descripcion real archivo',.T.},{'Description real file',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'01',.T.},{'NYY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do sistema',.T.},{'Sucursal del sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'02',.T.},{'NYY_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NYY',M->NYY_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'GETSXENUM("NYY","NYY_COD")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'03',.T.},{'NYY_CODCFG',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód. Config.',.T.},{'Cod. Config.',.T.},{'Setting Cd',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Setting Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NYV',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'IsInCallStack("JURA029")',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'04',.T.},{'NYY_TIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Tipo despesa',.T.},{'Tipo gasto',.T.},{'Exp. Type',.T.},{'Tipo de despesa',.T.},{'Tipo de gasto',.T.},{'Expense type',.T.},{'',.T.},{'Vazio() .Or. (ExistCpo(' + SIMPLES + 'NRH' + SIMPLES + ',M->NYY_TIPO,1).AND.JA029VLATI(' + DUPLAS  + 'NRH' + DUPLAS  + ',' + DUPLAS  + 'NRH_ATIVO' + DUPLAS  + ',M->NYY_TIPO))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRHRO',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'05',.T.},{'NYY_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc tp desp',.T.},{'Desc tp gast',.T.},{'Exp Ty Desc',.T.},{'Descrição tipo de despesa',.T.},{'Descripcion tipo de gasto',.T.},{'Expense type description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(! INCLUI, POSICIONE("NRH", 1, XFILIAL("NRH")+NYY->NYY_TIPO, "NRH_DESC"), "")',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'06',.T.},{'NYY_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód idioma',.T.},{'Cod idioma',.T.},{'Lguage Code',.T.},{'Código do idioma',.T.},{'Codigo del idioma',.T.},{'Language code',.T.},{'',.T.},{"ExistCpo('NR1',M->NYY_CIDIOM,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'07',.T.},{'NYY_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc idioma',.T.},{'Desc idioma',.T.},{'Lguage Desc',.T.},{'Descrição do idioma',.T.},{'Descripcion del  idioma',.T.},{'Language description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NYY->NYY_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NYY',.T.},{'08',.T.},{'NYY_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do idioma',.T.},{'Descripcion del idioma',.T.},{'Language description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"[DESCRICAO]"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NX0','1','NX0_FILIAL+NX0_COD+NX0_SITUAC','Cód Pré-Fat + Situação','Cod Fact Pre + Situacion','PF Inv. Code + Status','S','','','S'} )
aAdd( aSIX, {'NX0','2','NX0_FILIAL+NX0_CCONTR','Cód Contrato','Cod Contrato','Contract Cd','S','','','S'} )
aAdd( aSIX, {'NX0','3','NX0_FILIAL+NX0_CCLIEN+NX0_CLOJA','Cód Cliente + Cód Loja','Cod Cliente + Cod Tienda','Client Code + Store Code','S','','','S'} )
aAdd( aSIX, {'NX0','4','NX0_FILIAL+NX0_CGRUPO+NX0_CCLIEN+NX0_CLOJA','Cód Grupo + Cód Cliente + Cód Loja','Cod Grupo + Cod Cliente + Cod Tienda','Group Code + Client Code + Store Code','S','','','S'} )
aAdd( aSIX, {'NX1','1','NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO','Codigo Pre + Cód Cliente + Cód Loja + Cod Contrato + Cód Caso','Codigo Pre + Cod Cliente + Cod Tienda + Cod Contrato + Cod Caso','PF Inv Cd + Client Code + Store Code + Contract Cd + Case Code','S','','','S'} )
aAdd( aSIX, {'NX1','2','NX1_FILIAL+NX1_CCLIEN+NX1_CLOJA+NX1_CCASO','Cód Cliente + Cód Loja + Cód Caso','Cod Cliente + Cod Tienda + Cod Caso','Client Code + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NX1','3','NX1_FILIAL+NX1_CPREFT+NX1_CCONTR+NX1_CCLIEN+NX1_CLOJA+NX1_CCASO','Codigo Pre + Cod Contrato + Cód Cliente + Cód Loja + Cód Caso','Codigo Pre + Cod Contrato + Cod Cliente + Cod Tienda + Cod Caso','PF Inv Cd + Contract Cd + Client Code + Store Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NX1','4','NX1_FILIAL+NX1_CPREFT+NX1_CCONTR+NX1_CCASO','Codigo Pre + Cod Contrato + Cód Caso','Codigo Pre + Cod Contrato + Cod Caso','PF Inv Cd + Contract Cd + Case Code','S','','','S'} )
aAdd( aSIX, {'NX2','1','NX2_FILIAL+NX2_CPREFT+NX2_CPART+NX2_CCLIEN+NX2_CLOJA+NX2_CCONTR+NX2_CCASO+NX2_CODSEQ','Cod Pre-Fat + Cod Part + Cod Cliente + Cod Loja + Cod Contrato + Cod C','Cod Pre-Fact + Cod Part + Cod Cliente + Cod Tienda + Cod Contrato + Co','PF Inv Code + Part Code + Client Code + Store Code + Contract Cd + Cas','S','','','S'} )
aAdd( aSIX, {'NX3','1','NX3_FILIAL+NX3_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NX4','1','NX4_FILIAL+NX4_COD','Cod Hist Cob','Cod Hist Cob','Col.Hist.Cd.','S','','','S'} )
aAdd( aSIX, {'NX4','2','NX4_FILIAL+NX4_CPREFT','Cod Pre-Fat','Cod Pre-Fact','PF Inv Code','S','','','S'} )
aAdd( aSIX, {'NX5','1','NX5_FILIAL+NX5_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NX5','2','NX5_FILIAL+NX5_CODUSR','Cód Usuário','Cod Usuario','User Code','S','','','S'} )
aAdd( aSIX, {'NX5','3','NX5_FILIAL+NX5_CGRPCL+NX5_CCLIEN+NX5_CLOJA','Cód grp cli + Cód. Cliente + Cód Loja','Cod grp cli + Cod. Cliente + Cod Tienda','Cli Grp Cd + Client Code + Store Code','S','','','S'} )
aAdd( aSIX, {'NX6','1','NX6_FILIAL+NX6_CFILA+NX6_CMOEDA','Cód. Fila + Cód. Moeda','Cod. Fila + Cod. Moneda','Queue Code + Currency Cd.','S','','','N'} )
aAdd( aSIX, {'NX7','1','NX7_FILIAL+NX7_CFILA+NX7_CCLIEN+NX7_CLOJA+NX7_CCASO','Cód Fila + Cód Cliente + Cód Loja + Cód Caso','Cod Fila + Cod Cliente + Cod Tienda + Cod. Causa','Queue Code + Customer Cd + Store Code + Case Code','S','','','N'} )
aAdd( aSIX, {'NX8','1','NX8_FILIAL+NX8_CPREFT+NX8_CCONTR','Cód. Pré-fat + Cód Contrato','Cod. Prefact + Cod Contrato','PF Inv. Code + Contract Cd','S','','','N'} )
aAdd( aSIX, {'NX9','1','NX9_FILIAL+NX9_CCLIEN+NX9_CFTADC+NX9_CLOJA+NX9_CCONTR+NX9_CODUSR','Cod. Cliente + Cod Fat Adic + Cod Loja + Cod Contrato + Cod Usuario','Cod. Cliente + Cod Fact Adi + Cod Tienda + Cod Contrato + Cod Usuario','Client Code + Add Inv Code + Store Code + Contract Cd + User Code','S','','','S'} )
aAdd( aSIX, {'NXA','1','NXA_FILIAL+NXA_CESCR+NXA_COD','Cód. Escrit. + Cód. Fatura','Cod. Ofic. + Cod. Factura','Firm Code + Invoice Code','S','','','S'} )
aAdd( aSIX, {'NXA','2','NXA_FILIAL+NXA_SITUAC','Situação','Situacion','Status','S','','','S'} )
aAdd( aSIX, {'NXA','3','NXA_FILIAL+NXA_CESCR+NXA_TIPO','Cód. Escrit. + Tipo','Cod. Ofic. + Tipo','Firm Code + Type','S','','','N'} )
aAdd( aSIX, {'NXA','4','NXA_FILIAL+DTOS(NXA_DTEMI)','Data Emissão','Fch Emision','Issue Date','S','','','S'} )
aAdd( aSIX, {'NXA','5','NXA_FILIAL+NXA_COD','Cód. Fatura','Cod. Factura','Invoice Code','S','','','S'} )
aAdd( aSIX, {'NXA','6','NXA_FILIAL+NXA_CGRPCL+NXA_CCLIEN+NXA_CLOJA','Cód grp cli + Cód. Cliente + Cód Loja','Cod grp cli + Cod. Cliente + Cod Tienda','Cli Grp Cd + Client Code + Store Code','S','','','S'} )
aAdd( aSIX, {'NXA','7','NXA_FILIAL+NXA_TIPO','Tipo','Tipo','Type','S','','','N'} )
aAdd( aSIX, {'NXB','1','NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCLIEN+NXB_CLOJA+NXB_CCONTR','Cód. Escrit. + Cód. Fatura + Cód. Cliente + Cód Loja + Cód Contrato','Cod. Ofic. + Cod. Factura + Cod. Cliente + Cod Tienda + Cod Contrato','Firm Code + Invoice Code + Client Code + Store Code + Contract Cod','S','','','S'} )
aAdd( aSIX, {'NXB','2','NXB_FILIAL+NXB_CESCR+NXB_CFATUR','Cód. Escrit. + Cód. Fatura','Cod. Ofic. + Cod. Factura','Firm Code + Invoice Code','S','','','S'} )
aAdd( aSIX, {'NXB','3','NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCONTR','Cód. Escrit. + Cód. Fatura + Cód Contrato','Cod. Ofic. + Cod. Factura + Cod Contrato','Firm Code + Invoice Code + Contract Cod','S','','','N'} )
aAdd( aSIX, {'NXC','1','NXC_FILIAL+NXC_CESCR+NXC_CFATUR+NXC_CCLIEN+NXC_CLOJA+NXC_CCONTR+NXC_CCASO','Cód. Escrit. + Cód Fatura + Cód. Cliente + Cód Loja + Cód Contrato + C','Cod. Ofic. + Cod Factura + Cod. Cliente + Cod Tienda + Cod Contrato +','Firm Code + Incoice Code + Client Code + Store Code + Contract Cd + Ca','S','','','S'} )
aAdd( aSIX, {'NXC','2','NXC_FILIAL+NXC_CCLIEN+NXC_CLOJA+NXC_CCONTR+NXC_CCASO','Cód. Cliente + Cód Loja + Cód Contrato + Cód. Caso','Cod. Cliente + Cod Tienda + Cod Contrato + Cod. Caso','Client Code + Store Code + Contract Cd + Case Code','S','','','S'} )
aAdd( aSIX, {'NXC','3','NXC_FILIAL+NXC_CESCR+NXC_CFATUR+NXC_CCONTR+NXC_CCLIEN+NXC_CLOJA+NXC_CCASO','Cód. Escrit. + Cód Fatura + Cód Contrato + Cód. Cliente + Cód Loja + C','Cod. Ofic. + Cod Factura + Cod Contrato + Cod. Cliente + Cod Tienda +','Firm Code + Incoice Code + Contract Cd + Client Code + Store Code + Ca','S','','','S'} )
aAdd( aSIX, {'NXD','1','NXD_FILIAL+NXD_CFATUR+NXD_CESCR','Cod. Fatura + Cod. Escrit.','Cod Factura + Cod Oficina','Invoice Code + Firm Code','S','','','S'} )
aAdd( aSIX, {'NXD','2','NXD_FILIAL+NXD_CFATUR+NXD_CESCR+NXD_CCLIEN+NXD_CLOJA+NXD_CCASO+NXD_CPART+NXD_CSEQ','Cod. Fatura + Cod. Escrit. + Cod. Cliente + Cod Loja + Cod. Caso + Cod','Cod Factura + Cod Oficina + Cod. Cliente + Cod Tienda + Cod. Caso + Co','Invoice Code + Firm Code + Client Code + Store Code + Case Code + Part','S','','','S'} )
aAdd( aSIX, {'NXD','3','NXD_FILIAL+NXD_CFATUR+NXD_CESCR+NXD_CCONTR+NXD_CCLIEN+NXD_CLOJA+NXD_CCASO+NXD_CPART+NXD_CSEQ','Cod. Fatura + Cod. Escrit. + Cód Contrato + Cod. Cliente + Cod Loja +','Cod Factura + Cod Oficina + Cod Contrato + Cod. Cliente + Cod Tienda +','Invoice Code + Firm Code + Contr.Code + Client Code + Store Code + Cas','S','','','N'} )
aAdd( aSIX, {'NXE','1','NXE_FILIAL+NXE_CFATUR+NXE_CESCR','Cód. Fatura + Cód Escrit F','Cod. Factura + Cod Ofic. F.','Invoice Code + Inv Off Cd','S','','','S'} )
aAdd( aSIX, {'NXE','2','NXE_FILIAL+NXE_CFATUR','Cód. Fatura','Cod. Factura','Invoice Code','S','','','S'} )
aAdd( aSIX, {'NXE','3','NXE_FILIAL+NXE_CESCR','Cód Escrit F','Cod Ofic. F.','Inv Off Cd','S','','','S'} )
aAdd( aSIX, {'NXE','4','NXE_FILIAL+NXE_CCLIEN','Cód. Cliente','Cod. Cliente','Customer Cd','S','','','S'} )
aAdd( aSIX, {'NXE','5','NXE_FILIAL+NXE_CLOJA','Cód Loja','Cod Tienda','Store Code','S','','','S'} )
aAdd( aSIX, {'NXE','6','NXE_FILIAL+NXE_CCASO','Cód. Caso','Cod. Caso','Case Code','S','','','S'} )
aAdd( aSIX, {'NXF','1','NXF_FILIAL+NXF_COD+NXF_CMOEDA','Código Seq + Cód. Moeda','Codigo Sec + Cod. Moneda','Seq Code + Currency Cod','S','','','N'} )
aAdd( aSIX, {'NXF','2','NXF_FILIAL+NXF_CFATUR+NXF_CESCR+NXF_CMOEDA','Cód. Fatura + Cód. Escrit + Cód. Moeda','Cod. Factura + Cod. Escrit + Cod. Moneda','Invoice Code + Office Code + Currency Cod','S','','','N'} )
aAdd( aSIX, {'NXG','1','NXG_FILIAL+NXG_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NXG','2','NXG_FILIAL+NXG_CPREFT+NXG_CLIPG+NXG_LOJAPG+NXG_CFATAD','Pre-fatura + Cod Cli Paga + Cód Loja Pag + Cód Fat Adic','Pre-factura + Cod Cli Paga + Cod Tienda P + Cod Fact Ad.','Pro Forma In + Pay Cli Cd + Payer St. Cd + Add Inv Cd','S','','','N'} )
aAdd( aSIX, {'NXG','3','NXG_FILIAL+NXG_FILA+NXG_CPREFT','Cód Fila + Pre-fatura','Cod Fila + Pre-factura','Queue Code + Pro Forma In','S','','','N'} )
aAdd( aSIX, {'NXG','4','NXG_FILIAL+NXG_CFATAD','Cód Fat Adic','Cod Fact Ad.','Add Inv Cd','S','','','N'} )
aAdd( aSIX, {'NXG','5','NXG_FILIAL+NXG_CESCR+NXG_CFATUR+NXG_CWO','Cód. Escrit. + Cód. Fatura + Cód WO','Cod. Oficina + Cod. Factura + Cod WO','Office Code + Invoice Code + WO Code','S','','','N'} )
aAdd( aSIX, {'NXH','1','NXH_FILIAL+NXH_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXI','1','NXI_FILIAL+NXI_CPROT','Cód Protocol','Cod Protocol','Protocol Cd.','S','','','N'} )
aAdd( aSIX, {'NXI','2','NXI_FILIAL+NXI_CFAT','Cód Fatura','Cod Fatura','Invoice Code','S','','','S'} )
aAdd( aSIX, {'NXJ','1','NXJ_FILIAL+NXJ_CPROT+NXJ_COD','Cód Protocol + Código Via','Cod Protocol + Codigo copia','ProtocolCode + Copy Code','S','','','S'} )
aAdd( aSIX, {'NXK','1','NXK_FILIAL+NXK_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXK','2','NXK_FILIAL+NXK_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NXL','1','NXL_FILIAL+NXL_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXL','2','NXL_FILIAL+NXL_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NXL','3','NXL_FILIAL+NXL_CDEPAR+NXL_CIDIOM','Cod Des Parc + Cód Idioma','Cod Des Cuot + Cod Idioma','I.Des.Code + Lang Code','S','','','N'} )
aAdd( aSIX, {'NXM','1','NXM_FILIAL+NXM_CESCR+NXM_CFATUR+STR(NXM_ORDEM)','Cód Esc Fat + Cód. Fatura + Ordem','Cod Ofic Fac + Cod. Factura + Orden','Inv Off Code + Invoice Code + Order','S','','','S'} )
aAdd( aSIX, {'NXM','2','NXM_FILIAL+NXM_NOMARQ','Nome Arquivo','Nomb Archivo','File Name','S','','','S'} )
aAdd( aSIX, {'NXM','3','NXM_FILIAL+NXM_NOMORI','Nome Fisico','Nomb Fisico','Physical Nam','S','','','N'} )
aAdd( aSIX, {'NXN','1','NXN_FILIAL+NXN_CDOC+NXN_COD','Cód Padrão + Código','Cod Estandar + Codigo','Default Code + Code','S','','','S'} )
aAdd( aSIX, {'NXN','2','NXN_FILIAL+NXN_CDOC+NXN_CSRVTB','Cód Padrão + Cód Tabl','Cod Estandar + Cod Estip.','Default Code + Fixed Code','S','','','S'} )
aAdd( aSIX, {'NXO','1','NXO_FILIAL+NXO_CDOC+NXO_COD','Cód padrão + Código','Cod. Estand. + Codigo','Default Code + Code','S','','','S'} )
aAdd( aSIX, {'NXO','2','NXO_FILIAL+NXO_CDOC+NXO_CSRVTB+NXO_CSRVTJ','Cód padrão + Cód Tab Ebil + Cód tab jur','Cod. Estand. + Cod Tab Ebil + Cod tab jur','Default Code + Ebil Fix Cd + Leg Fix Code','S','','','S'} )
aAdd( aSIX, {'NXO','3','NXO_FILIAL+NXO_CDOC+NXO_CSRVTJ','Cód padrão + Cód tab jur','Cod. Estand. + Cod tab jur','Default Code + Leg Fix Code','S','','','S'} )
aAdd( aSIX, {'NXP','1','NXP_FILIAL+NXP_CJCONT+NXP_CLIPG+NXP_LOJAPG','Cód Junção + Cliente Pag. + Loja Pag.','Cód.Junta + Cliente Pag. + Tienda Pagan','JunctionCode + Pay.Customer + Paying Store','S','','','N'} )
aAdd( aSIX, {'NXP','2','NXP_FILIAL+NXP_CCONTR+NXP_CLIPG+NXP_LOJAPG','Cod Contrato + Cliente Pag. + Loja Pag.','Cod Contrato + Cliente Pag. + Tienda Pagan','Contract Cd. + Pay.Customer + Paying Store','S','','','N'} )
aAdd( aSIX, {'NXQ','1','NXQ_FILIAL+NXQ_ANOMES+NXQ_CMOEDA','Ano-mês + Cód. Moeda','Ano-mes + Cod. Moneda','Year-month + Currency Cd','S','','','S'} )
aAdd( aSIX, {'NXR','1','NXR_FILIAL+NXR_CPREFT+NXR_CMOEDA','Cod PréFat + Cód Moeda','Cod Prefact + Cod Moneda','PF Inv. Cd + Curr. Code','S','','','S'} )
aAdd( aSIX, {'NXT','1','NXT_FILIAL+NXT_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXT','2','NXT_FILIAL+NXT_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NXU','1','NXU_FILIAL+NXU_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXU','2','NXU_FILIAL+NXU_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NXV','1','NXV_FILIAL+NXV_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXV','2','NXV_FILIAL+NXV_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NXW','1','NXW_FILIAL+NXW_COD','Codigo','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NXW','2','NXW_FILIAL+NXW_CODCR+NXW_LOJACR','Cod Corres + Loja Corres','Cod Corres + Tda Corres','Corr Code + Corresp Stor','S','','','N'} )
aAdd( aSIX, {'NXW','3','NXW_FILIAL+NXW_NOTA','Cód. Nota','Cod. Fact','NoteCode','S','','','N'} )
aAdd( aSIX, {'NXX','1','NXX_FILIAL+NXX_CAJURO+NXX_CAJURD','Cod Origem + Cod Destino','Cod Origen + Cod Destino','Src Code + Target Cd','S','','','S'} )
aAdd( aSIX, {'NXY','1','NXY_FILIAL+NXY_CAJURI','Cod Ass Jur','Cod As Jur','Leg Sub Cod','S','','','S'} )
aAdd( aSIX, {'NXY','2','NXY_FILIAL+NXY_COD+NXY_CAJURI','Codigo + Cod Ass Jur','Codigo + Cod As Jur','Code + Leg Sub Cod','S','','','S'} )
aAdd( aSIX, {'NXZ','1','NXZ_FILIAL+NXZ_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NXZ','2','NXZ_FILIAL+NXZ_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY0','1','NY0_FILIAL+NY0_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY0','2','NY0_FILIAL+NY0_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY1','1','NY1_FILIAL+NY1_CCLIEN+NY1_CLOJA+NY1_CCASO','Cód Cliente + Cód Loja + Cód Caso','Cod Cliente + Cod Tienda + Cod. Causa','Customer Cd + Store Code + Case Code','S','','','S'} )
aAdd( aSIX, {'NY1','2','NY1_FILIAL+NY1_CCASO','Cód Caso','Cod. Causa','Case Code','S','','','S'} )
aAdd( aSIX, {'NY2','1','NY2_FILIAL+NY2_CCONF+NY2_CGRUP','Cod. Config + Cod. Grupo','Cod. Config + Cod. Grupo','Config. Cd. + Group Cd.','S','','','S'} )
aAdd( aSIX, {'NY3','1','NY3_FILIAL+NY3_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY3','3','NY3_FILIAL+NY3_CLOC3N+NY3_COD','Cod 3o.Nivel + Código','Cod 3º Nivel + Codigo','3rd Level Cd + Code','S','','','S'} )
aAdd( aSIX, {'NY4','1','NY4_FILIAL+NY4_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY4','2','NY4_FILIAL+NY4_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY5','1','NY5_FILIAL+NY5_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY5','2','NY5_FILIAL+NY5_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY6','1','NY6_FILIAL+NY6_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY6','2','NY6_FILIAL+NY6_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY7','1','NY7_FILIAL+NY7_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY7','2','NY7_FILIAL+NY7_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY8','1','NY8_FILIAL+NY8_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY8','2','NY8_FILIAL+NY8_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NY9','1','NY9_FILIAL+NY9_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NY9','2','NY9_FILIAL+NY9_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NYA','1','NYA_FILIAL+NYA_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYA','2','NYA_FILIAL+NYA_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NYB','1','NYB_FILIAL+NYB_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYB','2','NYB_FILIAL+NYB_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NYC','1','NYC_FILIAL+NYC_CTPASJ+NYC_TABELA','Cód Tipo + Tabela','Cod Tipo + Tabla','Type Code + Table','S','','','N'} )
aAdd( aSIX, {'NYD','1','NYD_FILIAL+NYD_CTPASJ+NYD_CAMPO','Cód Tipo + Campo','Cod Tipo + Campo','Type Code + Field','S','','','N'} )
aAdd( aSIX, {'NYE','1','NYE_FILIAL+NYE_CPESQ+NYE_TABELA+NYE_APELID','Cód Pesquisa + Tabela + Apelido','Cod.Busqueda + Tabla + Apodo','Search Code + Table + Nickname','S','','','S'} )
aAdd( aSIX, {'NYE','2','NYE_FILIAL+NYE_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYF','1','NYF_FILIAL+NYF_CTABPR+NYF_TABELA+NYF_APELID','Cód Tabela + Tabela + Apelido','Cod.Tabla + Tabla + Apodo','Table Code + Table + Nickname','S','','','N'} )
aAdd( aSIX, {'NYF','2','NYF_FILIAL+NYF_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NYG','1','NYG_FILIAL+NYG_CTABPR+NYG_CTABRE+NYG_CAMPO','Tabela Princ + Código + Campo','Tabla Princ + Codigo + Campo','Main Table + Code + Field','S','','','N'} )
aAdd( aSIX, {'NYH','1','NYH_FILIAL+NYH_CPESQ+NYH_APELID+NYH_CAMPO','Pesquisa + Apelido + Campo','Busqueda + Apodo + Campo','Search + Nickname + Field','S','','','S'} )
aAdd( aSIX, {'NYI','1','NYI_FILIAL+NYI_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYI','2','NYI_FILIAL+NYI_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NYJ','1','NYJ_FILIAL+NYJ_CAJURI+NYJ_COD','Cod Ass Jur + Código','Cod.As.Jur. + Codigo','Leg.Sub.Cd. + Code','S','','','S'} )
aAdd( aSIX, {'NYJ','2','NYJ_FILIAL+NYJ_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYK','1','NYK_FILIAL+NYK_CCONF+NYK_CESCR','Cod. Config + Cod. Escrit','Cod. Config + Cod. Oficina','Config. Code + Firm Code','S','','','S'} )
aAdd( aSIX, {'NYL','1','NYL_FILIAL+NYL_CCONF+NYL_CAREA','Cod. Config + Cod. Area','Cod. Config + Cod. Area','Config. Code + Area Code','S','','','S'} )
aAdd( aSIX, {'NYM','1','NYM_FILIAL+NYM_NOME','Nome','Nombre','Name','S','','','S'} )
aAdd( aSIX, {'NYN','1','NYN_FILIAL+NYN_NOME','Nome Var','Nombre Var','Var Name','S','','','S'} )
aAdd( aSIX, {'NYO','1','NYO_FILIAL+NYO_CODCON+NYO_NOMVAR','Cód. Config. + Variável','Cod. Config. + Variable','Config. Code + Variable','S','','','S'} )
aAdd( aSIX, {'NYP','1','NYP_FILIAL+NYP_CAJURI+NYP_COD','Cod Ass Jur + Codigo','Cod Asu Jur + Codigo','Leg.Subj.Cd. + Code','S','','','S'} )
aAdd( aSIX, {'NYQ','1','NYQ_FILIAL+NYQ_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYQ','2','NYQ_FILIAL+NYQ_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NYR','1','NYR_FILIAL+NYR_PARAM','Parâmetro','Parametro','Parameter','S','','','S'} )
aAdd( aSIX, {'NYS','1','NYS_FILIAL+NYS_CODIGO','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYS','2','NYS_FILIAL+NYS_MODELO+NYS_CHAVE+NYS_STATUS','Modelo + Chave + Status','Modelo + Clave + Estatus','Model + Key + Status','S','','','S'} )
aAdd( aSIX, {'NYT','1','NYT_FILIAL+NYT_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYU','1','NYU_FILIAL+NYU_CODCFG+NYU_CAMPO','Código Geral + Campo','Codigo Gener + Campo','General Cd + Field','S','','','S'} )
aAdd( aSIX, {'NYV','1','NYV_FILIAL+NYV_CODCFG+NYV_TIPO','Código + Tipo despesa','Codigo + Tipo gasto','Code + Exp Type','S','','','S'} )
aAdd( aSIX, {'NYW','1','NYW_FILIAL+NYW_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NYX','1','NYX_FILIAL+NYX_CODARQ+NYX_COD','Código arq + NYX_C','Codigo arc + NYX_C','File Code + NYX_C','S','','','S'} )
aAdd( aSIX, {'NYY','1','NYY_FILIAL+NYY_COD+NYY_CODCFG+NYY_TIPO','Código + Cód. Config. + Tipo despesa','Codigo + Cod. Config. + Tipo gasto','Code + Setting Cd + Exp. Type','S','','','S'} )
aAdd( aSIX, {'NYY','2','NYY_FILIAL+NYY_CODCFG+NYY_CIDIOM','Cód. Config. + Cód idioma','Cod. Config. + Cod idioma','Setting Cd + Lguage Code','S','','','S'} )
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

aAdd( aSX7, {'NX0_CCONTA','001','SU5->U5_CONTAT','NX0_DCONTA','P','S','SU5',1,'xFilial("SU5")+M->NX0_CCONTA','S',''} )
aAdd( aSX7, {'NX0_CPART','001','RD0->RD0_NOME','NX0_DPART','P','S','RD0',1,'xFilial("RD0")+M->NX0_CPART','S',''} )
aAdd( aSX7, {'NX0_SIGLA','001','""','NX0_DPART','P','N','',0,'','S','EMPTY(M->NX0_SIGLA)'} )
aAdd( aSX7, {'NX0_SIGLA','002','RD0->RD0_CODIGO','NX0_CPART','P','S','RD0',9,'xFilial("RD0")+M->NX0_SIGLA','S','!EMPTY(M->NX0_SIGLA)'} )
aAdd( aSX7, {'NX0_SIGLA','003','RD0->RD0_NOME','NX0_DPART','P','S','RD0',9,'xFilial("RD0")+M->NX0_SIGLA','S','!EMPTY(M->NX0_SIGLA)'} )
aAdd( aSX7, {'NX1_CPART','001','RD0->RD0_NOME','NX1_DPART','P','S','RD0',1,"xFilial('RD0')+M->NX1_CPART",'S',''} )
aAdd( aSX7, {'NX1_SIGLA','001','""','NX1_DPART','P','N','',0,'','S','EMPTY(M->NX1_SIGLA)'} )
aAdd( aSX7, {'NX1_SIGLA','002','RD0->RD0_CODIGO','NX1_CPART','P','S','RD0',9,'xFilial("RD0")+M->NX1_SIGLA','S','!EMPTY(M->NX1_SIGLA)'} )
aAdd( aSX7, {'NX1_SIGLA','003','RD0->RD0_NOME','NX1_DPART','P','S','RD0',9,'xFilial("RD0")+M->NX1_SIGLA','S','!EMPTY(M->NX1_SIGLA)'} )
aAdd( aSX7, {'NX4_CPART','001','RD0->RD0_NOME','NX4_DPART','P','S','RD0',1,"xFilial('RD0')+M->NX4_CPART",'S',''} )
aAdd( aSX7, {'NX4_SIGLA','001','""','NX4_DPART','P','N','',0,'','S','EMPTY(M->NX4_SIGLA)'} )
aAdd( aSX7, {'NX4_SIGLA','002','RD0->RD0_CODIGO','NX4_CPART','P','S','RD0',9,'xFilial("RD0")+M->NX4_SIGLA','S','!EMPTY(M->NX4_SIGLA)'} )
aAdd( aSX7, {'NX4_SIGLA','003','RD0->RD0_NOME','NX4_DPART','P','S','RD0',9,'xFilial("RD0")+M->NX4_SIGLA','S','!EMPTY(M->NX4_SIGLA)'} )
aAdd( aSX7, {'NXA_USUEMI','001','RD0->RD0_NOME','NXA_DUSUEM','P','S','RD0',1,"xFilial('NXA')+FwFldGet('NXA_USUEMI')",'S',''} )
aAdd( aSX7, {'NXG_CBANCO','001','SA6->A6_NOME','NXG_DBANCO','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXG_CBANCO")+FwFldGet("NXG_CAGENC")+FwFldGet("NXG_CCONTA")','S',''} )
aAdd( aSX7, {'NXG_CBANCO','002','""','NXG_CCONTA','P','N','',0,'','S',"EMPTY(FWFLDGET('NXG_CBANCO'))"} )
aAdd( aSX7, {'NXG_CBANCO','003','""','NXG_CAGENC','P','N','',0,'','S',"EMPTY(FWFLDGET('NXG_CBANCO'))"} )
aAdd( aSX7, {'NXG_CBANCO','004','""','NXG_DAGENC','P','N','',0,'','S',"EMPTY(FWFLDGET('NXG_CBANCO'))"} )
aAdd( aSX7, {'NXG_CCARTA','001','NRG->NRG_DESC','NXG_DCARTA','P','S','NRG',1,'xFilial("NRG")+FwFldGet("NXG_CCARTA")','S',''} )
aAdd( aSX7, {'NXG_CCDPGT','001','SE4->E4_DESCRI','NXG_DCDPGT','P','S','SE4',1,'xFilial("SE4")+FwFldGet("NXG_CCDPGT")','S',''} )
aAdd( aSX7, {'NXG_CCONT','001','SU5->U5_CONTAT','NXG_DCONT','P','S','SU5',1,'xFilial("SU5")+FwFldGet("NXG_CCONT")','S',''} )
aAdd( aSX7, {'NXG_CCONTA','001','SA6->A6_NOME','NXG_DBANCO','P','S','SA6',1,'xFilial(' + SIMPLES + 'SA6' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'NXG_CBANCO' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXG_CAGENC' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXG_CCONTA' + DUPLAS  + ')','S',''} )
aAdd( aSX7, {'NXG_CCONTA','002','SA6->A6_NOMEAGE','NXG_DAGENC','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXG_CBANCO")+FwFldGet("NXG_CAGENC")+FwFldGet("NXG_CCONTA")','S',''} )
aAdd( aSX7, {'NXG_CIDIO','001','NR1->NR1_DESC','NXG_DIDIO','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXG_CIDIO")','S',''} )
aAdd( aSX7, {'NXG_CIDIO2','001','NR1->NR1_DESC','NXG_DIDIO2','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXG_CIDIO2")','S',''} )
aAdd( aSX7, {'NXG_CLIPG','001','""','NXG_LOJAPG','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXG_CLIPG','002','SA1->A1_NOME','NXG_DCLIPG','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_CLIPG','003','""','NXG_CCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXG_CLIPG','004','""','NXG_DCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXG_CMOE','001','CTO->CTO_SIMB','NXG_DMOE','P','S','CTO',1,'xFilial("CTO")+FwFldGet("NXG_CMOE")','S',''} )
aAdd( aSX7, {'NXG_CRELAT','001','NRJ->NRJ_DESC','NXG_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+FwFldGet("NXG_CRELAT")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','001','SA1->A1_NOME','NXG_DCLIPG','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','002','""','NXG_CCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','003','""','NXG_DCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','004','SA1->A1_COND','NXG_CCDPGT','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','005','SE4->E4_DESCRI','NXG_DCDPGT','P','S','SE4',1,'xFilial("SE4")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','006','NUH->NUH_CCARTA','NXG_CCARTA','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','007','NRG->NRG_DESC','NXG_DCARTA','P','S','NRG',1,'xFilial("NRG")+FwFldGet("NXG_CCARTA")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','008','NUH->NUH_CMOE','NXG_CMOE','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','009','CTO->CTO_SIMB','NXG_DMOE','P','S','CTO',1,'xFilial("CTO")+FwFldGet("NXG_CMOE")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','010','NUH->NUH_CRELAT','NXG_CRELAT','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','011','NRJ->NRJ_DESC','NXG_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+FwFldGet("NXG_CRELAT")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','012','NUH->NUH_FPAGTO','NXG_FPAGTO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','013','NUH->NUH_CBANCO','NXG_CBANCO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','014','NUH->NUH_CAGENC','NXG_CAGENC','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','015','SA6->A6_NOME','NXG_DBANCO','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXG_CBANCO")+FwFldGet("NXG_CAGENC")+FwFldGet("NXG_CCONTA")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','016','SA6->A6_NOMEAGE','NXG_DAGENC','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXG_CBANCO")+FwFldGet("NXG_CAGENC")+FwFldGet("NXG_CCONTA")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','017','NUH->NUH_CIDIO','NXG_CIDIO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','018','NR1->NR1_DESC','NXG_DIDIO','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXG_CIDIO")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','019','NUH->NUH_CIDIO2','NXG_CIDIO2','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG")','S',''} )
aAdd( aSX7, {'NXG_LOJAPG','020','NR1->NR1_DESC','NXG_DIDIO2','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXG_CIDIO2")','S',''} )
aAdd( aSX7, {'NXH_CESCR','001','""','NXH_FAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXH_CODCID','001','CC2->CC2_MUN','NXH_CID','P','S','CC2',1,"xFilial('CC2')+M->NXH_UF+M->NXH_CODCID",'S',''} )
aAdd( aSX7, {'NXH_CPAIS','001','SYA->YA_DESCR','NXH_PAIS','P','S','SYA',1,'xFilial("SYA")+M->NXH_CPAIS','S',''} )
aAdd( aSX7, {'NXH_CTIPO','001','NSO->NSO_DESC','NXH_DTIPO','P','S','NSO',1,'xFilial("NSO")+M->NXH_CTIPO','S',''} )
aAdd( aSX7, {'NXH_UF','001',"CriaVar('NXH_CID',.F.)",'NXH_CID','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXL_CDEPAR','001','NXK->NXK_DESC','NXL_DESPAR','P','S','NXK',1,'xFilial("NRC")+M->NXL_CDEPAR','S',''} )
aAdd( aSX7, {'NXL_CIDIOM','001','NR1->NR1_DESC','NXL_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NXL_CIDIOM','S',''} )
aAdd( aSX7, {'NXO_CSRVTJ','001','NRD->NRD_DESCH','NXO_DSRVTJ','P','S','NRD',1,'xFilial("NRD")+M->NXO_CSRVTJ','S',''} )
aAdd( aSX7, {'NXP_CBANCO','001','SA6->A6_NOME','NXP_DBANCO','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXP_CBANCO")+FwFldGet("NXP_CAGENC")+FwFldGet("NXP_CCONTA")','S',''} )
aAdd( aSX7, {'NXP_CBANCO','002','""','NXP_CCONTA','P','N','',0,'','S',"EMPTY(FWFLDGET('NXP_CBANCO'))"} )
aAdd( aSX7, {'NXP_CBANCO','003','""','NXP_CAGENC','P','N','',0,'','S',"EMPTY(FWFLDGET('NXP_CBANCO'))"} )
aAdd( aSX7, {'NXP_CBANCO','004','""','NXP_DAGENC','P','N','',0,'','S',"EMPTY(FWFLDGET('NXP_CBANCO'))"} )
aAdd( aSX7, {'NXP_CCARTA','001','NRG->NRG_DESC','NXP_DCARTA','P','S','NRG',1,'xFilial("NRG")+FwFldGet("NXP_CCARTA")','S',''} )
aAdd( aSX7, {'NXP_CCDPGT','001','SE4->E4_DESCRI','NXP_DCDPGT','P','S','SE4',1,'xFilial("SE4")+FwFldGet("NXP_CCDPGT")','S',''} )
aAdd( aSX7, {'NXP_CCONT','001','SU5->U5_CONTAT','NXP_DCONT','P','S','SU5',1,'xFilial("SU5")+FwFldGet("NXP_CCONT")','S',''} )
aAdd( aSX7, {'NXP_CCONTA','001','SA6->A6_NOME','NXP_DBANCO','P','S','SA6',1,'xFilial(' + SIMPLES + 'SA6' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'NXP_CBANCO' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXP_CAGENC' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXP_CCONTA' + DUPLAS  + ')','S',''} )
aAdd( aSX7, {'NXP_CCONTA','002','SA6->A6_NOMEAGE','NXP_DAGENC','P','S','SA6',1,'xFilial("SA6")+FwFldGet("NXP_CBANCO")+FwFldGet("NXP_CAGENC")+FwFldGet("NXP_CCONTA")','S',''} )
aAdd( aSX7, {'NXP_CIDIO','001','NR1->NR1_DESC','NXP_DIDIO','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXP_CIDIO")','S',''} )
aAdd( aSX7, {'NXP_CIDIO2','001','NR1->NR1_DESC','NXP_DIDIO2','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXP_CIDIO2")','S',''} )
aAdd( aSX7, {'NXP_CLIPG','001','""','NXP_LOJAPG','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXP_CLIPG','002','SA1->A1_NOME','NXP_DCLIPG','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_CLIPG','003','""','NXP_CCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXP_CLIPG','004','""','NXP_DCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXP_CMOE','001','CTO->CTO_SIMB','NXP_DMOE','P','S','CTO',1,'xFILIAL("CTO")+FwFldGet("NXP_CMOE")','S',''} )
aAdd( aSX7, {'NXP_CRELAT','001','NRJ->NRJ_DESC','NXP_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+FwFldGet("NXP_CRELAT")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','001','SA1->A1_NOME','NXP_DCLIPG','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','002','""','NXP_CCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','003','""','NXP_DCONT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','004','SA1->A1_COND','NXP_CCDPGT','P','S','SA1',1,'xFilial("SA1")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','005','SE4->E4_DESCRI','NXP_DCDPGT','P','S','SE4',1,'xFilial("SE4")+FwFldGet("NXP_CCDPGT")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','006','NUH->NUH_CCARTA','NXP_CCARTA','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','007','NRG->NRG_DESC','NXP_DCARTA','P','S','NRG',1,'xFilial("NRG")+FwFldGet("NXP_CCARTA")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','008','NUH->NUH_CMOE','NXP_CMOE','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','009','CTO->CTO_SIMB','NXP_DMOE','P','S','CTO',1,'xFilial("CTO")+FwFldGet("NXP_CMOE")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','010','NUH->NUH_CRELAT','NXP_CRELAT','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','011','NRJ->NRJ_DESC','NXP_DRELAT','P','S','NRJ',1,'xFilial("NRJ")+FwFldGet("NXP_CRELAT")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','012','NUH->NUH_FPAGTO','NXP_FPAGTO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','013','NUH->NUH_CBANCO','NXP_CBANCO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','014','NUH->NUH_CAGENC','NXP_CAGENC','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','015','NUH->NUH_CCONTA','NXP_CCONTA','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','016','SA6->A6_NOME','NXP_DBANCO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','017','SA6->A6_NOMEAGE','NXP_DAGENC','P','S','SA6',1,'xFilial(' + SIMPLES + 'SA6' + SIMPLES + ')+FwFldGet(' + DUPLAS  + 'NXP_CBANCO' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXP_CAGENC' + DUPLAS  + ')+FwFldGet(' + DUPLAS  + 'NXP_CCONTA' + DUPLAS  + ')','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','018','NUH->NUH_CIDIO','NXP_CIDIO','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','019','NR1->NR1_DESC','NXP_DIDIO','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXP_CIDIO")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','020','NUH->NUH_CIDIO2','NXP_CIDIO2','P','S','NUH',1,'xFilial("NUH")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG")','S',''} )
aAdd( aSX7, {'NXP_LOJAPG','021','NR1->NR1_DESC','NXP_DIDIO2','P','S','NR1',1,'xFilial("NR1")+FwFldGet("NXP_CIDIO2")','S',''} )
aAdd( aSX7, {'NXQ_CMOEDA','001','CTO->CTO_SIMB','NXQ_DMOEDA','P','S','CTO',1,'xFILIAL("CTO")+M->NXQ_CMOEDA','S',''} )
aAdd( aSX7, {'NXR_CMOEDA','001','CTO->CTO_SIMB','NXR_DMOEDA','P','S','CTO',1,'xFILIAL("CTO")+M->NXR_CMOEDA','S',''} )
aAdd( aSX7, {'NXY_CMOBRA','001','CTO->CTO_SIMB','NXY_DMOBRA','P','S','CTO',1,"xFilial('CTO')+M->NXY_CMOBRA",'S',''} )
aAdd( aSX7, {'NXY_CMOGAR','001','CTO->CTO_SIMB','NXY_DMOGAR','P','S','CTO',1,"xFilial('CTO')+M->NXY_CMOGAR",'S',''} )
aAdd( aSX7, {'NXY_CTIPO','001','NXZ->NXZ_DESC','NXY_DTIPO','P','S','NXZ',1,'XFILIAL("NXZ")+M->NXY_CTIPO','S',''} )
aAdd( aSX7, {'NY2_CCONF','001','ACY->ACY_DESCRI','NY2_DGRUP','P','S','ACY',1,"xFilial('ACY')+M->NY2_CGRUP",'S',''} )
aAdd( aSX7, {'NY2_CGRUP','001','ACY->ACY_DESCRI','NY2_DGRUP','P','S','ACY',1,"xFilial('ACY')+M->NY2_CGRUP",'S',''} )
aAdd( aSX7, {'NYB_CORIG','001','JA158LDP()','NYB_CORIG','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYB_CORIG','002','JurGetDados(' + DUPLAS  + 'NYB' + DUPLAS  + ',1,xFilial(' + SIMPLES + 'NYB' + SIMPLES + ')+M->NYB_CORIG,' + DUPLAS  + 'NYB_DESC' + DUPLAS  + ')','NYB_DORIG','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYC_TABELA','001','InfoSX2(M->NYC_TABELA, "X2_NOME")','NYC_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYD_CAMPO','001','RetTitle(M->NYD_CAMPO)','NYD_DCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYE_TABELA','001',"InfoSX2(M->NYE_TABELA,'X2_NOME')",'NYE_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYF_TABELA','001',"InfoSX2(M->NYF_TABELA,'X2_NOME')",'NYF_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYG_CAMPO','001','JA160X3Des(M->NYG_CAMPO)','NYG_DCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','001',"''",'NYJ_LCLIEN','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','002',"''",'NYJ_DCLIEN','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','003',"''",'NYJ_NOMEFT','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','004',"''",'NYJ_CGC','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','005',"''",'NYJ_TIPOP','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_CCLIEN','006','SA1->A1_LOJA','NYJ_LCLIEN','P','S','SA1',1,'xFilial("SA1") + M->NYJ_CCLIEN','S',''} )
aAdd( aSX7, {'NYJ_CMOCAP','001','CTO->CTO_SIMB','NYJ_DMOCAP','P','S','CTO',1,"xFilial('CTO')+M->NYJ_CMOCAP",'S',''} )
aAdd( aSX7, {'NYJ_CMUNIC','001','CC2->CC2_MUN','NYJ_DMUNIC','P','','CC2',1,'xFilial("CC2") + M->NYJ_ESTADO + M->NYJ_CMUNIC','S',''} )
aAdd( aSX7, {'NYJ_CTPSOC','001','Tabela("J4",M->NYJ_CTPSOC)','NYJ_DTPSOC','P','','',0,'','S',''} )
aAdd( aSX7, {'NYJ_ESTADO','001',"''",'NYJ_CMUNIC','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYJ_ESTADO','002',"''",'NYJ_DMUNIC','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYJ_LCLIEN','001','SA1->A1_NOME','NYJ_DCLIEN','P','','SA1',1,'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN','S',''} )
aAdd( aSX7, {'NYJ_LCLIEN','002','SA1->A1_NREDUZ','NYJ_NOMEFT','P','','SA1',1,'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN','S',''} )
aAdd( aSX7, {'NYJ_LCLIEN','003','SA1->A1_CGC','NYJ_CGC','P','','SA1',1,'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN','S',''} )
aAdd( aSX7, {'NYJ_LCLIEN','004','IIF(SA1->A1_PESSOA=="F","1","2")','NYJ_TIPOP','P','','SA1',1,'xFilial("SA1") + M->NYJ_CCLIEN + M->NYJ_LCLIEN','S',''} )
aAdd( aSX7, {'NYJ_LCLIEN','005',"''",'NYJ_DCLIEN','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYJ_LCLIEN','006',"''",'NYJ_NOMEFT','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYJ_LCLIEN','007',"''",'NYJ_CGC','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYJ_LCLIEN','008',"''",'NYJ_TIPOP','P','','',0,'','S','Vazio()'} )
aAdd( aSX7, {'NYK_CESCR','001','NS7->NS7_NOME','NYK_DESCR','P','S','NS7',1,"xFilial('NS7')+M->NYK_CESCR",'S',''} )
aAdd( aSX7, {'NYL_CAREA','001','NRB->NRB_DESC','NYL_DAREA','P','S','NRB',1,"xFilial('NRB')+M->NYL_CAREA",'S',''} )
aAdd( aSX7, {'NYP_CAGENC','001','SA6->A6_NOMEAGE','NYP_DAGENC','P','S','SA6',1,"xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC",'S',''} )
aAdd( aSX7, {'NYP_CBANCO','001','SA6->A6_NOME','NYP_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NYP_CBANCO",'S',''} )
aAdd( aSX7, {'NYP_CCONT','001','SU5->U5_CONTAT','NYP_DCONT','P','S','SU5',1,"xFilial('SU5')+M->NYP_CCONT",'S',''} )
aAdd( aSX7, {'NYP_CCONTA','001','SA6->A6_NOMEAGE','NYP_DAGENC','P','S','SA6',1,"xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA",'S',''} )
aAdd( aSX7, {'NYP_CCONTA','002','SA6->A6_NOME','NYP_DBANCO','P','S','SA6',1,"xFilial('SA6')+M->NYP_CBANCO+M->NYP_CAGENC+M->NYP_CCONTA",'S',''} )
aAdd( aSX7, {'NYP_CMOEDA','001','CTO->CTO_SIMB','NYP_DMOEDA','P','S','CTO',1,"xFilial('CTO')+M->NYP_CMOEDA",'S',''} )
aAdd( aSX7, {'NYP_CSTATU','001','NYQ->NYQ_DESC','NYP_DSTATU','P','S','NYQ',1,"xFilial('NYQ')+M->NYP_CSTATU",'S',''} )
aAdd( aSX7, {'NYR_PARAM','001','J171PDESC(M->NYR_PARAM)','NYR_DESCRI','P','2','',0,'','S',''} )
aAdd( aSX7, {'NYR_PARAM','002','J171PCONTE(M->NYR_PARAM)','NYR_CONTEU','P','2','',0,'','S',''} )
aAdd( aSX7, {'NYR_PARAM','003','J171PTipo(M->NYR_PARAM)','NYR_TIPO','P','2','',0,'','S',''} )
aAdd( aSX7, {'NYV_TIPO','001','NRH->NRH_DESC','NYV_DTIPO','P','S','NRH',1,'xFILIAL("NRH")+NYV_TIPO','S',''} )
aAdd( aSX7, {'NYY_CIDIOM','001','NR1->NR1_DESC','NYY_DIDIOM','P','s','NR1',1,'xFilial("NR1")+M->NYY_CIDIOM','S',''} )
aAdd( aSX7, {'NYY_TIPO','001','NRH->NRH_DESC','NYY_DTIPO','P','S','NRH',1,'xFilial("NRH")+M->NYY_TIPO','S',''} )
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
aAdd( aSXB, {'CC2NXH','1','01','DB','Municípios Protocolo','Municipios Comproban','City Protocol','CC2'} )
aAdd( aSXB, {'CC2NXH','2','01','01','Estado + Codigo Ibge','E/P/R + Codigo IBGE','State + IBGE Code',''} )
aAdd( aSXB, {'CC2NXH','2','02','02','Município','Municipio','City',''} )
aAdd( aSXB, {'CC2NXH','4','01','01','Estado','Estado/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NXH','4','01','02','Código IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NXH','4','01','03','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NXH','4','02','04','Estado','Estado/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NXH','4','02','05','Código IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NXH','4','02','06','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NXH','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NXH','6','01','','','','','CC2->CC2_EST==M->NXH_UF'} )
aAdd( aSXB, {'CC2NYJ','1','01','DB','Município Unidades','Municipio Unidades','Unit Cities','CC2'} )
aAdd( aSXB, {'CC2NYJ','2','01','02','Município','Municipio','City',''} )
aAdd( aSXB, {'CC2NYJ','2','02','03','Cod IBGE','Cod IBGE','IBGE Code',''} )
aAdd( aSXB, {'CC2NYJ','4','01','01','Municipio','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NYJ','4','01','02','Código IBGE','Codigo IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NYJ','4','01','03','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NYJ','4','02','04','Município','Municipio','City','CC2_MUN'} )
aAdd( aSXB, {'CC2NYJ','4','02','05','Cod IBGE','Cod IBGE','IBGE Code','CC2_CODMUN'} )
aAdd( aSXB, {'CC2NYJ','4','02','06','Estado','Est/Prov/Reg','State','CC2_EST'} )
aAdd( aSXB, {'CC2NYJ','5','01','','','','','CC2->CC2_CODMUN'} )
aAdd( aSXB, {'CC2NYJ','6','01','','','','','CC2->CC2_EST==M->NYJ_ESTADO'} )
aAdd( aSXB, {'CC3','1','01','DB','CNAE','CNAE','CNAE','CC3'} )
aAdd( aSXB, {'CC3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'CC3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'CC3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'CC3','4','01','01','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','4','01','02','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','03','Descrição','Descripcion','Description','CC3_DESC'} )
aAdd( aSXB, {'CC3','4','02','04','Código','Codigo','Code','CC3_COD'} )
aAdd( aSXB, {'CC3','5','01','','','','','CC3_COD'} )
aAdd( aSXB, {'JURCTO','1','01','DB','Moedas do Jurídico','Monedas del Juridico','Currencies of Legal','CTO'} )
aAdd( aSXB, {'JURCTO','2','01','01','Moeda','Moneda','Currency',''} )
aAdd( aSXB, {'JURCTO','4','01','01','Moeda','Moneda','Currency','CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','4','01','02','Simbolo','Simbolo','Symbol','CTO_SIMB'} )
aAdd( aSXB, {'JURCTO','4','01','03','Descricao','Descripcion','Description','CTO_DESC'} )
aAdd( aSXB, {'JURCTO','5','01','','','','','CTO->CTO_MOEDA'} )
aAdd( aSXB, {'JURCTO','6','01','','','','',"CTO->CTO_BLOQ == '2'"} )
aAdd( aSXB, {'JUSX3K','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3K','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO == ' + SIMPLES + '' + DUPLAS  + ' + FwFldGet(' + SIMPLES + 'NYF_TABELA' + SIMPLES + ') + ' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ' + JA023NCAMP() + ' + DUPLAS  + ' .AND. X3_CONTEXT <> ' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3K','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX9A','1','01','RE','Tabelas Relacionadas','Tablas relacionadas','Related Tables',''} )
aAdd( aSXB, {'JUSX9A','2','01','01','','','','JURF3SX9(' + DUPLAS  + 'X9_DOM==' + SIMPLES + '' + DUPLAS  + '+FwFldGet(' + SIMPLES + 'NYE_TABELA' + SIMPLES + ')+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX9A','5','01','','','','','JURSX9->X9_CDOM'} )
aAdd( aSXB, {'NQE','1','01','DB','Vara','Jurisdiccion','Court','NQE'} )
aAdd( aSXB, {'NQE','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQE','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQE','3','01','01','Cadastra Novo','Registra Nuevo','Register New','01'} )
aAdd( aSXB, {'NQE','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQE','4','01','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQE','4','02','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQE','4','02','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQE','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQE','5','02','','','','','NQE->NQE_CLOC2N'} )
aAdd( aSXB, {'NR1','1','01','DB','Idioma de Faturament','Idioma de Facturac.','Invoicing Language','NR1'} )
aAdd( aSXB, {'NR1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NR1','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NR1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NR1','4','01','01','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','01','02','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','4','02','03','Codigo','Codigo','Code','NR1_COD'} )
aAdd( aSXB, {'NR1','4','02','04','Descricao','Descripcion','Description','NR1_DESC'} )
aAdd( aSXB, {'NR1','5','01','','','','','NR1->NR1_COD'} )
aAdd( aSXB, {'NR9','1','01','DB','Tipo de Fatura','Tipo de factura','Invoice Type','NR9'} )
aAdd( aSXB, {'NR9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NR9','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NR9','4','01','01','Codigo','Codigo','Code','NR9_COD'} )
aAdd( aSXB, {'NR9','4','01','02','Descricao','Descripcion','Description','NR9_DESC'} )
aAdd( aSXB, {'NR9','4','01','03','Exito','Exito','Success','NR9_EXITO'} )
aAdd( aSXB, {'NR9','4','02','04','Codigo','Codigo','Code','NR9_COD'} )
aAdd( aSXB, {'NR9','4','02','05','Descricao','Descripcion','Description','NR9_DESC'} )
aAdd( aSXB, {'NR9','4','02','06','Exito','Exito','Success','NR9_EXITO'} )
aAdd( aSXB, {'NR9','5','01','','','','','NR9->NR9_COD'} )
aAdd( aSXB, {'NRB','1','01','DB','Área jurídica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRB','1','01','DB','Área jurídica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRB','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRB','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRB','4','01','01','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB','4','01','02','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB','4','02','03','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRB','4','02','04','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRB','5','01','','','','','NRB->NRB_COD'} )
aAdd( aSXB, {'NRB','6','01','','','','','NRB->NRB_ATIVO=="1"'} )
aAdd( aSXB, {'NRB','6','01','','','','','NRB->NRB_ATIVO=="1"'} )
aAdd( aSXB, {'NRD1','1','01','DB','Servicos Tabelados','Servicios Control.','Fixed Services','NRD'} )
aAdd( aSXB, {'NRD1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRD1','2','02','02','Des Honor','Des Honor','Fee Desc.',''} )
aAdd( aSXB, {'NRD1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRD1','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD1','4','01','02','Cod tipo','Cod tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD1','4','01','03','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD1','4','01','04','Ativo?','Activo','Active?','NRD_ATIVO'} )
aAdd( aSXB, {'NRD1','4','02','05','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD1','4','02','06','Cod Tipo','Cod Tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD1','4','02','07','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD1','4','02','08','Ativo?','Activo','Active?','NRD_ATIVO'} )
aAdd( aSXB, {'NRD1','5','01','','','','','NRD->NRD_COD'} )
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
aAdd( aSXB, {'NRHRO','1','01','DB','Tipo de Despesa','Tipo de Gasto','Expense Type','NRH'} )
aAdd( aSXB, {'NRHRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRHRO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRHRO','4','01','01','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRHRO','4','01','02','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRHRO','4','02','03','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRHRO','4','02','04','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRHRO','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRHRO','6','01','','','','','NRH->NRH_ATIVO == "1"'} )
aAdd( aSXB, {'NRJCTR','1','01','DB','Tipos de Relatorio F','Tipos de Informe F','Types of Report F','NRJ'} )
aAdd( aSXB, {'NRJCTR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRJCTR','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRJCTR','3','01','01','Cadastra Novo','RegistraNuevo','Add New','01'} )
aAdd( aSXB, {'NRJCTR','4','01','01','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','4','01','02','Desc relat','Desc inf','Report Description','NRJ_DESC'} )
aAdd( aSXB, {'NRJCTR','4','02','03','Codigo','Codigo','Code','NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','4','02','04','Desc relat','Desc inf','Report Desc','NRJ_DESC'} )
aAdd( aSXB, {'NRJCTR','5','01','','','','','NRJ->NRJ_COD'} )
aAdd( aSXB, {'NRJCTR','6','01','','','','','NRJ->NRJ_ATIVO=="1" .AND. J096FILREL()'} )
aAdd( aSXB, {'NRW','1','01','DB','Codigos de Sistema E','Codigos de Sistema E','E-billing System Cod','NRW'} )
aAdd( aSXB, {'NRW','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRW','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRW','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NRW','4','01','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','01','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','4','02','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','02','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','5','01','','','','','NRW->NRW_COD'} )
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
aAdd( aSXB, {'NSA','1','01','DB','Motivo canc fatura','Motivo anul factura','Reason of inv cancel','NSA'} )
aAdd( aSXB, {'NSA','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSA','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSA','3','01','01','Cadastra Novo','Registra Nuevo','Register New','01'} )
aAdd( aSXB, {'NSA','4','01','01','Codigo','Codigo','Code','NSA_COD'} )
aAdd( aSXB, {'NSA','4','01','02','Descricao','Descripcion','Description','NSA_DESC'} )
aAdd( aSXB, {'NSA','4','02','01','Codigo','Codigo','Code','NSA_COD'} )
aAdd( aSXB, {'NSA','4','02','02','Descricao','Descripcion','Description','NSA_DESC'} )
aAdd( aSXB, {'NSA','5','01','','','','','NSA->NSA_COD'} )
aAdd( aSXB, {'NSC','1','01','DB','Situacao de Cobranca','Situacion de cobro','Collection Status','NSC'} )
aAdd( aSXB, {'NSC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSC','2','02','01','Descricao','Descrip.','Description',''} )
aAdd( aSXB, {'NSC','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSC','4','01','01','Codigo','Codigo','Code','NSC_COD'} )
aAdd( aSXB, {'NSC','4','01','02','Descricao','Descripcion','Description','NSC_DESC'} )
aAdd( aSXB, {'NSC','4','02','03','Codigo','Codigo','Code','NSC_COD'} )
aAdd( aSXB, {'NSC','4','02','04','Descricao','Descripcion','Description','NSC_DESC'} )
aAdd( aSXB, {'NSC','5','01','','','','','NSC->NSC_COD'} )
aAdd( aSXB, {'NSO','1','01','DB','Tp Protocolo Fatura','Tp.Protocolo Factura','Invoice Protocol Tp.','NSO'} )
aAdd( aSXB, {'NSO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NSO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSO','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NSO','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NSO','4','01','01','Codigo','Codigo','Code','NSO_COD'} )
aAdd( aSXB, {'NSO','4','01','02','Descricao','Descripcion','Description','NSO_DESC'} )
aAdd( aSXB, {'NSO','4','02','03','Codigo','Codigo','Code','NSO_COD'} )
aAdd( aSXB, {'NSO','4','02','04','Descricao','Descripcion','Description','NSO_DESC'} )
aAdd( aSXB, {'NSO','5','01','','','','','NSO->NSO_COD'} )
aAdd( aSXB, {'NXA1','1','01','DB','Fatura','Factura','nvoice','NXA'} )
aAdd( aSXB, {'NXA1','2','01','01','Cod Escrit + Cod.Fa','Cod Ofici + Cod.Fa','Off Code + Inv Code',''} )
aAdd( aSXB, {'NXA1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXA1','4','01','01','Cod Escrit','Cod Oficina','Office Code','NXA_CESCR'} )
aAdd( aSXB, {'NXA1','4','01','02','Cod. Fatura','Cod.Factura','Invoice Code','NXA_COD'} )
aAdd( aSXB, {'NXA1','4','01','03','Cod Cliente','Cod cliente','Customer Code','NXA_CCLIEN'} )
aAdd( aSXB, {'NXA1','4','01','04','Cod Loja','Cod Tienda','Store Cd','NXA_CLOJA'} )
aAdd( aSXB, {'NXA1','5','01','','','','','NXA->NXA_COD'} )
aAdd( aSXB, {'NXANXI','1','01','DB','Protocolo Fatura','Protocolo Factura','Invoice Receipt','NXA'} )
aAdd( aSXB, {'NXANXI','2','01','01','Cod Escrit + Cod. Fa','Cod Escrit + Cod. Fa','Book. Cd. + Fa Cd',''} )
aAdd( aSXB, {'NXANXI','4','01','01','Cod Escrit','Cod Escrit','Book. Cd.','NXA_CESCR'} )
aAdd( aSXB, {'NXANXI','4','01','02','Cod. Fatura','Cod. Factura','Invoice Code','NXA_COD'} )
aAdd( aSXB, {'NXANXI','4','01','03','Data Emissao','Fecha Emision','Issue Date','NXA_DTEMI'} )
aAdd( aSXB, {'NXANXI','4','01','04','Clie Pagador','Clie Pagador','Payer Cust','NXA_CLIPG'} )
aAdd( aSXB, {'NXANXI','4','01','05','Loja Pagador','Tienda Pagador','Payer Store','NXA_LOJPG'} )
aAdd( aSXB, {'NXANXI','4','01','06','Razao Soc','Razon Soc','Trade Name','NXA_RAZSOC'} )
aAdd( aSXB, {'NXANXI','5','01','','','','','NXA->NXA_CESCR'} )
aAdd( aSXB, {'NXANXI','5','02','','','','','NXA->NXA_COD'} )
aAdd( aSXB, {'NXANXI','6','01','','','','',"NXA->NXA_TIPO=='FT' .AND. NXA_SITUAC=='1'"} )
aAdd( aSXB, {'NXB001','1','01','RE','Contratos da Fatura','Contratos de la Fact','Invoice Contracts','NXB'} )
aAdd( aSXB, {'NXB001','2','01','01','','','','JURF3RATEI("NXB")'} )
aAdd( aSXB, {'NXB001','5','01','','','','','NXB->NXB_CCONTR'} )
aAdd( aSXB, {'NXC001','1','01','RE','Casos da Fatura','Casos de la Factura','Invoice Cases','NXC'} )
aAdd( aSXB, {'NXC001','2','01','01','','','','JURF3RATEI("NXC")'} )
aAdd( aSXB, {'NXC001','5','01','','','','','NXC->NXC_CCLIEN'} )
aAdd( aSXB, {'NXC001','5','02','','','','','NXC->NXC_CLOJA'} )
aAdd( aSXB, {'NXC001','5','03','','','','','NXC->NXC_CCASO'} )
aAdd( aSXB, {'NXD001','1','01','RE','Participantes Fatura','Participantes Factur','Invoice Contracts','NXD'} )
aAdd( aSXB, {'NXD001','2','01','01','','','','JURF3RATEI("NXD")'} )
aAdd( aSXB, {'NXD001','5','01','','','','','NXD->NXD_CPART'} )
aAdd( aSXB, {'NXD001','5','02','','','','','NXD->NXD_CSEQ'} )
aAdd( aSXB, {'NXH','1','01','DB','Protocolo Fatura','Protocolo factura','Invoice Protocol','NXH'} )
aAdd( aSXB, {'NXH','2','01','01','Código','Código','Code',''} )
aAdd( aSXB, {'NXH','4','01','01','Código','Código','Code','NXH_COD'} )
aAdd( aSXB, {'NXH','4','01','02','Código Tipo','Código Tipo','Type Code','NXH_CTIPO'} )
aAdd( aSXB, {'NXH','4','01','03','Razão Social','Razon Social','Company Name','NXH_RZSOC'} )
aAdd( aSXB, {'NXH','4','01','04','Logradouro','Direccion','Public Area','NXH_LOGRAD'} )
aAdd( aSXB, {'NXH','5','01','','','','','NXH->NXH_COD'} )
aAdd( aSXB, {'NXK','1','01','DB','Descrição Parcela','Descripcion Parcela','Installment Desc.','NXK'} )
aAdd( aSXB, {'NXK','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NXK','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NXK','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXK','4','01','01','Código','Codigo','Code','NXK_COD'} )
aAdd( aSXB, {'NXK','4','01','02','Descrição','Descripcion','Description','NXK_DESC'} )
aAdd( aSXB, {'NXK','4','02','03','Descrição','Descripcion','Description','NXK_DESC'} )
aAdd( aSXB, {'NXK','4','02','04','Código','Codigo','Code','NXK_COD'} )
aAdd( aSXB, {'NXK','5','01','','','','','NXK->NXK_COD'} )
aAdd( aSXB, {'NXK','6','01','','','','',"NXK->NXK_ATIVO == '1'"} )
aAdd( aSXB, {'NXK','9','01','AC','','','','JURA102'} )
aAdd( aSXB, {'NXT','1','01','DB','Negociação','Negociacion','Negotiation','NXT'} )
aAdd( aSXB, {'NXT','2','01','01','NXT_FILIAL+NXT_COD','NXT_FILIAL+NXT_COD','NXT_FILIAL+NXT_COD',''} )
aAdd( aSXB, {'NXT','2','02','02','NXT_FILIAL+NXT_DESC','NXT_FILIAL+NXT_DESC','NXT_FILIAL+NXT_DESC',''} )
aAdd( aSXB, {'NXT','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXT','4','01','01','Código','Codigo','Code','NXT_COD'} )
aAdd( aSXB, {'NXT','4','01','02','Descrição','Descripcion','Description','NXT_DESC'} )
aAdd( aSXB, {'NXT','4','02','03','Código','Codigo','Code','NXT_COD'} )
aAdd( aSXB, {'NXT','4','02','04','Descrição','Descripcion','Description','NXT_DESC'} )
aAdd( aSXB, {'NXT','5','01','','','','','NXT->NXT_COD'} )
aAdd( aSXB, {'NXU','1','01','DB','Situação Envolvido','Situacion Involucrad','Involved Status','NXU'} )
aAdd( aSXB, {'NXU','2','01','01','NXU_FILIAL+NXU_COD','NXU_FILIAL+NXU_COD','NXU_FILIAL+NXU_COD',''} )
aAdd( aSXB, {'NXU','2','02','02','NXU_FILIAL+NXU_DESC','NXU_FILIAL+NXU_DESC','NXU_FILIAL+NXU_DESC',''} )
aAdd( aSXB, {'NXU','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXU','4','01','01','Código','Codigo','Code','NXU_COD'} )
aAdd( aSXB, {'NXU','4','01','02','Descrição','Descripcion','Description','NXU_DESC'} )
aAdd( aSXB, {'NXU','4','02','03','Código','Codigo','Code','NXU_COD'} )
aAdd( aSXB, {'NXU','4','02','04','Descrição','Descripcion','Description','NXU_DESC'} )
aAdd( aSXB, {'NXU','5','01','','','','','NXU->NXU_COD'} )
aAdd( aSXB, {'NXVCAN','1','01','DB','Motivo de canc. WO','Motivo de canc. WO','Reason canc. WO','NXV'} )
aAdd( aSXB, {'NXVCAN','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NXVCAN','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NXVCAN','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXVCAN','4','01','01','Código','Codigo','Code','NXV_COD'} )
aAdd( aSXB, {'NXVCAN','4','01','02','Descrição','Descripcion','Description','NXV_DESC'} )
aAdd( aSXB, {'NXVCAN','4','02','03','Código','Codigo','Code','NXV_COD'} )
aAdd( aSXB, {'NXVCAN','4','02','04','Descrição','Descripcion','Description','NXV_DESC'} )
aAdd( aSXB, {'NXVCAN','5','01','','','','','NXV->NXV_COD'} )
aAdd( aSXB, {'NXVCAN','6','01','','','','',"NXV->NXV_TIPO=='2'"} )
aAdd( aSXB, {'NXVEMI','1','01','DB','Motivo de emissao WO','Motivo de emision WO','Reason issue WO','NXV'} )
aAdd( aSXB, {'NXVEMI','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NXVEMI','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NXVEMI','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXVEMI','4','01','01','Codigo','Codigo','Code','NXV_COD'} )
aAdd( aSXB, {'NXVEMI','4','01','02','Descrição','Descripcion','Description','NXV_DESC'} )
aAdd( aSXB, {'NXVEMI','4','02','03','Código','Codigo','Code','NXV_COD'} )
aAdd( aSXB, {'NXVEMI','4','02','04','Descrição','Descripcion','Description','NXV_DESC'} )
aAdd( aSXB, {'NXVEMI','5','01','','','','','NXV->NXV_COD'} )
aAdd( aSXB, {'NXVEMI','6','01','','','','',"NXV->NXV_TIPO=='1'"} )
aAdd( aSXB, {'NXYNT4','1','01','DB','Aditivos','Adicionales','Amendments','NXY'} )
aAdd( aSXB, {'NXYNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NXYNT4','4','01','01','Codigo','Codigo','Code','NXY_COD'} )
aAdd( aSXB, {'NXYNT4','4','01','02','Aditivo','Adicionales','Code','NXY_ADITIV'} )
aAdd( aSXB, {'NXYNT4','4','01','03','Tipo do Aditivo','Tipo de  Adicional','Amendment Type','POSICIONE(' + SIMPLES + 'NXZ' + SIMPLES + ',1,XFILIAL(' + DUPLAS  + 'NXZ' + DUPLAS  + ')+NXY->NXY_CTIPO,' + SIMPLES + 'NXZ_DESC' + SIMPLES + ')'} )
aAdd( aSXB, {'NXYNT4','4','01','04','Numero do Contrato','Numero del Contrato','Contract Number','NXY_NUMCON'} )
aAdd( aSXB, {'NXYNT4','5','01','','','','','NXY_COD'} )
aAdd( aSXB, {'NXYNT4','6','01','','','','',"(NXY->NXY_FILIAL==xFilial('NXY')).And.(NXY->NXY_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NXZ','1','01','DB','Aditivo','Adicional','Additive','NXZ'} )
aAdd( aSXB, {'NXZ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NXZ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NXZ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NXZ','4','01','01','Codigo','Codigo','Code','NXZ_COD'} )
aAdd( aSXB, {'NXZ','4','01','02','Descricao','Descripcion','Description','NXZ_DESC'} )
aAdd( aSXB, {'NXZ','4','02','03','Codigo','Codigo','Code','NXZ_COD'} )
aAdd( aSXB, {'NXZ','4','02','04','Descricao','Descripcion','Description','NXZ_DESC'} )
aAdd( aSXB, {'NXZ','5','01','','','','','NXZ->NXZ_COD'} )
aAdd( aSXB, {'NY0','1','01','DB','Tipo de Contrato','Tipo de Contrato','Contract Type','NY0'} )
aAdd( aSXB, {'NY0','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NY0','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NY0','4','01','01','Codigo','Codigo','Code','NY0_COD'} )
aAdd( aSXB, {'NY0','4','01','02','Descricao','Descripcion','Description','NY0_DESC'} )
aAdd( aSXB, {'NY0','4','02','03','Codigo','Codigo','Code','NY0_COD'} )
aAdd( aSXB, {'NY0','4','02','04','Descricao','Descripcion','Description','NY0_DESC'} )
aAdd( aSXB, {'NY0','5','01','','','','','NY0->NY0_COD'} )
aAdd( aSXB, {'NY3NUQ','1','01','DB','Loc 4Nivel Instancia','Loc 4Nivel Instancia','Loc 4Level Instance','NY3'} )
aAdd( aSXB, {'NY3NUQ','2','01','01','Cod. Subvara','Cod. Subjurisd','Sub court',''} )
aAdd( aSXB, {'NY3NUQ','4','01','01','Cod. Subvara','Cod. Subjurisd','Sub court','NY3_COD'} )
aAdd( aSXB, {'NY3NUQ','4','01','02','Desc Subvara','Desc. Subjuris','Sub court','NY3_DESC'} )
aAdd( aSXB, {'NY3NUQ','5','01','','','','','NY3->NY3_COD'} )
aAdd( aSXB, {'NY3NUQ','6','01','','','','','@#JURA95NY3()'} )
aAdd( aSXB, {'NY4','1','01','DB','Modalidade de Licita','Modalidad de licit.','Bidding Modality','NY4'} )
aAdd( aSXB, {'NY4','2','01','01','NY4_COD','NY4_COD','NY4_COD',''} )
aAdd( aSXB, {'NY4','2','02','02','NY4_DESC','NY4_DESC','NY4_DESC',''} )
aAdd( aSXB, {'NY4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY4','4','01','01','Código','Codigo','Code','NY4_COD'} )
aAdd( aSXB, {'NY4','4','01','02','Descrição','Descripcion','Description','NY4_DESC'} )
aAdd( aSXB, {'NY4','4','02','03','NY4_COD','NY4_COD','NY4_COD','Código'} )
aAdd( aSXB, {'NY4','4','02','04','NY4_DESC','NY4_DESC','NY4_DESC','Descrição'} )
aAdd( aSXB, {'NY4','5','01','','','','','NY4->NY4_COD'} )
aAdd( aSXB, {'NY5','1','01','DB','Critério Julgamento','Criterio sentencia','Judgement Criteria','NY5'} )
aAdd( aSXB, {'NY5','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY5','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY5','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY5','4','01','01','Código','Codigo','Code','NY5_COD'} )
aAdd( aSXB, {'NY5','4','01','02','Descrição','Descripcion','Description','NY5_DESC'} )
aAdd( aSXB, {'NY5','4','02','03','Código','Codigo','Code','NY5_COD'} )
aAdd( aSXB, {'NY5','4','02','04','Descrição','Descripcion','Description','NY5_DESC'} )
aAdd( aSXB, {'NY5','5','01','','','','','NY5->NY5_COD'} )
aAdd( aSXB, {'NY6','1','01','DB','Tipo de Marca','Tipo de Marca','Brand Type','NY6'} )
aAdd( aSXB, {'NY6','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY6','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY6','4','01','01','Código','Codigo','Code','NY6_COD'} )
aAdd( aSXB, {'NY6','4','01','02','Descrição','Descripcion','Description','NY6_DESC'} )
aAdd( aSXB, {'NY6','4','02','03','Código','Codigo','Code','NY6_COD'} )
aAdd( aSXB, {'NY6','4','02','04','Descrição','Descripcion','Description','NY6_DESC'} )
aAdd( aSXB, {'NY6','5','01','','','','','NY6->NY6_COD'} )
aAdd( aSXB, {'NY7','1','01','DB','Situação de Marca','Situacion de marca','Brand Status','NY7'} )
aAdd( aSXB, {'NY7','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY7','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY7','4','01','01','Código','Codigo','Code','NY7_COD'} )
aAdd( aSXB, {'NY7','4','01','02','Descrição','Descripcion','Description','NY7_DESC'} )
aAdd( aSXB, {'NY7','4','02','03','Código','Codigo','Code','NY7_COD'} )
aAdd( aSXB, {'NY7','4','02','04','Descrição','Descripcion','Description','NY7_DESC'} )
aAdd( aSXB, {'NY7','5','01','','','','','NY7_COD'} )
aAdd( aSXB, {'NY8','1','01','DB','Natureza de Marca','Modalidad de marca','Brand Class','NY8'} )
aAdd( aSXB, {'NY8','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY8','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY8','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY8','4','01','01','Código','Codigo','Code','NY8_COD'} )
aAdd( aSXB, {'NY8','4','01','02','Descrição','Descripcion','Description','NY8_DESC'} )
aAdd( aSXB, {'NY8','4','02','03','Código','Codigo','Code','NY8_COD'} )
aAdd( aSXB, {'NY8','4','02','04','Descrição','Descripcion','Description','NY8_DESC'} )
aAdd( aSXB, {'NY8','5','01','','','','','NY8_COD'} )
aAdd( aSXB, {'NY9','1','01','DB','Área de Negócio','Area de Negocio','Business Area','NY9'} )
aAdd( aSXB, {'NY9','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NY9','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NY9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NY9','4','01','01','Código','Codigo','Code','NY9_COD'} )
aAdd( aSXB, {'NY9','4','01','02','Descrição','Descripcion','Description','NY9_DESC'} )
aAdd( aSXB, {'NY9','4','02','03','Código','Codigo','Code','NY9_COD'} )
aAdd( aSXB, {'NY9','4','02','04','Descrição','Descripcion','Description','NY9_DESC'} )
aAdd( aSXB, {'NY9','5','01','','','','','NY9_COD'} )
aAdd( aSXB, {'NY9','9','01','AC','','','','JURA155'} )
aAdd( aSXB, {'NYA','1','01','DB','Tipo de Solicitação','Tipo de Solicitud','Request Type','NYA'} )
aAdd( aSXB, {'NYA','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NYA','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NYA','4','01','01','Código','Codigo','Code','NYA_COD'} )
aAdd( aSXB, {'NYA','4','01','02','Descrição','Descripcion','Description','NYA_DESC'} )
aAdd( aSXB, {'NYA','4','02','03','Código','Codigo','Code','NYA_COD'} )
aAdd( aSXB, {'NYA','4','02','04','Descrição','Descripcion','Description','NYA_DESC'} )
aAdd( aSXB, {'NYA','5','01','','','','','NYA_COD'} )
aAdd( aSXB, {'NYA','9','01','AC','','','','JURA156'} )
aAdd( aSXB, {'NYB','1','01','DB','Tipo Assunt Jurídico','Tipo asunt.juridico','Legal Subject Type','NYB'} )
aAdd( aSXB, {'NYB','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NYB','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYB','4','01','01','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYB','4','01','02','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYB','4','02','03','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYB','4','02','04','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYB','5','01','','','','','NYB->NYB_COD'} )
aAdd( aSXB, {'NYB','6','01','','','','','@#JA158F3NYB()'} )
aAdd( aSXB, {'NYBALL','1','01','DB','Tipos Assunt Jurídic','Tipos asunt.jurid.','Legal Subject Types','NYB'} )
aAdd( aSXB, {'NYBALL','2','01','01','Código','Código','Code',''} )
aAdd( aSXB, {'NYBALL','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYBALL','4','01','01','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYBALL','4','01','02','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYBALL','4','02','03','Código','Codigo','Code','NYB_COD'} )
aAdd( aSXB, {'NYBALL','4','02','04','Descrição','Descripcion','Description','NYB_DESC'} )
aAdd( aSXB, {'NYBALL','5','01','','','','','NYB->NYB_COD'} )
aAdd( aSXB, {'NYCSX2','1','01','RE','Tipo Assunto X Guias','Tipo Asunto X Formul','Subject Type x Forms',''} )
aAdd( aSXB, {'NYCSX2','2','01','01','','','','JA158F3NYC()'} )
aAdd( aSXB, {'NYCSX2','5','01','','','','','JURSX2->X2_CHAVE'} )
aAdd( aSXB, {'NYD','1','01','RE','Exceção Campo','Excepcion campo','Field Excemp',''} )
aAdd( aSXB, {'NYD','2','01','01','','','','JA158F3CPO("2")'} )
aAdd( aSXB, {'NYD','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NYI','1','01','DB','Tipo Outorga','Tipo Otorgamiento','Grant Type','NYI'} )
aAdd( aSXB, {'NYI','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NYI','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NYI','4','01','01','Código','Codigo','Code','NYI_COD'} )
aAdd( aSXB, {'NYI','4','01','02','Descrição','Descripcion','Description','NYI_DESC'} )
aAdd( aSXB, {'NYI','4','02','03','Código','Codigo','Code','NYI_COD'} )
aAdd( aSXB, {'NYI','4','02','04','Descrição','Descripcion','Description','NYI_DESC'} )
aAdd( aSXB, {'NYI','5','01','','','','','NYI_COD'} )
aAdd( aSXB, {'NYJNT4','1','01','DB','Unidade','Unidad','Unit','NYJ'} )
aAdd( aSXB, {'NYJNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NYJNT4','4','01','01','Codigo','Codigo','Code','NYJ_COD'} )
aAdd( aSXB, {'NYJNT4','4','01','02','Unidade','Unidad','Unit','NYJ_UNIDAD'} )
aAdd( aSXB, {'NYJNT4','4','01','03','Nome Fantasia','Nombre Fantasia','Trade Name','NYJ_NOMEFT'} )
aAdd( aSXB, {'NYJNT4','4','01','04','Tipo Sociedade','Tipo Sociedad','Society Type','Posicione("SX5",1,xFilial("SX5")+"J4"+NYJ->NYJ_CTPSOC,"X5_DESCRI")'} )
aAdd( aSXB, {'NYJNT4','5','01','','','','','NYJ_COD'} )
aAdd( aSXB, {'NYJNT4','6','01','','','','',"(NYJ->NYJ_FILIAL==xFilial('NYJ')).And.(NYJ->NYJ_CAJURI==M->NT4_CAJURI)"} )
aAdd( aSXB, {'NYM','1','01','DB','Textos','Textos','Texts','NYM'} )
aAdd( aSXB, {'NYM','2','01','01','Nome','Nombre','Name',''} )
aAdd( aSXB, {'NYM','4','01','01','Nome','Nombre','Name','NYM_NOME'} )
aAdd( aSXB, {'NYM','4','01','02','Texto','Texto','Text','NYM_TEXTO'} )
aAdd( aSXB, {'NYM','5','01','','','','','NYM_NOME'} )
aAdd( aSXB, {'NYN','1','01','DB','Variaveis','Variables','Variables','NYN'} )
aAdd( aSXB, {'NYN','2','01','01','Nome da Variável','Nombre de Variable','Variable Name',''} )
aAdd( aSXB, {'NYN','4','01','01','Nome Var','Nombre Var','Var. Name','NYN_NOME'} )
aAdd( aSXB, {'NYN','4','01','02','Fórmula Var','Formula Var','Var. Formula','NYN_FORM'} )
aAdd( aSXB, {'NYN','5','01','','','','','NYN_NOME'} )
aAdd( aSXB, {'NYQ','1','01','DB','Status Acordo','Estatus Acuerdo','Agreement Status','NYQ'} )
aAdd( aSXB, {'NYQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NYQ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NYQ','2','03','03','Tipo','Tipo','Type',''} )
aAdd( aSXB, {'NYQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NYQ','4','01','01','Codigo','Codigo','Code','NYQ_COD'} )
aAdd( aSXB, {'NYQ','4','02','02','Descricao','Descripcion','Description','NYQ_DESC'} )
aAdd( aSXB, {'NYQ','4','03','03','Tipo','Tipo','Type','NYQ_TIPO'} )
aAdd( aSXB, {'NYQ','5','01','','','','','NYQ_COD'} )
aAdd( aSXB, {'NYV','1','01','DB','Config. por Tp Desp','Config. por Tp Gasto','Config. by Exp. Tp','NYV'} )
aAdd( aSXB, {'NYV','2','01','01','Tipo despesa','Tipo gasto','Expense Type',''} )
aAdd( aSXB, {'NYV','4','01','01','Código','Codigo','Code','NYV_CODCFG'} )
aAdd( aSXB, {'NYV','4','01','02','Tipo despesa','Tipo gasto','Expense Type','NYV_TIPO'} )
aAdd( aSXB, {'NYV','5','01','','','','','NYV->NYV_CODCFG'} )
aAdd( aSXB, {'NYV','5','02','','','','','NYV->NYV_TIPO'} )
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
aAdd( aSXB, {'RD0REV','1','01','RE','Revisores / Sócios','Revisores / Socios','Reviewers / Partners','RD0'} )
aAdd( aSXB, {'RD0REV','2','01','01','','','',"JURF3RD0AT('3')"} )
aAdd( aSXB, {'RD0REV','5','01','','','','','RD0->RD0_SIGLA'} )
aAdd( aSXB, {'SA1NUH','1','01','RE','Clientes','Clientes','Clients','SA1'} )
aAdd( aSXB, {'SA1NUH','2','01','01','','','','JURSA1PFL()'} )
aAdd( aSXB, {'SA1NUH','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NUH','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA1NYJ','1','01','RE','Cliente da Unidade','Cliente da UnIDade','Unit Customer','SA1'} )
aAdd( aSXB, {'SA1NYJ','2','01','01','','','','J095CliNYJ()'} )
aAdd( aSXB, {'SA1NYJ','5','01','','','','','SA1->A1_COD'} )
aAdd( aSXB, {'SA1NYJ','5','02','','','','','SA1->A1_LOJA'} )
aAdd( aSXB, {'SA6','1','01','DB','BancoAgênciaConta','BancoAgenciaCta','Bank Branch Account','SA6'} )
aAdd( aSXB, {'SA6','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SA6','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SA6','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SA6','4','01','01','Conta','Cuenta','Account','A6_NUMCON'} )
aAdd( aSXB, {'SA6','4','01','02','Nome','Nombre','Name','A6_NOME'} )
aAdd( aSXB, {'SA6','4','01','03','Código','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6','4','01','04','Agência','Agencia','Agency','A6_AGENCIA'} )
aAdd( aSXB, {'SA6','4','02','05','Conta','Cuenta','Account','A6_NUMCON'} )
aAdd( aSXB, {'SA6','4','02','06','Nome','Nombre','Name','A6_NOME'} )
aAdd( aSXB, {'SA6','4','02','07','Código','Codigo','Code','A6_COD'} )
aAdd( aSXB, {'SA6','4','02','08','Agência','Agencia','Agency','A6_AGENCIA'} )
aAdd( aSXB, {'SA6','5','01','','','','','SA6->A6_COD'} )
aAdd( aSXB, {'SA6','5','02','','','','','SA6->A6_AGENCIA'} )
aAdd( aSXB, {'SA6','5','03','','','','','SA6->A6_NUMCON'} )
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
aAdd( aSXB, {'SE4','1','01','DB','Cond. de Pagamento','Cond.de Pago','Payment Term','SE4'} )
aAdd( aSXB, {'SE4','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SE4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#A360MAN("SE4",,3)#A360MAN("SE4",SE4->(RECNO()),2)'} )
aAdd( aSXB, {'SE4','4','01','01','Código','Codigo','Code','E4_CODIGO'} )
aAdd( aSXB, {'SE4','4','01','02','Condição','Condicion','Status','E4_DESCRI'} )
aAdd( aSXB, {'SE4','4','01','03','Tipo','Tipo','Type','E4_TIPO'} )
aAdd( aSXB, {'SE4','5','01','','','','','SE4->E4_CODIGO'} )
aAdd( aSXB, {'SU5JUR','1','01','DB','Contatos do jurídico','Contactos del juridi','Legal Contacts','SU5'} )
aAdd( aSXB, {'SU5JUR','2','01','01','Contato','Contacto','Contact',''} )
aAdd( aSXB, {'SU5JUR','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SU5JUR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'SU5JUR','4','01','01','Contato','Contacto','Contact','U5_CODCONT'} )
aAdd( aSXB, {'SU5JUR','4','02','02','Nome','Nombre','Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5JUR','5','01','','','','','U5_CODCONT'} )
aAdd( aSXB, {'SU5JUR','6','01','','','','','SU5->U5_ATIVO == "1"'} )
aAdd( aSXB, {'SU5NX0','1','01','RE','Contatos','Contactos','Contacts','SU5'} )
aAdd( aSXB, {'SU5NX0','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', FwFldGet( ' + SIMPLES + 'NX0_CCLIEN' + SIMPLES + ' ) + FwFldGet( ' + SIMPLES + 'NX0_CLOJA' + SIMPLES + ' ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NX0','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SU5NXA','1','01','RE','Contatos','Contactos','Contacts','SU5'} )
aAdd( aSXB, {'SU5NXA','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', FwFldGet( ' + SIMPLES + 'NXA_CCLIEN' + SIMPLES + ' ) + FwFldGet( ' + SIMPLES + 'NXA_CLOJA' + SIMPLES + ' ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NXA','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SU5NXG','1','01','RE','Contatos do Pagador','Contactos de Pagador','Payer Contacts','SU5'} )
aAdd( aSXB, {'SU5NXG','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', FwFldGet( ' + SIMPLES + 'NXG_CLIPG' + SIMPLES + ' ) + FwFldGet( ' + SIMPLES + 'NXG_LOJAPG' + SIMPLES + ' ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NXG','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SU5NXP','1','01','RE','Contatos','Contatos','Contacts','SU5'} )
aAdd( aSXB, {'SU5NXP','2','01','01','','','','JURF3CONT(' + DUPLAS  + 'SA1' + DUPLAS  + ', FwFldGet( ' + SIMPLES + 'NXP_CLIPG' + SIMPLES + ' ) + FwFldGet( ' + SIMPLES + 'NXP_LOJAPG' + SIMPLES + ' ), ' + DUPLAS  + 'SU5.U5_ATIVO=' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ' )'} )
aAdd( aSXB, {'SU5NXP','5','01','','','','','SU5->U5_CODCONT'} )
aAdd( aSXB, {'SYANXH','1','01','DB','País Protocolo','Pais Protocolo','Country Protocol','SYA'} )
aAdd( aSXB, {'SYANXH','2','01','01','Cod. do País','Cod. de Pais','Country Code',''} )
aAdd( aSXB, {'SYANXH','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'SYANXH','4','01','01','Cod. do País','Cod. de Pais','Country Code','YA_CODGI'} )
aAdd( aSXB, {'SYANXH','4','01','02','Descrição','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYANXH','4','02','03','Descrição','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYANXH','4','02','04','Cod. do País','Cod. de Pais','Country Code','YA_CODGI'} )
aAdd( aSXB, {'SYANXH','5','01','','','','','SYA->YA_CODGI'} )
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

aAdd( aSX9, {'NX0','001','NX1','NX0_COD+NX0_CCONTR','NX1_CPREFT+NX1_CCONTR','S','1','N','','','S'} )
aAdd( aSX9, {'NXA','001','NW4','NXA_CESCR+NXA_COD','NW4_CESCR+NW4_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','002','NXC','NXA_CESCR+NXA_COD','NXC_CESCR+NXC_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','003','NXH','NXA_CESCR+NXA_COD','NXH_CESCR+NXH_FAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','004','NXI','NXA_CESCR+NXA_COD','NXI_CESCR+NXI_CFAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','005','NW0','NXA_CESCR+NXA_COD','NW0_CESCR+NW0_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','006','NWC','NXA_CESCR+NXA_COD','NWC_CESCR+NWC_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','007','NWD','NXA_CESCR+NXA_COD','NWD_CESCR+NWD_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','008','NUF','NXA_CESCR+NXA_COD','NUF_CESCR+NUF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','009','NXB','NXA_CESCR+NXA_COD','NXB_CESCR+NXB_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','010','NXF','NXA_CESCR+NXA_COD','NXF_CESCR+NXF_COD','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','011','NXD','NXA_CESCR+NXA_COD','NXD_CESCR+NXD_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','012','NXE','NXA_CESCR+NXA_COD','NXE_CESCR+NXE_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXA','013','NVZ','NXA_CESCR+NXA_COD','NVZ_CESCR+NVZ_CFATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXK','001','NT0','NXK_COD','NT0_DESPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXK','002','NXL','NXK_COD','NXL_CDEPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NXT','001','NT9','NXT_COD','NT9_CNEGOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NXU','001','NT9','NXU_COD','NT9_CSITUA','S','1','N','','S','S'} )
aAdd( aSX9, {'NXY','001','NT4','NXY_COD','NT4_CADITI','S','1','N','','S','S'} )
aAdd( aSX9, {'NXZ','001','NXY','NXZ_COD','NXY_CTIPO','S','1','N','','S','S'} )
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
aAdd( aSX9, {'NYB','001','NYB','NYB_COD','NYB_CORIG','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','002','NYC','NYB_COD','NYC_CTPASJ','S','1','N','','','S'} )
aAdd( aSX9, {'NYB','003','NUZ','NYB_COD','NUZ_CTAJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','004','NVJ','NYB_COD','NVJ_CASJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','005','NVJ','NYB_COD','NVJ_CPESQ','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','006','NYD','NYB_COD','NYD_CTPASJ','S','1','N','','','S'} )
aAdd( aSX9, {'NYB','007','NSZ','NYB_COD','NSZ_TIPOAS','S','1','N','','S','S'} )
aAdd( aSX9, {'NYB','008','NVL','NYB_COD','NVL_CTIPOA','S','1','N','','S','S'} )
aAdd( aSX9, {'NYI','001','NWU','NYI_COD','NWU_CTPOUT','S','1','N','','S','S'} )
aAdd( aSX9, {'NYJ','001','NT4','NYJ_COD','NT4_CUNIDA','S','1','N','','S','S'} )
aAdd( aSX9, {'NYQ','001','NYP','NYQ_COD','NYP_CSTATU','S','1','N','','S','S'} )
aAdd( aSX9, {'NYV','001','NYY','NYV_CODCFG+NYV_TIPO','NYY_CODCFG+NYY_TIPO','S','1','N','','S','S'} )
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
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao da Pre-Fatura' )

PutHelp( "PNX0_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da situação da pré-fatura' )

PutHelp( "PNX0_DSITUA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DSITUA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Pre-Fatura' )

PutHelp( "PNX0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Data de Emissao' )

PutHelp( "PNX0_DTEMI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DTEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda' )

PutHelp( "PNX0_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda' )

PutHelp( "PNX0_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNX0_VLFATH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VLFATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Despesa' )

PutHelp( "PNX0_VLFATD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VLFATD" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto Linear no contrato da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX0_DESCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DESCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Desconto Especial (% ou Valor)' )

PutHelp( "PNX0_TPDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_TPDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto nos honorários' )

PutHelp( "PNX0_DESCH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de desconto nos honorários' )

PutHelp( "PNX0_PDESCH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_PDESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor total de desconto na pré-fatura.' )

PutHelp( "PNX0_VDESCT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VDESCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Acréscimo' )

PutHelp( "PNX0_TPACRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_TPACRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de acréscimo nos honorários' )

PutHelp( "PNX0_ACRESH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_ACRESH" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de acréscimo nos honorários' )

PutHelp( "PNX0_PACREH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_PACREH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNX0_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Escritorio' )

PutHelp( "PNX0_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNX0_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Contrato' )

PutHelp( "PNX0_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juncao Contratos' )

PutHelp( "PNX0_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisor através da sigla.' )

PutHelp( "PNX0_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Revisor' )

PutHelp( "PNX0_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Revisor' )

PutHelp( "PNX0_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Inicial Time Sheet' )

PutHelp( "PNX0_DINITS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DINITS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Final Time Sheet' )

PutHelp( "PNX0_DFIMTS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DFIMTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Inicio Despesas' )

PutHelp( "PNX0_DINIDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DINIDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Final das Despesas' )

PutHelp( "PNX0_DFIMDP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DFIMDP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Inicio Lanc Tabelado' )

PutHelp( "PNX0_DINITB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DINITB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Final Lanc Tabelado' )

PutHelp( "PNX0_DFIMTB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DFIMTB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Final do Fixo' )

PutHelp( "PNX0_DFIMFX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DFIMFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Inicio do Fixo' )

PutHelp( "PNX0_DINIFX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DINIFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ult usuario refez a pre' )

PutHelp( "PNX0_USRALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_USRALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ult data alteracao pre' )

PutHelp( "PNX0_DTALT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DTALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição se Existe Time Sheet na pre' )

PutHelp( "PNX0_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Existe Despesa na pre' )

PutHelp( "PNX0_DESP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Existe Lanc Tabelado pre?' )

PutHelp( "PNX0_LANTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_LANTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Existe Hon Fixo na pre' )

PutHelp( "PNX0_FIXO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_FIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Pre-Fatura de Fat Adic' )

PutHelp( "PNX0_FATADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_FATADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Pre-Fatura de Exito' )

PutHelp( "PNX0_CODEXI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CODEXI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Grupo de Clientes' )

PutHelp( "PNX0_CGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Grupo Clientes' )

PutHelp( "PNX0_DGRUPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DGRUPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNX0_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Loja' )

PutHelp( "PNX0_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNX0_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fatura Adicional' )

PutHelp( "PNX0_CFTADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CFTADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo de Exito' )

PutHelp( "PNX0_CPAREX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CPAREX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contato' )

PutHelp( "PNX0_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Contato' )

PutHelp( "PNX0_DCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Honorarios' )

PutHelp( "PNX0_CTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Tipo de Hon' )

PutHelp( "PNX0_DTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao Cobranca Pre' )

PutHelp( "PNX0_SITCB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_SITCB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Situacao Cob' )

PutHelp( "PNX0_DSITCB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DSITCB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Inclusao da Pre' )

PutHelp( "PNX0_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Pre-Fatura Revisada?' )

PutHelp( "PNX0_REVIS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_REVIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Liberacao Revisao' )

PutHelp( "PNX0_DTLIB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DTLIB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Emissao da Pre' )

PutHelp( "PNX0_TPEMI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_TPEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Observacao Faturamento' )

PutHelp( "PNX0_OBSFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_OBSFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod do Usuario' )

PutHelp( "PNX0_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Marcador' )

PutHelp( "PNX0_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de ajuste que será feito' )
aAdd( aHlpPor, 'ao reduzir o valor total de TSs sendo' )
aAdd( aHlpPor, 'que para o conteúdo igual a 1 o sistema' )
aAdd( aHlpPor, 'apenas reduzirá o tempo revisado dos' )
aAdd( aHlpPor, 'TSs, quando for 2 dividirá apenas o' )
aAdd( aHlpPor, 'último e sendo 3 efetua a divisão de' )
aAdd( aHlpPor, 'todos os TSs da pré-fatura' )
aAdd( aHlpPor, 'proporcionalmente.' )

PutHelp( "PNX0_ALTPER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_ALTPER" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Time Sheet' )

PutHelp( "PNX0_VTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Maxima de Emissao' )

PutHelp( "PNX0_DMAXEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DMAXEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual do valor' )

PutHelp( "PNX0_PERFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_PERFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Valor Honorario da Fatura' )

PutHelp( "PNX0_VLRHFA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VLRHFA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Despesa da Fatura' )

PutHelp( "PNX0_VLRDFA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_VLRDFA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Fatura Antiga (Canc)' )

PutHelp( "PNX0_FATOLD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_FATOLD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Esc Fat Ant(Canc)' )

PutHelp( "PNX0_ESCOLD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_ESCOLD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Idioma Relatorio' )

PutHelp( "PNX0_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuario de Emissao da Pre-Fatura' )

PutHelp( "PNX0_USUEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_USUEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário da emissão.' )

PutHelp( "PNX0_DUSUEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DUSUEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação do revisor' )

PutHelp( "PNX0_OBSREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_OBSREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação do redator' )

PutHelp( "PNX0_OBSRED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_OBSRED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma do relatório da pré' )

PutHelp( "PNX0_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Exibe o nome do participante que' )
aAdd( aHlpPor, 'realizou alguma alteração na pré-fatura' )

PutHelp( "PNX0_DUSRAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DUSRAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Exibe o código do participante que' )
aAdd( aHlpPor, 'realizou o cancelamento (ou' )
aAdd( aHlpPor, 'substituição) da pré-fatura' )

PutHelp( "PNX0_USRCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_USRCAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Exibe o nome do participante que' )
aAdd( aHlpPor, 'realizou o cancelmaneto (ou' )
aAdd( aHlpPor, 'substituição) da pré-fatura' )

PutHelp( "PNX0_DUSRCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX0_DUSRCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Marcar' )

PutHelp( "PNX1_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Pre-fatura' )

PutHelp( "PNX1_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNX1_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNX1_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNX1_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNX1_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Contrato' )

PutHelp( "PNX1_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNX1_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNX1_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juncao Contratos' )

PutHelp( "PNX1_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Juncao Contratos' )

PutHelp( "PNX1_DJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNX1_VDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tabelado' )

PutHelp( "PNX1_VTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Desconto Especial no caso da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX1_VLDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VLDESC" )

aHlpPor := {}
aAdd( aHlpPor, '% Desconto de Especial' )

PutHelp( "PNX1_PCDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_PCDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto Linear no caso da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX1_VDESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VDESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor total de desconto no caso da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX1_VDESCT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VDESCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Percercentual de desconto Linear.' )

PutHelp( "PNX1_PDESCH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_PDESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Exito' )

PutHelp( "PNX1_VEXITO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VEXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor dos Time Sheets' )

PutHelp( "PNX1_VTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Ts Com Tabelado' )

PutHelp( "PNX1_VTSTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VTSTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Tabela Hon' )

PutHelp( "PNX1_CMOETH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CMOETH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda Tabela Hon' )

PutHelp( "PNX1_DMOETH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DMOETH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Redacao' )

PutHelp( "PNX1_REDAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_REDAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Time Sheet Revisado' )

PutHelp( "PNX1_TSREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_TSREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Despesa Revisada' )

PutHelp( "PNX1_DSPREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DSPREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Lanc Tabelado Revisado' )

PutHelp( "PNX1_TABREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_TABREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela Exito' )

PutHelp( "PNX1_CPAREX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CPAREX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Cond Exito' )

PutHelp( "PNX1_CODEXI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CODEXI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Time Sheet' )

PutHelp( "PNX1_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de despesas' )

PutHelp( "PNX1_DESP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Lanc Tabelado' )

PutHelp( "PNX1_LANTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_LANTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNX1_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Revisor' )

PutHelp( "PNX1_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Revisor' )

PutHelp( "PNX1_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Limite' )

PutHelp( "PNX1_VEXLIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VEXLIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Faixa Fat' )

PutHelp( "PNX1_VFXFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VFXFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Utilizado Faturas' )

PutHelp( "PNX1_VUTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VUTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Saldo Prox Faturas' )

PutHelp( "PNX1_VSLDPX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VSLDPX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Relatorio' )

PutHelp( "PNX1_DTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_DTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Tipo de Relatorio' )

PutHelp( "PNX1_CTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_CTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de Honorários Faturado' )

PutHelp( "PNX1_VHON  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX1_VHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Marcar' )

PutHelp( "PNX2_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNX2_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Pre-fatura' )

PutHelp( "PNX2_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Participante' )

PutHelp( "PNX2_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Participante' )

PutHelp( "PNX2_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da categoria' )

PutHelp( "PNX2_CCATEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CCATEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da categoria' )

PutHelp( "PNX2_DCATEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DCATEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNX2_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNX2_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNX2_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNX2_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Contrato' )

PutHelp( "PNX2_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNX2_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo do Caso' )

PutHelp( "PNX2_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Sequencial por Partic' )

PutHelp( "PNX2_CODSEQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CODSEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ut Particip Direta Client' )

PutHelp( "PNX2_UTCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_UTCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Minuto Part Direta' )

PutHelp( "PNX2_HRCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_HRCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Frac Part Direta' )

PutHelp( "PNX2_HFCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_HFCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ut Lancada Sem Part' )

PutHelp( "PNX2_UTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_UTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Minuto Lancada' )

PutHelp( "PNX2_HRLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_HRLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Frac Sem Part' )

PutHelp( "PNX2_HFLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_HFLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição das Uts Revisadas' )

PutHelp( "PNX2_UTR   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_UTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora-Minuto revisado' )

PutHelp( "PNX2_HORAR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_HORAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora fracionada revisada' )

PutHelp( "PNX2_TEMPOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_TEMPOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Hora' )

PutHelp( "PNX2_VALORH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_VALORH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Tab Honor' )

PutHelp( "PNX2_CMOTBH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CMOTBH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Moeda Tab Honor' )

PutHelp( "PNX2_DMOTBH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DMOTBH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Vl Moe Tab H' )

PutHelp( "PNX2_VLHTBH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_VLHTBH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Lanc. Tabelado' )

PutHelp( "PNX2_CLTAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CLTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Pre-fatura' )

PutHelp( "PNX2_CMOPRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_CMOPRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Moeda Pre' )

PutHelp( "PNX2_DMOPRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_DMOPRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Ts na moeda da pre' )

PutHelp( "PNX2_VALOR1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX2_VALOR1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequêncial' )

PutHelp( "PNX3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome tabela no Protheus' )

PutHelp( "PNX3_NEW   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_NEW" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome tabela no Legado' )

PutHelp( "PNX3_OLD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_OLD" )

aHlpPor := {}
aAdd( aHlpPor, 'Modelo de dados' )

PutHelp( "PNX3_MDL   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_MDL" )

aHlpPor := {}
aAdd( aHlpPor, 'DB/Alias Top' )

PutHelp( "PNX3_ENVTOP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_ENVTOP" )

aHlpPor := {}
aAdd( aHlpPor, 'Migrado?' )

PutHelp( "PNX3_MIGRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_MIGRA" )

aHlpPor := {}
aAdd( aHlpPor, 'XML Layout' )

PutHelp( "PNX3_XML   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX3_XML" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição da Filial do Sistema' )

PutHelp( "PNX4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Historico Da Cobranca' )

PutHelp( "PNX4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Da Pre-fatura' )

PutHelp( "PNX4_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Inclusao' )

PutHelp( "PNX4_DTINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_DTINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Hora de Inclusao' )

PutHelp( "PNX4_HRINC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_HRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Historico' )

PutHelp( "PNX4_HIST  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_HIST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario de Inclusao' )

PutHelp( "PNX4_USRINC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_USRINC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Saida Pre-fatura' )

PutHelp( "PNX4_DTSAID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_DTSAID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Saida Pre-fatura' )

PutHelp( "PNX4_HRSAID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_HRSAID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Retorno Pre-fatura' )

PutHelp( "PNX4_DTRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_DTRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Retorno Pre-fatura' )

PutHelp( "PNX4_HRRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_HRRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNX4_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Revisor' )

PutHelp( "PNX4_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Revisor' )

PutHelp( "PNX4_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX4_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNX5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo grupo de clientes' )

PutHelp( "PNX5_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição grupo cliente' )

PutHelp( "PNX5_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNX5_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNX5_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNX5_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNX5_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Contrato' )

PutHelp( "PNX5_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juncao Contrato' )

PutHelp( "PNX5_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Junção Contratos' )

PutHelp( "PNX5_DJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero Da Parcela' )

PutHelp( "PNX5_NPARC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_NPARC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Vencimento' )

PutHelp( "PNX5_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Desconto Honorarios' )

PutHelp( "PNX5_DESCH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Porcentagem desconto Hon' )

PutHelp( "PNX5_PDESCH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_PDESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de acréscimo nos honorários' )

PutHelp( "PNX5_ACRESH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_ACRESH" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de acréscimo nos honorários' )
aAdd( aHlpPor, 'da fatura.' )

PutHelp( "PNX5_PACREH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_PACREH" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Valor Fixo Honorarios' )

PutHelp( "PNX5_VLFIXH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_VLFIXH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNX5_VLFATH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_VLFATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Fixo despesas' )

PutHelp( "PNX5_VLFIXD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_VLFIXD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNX5_VLFATD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_VLFATD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNX5_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Escritorio' )

PutHelp( "PNX5_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda Caso' )

PutHelp( "PNX5_CMOEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CMOEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Simbolo Moeda' )

PutHelp( "PNX5_DMOEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DMOEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Lim Resp Minuta' )

PutHelp( "PNX5_DTLRES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DTLRES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Adiantamento' )

PutHelp( "PNX5_VLADIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_VLADIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente tem Adiantamento' )

PutHelp( "PNX5_TEMADI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_TEMADI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Calcula Vlr Disponivel' )

PutHelp( "PNX5_CALDIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CALDIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Time Sheet' )

PutHelp( "PNX5_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição se Tem despesa' )

PutHelp( "PNX5_DES   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Tabelado' )

PutHelp( "PNX5_TAB   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_TAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Fixo' )

PutHelp( "PNX5_FIXO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_FIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se tem Fatura Adicional' )

PutHelp( "PNX5_FATADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_FATADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Exito' )

PutHelp( "PNX5_EXITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_EXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Pre-fatura' )

PutHelp( "PNX5_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela Fixo' )

PutHelp( "PNX5_CFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fatura Adicional' )

PutHelp( "PNX5_CFATAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CFATAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela de Exito' )

PutHelp( "PNX5_CEXITO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CEXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Ini Honorarios' )

PutHelp( "PNX5_DREFIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição da Dt Ref Fim Honorarios' )

PutHelp( "PNX5_DREFFH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFFH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Ini despesas' )

PutHelp( "PNX5_DREFID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Fim despesas' )

PutHelp( "PNX5_DREFFD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFFD" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Referência Inicial' )

PutHelp( "PNX5_DREFIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Referência Final de Tabelados' )

PutHelp( "PNX5_DREFFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_DREFFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Texto da Fatura' )

PutHelp( "PNX5_TEXFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_TEXFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Qtde de Vias Da Carta' )

PutHelp( "PNX5_QVIAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_QVIAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Qtde de Vias Da Boleto' )

PutHelp( "PNX5_QVIAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_QVIAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Qtde de Vias do Relat' )

PutHelp( "PNX5_QVIAR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_QVIAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario.' )

PutHelp( "PNX5_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX5_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNX6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Fila Impressão' )

PutHelp( "PNX6_CFILA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_CFILA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Moeda' )

PutHelp( "PNX6_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição da Moeda' )

PutHelp( "PNX6_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor da Cotação 1' )

PutHelp( "PNX6_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Origem da Cotação: 1 - Pagadores; 2 -' )
aAdd( aHlpPor, 'Pré-Fatura' )

PutHelp( "PNX6_ORIGEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX6_ORIGEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNX7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Fila Geracao Fatura' )

PutHelp( "PNX7_CFILA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_CFILA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNX7_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Loja' )

PutHelp( "PNX7_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNX7_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNX7_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do Caso' )

PutHelp( "PNX7_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX7_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Marcar' )

PutHelp( "PNX8_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Pre-fatura' )

PutHelp( "PNX8_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNX8_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNX8_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNX8_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo do Contrato' )

PutHelp( "PNX8_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Contrato' )

PutHelp( "PNX8_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Junção Contratos' )

PutHelp( "PNX8_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Juncao Contratos' )

PutHelp( "PNX8_DJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNX8_VHON  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNX8_VDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tabelado' )

PutHelp( "PNX8_VTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Lancamento tabelado.' )

PutHelp( "PNX8_VLLTLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VLLTLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Desconto Especial no contrato da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX8_VLDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VLDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto Linear no contrato da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX8_VDESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VDESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor total de desconto no contrato da' )
aAdd( aHlpPor, 'pré-fatura.' )

PutHelp( "PNX8_VDESCT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VDESCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor do Fixo' )

PutHelp( "PNX8_VFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Fixo' )

PutHelp( "PNX8_VLFXLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VLFXLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor dos Time Sheets' )

PutHelp( "PNX8_VTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Time Sheet' )

PutHelp( "PNX8_VLTSLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VLTSLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Ts Com Tabelado' )

PutHelp( "PNX8_VTSTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VTSTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Limite' )

PutHelp( "PNX8_VEXLIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VEXLIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Fixo' )

PutHelp( "PNX8_VEXFX ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VEXFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Hora' )

PutHelp( "PNX8_VEXHR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VEXHR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Faixa Fat' )

PutHelp( "PNX8_VFXFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VFXFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de fatura adicional' )

PutHelp( "PNX8_VLFALM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VLFALM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Utilizado Faturas' )

PutHelp( "PNX8_VUTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VUTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Saldo Prox Faturas' )

PutHelp( "PNX8_VSLDPX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_VSLDPX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Tabela Hon' )

PutHelp( "PNX8_CMOETH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CMOETH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Moeda Tabela Hon' )

PutHelp( "PNX8_DMOETH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DMOETH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Time Sheet Revisado' )

PutHelp( "PNX8_TSREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TSREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Despesa Revisada' )

PutHelp( "PNX8_DSPREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DSPREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Lanc Tabelado Revisado' )

PutHelp( "PNX8_TABREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TABREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela Fixo' )

PutHelp( "PNX8_CPARFX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CPARFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo Fatura Adicional' )

PutHelp( "PNX8_CFTADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CFTADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Fixo' )

PutHelp( "PNX8_FIXO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_FIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Fat Adic' )

PutHelp( "PNX8_FATADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_FATADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Cond Exito' )

PutHelp( "PNX8_CODEXI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CODEXI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Time Sheet' )

PutHelp( "PNX8_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de despesas' )

PutHelp( "PNX8_DESP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Lanc Tabelado' )

PutHelp( "PNX8_LANTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_LANTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'revisor' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNX8_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Revisor' )

PutHelp( "PNX8_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Revisor' )

PutHelp( "PNX8_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Cobrança por Hora' )

PutHelp( "PNX8_TPCOBH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TPCOBH" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de cobrança por fixo' )

PutHelp( "PNX8_TPCOBF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TPCOBF" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Honorários Não Cobráveis' )

PutHelp( "PNX8_TPNCOB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX8_TPNCOB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNX9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo do Cliente' )

PutHelp( "PNX9_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNX9_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNX9_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juncao Contratos' )

PutHelp( "PNX9_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNX9_VHON  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNX9_VDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Tabelado' )

PutHelp( "PNX9_VTAB  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de desconto' )

PutHelp( "PNX9_VLDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VLDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor desconto Original' )

PutHelp( "PNX9_VDESCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VDESCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição doValor do Fixo' )

PutHelp( "PNX9_VFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor dos Time Sheets' )

PutHelp( "PNX9_VTS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Ts Com Tabelado' )

PutHelp( "PNX9_VTSTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VTSTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Limite' )

PutHelp( "PNX9_VEXLIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VEXLIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Fixo' )

PutHelp( "PNX9_VEXFX ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VEXFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Exc Hora' )

PutHelp( "PNX9_VEXHR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VEXHR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Faixa Fat' )

PutHelp( "PNX9_VFXFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VFXFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Utilizado Faturas' )

PutHelp( "PNX9_VUTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VUTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Saldo Prox Faturas' )

PutHelp( "PNX9_VSLDPX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_VSLDPX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Usuario' )

PutHelp( "PNX9_CODUSR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CODUSR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela Fixo' )

PutHelp( "PNX9_CPARFX", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CPARFX" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fatura Adicional' )

PutHelp( "PNX9_CFTADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CFTADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Fixo' )

PutHelp( "PNX9_FIXO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_FIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Fat Adic' )

PutHelp( "PNX9_FATADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_FATADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Cond Exito' )

PutHelp( "PNX9_CODEXI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CODEXI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Time Sheet' )

PutHelp( "PNX9_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de despesas' )

PutHelp( "PNX9_DESP  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_DESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura de Lanc Tabelado' )

PutHelp( "PNX9_LANTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_LANTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Tipo de Relatorio' )

PutHelp( "PNX9_CTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Revisor' )

PutHelp( "PNX9_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Moeda da Fatura' )

PutHelp( "PNX9_CMOEFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CMOEFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Pre-Fatura' )

PutHelp( "PNX9_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NX9_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNXA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNXA_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Fatura' )

PutHelp( "PNXA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Registro' )

PutHelp( "PNXA_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data Emissao' )

PutHelp( "PNXA_DTEMI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Vencimento' )

PutHelp( "PNXA_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao' )

PutHelp( "PNXA_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data de Cancelamento' )

PutHelp( "PNXA_DTCANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTCANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Moeda' )

PutHelp( "PNXA_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição da Sigla Da Moeda' )

PutHelp( "PNXA_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Liquido' )

PutHelp( "PNXA_VALLIQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VALLIQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNXA_VLFATH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLFATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNXA_VLFATD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLFATD" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do desconto Total' )

PutHelp( "PNXA_VLDESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLDESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de acréscimo nos honorários' )

PutHelp( "PNXA_VLACRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLACRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentual IRRF' )

PutHelp( "PNXA_PIRRF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PIRRF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do IRRF' )

PutHelp( "PNXA_IRRF  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_IRRF" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentual PIS' )

PutHelp( "PNXA_PPIS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PPIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do PIS' )

PutHelp( "PNXA_PIS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentual COFINS' )

PutHelp( "PNXA_PCOFIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PCOFIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do COFINS' )

PutHelp( "PNXA_COFINS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_COFINS" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentual CSLL' )

PutHelp( "PNXA_PCSLL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PCSLL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do CSLL' )

PutHelp( "PNXA_CSLL  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CSLL" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentual INSS' )

PutHelp( "PNXA_PINSS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PINSS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do INSS' )

PutHelp( "PNXA_INSS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_INSS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do ISS' )

PutHelp( "PNXA_ISS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_ISS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo grupo de clientes' )

PutHelp( "PNXA_CGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição grupo clientes' )

PutHelp( "PNXA_DGRPCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DGRPCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Codigo do Cliente' )

PutHelp( "PNXA_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNXA_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Juncao Contratos' )

PutHelp( "PNXA_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Juncao Contratos' )

PutHelp( "PNXA_DJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNXA_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Contrato' )

PutHelp( "PNXA_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cancelado por WO' )

PutHelp( "PNXA_WO    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_WO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Ini Honorarios' )

PutHelp( "PNXA_DREFIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Fim Honorarios' )

PutHelp( "PNXA_DREFFH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFFH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Dt Ref Ini despesas' )

PutHelp( "PNXA_DREFID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Dt Ref Fim despesas' )

PutHelp( "PNXA_DREFFD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFFD" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Referência Inicial de Tabelados' )

PutHelp( "PNXA_DREFIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Referênca Final de Tabelados' )

PutHelp( "PNXA_DREFFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DREFFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Time Sheet' )

PutHelp( "PNXA_TS    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem despesa' )

PutHelp( "PNXA_DES   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Tabelado' )

PutHelp( "PNXA_TAB   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Fixo' )

PutHelp( "PNXA_FIXO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Exito' )

PutHelp( "PNXA_EXITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_EXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição se Tem Fatura Adicional' )

PutHelp( "PNXA_FATADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FATADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'responsável da fatura' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNXA_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Reponsavel Da Fatura' )

PutHelp( "PNXA_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome Resp Da Fatura' )

PutHelp( "PNXA_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Observacao' )

PutHelp( "PNXA_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Razao Social Na Fatura' )

PutHelp( "PNXA_RAZSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_RAZSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Endereco Entrega Fatura' )

PutHelp( "PNXA_ENDENT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_ENDENT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Pagador' )

PutHelp( "PNXA_TPPAG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TPPAG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do CNPJ/CPF' )

PutHelp( "PNXA_CGCCPF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CGCCPF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Pais de Entrega Da Fatura' )

PutHelp( "PNXA_PAIS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PAIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Estado de Entrega Fatura' )

PutHelp( "PNXA_ESTADO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_ESTADO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cidade de Entrega Fatura' )

PutHelp( "PNXA_CIDADE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CIDADE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Bairro de Entrega Fatura' )

PutHelp( "PNXA_BAIRRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_BAIRRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cep de Entrega Da Fatura' )

PutHelp( "PNXA_CEP   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CEP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Logradouro de Entrega Fat' )

PutHelp( "PNXA_LOGRAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_LOGRAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Inscricao Estadual' )

PutHelp( "PNXA_INSEST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_INSEST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Inscricao Municipal' )

PutHelp( "PNXA_INSMUN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_INSMUN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Fixo Honorarios?' )

PutHelp( "PNXA_VLFIXH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLFIXH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Original Honorarios' )

PutHelp( "PNXA_VLORIH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLORIH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Fixo Despesa?' )

PutHelp( "PNXA_VLFIXO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Original despesas' )

PutHelp( "PNXA_VLORID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLORID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Motivo de Cancelamento' )

PutHelp( "PNXA_CMOTCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CMOTCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Mot Can' )

PutHelp( "PNXA_DMOTCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DMOTCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Texto Fatura' )

PutHelp( "PNXA_TXTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TXTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Calculo Vlr Disponivel' )

PutHelp( "PNXA_CALDIS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CALDIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Util Adiantamento' )

PutHelp( "PNXA_VUADIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VUADIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Solic Adiantamento' )

PutHelp( "PNXA_VSADIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VSADIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do E-Mail Envio' )

PutHelp( "PNXA_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Carta de Cobranca Enviada' )

PutHelp( "PNXA_CRTENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CRTENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Relatorio Enviado' )

PutHelp( "PNXA_RELENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_RELENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Recibo Enviado' )

PutHelp( "PNXA_RECENV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_RECENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do E-mail Enviado' )

PutHelp( "PNXA_MAILEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_MAILEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do participante de Cancelamento da' )
aAdd( aHlpPor, 'Fatura' )

PutHelp( "PNXA_SIGLA4", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SIGLA4" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario Que Cancelou Fat' )

PutHelp( "PNXA_USRCAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_USRCAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Participante que Efetuou o' )
aAdd( aHlpPor, 'Cancelamento' )

PutHelp( "PNXA_DUSRCA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DUSRCA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Pre-fatura' )

PutHelp( "PNXA_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Forma de pag das faturas' )

PutHelp( "PNXA_FPAGTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FPAGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fatura Adicional' )

PutHelp( "PNXA_CFTADC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CFTADC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Banco' )

PutHelp( "PNXA_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Agencia' )

PutHelp( "PNXA_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Conta' )

PutHelp( "PNXA_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Esc Fat Subs' )

PutHelp( "PNXA_CESCSU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CESCSU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Fatura Substituida' )

PutHelp( "PNXA_CFTSUB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CFTSUB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Vl Liquido Moeda Nacional' )

PutHelp( "PNXA_VLIQMN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLIQMN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Honorarios Moeda Nacional' )

PutHelp( "PNXA_FATHMN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FATHMN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Despesas Moeda Nacional' )

PutHelp( "PNXA_FATDMN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FATDMN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Desconto Moeda Nacional' )

PutHelp( "PNXA_DESCMN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DESCMN" )

aHlpPor := {}
aAdd( aHlpPor, 'Acrescimo na Moeda Nacional' )

PutHelp( "PNXA_ACREMN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_ACREMN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo de Marca' )

PutHelp( "PNXA_OK    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_OK" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cliente Pagador' )

PutHelp( "PNXA_CFILA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CFILA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente Pagador' )

PutHelp( "PNXA_CLIPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Loja Pagador' )

PutHelp( "PNXA_LOJPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_LOJPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do cliente pagador' )

PutHelp( "PNXA_DCLIPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DCLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contato' )

PutHelp( "PNXA_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Contato' )

PutHelp( "PNXA_DCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nota Fiscal Gerada' )

PutHelp( "PNXA_NFGER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_NFGER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Condicao Pagamento' )

PutHelp( "PNXA_CCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Condicao Pagamento' )

PutHelp( "PNXA_DCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Doc Fiscal' )

PutHelp( "PNXA_DOC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Serie Documento Fiscal' )

PutHelp( "PNXA_SERIE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SERIE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Titulo Gerado' )

PutHelp( "PNXA_TITGER", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TITGER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Percentual valor da Pre' )

PutHelp( "PNXA_PERFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_PERFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fatura Atual (Substituta)' )

PutHelp( "PNXA_FATATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_FATATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód carta cobrança' )

PutHelp( "PNXA_CCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Escritorio Atual (subst.)' )

PutHelp( "PNXA_ESCATU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_ESCATU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Idioma Relatorio' )

PutHelp( "PNXA_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Idioma Carta' )

PutHelp( "PNXA_CIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Faturamento' )

PutHelp( "PNXA_CTPFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CTPFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Relat Para a Fatura' )

PutHelp( "PNXA_TPREL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_TPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o código do Tipo de Fatura.' )

PutHelp( "PNXA_CTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'de emissão através da sigla.' )

PutHelp( "PNXA_SIGLA2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SIGLA2" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuário de emissão da fatura.' )

PutHelp( "PNXA_USUEMI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_USUEMI" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário da emissão.' )

PutHelp( "PNXA_DUSUEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DUSUEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do participante de alteração' )

PutHelp( "PNXA_SIGLA3", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SIGLA3" )

aHlpPor := {}
aAdd( aHlpPor, 'Último usuário que efetuou alteração na' )
aAdd( aHlpPor, 'data de vencimento da fatura.' )

PutHelp( "PNXA_USRALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_USRALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do último usuário que efetuou' )
aAdd( aHlpPor, 'alteração na data de vencimento da' )
aAdd( aHlpPor, 'fatura.' )

PutHelp( "PNXA_DUSRAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DUSRAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da última alteração na data de' )
aAdd( aHlpPor, 'vencimento da fatura.' )

PutHelp( "PNXA_DTALVE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTALVE" )

aHlpPor := {}
aAdd( aHlpPor, 'Desconto linear' )

PutHelp( "PNXA_VLDSCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLDSCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Desconto especial' )

PutHelp( "PNXA_VLDSCE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLDSCE" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do desconto do Pagador - o' )
aAdd( aHlpPor, 'desconto do pagador é aplicado após' )
aAdd( aHlpPor, 'calcular os demais descontos' )

PutHelp( "PNXA_VLDSCP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_VLDSCP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do idioma' )

PutHelp( "PNXA_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do idioma' )

PutHelp( "PNXA_DIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao tipo carta' )

PutHelp( "PNXA_DCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao tipo relatorio' )

PutHelp( "PNXA_DTPREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTPREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao tipo fatura' )

PutHelp( "PNXA_DTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_DTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da parcela de fixo' )

PutHelp( "PNXA_CFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_CFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de integracao com o SISCOSERV' )
aAdd( aHlpPor, 'referente a emissao da fatura' )

PutHelp( "PNXA_SISCOE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SISCOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de integracao com o SISCOSERV' )
aAdd( aHlpPor, 'referente ao cancelamento/WO da fatura' )

PutHelp( "PNXA_SISCOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SISCOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Log de erro na integração SISCOSERV, ou' )
aAdd( aHlpPor, 'seja, será gravado o motivo que não' )
aAdd( aHlpPor, 'permitiu ocorrer a integração.' )

PutHelp( "PNXA_SISLOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXA_SISLOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNXB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNXB_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Fatura' )

PutHelp( "PNXB_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNXB_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNXB_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNXB_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNXB_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Contrato' )

PutHelp( "PNXB_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Vlr Faturado Honor Caso' )

PutHelp( "PNXB_VLFATH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLFATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Time Sheet' )

PutHelp( "PNXB_VLTSLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLTSLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Lancamento tabelado' )

PutHelp( "PNXB_VLLTLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLLTLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de parcela de Fixo' )

PutHelp( "PNXB_VLFXLM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLFXLM" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Limite de Fatura adicional' )

PutHelp( "PNXB_VLFALM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLFALM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Vlr Faturado desp Caso' )

PutHelp( "PNXB_VLFATD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLFATD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Anterior Usado Fat' )

PutHelp( "PNXB_SLDANT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_SLDANT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Proximas Faturas' )

PutHelp( "PNXB_SLDPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_SLDPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Honorarios - Fx Val' )

PutHelp( "PNXB_VLHFV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VLHFV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Saldo Atual Limite Fatura' )

PutHelp( "PNXB_SLDLF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_SLDLF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Desconto Valor Limite' )

PutHelp( "PNXB_DVLLIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DVLLIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Rateado Da Fatura' )

PutHelp( "PNXB_DRATF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DRATF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Cod Tipo Honorarios' )

PutHelp( "PNXB_CTPHON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_CTPHON" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor do acréscimo da Fatura rateado' )
aAdd( aHlpPor, 'para o contrato' )

PutHelp( "PNXB_ARATF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_ARATF" )

aHlpPor := {}
aAdd( aHlpPor, 'Desconto Linear rateado no contrato' )

PutHelp( "PNXB_DRATL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DRATL" )

aHlpPor := {}
aAdd( aHlpPor, 'Desconto Especial rateado no contrato' )

PutHelp( "PNXB_DRATE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DRATE" )

aHlpPor := {}
aAdd( aHlpPor, 'Desconto do Pagador rateado no contrato' )

PutHelp( "PNXB_DRATP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_DRATP" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Fixo' )

PutHelp( "PNXB_VFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXB_VFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNXC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNXC_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo da Fatura' )

PutHelp( "PNXC_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNXC_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNXC_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNXC_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Contrato' )

PutHelp( "PNXC_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Contrato' )

PutHelp( "PNXC_DCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNXC_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Caso' )

PutHelp( "PNXC_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Honorarios' )

PutHelp( "PNXC_VLTS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de despesas' )

PutHelp( "PNXC_VLDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do  Valor de Honor Tabelado' )

PutHelp( "PNXC_VLTAB ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Rateado Da Fatura' )

PutHelp( "PNXC_DRATF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DRATF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Redacao do Caso P/ Fatura' )

PutHelp( "PNXC_REDAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_REDAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor de Exito' )

PutHelp( "PNXC_VLEXIT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLEXIT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Time Sheet Com Tab' )

PutHelp( "PNXC_VLTSTB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLTSTB" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor dos Honorarios Faturados' )

PutHelp( "PNXC_VLHFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLHFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor das Despesas Faturado' )

PutHelp( "PNXC_VLDFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_VLDFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Acrescimo Rat da Fatura' )

PutHelp( "PNXC_ARATF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_ARATF" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto linear' )

PutHelp( "PNXC_DRATL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DRATL" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto especial' )

PutHelp( "PNXC_DRATE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DRATE" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto do pagador' )

PutHelp( "PNXC_DRATP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_DRATP" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de desconto linear' )

PutHelp( "PNXC_PDESCH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXC_PDESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNXD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Fatura' )

PutHelp( "PNXD_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Escritorio' )

PutHelp( "PNXD_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do contrato' )

PutHelp( "PNXD_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Cliente' )

PutHelp( "PNXD_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Loja' )

PutHelp( "PNXD_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Cliente' )

PutHelp( "PNXD_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Caso' )

PutHelp( "PNXD_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Caso' )

PutHelp( "PNXD_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNXD_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo do Participante' )

PutHelp( "PNXD_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Nome do Participante' )

PutHelp( "PNXD_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria.' )

PutHelp( "PNXD_CCATEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CCATEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da categoria do Participante.' )

PutHelp( "PNXD_DCATEG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_DCATEG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Seq Por Partic' )

PutHelp( "PNXD_CSEQ  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CSEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ut Particip Direta Client' )

PutHelp( "PNXD_UTCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_UTCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Minuto Part Direta' )

PutHelp( "PNXD_HRCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HRCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Frac Part Direta' )

PutHelp( "PNXD_HFCLI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HFCLI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Minuto Lancada' )

PutHelp( "PNXD_HRLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HRLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Frac Sem Part' )

PutHelp( "PNXD_HFLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HFLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ut Lancada Sem Part' )

PutHelp( "PNXD_UTLANC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_UTLANC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Ut Revisada Sem Part' )

PutHelp( "PNXD_UTREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_UTREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Minuto Rev Sem Part' )

PutHelp( "PNXD_HRREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HRREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Hora Frac Rev Sem Part' )

PutHelp( "PNXD_HFREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_HFREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Moeda Da Tab Honor' )

PutHelp( "PNXD_CMOEDT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CMOEDT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Hora' )

PutHelp( "PNXD_VLHORA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_VLHORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor do Participante' )

PutHelp( "PNXD_VLADVG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_VLADVG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Lancto Tabelado' )

PutHelp( "PNXD_CODTAB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CODTAB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Da Moeda Da Fatura' )

PutHelp( "PNXD_CMOEDF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_CMOEDF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Valor Corrigido' )

PutHelp( "PNXD_VLCORR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_VLCORR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Desconto' )

PutHelp( "PNXD_DESCTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_DESCTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Acréscimo rateado.' )

PutHelp( "PNXD_ACRESC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXD_ACRESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrilção de tabela ao atusx' )

PutHelp( "PNXE_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Escritorio Fat' )

PutHelp( "PNXE_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Escrit D' )

PutHelp( "PNXE_FILIAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_FILIAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Cliente' )

PutHelp( "PNXE_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao de Codigo Da Loja' )

PutHelp( "PNXE_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Cliente' )

PutHelp( "PNXE_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Caso' )

PutHelp( "PNXE_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Caso' )

PutHelp( "PNXE_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo de despesa' )

PutHelp( "PNXE_CTPDSP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CTPDSP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Moeda Escrit despesa' )

PutHelp( "PNXE_CMOEDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_CMOEDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Valor de despesas' )

PutHelp( "PNXE_VLDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXE_VLDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Seq' )

PutHelp( "PNXF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod. Fatura' )

PutHelp( "PNXF_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod. Escrit.' )

PutHelp( "PNXF_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod. Moeda' )

PutHelp( "PNXF_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Moeda' )

PutHelp( "PNXF_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cotacao 1' )

PutHelp( "PNXF_COTAC1", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXF_COTAC1" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Sequencial' )

PutHelp( "PNXG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Pre-fatura' )

PutHelp( "PNXG_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código fila de impressão' )

PutHelp( "PNXG_FILA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_FILA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Cliente Pagador' )

PutHelp( "PNXG_CLIPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Loja Pagadora' )

PutHelp( "PNXG_LOJAPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_LOJAPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Cliente Pagador' )

PutHelp( "PNXG_DCLIPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DCLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Percentual' )

PutHelp( "PNXG_PERCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_PERCEN" )

aHlpPor := {}
aAdd( aHlpPor, '% Desconto Padrão' )

PutHelp( "PNXG_DESPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DESPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Contato' )

PutHelp( "PNXG_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Contato' )

PutHelp( "PNXG_DCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Pagamento' )

PutHelp( "PNXG_FPAGTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_FPAGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Condição de Pagamento' )

PutHelp( "PNXG_CCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Condição de Pagamento' )

PutHelp( "PNXG_DCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Vencimento do pagador.' )

PutHelp( "PNXG_DTVENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DTVENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Banco' )

PutHelp( "PNXG_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Agencia' )

PutHelp( "PNXG_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Conta' )

PutHelp( "PNXG_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Banco' )

PutHelp( "PNXG_DBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Agencia' )

PutHelp( "PNXG_DAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Moeda' )

PutHelp( "PNXG_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Simbolo da Moeda usada' )

PutHelp( "PNXG_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Relatório' )

PutHelp( "PNXG_CRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Relatório' )

PutHelp( "PNXG_DRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma do Relatório' )

PutHelp( "PNXG_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma do Relatório' )

PutHelp( "PNXG_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da carta de cobrança' )

PutHelp( "PNXG_CCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Carta de Cobrança' )

PutHelp( "PNXG_DCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Idioma da Carta.' )

PutHelp( "PNXG_CIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao do Idioma da Carta' )

PutHelp( "PNXG_DIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_DIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Contrato' )

PutHelp( "PNXG_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Parcela Fixo' )

PutHelp( "PNXG_CFIXO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CFIXO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Fatura Adicional' )

PutHelp( "PNXG_CFATAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CFATAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Fatura' )

PutHelp( "PNXG_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Escritório' )

PutHelp( "PNXG_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do WO' )

PutHelp( "PNXG_CWO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXG_CWO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do protocolo' )

PutHelp( "PNXH_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo de Protocolo' )

PutHelp( "PNXH_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc do tipo de protocolo' )

PutHelp( "PNXH_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo escritorio' )

PutHelp( "PNXH_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fatura' )

PutHelp( "PNXH_FAT   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_FAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Razao Social' )

PutHelp( "PNXH_RZSOC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_RZSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Logradouro do cliente' )

PutHelp( "PNXH_LOGRAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_LOGRAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Bairro do cliente' )

PutHelp( "PNXH_BAIRRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_BAIRRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de UF do cliente' )

PutHelp( "PNXH_UF    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_UF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de UF do cliente' )

PutHelp( "PNXH_CID   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_CID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Pais do cliente' )

PutHelp( "PNXH_PAIS  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_PAIS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CEP do cliente' )

PutHelp( "PNXH_CEP   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_CEP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Contato do cliente' )

PutHelp( "PNXH_CONTAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_CONTAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao' )

PutHelp( "PNXH_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXH_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Protocolo' )

PutHelp( "PNXI_CPROT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXI_CPROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Escritório' )

PutHelp( "PNXI_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXI_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da fatura' )

PutHelp( "PNXI_CFAT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXI_CFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Via' )

PutHelp( "PNXJ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do protocolo' )

PutHelp( "PNXJ_CPROT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_CPROT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de envio' )

PutHelp( "PNXJ_DTENV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_DTENV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data de recebimento' )

PutHelp( "PNXJ_DTREC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_DTREC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Observacao' )

PutHelp( "PNXJ_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Quem recebeu' )

PutHelp( "PNXJ_QUEMRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXJ_QUEMRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Desc Parcela' )

PutHelp( "PNXK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da Parcela' )

PutHelp( "PNXK_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXK_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ativo?' )

PutHelp( "PNXK_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXK_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNXL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Desc Parcela p/Idioma' )

PutHelp( "PNXL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrilção de Codigo Descricao Parcela' )

PutHelp( "PNXL_CDEPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_CDEPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Parcela' )

PutHelp( "PNXL_DESPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_DESPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Idioma' )

PutHelp( "PNXL_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Idioma' )

PutHelp( "PNXL_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Parcela p/Idioma' )

PutHelp( "PNXL_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXL_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Marcar ?' )

PutHelp( "PNXM_TKRET ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_TKRET" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Arquivo' )

PutHelp( "PNXM_NOMARQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_NOMARQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Envia E-mail?' )

PutHelp( "PNXM_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Ordem de Junção' )

PutHelp( "PNXM_ORDEM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_ORDEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Escritório da Fatura' )

PutHelp( "PNXM_CESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_CESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Fatura' )

PutHelp( "PNXM_CFATUR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_CFATUR" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Arquivo' )

PutHelp( "PNXM_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Fisico do Arquivo' )

PutHelp( "PNXM_NOMORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_NOMORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Caminho Original Arquivo' )

PutHelp( "PNXM_CPATH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXM_CPATH" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNXN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do documento padrão ebilling' )

PutHelp( "PNXN_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXN_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNXN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do serviço tabelado' )

PutHelp( "PNXN_CSRVTB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXN_CSRVTB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do serviço tabelado' )

PutHelp( "PNXN_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXN_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNXO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do documento padrão ebilling' )

PutHelp( "PNXO_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do serviço tabelado ebilling' )

PutHelp( "PNXO_CSRVTB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_CSRVTB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tabelado jurídico' )

PutHelp( "PNXO_CSRVTJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_CSRVTJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tabelado jurídico' )

PutHelp( "PNXO_DSRVTJ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_DSRVTJ" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNXO_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXO_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial' )

PutHelp( "PNXP_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Junção' )

PutHelp( "PNXP_CJCONT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CJCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Contrato' )

PutHelp( "PNXP_CCONTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CCONTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Cliente Pagador' )

PutHelp( "PNXP_CLIPG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja Pagadora' )

PutHelp( "PNXP_LOJAPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_LOJAPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente Pagador' )

PutHelp( "PNXP_DCLIPG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DCLIPG" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentagem da Divisão' )

PutHelp( "PNXP_PERCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_PERCEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Percentagem do Desconto Padrão' )

PutHelp( "PNXP_DESPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DESPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Contato' )

PutHelp( "PNXP_CCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Contato' )

PutHelp( "PNXP_DCONT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DCONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Forma de Pagamento' )

PutHelp( "PNXP_FPAGTO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_FPAGTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Condição de Pagamento' )

PutHelp( "PNXP_CCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Condição de Pagamento' )

PutHelp( "PNXP_DCDPGT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DCDPGT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Banco' )

PutHelp( "PNXP_CBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Agencia' )

PutHelp( "PNXP_CAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Conta' )

PutHelp( "PNXP_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Banco' )

PutHelp( "PNXP_DBANCO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DBANCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Agencia' )

PutHelp( "PNXP_DAGENC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DAGENC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Moeda' )

PutHelp( "PNXP_CMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição / Símbolo da Moeda' )

PutHelp( "PNXP_DMOE  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DMOE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Relatório' )

PutHelp( "PNXP_CRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Relatório' )

PutHelp( "PNXP_DRELAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DRELAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma do Relatório' )

PutHelp( "PNXP_CIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma do Relatório' )

PutHelp( "PNXP_DIDIO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DIDIO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma da Carta' )

PutHelp( "PNXP_CIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da carta de cobrança.' )

PutHelp( "PNXP_CCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_CCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma Carta' )

PutHelp( "PNXP_DIDIO2", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DIDIO2" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Carta de Cobrança.' )

PutHelp( "PNXP_DCARTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXP_DCARTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Ano-mês da cotação' )

PutHelp( "PNXQ_ANOMES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXQ_ANOMES" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda' )

PutHelp( "PNXQ_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXQ_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda' )

PutHelp( "PNXQ_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXQ_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação mensal' )

PutHelp( "PNXQ_COTAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXQ_COTAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNXR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da pré-fatura' )

PutHelp( "PNXR_CPREFT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_CPREFT" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da moeda' )

PutHelp( "PNXR_CMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_CMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda' )

PutHelp( "PNXR_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Cotação' )

PutHelp( "PNXR_COTAC ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_COTAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Origem da Cotação: 1 - Pagadores; 2 -' )
aAdd( aHlpPor, 'Pré-Fatura' )

PutHelp( "PNXR_ORIGEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_ORIGEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Identifica se a cotação foi alterada' )
aAdd( aHlpPor, 'pelo usuário, por cancelamento de Fatura' )
aAdd( aHlpPor, 'ou manteve a cotação original do' )
aAdd( aHlpPor, 'sistema.' )

PutHelp( "PNXR_ALTCOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXR_ALTCOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Sequencial da tabela.' )

PutHelp( "PNXT_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXT_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descricao da negociacao.' )

PutHelp( "PNXT_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXT_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Sequencial da tabela.' )

PutHelp( "PNXU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao situacao do envolvido.' )

PutHelp( "PNXU_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXU_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo de WO' )

PutHelp( "PNXV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Motivo de WO' )

PutHelp( "PNXV_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXV_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo de WO.' )

PutHelp( "PNXV_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXV_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Histórico de Observações' )

PutHelp( "PNXW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Nota do Correspondente' )

PutHelp( "PNXW_NOTA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_NOTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Correspondente' )

PutHelp( "PNXW_CODCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_CODCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Correspondente' )

PutHelp( "PNXW_LOJACR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_LOJACR" )

aHlpPor := {}
aAdd( aHlpPor, 'Observações' )

PutHelp( "PNXW_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da última alteração na observação' )

PutHelp( "PNXW_DATAUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_DATAUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Usuario de Alteração da Observação' )

PutHelp( "PNXW_CUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_CUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do usuário de alteração' )

PutHelp( "PNXW_DUSERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXW_DUSERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do assunto jurídico origem do' )
aAdd( aHlpPor, 'relacionamento (pai)' )

PutHelp( "PNXX_CAJURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXX_CAJURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do assunto jurídico destino do' )
aAdd( aHlpPor, 'relacionamento (filho)' )

PutHelp( "PNXX_CAJURD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXX_CAJURD" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do assunto jurídico' )

PutHelp( "PNXY_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial do aditivo' )

PutHelp( "PNXY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Aditivo' )

PutHelp( "PNXY_ADITIV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_ADITIV" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de assinatura do aditivo' )

PutHelp( "PNXY_DTASSI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_DTASSI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descritivo do aditivo' )

PutHelp( "PNXY_OBJETO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_OBJETO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de aditivo' )

PutHelp( "PNXY_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de aditivo' )

PutHelp( "PNXY_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Contrato' )

PutHelp( "PNXY_NUMCON", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXY_NUMCON" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNXZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial do tipo de aditivo' )

PutHelp( "PNXZ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXZ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de aditivo' )

PutHelp( "PNXZ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NXZ_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNY0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código sequencial do tipo de contrato' )

PutHelp( "PNY0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de contrato' )

PutHelp( "PNY0_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY0_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNY1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente' )

PutHelp( "PNY1_CCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_CCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da loja' )

PutHelp( "PNY1_CLOJA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_CLOJA" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente' )

PutHelp( "PNY1_DCLIEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DCLIEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Caso' )

PutHelp( "PNY1_DCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Caso' )

PutHelp( "PNY1_CCASO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_CCASO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data remanejamento' )

PutHelp( "PNY1_DTREM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DTREM" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do usuário' )

PutHelp( "PNY1_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante' )

PutHelp( "PNY1_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Participante' )

PutHelp( "PNY1_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Período inicial' )

PutHelp( "PNY1_PERINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_PERINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Período fim' )

PutHelp( "PNY1_PERFIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_PERFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Caso Revisado?' )

PutHelp( "PNY1_REVISA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_REVISA" )

aHlpPor := {}
aAdd( aHlpPor, 'Data Revisado' )

PutHelp( "PNY1_DTREVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DTREVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla Part Revisado' )

PutHelp( "PNY1_SGLREV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_SGLREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do participante revisor' )

PutHelp( "PNY1_CPARTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_CPARTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome Participante Revisor' )

PutHelp( "PNY1_DPARTR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_DPARTR" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação do Histórico' )

PutHelp( "PNY1_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequência do histórioco' )

PutHelp( "PNY1_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY1_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNY2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo que contem o código de' )
aAdd( aHlpPor, 'configuração da tabela NVK.' )

PutHelp( "PNY2_CCONF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY2_CCONF" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do grupo de clientes.' )

PutHelp( "PNY2_CGRUP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY2_CGRUP" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de descrição do grupo de clientes.' )

PutHelp( "PNY2_DGRUP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY2_DGRUP" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNY3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Subvara' )

PutHelp( "PNY3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da SubVara' )

PutHelp( "PNY3_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY3_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo de Localização do 3º Nivel' )

PutHelp( "PNY3_CLOC3N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY3_CLOC3N" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNY4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Sequencial do cadastro.' )

PutHelp( "PNY4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa  a descrição da modalidade de' )
aAdd( aHlpPor, 'licitação' )

PutHelp( "PNY4_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY4_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNY5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequencial da Tabela' )

PutHelp( "PNY5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do critério de julgamento.' )

PutHelp( "PNY5_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY5_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial do Sistema' )

PutHelp( "PNY6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código do tipo de marca' )

PutHelp( "PNY6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição do tipo de marca' )
aAdd( aHlpPor, '(Marcas; Patente de Invenção (PI);Modelo' )
aAdd( aHlpPor, 'de Utilidade (MU))' )

PutHelp( "PNY6_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY6_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de filial do sistema.' )

PutHelp( "PNY7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo sequencial de código do sistema.' )

PutHelp( "PNY7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da situação de marca' )
aAdd( aHlpPor, '(Marca Requerida, Marca Registrada e' )
aAdd( aHlpPor, 'Marca Arquivada).' )

PutHelp( "PNY7_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY7_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )

PutHelp( "PNY8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa o código da natureza de marca.' )

PutHelp( "PNY8_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY8_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Informa a descrição da natureza de marca' )
aAdd( aHlpPor, '(Produto, Serviço, Coletiva,' )
aAdd( aHlpPor, 'certificação)' )

PutHelp( "PNY8_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NY8_DESC" )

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
