#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} JUR118A
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function JUR118A( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando JUR118A", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk 
					If !IsInCallStack("U_JURTO118")
						MsgInfo( "Atualização Realizada.", "JUR118A" )
					EndIf
				Else
					MsgStop( "Atualização não Realizada.", "JUR118A" )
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
			MsgStop( "Atualização não Realizada.", "JUR118A" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "JUR118A" )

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

			KillInd()

			KillSXB()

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

aAdd( aSX2, {'NQ0',cPath,'NQ0'+cEmpr,'Tabelas Exportação Personaliza','Tablas Exportacion Personaliz','Custom.Export Tables',0,'C','','','N','NQ0_FILIAL+NQ0_COD','C','C',76} )
aAdd( aSX2, {'NQ1',cPath,'NQ1'+cEmpr,'Natureza Jurídica','Naturaleza Juridica','Legal Class',0,'C','','','N','NQ1_FILIAL+NQ1_COD','C','C',76} )
aAdd( aSX2, {'NQ2',cPath,'NQ2'+cEmpr,'RELAC EXPORTACAO PERSONALIZADA','RELAC EXPORTACION PERSONALIZAD','CUSTOMIZED EXPORT LIST',0,'C','','','N','NQ2_FILIAL+NQ2_COD','C','C',76} )
aAdd( aSX2, {'NQ3',cPath,'NQ3'+cEmpr,'Fila de Impressão','Fila de Impresion','Printing Queue',0,'C','','','N','NQ3_FILIAL+NQ3_FILORI+NQ3_CAJURI+NQ3_CUSER+NQ3_SECAO','C','C',76} )
aAdd( aSX2, {'NQ4',cPath,'NQ4'+cEmpr,'Objeto Jurídico','Objeto Juridico','Legal Object',0,'C','','','N','NQ4_FILIAL+NQ4_COD','C','C',76} )
aAdd( aSX2, {'NQ5',cPath,'NQ5'+cEmpr,'Config Exportação Personalizad','Config Exportacioon Personaliz','Cust.Export Config.',0,'C','','','N','NQ5_FILIAL+NQ5_COD','C','C',76} )
aAdd( aSX2, {'NQ6',cPath,'NQ6'+cEmpr,'Comarca','Jurisdiccion','City',0,'C','','','N','NQ6_FILIAL+NQ6_COD','C','C',76} )
aAdd( aSX2, {'NQ7',cPath,'NQ7'+cEmpr,'Prognóstico','Pronostico','Prognosis',0,'C','','','N','NQ7_FILIAL+NQ7_COD','C','C',76} )
aAdd( aSX2, {'NQ8',cPath,'NQ8'+cEmpr,'CAMPOS CONFIG EXP PERSONALIZAD','CAMPOS CONFIG EXP PERSONALIZAD','CUSTOMIZED EXP CONFIG FIELDS',0,'C','','','N','NQ8_FILIAL+NQ8_CCONFG+NQ8_CAMPO+NQ8_APE1NV+NQ8_APE2NV','C','C',76} )
aAdd( aSX2, {'NQ9',cPath,'NQ9'+cEmpr,'Campos do Relatório','Campos del Informe','Report Fields',0,'C','','','N','NQ9_FILIAL+NQ9_COD','C','C',76} )
aAdd( aSX2, {'NQA',cPath,'NQA'+cEmpr,'Tipo de Envolvimento','Tipo de Envolvimiento','Envolvement Type',0,'C','','','N','NQA_FILIAL+NQA_COD','C','C',76} )
aAdd( aSX2, {'NQB',cPath,'NQB'+cEmpr,'Especialidade','Especialidad','Specialty',0,'C','','','N','NQB_FILIAL+NQB_COD','C','C',76} )
aAdd( aSX2, {'NQC',cPath,'NQC'+cEmpr,'Localização de 2º nível','Localizacion de 2º nivel','Location of 2nd Level',0,'C','','','N','NQC_FILIAL+NQC_COD','C','C',76} )
aAdd( aSX2, {'NQD',cPath,'NQD'+cEmpr,'Controle de Abastecimento','Control de Abastecimiento','SUPPLY CONTROL',0,'C','','','S','','E','E',67} )
aAdd( aSX2, {'NQE',cPath,'NQE'+cEmpr,'Localização de 3º nível','Localizacion de 3º nivel','Location of 3rd Level',0,'C','','','N','NQE_FILIAL+NQE_COD','C','C',76} )
aAdd( aSX2, {'NQF',cPath,'NQF'+cEmpr,'Controle Diaristas','Control Empleado por Dia','Daily Workers Control',0,'C','','','S','','E','E',67} )
aAdd( aSX2, {'NQG',cPath,'NQG'+cEmpr,'Fase Processual','Fase Procesal','Procedure Phase',0,'C','','','N','NQG_FILIAL+NQG_COD','C','C',76} )
aAdd( aSX2, {'NQH',cPath,'NQH'+cEmpr,'Juiz','Juez','Judge',0,'C','','','N','NQH_FILIAL+NQH_COD','C','C',76} )
aAdd( aSX2, {'NQI',cPath,'NQI'+cEmpr,'Motivo Encerramento','Motivo Cierre','Closing Reason',0,'C','','','N','NQI_FILIAL+NQI_COD','C','C',76} )
aAdd( aSX2, {'NQJ',cPath,'NQJ'+cEmpr,'Itens do Cadastro de Pedido','Items del Archivo de Pedido','Order Register Items',0,'C','','','N','NQJ_FILIAL+NQJ_CPEDID+NQJ_COBJET','C','C',76} )
aAdd( aSX2, {'NQK',cPath,'NQK'+cEmpr,'Layout Relatório','Layout Informe','Report Layout',0,'C','','','N','NQK_FILIAL+NQK_CCONF+NQK_CCAMPO','C','C',76} )
aAdd( aSX2, {'NQL',cPath,'NQL'+cEmpr,'Especialista JurÍdico','Especialista Juridico','Legal Expert',0,'C','','','N','NQL_FILIAL+NQL_COD','C','C',76} )
aAdd( aSX2, {'NQM',cPath,'NQM'+cEmpr,'Preposto','Representante','Representative',0,'C','','','N','NQM_FILIAL+NQM_COD','C','C',76} )
aAdd( aSX2, {'NQN',cPath,'NQN'+cEmpr,'Resultado de Followup','Resultado de Followup','Follow-up Result',0,'C','','','N','NQN_FILIAL+NQN_COD','C','C',76} )
aAdd( aSX2, {'NQO',cPath,'NQO'+cEmpr,'Rito','Secuencia','Sequence',0,'C','','','N','NQO_FILIAL+NQO_COD','C','C',76} )
aAdd( aSX2, {'NQP',cPath,'NQP'+cEmpr,'Indices Precip.Pluviometrica','Indices Precip.Pluviometrica','Pluv. Precip. Indexes',0,'C','','','S','','E','E',67} )
aAdd( aSX2, {'NQQ',cPath,'NQQ'+cEmpr,'Decisão do Processo','Decision del Proceso','Process Decision',0,'C','','','N','NQQ_FILIAL+NQQ_COD','C','C',76} )
aAdd( aSX2, {'NQR',cPath,'NQR'+cEmpr,'Relatório de assunto Jurídico','Informe de asunto juridico','Legal Subj.Report',0,'C','','','N','NQR_FILIAL+NQR_COD','C','C',76} )
aAdd( aSX2, {'NQS',cPath,'NQS'+cEmpr,'Tipos de Follow Up','Tipos de Follow Up','Types of Follow-up',0,'C','','','N','NQS_FILIAL+NQS_COD','C','C',76} )
aAdd( aSX2, {'NQT',cPath,'NQT'+cEmpr,'TRANSF. ESTOQUE','TRANSFERENCIA DE STOCK','STOCK TRANSFER',0,'C','','','S','','E','E',67} )
aAdd( aSX2, {'NQU',cPath,'NQU'+cEmpr,'Tipo de Ação do Processo','Tipo de Accion del Proceso','Procedure Action Type',0,'C','','','N','NQU_FILIAL+NQU_COD','C','C',76} )
aAdd( aSX2, {'NQV',cPath,'NQV'+cEmpr,'CAMPOS EXPORTACAO PERSONALIZAD','CAMPOS EXPORTACION PERSONALIZA','CUSTOMIZED EXPORT FIELDS',0,'C','','','N','NQV_FILIAL+NQV_COD','C','C',76} )
aAdd( aSX2, {'NQW',cPath,'NQW'+cEmpr,'Tipo de Garantia','Tipo de Garantia','Type of Guarantee',0,'C','','','N','NQW_FILIAL+NQW_COD','C','C',76} )
aAdd( aSX2, {'NQX',cPath,'NQX'+cEmpr,'Just. Alteração Processo','Just. Modificacion Proces','Procedure Change Just.',0,'C','','','N','NQX_FILIAL+NQX_COD','C','C',76} )
aAdd( aSX2, {'NQY',cPath,'NQY'+cEmpr,'Config Relat Assunto Jurídico','Config Informe Asunto Jurid.','Legal Subject Report Config.',0,'C','','','N','NQY_FILIAL+NQY_COD','C','C',76} )
aAdd( aSX2, {'NQZ',cPath,'NQZ'+cEmpr,'Pendências do Credenciado','Pendencias del Autorizado','Pending Issues of Accredited P',0,'C','','','N','NQZ_FILIAL+NQZ_COD','C','C',76} )
aAdd( aSX2, {'NR0',cPath,'NR0'+cEmpr,'Publicação','Publicacion','Publication',0,'C','','','N','NR0_FILIAL+NR0_CODIMP+NR0_CODSEQ','C','C',76} )
aAdd( aSX2, {'NR1',cPath,'NR1'+cEmpr,'Idioma de Faturamento','Idioma de Facturacion','Language of Invoicing',0,'C','','','N','NR1_FILIAL+NR1_COD','C','C',77} )
aAdd( aSX2, {'NR2',cPath,'NR2'+cEmpr,'Desc. Cat. Prof. por Idioma','Desc. Cat. Prof. por Idioma','Disc. Prof. Cat. per Language',0,'C','','','N','NR2_FILIAL+NR2_COD+NR2_CATPAR+NR2_CIDIOM','C','C',77} )
aAdd( aSX2, {'NR3',cPath,'NR3'+cEmpr,'Desc Item tabelado por Idioma','Desc Item listado por idioma','Listed item descr.per language',0,'C','','','N','NR3_FILIAL+NR3_COD+NR3_CITABE+NR3_CIDIOM','C','C',77} )
aAdd( aSX2, {'NR4',cPath,'NR4'+cEmpr,'Desc. Tp Desp. por Idioma','Desc. Tp Gasto por Idioma','Exp. Tp. Desc. per Language',0,'C','','','N','NR4_FILIAL+NR4_COD+NR4_CTDESP+NR4_CIDIOM','C','C',77} )
aAdd( aSX2, {'NR5',cPath,'NR5'+cEmpr,'Desc. Tp Ativ por Idioma','Desc. Tp Activ por Idioma','Activ. Tp. Desc. per Language',0,'C','','','N','NR5_FILIAL+NR5_COD+NR5_CTATV+NR5_CIDIOM','C','C',77} )
aAdd( aSX2, {'NR6',cPath,'NR6'+cEmpr,'Ramal Por Profissional','Extension Por Profesional','Extension per Professional',0,'C','','','N','NR6_FILIAL+NR6_COD+NR6_RAMAL','C','C',77} )
aAdd( aSX2, {'NR7',cPath,'NR7'+cEmpr,'Conf. Servidores de E-mail','Conf. Servidores de E-mail','E-mail Server Conf.',0,'C','','','N','NR7_FILIAL+NR7_COD','C','C',77} )
aAdd( aSX2, {'NR8',cPath,'NR8'+cEmpr,'Conf. Usuário Envio de Email','Verfic. Usuario Envio E-mail','E-mail Sending User Conf.',0,'C','','','N','NR8_FILIAL+NR8_COD','C','C',77} )
aAdd( aSX2, {'NR9',cPath,'NR9'+cEmpr,'Cadastro de Tipo de Fatura','Archivo de Tipo de Factura','Registr of Invoice Type',0,'C','','','N','NR9_FILIAL+NR9_COD','C','C',77} )
aAdd( aSX2, {'NRA',cPath,'NRA'+cEmpr,'Tipo de Honorários','Tipo de honorarios','Type of Fee',0,'C','','','N','NRA_FILIAL+NRA_COD','C','C',77} )
aAdd( aSX2, {'NRB',cPath,'NRB'+cEmpr,'Área Jurídica','Area Juridica','Legal Segment',0,'C','','','N','NRB_FILIAL+NRB_COD','C','C',77} )
aAdd( aSX2, {'NRC',cPath,'NRC'+cEmpr,'Tipo de Atividade Time Sheet','Tipo de actividad Time Sheet','Time Sheet Type of Activity',0,'C','','','N','NRC_FILIAL+NRC_COD','C','C',77} )
aAdd( aSX2, {'NRD',cPath,'NRD'+cEmpr,'Serviços Tabelados','Servicios controlados','Fixed Services',0,'C','','','N','NRD_FILIAL+NRD_COD','C','C',77} )
aAdd( aSX2, {'NRE',cPath,'NRE'+cEmpr,'Tabela de Serviços','Tabla de Servicios','Service Table',0,'C','','','N','NRE_FILIAL+NRE_COD','C','C',77} )
aAdd( aSX2, {'NRF',cPath,'NRF'+cEmpr,'Tabela de Honorários','Tabla de honorarios','Fee Table',0,'C','','','N','NRF_FILIAL+NRF_COD','C','C',77} )
aAdd( aSX2, {'NRG',cPath,'NRG'+cEmpr,'Tipo de Carta de Cobrança','Tipo de Carta de Cobranza','Type of Collection Letter',0,'C','','','N','NRG_FILIAL+NRG_COD','C','C',77} )
aAdd( aSX2, {'NRH',cPath,'NRH'+cEmpr,'Tipos de despesa','Tipos de gastos','Expense Types',0,'C','','','N','NRH_FILIAL+NRH_COD','C','C',77} )
aAdd( aSX2, {'NRI',cPath,'NRI'+cEmpr,'Tipo de Originação','Tipo de Origen','Origin Type',0,'C','','','N','NRI_FILIAL+NRI_COD','C','C',77} )
aAdd( aSX2, {'NRJ',cPath,'NRJ'+cEmpr,'Tipos de Relatório Faturamento','Tipos de Informe Facturacion','Invoicing Report Types',0,'C','','','N','NRJ_FILIAL+NRJ_COD','C','C',77} )
aAdd( aSX2, {'NRK',cPath,'NRK'+cEmpr,'Tipo da tab. Serv tabelados','Tipo de tab Serv controlados','Fixed Service Table Type',0,'C','','','N','NRK_FILIAL+NRK_COD','C','C',77} )
aAdd( aSX2, {'NRL',cPath,'NRL'+cEmpr,'Subárea jurídica','Subarea juridica','Legal Subsegment',0,'C','','','N','NRL_FILIAL+NRL_COD+NRL_CAREA','C','C',77} )
aAdd( aSX2, {'NRM',cPath,'NRM'+cEmpr,'Histórico Tipo de despesa','Historial Tipo de Gasto','Tp.of Expense History',0,'C','','','N','NRM_FILIAL+NRM_CTIPO+NRM_AMINI','C','C',77} )
aAdd( aSX2, {'NRN',cPath,'NRN'+cEmpr,'Categoria dos participantes','Categoria de los participantes','Participant Categories',0,'C','','','N','NRN_FILIAL+NRN_COD','C','C',77} )
aAdd( aSX2, {'NRO',cPath,'NRO'+cEmpr,'Ato Processual','Acto Procesal','Lawsuit act',0,'C','','','N','NRO_FILIAL+NRO_COD','C','C',76} )
aAdd( aSX2, {'NRP',cPath,'NRP'+cEmpr,'Cargo P/ Escritório Jurídico','Cargo P/ Oficina Juridica','Posit.f/Legal Office',0,'C','','','N','NRP_FILIAL+NRP_COD','C','C',76} )
aAdd( aSX2, {'NRQ',cPath,'NRQ'+cEmpr,'Composição Título do Caso','Composicion Titulo del Caso','Title of Case Compos.',0,'C','','','N','NRQ_FILIAL+NRQ_CTIPAS+NRQ_CAREA+NRQ_CAMPO','C','C',76} )
aAdd( aSX2, {'NRR',cPath,'NRR'+cEmpr,'Responsáveis Modelo Follow-up','Responsables Modelo Follow-up','Follow-up Model Pers.Resp.',0,'C','','','N','NRR_FILIAL+NRR_CFOLWP+NRR_CPART','C','C',76} )
aAdd( aSX2, {'NRS',cPath,'NRS'+cEmpr,'Advg. Da Parte Contrária','Abog. De la Parte Contraria','Adverse Party Lawyer',0,'C','','','N','NRS_FILIAL+NRS_CADVPC','C','C',76} )
aAdd( aSX2, {'NRT',cPath,'NRT'+cEmpr,'Modelo Follow-up','Modelo Follow-up','Follow-up Model',0,'C','','','N','NRT_FILIAL+NRT_COD','C','C',76} )
aAdd( aSX2, {'NRU',cPath,'NRU'+cEmpr,'CONF. ENVIO DE E-MAIL','CONF. ENVIO DE E-MAIL','E-MAIL SEND CONF.',0,'C','','','N','NRU_FILIAL+NRU_COD','C','C',77} )
aAdd( aSX2, {'NRV',cPath,'NRV'+cEmpr,'Categoria E-billing','Categoria E-billing','E-billing Category',0,'C','','','N','NRV_FILIAL+NRV_CDOC+NRV_COD','C','C',77} )
aAdd( aSX2, {'NRW',cPath,'NRW'+cEmpr,'Documento padrão e-billing','Documento estandar e-billing','E-billing Default Document',0,'C','','','N','NRW_FILIAL+NRW_COD','C','C',77} )
aAdd( aSX2, {'NRX',cPath,'NRX'+cEmpr,'Empresas de E-billing','Empresas de E-billing','E-billing Companies',0,'C','','','N','NRX_FILIAL+NRX_COD','C','C',77} )
aAdd( aSX2, {'NRY',cPath,'NRY'+cEmpr,'Fase E-billing','Fase E-billing','E-billing Phase',0,'C','','','N','NRY_FILIAL+NRY_CDOC+NRY_COD','C','C',77} )
aAdd( aSX2, {'NRZ',cPath,'NRZ'+cEmpr,'Tarefa E-billing','Tarea E-billing','E-billing Task',0,'C','','','N','NRZ_FILIAL+NRZ_CDOC+NRZ_CFASE+NRZ_COD','C','C',77} )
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


aAdd( aSX3, {{'NQ0',.T.},{'01',.T.},{'NQ0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ0',.T.},{'02',.T.},{'NQ0_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NQ0',M->NQ0_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ0","NQ0_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ0',.T.},{'03',.T.},{'NQ0_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Nome da Tabela',.T.},{'Nombre de la Tabla',.T.},{'Table Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ0',.T.},{'04',.T.},{'NQ0_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Tabela',.T.},{'Descripcion de Tabla',.T.},{'Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ0',.T.},{'05',.T.},{'NQ0_APELID',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelido',.T.},{'Apodo',.T.},{'Nickname',.T.},{'Apelido da Tabela',.T.},{'Apodo de la Tabla',.T.},{'Table Nickname',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ0',.T.},{'06',.T.},{'NQ0_AGRUPA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Agrup Campos',.T.},{'Agrup Campos',.T.},{'Group Fields',.T.},{'Agrupa Campos?',.T.},{'¿Agrupa Campos?',.T.},{'Group Fields',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ1',.T.},{'01',.T.},{'NQ1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ1',.T.},{'02',.T.},{'NQ1_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Natureza',.T.},{'Codigo de la Modalidad',.T.},{'Class Code',.T.},{'',.T.},{"ExistChav('NQ1',M->NQ1_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ1","NQ1_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ1',.T.},{'03',.T.},{'NQ1_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Natureza',.T.},{'Descripcion Modalidad',.T.},{'Class Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ1',.T.},{'04',.T.},{'NQ1_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo Da Natureza',.T.},{'Tipo Modalidad',.T.},{'Class Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Natureza;2=Recurso;3=Incidente',.T.},{'1=Modalidad;2=Recurso;3=Incidente',.T.},{'1=Class; 2=Resource; 3=Incident',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ1',.T.},{'05',.T.},{'NQ1_ORIGEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'Natureza Processo Origem',.T.},{'Modalidad Proceso Origen',.T.},{'Source Process Class',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'01',.T.},{'NQ2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal de Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'02',.T.},{'NQ2_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NQ2',M->NQ2_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ2","NQ2_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'03',.T.},{'NQ2_CTABEL',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Tabela',.T.},{'Cod Tabla',.T.},{'Table Code',.T.},{'Código da Tabela',.T.},{'Codigo de Tabla',.T.},{'Table Code',.T.},{'',.T.},{"ExistCpo('NQ0',M->NQ2_CTABEL,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'04',.T.},{'NQ2_TABELA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela',.T.},{'Tabla',.T.},{'Table',.T.},{'Tabela do relacionamento',.T.},{'Tabla de Relacion',.T.},{'Relationship Table',.T.},{'@!',.T.},{"EXISTCPO( 'SX2',FwFldGet('NQ2_TABELA'),1).AND.JURVLDSX2(FwFldGet('NQ0_TABELA'), FwFldGet('NQ2_TABELA'))",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'05',.T.},{'NQ2_DTABEL',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Tabela Relacionament',.T.},{'Desc Tabla Relacion',.T.},{'Relationship Table Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'06',.T.},{'NQ2_APELID',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelido',.T.},{'Sobrenombre',.T.},{'Nickname',.T.},{'Apelido',.T.},{'Sobrenombre',.T.},{'Nickname',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ2',.T.},{'07',.T.},{'NQ2_FILTRO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ3',.T.},{'01',.T.},{'NQ3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ3',.T.},{'02',.T.},{'NQ3_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cód Ass Jur',.T.},{'Cod As Jur',.T.},{'Lg.Sub.Cod.',.T.},{'Código Assunto Juridico',.T.},{'Codigo Asunto Juridico',.T.},{'Legal Subj.Code',.T.},{'',.T.},{"ExistCpo('NSZ',M->NQ3_CAJURI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ3',.T.},{'03',.T.},{'NQ3_CUSER',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Usuário',.T.},{'Cod Usuario',.T.},{'User Cd',.T.},{'Código do Usuário',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'UsrExist(M->NQ3_CUSER)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ3',.T.},{'04',.T.},{'NQ3_SECAO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Núm Sessão',.T.},{'Num Sesion',.T.},{'Ses. Nmb',.T.},{'Número da Sessão',.T.},{'Numero de la Sesion',.T.},{'Session Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ3',.T.},{'05',.T.},{'NQ3_FILORI',.T.},{'C',.T.},{8,.F.},{0,.T.},{'Filial Orig.',.T.},{'Filial Orig.',.T.},{'Filial Orig.',.T. },{'Filial Origem',.T.},{'Filial Origem',.T.},{'Filial Origem',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{0,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.}} )
aAdd( aSX3, {{'NQ4',.T.},{'01',.T.},{'NQ4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ4',.T.},{'02',.T.},{'NQ4_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Objeto',.T.},{'Codigo del Objeto',.T.},{'Object Code',.T.},{'',.T.},{"ExistChav('NQ4',M->NQ4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ4","NQ4_COD")',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ4',.T.},{'03',.T.},{'NQ4_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Objeto',.T.},{'Descripcion del Objeto',.T.},{'Object Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ4',.T.},{'04',.T.},{'NQ4_ESFERA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Esfera',.T.},{'Esfera',.T.},{'Sphere',.T.},{'Esfera do Objeto',.T.},{'Esfera del Objeto',.T.},{'Object Sphere',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Estadual;2=Federal;3=Municipal',.T.},{'1=Estatal;2=Federal;3=Municipal',.T.},{'1=State; 2=Federal; 3=City',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ4',.T.},{'05',.T.},{'NQ4_CPROG',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Prognóst',.T.},{'Cod Pronost',.T.},{'Prog. Code',.T.},{'Código do Prognóstico',.T.},{'Codigo del Pronostico',.T.},{'Prognosis Code',.T.},{'',.T.},{"ExistCpo('NQ7',M->NQ4_CPROG,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ7',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ4',.T.},{'06',.T.},{'NQ4_DPROG',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Prognóst',.T.},{'Des Pronosti',.T.},{'Prog. Desc.',.T.},{'Descrição do Prognóstico',.T.},{'Descripcion del Pronost',.T.},{'Prognosis Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQ7' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQ7' + DUPLAS  + ')+NQ4->NQ4_CPROG,' + DUPLAS  + 'NQ7_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ7",1,xFilial("NQ7")+NQ4->NQ4_CPROG,"NQ7_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'01',.T.},{'NQ5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'02',.T.},{'NQ5_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da configuração',.T.},{'Codigo configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistChav('NQ5',M->NQ5_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQ5","NQ5_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'03',.T.},{'NQ5_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da configuração',.T.},{'Descripcion configuracion',.T.},{'Configuration Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'04',.T.},{'NQ5_USER',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód. Usuário',.T.},{'Cod. Usuario',.T.},{'User Code',.T.},{'Código do Usuário',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'05',.T.},{'NQ5_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo de Configuração',.T.},{'Tipo de Configuracion',.T.},{'Type of Configuration',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1-Pessoal;2-Publica',.T.},{'1-Personal;2-Publica',.T.},{'1-Private;2-Public',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ5',.T.},{'06',.T.},{'NQ5_CTPASJ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'Código do tipo de assunto',.T.},{'Codigo del tipo de asunto',.T.},{'Subject Type Code',.T.},{'',.T.},{"Vazio .Or. ExistCpo('NYB',M->NQ5_CTPASJ,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ6',.T.},{'01',.T.},{'NQ6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ6',.T.},{'02',.T.},{'NQ6_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da comarca',.T.},{'Codigo de la comarca',.T.},{'Judicial District Code',.T.},{'',.T.},{"ExistChav('NQ6',M->NQ6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ6","NQ6_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ6',.T.},{'03',.T.},{'NQ6_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da comarca',.T.},{'Descripcion de la comarca',.T.},{'Judicial District Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ6',.T.},{'04',.T.},{'NQ6_UF',.T.},{'C',.T.},{2,.T.},{0,.T.},{'UF',.T.},{'Est/Prov/Reg',.T.},{'State',.T.},{'UF da comarca',.T.},{'Es/Pv/Rg de la Comarca',.T.},{'Judicial District State',.T.},{'@!',.T.},{'ExistCpo("SX5","12"+M->NQ6_UF)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'12',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ7',.T.},{'01',.T.},{'NQ7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ7',.T.},{'02',.T.},{'NQ7_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Prognóstico',.T.},{'Codigo del Pronostico',.T.},{'Prognosis Code',.T.},{'',.T.},{"ExistChav('NQ7',M->NQ7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQ7","NQ7_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ7',.T.},{'03',.T.},{'NQ7_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Prognóstico',.T.},{'Descripcion del Prognost',.T.},{'Prognosis Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ7',.T.},{'04',.T.},{'NQ7_PORCEN',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Porcentagem',.T.},{'Porcentaje',.T.},{'Percentage',.T.},{'Porcentagem Prognóstico',.T.},{'Porcentaje Pronostico',.T.},{'Prognosis Percentage',.T.},{'@E 9,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ7',.T.},{'05',.T.},{'NQ7_IR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Incide IR',.T.},{'Incide IR',.T.},{'Levies IR',.T.},{'Incide IR',.T.},{'Incide IR',.T.},{'Levies IR',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'01',.T.},{'NQ8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'02',.T.},{'NQ8_CCONFG',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Config',.T.},{'Cod Config',.T.},{'Conf Code',.T.},{'Código da Configuração',.T.},{'Codigo de Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'03',.T.},{'NQ8_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'04',.T.},{'NQ8_TITCAM',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Título Campo',.T.},{'Titulo campo',.T.},{'Field Title',.T.},{'Título do campo',.T.},{'Titulo del campo',.T.},{'Field Title',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'05',.T.},{'NQ8_TAB1NV',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela 1.Nív',.T.},{'Tabela 1.Niv',.T.},{'1st L Table',.T.},{'Tabela de 1. nível',.T.},{'Tabla de 1. nivel',.T.},{'1st Level Table',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'06',.T.},{'NQ8_APE1NV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelid 1.Nív',.T.},{'Sobre 1 Niv',.T.},{'1 Lev Nickn',.T.},{'Apelido Tabela 1. Nível',.T.},{'Sobren Tabla 1 Nivel',.T.},{'1st Level Table Nickname',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'07',.T.},{'NQ8_TAB2NV',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Tabela 2.Nív',.T.},{'Tabla 2.Niv',.T.},{'2nd L Table',.T.},{'Tabela de 2.Nível',.T.},{'Tabla de 2.Nivel',.T.},{'2nd Level Table',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'08',.T.},{'NQ8_APE2NV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Apelid 2.Nív',.T.},{'Sobre 2 Niv',.T.},{'2 Lev Nickn',.T.},{'Apelido Tabela 2.Nível',.T.},{'Sobren Tabla 2 Nivel',.T.},{'2nd Level Table Nickname',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'09',.T.},{'NQ8_CAMPOT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo Tela',.T.},{'Cpo Pantalla',.T.},{'Screen Field',.T.},{'Campo Tela',.T.},{'Campo Pantalla',.T.},{'Screen Field',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'10',.T.},{'NQ8_ORDEM',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'Ordem',.T.},{'Orden',.T.},{'Order',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ8',.T.},{'11',.T.},{'NQ8_FILTRO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'Filtro',.T.},{'Filtro',.T.},{'Filter',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'01',.T.},{'NQ9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'02',.T.},{'NQ9_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Campo Relatório',.T.},{'Codigo del Campo Informe',.T.},{'Report Field Code',.T.},{'',.T.},{"ExistChav('NQ9',M->NQ9_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQ9","NQ9_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'03',.T.},{'NQ9_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Campo',.T.},{'Desc Campo',.T.},{'Field Desc.',.T.},{'Descrição do Campo',.T.},{'Descripcion del Campo',.T.},{'Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'04',.T.},{'NQ9_PARAM',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Núm Parâm',.T.},{'Num. Param.',.T.},{'Param Nr',.T.},{'Número de Parâmetro',.T.},{'Numero de Parametro',.T.},{'Parameter Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'05',.T.},{'NQ9_CODRPT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Relat',.T.},{'Cod Informe',.T.},{'Report Code',.T.},{'Código do Relatório',.T.},{'Codigo del Informe',.T.},{'Report Code',.T.},{'',.T.},{"ExistCpo('NQR',M->NQ9_CODRPT,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQ9',.T.},{'06',.T.},{'NQ9_DESRPT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc RPT',.T.},{'Desc RPT',.T.},{'RPT Desc.',.T.},{'Descrição Relatório',.T.},{'Descripcion Informe',.T.},{'Report Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQR' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQR' + DUPLAS  + ')+NQ9->NQ9_CODRPT,' + DUPLAS  + 'NQR_NOMRPT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQR",1,xFilial("NQR")+NQ9->NQ9_CODRPT,"NQR_NOMRPT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'01',.T.},{'NQA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'02',.T.},{'NQA_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Tipo Envolvimento',.T.},{'Cod Tipo Involucramiento',.T.},{'Involvement Type Code',.T.},{'',.T.},{"ExistChav('NQA',M->NQA_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQA","NQA_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'03',.T.},{'NQA_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Tipo Envolvimento',.T.},{'Desc Tipo Involucracion',.T.},{'Involvement Type Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'04',.T.},{'NQA_AVALIA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Avaliar',.T.},{'Evaluar',.T.},{'Evaluate',.T.},{'Avaliar Tipo Envolvimento',.T.},{'Evaluar Tipo Relacion',.T.},{'Evaluate Relationship Tp.',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'05',.T.},{'NQA_POLOAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Pólo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'Pólo Ativo',.T.},{'Polo Activo',.T.},{'Plaintiff',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'06',.T.},{'NQA_POLOPA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Pólo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'Pólo Passivo',.T.},{'Polo Pasivo',.T.},{'Defendant',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'07',.T.},{'NQA_TERCIN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Terc Interes',.T.},{'Terc Interes',.T.},{'Interested P',.T.},{'Terceiro Interessado',.T.},{'Tercero Interesado',.T.},{'Interested Party',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'08',.T.},{'NQA_SOCIED',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sociedade En',.T.},{'Sociedad Inv',.T.},{'Society Inv.',.T.},{'Sociedade Envolvida',.T.},{'Sociedad Involucrada',.T.},{'Society Involved',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'09',.T.},{'NQA_PARTIC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Participação',.T.},{'Participacio',.T.},{'Shareholding',.T.},{'Participação Societária',.T.},{'Participacion Societaria',.T.},{'Shareholding',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQA',.T.},{'10',.T.},{'NQA_ADMINI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Administr',.T.},{'Administr',.T.},{'Administr',.T.},{'Administração',.T.},{'Administracion',.T.},{'Administration',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQB',.T.},{'01',.T.},{'NQB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQB',.T.},{'02',.T.},{'NQB_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Especialidade',.T.},{'Codigo de la Especialidad',.T.},{'Specialty Code',.T.},{'',.T.},{"ExistChav('NQB',M->NQB_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQB","NQB_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQB',.T.},{'03',.T.},{'NQB_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Especialidade',.T.},{'Descripcion Especialidad',.T.},{'Specialty Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'01',.T.},{'NQC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'02',.T.},{'NQC_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Localização 2o. Nível',.T.},{'Cod. Localizacion 2 Nivel',.T.},{'2nd Level Localization Cd',.T.},{'',.T.},{"ExistChav('NQC',M->NQC_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQC","NQC_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'03',.T.},{'NQC_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Localização 2o Nível',.T.},{'Desc Localizacion 2 Nivel',.T.},{'2nd Level Localization De',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'04',.T.},{'NQC_CCOMAR',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Comarca',.T.},{'Cod Dist.Jud',.T.},{'Jud.Code',.T.},{'Código da comarca',.T.},{'Codigo del distrito judic',.T.},{'Judicial District Code',.T.},{'',.T.},{"ExistCpo('NQ6',M->NQC_CCOMAR,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ6',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'05',.T.},{'NQC_INSTAN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Instância',.T.},{'Instancia',.T.},{'Instance',.T.},{'Instância',.T.},{'Instancia',.T.},{'Instance',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=1ª Instância;2=2ª Instância;3=Tribunal Superior',.T.},{'1=1ª Instancia;2=2ª Instancia;3=Tribunal Superior',.T.},{'1=1st Instance; 2=2nd Instance; 3=Superior Court',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQC',.T.},{'06',.T.},{'NQC_ENDERE',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Endereço',.T.},{'Direccion',.T.},{'Address',.T.},{'End. Localização 2o Nível',.T.},{'Dir. Localizac. 2 Nivel',.T.},{'2nd Level Localization Ad',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'01',.T.},{'NQD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'02',.T.},{'NQD_CODPRO',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Produto',.T.},{'Producto',.T.},{'Product',.T.},{'Produto',.T.},{'Producto',.T.},{'Product',.T.},{'@!',.T.},{'IIf(Empty(M->NQD_CODPRO),.t.,ExistCpo("SB1"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SB1',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'030',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'03',.T.},{'NQD_QTDPRO',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Amount',.T.},{'Quantidade Produto',.T.},{'Cantidad Producto',.T.},{'Product Amount',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'04',.T.},{'NQD_CUSTO',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Custo Total',.T.},{'Costo Total',.T.},{'Total Cost',.T.},{'Custo Total',.T.},{'Costo Total',.T.},{'Total Cost',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'05',.T.},{'NQD_LOCAL',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Armazem',.T.},{'Almacen',.T.},{'Warehouse',.T.},{'Armazem',.T.},{'Almacen',.T.},{'Warehouse',.T.},{'@!',.T.},{'IIf(Empty(M->NQD_LOCAL),.t.,ExistCpo("NNR"))',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNR',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'024',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'06',.T.},{'NQD_CONT',.T.},{'N',.T.},{11,.T.},{0,.T.},{'Contador',.T.},{'Contador',.T.},{'Counter',.T.},{'Contador (KM / HR)',.T.},{'Contador (KM / HR)',.T.},{'Counter (KM / HA)',.T.},{'@E 999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'07',.T.},{'NQD_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Lanc.',.T.},{'Tipo asiento',.T.},{'Entry Type',.T.},{'Tipo do Lancamento',.T.},{'Tipo de asiento',.T.},{'Entry Type',.T.},{'@!',.T.},{'Pertence("IAMF")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'I=Inicial;A=Abastecimento;M=Manutencao;P=Pagamento;F=Final',.T.},{'I=Inicial;A=Abastecimiento;M=Mantenimiento;P=Pago;F=Final',.T.},{'I=Initial;A=Supply;M=Maintenance;P=Payment;F=Final',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'08',.T.},{'NQD_DOC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'Numero do Documento',.T.},{'Numero del Documento',.T.},{'Document Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'09',.T.},{'NQD_GEREST',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Gerou Est.',.T.},{'Genero Est.',.T.},{'Gen. Stock',.T.},{'Marcacao de Geracao Est.',.T.},{'Marcacion de Generac Est.',.T.},{'Annotation of Stock Gen.',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(198) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'10',.T.},{'NQD_CONTA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'C. Contabil',.T.},{'C. Contable',.T.},{'L. Account',.T.},{'Conta Contabil',.T.},{'Cuenta Contable',.T.},{'Ledger Account',.T.},{'@!',.T.},{"Vazio() .Or. ExistCpo('CT1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CT1',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'003',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'11',.T.},{'NQD_CC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'C. Custo',.T.},{'C. Costo',.T.},{'Cost C.',.T.},{'Centro de Custo',.T.},{'Centro de Costo',.T.},{'Cost Center',.T.},{'@!',.T.},{"Vazio() .Or. ExistCpo('CTT')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTT',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'004',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'12',.T.},{'NQD_CODEQU',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Equip.',.T.},{'Cod. Equip.',.T.},{'Equip. Code',.T.},{'Codigo do Equipamento',.T.},{'Codigo del Equipamiento',.T.},{'Equipment Code',.T.},{'@!',.T.},{'ExistCpo("NNB")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNB',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'13',.T.},{'NQD_CLVL',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Classe Valor',.T.},{'Clase Valor',.T.},{'Value Class',.T.},{'Classe de Valor',.T.},{'Clase de Valor',.T.},{'Value Class',.T.},{'@!',.T.},{"Vazio() .Or. ExistCpo('CTH')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTH',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'006',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'14',.T.},{'NQD_ITEMCT',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Item Contab.',.T.},{'Item Contab.',.T.},{'Acc. Item',.T.},{'Item Contabil',.T.},{'Item Contable',.T.},{'Accounting Item',.T.},{'@!',.T.},{"Vazio() .Or. ExistCpo('CTD')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CTD',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'005',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'15',.T.},{'NQD_DESEQU',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Des. Equip.',.T.},{'Des. Equip.',.T.},{'Equip. Desc.',.T.},{'Descricao do Equipamento',.T.},{'Descripcion del Equipo',.T.},{'Equipment description',.T.},{'@S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'16',.T.},{'NQD_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'17',.T.},{'NQD_HORA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora',.T.},{'Hora',.T.},{'Time',.T.},{'Hora',.T.},{'Hora',.T.},{'Time',.T.},{'99:99',.T.},{"left(M->NQD_HORA,2)>='00' .And. left(M->NQD_HORA,2)<='24' .And. right(M->NQD_HORA,2)>='00' .And. right(M->NQD_HORA,2)<='59'",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'18',.T.},{'NQD_SAFRA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Safra',.T.},{'Cosecha',.T.},{'Crop',.T.},{'Safra',.T.},{'Cosecha',.T.},{'Crop',.T.},{'@!',.T.},{"ExistCpo('NN1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN1',.T.},{1,.T.},{Chr(198) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'19',.T.},{'NQD_FAZ',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Fazenda',.T.},{'Hacienda',.T.},{'Farm',.T.},{'Fazenda',.T.},{'Hacienda',.T.},{'Farm',.T.},{'@!',.T.},{"ExistCpo('NN2',M->NQD_FAZ,2)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN2',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'20',.T.},{'NQD_CODSRV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Servico',.T.},{'Cod. Serv.',.T.},{'Service Code',.T.},{'Codigo do Servico',.T.},{'Codigo del Servicio',.T.},{'Service Code',.T.},{'@!',.T.},{"ExistCpo('NN9')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN9',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQD',.T.},{'21',.T.},{'NQD_DESSRV',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Des. Servico',.T.},{'Des. Servic.',.T.},{'Service Desc',.T.},{'Descricao do Servico',.T.},{'Descripcion del Servicio',.T.},{'Service Description',.T.},{'@!S20',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQE',.T.},{'01',.T.},{'NQE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQE',.T.},{'02',.T.},{'NQE_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Localização 3o. Nível',.T.},{'Cod Localizacion 3 Nivel',.T.},{'3rd Level Localization Cd',.T.},{'',.T.},{'ExistChav("NQE",M->NQE_COD,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQE","NQE_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQE',.T.},{'03',.T.},{'NQE_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Localização 3o Nível',.T.},{'Desc Localizac. 3 Nivel',.T.},{'3rd Level Localization De',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQE',.T.},{'04',.T.},{'NQE_CLOC2N',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód 2o Nível',.T.},{'Cod 2o Nivel',.T.},{'2nd Level Cd',.T.},{'Cód Localização 2o. Nível',.T.},{'Cod Localizac 2o. Nivel',.T.},{'2nd Level Localization Cd',.T.},{'',.T.},{"ExistCpo('NQC',M->NQE_CLOC2N,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQC',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'01',.T.},{'NQF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'02',.T.},{'NQF_USER',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuario',.T.},{'Usuario',.T.},{'User',.T.},{'Usuario',.T.},{'Usuario',.T.},{'User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'SUBSTR(CUSUARIO,7,15)',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'03',.T.},{'NQF_DATACR',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Acerto',.T.},{'Fecha Ajuste',.T.},{'Adj. date',.T.},{'Data do Acerto',.T.},{'Fecha de ajuste',.T.},{'Adjustment date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'04',.T.},{'NQF_APROVA',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Aprovador',.T.},{'Aprobador',.T.},{'Approver',.T.},{'Nome do Aprovador',.T.},{'Nombre del aprobador',.T.},{'Approver Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'05',.T.},{'NQF_CODMDO',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Func.',.T.},{'Cod. Empl.',.T.},{'Empl. Code',.T.},{'Codigo do Funcionario',.T.},{'Codigo del Empleado',.T.},{'Employee Code',.T.},{'@!',.T.},{"ExistCpo('NNA')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNA',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'06',.T.},{'NQF_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data do Servico',.T.},{'Fecha del servicio',.T.},{'Service date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DDATABASE',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'07',.T.},{'NQF_SAFRA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Safra',.T.},{'Cosecha',.T.},{'Crop',.T.},{'Safra',.T.},{'Cosecha',.T.},{'Crop',.T.},{'@!',.T.},{"ExistCpo('NN1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN1',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'08',.T.},{'NQF_FAZ',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod. Fazenda',.T.},{'Cod Hacienda',.T.},{'Treas.Dept.c',.T.},{'Codigo da Fazenda',.T.},{'Codigo de la Hacienda',.T.},{'Treasury Department Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN2',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'09',.T.},{'NQF_CODSRV',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod. Servico',.T.},{'Cod Servicio',.T.},{'Serveic Code',.T.},{'Codigo do Servico',.T.},{'Codigo del Servicio',.T.},{'Service Code',.T.},{'@!',.T.},{"ExistCpo('NN9')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NN9',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'10',.T.},{'NQF_VALOR',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Valor',.T.},{'Valor',.T.},{'Value',.T.},{'Valor da Diaria',.T.},{'Valor Tar. Diaria',.T.},{'Daily Rate Value',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(223) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'11',.T.},{'NQF_DOC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'Numero do Documento',.T.},{'Numero del Documento',.T.},{'Document Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQF',.T.},{'12',.T.},{'NQF_GERFIN',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ger. Fin.',.T.},{'Gen. Fin.',.T.},{'Gen. Fin',.T.},{'Gerado Financeiro',.T.},{'Financiero generado',.T.},{'Generated in Financial',.T.},{'@!',.T.},{"Pertence('NS')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'N=Nao;S=Sim',.T.},{'N=No;S=Si',.T.},{'N=No;S=Yes',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQG',.T.},{'01',.T.},{'NQG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQG',.T.},{'02',.T.},{'NQG_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da Fase',.T.},{'Codigo de Fase',.T.},{'Phase Code',.T.},{'',.T.},{"ExistChav('NQG',M->NQG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQG","NQG_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQG',.T.},{'03',.T.},{'NQG_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da Fase',.T.},{'Descripcion de Fase',.T.},{'Phase Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQG',.T.},{'04',.T.},{'NQG_PRIORI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Prioridade',.T.},{'Prioridad',.T.},{'Priority',.T.},{'Prioridade da Fase',.T.},{'Prioridad de la Fase',.T.},{'Phase Priority',.T.},{'9',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQH',.T.},{'01',.T.},{'NQH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQH',.T.},{'02',.T.},{'NQH_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Juiz',.T.},{'Codigo del Juez',.T.},{'Judge Code',.T.},{'',.T.},{"ExistChav('NQH',M->NQH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQH","NQH_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQH',.T.},{'03',.T.},{'NQH_NOME',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome do Juiz',.T.},{'Nombre del Juez',.T.},{'Judge Name',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQH',.T.},{'04',.T.},{'NQH_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Juiz',.T.},{'Tipo Juez',.T.},{'Judge',.T.},{'Tipo de Juiz',.T.},{'Tipo de Juez',.T.},{'Judge Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Juiz de 1a.Instancia;2=Desembargador;3=Ministro',.T.},{'1=Juez de 1a.Instancia;2=Juez de 2a. Instancia;3=Ministro',.T.},{'1=Trial Judge; 2=Appellate Judge; 3=Minister',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQI',.T.},{'01',.T.},{'NQI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQI',.T.},{'02',.T.},{'NQI_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Motivo',.T.},{'Codigo del Motivo',.T.},{'Reason Code',.T.},{'',.T.},{"ExistChav('NQI',M->NQI_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQI","NQI_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQI',.T.},{'03',.T.},{'NQI_DESC',.T.},{'C',.T.},{80,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Motivo',.T.},{'Descripcion del Motivo',.T.},{'Reason Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQI',.T.},{'04',.T.},{'NQI_SUGEST',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sugest Canc',.T.},{'Sug. Anul.',.T.},{'Canc. Sug.',.T.},{'Sugestão Cancelado',.T.},{'Sugerencia Anulada',.T.},{'Cancelled Suggestion',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQJ',.T.},{'01',.T.},{'NQJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQJ',.T.},{'02',.T.},{'NQJ_CPEDID',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Pedido',.T.},{'Cod Pedido',.T.},{'Order Code',.T.},{'Código do Pedido Verba',.T.},{'Codigo de Pedido Concep',.T.},{'Fund Order Code',.T.},{'',.T.},{"ExistCpo('NSP',M->NQJ_CPEDID,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQJ',.T.},{'03',.T.},{'NQJ_COBJET',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Objeto',.T.},{'Cod Objeto',.T.},{'Object Code',.T.},{'Código do Objeto',.T.},{'Codigo de Objeto',.T.},{'Object Code',.T.},{'',.T.},{"ExistCpo('NQ4',M->NQJ_COBJET,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ4',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQJ',.T.},{'04',.T.},{'NQJ_DOBJET',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Objeto',.T.},{'Desc Objeto',.T.},{'Object Desc.',.T.},{'Descricao do Objeto',.T.},{'Descripcion del Objeto',.T.},{'Object Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQ4' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQ4' + DUPLAS  + ')+NQJ->NQJ_COBJET,' + DUPLAS  + 'NQ4_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ4",1,xFilial("NQ4")+NQJ->NQJ_COBJET,"NQ4_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'01',.T.},{'NQK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'02',.T.},{'NQK_CCONF',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Conf',.T.},{'Cod Conf',.T.},{'Conf Code',.T.},{'Código Configuração',.T.},{'Codigo de Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistCpo('NQY',M->NQK_CCONF,1) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQY',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'03',.T.},{'NQK_DCONF',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Conf',.T.},{'Desc Conf',.T.},{'Config Desc',.T.},{'Descrição da Configuração',.T.},{'Descripcion de la configu',.T.},{'Configuration Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQY',1,xFilial('NQY')+NQK->NQK_CCONF,'NQY_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQY",1,xFilial("NQY")+NQK->NQK_CCONF,"NQY_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'04',.T.},{'NQK_CCAMPO',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Campo',.T.},{'Cod Campo',.T.},{'Field Code',.T.},{'Código do Campo',.T.},{'Codigo del campo',.T.},{'Field Code',.T.},{'',.T.},{"ExistCpo('NQ9',M->NQK_CCAMPO,1) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQ9',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'05',.T.},{'NQK_DCAMPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Campo',.T.},{'Desc Campo',.T.},{'Field Desc',.T.},{'Descrição do Campo',.T.},{'Descripcion del campo',.T.},{'Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQ9',1,xFilial('NQ9')+NQK->NQK_CCAMPO,'NQ9_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQ9",1,xFilial("NQ9")+NQK->NQK_CCAMPO,"NQ9_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'06',.T.},{'NQK_IMPRIM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Imprimir ?',.T.},{'¿Imprimir?',.T.},{'Print',.T.},{'Imprimir Campo Relatório',.T.},{'Imprimir campo informe',.T.},{'Print Field Report',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'1',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQK',.T.},{'07',.T.},{'NQK_DISPLY',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Display',.T.},{'Display',.T.},{'Display',.T.},{'Display do Campo',.T.},{'Display del Campo',.T.},{'Field display',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NQK_IMPRIM') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQL',.T.},{'01',.T.},{'NQL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQL',.T.},{'02',.T.},{'NQL_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Especialista Jurid',.T.},{'Codigo Especialista Juri',.T.},{'Jud. Specialist Code',.T.},{'',.T.},{"ExistChav('NQL',M->NQL_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQL","NQL_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQL',.T.},{'03',.T.},{'NQL_NOME',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Desc Especialista Jurid',.T.},{'Desc Especialista Jurid',.T.},{'Jud. Specialist Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQL',.T.},{'04',.T.},{'NQL_CESPEC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Espec',.T.},{'Cod Espec',.T.},{'Spec. Code',.T.},{'Código Especialidade',.T.},{'Codigo Especialidad',.T.},{'Specialty Code',.T.},{'',.T.},{"(ExistCpo('NQB',M->NQL_CESPEC,1).AND.JurVldRest('NQB',M->NQL_CESPEC)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQB',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQL',.T.},{'05',.T.},{'NQL_DESPEC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Espec',.T.},{'Desc Espec',.T.},{'Spec. Desc.',.T.},{'Descrição Especialidade',.T.},{'Descripcion Especialid',.T.},{'Specialty Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NQB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NQB' + DUPLAS  + ')+NQL->NQL_CESPEC,' + DUPLAS  + 'NQB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQB",1,xFilial("NQB")+NQL->NQL_CESPEC,"NQB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQM',.T.},{'01',.T.},{'NQM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQM',.T.},{'02',.T.},{'NQM_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Preposto',.T.},{'Codigo Prepuesto',.T.},{'Representative',.T.},{'',.T.},{"ExistChav('NQM',M->NQM_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQM","NQM_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQM',.T.},{'03',.T.},{'NQM_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Preposto',.T.},{'Descripcion Apoderado',.T.},{'Agent Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQM',.T.},{'04',.T.},{'NQM_TELEFO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Telefone',.T.},{'Telefono',.T.},{'Phone No.',.T.},{'Telefone do Preposto',.T.},{'Telefono del Apoderado',.T.},{'Agent Phone Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQM',.T.},{'05',.T.},{'NQM_EMAIL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail',.T.},{'E-mail do Preposto',.T.},{'E-mail del Apoderado',.T.},{'Agent E-mail',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQN',.T.},{'01',.T.},{'NQN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQN',.T.},{'02',.T.},{'NQN_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Resultado Follow-up',.T.},{'Cod Resultado Follow-up',.T.},{'Follow-up Result Code',.T.},{'',.T.},{"ExistChav('NQN',M->NQN_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQN","NQN_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQN',.T.},{'03',.T.},{'NQN_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Resultado Follow-up',.T.},{'Desc Resultado Follow-up',.T.},{'Follow-up Result Desc',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQN',.T.},{'04',.T.},{'NQN_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do Resultado',.T.},{'Tipo de Resultado',.T.},{'Result Type',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Pendente;2=Concluído;3=Cancelado',.T.},{'1=Pendiente;2=Finalizado;3=Anulado',.T.},{'1=Pending;2=Concluded;3=Canceled',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQO',.T.},{'01',.T.},{'NQO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQO',.T.},{'02',.T.},{'NQO_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Rito',.T.},{'Codigo del Rito',.T.},{'Procedure Code',.T.},{'',.T.},{"ExistChav('NQO',M->NQO_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQO","NQO_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQO',.T.},{'03',.T.},{'NQO_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Rito',.T.},{'Descripcion del Rito',.T.},{'Procedure Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'01',.T.},{'NQP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'02',.T.},{'NQP_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data',.T.},{'Fecha',.T.},{'Date',.T.},{'Data de Contagem',.T.},{'Fecha de conteo',.T.},{'Count date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DDATABASE',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'03',.T.},{'NQP_CODPLU',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Pluviometro',.T.},{'Pluviometro',.T.},{'Pluviometer',.T.},{'Codigo do Pluviometro',.T.},{'Cod del Pluviometro',.T.},{'Pluviometer Code',.T.},{'@!',.T.},{"ExistCpo('NNP')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNP',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'04',.T.},{'NQP_SEQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sequencia',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequencia de Leitura',.T.},{'Secuencia de Lectura',.T.},{'Reading sequence',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'05',.T.},{'NQP_INDICE',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Indice',.T.},{'Indice',.T.},{'Index',.T.},{'Indice Pluviometrico',.T.},{'Indice Pluviometrico',.T.},{'Pluv. Index',.T.},{'@E 999,999,999.99',.T.},{'Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQP',.T.},{'06',.T.},{'NQP_OBS',.T.},{'C',.T.},{60,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Notes',.T.},{'Observacao da Leitura',.T.},{'Observacion de la lectura',.T.},{'Reading Notes',.T.},{'@!',.T.},{'texto()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQQ',.T.},{'01',.T.},{'NQQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQQ',.T.},{'02',.T.},{'NQQ_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Decisão',.T.},{'Cod Decision',.T.},{'Decision Code',.T.},{'',.T.},{"ExistChav('NQQ',M->NQQ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQQ","NQQ_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQQ',.T.},{'03',.T.},{'NQQ_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da decisão',.T.},{'Descripcion de la decisio',.T.},{'Decision Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQR',.T.},{'01',.T.},{'NQR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQR',.T.},{'02',.T.},{'NQR_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Relatório',.T.},{'Codigo del Informe',.T.},{'Report Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQR","NQR_COD")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQR',.T.},{'03',.T.},{'NQR_NOMRPT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Nome Relat',.T.},{'Nombre Infor',.T.},{'Report Name',.T.},{'Nome do Relatório',.T.},{'Nombre del Informe',.T.},{'Report Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQR',.T.},{'04',.T.},{'NQR_EXTENS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Extensão',.T.},{'Extension',.T.},{'Extension',.T.},{'Extensão do arquivo',.T.},{'Extension del archivo',.T.},{'File Extension',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=RPT;2=DOT',.T.},{'1=RPT;2=DOT',.T.},{'1=RPT;2=DOT',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'01',.T.},{'NQS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System  Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'02',.T.},{'NQS_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo Tipo Follow-up',.T.},{'Codigo Tipo Follow-up',.T.},{'Type Follow-up Code',.T.},{'',.T.},{"ExistChav('NQS',M->NQS_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQS","NQS_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'03',.T.},{'NQS_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Tipo Follow-up',.T.},{'Descripcion Tipo Follow-u',.T.},{'Type Follow-up Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'04',.T.},{'NQS_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{'Pertence("12345")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1= Acompanhamento;2=Audiencia;3=Julgamento;4=Prazo;5=Outros',.T.},{'1= Seguimiento;2=Audiencia;3=Juzgamiento;4=Plazo;5=Otros',.T.},{'1= Follow-up;2=Audience;3=Judgement;4=Term;5=Others',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'05',.T.},{'NQS_HORAM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Hora Marcada',.T.},{'Hora Marcada',.T.},{'Sched.Hour',.T.},{'Hora Marcada',.T.},{'Hora Marcada',.T.},{'Scheduled Hour',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'06',.T.},{'NQS_DURACA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Duracao',.T.},{'Duracion',.T.},{'Duration',.T.},{'Duracao Tipo de Follow-up',.T.},{'Duracion Tipo de Follow-u',.T.},{'Type Follow-up Duration',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'07',.T.},{'NQS_DESCR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Desc Abrev',.T.},{'Desc Abrev',.T.},{'Summ.Desc.',.T.},{'Descricao Abreviada',.T.},{'Descripcion Abreviada',.T.},{'Summarized Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'08',.T.},{'NQS_AVALIA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Aval Obrig?',.T.},{'¿Eval Oblig?',.T.},{'Mand.Eval.',.T.},{'Avaliacao Obrigatoria?',.T.},{'¿Evaluacion Obligatoria?',.T.},{'Mandatory Evaluation',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'09',.T.},{'NQS_SUGERE',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sugere And?',.T.},{'¿Sugere Marc',.T.},{'Sugg.Prog.',.T.},{'Sugere Andamento',.T.},{'Sugere Marcha',.T.},{'Suggests Progress',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'10',.T.},{'NQS_DESCRI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Andam',.T.},{'Desc Marcha',.T.},{'Prog.Desc.',.T.},{'Descricao Andamento',.T.},{'Descripcion Marcha',.T.},{'Progress Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NQS_SUGERE=='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'11',.T.},{'NQS_CSUGES',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Ato',.T.},{'Cod Acto',.T.},{'Act Cd',.T.},{'Cód Sugestão Ato',.T.},{'Cod Sugerencia Acto',.T.},{'Act Suggestion Code',.T.},{'',.T.},{"(ExistCpo('NRO',M->NQS_CSUGES,1).AND.JurVldRest('NRO',M->NQS_CSUGES)).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'12',.T.},{'NQS_DSUGES',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Ato',.T.},{'Desc Acto',.T.},{'Act Desc.',.T.},{'Descrição Sugestão Ato',.T.},{'Descripcion Suger. Acto',.T.},{'Act Suggestion Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRO' + DUPLAS  + ')+M->NQS_CSUGES,' + DUPLAS  + 'NRO_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRO",1,xFilial("NRO")+NQS->NQS_CSUGES,"NRO_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'13',.T.},{'NQS_SUGDES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sugere Desc?',.T.},{'Sugiere Desc',.T.},{'Sug. Desc.?',.T.},{'Sugere Descrição Padrão?',.T.},{'Sugiere Descrip Estandar',.T.},{'Suggest Stand. Descr.?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'14',.T.},{'NQS_DESPAD',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Desc Padrao',.T.},{'Desc Estanda',.T.},{'Std.Desc.',.T.},{'Descricao Padrao Tipo Fw',.T.},{'Descr.Estandar Tipo Fw',.T.},{'Tp.FW Std.Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NQS_SUGDES=='1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQS',.T.},{'15',.T.},{'NQS_ANTECE',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Antecedencia',.T.},{'Antelacion',.T.},{'Advance',.T.},{'Antecedencia',.T.},{'Antelacion',.T.},{'Advance',.T.},{'@E 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'01',.T.},{'NQT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'02',.T.},{'NQT_ARMDES',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Arm. Dest.',.T.},{'Alm. Dest.',.T.},{'Trgt Wareh.',.T.},{'Armazem de Destino',.T.},{'Almacen de Destino',.T.},{'Target Warehouse',.T.},{'@!',.T.},{"ExistCpo('NNR')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNR',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'024',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'03',.T.},{'NQT_NOMTRA',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Nom. Transp.',.T.},{'Nom. Transp.',.T.},{'Carrier Name',.T.},{'Nome do Transportador',.T.},{'Nombre del transportista',.T.},{'Carrier Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'04',.T.},{'NQT_CODPRO',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Cod. Produto',.T.},{'Cod.Producto',.T.},{'Product code',.T.},{'Codigo do Produto',.T.},{'Codigo del producto',.T.},{'Product code',.T.},{'@!',.T.},{"ExistCpo('SB1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SB1',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'030',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'05',.T.},{'NQT_DESPRO',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Des. Produto',.T.},{'Dsc.Producto',.T.},{'Prod. Descr.',.T.},{'Descricao do Produto',.T.},{'Descripcion del producto',.T.},{'Product Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'06',.T.},{'NQT_UM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'U.M.',.T.},{'U.M.',.T.},{'U.M.',.T.},{'Unidade de Medida',.T.},{'Unidad de Medida',.T.},{'Unit of Measurement',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(214) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'07',.T.},{'NQT_QUANT',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Quantidade',.T.},{'Cantidad',.T.},{'Quantity',.T.},{'Quantidade do Produto',.T.},{'Cantidad del producto',.T.},{'Product Quantity',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(223) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'08',.T.},{'NQT_CUSTO',.T.},{'N',.T.},{14,.T.},{2,.T.},{'Custo',.T.},{'Costo',.T.},{'Cost',.T.},{'Custo do Produto',.T.},{'Costo del producto',.T.},{'Product cost',.T.},{'@E 999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(222) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'09',.T.},{'NQT_CODBEM',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod. Bem',.T.},{'Cod. Bien',.T.},{'Asset code',.T.},{'Codigo do Bem',.T.},{'Cod. del Bien',.T.},{'Asset code',.T.},{'@!',.T.},{"ExistCpo('ST9')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'ST9',.T.},{1,.T.},{Chr(214) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'10',.T.},{'NQT_DTORIG',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Saida',.T.},{'Fecha Salida',.T.},{'Outf. Dt',.T.},{'Data Saida Origem',.T.},{'Fecha Salida Origen',.T.},{'Origin Outflow Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'11',.T.},{'NQT_DTDEST',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Entrada',.T.},{'FechaEntrada',.T.},{'Infl. date',.T.},{'Data Entrada Destino',.T.},{'Fecha Entrada Destino',.T.},{'Destination inflow date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'12',.T.},{'NQT_DOC',.T.},{'C',.T.},{9,.T.},{0,.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'Documento',.T.},{'Documento',.T.},{'Document',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'018',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'13',.T.},{'NQT_USUORI',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuario Orig',.T.},{'Usuario Orig',.T.},{'User Source',.T.},{'Usuario de Origem',.T.},{'Usuario de Origen',.T.},{'Origin User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'14',.T.},{'NQT_USUDES',.T.},{'C',.T.},{15,.T.},{0,.T.},{'Usuario Dest',.T.},{'Usuario Dest',.T.},{'User Target',.T.},{'Usuario de Destino',.T.},{'Usuario de Destino',.T.},{'Target User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'15',.T.},{'NQT_SEQ',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Sequencia',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'Sequencia',.T.},{'Secuencia',.T.},{'Sequence',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'16',.T.},{'NQT_DATA',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Incl.',.T.},{'Fecha Incl.',.T.},{'Add date',.T.},{'Data de Inclusao',.T.},{'Fecha de Inclusion',.T.},{'Add date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'DDATABASE',.T.},{'',.T.},{1,.T.},{Chr(199) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'17',.T.},{'NQT_FILORI',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Fil. Origem',.T.},{'Suc. Origen',.T.},{'Orig. Branch',.T.},{'Filial de Origem',.T.},{'Sucursal de Origen',.T.},{'Origin Branch',.T.},{'',.T.},{"ExistCpo('SM0')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SM0',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'18',.T.},{'NQT_TMSAI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'TM Saida',.T.},{'TM Salida',.T.},{'Outf.TM',.T.},{'TM de Saida',.T.},{'TM de Salida',.T.},{'Outflow TM',.T.},{'@!',.T.},{"ExistCpo('SF5')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SF5',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'19',.T.},{'NQT_ARMORI',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Arm. Orig.',.T.},{'Alm. Orig.',.T.},{'Src Wareh.',.T.},{'Armazem de Origem',.T.},{'Almacen de Origen',.T.},{'Source Warehouse',.T.},{'@!',.T.},{"ExistCpo('NNR')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NNR',.T.},{1,.T.},{Chr(215) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'024',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'20',.T.},{'NQT_FILDES',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Fil. Dest.',.T.},{'Suc. Dest.',.T.},{'Dest. Branch',.T.},{'Filial de Destino',.T.},{'Sucursal de Destino',.T.},{'Destination Branch',.T.},{'',.T.},{"ExistCpo('SM0')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SM0',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQT',.T.},{'21',.T.},{'NQT_TMENT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'TM Entrada',.T.},{'TM Entrada',.T.},{'Infl.TM',.T.},{'TM de Entrada',.T.},{'TM de Entrada',.T.},{'Inflow TM',.T.},{'@!',.T.},{"ExistCpo('SF5')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'SF5',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQU',.T.},{'01',.T.},{'NQU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQU',.T.},{'02',.T.},{'NQU_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Tipo de Ação',.T.},{'Codigo Tipo de Accion',.T.},{'Action Type Code',.T.},{'',.T.},{"ExistChav('NQU',M->NQU_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQU","NQU_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQU',.T.},{'03',.T.},{'NQU_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Tipo de Ação',.T.},{'Descrip. Tipo Accion',.T.},{'Action Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQU',.T.},{'04',.T.},{'NQU_ORIGEM',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'Origem',.T.},{'Origen',.T.},{'Origin',.T.},{'',.T.},{'Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Natureza;2=Recurso;3=Incidente',.T.},{'1=Modalidad;2=Recurso;3=Incidente',.T.},{'1=Nature;2=Resource;3=Incident',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'01',.T.},{'NQV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'02',.T.},{'NQV_COD',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{"ExistChav('NQV',M->NQV_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQV","NQV_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'03',.T.},{'NQV_CRELAC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Relacion',.T.},{'Cod Relacion',.T.},{'Relat. Code',.T.},{'Cod Tabela Relacionamento',.T.},{'Cod Tabla Relacion',.T.},{'Relationship Table Code',.T.},{'',.T.},{"ExistCpo('NQ2',M->NQV_CRELAC,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'04',.T.},{'NQV_CAMPO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo',.T.},{'Campo',.T.},{'Field',.T.},{'Nome do campo',.T.},{'Nombre del campo',.T.},{'Field Name',.T.},{'@!',.T.},{"JurExistSX3(M->NQV_CAMPO ,.F.).AND.JURVALCT(M->NQV_CAMPO,'NQ2_TABELA').AND.JA023VLDCP()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3E',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'05',.T.},{'NQV_DCAMPO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao do Campo',.T.},{'Descripcion del campo',.T.},{'Field Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NQV->NQV_CAMPO,'X3_DESCRIC' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione( 'SX3', 2, NQV->NQV_CAMPO, 'X3_DESCRIC' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'06',.T.},{'NQV_CAMPOT',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Campo Tela',.T.},{'Campo Pant',.T.},{'Screen Field',.T.},{'Nome campo Tela',.T.},{'Nombre campo pantalla',.T.},{'Screen Field Name',.T.},{'@!',.T.},{"JurExistSX3(M->NQV_CAMPOT ,.T.).AND.JURVALCT(M->NQV_CAMPOT,'NQ0_TABELA').AND.JA023VLDCP()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3F',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQV',.T.},{'07',.T.},{'NQV_DCAMPT',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Campo Tela',.T.},{'Descripcion campo pantall',.T.},{'Screen Field Description',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIF( !INCLUI, POSICIONE( 'SX3', 2, NQV->NQV_CAMPOT,'X3_DESCRIC' ), '' )",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"POSICIONE( 'SX3', 2, NQV->NQV_CAMPOT, 'X3_DESCRIC' )",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'01',.T.},{'NQW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'02',.T.},{'NQW_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod Tipo de Garantia',.T.},{'Cod Tipo de Garantia',.T.},{'Guarantee Type Code',.T.},{'',.T.},{"ExistChav('NQW',M->NQW_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NQW","NQW_COD")',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'03',.T.},{'NQW_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao Tipo Garantia',.T.},{'Descripcion Tipo Garantia',.T.},{'Guarantee Type Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(255) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'04',.T.},{'NQW_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Sugere Tipo Movimentacao',.T.},{'Sugiere Tipo Movimiento',.T.},{'Suggests Transaction Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Garantia;2=Alvara',.T.},{'1=Garantia;2=Autorizacion',.T.},{'1=Guarantee; 2=Permit',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'05',.T.},{'NQW_PRAZO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Prazo',.T.},{'Plazo',.T.},{'Deadline',.T.},{'Sugere Tipo do Prazo',.T.},{'Sugiere Tipo del Plazo',.T.},{'Suggests Deadline Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'2'",.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Determinado;2=Indeterminado',.T.},{'1=Determinado;2=Indeterminado',.T.},{'1=Definite; 2=Indefinite',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQW',.T.},{'06',.T.},{'NQW_GRPAPR',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Grupo Aprov',.T.},{'Grupo Aprob',.T.},{'Appr. Group',.T.},{'Grupo de Aprovacao',.T.},{'Grupo de Aprobacion',.T.},{'Approval Group',.T.},{'@!',.T.},{"ExistCpo('SAL', M->NQW_GRPAPR, 1) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SAL',.T.},{1,.T.},{Chr(134) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'J024WHENGP()',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQX',.T.},{'01',.T.},{'NQX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQX',.T.},{'02',.T.},{'NQX_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Motivo Alteracao',.T.},{'Codigo Motivo Modificacio',.T.},{'Change Reason Code',.T.},{'',.T.},{"ExistChav('NQX',M->NQX_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NQX","NQX_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQX',.T.},{'03',.T.},{'NQX_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Mot. Alteração',.T.},{'Descripc. Mot. Modif.',.T.},{'Edition Reason Descriptio',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQY',.T.},{'01',.T.},{'NQY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQY',.T.},{'02',.T.},{'NQY_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Configuração',.T.},{'Codigo Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistChav('NQY',M->NQY_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM('NQY','NQY_COD')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQY',.T.},{'03',.T.},{'NQY_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Config',.T.},{'Desc Config',.T.},{'Config Desc',.T.},{'Descrição Configuração',.T.},{'Descripcion Configuracion',.T.},{'Configuration Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQY',.T.},{'04',.T.},{'NQY_CRPT',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Relat',.T.},{'Cod Inform',.T.},{'Report Code',.T.},{'Código do Relatório',.T.},{'Codigo del Informe',.T.},{'Report Code',.T.},{'',.T.},{"ExistCpo('NQR',M->NQY_CRPT,1) .OR. Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQR',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQY',.T.},{'05',.T.},{'NQY_DRPT',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Relat',.T.},{'Desc Inform',.T.},{'Report Desc.',.T.},{'Descrição do Relatório',.T.},{'Descripcion del Informe',.T.},{'Report Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQR',1,XFILIAL('NQR')+NQY->NQY_CRPT,'NQR_NOMRPT'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQR',1,xFilial('NQR')+NQY->NQY_CRPT,'NQR_NOMRPT')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'01',.T.},{'NQZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'02',.T.},{'NQZ_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod.Imp',.T.},{'Cod.Imp',.T.},{'Imp Code',.T.},{'Codigo da Importacao',.T.},{'Codigo de la Importacion',.T.},{'Import Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'03',.T.},{'NQZ_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'04',.T.},{'NQZ_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'Activo',.T.},{'Active',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'05',.T.},{'NQZ_QTDDIA',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Qtde Dias',.T.},{'Cant Dias',.T.},{'Amt Days',.T.},{'Quantidade de Dias',.T.},{'Cantidad de Dias',.T.},{'Number of Days',.T.},{'@E 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'06',.T.},{'NQZ_VISAO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Visao',.T.},{'Vision',.T.},{'View',.T.},{'Visao',.T.},{'Vision',.T.},{'View',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'07',.T.},{'NQZ_NOMARQ',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Arq.',.T.},{'Nombre Arq.',.T.},{'Name Arq.',.T.},{'Nome do Arquivo',.T.},{'Nombre del Archivo',.T.},{'File Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'08',.T.},{'NQZ_TIPARQ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Arq.',.T.},{'Tipo Arq.',.T.},{'Tp File',.T.},{'Tipo do Arquivo',.T.},{'Tipo del Archivo',.T.},{'Type of File',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'09',.T.},{'NQZ_DTIMPO',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt.Imp.',.T.},{'Fc.Imp.',.T.},{'Imp Dt',.T.},{'Data da Importacao',.T.},{'Fecha Importacion',.T.},{'Import Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NQZ',.T.},{'10',.T.},{'NQZ_USRIMP',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr.Import.',.T.},{'Usr.Import.',.T.},{'Imp User',.T.},{'Usuario Importacao',.T.},{'Usuario Importacion',.T.},{'Import User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'01',.T.},{'NR0_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'02',.T.},{'NR0_CODIMP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod.Imp',.T.},{'Cod.Imp',.T.},{'Imp.Code',.T.},{'Codigo da Importacao',.T.},{'Codigo de Importacion',.T.},{'Import Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'03',.T.},{'NR0_CODSEQ',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod.Seq.Imp.',.T.},{'Cod.Sec.Imp.',.T.},{'Imp.Seq.Code',.T.},{'Codigo sequencial Import.',.T.},{'Codigo Secuencial Import.',.T.},{'Import Seq.Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'04',.T.},{'NR0_CAJURI',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod.Proc.',.T.},{'Cod.Proc.',.T.},{'Proc.Code',.T.},{'Codigo Processo',.T.},{'Codigo Proceso',.T.},{'Process Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'05',.T.},{'NR0_NUMPRO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Num.Proc.',.T.},{'Num.Proc.',.T.},{'Proc.Number',.T.},{'Numero Processo',.T.},{'Numero Proceso',.T.},{'Process Number',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'06',.T.},{'NR0_SITUAC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sit. Public.',.T.},{'Sit. Public.',.T.},{'Public. Stat',.T.},{'Situacao Publicação',.T.},{'Situacion Publicacion',.T.},{'Publication Status',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'07',.T.},{'NR0_DTPUBL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Public.',.T.},{'Fc Public',.T.},{'Public. Dt.',.T.},{'Data da publicação',.T.},{'Fecha de publicacion',.T.},{'Publication Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'08',.T.},{'NR0_OBS',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'Observacao',.T.},{'Observacion',.T.},{'Note',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'09',.T.},{'NR0_TEORPB',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Teor Public.',.T.},{'Ten Public',.T.},{'Public. Word',.T.},{'Teor da publicação',.T.},{'Tenor de la publicacion',.T.},{'Publication Wording',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'10',.T.},{'NR0_PAGINA',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Pagina',.T.},{'Pagina',.T.},{'Page',.T.},{'Pagina',.T.},{'Pagina',.T.},{'Page',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'11',.T.},{'NR0_CODREL',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod.Relac.',.T.},{'Cod.Relac.',.T.},{'Relation.Cd.',.T.},{'Codigo Relacional',.T.},{'Codigo Relacional',.T.},{'Relational Code',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'12',.T.},{'NR0_NOME',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'Nome',.T.},{'Nombre',.T.},{'Name',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'13',.T.},{'NR0_JORNAL',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Diario',.T.},{'Diario',.T.},{'Daily',.T.},{'Diario',.T.},{'Diario',.T.},{'Daily',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'14',.T.},{'NR0_VARA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Vara',.T.},{'Jurisdiccion',.T.},{'Court',.T.},{'Vara',.T.},{'Jurisdiccion',.T.},{'Court',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'15',.T.},{'NR0_CIDADE',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'Cidade',.T.},{'Ciudad',.T.},{'City',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'16',.T.},{'NR0_ORGAO',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Orgao',.T.},{'Organismo',.T.},{'Body',.T.},{'Orgao',.T.},{'Organismo',.T.},{'Body',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'17',.T.},{'NR0_DTALTE',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt.Alteracao',.T.},{'Fc. Modific.',.T.},{'Chg.Date',.T.},{'Data da Alteracao',.T.},{'Fecha de Modificacion',.T.},{'Change Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'18',.T.},{'NR0_USRALT',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr.Alter.',.T.},{'Usr.Modif.',.T.},{'Chg.User',.T.},{'Usuario alteracao',.T.},{'Usuario Modificacion',.T.},{'Change User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'19',.T.},{'NR0_DTEXCL',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Dt. Exclusao',.T.},{'Fc. Eliminac',.T.},{'Del.Date',.T.},{'Data da Exclusao',.T.},{'Fecha de Eliminacion',.T.},{'Deletion Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'20',.T.},{'NR0_USREXC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Usr.Exclusao',.T.},{'Usr.Eliminac',.T.},{'Del.User',.T.},{'Usuario Exclusao',.T.},{'Usuario Eliminacion',.T.},{'Deletion User',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'21',.T.},{'NR0_SITUAO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sit.Anterior',.T.},{'Sit.Anterior',.T.},{'Prev.Status',.T.},{'Situação Anterior',.T.},{'Situacion Anterior',.T.},{'Previous Status',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'22',.T.},{'NR0_CCLIEN',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'Cliente',.T.},{'Cliente',.T.},{'Client',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'23',.T.},{'NR0_DCLIEN',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Desc Cliente',.T.},{'Desc Cliente',.T.},{'Client Desc.',.T.},{'Descrição Cliente',.T.},{'Descripcion Cliente',.T.},{'Client Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'24',.T.},{'NR0_PROCO',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Proc Origem',.T.},{'Proc Origen',.T.},{'Source Proc.',.T.},{'Processo Origem',.T.},{'Proceso Origen',.T.},{'Source Process',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'25',.T.},{'NR0_DADVOG',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome Advogad',.T.},{'Nombre Abog.',.T.},{'Lawyer Name',.T.},{'Nome Advogado',.T.},{'Nombre Abogado',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'26',.T.},{'NR0_NOMEPC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Nome Parte C',.T.},{'Nombre Parte',.T.},{'Opp Prty Nm',.T.},{'Nome Parte Contrária',.T.},{'Nombre Parte Contraria',.T.},{'Opposite Party Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'27',.T.},{'NR0_DADVPC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Advogado Con',.T.},{'Abogado Con',.T.},{'Opp.Prty Lwr',.T.},{'Advogado Parte Contrária',.T.},{'Abogado Parte Contraria',.T.},{'Opposite Party Lawyer',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'28',.T.},{'NR0_NOMEPI',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Parte Intere',.T.},{'Parte Inter.',.T.},{'Int. Party',.T.},{'Parte Interessada',.T.},{'Parte Interesada',.T.},{'Interested Party',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'29',.T.},{'NR0_FONTE',.T.},{'C',.T.},{40,.T.},{0,.T.},{'Fonte',.T.},{'Fuente',.T.},{'Source',.T.},{'Fonte dos dados',.T.},{'Fuente de los datos',.T.},{'Data Source',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'30',.T.},{'NR0_DTCHEG',.T.},{'D',.T.},{8,.T.},{0,.T.},{'Data Chegada',.T.},{'Fch. Llegada',.T.},{'Arrival Dt',.T.},{'data Chegada',.T.},{'Fecha Llegada',.T.},{'Arrival Date',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'31',.T.},{'NR0_CAJURP',.T.},{'C',.T.},{250,.T.},{0,.T.},{'Cajur Provav',.T.},{'Cod.As. Jur.',.T.},{'Prov. LSCode',.T.},{'Cód Assunto Jurídico Prov',.T.},{'Cod Asunto Juridico Prob',.T.},{'Prov. Legal Subject Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR0',.T.},{'32',.T.},{'NR0_SIGLA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Sigla Advoga',.T.},{'Sigla Abogad',.T.},{'Lawyer Acr.',.T.},{'Sigla do Advogado',.T.},{'Sigla del Abogado',.T.},{'Lawyer Acronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR1',.T.},{'01',.T.},{'NR1_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR1',.T.},{'02',.T.},{'NR1_COD',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{"ExistChav('NR1',M->NR1_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'GetSXENum("NR1","NR1_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR1',.T.},{'03',.T.},{'NR1_SIGLA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Sigla Idioma',.T.},{'Sigla Idioma',.T.},{'Lang Acronym',.T.},{'Sigla do Idioma',.T.},{'Sigla del Idioma',.T.},{'Language Acronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR1',.T.},{'04',.T.},{'NR1_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Idioma',.T.},{'Descripcion del idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'01',.T.},{'NR2_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'02',.T.},{'NR2_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod Categ Part P/ Idioma',.T.},{'Cod Categ Part P/ Idioma',.T.},{'Part Categ Code per Lang',.T.},{'',.T.},{"ExistChav('NR2',M->NR2_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NR2","NR2_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'03',.T.},{'NR2_CATPAR',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Cate Adv',.T.},{'Cod Cate Adv',.T.},{'Prof Cat Cd',.T.},{'Codigo Categ Part',.T.},{'Codigo Categ Part',.T.},{'Prof. Categ. Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRN' + SIMPLES + ',M->NR2_CATPAR,1).AND.JA029VLATI(' + DUPLAS  + 'NRN' + DUPLAS  + ',' + DUPLAS  + 'NRN_ATIVO' + DUPLAS  + ',M->NR2_CATPAR)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRNRO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'04',.T.},{'NR2_CATPAD',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Cat Adv',.T.},{'Desc Cat Adv',.T.},{'Prof Cat Des',.T.},{'Descrição Categ Part',.T.},{'Descripcion Categ Part',.T.},{'Prof. Categ. Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRN' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRN' + DUPLAS  + ')+NR2->NR2_CATPAR,' + DUPLAS  + 'NRN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRN",1,xFilial("NRN")+NR2->NR2_CATPAR,"NRN_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'05',.T.},{'NR2_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idioma',.T.},{'Cod Idioma',.T.},{'Lang. Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{'ExistCpo("NR1",M->NR2_CIDIOM, 1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'06',.T.},{'NR2_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang. Desc.',.T.},{'Descrição Idioma',.T.},{'Descripcion del Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NR2->NR2_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NR2->NR2_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR2',.T.},{'07',.T.},{'NR2_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'01',.T.},{'NR3_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'02',.T.},{'NR3_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod Item Tab P Idioma',.T.},{'Cod Item Tab P Idioma',.T.},{'Fixed Item Cd. per Lang.',.T.},{'',.T.},{"ExistChav('NR3',M->NR3_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'GETSXENUM("NR3","NR3_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'03',.T.},{'NR3_CITABE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Item Tab',.T.},{'Cód Item Tab',.T.},{'Fixed It. Tb',.T.},{'Código do Item Tabelado',.T.},{'Codigo del Item Estipulad',.T.},{'Fixed Item Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRD' + SIMPLES + ',M->NR3_CITABE,1).AND.JA029VLATI(' + DUPLAS  + 'NRD' + DUPLAS  + ',' + DUPLAS  + 'NRD_ATIVO' + DUPLAS  + ',M->NR3_CITABE)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRDRO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'04',.T.},{'NR3_DITABE',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc I Tab',.T.},{'Desc I Est',.T.},{'Tb It Desc',.T.},{'Descricao do Item Tab',.T.},{'Descripcion del Item Est.',.T.},{'Fixed Item Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRD' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRD' + DUPLAS  + ')+NR3->NR3_CITABE,' + DUPLAS  + 'NRD_DESCH' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRD",1,XFILIAL("NRD")+NR3->NR3_CITABE,"NRD_DESCH")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'05',.T.},{'NR3_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idioma',.T.},{'Cod Idioma',.T.},{'Lang. Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NR3_CIDIOM,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'06',.T.},{'NR3_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang. Desc.',.T.},{'Descrição Idioma',.T.},{'Descripcion Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NR3->NR3_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NR3->NR3_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'07',.T.},{'NR3_DESCHO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Honor',.T.},{'Desc Honor',.T.},{'Fee Desc.',.T.},{'Descrição de Honorários',.T.},{'Descripcion de Honorarios',.T.},{'Fee Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'08',.T.},{'NR3_DESCDE',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Despesa',.T.},{'Desc Gasto',.T.},{'Expense Desc',.T.},{'Descrição de Despesa',.T.},{'Descripcion de Gasto',.T.},{'Expense Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR3',.T.},{'09',.T.},{'NR3_NARRAP',.T.},{'C',.T.},{254,.T.},{0,.T.},{'Narr Padrão',.T.},{'Narr.Estan',.T.},{'StandrNarrtv',.T.},{'Narrativa Padrão',.T.},{'Narrativa Estandar',.T.},{'Standard Narrative',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'01',.T.},{'NR4_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'02',.T.},{'NR4_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod Tipo desp P/ Idioma',.T.},{'Cod Tipo gasto P/ Idioma',.T.},{'Exp Type Code per Lang',.T.},{'',.T.},{"ExistChav('NR4',M->NR4_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'GETSXENUM("NR4","NR4_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'03',.T.},{'NR4_CTDESP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Tip Desp',.T.},{'Cod Tip Gast',.T.},{'Exp. Tp. Cd.',.T.},{'Codigo do Tipo de despesa',.T.},{'Codigo de Tipo de gasto',.T.},{'Expense Type Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRH' + SIMPLES + ',M->NR4_CTDESP,1).AND.JA029VLATI(' + DUPLAS  + 'NRH' + DUPLAS  + ',' + DUPLAS  + 'NRH_ATIVO' + DUPLAS  + ',M->NR4_CTDESP)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'NRHRO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'04',.T.},{'NR4_DTDESP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tip Desp',.T.},{'Des Tip Gast',.T.},{'Exp. Tp. Des',.T.},{'Desc do Tipo de despesa',.T.},{'Desc de Tipo de gasto',.T.},{'Expense Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRH' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NR4->NR4_CTDESP,' + DUPLAS  + 'NRH_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRH",1,xFilial("NRH")+NR4->NR4_CTDESP,"NRH_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'05',.T.},{'NR4_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idioma',.T.},{'Cod Idioma',.T.},{'Lang. Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NR4_CIDIOM,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'06',.T.},{'NR4_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang. Desc.',.T.},{'Descrição Idioma',.T.},{'Descripcion Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NR4->NR4_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NR4->NR4_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR4',.T.},{'07',.T.},{'NR4_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Idioma T desp',.T.},{'Descripcion Idioma T gast',.T.},{'Exp. Tp. Lang. Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'01',.T.},{'NR5_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'02',.T.},{'NR5_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cod Tipo Ativ P/ Idioma',.T.},{'Cod Tipo Activ P/ Idioma',.T.},{'Activ Type Code per Lang',.T.},{'',.T.},{"ExistChav('NR5',M->NR5_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'GetSXENum("NR5","NR5_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'03',.T.},{'NR5_CTATV',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód T Atv',.T.},{'Cod T Actv',.T.},{'Act. Tp. Cd.',.T.},{'Código do Tipo de Ativi',.T.},{'Codigo de Tipo de Activi',.T.},{'Activ. Type Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRC' + SIMPLES + ',M->NR5_CTATV,1).AND.JA029VLATI(' + DUPLAS  + 'NRC' + DUPLAS  + ',' + DUPLAS  + 'NRC_ATIVO' + DUPLAS  + ',M->NR5_CTATV)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'NRCRO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'04',.T.},{'NR5_DTATV',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc T Atv',.T.},{'Desc T Actv',.T.},{'Act. Tp. Des',.T.},{'Desc do Tipo de Ativi',.T.},{'Desc de Tipo de Activi',.T.},{'Activ. Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRC' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRC' + DUPLAS  + ')+NR5->NR5_CTATV,' + DUPLAS  + 'NRC_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRC",1,xFilial("NRC")+NR5->NR5_CTATV,"NRC_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'05',.T.},{'NR5_CIDIOM',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód Idioma',.T.},{'Cod Idioma',.T.},{'Lang. Code',.T.},{'Código do Idioma',.T.},{'Codigo del Idioma',.T.},{'Language Code',.T.},{'',.T.},{"ExistCpo('NR1',M->NR5_CIDIOM,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'NR1',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'06',.T.},{'NR5_DIDIOM',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Idioma',.T.},{'Desc Idioma',.T.},{'Lang. Desc.',.T.},{'Descrição Idioma',.T.},{'Descripcion Idioma',.T.},{'Language Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NR1' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NR1' + DUPLAS  + ')+NR5->NR5_CIDIOM,' + DUPLAS  + 'NR1_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NR1",1,xFilial("NR1")+NR5->NR5_CIDIOM,"NR1_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'07',.T.},{'NR5_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Idioma T Atv',.T.},{'Descripcion Idioma T Atv',.T.},{'Activ. Tp. Lang. Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR5',.T.},{'08',.T.},{'NR5_TXTPAD',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Texto Padrão',.T.},{'Texto Estand',.T.},{'Default Text',.T.},{'Texto Padrão',.T.},{'Texto Estandar',.T.},{'Default Text',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'01',.T.},{'NR6_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'02',.T.},{'NR6_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Codigo',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Ramal do Prof',.T.},{'Codigo de Extens. Prof.',.T.},{'Prof. Extension Code',.T.},{'',.T.},{"ExistChav('NR6',M->NR6_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NR6","NR6_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'03',.T.},{'NR6_RAMAL',.T.},{'N',.T.},{6,.T.},{0,.T.},{'Ramal',.T.},{'Extension',.T.},{'Extension',.T.},{'Descricao Ramal',.T.},{'Descrip. Extens.',.T.},{'Extension Description',.T.},{'@E 999999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'04',.T.},{'NR6_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'ParticAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NR6_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NR6_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NR6->NR6_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NR6->NR6_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'05',.T.},{'NR6_CPART',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Part',.T.},{'Cod Part',.T.},{'Part. Code',.T.},{'Codigo do Participante',.T.},{'Codigo del Participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NR6_CPART,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR6',.T.},{'06',.T.},{'NR6_DPART',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Part',.T.},{'Desc Part',.T.},{'Part. Desc.',.T.},{'Descricao do Participante',.T.},{'Descripcion del Particip.',.T.},{'Participant Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("RD0",1,XFILIAL("RD0")+NR6->NR6_CPART,"RD0_NOME"),"")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("RD0",1,xFilial("RD0")+NR6->NR6_CPART,"RD0_NOME")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'01',.T.},{'NR7_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'02',.T.},{'NR7_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Servidor',.T.},{'Codigo del Servidor',.T.},{'Server Code',.T.},{'',.T.},{"ExistChav('NR7',M->NR7_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NR7","NR7_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'03',.T.},{'NR7_DESC',.T.},{'C',.T.},{150,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do Servidor',.T.},{'Descripcion del Servidor',.T.},{'Server Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'04',.T.},{'NR7_ENDERE',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Endereço',.T.},{'Direccion',.T.},{'Address',.T.},{'Endereço do Servidor',.T.},{'Direccion de Servidor',.T.},{'Server Address',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'05',.T.},{'NR7_PORTA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Porta',.T.},{'Puerto',.T.},{'Port',.T.},{'Porta do Servidor',.T.},{'Puerto del Servidor',.T.},{'Server Port',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR7',.T.},{'06',.T.},{'NR7_AUTENT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Autenticação',.T.},{'Autenticac.',.T.},{'Auth.',.T.},{'Autenticação?',.T.},{'Autenticacion',.T.},{'Authentication?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'01',.T.},{'NR8_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Faturamento;2=Marketing',.T.},{'1=Facturacion;2=Marketing',.T.},{'1=Invoicing; 2=Marketing',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'02',.T.},{'NR8_CSERVI',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Serv',.T.},{'Cod Serv',.T.},{'Serv. Code',.T.},{'Codigo do Servidor',.T.},{'Codigo del servidor',.T.},{'Server Code',.T.},{'',.T.},{"ExistCpo('NR7',M->NR8_CSERVI,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'03',.T.},{'NR8_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'04',.T.},{'NR8_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo do Usuario',.T.},{'Codigo del Usuario',.T.},{'User Code',.T.},{'',.T.},{"ExistChav('NR8',M->NR8_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NR8","NR8_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'05',.T.},{'NR8_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Nome Usuário',.T.},{'Nomb Usuario',.T.},{'User Name',.T.},{'Descricao Nome do Usuario',.T.},{'Descripcion Nomb Usuario',.T.},{'User Name Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'06',.T.},{'NR8_EMAIL',.T.},{'C',.T.},{250,.T.},{0,.T.},{'End E-mail',.T.},{'Direcc E-mai',.T.},{'E-mail Addr.',.T.},{'Endereco de E-mail',.T.},{'Direccion de E-mail',.T.},{'E-mail Address',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR8',.T.},{'07',.T.},{'NR8_SENHA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Senha',.T.},{'Contrasena',.T.},{'Password',.T.},{'Senha',.T.},{'Contrasena',.T.},{'Password',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(135) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'01',.T.},{'NR9_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'02',.T.},{'NR9_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Tipo de Fatura',.T.},{'Codigo de Tipo de Factura',.T.},{'Invoice Type Code',.T.},{'',.T.},{"ExistChav('NR9',M->NR9_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NR9","NR9_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'03',.T.},{'NR9_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc do Tipo de Fatura',.T.},{'Desc de Tipo de Factura',.T.},{'Invoice Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'04',.T.},{'NR9_TXTFAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Texto p/ Fat',.T.},{'Texto p/ Fac',.T.},{'Text for Inv',.T.},{'Sugerir Texto P/ Fatura',.T.},{'Sugerir Texto P/ Factura',.T.},{'Suggests Text for Invoice',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'05',.T.},{'NR9_TXTREL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Texto p/ Rel',.T.},{'Texto p/ Inf',.T.},{'Text for Rep',.T.},{'Sugerir Texto P/ Relat',.T.},{'Sugerir Texto P/ Infome',.T.},{'Suggests Text for Report',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NR9',.T.},{'06',.T.},{'NR9_EXITO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Êxito?',.T.},{'¿Exito?',.T.},{'Success?',.T.},{'Tem Êxito?',.T.},{'¿Tiene Exito?',.T.},{'Successful?',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'01',.T.},{'NRA_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'02',.T.},{'NRA_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do Tipo Honorários',.T.},{'Codigo de Tipo Honorario',.T.},{'Fee Type Code',.T.},{'',.T.},{"ExistChav('NRA',M->NRA_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETCODTPHONORARIO()',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'03',.T.},{'NRA_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Tipo Hono',.T.},{'Tipo Hono',.T.},{'Fee Type',.T.},{'Sigla Tipo de Honorários',.T.},{'Sigla Tipo de Honorarios',.T.},{'Fee Type Acronym',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'04',.T.},{'NRA_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição Tipo Honorários',.T.},{'Descripcion Tipo Honorari',.T.},{'Fee Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'05',.T.},{'NRA_COBRAH',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar Hora',.T.},{'Cobrar Hora',.T.},{'Charges Hour',.T.},{'Cobrar Hora',.T.},{'Cobrar Hora',.T.},{'Charges Hour',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'06',.T.},{'NRA_COBRAF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar Fixo',.T.},{'Cobrar Fijo',.T.},{'Charges Fix.',.T.},{'Cobrar Fixo',.T.},{'Cobrar Fijo',.T.},{'Charges Fixed',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'07',.T.},{'NRA_NCOBRA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Não Cobrar?',.T.},{'¿No Cobrar?',.T.},{'Does not Ch?',.T.},{'Não Cobrar?',.T.},{'¿No Cobrar?',.T.},{'Does not Charge?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'08',.T.},{'NRA_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRA',.T.},{'09',.T.},{'NRA_PARCAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Parc Automat',.T.},{'Pg.Cuot.Auto',.T.},{'Autom. Inst.',.T.},{'Gerar Parc Automática',.T.},{'Generar Cuota Automatica',.T.},{'Generates Automatic Inst.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRB',.T.},{'01',.T.},{'NRB_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRB',.T.},{'02',.T.},{'NRB_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da área jurídica',.T.},{'Codigo del area juridica',.T.},{'Legal Segment Code',.T.},{'',.T.},{"ExistChav('NRB',M->NRB_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRB',.T.},{'03',.T.},{'NRB_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc da área jurídica',.T.},{'Desc del area juridica',.T.},{'Legal Segment Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRB',.T.},{'04',.T.},{'NRB_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'01',.T.},{'NRC_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'02',.T.},{'NRC_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da atividade',.T.},{'Codigo de la actividad',.T.},{'Activity Code',.T.},{'',.T.},{"ExistChav('NRC',M->NRC_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NRC","NRC_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'038',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'03',.T.},{'NRC_FUTURO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Futuro?',.T.},{'¿Futuro?',.T.},{'Future?',.T.},{'Atividade futura?',.T.},{'¿Actividad futura?',.T.},{'Future Activity?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'04',.T.},{'NRC_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da atividade',.T.},{'Descripcion de la activid',.T.},{'Activity Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'05',.T.},{'NRC_PART',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cliente part',.T.},{'Cliente part',.T.},{'Cust. Part.',.T.},{'Participação do cliente',.T.},{'Participacion del cliente',.T.},{'Customer Participation',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'06',.T.},{'NRC_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob padrão',.T.},{'Cob estandar',.T.},{'Def. Col.',.T.},{'Cob Padrão no cliente',.T.},{'Cob Estandar en el client',.T.},{'Default Collection in Cus',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'07',.T.},{'NRC_TEMPOZ',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrável',.T.},{'Cobrable',.T.},{'Payable',.T.},{'Cobrar Atividade',.T.},{'Cobrar Actividad',.T.},{'Charges Activity',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRC',.T.},{'08',.T.},{'NRC_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'01',.T.},{'NRD_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'02',.T.},{'NRD_COD',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód serviço',.T.},{'Cod servicio',.T.},{'Service Code',.T.},{'',.T.},{"ExistChav('NRD',M->NRD_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'03',.T.},{'NRD_CTIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'Cod tipo de tabela',.T.},{'Cod tipo de tabla',.T.},{'Table Type Code',.T.},{'',.T.},{"ExistCpo('NRK',M->NRD_CTIPO,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRK',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'04',.T.},{'NRD_DTIPO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc tipo',.T.},{'Desc tipo',.T.},{'Type Desc.',.T.},{'Desc tipo de tabela',.T.},{'Desc tipo de tabla',.T.},{'Table Type Desc.',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRK' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRK' + DUPLAS  + ')+NRD->NRD_CTIPO,' + DUPLAS  + 'NRK_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRK",1,xFilial("NRK")+NRD->NRD_CTIPO,"NRK_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'05',.T.},{'NRD_DESCH',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des Honor',.T.},{'Des Honor',.T.},{'Fee Desc.',.T.},{'Descriçao dos honorarios',.T.},{'Descripcion de los honora',.T.},{'Fee Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'06',.T.},{'NRD_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Não',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'07',.T.},{'NRD_LANTS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Lanca TS?',.T.},{'¿Asiento TS?',.T.},{'Enters TS?',.T.},{'Permite Lanc de Ts?',.T.},{'¿Permite Asient de Ts?',.T.},{'Enables TS Entry?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'08',.T.},{'NRD_COBMAI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cobrar maior',.T.},{'Cobrar mayor',.T.},{'Charge high.',.T.},{'Cobrar maior valor?',.T.},{'¿Cobrar mayor valor?',.T.},{'Charge the highest value?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'09',.T.},{'NRD_CDESP',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Desp',.T.},{'Cod Gasto',.T.},{'Expense Code',.T.},{'Cód tipo desp para o Inpi',.T.},{'Cod tipo gasto para Inpi',.T.},{'Exp. Type Code for INPI',.T.},{'',.T.},{"ExistCpo('NRH',M->NRD_CDESP,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'10',.T.},{'NRD_DDESP',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Desp',.T.},{'Desc Gasto',.T.},{'Expense Desc',.T.},{'Descrição tipo desp',.T.},{'Descripcion tipo gasto',.T.},{'Expense Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRH' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NRD->NRD_CDESP,' + DUPLAS  + 'NRH_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRH",1,xFilial("NRH")+NRD->NRD_CDESP,"NRH_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'11',.T.},{'NRD_DESCD',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc Taxa',.T.},{'Desc Tasa',.T.},{'Rate Desc',.T.},{'Desc da taxa para o serv',.T.},{'Desc tasa para el servici',.T.},{'Service Rate Desc.',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'12',.T.},{'NRD_CINPI',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Cód INPI',.T.},{'Cod INPI',.T.},{'INPI Code',.T.},{'Código do Inpi',.T.},{'Codigo del Inpi',.T.},{'INPI Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRD',.T.},{'13',.T.},{'NRD_NARRAT',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Narrativa',.T.},{'Narrativa',.T.},{'Narrative',.T.},{'Narrativa Padrao',.T.},{'Narrativa Estandar',.T.},{'Default Narrative',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'01',.T.},{'NRE_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'02',.T.},{'NRE_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód do Tabela',.T.},{'Cod de la Tabla',.T.},{'Table Code',.T.},{'',.T.},{"ExistChav('NRE',M->NRE_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'GETSXENUM("NRE","NRE_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'03',.T.},{'NRE_MOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Moeda',.T.},{'Moneda',.T.},{'Currency',.T.},{'Moeda Da Tab de Serviços',.T.},{'Moneda De la Tab de Servi',.T.},{'Service Table Currency',.T.},{'',.T.},{"(ExistCpo('CTO',M->NRE_MOEDA,1).AND.(JAVLDCAMPO('NREMASTER', 'NRE_MOEDA', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'04',.T.},{'NRE_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Símbolo',.T.},{'Simbolo',.T.},{'Symbol',.T.},{'Símbolo da moeda',.T.},{'Simbolo de la moneda',.T.},{'Currency Symbol',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("CTO",1,XFILIAL("CTO")+NRE->NRE_MOEDA,"CTO_SIMB"),"")',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NRE->NRE_MOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'05',.T.},{'NRE_CTIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód Tipo',.T.},{'Cod Tipo',.T.},{'Type Code',.T.},{'Cód Tipo Tab de Serviços',.T.},{'Cod Tipo Tab de Servicios',.T.},{'Service Tb. Type Code',.T.},{'',.T.},{"ExistCpo('NRK',M->NRE_CTIPO,1).AND.JA041TPSRV('NRE_CTIPO')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRK',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'06',.T.},{'NRE_DTIPO',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Des tipo tab',.T.},{'Des tipo tab',.T.},{'Tb. Tp. Desc',.T.},{'Desc do tipo de tabela',.T.},{'Desc del tipo de tabla',.T.},{'Table Type Description',.T.},{'@S30',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRK' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRK' + DUPLAS  + ')+NRE->NRE_CTIPO,' + DUPLAS  + 'NRK_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRK",1,xFilial("NRK")+NRE->NRE_CTIPO,"NRK_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRE',.T.},{'07',.T.},{'NRE_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc Tabela',.T.},{'Desc Tabla',.T.},{'Table Desc.',.T.},{'Descrição tab serviços',.T.},{'Descripcion tab servicios',.T.},{'Service Table Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'01',.T.},{'NRF_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'02',.T.},{'NRF_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código da tabela',.T.},{'Codigo de la tabla',.T.},{'Table code',.T.},{'',.T.},{"ExistChav('NRF',M->NRF_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'03',.T.},{'NRF_MOEDA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cód moeda',.T.},{'Cod moneda',.T.},{'Currency Cod',.T.},{'Cód moeda da tabela',.T.},{'Cod moneda de la tabla',.T.},{'Table currency code',.T.},{'',.T.},{"(ExistCpo('CTO',M->NRF_MOEDA,1).AND.JAVLDCAMPO('NRFMASTER', 'NRF_MOEDA', 'CTO', 'CTO_BLOQ', '2' )).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JURCTO',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'04',.T.},{'NRF_DMOEDA',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Desc Moeda',.T.},{'Desc Moneda',.T.},{'Curren.Descr',.T.},{'Descrição da moeda',.T.},{'Descripcion de la moneda',.T.},{'Currency description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("CTO",1,XFILIAL("CTO")+NRF->NRF_MOEDA,"CTO_SIMB"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("CTO",1,XFILIAL("CTO")+NRF->NRF_MOEDA,"CTO_SIMB")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'05',.T.},{'NRF_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da tabela',.T.},{'Descripcion de la tabla',.T.},{'Table description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRF',.T.},{'06',.T.},{'NRF_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRG',.T.},{'01',.T.},{'NRG_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRG',.T.},{'02',.T.},{'NRG_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód Carta de Cobrança',.T.},{'Cod Carta de Cobranza',.T.},{'Collection Letter Code',.T.},{'',.T.},{"ExistChav('NRG',M->NRG_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRG","NRG_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRG',.T.},{'03',.T.},{'NRG_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc Carta de Cobrança',.T.},{'Desc Carta de Cobranza',.T.},{'Collection Letter Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRG',.T.},{'04',.T.},{'NRG_ARQ',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Nome Arquivo',.T.},{'Nombre Archi',.T.},{'File Name',.T.},{'Nome Arquivo do Relatório',.T.},{'Nombre Archivo del Inform',.T.},{'Report File Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'01',.T.},{'NRH_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'02',.T.},{'NRH_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód despesa',.T.},{'Cod gasto',.T.},{'Expense Code',.T.},{'',.T.},{"ExistChav('NRH',M->NRH_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRH","NRH_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'03',.T.},{'NRH_PCORRE',.T.},{'N',.T.},{4,.T.},{0,.T.},{'% Correção',.T.},{'% Correccion',.T.},{'Adjust. %',.T.},{'Percentual de Correção',.T.},{'Porcentaje de Correccion',.T.},{'Adjustment Percentage',.T.},{'@E 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'04',.T.},{'NRH_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'05',.T.},{'NRH_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc do Tipo de despesa',.T.},{'Desc de Tipo de gasto',.T.},{'Expense Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'06',.T.},{'NRH_COBRAR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Cob Padrão',.T.},{'Cob Estand',.T.},{'Chrg Stand.',.T.},{'Cobrar Padrão No Cliente',.T.},{'Cobrar Estandar Cliente',.T.},{'Charges Standard in Cust.',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'07',.T.},{'NRH_LOCALI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Usa localid',.T.},{'Usa localid',.T.},{'Uses Loc.',.T.},{'Utiliza Localidade',.T.},{'Utiliza Localidad',.T.},{'Uses Location',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'08',.T.},{'NRH_VALORU',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr unitário',.T.},{'Vlr unitario',.T.},{'Unit Vl.',.T.},{'Valor Unitário Da despesa',.T.},{'Valor Unitario del gasto',.T.},{'Expense Unit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRH',.T.},{'09',.T.},{'NRH_CCONTA',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cta Contábil',.T.},{'Cta Contable',.T.},{'Ledg.Acct.',.T.},{'Conta Contábil',.T.},{'Cuenta contable',.T.},{'Ledger Account',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'CT1',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'Vazio().Or.ExistCpo("CT1",M-> NRH_CCONTA,1)',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'01',.T.},{'NRI_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'02',.T.},{'NRI_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód da originacão',.T.},{'Cod del origen',.T.},{'Origin Code',.T.},{'',.T.},{"ExistChav('NRI',M->NRI_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NRI","NRI_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'03',.T.},{'NRI_INCSOC',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Somente Sóc?',.T.},{'¿Solo Socio?',.T.},{'Only Prtnr',.T.},{'Incluir somente socio?',.T.},{'¿Incluir solamente socio?',.T.},{'Adds only partner?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'04',.T.},{'NRI_OBRIGA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Obrigatório?',.T.},{'¿Obligatorio',.T.},{'Mandatory?',.T.},{'Orig Obrigatória?',.T.},{'¿Orig Obligatoria?',.T.},{'Mandatory Origin?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'05',.T.},{'NRI_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição da originação',.T.},{'Descripcion del origen',.T.},{'Origin Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'06',.T.},{'NRI_PRAZOV',.T.},{'N',.T.},{5,.T.},{0,.T.},{'Prazo Valid',.T.},{'Plazo Valide',.T.},{'Due Date',.T.},{'Prazo de Validade',.T.},{'Plazo de Validez',.T.},{'Due Date',.T.},{'@E 9,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'07',.T.},{'NRI_SOMAOR',.T.},{'N',.T.},{6,.T.},{2,.T.},{'Soma da Orig',.T.},{'Suma Orig',.T.},{'Origin Sum',.T.},{'Soma Da Originação',.T.},{'Suma Del Origen',.T.},{'Origin Sum',.T.},{'@E 999.99%',.T.},{'FwFldGet("NRI_SOMAOR") <=100.And.Positivo()',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'08',.T.},{'NRI_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo de Originação',.T.},{'Tipo de Origen',.T.},{'Origin Type',.T.},{'',.T.},{"Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Cliente;2=Caso;3=Ambos',.T.},{'1=Cliente;2=Caso;3=Ambos',.T.},{'1=Customer; 2=Case; 3=Both',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRI',.T.},{'09',.T.},{'NRI_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{"Pertence('12')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRJ',.T.},{'01',.T.},{'NRJ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRJ',.T.},{'02',.T.},{'NRJ_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód do Relatório',.T.},{'Cod del Informe',.T.},{'Report Code',.T.},{'',.T.},{"ExistChav('NRJ',M->NRJ_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NRJ","NRJ_COD")',.T.},{'',.T.},{1,.T.},{Chr(131) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRJ',.T.},{'03',.T.},{'NRJ_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc relat',.T.},{'Desc inform',.T.},{'Rep. Desc.',.T.},{'Desc do Relatório',.T.},{'Desc del Informe',.T.},{'Report Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRJ',.T.},{'04',.T.},{'NRJ_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRJ',.T.},{'05',.T.},{'NRJ_ARQ',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Nome Arq',.T.},{'Nomb Arch',.T.},{'File Name',.T.},{'Nome Arq',.T.},{'Nombre Arch.',.T.},{'File Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRK',.T.},{'01',.T.},{'NRK_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRK',.T.},{'02',.T.},{'NRK_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód da tabela de servic',.T.},{'Cod de la tabla de servic',.T.},{'Service Table Code',.T.},{'',.T.},{"ExistChav('NRK',M->NRK_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRK","NRK_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRK',.T.},{'03',.T.},{'NRK_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc tab de serviços',.T.},{'Desc tab de servicios',.T.},{'Service Table Desc.',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'01',.T.},{'NRL_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'02',.T.},{'NRL_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód da subárea juríidica',.T.},{'Cod del subarea juridic',.T.},{'Legal Subsegment Code',.T.},{'',.T.},{"ExistChav('NRL',M->NRL_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'03',.T.},{'NRL_CAREA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód área',.T.},{'Cod area',.T.},{'Segment Code',.T.},{'Cód da área jurídica',.T.},{'Cod del area juridica',.T.},{'Legal Segment Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRB' + SIMPLES + ', M->NRL_CAREA, 1) .AND. (Posicione(' + DUPLAS  + 'NRB' + DUPLAS  + ', 1, XFILIAL(' + DUPLAS  + 'NRB' + DUPLAS  + ') + M->NRL_CAREA, ' + DUPLAS  + 'NRB_ATIVO' + DUPLAS  + ') == ' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'04',.T.},{'NRL_DAREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc área',.T.},{'Desc area',.T.},{'Segment Desc',.T.},{'Descrição área jurídica',.T.},{'Descripcion area jurid',.T.},{'Legal Segment Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'NRB' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'NRB' + DUPLAS  + ')+NRL->NRL_CAREA,' + DUPLAS  + 'NRB_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRB",1,xFilial("NRB")+NRL->NRL_CAREA,"NRB_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'05',.T.},{'NRL_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc da subárea jurídica',.T.},{'Desc del subarea juridic',.T.},{'Legal Subsegment Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRL',.T.},{'06',.T.},{'NRL_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'01',.T.},{'NRM_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'02',.T.},{'NRM_CTIPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Despesa',.T.},{'Cod gasto',.T.},{'Expense Code',.T.},{'Cod despesa',.T.},{'Cod gasto',.T.},{'Expense Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NRM' + SIMPLES + ',XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+M->NRM_CTIPO,1).AND.ExistCpo(' + SIMPLES + 'NRH' + SIMPLES + ',M->NRM_CTIPO,1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRH',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'037',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'03',.T.},{'NRM_AMINI',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes Inic',.T.},{'Ano-Mes Inic',.T.},{'St. Year-mon',.T.},{'Ano-mês inicial (yyyy-mm)',.T.},{'Ano-mes inicial (yyyy-mm)',.T.},{'Start Year-month(yyyy-mm)',.T.},{'@R 9999-99',.T.},{'JHISTVMIni("NRM")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'04',.T.},{'NRM_AMFIM',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Ano-Mes Fim',.T.},{'Ano-Mes Fin',.T.},{'End Year-mon',.T.},{'Ano-mes final (yyyy-mm)',.T.},{'Ano-mes final (yyyy-mm)',.T.},{'End Year-month(yyyy-mm)',.T.},{'@R 9999-99',.T.},{'JHISTVMFim("NRM")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'!Empty(FwFldGet("NRM_AMINI"))',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'05',.T.},{'NRM_DTIPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc despesa',.T.},{'Desc gastos',.T.},{'Expense Desc',.T.},{'Desc do Tipo de despesa',.T.},{'Desc del Tipo de gasto',.T.},{'Expense Type Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI, GETADVFVAL(' + DUPLAS  + 'NRH' + DUPLAS  + ',' + DUPLAS  + 'NRH_DESC' + DUPLAS  + ', XFILIAL(' + DUPLAS  + 'NRH' + DUPLAS  + ')+NRM->NRM_CTIPO),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'GETADVFVAL("NRH","NRH_DESC", xFilial("NRH")+NRM->NRM_CTIPO)',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'06',.T.},{'NRM_PCORRE',.T.},{'N',.T.},{16,.T.},{0,.T.},{'% Correcao',.T.},{'% Correccion',.T.},{'Adjust. %',.T.},{'Percentual de Correcao',.T.},{'Porcentaje de Correccion',.T.},{'Adjustment Percentage',.T.},{'@E 999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRM',.T.},{'07',.T.},{'NRM_VALORU',.T.},{'N',.T.},{16,.T.},{2,.T.},{'Vlr unitario',.T.},{'Vlr unitario',.T.},{'Unit Value',.T.},{'Valor Unitario Da despesa',.T.},{'Valor Unitario Del gasto',.T.},{'Expense Unit Value',.T.},{'@E 9,999,999,999,999.99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'01',.T.},{'NRN_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'02',.T.},{'NRN_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Cód da categoria',.T.},{'Cod de la categoria',.T.},{'Category Code',.T.},{'',.T.},{"ExistChav('NRN',M->NRN_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'03',.T.},{'NRN_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Desc da categoria',.T.},{'Desc de la categoria',.T.},{'Category Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'04',.T.},{'NRN_META',.T.},{'N',.T.},{16,.T.},{0,.T.},{'Meta padrão',.T.},{'Meta estanda',.T.},{'Default Goal',.T.},{'Meta - Business Plan',.T.},{'Meta - Business Plan',.T.},{'Goal - Business Plan',.T.},{'@E 9,999,999,999,999,999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'05',.T.},{'NRN_ASSINA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Assina Fatur',.T.},{'Firma Factur',.T.},{'Inv. Issue',.T.},{'Categoria assina fatura?',.T.},{'¿Categoria firma factura?',.T.},{'Invoice Issue Category?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'06',.T.},{'NRN_ATIVO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'Ativo?',.T.},{'¿Activo?',.T.},{'Active?',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRN',.T.},{'07',.T.},{'NRN_RELEVA',.T.},{'N',.T.},{3,.T.},{0,.T.},{'Relevância',.T.},{'Relevancia',.T.},{'Materiality',.T.},{'Relevância para Relatório',.T.},{'Relevancia para Informe',.T.},{'Materiality for Report',.T.},{'@E 999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'01',.T.},{'NRO_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'02',.T.},{'NRO_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do ato processual',.T.},{'Cod acto procesal',.T.},{'Code of law procedure',.T.},{'',.T.},{"ExistChav('NRO',M->NRO_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GetSXENum("NRO","NRO_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'03',.T.},{'NRO_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição ato processual',.T.},{'Descrip. acto procesal',.T.},{'Law procedure descr.',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'04',.T.},{'NRO_TIPO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo',.T.},{'Tipo',.T.},{'Type',.T.},{'Tipo do Ato Processual',.T.},{'Tipo do Acto Procesal',.T.},{'Type of Law Procedure',.T.},{'',.T.},{'Vazio().OR.Pertence("1234")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(146) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Decisao;2=Liminar;3=Recurso;4=Relevante;',.T.},{'1=Decision;2=Fallo;3=Recurso;4=Relevante;',.T.},{'1=Decision;2=Preliminary Court Order;3=Appeal;4=Relevant',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'05',.T.},{'NRO_CFWPAD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Followup',.T.},{'Cod Followup',.T.},{'Cod Followup',.T.},{'Cód modelo de follow-up',.T.},{'Cod modelo de follow-up',.T.},{'Cd of follow-up model',.T.},{'',.T.},{"ExistCpo('NRT',M->NRO_CFWPAD,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRT',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'06',.T.},{'NRO_MINPUB',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Min. Público',.T.},{'Min. Publico',.T.},{'Pub.ProsOff.',.T.},{'Ministério público',.T.},{'Ministerio publico',.T.},{'Public Prosecutor Office',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"2"',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'07',.T.},{'NRO_CFASE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód Fase Pr.',.T.},{'Cod Fase Pr.',.T.},{'Prc.Stg.Code',.T.},{'Código da Fase Processual',.T.},{'Codigo de Fase Procesal',.T.},{'Process Stage Code',.T.},{'',.T.},{"ExistCpo('NQG',M->NRO_CFASE,1).OR.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQG',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'08',.T.},{'NRO_DFASE',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Des Fase Pr.',.T.},{'Des Fase Pr.',.T.},{'Prc.Stg.Desc',.T.},{'Descrição fase processual',.T.},{'Descrip. fase procesal',.T.},{'Process Stage Descript.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NQG',1,xFilial('NQG')+NRO->NRO_CFASE,'NQG_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(254) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQG',1,xFilial('NQG')+NRO->NRO_CFASE,'NQG_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'09',.T.},{'NRO_CCLASS',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Classificac.',.T.},{'Clasificac.',.T.},{'Classificat',.T.},{'Classificacao do ato',.T.},{'Clasificacion del acto',.T.},{'Act Classification',.T.},{'',.T.},{"Vazio().Or.Pertence('123')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Favoravel;2=Desfavoravel;3=Parcialmente Favoravel',.T.},{'1=Favorable;2=Desfavorable;3=Parcialmente Favorable',.T.},{'1=Favorable;2=Disfavorable;3=Partially Favorable',.T.},{'',.T.},{"M->NRO_TIPO == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'10',.T.},{'NRO_CDECIS',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Decisao',.T.},{'Cod Decision',.T.},{'Decision Cod',.T.},{'Codigo da decisao',.T.},{'Codigo de la decision',.T.},{'Decision Code',.T.},{'',.T.},{"Vazio().Or.ExistCpo('NQQ',M->NRO_CDECIS,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQQ',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'S',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"M->NRO_TIPO == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'11',.T.},{'NRO_DDECIS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Decisao',.T.},{'Desc Decisio',.T.},{'Decision Des',.T.},{'Descricao da decisao',.T.},{'Descripcion de decision',.T.},{'Decision Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('NQQ',1,XFILIAL('NQQ')+NRO->NRO_CDECIS,'NQQ_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NQQ',1,xFilial('NQQ')+NRO->NRO_CDECIS,'NQQ_DESC')",.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRO',.T.},{'12',.T.},{'NRO_CSTATL',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Status',.T.},{'Estatus',.T.},{'Status',.T.},{'Status Liminar',.T.},{'Estatus Fallo Preliminar',.T.},{'Liminar Status',.T.},{'',.T.},{'Vazio().Or.Pertence("123")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deferido;2=Revogado;3=Indeferido',.T.},{'1=Deferido;2=Revocado;3=Denegado',.T.},{'1=Deferred;2=Revoked;3=Dismissed',.T.},{'',.T.},{"M->NRO_TIPO == '2'",.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRP',.T.},{'01',.T.},{'NRP_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRP',.T.},{'02',.T.},{'NRP_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código do cargo',.T.},{'Codigo del cargo',.T.},{'Position Code',.T.},{'',.T.},{"ExistChav('NRP',M->NRP_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRP","NRP_COD")',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRP',.T.},{'03',.T.},{'NRP_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do cargo',.T.},{'Descripcion del cargo',.T.},{'Position Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'01',.T.},{'NRQ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal do Sistema',.T.},{'System  Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'02',.T.},{'NRQ_CTIPAS',.T.},{'C',.T.},{10,.T.},{0,.T.},{'Cod Tipo Ass',.T.},{'Cod Tipo Ass',.T.},{'Tp.Subj.Cod',.T.},{'Cod Tipo Assunto Juridico',.T.},{'Cod Tipo Asunto Juridico',.T.},{'Type of Legal Subj.Code',.T.},{'',.T.},{'ExistCpo("SX5","JW"+M->NRQ_CTIPAS)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JW',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'035',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'03',.T.},{'NRQ_DTIPAS',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Tipo As',.T.},{'Desc Tipo As',.T.},{'Tp.Sub.Desc.',.T.},{'Descricao Tipo Assunto',.T.},{'Descripcion Tipo Asunto',.T.},{'Type of Subject Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'Tabela( ' + DUPLAS  + 'JW' + DUPLAS  + ', FwFldGet(' + SIMPLES + 'NRQ_CTIPAS' + SIMPLES + '), .F. )',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("SX5",1,xFilial("SX5")+"JW"+NRQ->NRQ_CTIPAS,"X5_DESCRI")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'04',.T.},{'NRQ_CAREA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Area Jur',.T.},{'Cod Area Jur',.T.},{'Lg.Area Cod',.T.},{'Codigo Area Juridica',.T.},{'Codigo Area Juridica',.T.},{'Legal Area Code',.T.},{'',.T.},{"ExistCpo('NRB',M->NRQ_CAREA,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRB',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'05',.T.},{'NRQ_DAREA',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Area',.T.},{'Desc Area',.T.},{'Area Desc.',.T.},{'Descricao Area Juridica',.T.},{'Descripcion Area Juridica',.T.},{'Legal Area Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,Posicione('NRB',1,xFilial('NRB')+NRQ->NRQ_CAREA,'NRB_DESC'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('NRB',1,xFilial('NRB')+NRQ->NRQ_CAREA,'NRB_DESC')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'06',.T.},{'NRQ_CAMPO',.T.},{'C',.T.},{12,.T.},{0,.T.},{'Nome Campo',.T.},{'Nombre Campo',.T.},{'Field Name',.T.},{'Nome do Campo do Titulo',.T.},{'Nombre Campo del Titulo',.T.},{'Title Field Name',.T.},{'',.T.},{'JurExistSX3(M->NRQ_CAMPO).AND.ExistChav("NRQ",M->NRQ_CTIPAS+M->NRQ_CAREA+M->NRQ_CAMPO,2)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'JUSX3D',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'07',.T.},{'NRQ_DCAMPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Campo',.T.},{'Desc Campo',.T.},{'Field Desc.',.T.},{'Descricao do Campo',.T.},{'Descripcion del Campo',.T.},{'Field Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IIf( !Inclui, RetTitle(M->NRQ_CAMPO),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'RetTitle(NRQ->NRQ_CAMPO)',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'08',.T.},{'NRQ_ABREV',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Abreviar?',.T.},{'¿Abreviar?',.T.},{'Summarize',.T.},{'Abreviar Campo?',.T.},{'¿Abreviar Campo?',.T.},{'Summarize Field',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'2',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes;2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'09',.T.},{'NRQ_QTDCAR',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Qtd Caracter',.T.},{'Ctd Caracte',.T.},{'Character No',.T.},{'Quantidade de Caracteres',.T.},{'Cantidad de Caracteres',.T.},{'Character Number',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NRQ_ABREV') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'10',.T.},{'NRQ_SEPARA',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Separador',.T.},{'Separador',.T.},{'Separator',.T.},{'Separador entre campos',.T.},{'Separador entre campos',.T.},{'Separator between fields',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRQ',.T.},{'11',.T.},{'NRQ_POSICA',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Posicao',.T.},{'Posicion',.T.},{'Status',.T.},{'Posicao do Campo',.T.},{'Posicion del Campo',.T.},{'Field Status',.T.},{'@9',.T.},{'ExistChav("NRQ",M->NRQ_CTIPAS+M->NRQ_CAREA+M->NRQ_POSICA,2)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRR',.T.},{'01',.T.},{'NRR_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRR',.T.},{'02',.T.},{'NRR_CFOLWP',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cód Modelo',.T.},{'Cod Modelo',.T.},{'Model Code',.T.},{'Código Modelo Follow-up',.T.},{'Codigo Modelo Follow-up',.T.},{'Follow-up Model Code',.T.},{'',.T.},{"ExistCpo('NRT',M->NRR_CFOLWP,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRR',.T.},{'03',.T.},{'NRR_SIGLA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Sigla part',.T.},{'Sigla part',.T.},{'ParticAcrnm',.T.},{'Sigla do Participante',.T.},{'Sigla del participante',.T.},{'Participator Acronym',.T.},{'',.T.},{'Vazio().OR.(ExistCpo(' + DUPLAS  + 'RD0' + DUPLAS  + ',FWFLDGET(' + DUPLAS  + 'NRR_SIGLA' + DUPLAS  + '),9).AND.Posicione(' + SIMPLES + 'RD0' + SIMPLES + ',9,xFilial(' + SIMPLES + 'RD0' + SIMPLES + ')+M->NRR_SIGLA,' + SIMPLES + 'RD0_TPJUR' + SIMPLES + ')==' + DUPLAS  + '1' + DUPLAS  + ')',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NRR->NRR_CPART,'RD0_SIGLA'),'')",.T.},{'RD0ATV',.T.},{1,.T.},{Chr(133) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NRR->NRR_CPART,'RD0_SIGLA')",.T.},{'073',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRR',.T.},{'04',.T.},{'NRR_CPART',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cód Particip',.T.},{'Cod Particip',.T.},{'Part. Code',.T.},{'Código Participante',.T.},{'Codigo Participante',.T.},{'Participant Code',.T.},{'',.T.},{"ExistCpo('RD0',M->NRR_CPART,1).AND.JURRD0('NRRDETAIL','NRR_CPART','1')",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'RD0ATV',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRR',.T.},{'05',.T.},{'NRR_DADVOG',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nome Part',.T.},{'Nombre Part',.T.},{'Part. Name',.T.},{'Nome Participante',.T.},{'Nombre Participante',.T.},{'Participant Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"IF(!INCLUI,POSICIONE('RD0',1,XFILIAL('RD0')+NRR->NRR_CPART,'RD0_NOME'),'')",.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"Posicione('RD0',1,xFilial('RD0')+NRR->NRR_CPART,'RD0_NOME')",.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRS',.T.},{'01',.T.},{'NRS_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRS',.T.},{'02',.T.},{'NRS_CADVPC',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cód AdvgPC',.T.},{'Cod AbgPC',.T.},{'CP Attorn Cd',.T.},{'Cód Advg Parte Contraria',.T.},{'Cod Abg Parte Contraria',.T.},{'Contrary Party Attorn. Cd',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRS","NRS_CADVPC")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRS',.T.},{'03',.T.},{'NRS_DADVPC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc AdvgPC',.T.},{'Desc AbgPC',.T.},{'CPAttorn Des',.T.},{'Desc Advg Parte Contraria',.T.},{'Desc Abg Parte Contrari',.T.},{'Contrary Party Attorn. De',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'01',.T.},{'NRT_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'System Branch',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'02',.T.},{'NRT_COD',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Modelo Follow-up',.T.},{'Codigo Modelo Follow-up',.T.},{'Follow-up Model Code',.T.},{'',.T.},{"ExistChav('NRT',M->NRT_COD,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRT","NRT_COD")',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'03',.T.},{'NRT_TIPOGF',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Gera Fw',.T.},{'Tipo Gera Fw',.T.},{'Fw.Gen.Tp.',.T.},{'Tipo Geracao de Follow-up',.T.},{'Tipo Generacion Follow-up',.T.},{'Follow-up Gen.Type',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'"1"',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Automatico;2=Intervencao do Usuario',.T.},{'1=Automatico;2=Intervencion del Usuario',.T.},{'1=Automatic;2=User Interv.',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'04',.T.},{'NRT_CTIPOF',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Cod Tipo Fwp',.T.},{'Cod Tipo Fwp',.T.},{'Fw.Tp.Code',.T.},{'Codigo Tipo de Follow-up',.T.},{'Codigo Tipo de Follow-up',.T.},{'Follow-up Type Code',.T.},{'',.T.},{"ExistCpo('NQS',M->NRT_CTIPOF,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQS',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'05',.T.},{'NRT_DTIPOF',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Des Tipo Fwp',.T.},{'Des Tipo Fwp',.T.},{'Fw.Tp.Desc.',.T.},{'Descricao Tipo Follow-up',.T.},{'Descripcion Tipo Follow-u',.T.},{'Follow-up Type Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQS' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQS' + DUPLAS  + ')+NRT->NRT_CTIPOF,' + DUPLAS  + 'NQS_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQS",1,xFilial("NQS")+NRT->NRT_CTIPOF,"NQS_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'06',.T.},{'NRT_DATAT',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Tipo Data',.T.},{'Tipo Data',.T.},{'Tp.Date',.T.},{'Tipo Data',.T.},{'Tipo Fecha',.T.},{'Type Date',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Retroativa;2=Futura',.T.},{'1=Retroactiva;2=Futura',.T.},{'1=Retroactive;2=Future',.T.},{'',.T.},{"FwFldGet('NRT_TIPOGF') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'07',.T.},{'NRT_QTDED',.T.},{'N',.T.},{4,.T.},{0,.T.},{'Qtde Dias',.T.},{'Ctd Dias',.T.},{'No.of Days',.T.},{'Quantidade de Dias',.T.},{'Cantidad de Dias',.T.},{'Number of Days',.T.},{'@E 9999',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{"FwFldGet('NRT_TIPOGF') == '1'",.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'08',.T.},{'NRT_HORAF',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Hora Fw',.T.},{'Hora Fw',.T.},{'Fw.Hours',.T.},{'Hora Follow-up',.T.},{'Hora Follow-up',.T.},{'Follow-up Hours',.T.},{'99:99',.T.},{'If( Val(StrTran(M->NRT_HORAF,":","")) == 0, .T., AtVldHora(M->NRT_HORAF) )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'09',.T.},{'NRT_DURACA',.T.},{'C',.T.},{5,.T.},{0,.T.},{'Duracao Fw',.T.},{'Duracion Fw',.T.},{'Fw.Dur.',.T.},{'Duracao Follow-up',.T.},{'Duracion Follow-up',.T.},{'Follow-up Duration',.T.},{'99:99',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'10',.T.},{'NRT_CPREPO',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cod Prepo',.T.},{'Cod Represen',.T.},{'Rep.Code',.T.},{'Codigo Preposto',.T.},{'Codigo Representante',.T.},{'Representative Code',.T.},{'',.T.},{"ExistCpo('NQM',M->NRT_CPREPO,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQM',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'11',.T.},{'NRT_DPREPO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Prepo',.T.},{'Desc Repres',.T.},{'Rep.Desc.',.T.},{'Descricao Preposto',.T.},{'Descripcin representante',.T.},{'Representative Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQM' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQM' + DUPLAS  + ')+NRT->NRT_CPREPO,' + DUPLAS  + 'NQM_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQM",1,xFilial("NQM")+NRT->NRT_CPREPO,"NQM_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'12',.T.},{'NRT_CADVGC',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Advogado',.T.},{'Cod Abogado',.T.},{'Lawyer Cd.',.T.},{'Codigo Advogado',.T.},{'Codigo Abogado',.T.},{'Lawyer Code',.T.},{'999999',.T.},{"ExistCpo('SU5',M->NRT_CADVGC,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'SU5',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'13',.T.},{'NRT_DADVGC',.T.},{'C',.T.},{30,.T.},{0,.T.},{'Nom Advogado',.T.},{'Nom Abogado',.T.},{'Lawyer Nm.',.T.},{'Nome Advogado',.T.},{'Nombre abogado',.T.},{'Lawyer Name',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE(' + DUPLAS  + 'SU5' + DUPLAS  + ',1,XFILIAL(' + DUPLAS  + 'SU5' + DUPLAS  + ')+NRT->NRT_CADVGC,' + DUPLAS  + 'U5_CONTAT' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'POSICIONE("SU5",1,XFILIAL("SU5")+NRT->NRT_CADVGC,"U5_CONTAT")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'14',.T.},{'NRT_CRESUL',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Result',.T.},{'Cod Result',.T.},{'Result Cod.',.T.},{'Cod Resultado Follow-up',.T.},{'Cod Resultado Follow-up',.T.},{'Follow-up Result Code',.T.},{'',.T.},{"ExistCpo('NQN',M->NRT_CRESUL,1)",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQN',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'15',.T.},{'NRT_DRESUL',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Result',.T.},{'Desc Result',.T.},{'Result Desc.',.T.},{'Desc Resultado Follow-up',.T.},{'Desc Resultado Follow-up',.T.},{'Follow-up Result Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQN' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQN' + DUPLAS  + ')+NRT->NRT_CRESUL,' + DUPLAS  + 'NQN_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQN",1,xFilial("NQN")+NRT->NRT_CRESUL,"NQN_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'16',.T.},{'NRT_CSUATO',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Sug Ato',.T.},{'Cod Sug Acto',.T.},{'Act Sug.Code',.T.},{'Codigo Sugestao Ato',.T.},{'Codigo Sugerencia Acto',.T.},{'Act Suggestion Code',.T.},{'',.T.},{"ExistCpo('NRO',M->NRT_CSUATO,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRO',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'17',.T.},{'NRT_DSUATO',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Sug Ato',.T.},{'Desc Sug Act',.T.},{'Act Sug.Desc',.T.},{'Descricao Sugestao Ato',.T.},{'Descrip.Sugerencia Acto',.T.},{'Act Suggestion Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NRO' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NRO' + DUPLAS  + ')+NRT->NRT_CSUATO,' + DUPLAS  + 'NRO_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRO",1,xFilial("NRO")+NRT->NRT_CSUATO,"NRO_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'18',.T.},{'NRT_CFASE',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Cod Fase',.T.},{'Cod Etapa',.T.},{'Phase Cod.',.T.},{'Codigo Fase do Follow-up',.T.},{'Codigo Etapa Follow-up',.T.},{'Follow-up Phase Code',.T.},{'',.T.},{"ExistCpo('NQG',M->NRT_CFASE,1).Or.Vazio()",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NQG',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'19',.T.},{'NRT_DFASE',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Desc Fase',.T.},{'Desc Etapa',.T.},{'Phase Desc.',.T.},{'Descricao Fase Follow-up',.T.},{'Descrip. Etapa Follow-up',.T.},{'Follow-up Phase Desc.',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,Posicione(' + DUPLAS  + 'NQG' + DUPLAS  + ',1,xFilial(' + DUPLAS  + 'NQG' + DUPLAS  + ')+NRT->NRT_CFASE,' + DUPLAS  + 'NQG_DESC' + DUPLAS  + '),' + SIMPLES + '' + SIMPLES + ')',.T.},{'',.T.},{1,.T.},{Chr(142) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NQG",1,xFilial("NQG")+NRT->NRT_CFASE,"NQG_DESC")',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'20',.T.},{'NRT_SUGDES',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Sugere Desc',.T.},{'Sugere Desc',.T.},{'Desc.Sugs.',.T.},{'Sugere Descricao',.T.},{'Sugere Descripcion',.T.},{'Description Sugestion',.T.},{'',.T.},{'Pertence("12")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Andamento;2=Follow-up',.T.},{'1=En proceso;2=Follow-up',.T.},{'1=In process;2=Follow-up',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRT',.T.},{'21',.T.},{'NRT_DESC',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'01',.T.},{'NRU_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'02',.T.},{'NRU_EMAILR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'E-Mail Reg.',.T.},{'E-Mail Reg.',.T.},{'Reg. E-mail',.T.},{'E-Mail Registrado',.T.},{'E-Mail Registrado',.T.},{'Registered E-mail',.T.},{'',.T.},{"Pertence( '1234' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sem Registro;2=Padrao Com Banner RPost;3=Oculto Sem Banner RPost;4=Resposta Registrada',.T.},{'1=Sin Registro;2=Estandar Con Banner RPost;3=Oculto Sin Banner RPost;4=Respuesta Registrada',.T.},{'1=Without Registration; 2=Default with RPost Banner; 3=Hidden without RPost Banner; 4=Registered Reply',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'03',.T.},{'NRU_CORPO',.T.},{'M',.T.},{10,.T.},{0,.T.},{'Corpo E-Mail',.T.},{'Cuerpo E-Mai',.T.},{'E-mail Body',.T.},{'Corpo E-Mail',.T.},{'Cuerpo E-Mail',.T.},{'E-mail Body',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'04',.T.},{'NRU_COD',.T.},{'C',.T.},{3,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Codigo de Configuracao',.T.},{'Codigo de Configuracion',.T.},{'Configuration Code',.T.},{'',.T.},{"ExistChav( 'NRU', M->NRU_COD, 1 )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GetSXENum( 'NRU', 'NRU_COD' )",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'05',.T.},{'NRU_DESC',.T.},{'C',.T.},{50,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descricao da Configuracao',.T.},{'Descripcion de la Config.',.T.},{'Configuration Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'06',.T.},{'NRU_CC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Cópia',.T.},{'Copia',.T.},{'Copy',.T.},{'Cópia',.T.},{'Copia',.T.},{'Copy',.T.},{'',.T.},{'Vazio() .Or. JURVEMAIL( M->NRU_CC )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'07',.T.},{'NRU_CCO',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Cópia Oculta',.T.},{'Copia Oculta',.T.},{'BCC',.T.},{'Cópia Oculta',.T.},{'Copia Oculta',.T.},{'Blind Carbon Copy',.T.},{'',.T.},{'Vazio() .Or. JURVEMAIL( M->NRU_CCO )',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'08',.T.},{'NRU_FRMPGO',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Forma Pagto',.T.},{'Forma Pago',.T.},{'Paym. Term',.T.},{'Forma de Pagamento',.T.},{'Forma de Pago',.T.},{'Payment Term',.T.},{'',.T.},{"Pertence( '12' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Deposito Bancario;2=Boleto Bancario',.T.},{'1=Deposito Bancario;2=Boleta Bancaria',.T.},{'1=Bank Deposit; 2=Bank Bill',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'09',.T.},{'NRU_ATIVA',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Ativa',.T.},{'Activa',.T.},{'Activates',.T.},{'Ativa',.T.},{'Activa',.T.},{'Activates',.T.},{'',.T.},{"Pertence( '12' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'10',.T.},{'NRU_CONLEI',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Conf.Leitura',.T.},{'Conf.Lectura',.T.},{'Read. Conf.',.T.},{'Confirmacao de Leitura',.T.},{'Confirmacion de Lectura',.T.},{'Reading Confirmation',.T.},{'',.T.},{"Pertence( '12' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Sim;2=Nao',.T.},{'1=Si;2=No',.T.},{'1=Yes; 2=No',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRU',.T.},{'11',.T.},{'NRU_PRIOR',.T.},{'C',.T.},{1,.T.},{0,.T.},{'Prioridade',.T.},{'Prioridad',.T.},{'Priority',.T.},{'Prioridade',.T.},{'Prioridad',.T.},{'Priority',.T.},{'',.T.},{"Pertence( '123' )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{"'1'",.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'1=Normal;2=Alta;3=Baixa',.T.},{'1=Normal;2=Alta;3=Baja',.T.},{'1=Normal; 2=High; 3=Low',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRV',.T.},{'01',.T.},{'NRV_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'Branch do Sistema',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRV',.T.},{'02',.T.},{'NRV_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Stand. cd',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling doc. standard cd',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRV_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRV',.T.},{'03',.T.},{'NRV_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código categ',.T.},{'Cod categ',.T.},{'Categ. cd',.T.},{'Código Categoria',.T.},{'Codigo de la categoria',.T.},{'Category code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{"GETSXENUM( 'NRV', 'NRV_COD' )",.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRV',.T.},{'04',.T.},{'NRV_CCATE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Categ',.T.},{'Cod Categ',.T.},{'Categ. Code',.T.},{'Código da Categoria',.T.},{'Codigo de Categoria',.T.},{'Category Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRV',.T.},{'05',.T.},{'NRV_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc categ',.T.},{'Desc categ',.T.},{'Categ. desc.',.T.},{'Descição categoria',.T.},{'Descripcion categoria',.T.},{'Category description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRW',.T.},{'01',.T.},{'NRW_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRW',.T.},{'02',.T.},{'NRW_COD',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Código',.T.},{'Código',.T.},{'Code',.T.},{'Código do documento',.T.},{'Codigo del documento',.T.},{'Document Code',.T.},{'',.T.},{"ExistChav('NRW', M->NRW_COD, 1 )",.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRW',.T.},{'03',.T.},{'NRW_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição do documento',.T.},{'Descripcion del documento',.T.},{'Document Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRX',.T.},{'01',.T.},{'NRX_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRX',.T.},{'02',.T.},{'NRX_COD',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'',.T.},{'ExistChav(' + SIMPLES + 'NRX' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRX_COD' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRX',.T.},{'03',.T.},{'NRX_DESC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'Descrição',.T.},{'Descripcion',.T.},{'Description',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRX',.T.},{'04',.T.},{'NRX_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Stand. Code',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estand ebilling',.T.},{'Ebilling Standard Doc Cd.',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRX_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'S',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRX',.T.},{'05',.T.},{'NRX_DDOC',.T.},{'C',.T.},{100,.T.},{0,.T.},{'Desc padrão',.T.},{'Desc estand',.T.},{'Stand. Desc.',.T.},{'Desc doc padrão ebilling',.T.},{'Desc doc estandar ebillin',.T.},{'Ebilling Standard Doc Des',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'IF(!INCLUI,POSICIONE("NRW",1,XFILIAL("NRW")+NRX->NRX_CDOC,"NRW_DESC"),"")',.T.},{'',.T.},{1,.T.},{Chr(154) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'V',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'Posicione("NRW",1,xFilial("NRW")+NRX->NRX_CDOC,"NRW_DESC")',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRY',.T.},{'01',.T.},{'NRY_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRY',.T.},{'02',.T.},{'NRY_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod estandar',.T.},{'Default Cd',.T.},{'Cód doc padrão ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling Default Doc Code',.T.},{'',.T.},{'ExistCpo(' + SIMPLES + 'NRW' + SIMPLES + ',FwfldGet(' + DUPLAS  + 'NRY_CDOC' + DUPLAS  + '),1)',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'INCLUI',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRY',.T.},{'03',.T.},{'NRY_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRY","NRY_COD")',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRY',.T.},{'04',.T.},{'NRY_CFASE',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Fase',.T.},{'Cod Fase',.T.},{'Phase Code',.T.},{'Código da Fase',.T.},{'Codigo de la Fase',.T.},{'Phase Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRY',.T.},{'05',.T.},{'NRY_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc fase',.T.},{'Desc fase',.T.},{'Phase Desc.',.T.},{'Descrição da fase',.T.},{'Descripcion de la fase',.T.},{'Phase Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'01',.T.},{'NRZ_FILIAL',.T.},{'C',.T.},{8,.T.},{0,.T.},{'Filial',.T.},{'Sucursal',.T.},{'Branch',.T.},{'Filial do Sistema',.T.},{'Sucursal del Sistema',.T.},{'System Branch',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(128) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'033',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'02',.T.},{'NRZ_CDOC',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód padrão',.T.},{'Cod Estandar',.T.},{'Default Cd',.T.},{'Cód doc padrao ebilling',.T.},{'Cod doc estandar ebilling',.T.},{'Ebilling Default Doc Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'NRW',.T.},{1,.T.},{Chr(158) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'03',.T.},{'NRZ_CFASE',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Cód fase',.T.},{'Cod fase',.T.},{'Phase Code',.T.},{'Código da fase',.T.},{'Codigo de la fase',.T.},{'Phase Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(150) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'04',.T.},{'NRZ_COD',.T.},{'C',.T.},{4,.T.},{0,.T.},{'Código',.T.},{'Codigo',.T.},{'Code',.T.},{'Código Sequencial',.T.},{'Codigo Secuencial',.T.},{'Sequential Code',.T.},{'',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'GETSXENUM("NRZ","NRZ_COD")',.T.},{'',.T.},{1,.T.},{Chr(151) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'05',.T.},{'NRZ_CTAREF',.T.},{'C',.T.},{20,.T.},{0,.T.},{'Cód Tarefa',.T.},{'Cod Tarea',.T.},{'Task Code',.T.},{'Código Tarefa',.T.},{'Codigo Tarea',.T.},{'Task Code',.T.},{'',.T.},{'JA057CHAV("NRZ_CTAREF")',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(159) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'N',.T.},{'',.T.}} )
aAdd( aSX3, {{'NRZ',.T.},{'06',.T.},{'NRZ_DESC',.T.},{'C',.T.},{200,.T.},{0,.T.},{'Desc tarefa',.T.},{'Desc tarea',.T.},{'Task Desc.',.T.},{'Descrição da tarefa',.T.},{'Descripcion de la tarea',.T.},{'Task Description',.T.},{'@S100',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(147) + Chr(192),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'A',.T.},{'R',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'',.T.}} )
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

aAdd( aSIX, {'NQ0','1','NQ0_FILIAL+NQ0_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ0','2','NQ0_FILIAL+NQ0_TABELA','Tabela','Tabla','Table','S','','','S'} )
aAdd( aSIX, {'NQ0','3','NQ0_FILIAL+NQ0_APELID','Apelido','Apodo','Nickname','S','','','N'} )
aAdd( aSIX, {'NQ1','1','NQ1_FILIAL+NQ1_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ1','2','NQ1_FILIAL+NQ1_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQ2','1','NQ2_FILIAL+NQ2_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ2','2','NQ2_FILIAL+NQ2_TABELA','Tabela','Tabla','Table','S','','','N'} )
aAdd( aSIX, {'NQ2','3','NQ2_FILIAL+NQ2_APELID','Apelido','Sobrenombre','Nickname','S','','','N'} )
aAdd( aSIX, {'NQ3','1','NQ3_FILIAL+NQ3_FILORI+NQ3_CAJURI+NQ3_CUSER+NQ3_SECAO','Filial Orig.+Cod Ass Jur+Cod Usuario+Núm Sessão','Filial Orig.+Cod As Jur+Cod Usuario+Num Sesion','Filial Orig.+Cod As Jur+Cod Usuario+Num Sesion','S','','','S'	} )
aAdd( aSIX, {'NQ3','2','NQ3_FILIAL+NQ3_FILORI+NQ3_CUSER+NQ3_SECAO','Filial Orig.+Cód Usuário+Núm Sessão','Filial Orig.+Cod Usuario+Num Sesion','Filial Orig.+Cod Usuario+Num Sesion','S','','','S' } )
aAdd( aSIX, {'NQ3','3','NQ3_FILIAL+NQ3_CUSER+NQ3_SECAO','Cód Usuário+Núm Sessão','Cod Usuario+Num Sesion','User Cd+Num Sesion','S','','','S'} )
aAdd( aSIX, {'NQ4','1','NQ4_FILIAL+NQ4_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ4','2','NQ4_FILIAL+NQ4_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQ5','1','NQ5_FILIAL+NQ5_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ5','2','NQ5_FILIAL+NQ5_CTPASJ','Cód Tipo','Cod Tipo','Type Code','S','','','S'} )
aAdd( aSIX, {'NQ6','1','NQ6_FILIAL+NQ6_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ6','2','NQ6_FILIAL+NQ6_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQ7','1','NQ7_FILIAL+NQ7_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ7','2','NQ7_FILIAL+NQ7_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQ8','1','NQ8_FILIAL+NQ8_CCONFG','Cód Config','Cod Config','Conf Code','S','','','N'} )
aAdd( aSIX, {'NQ9','1','NQ9_FILIAL+NQ9_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQ9','2','NQ9_FILIAL+NQ9_DESC','Desc Campo','Desc Campo','Field Desc.','S','','','S'} )
aAdd( aSIX, {'NQA','1','NQA_FILIAL+NQA_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQA','2','NQA_FILIAL+NQA_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQB','1','NQB_FILIAL+NQB_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQB','2','NQB_FILIAL+NQB_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQC','1','NQC_FILIAL+NQC_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQC','2','NQC_FILIAL+NQC_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQC','3','NQC_FILIAL+NQC_COD+NQC_INSTAN','Código + Instância','Codigo + Instancia','Code + Instance','S','','','S'} )
aAdd( aSIX, {'NQC','4','NQC_FILIAL+NQC_CCOMAR+NQC_INSTAN','Cód Comarca + Instância','Cod Dist.Jud + Instancia','Jud.Code + Instance','S','','','S'} )
aAdd( aSIX, {'NQD','1','NQD_FILIAL+NQD_CODEQU+DTOS(NQD_DATA)+NQD_HORA','Cod. Equip. + Data + Hora','Cod. Equip. + Fecha + Hora','Equip. Code + Date + Time','S','','','S'} )
aAdd( aSIX, {'NQE','1','NQE_FILIAL+NQE_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQE','2','NQE_FILIAL+NQE_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQE','3','NQE_FILIAL+NQE_CLOC2N+NQE_COD','Cód 2o Nível + Código','Cod 2o Nivel + Codigo','2nd Level Cd + Code','S','','','S'} )
aAdd( aSIX, {'NQF','1','NQF_FILIAL+NQF_CODMDO+DTOS(NQF_DATA)','Cod. Func. + Data','Cod. Empl. + Fecha','Empl. Code + Date','S','','','S'} )
aAdd( aSIX, {'NQG','1','NQG_FILIAL+NQG_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQG','2','NQG_FILIAL+NQG_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQH','1','NQH_FILIAL+NQH_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQH','2','NQH_FILIAL+NQH_NOME','Nome','Nombre','Name','S','','','S'} )
aAdd( aSIX, {'NQI','1','NQI_FILIAL+NQI_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQI','2','NQI_FILIAL+NQI_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQJ','1','NQJ_FILIAL+NQJ_CPEDID+NQJ_COBJET','Cód Pedido + Cód Objeto','Cod Pedido + Cod Objeto','Order Code + Object Code','S','','','S'} )
aAdd( aSIX, {'NQK','1','NQK_FILIAL+NQK_CCONF+NQK_CCAMPO','Cód Conf + Cód Campo','Cod Conf + Cod Campo','Conf Code + Field Code','S','','','S'} )
aAdd( aSIX, {'NQL','1','NQL_FILIAL+NQL_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQL','2','NQL_FILIAL+NQL_NOME','Nome','Nombre','Name','S','','','S'} )
aAdd( aSIX, {'NQM','1','NQM_FILIAL+NQM_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQM','2','NQM_FILIAL+NQM_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQN','1','NQN_FILIAL+NQN_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQN','2','NQN_FILIAL+NQN_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQO','1','NQO_FILIAL+NQO_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQO','2','NQO_FILIAL+NQO_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQP','1','NQP_FILIAL+DTOS(NQP_DATA)+NQP_CODPLU+NQP_SEQ','Data + Pluviometro + Sequencia','Fecha + Pluviometro + Secuencia','Date + Pluviometer + Sequence','S','','','S'} )
aAdd( aSIX, {'NQQ','1','NQQ_FILIAL+NQQ_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQQ','2','NQQ_FILIAL+NQQ_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQR','1','NQR_FILIAL+NQR_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQR','2','NQR_FILIAL+NQR_NOMRPT','Nome Relat','Nombre Infor','Report Name','S','','','S'} )
aAdd( aSIX, {'NQS','1','NQS_FILIAL+NQS_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQS','2','NQS_FILIAL+NQS_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQT','1','NQT_FILIAL+NQT_DOC+NQT_SEQ','Documento + Sequencia','Documento + Secuencia','Document + Sequence','S','','','S'} )
aAdd( aSIX, {'NQU','1','NQU_FILIAL+NQU_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQU','2','NQU_FILIAL+NQU_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQV','1','NQV_FILIAL+NQV_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQV','2','NQV_FILIAL+NQV_CAMPO','Campo','Campo','Field','S','','','N'} )
aAdd( aSIX, {'NQW','1','NQW_FILIAL+NQW_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQW','2','NQW_FILIAL+NQW_DESC','Descricao','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQX','1','NQX_FILIAL+NQX_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQX','2','NQX_FILIAL+NQX_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NQY','1','NQY_FILIAL+NQY_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NQY','2','NQY_FILIAL+NQY_DESC','Desc Config','Desc Config','Config Desc','S','','','S'} )
aAdd( aSIX, {'NQZ','1','NQZ_FILIAL+NQZ_COD','Cod.Imp','Cod.Imp','Imp Code','S','','','S'} )
aAdd( aSIX, {'NQZ','2','NQZ_FILIAL+NQZ_TIPARQ+NQZ_NOMARQ','Tipo Arq. + Nome Arq.','Tipo Arq. + Nombre Arq.','Tp File + Name Arq.','S','','','S'} )
aAdd( aSIX, {'NR0','1','NR0_FILIAL+NR0_CODIMP+NR0_CODSEQ','Cod.Imp + Cod.Seq.Imp.','Cod.Imp + Cod.Sec.Imp.','Imp.Code + Imp.Seq.Code','S','','','N'} )
aAdd( aSIX, {'NR0','2','NR0_FILIAL+NR0_CODIMP+NR0_CAJURI+NR0_NUMPRO','Cod.Imp + Cod.Proc. + Num.Proc.','Cod.Imp + Cod.Proc. + Num.Proc.','Imp.Code + Proc.Code + Proc.Number','S','','','N'} )
aAdd( aSIX, {'NR0','3','NR0_FILIAL+NR0_NUMPRO+DTOS(NR0_DTPUBL)','Num.Proc. + Dt. Public.','Num.Proc. + Fc Public','Proc.Number + Public. Dt.','S','','','N'} )
aAdd( aSIX, {'NR0','4','NR0_FILIAL+NR0_CAJURI+NR0_NUMPRO','Cod.Proc. + Num.Proc.','Cod.Proc. + Num.Proc.','Proc.Code + Proc.Number','S','','','N'} )
aAdd( aSIX, {'NR1','1','NR1_FILIAL+NR1_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR1','2','NR1_FILIAL+NR1_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NR1','3','NR1_FILIAL+NR1_SIGLA','Sigla Idioma','Sigla Idioma','Lang Acronym','S','','','S'} )
aAdd( aSIX, {'NR2','1','NR2_FILIAL+NR2_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR2','2','NR2_FILIAL+NR2_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NR2','3','NR2_FILIAL+NR2_CATPAR+NR2_CIDIOM','Cod Cate Adv + Cód Idioma','Cod Cate Adv + Cod Idioma','Prof Cat Cd + Lang. Code','S','','','S'} )
aAdd( aSIX, {'NR3','1','NR3_FILIAL+NR3_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR3','2','NR3_FILIAL+NR3_CITABE+NR3_CIDIOM','Cód Item Tab + Cód Idioma','Cód Item Tab + Cod Idioma','Fixed It. Tb + Lang. Code','S','','','N'} )
aAdd( aSIX, {'NR4','1','NR4_FILIAL+NR4_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR4','2','NR4_FILIAL+NR4_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NR4','3','NR4_FILIAL+NR4_CTDESP+NR4_CIDIOM','Cod Tip Desp + Cód Idioma','Cod Tip Gast + Cod Idioma','Exp. Tp. Cd. + Lang. Code','S','','','N'} )
aAdd( aSIX, {'NR5','1','NR5_FILIAL+NR5_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR5','2','NR5_FILIAL+NR5_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NR5','3','NR5_FILIAL+NR5_CTATV+NR5_CIDIOM','Cód T Atv + Cód Idioma','Cod T Actv + Cod Idioma','Act. Tp. Cd. + Lang. Code','S','','','N'} )
aAdd( aSIX, {'NR6','1','NR6_FILIAL+NR6_COD','Codigo','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR6','2','NR6_FILIAL+NR6_RAMAL+NR6_CPART','Ramal + Cod Part','Extension + Cod Part','Extension + Part. Code','S','','','S'} )
aAdd( aSIX, {'NR7','1','NR7_FILIAL+NR7_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR7','2','NR7_FILIAL+NR7_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NR8','1','NR8_FILIAL+NR8_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR8','2','NR8_FILIAL+NR8_DESC','Nome Usuário','Nomb Usuario','User Name','S','','','S'} )
aAdd( aSIX, {'NR9','1','NR9_FILIAL+NR9_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NR9','2','NR9_FILIAL+NR9_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRA','1','NRA_FILIAL+NRA_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRA','2','NRA_FILIAL+NRA_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRB','1','NRB_FILIAL+NRB_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRB','2','NRB_FILIAL+NRB_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRC','1','NRC_FILIAL+NRC_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRC','2','NRC_FILIAL+NRC_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRD','1','NRD_FILIAL+NRD_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRD','2','NRD_FILIAL+NRD_DESCH','Des Honor','Des Honor','Fee Desc.','S','','','S'} )
aAdd( aSIX, {'NRE','1','NRE_FILIAL+NRE_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRE','2','NRE_FILIAL+NRE_DESC','Desc Tabela','Desc Tabla','Table Desc.','S','','','S'} )
aAdd( aSIX, {'NRF','1','NRF_FILIAL+NRF_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRF','2','NRF_FILIAL+NRF_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRG','1','NRG_FILIAL+NRG_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRG','2','NRG_FILIAL+NRG_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRH','1','NRH_FILIAL+NRH_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRH','2','NRH_FILIAL+NRH_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRI','1','NRI_FILIAL+NRI_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRI','2','NRI_FILIAL+NRI_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRJ','1','NRJ_FILIAL+NRJ_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRJ','2','NRJ_FILIAL+NRJ_DESC','Desc relat','Desc inform','Rep. Desc.','S','','','S'} )
aAdd( aSIX, {'NRK','1','NRK_FILIAL+NRK_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRK','2','NRK_FILIAL+NRK_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRL','1','NRL_FILIAL+NRL_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRL','2','NRL_FILIAL+NRL_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRM','1','NRM_FILIAL+NRM_CTIPO+NRM_AMINI','Cod Despesa + Ano-Mes Inic','Cod gasto + Ano-Mes Inic','Expense Code + St. Year-mon','S','','','S'} )
aAdd( aSIX, {'NRN','1','NRN_FILIAL+NRN_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRN','2','NRN_FILIAL+NRN_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRO','1','NRO_FILIAL+NRO_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRO','2','NRO_FILIAL+NRO_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRP','1','NRP_FILIAL+NRP_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRP','2','NRP_FILIAL+NRP_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRQ','1','NRQ_CTIPAS+NRQ_CAREA+NRQ_CAMPO','Cod Tipo Ass + Cod Area Jur + Nome Campo','Cod Tipo Ass + Cod Area Jur + Nombre Campo','Tp.Subj.Cod + Lg.Area Cod + Field Name','S','','','S'} )
aAdd( aSIX, {'NRQ','2','NRQ_CTIPAS+NRQ_CAREA+NRQ_POSICA','Cod Tipo Ass + Cod Area Jur + Posicao','Cod Tipo Ass + Cod Area Jur + Posicion','Tp.Subj.Cod + Lg.Area Cod + Status','S','','','S'} )
aAdd( aSIX, {'NRQ','3','NRQ_FILIAL+NRQ_CAREA','Cod Area Jur','Cod Area Jur','Lg.Area Cod','S','','','S'} )
aAdd( aSIX, {'NRR','1','NRR_FILIAL+NRR_CFOLWP+NRR_CPART','Cód Modelo + Cód Particip','Cod Modelo + Cod Particip','Model Code + Part. Code','S','','','S'} )
aAdd( aSIX, {'NRS','1','NRS_FILIAL+NRS_CADVPC','Cód AdvgPC','Cod AbgPC','CP Attorn Cd','S','','','S'} )
aAdd( aSIX, {'NRS','2','NRS_FILIAL+NRS_DADVPC','Desc AdvgPC','Desc AbgPC','CPAttorn Des','S','','','S'} )
aAdd( aSIX, {'NRT','1','NRT_FILIAL+NRT_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRT','2','NRT_FILIAL+NRT_COD+NRT_TIPOGF','Código + Tipo Gera Fw','Codigo + Tipo Gera Fw','Code + Fw.Gen.Tp.','S','','','N'} )
aAdd( aSIX, {'NRU','1','NRU_FILIAL+NRU_COD','Código','Codigo','Code','S','','','S'} )
aAdd( aSIX, {'NRU','2','NRU_FILIAL+NRU_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRV','1','NRV_FILIAL+NRV_CDOC+NRV_COD','Cód padrão + Código categ','Cod estandar + Cod categ','Stand. cd + Categ. cd','S','','','S'} )
aAdd( aSIX, {'NRV','2','NRV_FILIAL+NRV_CDOC+NRV_CCATE','Cód padrão + Cód Categ','Cod estandar + Cod Categ','Stand. cd + Categ. Code','S','','','N'} )
aAdd( aSIX, {'NRV','3','NRV_FILIAL+NRV_CDOC+NRV_DESC','Cód padrão + Desc categ','Cod estandar + Desc categ','Stand. cd + Categ. desc.','S','','','S'} )
aAdd( aSIX, {'NRW','1','NRW_FILIAL+NRW_COD','Código','Código','Code','S','','','S'} )
aAdd( aSIX, {'NRW','2','NRW_FILIAL+NRW_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRX','1','NRX_FILIAL+NRX_COD+NRX_CDOC','Código + Cód padrão','Codigo + Cod estandar','Code + Stand. Code','S','','','S'} )
aAdd( aSIX, {'NRX','2','NRX_FILIAL+NRX_COD+NRX_CDOC+NRX_DESC','Código + Cód padrão + Descrição','Codigo + Cod estandar + Descripcion','Code + Stand. Code + Description','S','','','N'} )
aAdd( aSIX, {'NRX','3','NRX_FILIAL+NRX_DESC','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'NRY','1','NRY_FILIAL+NRY_CDOC','Cód padrão','Cod estandar','Default Cd','S','','','S'} )
aAdd( aSIX, {'NRY','2','NRY_FILIAL+NRY_COD','Código','Codigo','Code','S','','','N'} )
aAdd( aSIX, {'NRY','3','NRY_FILIAL+NRY_DESC','Desc fase','Desc fase','Phase Desc.','S','','','N'} )
aAdd( aSIX, {'NRY','4','NRY_FILIAL+NRY_CDOC+NRY_COD','Cód padrão + Código','Cod estandar + Codigo','Default Cd + Code','S','','','N'} )
aAdd( aSIX, {'NRY','5','NRY_FILIAL+NRY_CFASE+NRY_CDOC','Cód Fase + Cód padrão','Cod Fase + Cod estandar','Phase Code + Default Cd','S','','','N'} )
aAdd( aSIX, {'NRZ','1','NRZ_FILIAL+NRZ_CDOC+NRZ_COD','Cód padrão + Código','Cod Estandar + Codigo','Default Cd + Code','S','','','S'} )
aAdd( aSIX, {'NRZ','2','NRZ_FILIAL+NRZ_CDOC+NRZ_CFASE+NRZ_CTAREF','Cód padrão + Cód fase + Cód Tarefa','Cod Estandar + Cod fase + Cod Tarea','Default Cd + Phase Code + Task Code','S','','','N'} )
aAdd( aSIX, {'NRZ','3','NRZ_FILIAL+NRZ_CDOC+NRZ_CFASE+NRZ_DESC','Cód padrão + Cód fase + Desc tarefa','Cod Estandar + Cod fase + Desc tarea','Default Cd + Phase Code + Task Desc.','S','','','S'} )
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

aAdd( aSX7, {'NQ0_TABELA','001',"InfoSX2( M->NQ0_TABELA, 'X2_NOME' )",'NQ0_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQ0_TABELA','002','NQ2->NQ2_APELID','NQ0_APELID','P','S','NQ2',2,"xFilial('NQV') + FwFldGet('NQ0_TABELA')",'S',''} )
aAdd( aSX7, {'NQ2_TABELA','001',"InfoSX2( M->NQ2_TABELA, 'X2_NOME' )",'NQ2_DTABEL','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQ4_CPROG','001','NQ7->NQ7_DESC','NQ4_DPROG','P','S','NQ7',1,'xFilial("NQ7")+M->NQ4_CPROG','S',''} )
aAdd( aSX7, {'NQ9_CODRPT','001','NQR->NQR_NOMRPT','NQ9_DESRPT','P','S','NQR',1,"xFilial('NQR')+M->NQ9_CODRPT",'S',''} )
aAdd( aSX7, {'NQD_CODEQU','001','NNB->NNB_DESCRI','NQD_DESEQU','P','S','NNB',1,"xFilial('NNB')+M->NQD_CODEQU",'S',''} )
aAdd( aSX7, {'NQD_CODSRV','001','NN9->NN9_DESCRI','NQD_DESSRV','P','S','NN9',1,'xFilial("NN9")+M->NQD_CODSRV','S',''} )
aAdd( aSX7, {'NQJ_COBJET','001','NQ4->NQ4_DESC','NQJ_DOBJET','P','S','NQ4',1,'xFilial("NQ4")+M->NQJ_COBJET','S',''} )
aAdd( aSX7, {'NQK_CCAMPO','001','NQ9->NQ9_DESC','NQK_DCAMPO','P','S','NQ9',1,"xFilial('NQ9')+M->NQK_CCAMPO",'S',''} )
aAdd( aSX7, {'NQK_CCONF','001','NQY->NQY_DESC','NQK_DCONF','P','S','NQY',1,"xFilial('NQK')+M->NQK_CCONF",'S',''} )
aAdd( aSX7, {'NQL_CESPEC','001','NQB->NQB_DESC','NQL_DESPEC','P','S','NQB',1,'xFilial("NQB")+M->NQL_CESPEC','S',''} )
aAdd( aSX7, {'NQS_CSUGES','001','NRO->NRO_DESC','NQS_DSUGES','P','S','NRO',1,"xFilial('NRO')+M->NQS_CSUGES",'S',''} )
aAdd( aSX7, {'NQS_HORAM','001','"01:00"','NQS_DURACA','P','n','',0,'','S',"M->NQS_HORAM == '1'"} )
aAdd( aSX7, {'NQS_HORAM','002','""','NQS_DURACA','P','n','',0,'','S',"M->NQS_HORAM == '2'"} )
aAdd( aSX7, {'NQS_SUGDES','001','""','NQS_DESPAD','X','N','',0,'','S',"M->NQS_SUGDES == '2'"} )
aAdd( aSX7, {'NQS_SUGERE','001','""','NQS_DESCRI','P','n','',0,'','S','M->NQS_SUGERE == "2"'} )
aAdd( aSX7, {'NQT_CODPRO','001','SB1->B1_UM','NQT_UM','P','S','SB1',1,"xFilial('SB1')+M->NQT_CODPRO",'S',''} )
aAdd( aSX7, {'NQT_CODPRO','002','SB1->B1_DESC','NQT_DESPRO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQT_QUANT','001','M->NQT_QUANT * SB1->B1_UPRC','NQT_CUSTO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQV_CAMPO','001','JA023X3Des(M->NQV_CAMPO)','NQV_DCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQV_CAMPOT','001','JA023X3Des(M->NQV_CAMPOT)','NQV_DCAMPT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NQW_TIPO','001',"''",'NQW_GRPAPR','P','N','',0,'','S',"M->NQW_TIPO == '2'"} )
aAdd( aSX7, {'NQY_CRPT','001','NQR->NQR_NOMRPT','NQY_DRPT','P','S','NQR',1,"xFilial('NQR')+M->NQY_CRPT",'S',''} )
aAdd( aSX7, {'NR2_CATPAR','001','NRN->NRN_DESC','NR2_CATPAD','P','S','NRN',1,'xFilial("NRN")+M->NR2_CATPAR','S',''} )
aAdd( aSX7, {'NR2_CIDIOM','001','NR1->NR1_DESC','NR2_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NR2_CIDIOM','S',''} )
aAdd( aSX7, {'NR3_CIDIOM','001','NR1->NR1_DESC','NR3_DIDIOM','P','S','NR1',1,'XFILIAL("NR1")+M->NR3_CIDIOM','S',''} )
aAdd( aSX7, {'NR3_CITABE','001','NRD->NRD_DESCH','NR3_DITABE','P','S','NRD',1,'xFilial("NRD")+M->NR3_CITABE','S',''} )
aAdd( aSX7, {'NR4_CIDIOM','001','NR1->NR1_DESC','NR4_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NR4_CIDIOM','S',''} )
aAdd( aSX7, {'NR4_CTDESP','001','NRH->NRH_DESC','NR4_DTDESP','P','S','NRH',1,'xFilial("NRH")+M->NR4_CTDESP','S',''} )
aAdd( aSX7, {'NR5_CIDIOM','001','NR1->NR1_DESC','NR5_DIDIOM','P','S','NR1',1,'xFilial("NR1")+M->NR5_CIDIOM','S',''} )
aAdd( aSX7, {'NR5_CTATV','001','NRC->NRC_DESC','NR5_DTATV','P','S','NRC',1,'xFilial("NRC")+M->NR5_CTATV','S',''} )
aAdd( aSX7, {'NR6_CPART','001','RD0->RD0_NOME','NR6_DPART','P','S','RD0',1,'xFilial("RD0")+M->NR6_CPART','S',''} )
aAdd( aSX7, {'NR6_SIGLA','001','""','NR6_DPART','P','N','',0,'','S','EMPTY(M->NR6_SIGLA)'} )
aAdd( aSX7, {'NR6_SIGLA','002','RD0->RD0_CODIGO','NR6_CPART','P','S','RD0',9,'xFilial("RD0")+M->NR6_SIGLA','S','!EMPTY(M->NR6_SIGLA)'} )
aAdd( aSX7, {'NR6_SIGLA','003','RD0->RD0_NOME','NR6_DPART','P','S','RD0',9,'xFilial("RD0")+M->NR6_SIGLA','S','!EMPTY(M->NR6_SIGLA)'} )
aAdd( aSX7, {'NRD_CDESP','001','NRH->NRH_DESC','NRD_DDESP','P','N','NRH',1,'xFilial("NRH")+M->NRE_CDESP','S',''} )
aAdd( aSX7, {'NRD_CTIPO','001','NRK->NRK_DESC','NRD_DTIPO','P','S','NRK',1,'xFilial("NRK")+M->NRD_CTIPO','S',''} )
aAdd( aSX7, {'NRE_CTIPO','001','NRK->NRK_DESC','NRE_DTIPO','P','S','NRK',1,'xFilial("NRK")+M->NRE_CTIPO','S',''} )
aAdd( aSX7, {'NRE_MOEDA','001','CTO->CTO_SIMB','NRE_DMOEDA','P','S','CTO',1,'XFILIAL("CTO")+M->NRE_MOEDA','S',''} )
aAdd( aSX7, {'NRF_MOEDA','001','CTO->CTO_SIMB','NRF_DMOEDA','P','S','CTO',1,'XFILIAL("CTO")+M->NRF_MOEDA','S',''} )
aAdd( aSX7, {'NRL_CAREA','001','NRB->NRB_DESC','NRL_DAREA','P','S','NRB',1,'xFilial("NRB")+M->NRL_CAREA','S',''} )
aAdd( aSX7, {'NRM_CTIPO','001','NRH->NRH_DESC','NRM_DTIPO','P','S','NRH',1,'xFilial("NRH")+M->NRM_CTIPO','S',''} )
aAdd( aSX7, {'NRM_DTIPO','001','NRH->NRH_DESC','NRM_DTIPO','P','S','NRH',1,'xFilial("NRH")+M->NRM_DTIPO','S',''} )
aAdd( aSX7, {'NRO_CDECIS','001','NQQ->NQQ_DESC','NRO_DDECIS','P','S','NQQ',1,"xFilial('NQQ')+M->NRO_CDECIS",'S',''} )
aAdd( aSX7, {'NRO_CFASE','001','NQG->NQG_DESC','NRO_DFASE','P','S','NQG',1,"xFilial('NQG')+M->NRO_CFASE",'S',''} )
aAdd( aSX7, {'NRO_TIPO','001','""','NRO_CCLASS','','','',0,'','S',"M->NRO_TIPO <> '1'"} )
aAdd( aSX7, {'NRO_TIPO','002','""','NRO_CDECIS','','','',0,'','S',"M->NRO_TIPO <> '1'"} )
aAdd( aSX7, {'NRO_TIPO','003','""','NRO_DDECIS','','','',0,'','S',"M->NRO_TIPO <> '1'"} )
aAdd( aSX7, {'NRO_TIPO','004','""','NRO_CSTATL','','','',0,'','S',"M->NRO_TIPO <> '2'"} )
aAdd( aSX7, {'NRQ_CAMPO','001','RetTitle(M->NRQ_CAMPO)','NRQ_DCAMPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'NRQ_CAREA','001','NRB->NRB_DESC','NRQ_DAREA','P','S','NRB',1,"xFilial('NRB')+M->NRQ_CAREA",'S',''} )
aAdd( aSX7, {'NRQ_CTIPAS','001',"Tabela('JW', M->NRQ_CTIPAS)",'NRQ_DTIPAS','P','N','',0,'','S',''} )
aAdd( aSX7, {'NRR_CPART','001','RD0->RD0_NOME','NRR_DADVOG','P','S','RD0',1,"xFilial('RD0')+M->NRR_CPART",'S',''} )
aAdd( aSX7, {'NRR_SIGLA','001','""','NRR_DADVOG','P','N','',0,'','S','EMPTY(M->NRR_SIGLA)'} )
aAdd( aSX7, {'NRR_SIGLA','002','RD0->RD0_CODIGO','NRR_CPART','P','S','RD0',9,'xFilial("RD0")+M->NRR_SIGLA','S','!EMPTY(M->NRR_SIGLA)'} )
aAdd( aSX7, {'NRR_SIGLA','003','RD0->RD0_NOME','NRR_DADVOG','P','S','RD0',9,'xFilial("RD0")+M->NRR_SIGLA','S','!EMPTY(M->NRR_SIGLA)'} )
aAdd( aSX7, {'NRT_CADVGC','001','SU5->U5_CONTAT','NRT_DADVGC','P','S','SU5',1,"xFilial('NRQ')+M->NRT_CADVGC",'S',''} )
aAdd( aSX7, {'NRT_CFASE','001','NQG->NQG_DESC','NRT_DFASE','P','S','NQG',1,"xFilial('NQG')+M->NRT_CFASE",'S',''} )
aAdd( aSX7, {'NRT_CPREPO','001','NQM->NQM_DESC','NRT_DPREPO','P','S','NQM',1,"xFilial('NQM')+M->NRT_CPREPO",'S',''} )
aAdd( aSX7, {'NRT_CRESUL','001','NQN->NQN_DESC','NRT_DRESUL','P','S','NQN',1,"xFilial('NQN')+M->NRT_CRESUL",'S',''} )
aAdd( aSX7, {'NRT_CSUATO','001','NRO->NRO_DESC','NRT_DSUATO','P','S','NRO',1,"xFilial('NRO')+M->NRT_CSUATO",'S',''} )
aAdd( aSX7, {'NRT_CTIPOF','001','NQS->NQS_DESC','NRT_DTIPOF','P','s','',0,"xFilial('NQS')+M->NRT_CTIPOF",'S',''} )
aAdd( aSX7, {'NRT_TIPOGF','001','""','NRT_DATAT','P','N','',0,'','S',''} )
aAdd( aSX7, {'NRT_TIPOGF','002','0','NRT_QTDED','P','N','',0,'','S',''} )
aAdd( aSX7, {'NRX_CDOC','001','NRW->NRW_DESC','NRX_DDOC','P','S','NRW',1,'xFilial("NRW")+M->NRX_CDOC','S',''} )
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

aAdd( aSXB, {'CT1','1','01','DB','Contas Contabeis','Cuentas Contables','Ledger Accounts','CT1'} )
aAdd( aSXB, {'CT1','2','01','01','Conta','Cuenta','Account',''} )
aAdd( aSXB, {'CT1','2','02','06','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'CT1','2','03','02','Reduzida','Reducida','Reduced',''} )
aAdd( aSXB, {'CT1','3','01','01','Cadastra Nova','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CT1','4','01','01','Codigo','Codigo','Code','CT1_CONTA'} )
aAdd( aSXB, {'CT1','4','01','02','Descricao','Descripcion','Description','CT1_DESC01'} )
aAdd( aSXB, {'CT1','4','02','01','Descricao','Descripcion','Description','CT1_DESC01'} )
aAdd( aSXB, {'CT1','4','02','02','Codigo','Codigo','Code','CT1_CONTA'} )
aAdd( aSXB, {'CT1','4','03','01','Cod Reduz','Cod Reducido','Reduced Code','CT1_RES'} )
aAdd( aSXB, {'CT1','4','03','02','Descricao','Descripcion','Description','CT1_DESC01'} )
aAdd( aSXB, {'CT1','5','01','','','','','CT1->CT1_CONTA'} )
aAdd( aSXB, {'CTD','1','01','DB','Item Contabil','Item Contable','Accounting Item','CTD'} )
aAdd( aSXB, {'CTD','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTD','2','02','04','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'CTD','2','03','03','Cod. Reduzido','Cod. Reducido','Reduced Code',''} )
aAdd( aSXB, {'CTD','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CTD','4','01','01','Codigo','Codigo','Code','CTD_ITEM'} )
aAdd( aSXB, {'CTD','4','01','02','Descricao','Descripcion','Description','CTD_DESC01'} )
aAdd( aSXB, {'CTD','4','02','01','Descricao','Descripcion','Description','CTD_DESC01'} )
aAdd( aSXB, {'CTD','4','02','02','Codigo','Codigo','Code','CTD_ITEM'} )
aAdd( aSXB, {'CTD','4','03','01','Cod. Reduzido','Cod. Reducido','Reduced Code','CTD_RES'} )
aAdd( aSXB, {'CTD','4','03','02','Descricao','Descripcion','Description','CTD_DESC01'} )
aAdd( aSXB, {'CTD','5','01','','','','','If(FunName()$' + DUPLAS  + 'CTBA080,CONA010' + DUPLAS  + ',' + SIMPLES + '' + DUPLAS  + '' + SIMPLES + '+CTD->CTD_ITEM+' + SIMPLES + '' + DUPLAS  + '' + SIMPLES + ',CTD->CTD_ITEM)'} )
aAdd( aSXB, {'CTH','1','01','DB','Classe Valor','Clase Valor','Value Class','CTH'} )
aAdd( aSXB, {'CTH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'CTH','2','02','04','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'CTH','2','03','03','Cod. Reduzido','Cod. Reducido','Reduced Code',''} )
aAdd( aSXB, {'CTH','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CTH','4','01','01','Codigo','Codigo','Code','CTH_CLVL'} )
aAdd( aSXB, {'CTH','4','01','02','Descricao','Descripcion','Description','CTH_DESC01'} )
aAdd( aSXB, {'CTH','4','02','01','Descricao','Descripcion','Description','CTH_DESC01'} )
aAdd( aSXB, {'CTH','4','02','02','Codigo','Codigo','Code','CTH_CLVL'} )
aAdd( aSXB, {'CTH','4','03','01','Cod. Reduzido','Cod. Reducido','Reduced Code','CTH_RES'} )
aAdd( aSXB, {'CTH','4','03','02','Descricao','Descripcion','Description','CTH_DESC01'} )
aAdd( aSXB, {'CTH','5','01','','','','','If(FunName()$' + DUPLAS  + 'CTBA080,CONA010' + DUPLAS  + ',' + SIMPLES + '' + DUPLAS  + '' + SIMPLES + '+CTH->CTH_CLVL+' + SIMPLES + '' + DUPLAS  + '' + SIMPLES + ',CTH->CTH_CLVL)'} )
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
aAdd( aSXB, {'JUSX3D','1','01','RE','Campos do Sistema','Campos del Sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3D','2','01','01','','','','JURF3SX3(' + DUPLAS  + '(X3_ARQUIVO==' + SIMPLES + 'NSZ' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NT9' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NUQ' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NT4' + SIMPLES + ' .or. X3_ARQUIVO==' + SIMPLES + 'NTA' + SIMPLES + ').And.X3USO(X3_USADO)' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3D','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX3E','1','01','RE','Campos do Sistema','Campos del sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3E','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+FwFldGet(' + SIMPLES + 'NQ2_TABELA' + SIMPLES + ')+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + '+JA023NCAMP()+' + DUPLAS  + ' .AND. X3_CONTEXT<>' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3E','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'JUSX3F','1','01','RE','Campos do Sistema','Campos del Sistema','System Fields',''} )
aAdd( aSXB, {'JUSX3F','2','01','01','','','','JURF3SX3(' + DUPLAS  + 'X3_ARQUIVO==' + SIMPLES + '' + DUPLAS  + '+FwFldGet(' + SIMPLES + 'NQ0_TABELA' + SIMPLES + ')+' + DUPLAS  + '' + SIMPLES + '' + DUPLAS  + '+JA023NCAMP()+' + DUPLAS  + ' .AND. X3_CONTEXT==' + SIMPLES + 'V' + SIMPLES + '' + DUPLAS  + ')'} )
aAdd( aSXB, {'JUSX3F','5','01','','','','','JURSX3->X3_CAMPO'} )
aAdd( aSXB, {'NN1','1','01','DB','Cadastro de Safras','Registro de Safras','Register of Harvests','NN1'} )
aAdd( aSXB, {'NN1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NN1','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'NN1','4','01','01','Ano','Ano','Year','NN1_ANO'} )
aAdd( aSXB, {'NN1','4','01','02','Seq','Sec','Seq','NN1_SEQ'} )
aAdd( aSXB, {'NN1','4','01','03','Descricao','Descripcion','Description','NN1_DESCRI'} )
aAdd( aSXB, {'NN1','5','01','','','','','NN1->NN1_ANO+NN1->NN1_SEQ'} )
aAdd( aSXB, {'NN2','1','01','DB','Fazendas','Estancias','Farms','NN2'} )
aAdd( aSXB, {'NN2','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NN2','4','01','01','Codigo','Codigo','Code','NN2_CODIGO'} )
aAdd( aSXB, {'NN2','4','01','02','Nome','Nombre','Name','NN2_NOME'} )
aAdd( aSXB, {'NN2','4','01','03','Filial','Sucursal','Branch','NN2_NOMFIL'} )
aAdd( aSXB, {'NN2','5','01','','','','','NN2->NN2_CODIGO'} )
aAdd( aSXB, {'NN9','1','01','DB','Cadastro de Servicos','Registro Servicios','Services Register','NN9'} )
aAdd( aSXB, {'NN9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NN9','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'NN9','4','01','01','Codigo','Codigo','Code','NN9_CODIGO'} )
aAdd( aSXB, {'NN9','4','01','02','Descricao','Descripcion','Description','NN9_DESCRI'} )
aAdd( aSXB, {'NN9','5','01','','','','','NN9->NN9_CODIGO'} )
aAdd( aSXB, {'NNA','1','01','DB','Cadastro Mao de Obra','Registro mano obra','Manpower Register','NNA'} )
aAdd( aSXB, {'NNA','2','01','02','Nome + Codigo','Nombre+Codigo','Name + Code',''} )
aAdd( aSXB, {'NNA','2','02','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NNA','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'NNA','4','01','01','Codigo','Codigo','Code','NNA_CODIGO'} )
aAdd( aSXB, {'NNA','4','01','02','Nome','Nombre','Name','NNA_NOME'} )
aAdd( aSXB, {'NNA','4','02','01','Nome','Nombre','Name','NNA_NOME'} )
aAdd( aSXB, {'NNA','4','02','02','Codigo','Codigo','Code','NNA_CODIGO'} )
aAdd( aSXB, {'NNA','5','01','','','','','NNA->NNA_CODIGO'} )
aAdd( aSXB, {'NNB','1','01','DB','Cadastro Equipamento','Registra equipo','Equipment Register','NNB'} )
aAdd( aSXB, {'NNB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NNB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NNB','2','03','03','Placa','Placa','Plate',''} )
aAdd( aSXB, {'NNB','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'NNB','4','01','01','Codigo','Codigo','Code','NNB_CODIGO'} )
aAdd( aSXB, {'NNB','4','01','02','Descricao','Descripcion','Description','NNB_DESCRI'} )
aAdd( aSXB, {'NNB','4','01','03','Placa','Placa','Plate','NNB_PLACA'} )
aAdd( aSXB, {'NNB','4','02','01','Descricao','Descripcion','Description','NNB_DESCRI'} )
aAdd( aSXB, {'NNB','4','02','02','Placa','Placa','Plate','NNB_PLACA'} )
aAdd( aSXB, {'NNB','4','03','01','Placa','Placa','Plate','NNB_PLACA'} )
aAdd( aSXB, {'NNB','4','03','02','Descricao','Descripcion','Description','NNB_DESCRI'} )
aAdd( aSXB, {'NNB','5','01','','','','','NNB->NNB_CODIGO'} )
aAdd( aSXB, {'NNP','1','01','DB','Pluviometros','Pluviometros','Pluviometers','NNP'} )
aAdd( aSXB, {'NNP','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NNP','2','02','02','Fazenda+Talhao+Cod','Hacienda+Parcela+Cod','Farm+C.Land+Code',''} )
aAdd( aSXB, {'NNP','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'NNP','4','01','01','Codigo','Codigo','Code','NNP_CODIGO'} )
aAdd( aSXB, {'NNP','4','01','02','Fazenda','Hacienda','Farm','NNP_FAZ'} )
aAdd( aSXB, {'NNP','4','01','03','Talhao','Parcela','Cultivated Land','NNP_TALHAO'} )
aAdd( aSXB, {'NNP','4','02','04','Fazenda','Hacienda','Farm','NNP_FAZ'} )
aAdd( aSXB, {'NNP','4','02','05','Talhao','Parcela','Cultivated Land','NNP_TALHAO'} )
aAdd( aSXB, {'NNP','4','02','06','Codigo','Codigo','Code','NNP_CODIGO'} )
aAdd( aSXB, {'NNP','5','01','','','','','NNP->NNP_CODIGO'} )
aAdd( aSXB, {'NNR','1','01','DB','Locais de Estoque','Lugares stock','Stock Locations','NNR'} )
aAdd( aSXB, {'NNR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NNR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NNR','4','01','01','Codigo','Codigo','Code','NNR_CODIGO'} )
aAdd( aSXB, {'NNR','4','01','02','Descricao','Descripcion','Description','NNR_DESCRI'} )
aAdd( aSXB, {'NNR','5','01','','','','','NNR->NNR_CODIGO'} )
aAdd( aSXB, {'NNR','9','01','AC','','','','AGRA045'} )
aAdd( aSXB, {'NQ1','1','01','DB','Natureza Juridica','Modalidad Juridica','Legal Nature','NQ1'} )
aAdd( aSXB, {'NQ1','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ1','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ1','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQ1','4','01','01','Codigo','Codigo','Code','NQ1_COD'} )
aAdd( aSXB, {'NQ1','4','01','02','Descricao','Descripcion','Description','NQ1_DESC'} )
aAdd( aSXB, {'NQ1','4','02','01','Codigo','Codigo','Code','NQ1_COD'} )
aAdd( aSXB, {'NQ1','4','02','02','Descricao','Descripcion','Description','NQ1_DESC'} )
aAdd( aSXB, {'NQ1','5','01','','','','','NQ1->NQ1_COD'} )
aAdd( aSXB, {'NQ3','1','01','DB','Area Envolvida','Area involucrada','Area Involved','NQ3'} )
aAdd( aSXB, {'NQ3','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ3','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ3','4','01','01','Codigo','Codigo','Code','NQ3_COD'} )
aAdd( aSXB, {'NQ3','4','01','02','Descricao','Descripcion','Description','NQ3_DESC'} )
aAdd( aSXB, {'NQ3','4','02','03','Codigo','Codigo','Code','NQ3_COD'} )
aAdd( aSXB, {'NQ3','4','02','04','Descricao','Descripcion','Description','NQ3_DESC'} )
aAdd( aSXB, {'NQ3','5','01','','','','','NQ3->NQ3_COD'} )
aAdd( aSXB, {'NQ4','1','01','DB','Objeto Juridico','Objeto Juridico','Legal Object','NQ4'} )
aAdd( aSXB, {'NQ4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQ4','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ4','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQ4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ4','4','01','01','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','4','01','02','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','01','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','4','02','02','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','03','Descricao','Descripcion','Description','NQ4_DESC'} )
aAdd( aSXB, {'NQ4','4','02','04','Codigo','Codigo','Code','NQ4_COD'} )
aAdd( aSXB, {'NQ4','5','01','','','','','NQ4->NQ4_COD'} )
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
aAdd( aSXB, {'NQ7','1','01','DB','Prognostico','Prognostico','Prognosis','NQ7'} )
aAdd( aSXB, {'NQ7','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQ7','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQ7','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ7','4','01','01','Codigo','Codigo','Code','NQ7_COD'} )
aAdd( aSXB, {'NQ7','4','01','02','Descricao','Descripcion','Description','NQ7_DESC'} )
aAdd( aSXB, {'NQ7','4','02','03','Codigo','Codigo','Code','NQ7_COD'} )
aAdd( aSXB, {'NQ7','4','02','04','Descricao','Descripcion','Description','NQ7_DESC'} )
aAdd( aSXB, {'NQ7','5','01','','','','','NQ7->NQ7_COD'} )
aAdd( aSXB, {'NQ9','1','01','DB','Campos Relatório','Campos informe','Report Fields','NQ9'} )
aAdd( aSXB, {'NQ9','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQ9','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQ9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQ9','4','01','01','Cód Campo','Cod Campo','Field Code','NQ9_COD'} )
aAdd( aSXB, {'NQ9','4','01','02','Desc Campo','Desc Campo','Field Description','NQ9_DESC'} )
aAdd( aSXB, {'NQ9','4','02','03','Codigo','Codigo','Code','NQ9_COD'} )
aAdd( aSXB, {'NQ9','4','02','04','Descrição','Descripcion','Description','NQ9_DESC'} )
aAdd( aSXB, {'NQ9','5','01','','','','','NQ9->NQ9_COD'} )
aAdd( aSXB, {'NQ9','6','01','','','','','NQ9->NQ9_CODRPT == JA007RPT(M->NQK_CCONF)'} )
aAdd( aSXB, {'NQA','1','01','DB','Tipo de Envolvimento','Tipo Envolvimiento','Type of involvement','NQA'} )
aAdd( aSXB, {'NQA','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQA','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQA','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQA','4','01','01','Codigo','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQA','4','01','02','Descricao','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQA','4','02','01','Codigo','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQA','4','02','02','Descricao','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQA','5','01','','','','','NQA->NQA_COD'} )
aAdd( aSXB, {'NQANT9','1','01','DB','Tipo Envolvimento','Tipo Involucr.','Relationship Type','NQA'} )
aAdd( aSXB, {'NQANT9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQANT9','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQANT9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQANT9','4','01','01','Codigo','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQANT9','4','01','02','Descricao','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQANT9','4','02','03','Código','Codigo','Code','NQA_COD'} )
aAdd( aSXB, {'NQANT9','4','02','04','Descrição','Descripcion','Description','NQA_DESC'} )
aAdd( aSXB, {'NQANT9','5','01','','','','','NQA->NQA_COD'} )
aAdd( aSXB, {'NQANT9','6','01','','','','','@#JURA105TE()'} )
aAdd( aSXB, {'NQB','1','01','DB','Especialidade','Especialidad','Specialty','NQB'} )
aAdd( aSXB, {'NQB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQB','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQB','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQB','4','01','01','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','4','01','02','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','03','Descricao','Descripcion','Description','NQB_DESC'} )
aAdd( aSXB, {'NQB','4','02','04','Codigo','Codigo','Code','NQB_COD'} )
aAdd( aSXB, {'NQB','5','01','','','','','NQB->NQB_COD'} )
aAdd( aSXB, {'NQC','1','01','DB','Foro','Jurisdiccion','Jurisdiction','NQC'} )
aAdd( aSXB, {'NQC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQC','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQC','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQC','4','01','02','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQC','4','02','03','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQC','4','02','04','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQC','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNQ6','1','01','DB','Loc 2o Niv.c/Comarca','Loc 2o Niv.c/Comarca','Loc 2nd lv w/Distric','NQC'} )
aAdd( aSXB, {'NQCNQ6','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQCNQ6','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQCNQ6','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQ6','4','01','02','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQ6','4','02','03','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQ6','4','02','04','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQ6','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNQ6','6','01','','','','','JURA162NQC()'} )
aAdd( aSXB, {'NQCNQH','1','01','DB','Loc 2oniv c/ Comarca','Asig 2oniv c/ Comarc','Rent 2oiv w/District','NQC'} )
aAdd( aSXB, {'NQCNQH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQCNQH','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQCNQH','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQH','4','01','02','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQH','4','02','03','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNQH','4','02','04','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNQH','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNQH','6','01','','','','','JURA12NQC()'} )
aAdd( aSXB, {'NQCNUQ','1','01','DB','Loc 2nv Instancia','Loc 2nv Instancia','2nd Lvl.Loc.Instance','NQC'} )
aAdd( aSXB, {'NQCNUQ','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQCNUQ','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQCNUQ','4','01','01','Codigo','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','4','01','02','Descricao','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNUQ','4','02','03','Código','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','4','02','04','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCNUQ','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCNUQ','6','01','','','','','@#JURA95NQC()'} )
aAdd( aSXB, {'NQCXML','1','01','DB','Loc 2º Nivel','Loc 2º Nivel','Sec Level Loc','NQC'} )
aAdd( aSXB, {'NQCXML','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQCXML','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQCXML','4','01','01','Código','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCXML','4','01','02','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCXML','4','02','03','Código','Codigo','Code','NQC_COD'} )
aAdd( aSXB, {'NQCXML','4','02','04','Descrição','Descripcion','Description','NQC_DESC'} )
aAdd( aSXB, {'NQCXML','5','01','','','','','NQC->NQC_COD'} )
aAdd( aSXB, {'NQCXML','6','01','','','','','@#JU020NQC()'} )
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
aAdd( aSXB, {'NQENQC','1','01','DB','Loc 3o Niv c/ 2o Niv','Loc 3o Niv c/ 2o Niv','Loc 3rd Lv w/2nd Lv','NQE'} )
aAdd( aSXB, {'NQENQC','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQENQC','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQENQC','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENQC','4','01','02','Descrição','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENQC','4','02','03','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENQC','4','02','04','Descrição','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENQC','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQENQC','6','01','','','','','JURA162NQE()'} )
aAdd( aSXB, {'NQENQH','1','01','DB','Loc 3oNiv c/ 2oNiv','Loc 3oNiv c/ 2oNiv','Loc 3rd Lev w/2ndLev','NQE'} )
aAdd( aSXB, {'NQENQH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQENQH','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENQH','4','01','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENQH','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQENQH','6','01','','','','','JURA12NQE()'} )
aAdd( aSXB, {'NQENUQ','1','01','DB','Loc 3nv Instancia','Loc 3nv Instancia','3rd Instance Loc','NQE'} )
aAdd( aSXB, {'NQENUQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQENUQ','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQENUQ','4','01','02','Descricao','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQENUQ','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQENUQ','6','01','','','','','@#JURA95NQE()'} )
aAdd( aSXB, {'NQEXML','1','01','DB','Loc 3o Nivel','Loc 3o Nivel','Third Level Loc','NQE'} )
aAdd( aSXB, {'NQEXML','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQEXML','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NQEXML','4','01','01','Codigo','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQEXML','4','01','02','Descrição','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQEXML','4','02','03','Código','Codigo','Code','NQE_COD'} )
aAdd( aSXB, {'NQEXML','4','02','04','Descrição','Descripcion','Description','NQE_DESC'} )
aAdd( aSXB, {'NQEXML','5','01','','','','','NQE->NQE_COD'} )
aAdd( aSXB, {'NQEXML','6','01','','','','','@#JU020NQE()'} )
aAdd( aSXB, {'NQG','1','01','DB','Fase Processual','Fase Procesual','Procedure Phase','NQG'} )
aAdd( aSXB, {'NQG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQG','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQG','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQG','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQG','4','01','01','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','4','01','02','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','01','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','4','02','02','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','03','Descricao','Descripcion','Description','NQG_DESC'} )
aAdd( aSXB, {'NQG','4','02','04','Codigo','Codigo','Code','NQG_COD'} )
aAdd( aSXB, {'NQG','5','01','','','','','NQG->NQG_COD'} )
aAdd( aSXB, {'NQH','1','01','DB','Juiz','Juez','Judge','NQH'} )
aAdd( aSXB, {'NQH','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQH','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQH','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQH','4','01','01','Codigo','Codigo','Code','NQH_COD'} )
aAdd( aSXB, {'NQH','4','01','02','Nome','Nombre','Name','NQH_NOME'} )
aAdd( aSXB, {'NQH','4','02','01','Codigo','Codigo','Code','NQH_COD'} )
aAdd( aSXB, {'NQH','4','02','02','Nome','Nombre','Name','NQH_NOME'} )
aAdd( aSXB, {'NQH','5','01','','','','','NQH->NQH_COD'} )
aAdd( aSXB, {'NQHNT4','1','01','RE','Juizes Andamento','Jueces Proceso','Judges Progress','NQH'} )
aAdd( aSXB, {'NQHNT4','2','01','01','','','','JA100F3NQH(.F.)'} )
aAdd( aSXB, {'NQHNT4','5','01','','','','','NQH->NQH_COD'} )
aAdd( aSXB, {'NQI','1','01','DB','Motivo Encerramento','Motivo Finalizacion','Closing Reason','NQI'} )
aAdd( aSXB, {'NQI','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQI','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQI','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQI','4','01','01','Codigo','Codigo','Code','NQI_COD'} )
aAdd( aSXB, {'NQI','4','01','02','Descricao','Descripcion','Description','NQI_DESC'} )
aAdd( aSXB, {'NQI','4','02','03','Codigo','Codigo','Code','NQI_COD'} )
aAdd( aSXB, {'NQI','4','02','04','Descricao','Descripcion','Description','NQI_DESC'} )
aAdd( aSXB, {'NQI','5','01','','','','','NQI->NQI_COD'} )
aAdd( aSXB, {'NQL','1','01','DB','Especialista Juridic','Especialista Juridic','Legal Expert','NQL'} )
aAdd( aSXB, {'NQL','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQL','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQL','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQL','4','01','01','Codigo','Codigo','Code','NQL_COD'} )
aAdd( aSXB, {'NQL','4','01','02','Nome','Nombre','Name','NQL_NOME'} )
aAdd( aSXB, {'NQL','4','02','01','Codigo','Codigo','Code','NQL_COD'} )
aAdd( aSXB, {'NQL','4','02','02','Nome','Nombre','Name','NQL_NOME'} )
aAdd( aSXB, {'NQL','5','01','','','','','NQL->NQL_COD'} )
aAdd( aSXB, {'NQLNT4','1','01','DB','Especialist Andament','Especialist.Proceso','Special In Progress','NQL'} )
aAdd( aSXB, {'NQLNT4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQLNT4','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQLNT4','4','01','01','Codigo','Codigo','Code','NQL_COD'} )
aAdd( aSXB, {'NQLNT4','4','01','02','Nome','Nombre','Name','NQL_NOME'} )
aAdd( aSXB, {'NQLNT4','4','01','03','Especialidade','Especialidad','Specialty','Posicione("NQB",1,xFilial("NQB")+NQL->NQL_CESPEC,"NQB_DESC")'} )
aAdd( aSXB, {'NQLNT4','5','01','','','','','NQL->NQL_COD'} )
aAdd( aSXB, {'NQM','1','01','DB','Preposto','Apoderado','Agent','NQM'} )
aAdd( aSXB, {'NQM','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQM','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQM','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQM','4','01','01','Codigo','Codigo','Code','NQM_COD'} )
aAdd( aSXB, {'NQM','4','01','02','Descricao','Descripcion','Description','NQM_DESC'} )
aAdd( aSXB, {'NQM','4','02','03','Descrição','Descripcion','Description','NQM_DESC'} )
aAdd( aSXB, {'NQM','4','02','04','Código','Codigo','Code','NQM_COD'} )
aAdd( aSXB, {'NQM','5','01','','','','','NQM->NQM_COD'} )
aAdd( aSXB, {'NQN','1','01','DB','Resultado de Followu','Result. de Followup','Followu Result','NQN'} )
aAdd( aSXB, {'NQN','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQN','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQN','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQN','4','01','01','Codigo','Codigo','Code','NQN_COD'} )
aAdd( aSXB, {'NQN','4','01','02','Descricao','Descripcion','Description','NQN_DESC'} )
aAdd( aSXB, {'NQN','4','02','03','Codigo','Codigo','Code','NQN_COD'} )
aAdd( aSXB, {'NQN','4','02','04','Descricao','Descripcion','Description','NQN_DESC'} )
aAdd( aSXB, {'NQN','5','01','','','','','NQN->NQN_COD'} )
aAdd( aSXB, {'NQO','1','01','DB','Rito','Secuencia','Sequence','NQO'} )
aAdd( aSXB, {'NQO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQO','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQO','4','01','01','Codigo','Codigo','Code','NQO_COD'} )
aAdd( aSXB, {'NQO','4','01','02','Descricao','Descripcion','Description','NQO_DESC'} )
aAdd( aSXB, {'NQO','4','02','01','Codigo','Codigo','Code','NQO_COD'} )
aAdd( aSXB, {'NQO','4','02','02','Descricao','Descripcion','Description','NQO_DESC'} )
aAdd( aSXB, {'NQO','5','01','','','','','NQO->NQO_COD'} )
aAdd( aSXB, {'NQQ','1','01','DB','Sentenca do Processo','Sentencia de Proceso','Process Sentence','NQQ'} )
aAdd( aSXB, {'NQQ','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQQ','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQQ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQQ','4','01','01','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','01','02','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','4','02','03','Codigo','Codigo','Code','NQQ_COD'} )
aAdd( aSXB, {'NQQ','4','02','04','Descricao','Descripcion','Description','NQQ_DESC'} )
aAdd( aSXB, {'NQQ','5','01','','','','','NQQ->NQQ_COD'} )
aAdd( aSXB, {'NQR','1','01','DB','Código Relatório','Codigo informe','Report Code','NQR'} )
aAdd( aSXB, {'NQR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQR','2','02','02','Descriçao','Descripcion','Description',''} )
aAdd( aSXB, {'NQR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQR','4','01','01','Código','Codigo','Code','NQR_COD'} )
aAdd( aSXB, {'NQR','4','01','02','Descrição','Descripcion','Description','NQR_NOMRPT'} )
aAdd( aSXB, {'NQR','4','02','03','Código','Codigo','Code','NQR_COD'} )
aAdd( aSXB, {'NQR','4','02','04','Descrição','Descripcion','Description','NQR_NOMRPT'} )
aAdd( aSXB, {'NQR','5','01','','','','','NQR->NQR_COD'} )
aAdd( aSXB, {'NQS','1','01','DB','Tipos de Follow-up','Tipos de Follow-up','Types of Follow-up','NQS'} )
aAdd( aSXB, {'NQS','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQS','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQS','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQS','4','01','01','Codigo','Codigo','Code','NQS_COD'} )
aAdd( aSXB, {'NQS','4','01','02','Descricao','Descripcion','Description','NQS_DESC'} )
aAdd( aSXB, {'NQS','4','02','03','Codigo','Codigo','Code','NQS_COD'} )
aAdd( aSXB, {'NQS','4','02','04','Descricao','Descripcion','Description','NQS_DESC'} )
aAdd( aSXB, {'NQS','5','01','','','','','NQS->NQS_COD'} )
aAdd( aSXB, {'NQU','1','01','DB','Tipo de Acao do Proc','Tipo Accion del Proc','Action Type of Proc','NQU'} )
aAdd( aSXB, {'NQU','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQU','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQU','3','01','01','Cadastra Nova','Registra Nueva','Register New','01'} )
aAdd( aSXB, {'NQU','4','01','01','Codigo','Codigo','Code','NQU_COD'} )
aAdd( aSXB, {'NQU','4','01','02','Descricao','Descripcion','Description','NQU_DESC'} )
aAdd( aSXB, {'NQU','4','02','01','Codigo','Codigo','Code','NQU_COD'} )
aAdd( aSXB, {'NQU','4','02','02','Descricao','Descripcion','Description','NQU_DESC'} )
aAdd( aSXB, {'NQU','5','01','','','','','NQU->NQU_COD'} )
aAdd( aSXB, {'NQUNUQ','1','01','RE','Tipo de Ação Instanc','Tipo de Accion Insta','Action Type of Insta','NQU'} )
aAdd( aSXB, {'NQUNUQ','2','01','01','','','',"J95F3NQU('NUQDETAIL','NUQ_CNATUR')"} )
aAdd( aSXB, {'NQUNUQ','5','01','','','','','NQU->NQU_COD'} )
aAdd( aSXB, {'NQW','1','01','DB','Tipo de Garantia','Tipo de garantia','Guarantee Type','NQW'} )
aAdd( aSXB, {'NQW','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQW','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQW','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQW','4','01','01','Codigo','Codigo','Code','NQW_COD'} )
aAdd( aSXB, {'NQW','4','01','02','Descricao','Descripcion','Description','NQW_DESC'} )
aAdd( aSXB, {'NQW','4','02','03','Codigo','Codigo','Code','NQW_COD'} )
aAdd( aSXB, {'NQW','4','02','04','Descricao','Descripcion','Description','NQW_DESC'} )
aAdd( aSXB, {'NQW','5','01','','','','','NQW->NQW_COD'} )
aAdd( aSXB, {'NQX','1','01','DB','Just. Alteracao Proc','Just. Modificac. Pro','Proc. Change Just.','NQX'} )
aAdd( aSXB, {'NQX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NQX','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NQX','3','01','01','Cadastra Nova','Nuevo Registro','New Register','01'} )
aAdd( aSXB, {'NQX','4','01','01','Codigo','Codigo','Code','NQX_COD'} )
aAdd( aSXB, {'NQX','4','01','02','Descricao','Descripcion','Description','NQX_DESC'} )
aAdd( aSXB, {'NQX','4','02','01','Codigo','Codigo','Code','NQX_COD'} )
aAdd( aSXB, {'NQX','4','02','02','Descricao','Descripcion','Description','NQX_DESC'} )
aAdd( aSXB, {'NQX','5','01','','','','','NQX->NQX_COD'} )
aAdd( aSXB, {'NQY','1','01','DB','Conf Relatório','Verif Informe','Repor Check','NQY'} )
aAdd( aSXB, {'NQY','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NQY','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NQY','4','01','01','Cód Config','Cod Config','Config Cd','NQY_COD'} )
aAdd( aSXB, {'NQY','4','01','02','Desc Config','Desc Config','Config Desc','NQY_DESC'} )
aAdd( aSXB, {'NQY','5','01','','','','','NQY->NQY_COD'} )
aAdd( aSXB, {'NQZ','1','01','DB','Publicacoes Import','Publicaciones Import','Import Publication','NQZ'} )
aAdd( aSXB, {'NQZ','2','01','01','Cod. Imp','Cod. Imp','Imp. Code',''} )
aAdd( aSXB, {'NQZ','2','02','02','Tipo Arq. + Nome Arq','Tipo Arc. + Nomb.Arc','Arq. Type+Arq. Name',''} )
aAdd( aSXB, {'NQZ','4','01','01','Cod. Imp','Cod. Imp','Imp. Code','NQZ_COD'} )
aAdd( aSXB, {'NQZ','4','01','02','Nome Arq.','Nombre Arc.','Arq. Name','NQZ_NOMARQ'} )
aAdd( aSXB, {'NQZ','4','01','03','Tipo Arq.','Tipo Arc.','Arq. Type','NQZ_TIPARQ'} )
aAdd( aSXB, {'NQZ','4','02','04','Cod. Imp','Cod. Imp','Imp. Code','NQZ_COD'} )
aAdd( aSXB, {'NQZ','4','02','05','Nome Arq.','Nombre Arc.','Arq. Name','NQZ_NOMARQ'} )
aAdd( aSXB, {'NQZ','4','02','06','Tipo Arq.','Tipo Arc.','Arq. Type','NQZ_TIPARQ'} )
aAdd( aSXB, {'NQZ','5','01','','','','','NQZ->NQZ_COD'} )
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
aAdd( aSXB, {'NRA','1','01','DB','Tipo de Honorários','Tipo de Honorarios','Fee Type','NRA'} )
aAdd( aSXB, {'NRA','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRA','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRA','4','01','01','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','01','02','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','4','02','01','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','02','02','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','4','02','03','Codigo','Codigo','Code','NRA_COD'} )
aAdd( aSXB, {'NRA','4','02','04','Descricao','Descripcion','Description','NRA_DESC'} )
aAdd( aSXB, {'NRA','5','01','','','','','NRA->NRA_COD'} )
aAdd( aSXB, {'NRA','6','01','','','','','NRA->NRA_ATIVO == "1"'} )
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
aAdd( aSXB, {'NRBJUR','1','01','DB','Area juridica','Area juridica','Legal Area','NRB'} )
aAdd( aSXB, {'NRBJUR','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRBJUR','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRBJUR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRBJUR','4','01','01','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRBJUR','4','01','02','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRBJUR','4','02','03','Descrição','Descripcion','Description','NRB_DESC'} )
aAdd( aSXB, {'NRBJUR','4','02','04','Código','Codigo','Code','NRB_COD'} )
aAdd( aSXB, {'NRBJUR','5','01','','','','','NRB->NRB_COD'} )
aAdd( aSXB, {'NRBJUR','6','01','','','','','J162XBArea(NRB->NRB_COD, NRB->NRB_ATIVO=="1")'} )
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
aAdd( aSXB, {'NRC2','1','01','RE','Atividade / Idioma','Actividad/Idioma','Activity / Language','NRC'} )
aAdd( aSXB, {'NRC2','2','01','01','','','','JURF3NRC(IIf( IsInCallStack( ' + SIMPLES + 'JURA202' + SIMPLES + ' ), ' + DUPLAS  + 'NUEDETAIL' + DUPLAS  + ',  ' + DUPLAS  + 'NUEMASTER' + DUPLAS  + ' ),' + DUPLAS  + 'NUE_CCLIEN' + DUPLAS  + ',' + DUPLAS  + 'NUE_CLOJA' + DUPLAS  + ',' + DUPLAS  + 'NUE_CCASO' + DUPLAS  + ')'} )
aAdd( aSXB, {'NRC2','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRC3','1','01','DB','Tipo de Atividade','Tipo de Actividad','Tp Activity','NRC'} )
aAdd( aSXB, {'NRC3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRC3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRC3','4','01','01','Código','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC3','4','01','02','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC3','4','01','03','Ativo','Activo','Asset','NRC_ATIVO'} )
aAdd( aSXB, {'NRC3','4','02','04','Código','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRC3','4','02','05','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRC3','4','02','06','Ativo','Activo','Asset','NRC_ATIVO'} )
aAdd( aSXB, {'NRC3','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRCCTR','1','01','DB','Tipo de Atividade TS','Tipo de Actividad TS','Type of TS Activity','NRC'} )
aAdd( aSXB, {'NRCCTR','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRCCTR','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRCCTR','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRCCTR','4','01','01','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCCTR','4','01','02','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCCTR','4','02','03','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCCTR','4','02','04','Descrição','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCCTR','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRCCTR','6','01','','','','','NRC->NRC_ATIVO == "1" .AND. NRC->NRC_TEMPOZ = "1"'} )
aAdd( aSXB, {'NRCRO','1','01','DB','Tipo de Atividade TS','Tipo de Actividad TS','TS Activity Type','NRC'} )
aAdd( aSXB, {'NRCRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRCRO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRCRO','4','01','01','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCRO','4','01','02','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCRO','4','02','03','Codigo','Codigo','Code','NRC_COD'} )
aAdd( aSXB, {'NRCRO','4','02','04','Descricao','Descripcion','Description','NRC_DESC'} )
aAdd( aSXB, {'NRCRO','5','01','','','','','NRC->NRC_COD'} )
aAdd( aSXB, {'NRCRO','6','01','','','','','NRC->NRC_ATIVO ==  "1"'} )
aAdd( aSXB, {'NRD','1','01','DB','Servicos Tabelados','Servicio Estipulado','Fixed Services','NRD'} )
aAdd( aSXB, {'NRD','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRD','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRD','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRD','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD','4','01','02','Cod Tipo','Cod Tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD','4','01','03','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD','4','02','04','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD','4','02','05','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD','4','02','06','Cod Tipo','Cod tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRD','5','01','','','','','NRD->NRD_COD'} )
aAdd( aSXB, {'NRD','6','01','','','','','NRD->NRD_ATIVO=="1"'} )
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
aAdd( aSXB, {'NRD2','1','01','DB','Servicos Tabelados','Servicios controlado','Fixed Services','NRD'} )
aAdd( aSXB, {'NRD2','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRD2','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRD2','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRD2','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD2','4','01','02','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD2','4','02','03','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRD2','4','02','04','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRD2','5','01','','','','','NRD->NRD_COD'} )
aAdd( aSXB, {'NRD2','6','01','','','','','NRD->NRD_CTIPO==@#JURNRDFIXB()'} )
aAdd( aSXB, {'NRDRO','1','01','DB','Servicos de Tabelado','Servicios Controlad.','Fixed Services','NRD'} )
aAdd( aSXB, {'NRDRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRDRO','2','02','01','Descricao','descripcion','Description',''} )
aAdd( aSXB, {'NRDRO','4','01','01','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRDRO','4','01','02','Cod Tipo','Cod Tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRDRO','4','01','03','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRDRO','4','02','04','Codigo','Codigo','Code','NRD_COD'} )
aAdd( aSXB, {'NRDRO','4','02','05','Cod Tipo','Cod Tipo','Type Code','NRD_CTIPO'} )
aAdd( aSXB, {'NRDRO','4','02','06','Des Honor','Des Honor','Fee Desc.','NRD_DESCH'} )
aAdd( aSXB, {'NRDRO','5','01','','','','','NRD->NRD_COD'} )
aAdd( aSXB, {'NRDRO','6','01','','','','','NRD->NRD_ATIVO == "1"'} )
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
aAdd( aSXB, {'NRH2','1','01','RE','Tipo de despesas','Tipo de Gastos','Types of Expenses','NRH'} )
aAdd( aSXB, {'NRH2','2','01','01','','','','JA049F3NRH()'} )
aAdd( aSXB, {'NRH2','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRH3','1','01','DB','Tipo de Despesa','Tipo de Gasto','type of expense','NRH'} )
aAdd( aSXB, {'NRH3','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRH3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRH3','4','01','01','Código','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH3','4','01','02','Descrição','Descripcion','description','NRH_DESC'} )
aAdd( aSXB, {'NRH3','4','01','03','Ativo','Activo','Asset','NRH_ATIVO'} )
aAdd( aSXB, {'NRH3','4','02','04','Código','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRH3','4','02','05','Descrição','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRH3','4','02','06','Ativo','Activo','Asset','NRH_ATIVO'} )
aAdd( aSXB, {'NRH3','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRHRO','1','01','DB','Tipo de Despesa','Tipo de Gasto','Expense Type','NRH'} )
aAdd( aSXB, {'NRHRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRHRO','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRHRO','4','01','01','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRHRO','4','01','02','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRHRO','4','02','03','Codigo','Codigo','Code','NRH_COD'} )
aAdd( aSXB, {'NRHRO','4','02','04','Descricao','Descripcion','Description','NRH_DESC'} )
aAdd( aSXB, {'NRHRO','5','01','','','','','NRH->NRH_COD'} )
aAdd( aSXB, {'NRHRO','6','01','','','','','NRH->NRH_ATIVO == "1"'} )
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
aAdd( aSXB, {'NRL','1','01','DB','Subárea jurídica','Subarea juridica','Legal Subarea','NRL'} )
aAdd( aSXB, {'NRL','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRL','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRL','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRL','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRL','4','01','01','Codigo','Codigo','Code','NRL_COD'} )
aAdd( aSXB, {'NRL','4','01','02','Cod area','Cod. Area','Area Code','NRL_CAREA'} )
aAdd( aSXB, {'NRL','4','02','01','Codigo','Codigo','Code','NRL_COD'} )
aAdd( aSXB, {'NRL','4','02','02','Cod area','Cod area','Area Code','NRL_CAREA'} )
aAdd( aSXB, {'NRL','4','02','03','Codigo','Codigo','Code','NRL_COD'} )
aAdd( aSXB, {'NRL','4','02','04','Cod area','Cod. Area','Area Code','NRL_CAREA'} )
aAdd( aSXB, {'NRL','5','01','','','','','NRL->NRL_COD'} )
aAdd( aSXB, {'NRL','6','01','','','','','JURNRLF3()'} )
aAdd( aSXB, {'NRL1','1','01','RE','Subáreas Jurídicas','Subareas Juridicas','Legal Subareas','NRL'} )
aAdd( aSXB, {'NRL1','2','01','01','','','',"JURNRLF3('1', '1')"} )
aAdd( aSXB, {'NRL1','5','01','','','','','NRL->NRL_COD'} )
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
aAdd( aSXB, {'NRN1','1','01','DB','Categ Participantes','Categ Participantes','Employee Category','NRN'} )
aAdd( aSXB, {'NRN1','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRN1','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'NRN1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRN1','4','01','01','Código','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN1','4','01','02','Descrição','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN1','4','01','03','Ativo','Activo','Active','NRN_ATIVO'} )
aAdd( aSXB, {'NRN1','4','02','04','Código','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRN1','4','02','05','Descrição','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRN1','4','02','06','Ativo','Activo','Active','NRN_ATIVO'} )
aAdd( aSXB, {'NRN1','5','01','','','','','NRN->NRN_COD'} )
aAdd( aSXB, {'NRNRO','1','01','DB','Categ Participantes','Categ Participantes','Participant Categ.','NRN'} )
aAdd( aSXB, {'NRNRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRNRO','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRNRO','4','01','01','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRNRO','4','01','02','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRNRO','4','02','03','Codigo','Codigo','Code','NRN_COD'} )
aAdd( aSXB, {'NRNRO','4','02','04','Descricao','Descripcion','Description','NRN_DESC'} )
aAdd( aSXB, {'NRNRO','5','01','','','','','NRN->NRN_COD'} )
aAdd( aSXB, {'NRNRO','6','01','','','','','NRN->NRN_ATIVO == "1"'} )
aAdd( aSXB, {'NRO','1','01','DB','Ato Processual','Acto Procesal','Proceedings','NRO'} )
aAdd( aSXB, {'NRO','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRO','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRO','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRO','4','01','01','Codigo','Codigo','Code','NRO_COD'} )
aAdd( aSXB, {'NRO','4','01','02','Descricao','Descripcion','Description','NRO_DESC'} )
aAdd( aSXB, {'NRO','4','02','03','Codigo','Codigo','Code','NRO_COD'} )
aAdd( aSXB, {'NRO','4','02','04','Descricao','Descripcion','Description','NRO_DESC'} )
aAdd( aSXB, {'NRO','5','01','','','','','NRO->NRO_COD'} )
aAdd( aSXB, {'NRP','1','01','DB','Cargo P/ Escr. Jurid','Cargo P/ Estud. Jur.','Legal Firm Position','NRP'} )
aAdd( aSXB, {'NRP','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRP','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRP','3','01','01','Cadastra Nova','Nuevo Registro','New Register','01'} )
aAdd( aSXB, {'NRP','4','01','01','Codigo','Codigo','Code','NRP_COD'} )
aAdd( aSXB, {'NRP','4','01','02','Descricao','Descripcion','Description','NRP_DESC'} )
aAdd( aSXB, {'NRP','4','02','01','Codigo','Codigo','Code','NRP_COD'} )
aAdd( aSXB, {'NRP','4','02','02','Descricao','Descripcion','Description','NRP_DESC'} )
aAdd( aSXB, {'NRP','5','01','','','','','NRP->NRP_COD'} )
aAdd( aSXB, {'NRP1','1','01','RE','Cargo p/ Escr. Jurid','Cargo p/ Estud. Jur.','Legal Firm Position','NRP'} )
aAdd( aSXB, {'NRP1','2','01','01','','','','JA105F3NRP()'} )
aAdd( aSXB, {'NRP1','5','01','','','','','NRP->NRP_COD'} )
aAdd( aSXB, {'NRS','1','01','DB','Advg. Da Parte Contr','Abog. De Parte Contr','Other Part Attorney','NRS'} )
aAdd( aSXB, {'NRS','2','01','01','Cod AdvgPC','Cod AbogPC','Attorney OP Code',''} )
aAdd( aSXB, {'NRS','2','02','02','Desc Advgpc','Desc Abogpc','Attorney OP Descrip.',''} )
aAdd( aSXB, {'NRS','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRS','4','01','01','Cod Advogado','Cod Abogado','Attorney Code','NRS_CADVPC'} )
aAdd( aSXB, {'NRS','4','01','02','Nome','Nombre','Name','NRS_DADVPC'} )
aAdd( aSXB, {'NRS','4','02','03','Cod Advogado','Cod Abogado','Attorney Code','NRS_CADVPC'} )
aAdd( aSXB, {'NRS','4','02','04','Nome','Nombre','Name','NRS_DADVPC'} )
aAdd( aSXB, {'NRS','5','01','','','','','NRS->NRS_CADVPC'} )
aAdd( aSXB, {'NRT','1','01','DB','Modelo Follow-up','Modelo Follow-up','Follow-up Model','NRT'} )
aAdd( aSXB, {'NRT','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRT','4','01','01','Código','Codigo','Code','NRT_COD'} )
aAdd( aSXB, {'NRT','4','01','02','Tipo gera Fw','Tipo genera Fw','Type generate Fw','NRT_TIPOGF'} )
aAdd( aSXB, {'NRT','4','01','03','Des Tipo Fu','Des Tipo Fu','Des Type Fu','Posicione("NQS",1,xFilial("NQS")+NRT->NRT_CTIPOF,"NQS_DESC")'} )
aAdd( aSXB, {'NRT','4','01','04','Data Tipo','Fecha Tipo','Type Date','NRT_DATAT'} )
aAdd( aSXB, {'NRT','5','01','','','','','NRT->NRT_COD'} )
aAdd( aSXB, {'NRU','1','01','DB','Config. Envio E-Mail','Config. Envio E-Mail','E-mail Send Settings','NRU'} )
aAdd( aSXB, {'NRU','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'NRU','4','01','01','Código','Codigo','Code','NRU_COD'} )
aAdd( aSXB, {'NRU','4','01','02','Descrição','Descripcion','Description','NRU_DESC'} )
aAdd( aSXB, {'NRU','4','01','03','Cópia','Copia','Copy','NRU_CC'} )
aAdd( aSXB, {'NRU','4','01','04','Cópia Oculta','Copia Oculta','Blind Carbon Copy','NRU_CCO'} )
aAdd( aSXB, {'NRU','5','01','','','','','NRU->NRU_COD'} )
aAdd( aSXB, {'NRU','6','01','','','','','NRU->NRU_ATIVA == "1"'} )
aAdd( aSXB, {'NRV','1','01','DB','Categoria E-billing','Categoria E-billing','E-billing Category','NRV'} )
aAdd( aSXB, {'NRV','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRV','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRV','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NRV','4','01','01','Codigo','Codigo','Code','NRV_COD'} )
aAdd( aSXB, {'NRV','4','01','02','Descricao','Descripcion','Description','NRV_DESC'} )
aAdd( aSXB, {'NRV','4','02','01','Codigo','Codigo','Code','NRV_COD'} )
aAdd( aSXB, {'NRV','4','02','02','Descricao','Descripcion','Description','NRV_DESC'} )
aAdd( aSXB, {'NRV','5','01','','','','','NRV->NRV_COD'} )
aAdd( aSXB, {'NRW','1','01','DB','Codigos de Sistema E','Codigos de Sistema E','E-billing System Cod','NRW'} )
aAdd( aSXB, {'NRW','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRW','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRW','3','01','01','Cadastra Nova','Registra Nueva','New Register','01'} )
aAdd( aSXB, {'NRW','4','01','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','01','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','4','02','01','Codigo','Codigo','Code','NRW_COD'} )
aAdd( aSXB, {'NRW','4','02','02','Descricao','Descripcion','Description','NRW_DESC'} )
aAdd( aSXB, {'NRW','5','01','','','','','NRW->NRW_COD'} )
aAdd( aSXB, {'NRX','1','01','DB','Empresas de E-billin','Empresas de E-billin','E-billing Companies','NRX'} )
aAdd( aSXB, {'NRX','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRX','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRX','3','01','01','Cadastra Novo','Registra Nuevo','New Register','01'} )
aAdd( aSXB, {'NRX','4','01','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','01','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','4','02','01','Codigo','Codigo','Code','NRX_COD'} )
aAdd( aSXB, {'NRX','4','02','02','Descricao','Descripcion','Description','NRX_DESC'} )
aAdd( aSXB, {'NRX','5','01','','','','','NRX->NRX_COD'} )
aAdd( aSXB, {'NRY','1','01','DB','Fase E-billing','Fase E-billing','E-billing Phase','NRY'} )
aAdd( aSXB, {'NRY','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'NRY','2','02','01','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRY','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'NRY','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRY','4','01','01','Codigo','Codigo','Code','NRY_CFASE'} )
aAdd( aSXB, {'NRY','4','01','02','Desc Fase','Desc. Fase','Phase Desc.','NRY_DESC'} )
aAdd( aSXB, {'NRY','4','01','03','Cod Fase','Cod. Fase','Phase Code','NRY_CFASE'} )
aAdd( aSXB, {'NRY','4','02','04','Codigo','Codigo','Code','NRY_COD'} )
aAdd( aSXB, {'NRY','4','02','05','Cod Fase','Cod.Fase','Phase Code','NRY_CFASE'} )
aAdd( aSXB, {'NRY','4','02','06','Descricao','Descripcion','Description','NRY_DESC'} )
aAdd( aSXB, {'NRY','5','01','','','','','NRY->NRY_CFASE'} )
aAdd( aSXB, {'NRY','6','01','','','','','@#JA144LDS("1")'} )
aAdd( aSXB, {'NRYNUE','1','01','DB','F EBill Time-Sheet','F EBill Time-Sheet','Time Sheet EBill F','NRY'} )
aAdd( aSXB, {'NRYNUE','2','01','05','Cód Fase','Cod Fase','Stage Code',''} )
aAdd( aSXB, {'NRYNUE','2','02','03','Desc Fase','Desc Fase','Stage Description',''} )
aAdd( aSXB, {'NRYNUE','4','01','01','Cód Fase','Cod Fase','Stage Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','4','01','02','Desc Fase','Desc Fase','Stage Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUE','4','02','03','Cód Fase','Cod Fase','Stage Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','4','02','04','Desc Fase','Desc Fase','Stage Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUE','5','01','','','','','NRY->NRY_CFASE'} )
aAdd( aSXB, {'NRYNUE','6','01','','','','',"NRY->NRY_CDOC==JAEMPEBILL(FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'))"} )
aAdd( aSXB, {'NRYNUH','1','01','DB','Fase e-billing','Fase e-billing','E-billing Phase','NRY'} )
aAdd( aSXB, {'NRYNUH','2','01','04','Cod Padrao+Cod Fase','Cod Estand+Cod Etapa','Stand Cd + Phase Cd',''} )
aAdd( aSXB, {'NRYNUH','2','02','03','Desc Fase','Desc Etapa','Phase Desc.',''} )
aAdd( aSXB, {'NRYNUH','2','03','05','Cód Fase','Cod etapa','Phase Code',''} )
aAdd( aSXB, {'NRYNUH','4','01','01','Cód Fase','Cod etapa','Phase Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUH','4','01','02','Descrição','Descripcion','Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUH','4','02','03','Cód Fase','Cod etapa','Phase Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUH','4','02','04','Descrição','Descripcion','Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUH','4','03','05','Cód Fase','Cod etapa','Phase Code','NRY_CFASE'} )
aAdd( aSXB, {'NRYNUH','4','03','06','Descrição','Descripcion','Description','NRY_DESC'} )
aAdd( aSXB, {'NRYNUH','5','01','','','','','NRY->NRY_CFASE'} )
aAdd( aSXB, {'NRYNUH','6','01','','','','','NRY->NRY_CDOC==JAEMPEBILL(SA1->A1_COD, SA1->A1_LOJA)'} )
aAdd( aSXB, {'NRZ','1','01','DB','Tarefa E-billing','Tarea E-billing','E-billing Task','NRZ'} )
aAdd( aSXB, {'NRZ','2','01','01','Cod Fase','Cod.Fase','Phase Code',''} )
aAdd( aSXB, {'NRZ','2','02','01','Descricao','Descripción','Description',''} )
aAdd( aSXB, {'NRZ','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'NRZ','4','01','01','Cod Fase','Cod.Fase','Phase Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZ','4','01','02','Desc Fase','Descr.Fase','Phase Desc.','NRZ_DESC'} )
aAdd( aSXB, {'NRZ','4','02','01','Cod Fase','Cod Fase','Phase Code','NRZ_CFASE'} )
aAdd( aSXB, {'NRZ','4','02','02','Desc Fase','Desc Fase','Phase Descr.','NRZ_DFASE'} )
aAdd( aSXB, {'NRZ','4','02','03','Cod Fase','Cod.Fase','Phase Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZ','4','02','04','Desc Fase','Descr.Fase','Phase Desc.','NRZ_DESC'} )
aAdd( aSXB, {'NRZ','5','01','','','','','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZ','5','02','','','','','NRZ->NRZ_COD'} )
aAdd( aSXB, {'NRZ','6','01','','','','','JA144LDS("2")'} )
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
aAdd( aSXB, {'NRZNUH','1','01','DB','Tarefa E-billing','Tarea E-billing','E-billing Task','NRZ'} )
aAdd( aSXB, {'NRZNUH','2','01','02','Cod Padrao+Cod Fase','Cod Estand+Cod Etapa','Stand Cd + Phase Cd',''} )
aAdd( aSXB, {'NRZNUH','2','02','03','Cod Padrao+Cod Fase','Cod Estand+Cod Etapa','Stand Cd + Phase Cd',''} )
aAdd( aSXB, {'NRZNUH','4','01','01','Cód Tarefa','Cod tarea','Task Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUH','4','01','02','Desc Tarefa','Desc tarea','Task Description','NRZ_DESC'} )
aAdd( aSXB, {'NRZNUH','4','02','03','Cód Tarefa','Cod tarea','Task Code','NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUH','4','02','04','Desc Tarefa','Desc tarea','Task Description','NRZ_DESC'} )
aAdd( aSXB, {'NRZNUH','5','01','','','','','NRZ->NRZ_CTAREF'} )
aAdd( aSXB, {'NRZNUH','6','01','','','','','NRZ->NRZ_CDOC==JAEMPEBILL(SA1->A1_COD,SA1->A1_LOJA).AND.NRZ->NRZ_CFASE==JA148VTAEB()'} )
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
aAdd( aSXB, {'SAL','1','01','DB','Grupos de Aprovação','Grupos de Aprobacion','Approval Groups','SAL'} )
aAdd( aSXB, {'SAL','2','01','01','Código do Grupo','Codigo del Grupo','Group Code',''} )
aAdd( aSXB, {'SAL','4','01','01','Grupo','Grupo','Group','AL_COD'} )
aAdd( aSXB, {'SAL','4','01','02','Nome Aprovador','Nombre del Aprobador',"Approver's Name",'UsrRetName(AL_USER)'} )
aAdd( aSXB, {'SAL','4','01','03','Nivel','Nivel','Level','AL_NIVEL'} )
aAdd( aSXB, {'SAL','5','01','','','','','SAL->AL_COD'} )
aAdd( aSXB, {'SB1','1','01','DB','Produto','Producto','Product','SB1FA093SB1();Config;SBP->BP_BASE'} )
aAdd( aSXB, {'SB1','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SB1','2','02','03','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'SB1','2','03','04','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'SB1','3','01','01','Cadastra Novo','Registra nuevo','Add New','01#A010INCLUI#A010VISUL'} )
aAdd( aSXB, {'SB1','4','01','01','Código','Codigo','Code','B1_COD'} )
aAdd( aSXB, {'SB1','4','01','02','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','4','02','03','Código','Codigo','Code','B1_COD'} )
aAdd( aSXB, {'SB1','4','02','04','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','4','03','05','Grupo','Grupo','Group','B1_GRUPO'} )
aAdd( aSXB, {'SB1','4','03','06','Descrição','Descripcion','Description','B1_DESC'} )
aAdd( aSXB, {'SB1','5','01','','','','','SB1->B1_COD'} )
aAdd( aSXB, {'SF5','1','01','DB','Tipo de Movimentação','Tipo de Movimiento','Movement Type','SF5'} )
aAdd( aSXB, {'SF5','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SF5','4','01','01','COD','COD','CODE','F5_CODIGO'} )
aAdd( aSXB, {'SF5','4','01','02','TP','TP','TYPE','F5_TIPO'} )
aAdd( aSXB, {'SF5','4','01','03','APROP','APROP','APPROP.','F5_APROPR'} )
aAdd( aSXB, {'SF5','4','01','04','AT.EMP.','AT. EMP.','AT Allocations','F5_ATUEMP'} )
aAdd( aSXB, {'SF5','4','01','05','TRANS.MOD','TRANS. MOD.','TRANSACTION MOD.','F5_TRANMOD'} )
aAdd( aSXB, {'SF5','4','01','06','TEXTO','TEXTO','TEXT','F5_TEXTO'} )
aAdd( aSXB, {'SF5','5','01','','','','','SF5->F5_CODIGO'} )
aAdd( aSXB, {'ST9','1','01','DB','Bens','Bienes','Goods','ST9'} )
aAdd( aSXB, {'ST9','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'ST9','2','02','05','Nome','Nombre','Name',''} )
aAdd( aSXB, {'ST9','2','03','04','Familia','Familia','Family',''} )
aAdd( aSXB, {'ST9','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01###MNTA080(,.T.)#MNTA080(,,RECNO(),1)'} )
aAdd( aSXB, {'ST9','4','01','01','Codigo','Codigo','Code','T9_CODBEM'} )
aAdd( aSXB, {'ST9','4','01','02','Nome','Nombre','Name','T9_NOME'} )
aAdd( aSXB, {'ST9','4','02','03','Codigo','Codigo','Code','T9_CODBEM'} )
aAdd( aSXB, {'ST9','4','02','04','Nome','Nombre','Name','T9_NOME'} )
aAdd( aSXB, {'ST9','4','02','05','Familia','Familia','Family','T9_CODFAMI'} )
aAdd( aSXB, {'ST9','4','03','06','Nome','Nombre','Name','T9_NOME'} )
aAdd( aSXB, {'ST9','4','03','07','Familia','Familia','Family','T9_CODFAMI'} )
aAdd( aSXB, {'ST9','5','01','','','','','ST9->T9_CODBEM'} )
aAdd( aSXB, {'ST9','6','01','','','','',"ST9->T9_SITMAN == 'A' .And. ST9->T9_SITBEM == 'A'"} )
aAdd( aSXB, {'SU5','1','01','DB','Contatos','Contactos','Contacts','SU5'} )
aAdd( aSXB, {'SU5','2','01','01','Código','Codigo','Code',''} )
aAdd( aSXB, {'SU5','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'SU5','2','03','03','Telefone Residencial','Telefono Residencial','Home Phone',''} )
aAdd( aSXB, {'SU5','2','04','04','Telefone Celular','Telefono Celular','Mobile Number',''} )
aAdd( aSXB, {'SU5','2','05','05','Telefone Comercial 1','Telefono Comercial 1','Business Phone 1',''} )
aAdd( aSXB, {'SU5','2','06','06','Telefone Comercial 2','Telefono Comercial 2','Business Phone 2',''} )
aAdd( aSXB, {'SU5','2','07','07','Fax','Fax','Fax',''} )
aAdd( aSXB, {'SU5','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01#A70INCLUI()#A70Visual()'} )
aAdd( aSXB, {'SU5','4','01','01','Código','Codigo','Code','U5_CODCONT'} )
aAdd( aSXB, {'SU5','4','01','02','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','02','03','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','02','04','Código Contato','Codigo Contacto','Contact Code','U5_CODCONT'} )
aAdd( aSXB, {'SU5','4','03','05','Telefone Residencial','Telefono Residencial','Home Phone','U5_FONE'} )
aAdd( aSXB, {'SU5','4','03','06','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','04','07','Telefone Celular','Telefono Celular','Mobile Number','U5_CELULAR'} )
aAdd( aSXB, {'SU5','4','04','08','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','05','09','Telefone Comercial 1','Telefono Comercial 1','Business Phone 1','U5_FCOM1'} )
aAdd( aSXB, {'SU5','4','05','10','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','06','11','Telefone Comercial 2','Telefono Comercial 2','Business Phone 2','U5_FCOM2'} )
aAdd( aSXB, {'SU5','4','06','12','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','4','07','13','Fax','Fax','Fax','U5_FAX'} )
aAdd( aSXB, {'SU5','4','07','14','Nome do Contato','Nombre del Contacto','Contact Name','U5_CONTAT'} )
aAdd( aSXB, {'SU5','5','01','','','','','SU5->U5_CODCONT'} )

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

aAdd( aSX9, {'NQ1','001','NUQ','NQ1_COD','NUQ_CNATUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ4','001','NSZ','NQ4_COD','NSZ_COBJET','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ4','002','NQJ','NQ4_COD','NQJ_COBJET','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','001','NTD','NQ6_COD','NTD_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','002','NUQ','NQ6_COD','NUQ_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','003','NU3','NQ6_COD','NU3_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ6','004','NQC','NQ6_COD','NQC_CCOMAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','001','NSY','NQ7_COD','NSY_CPROG','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','002','NSZ','NQ7_COD','NSZ_CPRHIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','003','NSZ','NQ7_COD','NSZ_CPROGN','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ7','004','NQ4','NQ7_COD','NQ4_CPROG','S','1','N','','S','S'} )
aAdd( aSX9, {'NQ9','001','NQR','NQ9_CODRPT','NQR_COD','S','1','N','','','S'} )
aAdd( aSX9, {'NQ9','002','NQK','NQ9_COD','NQK_CCAMPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQA','001','NT9','NQA_COD','NT9_CTPENV','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','001','NWA','NQB_COD','NWA_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','002','NTG','NQB_COD','NTG_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQB','003','NQL','NQB_COD','NQL_CESPEC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','001','NQE','NQC_COD','NQE_CLOC2N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','002','NTD','NQC_COD','NTD_CFORO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQC','003','NUQ','NQC_COD','NUQ_CLOC2N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','001','NTD','NQE_CLOC2N+NQE_COD','NTD_CFORO+NTD_CVARA','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','002','NTD','NQE_COD','NTD_CVARA','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','003','NUQ','NQE_COD','NUQ_CLOC3N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQE','004','NY3','NQE_COD+NQE_CLOC2N','NY3_CLOC3N','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','001','NT4','NQG_COD','NT4_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','002','NTA','NQG_COD','NTA_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','003','NRT','NQG_COD','NRT_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQG','004','NRO','NQG_COD','NRO_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','001','NTD','NQH_COD','NTD_CODJUI','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','002','NT4','NQH_COD','NT4_CJZREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','003','NT4','NQH_COD','NT4_CJZREV','S','1','N','','S','S'} )
aAdd( aSX9, {'NQH','004','NT4','NQH_COD','NT4_CJZVOG','S','1','N','','S','S'} )
aAdd( aSX9, {'NQI','001','NSZ','NQI_COD','NSZ_CMOENC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQL','001','NT4','NQL_COD','NT4_CASSIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQL','002','NT4','NQL_COD','NT4_CPERIT','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','001','NRT','NQM_COD','NRT_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','002','NTA','NQM_COD','NTA_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQM','003','NTF','NQM_COD','NTF_CPREPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','001','NRT','NQN_COD','NRT_CRESUL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','002','NTA','NQN_COD','NTA_CRESUL','S','1','N','','S','S'} )
aAdd( aSX9, {'NQN','003','NTF','NQN_COD','NTF_CRESPA','S','1','N','','S','S'} )
aAdd( aSX9, {'NQO','001','NSZ','NQO_COD','NSZ_CRITO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','001','NUQ','NQQ_COD','NUQ_CDECIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','002','NRO','NQQ_COD','NRO_CDECIS','S','1','N','','S','S'} )
aAdd( aSX9, {'NQQ','003','NSY','NQQ_COD','NSY_CDECPE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQR','001','NQY','NQR_COD','NQY_CRPT','S','1','N','','S','S'} )
aAdd( aSX9, {'NQR','002','NTF','NQR_COD','NTF_CADVCR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQS','001','NRT','NQS_COD','NRT_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NQS','002','NTA','NQS_COD','NTA_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NQU','001','NUQ','NQU_COD','NUQ_CTIPAC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQU','002','NTW','NQU_COD','NTW_CTIPAC','S','1','N','','S','S'} )
aAdd( aSX9, {'NQV','001','NU2','NQV_COD','NU2_CTIPOE','S','1','N','','S','S'} )
aAdd( aSX9, {'NQW','001','NT2','NQW_COD','NT2_CTPGAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NQX','001','NUV','NQX_COD','NUV_CMOTIV','S','1','N','','S','S'} )
aAdd( aSX9, {'NQY','001','NQK','NQY_COD','NQK_CCONF','S','1','N','','S','S'} )
aAdd( aSX9, {'NQY','002','NVL','NQY_COD','NVL_CODCON','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','001','NT5','NR1_COD','NT5_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','002','NX0','NR1_COD','NX0_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','003','NR2','NR1_COD','NR2_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','004','NYY','NR1_COD','NYY_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','005','NR4','NR1_COD','NR4_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','006','NUH','NR1_COD','NUH_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','007','NUH','NR1_COD','NUH_CIDIO2','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','008','NVV','NR1_COD','NVV_CIDIO1','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','009','NVE','NR1_COD','NVE_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','010','NT0','NR1_COD','NT0_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','011','NT7','NR1_COD','NT7_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','012','NXL','NR1_COD','NXL_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','013','NXA','NR1_COD','NXA_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','014','NXA','NR1_COD','NXA_CIDIO2','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','015','NW2','NR1_COD','NW2_CIDIO','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','016','NW2','NR1_COD','NW2_CIDIO2','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','017','NR3','NR1_COD','NR3_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR1','018','NR5','NR1_COD','NR5_CIDIOM','S','1','N','','S','S'} )
aAdd( aSX9, {'NR7','001','NR8','NR7_COD','NR8_CSERVI','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','001','NVV','NR9_COD','NVV_CTPFAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','002','NT1','NR9_COD','NT1_CTPFTU','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','003','NT0','NR9_COD','NT0_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','004','NW2','NR9_COD','NW2_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NR9','005','NXA','NR9_COD','NXA_CTIPOF','S','1','N','','S','S'} )
aAdd( aSX9, {'NRA','001','NT0','NRA_COD','NT0_CTPHON','S','1','N','','S','S'} )
aAdd( aSX9, {'NRA','002','NTH','NRA_COD','NTH_CTPHON','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','001','NVI','NRB_COD','NVI_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','002','SEU','NRB_COD','EU_GRPJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','003','NRQ','NRB_COD','NRQ_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','004','NVE','NRB_COD','NVE_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','005','FJ4','NRB_COD','FJ4_GRPJUR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','006','NRL','NRB_COD','NRL_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','007','NUU','NRB_COD','NUU_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','008','NSZ','NRB_COD','NSZ_CAREAJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRB','009','NYL','NRB_COD','NYL_CAREA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','001','NUB','NRC_COD','NUB_CTPATI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','002','NR5','NRC_COD','NR5_CTATV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','003','NUE','NRC_COD','NUE_CATIVI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','004','NS1','NRC_COD','NS1_CATIVJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRC','005','NTJ','NRC_COD','NTJ_CTPATV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','001','NS5','NRD_COD','NS5_CSERV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','002','NXO','NRD_COD','NXO_CSRVTJ','S','1','N','','N','S'} )
aAdd( aSX9, {'NRD','003','NV4','NRD_COD','NV4_CTPSRV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','004','NTS','NRD_COD','NTS_CSERV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','005','NWM','NRD_COD','NWM_CTPSRV','S','1','N','','S','S'} )
aAdd( aSX9, {'NRD','006','NR3','NRD_COD','NR3_CITABE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','001','NVE','NRE_COD','NVE_CTABS','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','002','NS5','NRE_COD','NS5_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','003','NU1','NRE_COD','NU1_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRE','004','NUU','NRE_COD','NUU_CTABS','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','001','NTV','NRF_COD','NTV_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','002','NVP','NRF_COD','NVP_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','003','NSD','NRF_COD','NSD_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','004','NVE','NRF_COD','NVE_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','005','NUH','NRF_COD','NUH_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','006','NS9','NRF_COD','NS9_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','007','NTT','NRF_COD','NTT_CTAB','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','008','NTR','NRF_COD','NTR_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRF','009','NUU','NRF_COD','NUU_CTABH','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','001','NUH','NRG_COD','NUH_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','002','NXP','NRG_COD','NXP_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','003','NXG','NRG_COD','NXG_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRG','004','NXA','NRG_COD','NXA_CCARTA','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','001','FJ4','NRH_COD','FJ4_TIPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','002','NRD','NRH_COD','NRD_CDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','003','NRM','NRH_COD','NRM_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','004','NS4','NRH_COD','NS4_CDESPJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','005','NUC','NRH_COD','NUC_CTPDES','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','006','SEU','NRH_COD','EU_TIPDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','007','NTK','NRH_COD','NTK_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','008','NWZ','NRH_COD','NWZ_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','009','NVY','NRH_COD','NVY_CTPDSP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','010','NR4','NRH_COD','NR4_CTDESP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','011','NYY','NRH_COD','NYY_TIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRH','012','NYV','NRH_COD','NYV_TIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','001','NU9','NRI_TIPO','NU9_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','002','NVF','NRI_COD','NVF_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','003','NU9','NRI_COD','NU9_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','004','NUK','NRI_COD','NUK_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRI','005','NUD','NRI_COD','NUD_CTPORI','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','001','NUH','NRJ_COD','NUH_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','002','NUA','NRJ_COD','NUA_CTPREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','003','NXP','NRJ_COD','NXP_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','004','NT0','NRJ_COD','NT0_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','005','NXA','NRJ_COD','NXA_TPREL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRJ','006','NW2','NRJ_COD','NW2_CRELAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','001','NU1','NRK_COD','NU1_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','002','NRE','NRK_COD','NRE_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRK','003','NRD','NRK_COD','NRD_CTIPO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','001','NVE','NRL_COD','NVE_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','002','NSZ','NRL_COD','NSZ_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRL','003','NUU','NRL_COD','NUU_CSUBAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','001','NV1','NRN_COD','NV1_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','002','NR2','NRN_COD','NR2_CATPAR','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','003','NSD','NRN_COD','NSD_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','004','NUR','NRN_COD','NUR_CCAT','S','1','1','','','S'} )
aAdd( aSX9, {'NRN','005','NS2','NRN_COD','NS2_CCATEJ','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','006','NV0','NRN_COD','NV0_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','007','NUS','NRN_COD','NUS_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','008','NV2','NRN_COD','NV2_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','009','NTU','NRN_COD','NTU_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','010','NS9','NRN_COD','NS9_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRN','011','NTT','NRN_COD','NTT_CCAT','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','001','NQS','NRO_COD','NQS_CSUGES','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','002','NT4','NRO_COD','NT4_CATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','003','NTA','NRO_COD','NTA_CATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRO','004','NRT','NRO_COD','NRT_CSUATO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRP','001','NU0','NRP_COD','NU0_CCARGO','S','1','N','','S','S'} )
aAdd( aSX9, {'NRP','002','NT9','NRP_COD','NT9_CCGECL','S','1','N','','S','S'} )
aAdd( aSX9, {'NRS','001','NT9','NRS_CADVPC','NT9_CADVPC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','001','NRR','NRT_COD','NRR_CFOLWP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','002','NVD','NRT_COD','NVD_CTFPAD','S','1','N','','S','S'} )
aAdd( aSX9, {'NRT','003','NRO','NRT_COD','NRO_CFWPAD','S','1','N','','S','S'} )
aAdd( aSX9, {'NRV','001','NS2','NRV_CDOC+NRV_COD','NS2_CDOC+NS2_CCATE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRV','002','NS2','NRV_COD','NS2_CCATE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','001','NRY','NRW_COD','NRY_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','002','NS1','NRW_COD','NS1_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','003','NRZ','NRW_COD','NRZ_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','004','NRX','NRW_COD','NRX_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','005','NXO','NRW_COD','NXO_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','006','NXN','NRW_COD','NXN_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','007','NRV','NRW_COD','NRV_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','008','NS0','NRW_COD','NS0_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','009','NS3','NRW_COD','NS3_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','010','NS4','NRW_COD','NS4_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRW','011','NS2','NRW_COD','NS2_CDOC','S','1','N','','S','S'} )
aAdd( aSX9, {'NRX','001','NUH','NRX_COD','NUH_CEMP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRX','002','NTQ','NRX_COD','NTQ_CEMP','S','1','N','','S','S'} )
aAdd( aSX9, {'NRY','001','NRZ','NRY_COD','NRZ_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRY','002','NRZ','NRY_CDOC+NRY_COD','NRZ_CDOC+NRZ_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRY','003','NUE','NRY_CFASE','NUE_CFASE','S','1','N','','S','S'} )
aAdd( aSX9, {'NRZ','001','NUE','NRZ_CTAREF','NUE_CTAREF','S','1','N','','S','S'} )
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
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQ0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNQ0_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome da Tabela' )

PutHelp( "PNQ0_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da Tabela' )

PutHelp( "PNQ0_DTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_DTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Apelido da Tabela' )

PutHelp( "PNQ0_APELID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_APELID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Agrupa Campos?' )

PutHelp( "PNQ0_AGRUPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ0_AGRUPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Natureza Jurídica' )

PutHelp( "PNQ1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da natureza' )

PutHelp( "PNQ1_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ1_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da natureza' )

PutHelp( "PNQ1_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ1_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo da natureza: incidente,' )
aAdd( aHlpPor, 'natureza ou recurso' )

PutHelp( "PNQ1_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ1_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a natureza é referente a' )
aAdd( aHlpPor, 'processo origem' )

PutHelp( "PNQ1_ORIGEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ1_ORIGEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQ2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNQ2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Tabela' )

PutHelp( "PNQ2_CTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_CTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tabela do relacionamento' )

PutHelp( "PNQ2_TABELA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_TABELA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Tabela Relacionament' )

PutHelp( "PNQ2_DTABEL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_DTABEL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Apelido' )

PutHelp( "PNQ2_APELID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_APELID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filtro' )

PutHelp( "PNQ2_FILTRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ2_FILTRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQ3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Assunto Juridico' )

PutHelp( "PNQ3_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ3_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Usuário' )

PutHelp( "PNQ3_CUSER ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ3_CUSER" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Número da Sessão' )

PutHelp( "PNQ3_SECAO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ3_SECAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo responsavel por armazenar o codigo' )
aAdd( aHlpPor, 'da filial origem.' )

PutHelp( "PNQ3_FILORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ3_FILORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Objeto Jurídico' )

PutHelp( "PNQ4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do objeto' )

PutHelp( "PNQ4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do objeto' )

PutHelp( "PNQ4_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual esfera do objeto :' )
aAdd( aHlpPor, 'municipal, estadual ou federal' )

PutHelp( "PNQ4_ESFERA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_ESFERA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do prognóstico sugerido pelo' )
aAdd( aHlpPor, 'objeto' )

PutHelp( "PNQ4_CPROG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_CPROG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do prognóstico sugerido pelo' )
aAdd( aHlpPor, 'objeto' )

PutHelp( "PNQ4_DPROG ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ4_DPROG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQ5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da configuração' )

PutHelp( "PNQ5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição da configuração' )

PutHelp( "PNQ5_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ5_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de código do usuário logado no' )
aAdd( aHlpPor, 'Protheus' )

PutHelp( "PNQ5_USER  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ5_USER" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de configuração 1 -' )
aAdd( aHlpPor, 'Pessoal 2 - Publica.' )

PutHelp( "PNQ5_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ5_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Comarca' )

PutHelp( "PNQ6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da comarca' )

PutHelp( "PNQ6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da comarca' )

PutHelp( "PNQ6_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ6_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'UF da comarca' )

PutHelp( "PNQ6_UF    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ6_UF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Prognóstico' )

PutHelp( "PNQ7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Prognostico' )

PutHelp( "PNQ7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Prognostico' )

PutHelp( "PNQ7_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ7_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Porcentagem Prognostico' )

PutHelp( "PNQ7_PORCEN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ7_PORCEN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Incide IR' )

PutHelp( "PNQ7_IR    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ7_IR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQ8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Configuracao' )

PutHelp( "PNQ8_CCONFG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_CCONFG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Campo' )

PutHelp( "PNQ8_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Titulo do campo' )

PutHelp( "PNQ8_TITCAM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_TITCAM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tabela de 1. nivel' )

PutHelp( "PNQ8_TAB1NV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_TAB1NV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Apelido Tabela 1. Nivel' )

PutHelp( "PNQ8_APE1NV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_APE1NV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tabela de 2.Nivel' )

PutHelp( "PNQ8_TAB2NV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_TAB2NV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Apelido Tabela 2.Nivel' )

PutHelp( "PNQ8_APE2NV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_APE2NV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Campo Tela' )

PutHelp( "PNQ8_CAMPOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_CAMPOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ordem' )

PutHelp( "PNQ8_ORDEM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_ORDEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filtro' )

PutHelp( "PNQ8_FILTRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ8_FILTRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQ9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Campo Relatório' )

PutHelp( "PNQ9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição do Campo' )

PutHelp( "PNQ9_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Número de Parametro' )

PutHelp( "PNQ9_PARAM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_PARAM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Relatório' )

PutHelp( "PNQ9_CODRPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_CODRPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Relatório' )

PutHelp( "PNQ9_DESRPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQ9_DESRPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de Tipo' )
aAdd( aHlpPor, 'de Envolvimento' )

PutHelp( "PNQA_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de envolvimento' )

PutHelp( "PNQA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de envolvimento' )

PutHelp( "PNQA_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o envolvido vinculado com esse' )
aAdd( aHlpPor, 'tipo de envolvimento sofrerá avaliação' )

PutHelp( "PNQA_AVALIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_AVALIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de envolvimento é será' )
aAdd( aHlpPor, 'utilizado para o envolvido do tipo Pólo' )
aAdd( aHlpPor, 'Ativo' )

PutHelp( "PNQA_POLOAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_POLOAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de envolvimento é será' )
aAdd( aHlpPor, 'utilizado para o envolvido do tipo Pólo' )
aAdd( aHlpPor, 'Passivo' )

PutHelp( "PNQA_POLOPA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_POLOPA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de envolvimento é será' )
aAdd( aHlpPor, 'utilizado para o envolvido do tipo' )
aAdd( aHlpPor, 'Terceiro Interessado' )

PutHelp( "PNQA_TERCIN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_TERCIN" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sociedade Envolvida' )

PutHelp( "PNQA_SOCIED", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_SOCIED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Participação Societária' )

PutHelp( "PNQA_PARTIC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_PARTIC" )

aHlpPor := {}
aAdd( aHlpPor, 'Administração' )

PutHelp( "PNQA_ADMINI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQA_ADMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Especialidade' )

PutHelp( "PNQB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da especialidade' )

PutHelp( "PNQB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da especialidade' )

PutHelp( "PNQB_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQB_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Localização de 2º' )
aAdd( aHlpPor, 'Nível' )

PutHelp( "PNQC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código localização de 2º nível' )

PutHelp( "PNQC_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição localização de 2º nível' )

PutHelp( "PNQC_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da comarca' )

PutHelp( "PNQC_CCOMAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_CCOMAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a localização de 2º nível é' )
aAdd( aHlpPor, 'para 1ª instância, 2ª instância ou' )
aAdd( aHlpPor, 'tribunal superior' )

PutHelp( "PNQC_INSTAN", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_INSTAN" )

aHlpPor := {}
aAdd( aHlpPor, 'Endereço da localização de 2º nível' )

PutHelp( "PNQC_ENDERE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQC_ENDERE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do produto utilizado. Tecla F3' )
aAdd( aHlpPor, 'disponível.' )

PutHelp( "PNQD_CODPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CODPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade utilizada do produto.' )

PutHelp( "PNQD_QTDPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_QTDPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Custo total da manutenção/' )
aAdd( aHlpPor, 'abastecimento.' )

PutHelp( "PNQD_CUSTO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CUSTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Armazém.' )

PutHelp( "PNQD_LOCAL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_LOCAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Contador (KM / HR)' )

PutHelp( "PNQD_CONT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CONT" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do abastecimento: I=Inicial;' )
aAdd( aHlpPor, 'A=Abastecimento; M=Manutencao;' )
aAdd( aHlpPor, 'P=Pagamento; F=Final' )

PutHelp( "PNQD_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento.' )

PutHelp( "PNQD_DOC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_DOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contábil.' )

PutHelp( "PNQD_CONTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Centro de Custo.' )

PutHelp( "PNQD_CC    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Equipamento. Tecla F3' )
aAdd( aHlpPor, 'disponível.' )

PutHelp( "PNQD_CODEQU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CODEQU" )

aHlpPor := {}
aAdd( aHlpPor, 'Classe de valor.' )

PutHelp( "PNQD_CLVL  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CLVL" )

aHlpPor := {}
aAdd( aHlpPor, 'Item contábil.' )

PutHelp( "PNQD_ITEMCT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_ITEMCT" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da manutenção/abastecimento.' )

PutHelp( "PNQD_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Hora da manutenção/abastecimento.' )

PutHelp( "PNQD_HORA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_HORA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Safra.' )

PutHelp( "PNQD_SAFRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_SAFRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da fazenda.' )

PutHelp( "PNQD_FAZ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_FAZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Serviço.' )

PutHelp( "PNQD_CODSRV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQD_CODSRV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Localização de 3º' )
aAdd( aHlpPor, 'Nível' )

PutHelp( "PNQE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código localização de 3º nível' )

PutHelp( "PNQE_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQE_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição localização de 3º nível' )

PutHelp( "PNQE_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQE_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código localização de 2º nível' )

PutHelp( "PNQE_CLOC2N", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQE_CLOC2N" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do acerto.' )

PutHelp( "PNQF_DATACR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_DATACR" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do aprovador.' )

PutHelp( "PNQF_APROVA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_APROVA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Funcionário.' )

PutHelp( "PNQF_CODMDO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_CODMDO" )

aHlpPor := {}
aAdd( aHlpPor, 'Data do serviço.' )

PutHelp( "PNQF_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Safra.' )

PutHelp( "PNQF_SAFRA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_SAFRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da fazenda.' )

PutHelp( "PNQF_FAZ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_FAZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor da diária do funcionário.' )

PutHelp( "PNQF_VALOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_VALOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento.' )

PutHelp( "PNQF_DOC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQF_DOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de Fase' )
aAdd( aHlpPor, 'Processual' )

PutHelp( "PNQG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da fase' )

PutHelp( "PNQG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da fase' )

PutHelp( "PNQG_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQG_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a prioridade da fase' )

PutHelp( "PNQG_PRIORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQG_PRIORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de Juiz' )

PutHelp( "PNQH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do juiz' )

PutHelp( "PNQH_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQH_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do juiz' )

PutHelp( "PNQH_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQH_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo do Juiz. 1=Juiz de 1ª' )
aAdd( aHlpPor, 'Instância / 2=Desembargador (quando o' )
aAdd( aHlpPor, 'assunto for de 2ª instância) /' )
aAdd( aHlpPor, '3=Ministro (quando o assunto for de' )
aAdd( aHlpPor, 'Trib. Superior)' )

PutHelp( "PNQH_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQH_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do motivo' )

PutHelp( "PNQI_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQI_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo' )

PutHelp( "PNQI_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQI_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o motivo irá sugerir o' )
aAdd( aHlpPor, 'preenchimento do campo de cancelado como' )
aAdd( aHlpPor, '1=Sim / 2=Não' )

PutHelp( "PNQI_SUGEST", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQI_SUGEST" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Pedido Verba' )

PutHelp( "PNQJ_CPEDID", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQJ_CPEDID" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo do Objeto' )

PutHelp( "PNQJ_COBJET", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQJ_COBJET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Objeto' )

PutHelp( "PNQJ_DOBJET", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQJ_DOBJET" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Configuracao' )

PutHelp( "PNQK_CCONF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_CCONF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao da Configuracao' )

PutHelp( "PNQK_DCONF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_DCONF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Campo' )

PutHelp( "PNQK_CCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_CCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Campo' )

PutHelp( "PNQK_DCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_DCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Imprimir Campo Relatorio' )

PutHelp( "PNQK_IMPRIM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_IMPRIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Display do Campo' )

PutHelp( "PNQK_DISPLY", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQK_DISPLY" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Especialista Jurídico' )

PutHelp( "PNQL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do especialista jurídico' )

PutHelp( "PNQL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do especialista jurídico' )

PutHelp( "PNQL_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQL_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da especialidade' )

PutHelp( "PNQL_CESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQL_CESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da especialidade' )

PutHelp( "PNQL_DESPEC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQL_DESPEC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de' )
aAdd( aHlpPor, 'Preposto' )

PutHelp( "PNQM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do preposto' )

PutHelp( "PNQM_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQM_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do preposto' )

PutHelp( "PNQM_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQM_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Telefone do Preposto' )

PutHelp( "PNQM_TELEFO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQM_TELEFO" )

aHlpPor := {}
aAdd( aHlpPor, 'E-mail do Preposto' )

PutHelp( "PNQM_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQM_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNQN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do resultado de follow-up' )

PutHelp( "PNQN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do resultado de follow-up' )

PutHelp( "PNQN_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQN_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Resultado: 1=Pendente;' )
aAdd( aHlpPor, '2=Concluído; 3=Cancelado' )

PutHelp( "PNQN_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQN_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de Rito' )

PutHelp( "PNQO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do rito' )

PutHelp( "PNQO_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQO_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do rito' )

PutHelp( "PNQO_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQO_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da aferição.' )

PutHelp( "PNQP_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQP_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do pluviômetro.' )

PutHelp( "PNQP_CODPLU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQP_CODPLU" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de leitura.' )

PutHelp( "PNQP_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQP_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Indice pluviométrico.' )

PutHelp( "PNQP_INDICE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQP_INDICE" )

aHlpPor := {}
aAdd( aHlpPor, 'Observação da leitura.' )

PutHelp( "PNQP_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQP_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )

PutHelp( "PNQQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo Sequencial' )

PutHelp( "PNQQ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQQ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da decisão do processo.' )

PutHelp( "PNQQ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQQ_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do Relatório' )

PutHelp( "PNQR_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQR_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Relatório' )

PutHelp( "PNQR_NOMRPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQR_NOMRPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo Follow-up' )

PutHelp( "PNQS_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Follow-up' )

PutHelp( "PNQS_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo' )

PutHelp( "PNQS_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição deHora Marcada' )

PutHelp( "PNQS_HORAM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_HORAM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Duracao Tipo de Follow-up' )

PutHelp( "PNQS_DURACA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DURACA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Abreviada' )

PutHelp( "PNQS_DESCR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DESCR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Avaliacao Obrigatoria?' )

PutHelp( "PNQS_AVALIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_AVALIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sugere Andamento' )

PutHelp( "PNQS_SUGERE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_SUGERE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Andamento' )

PutHelp( "PNQS_DESCRI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DESCRI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Sugestao Ato' )

PutHelp( "PNQS_CSUGES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_CSUGES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Sugestao Ato' )

PutHelp( "PNQS_DSUGES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DSUGES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sugere Descricao Padrao?' )

PutHelp( "PNQS_SUGDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_SUGDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Padrao Tipo Fw' )

PutHelp( "PNQS_DESPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_DESPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Antecedencia' )

PutHelp( "PNQS_ANTECE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQS_ANTECE" )

aHlpPor := {}
aAdd( aHlpPor, 'Armazém de destino.' )

PutHelp( "PNQT_ARMDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_ARMDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador.' )

PutHelp( "PNQT_NOMTRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_NOMTRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do produto.' )

PutHelp( "PNQT_CODPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_CODPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade do produto.' )

PutHelp( "PNQT_QUANT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_QUANT" )

aHlpPor := {}
aAdd( aHlpPor, 'Custo do produto.' )

PutHelp( "PNQT_CUSTO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_CUSTO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Bem (ativo).' )

PutHelp( "PNQT_CODBEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_CODBEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento.' )

PutHelp( "PNQT_DOC   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_DOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia.' )

PutHelp( "PNQT_SEQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_SEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Data de inclusão.' )

PutHelp( "PNQT_DATA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_DATA" )

aHlpPor := {}
aAdd( aHlpPor, 'Armazém de origem.' )

PutHelp( "PNQT_ARMORI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQT_ARMORI" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

PutHelp( "PNQU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código Sequencial' )

PutHelp( "PNQU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de ação' )

PutHelp( "PNQU_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQU_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Origem do tipo de ação' )

PutHelp( "PNQU_ORIGEM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQU_ORIGEM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo' )

PutHelp( "PNQV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Tabela Relacionamento' )

PutHelp( "PNQV_CRELAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_CRELAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do campo' )

PutHelp( "PNQV_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Campo' )

PutHelp( "PNQV_DCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_DCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome campo Tela' )

PutHelp( "PNQV_CAMPOT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_CAMPOT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Campo Tela' )

PutHelp( "PNQV_DCAMPT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQV_DCAMPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNQW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código seqüencial' )

PutHelp( "PNQW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNQW_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Sugere o Tipo Movimentação: 1-Garantia' )
aAdd( aHlpPor, 'ou 2-Alvará' )

PutHelp( "PNQW_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Sugere Tipo do Prazo' )

PutHelp( "PNQW_PRAZO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_PRAZO" )

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de aprovação usado na integração' )
aAdd( aHlpPor, 'de garantias com o controle de alçadas' )
aAdd( aHlpPor, '(liberação de documentos)' )

PutHelp( "PNQW_GRPAPR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQW_GRPAPR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNQX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código motivo de alteração' )

PutHelp( "PNQX_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQX_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo de alteração' )

PutHelp( "PNQX_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQX_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNQY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Configuração' )

PutHelp( "PNQY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Configuração' )

PutHelp( "PNQY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código do RPT' )

PutHelp( "PNQY_CRPT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQY_CRPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição do RPT' )

PutHelp( "PNQY_DRPT  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQY_DRPT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNQZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo da Importacao' )

PutHelp( "PNQZ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao' )

PutHelp( "PNQZ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Ativo?' )

PutHelp( "PNQZ_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Quantidade de Dias' )

PutHelp( "PNQZ_QTDDIA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_QTDDIA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Visao' )

PutHelp( "PNQZ_VISAO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_VISAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Arquivo' )

PutHelp( "PNQZ_NOMARQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_NOMARQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo do Arquivo' )

PutHelp( "PNQZ_TIPARQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_TIPARQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Data da Importacao' )

PutHelp( "PNQZ_DTIMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_DTIMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Usuario Importacao' )

PutHelp( "PNQZ_USRIMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NQZ_USRIMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNR0_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Codigo da Importacao' )

PutHelp( "PNR0_CODIMP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_CODIMP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo sequencial Import.' )

PutHelp( "PNR0_CODSEQ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_CODSEQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Processo' )

PutHelp( "PNR0_CAJURI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_CAJURI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Numero Processo' )

PutHelp( "PNR0_NUMPRO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_NUMPRO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situacao Publicacao' )

PutHelp( "PNR0_SITUAC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_SITUAC" )

aHlpPor := {}
aAdd( aHlpPor, 'Data da publicação' )

PutHelp( "PNR0_DTPUBL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_DTPUBL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição Observacao' )

PutHelp( "PNR0_OBS   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_OBS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Teor da publicacao' )

PutHelp( "PNR0_TEORPB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_TEORPB" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Pagina' )

PutHelp( "PNR0_PAGINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_PAGINA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo Relacional' )

PutHelp( "PNR0_CODREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_CODREL" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição do Nome' )

PutHelp( "PNR0_NOME  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_NOME" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Diario' )

PutHelp( "PNR0_JORNAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_JORNAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Vara' )

PutHelp( "PNR0_VARA  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_VARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Cidade' )

PutHelp( "PNR0_CIDADE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_CIDADE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Orgão' )

PutHelp( "PNR0_ORGAO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_ORGAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data da Alteracao' )

PutHelp( "PNR0_DTALTE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_DTALTE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario alteracao' )

PutHelp( "PNR0_USRALT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_USRALT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Data da Exclusao' )

PutHelp( "PNR0_DTEXCL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_DTEXCL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Usuario Exclusao' )

PutHelp( "PNR0_USREXC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_USREXC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Situação Anterior' )

PutHelp( "PNR0_SITUAO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR0_SITUAO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Idioma' )

PutHelp( "PNR1_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR1_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma' )

PutHelp( "PNR1_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR1_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do Idioma' )

PutHelp( "PNR1_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR1_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma' )

PutHelp( "PNR1_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR1_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição da filial de Desc. Cat. Prof.' )
aAdd( aHlpPor, 'por Idioma' )

PutHelp( "PNR2_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Categoria do profissional por' )
aAdd( aHlpPor, 'Idioma' )

PutHelp( "PNR2_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Categoria do profissional' )

PutHelp( "PNR2_CATPAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_CATPAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Categoria do profissional' )

PutHelp( "PNR2_CATPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_CATPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma' )

PutHelp( "PNR2_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma' )

PutHelp( "PNR2_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Categoria do Profissional' )
aAdd( aHlpPor, 'por Idioma' )

PutHelp( "PNR2_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR2_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Desc Itens' )
aAdd( aHlpPor, 'tabelados p/ Idioma' )

PutHelp( "PNR3_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Item Tabelado por Idioma' )

PutHelp( "PNR3_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Item Tabelado' )

PutHelp( "PNR3_CITABE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_CITABE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Item Tabelado' )

PutHelp( "PNR3_DITABE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_DITABE" )

aHlpPor := {}
aAdd( aHlpPor, 'Idioma' )

PutHelp( "PNR3_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma' )

PutHelp( "PNR3_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Honorários do Item Tabelado' )

PutHelp( "PNR3_DESCHO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_DESCHO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Despesa do Item Tabelado' )

PutHelp( "PNR3_DESCDE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_DESCDE" )

aHlpPor := {}
aAdd( aHlpPor, 'Narrativa Padrão' )

PutHelp( "PNR3_NARRAP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR3_NARRAP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Desc Tp Desp por' )
aAdd( aHlpPor, 'Idioma' )

PutHelp( "PNR4_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Despesa por Idioma' )

PutHelp( "PNR4_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Despesa' )

PutHelp( "PNR4_CTDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_CTDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Despesa' )

PutHelp( "PNR4_DTDESP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_DTDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma' )

PutHelp( "PNR4_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma' )

PutHelp( "PNR4_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Despesa por Idioma' )

PutHelp( "PNR4_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR4_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'descrição da filial de Desc Tp Ativ por' )
aAdd( aHlpPor, 'Idioma' )

PutHelp( "PNR5_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Atividade por Idioma' )

PutHelp( "PNR5_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Atividade' )

PutHelp( "PNR5_CTATV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_CTATV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Atividade' )

PutHelp( "PNR5_DTATV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_DTATV" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Idioma' )

PutHelp( "PNR5_CIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_CIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Idioma' )

PutHelp( "PNR5_DIDIOM", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_DIDIOM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo da Atividade por' )
aAdd( aHlpPor, 'Idioma' )

PutHelp( "PNR5_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Texto padrão para sugestão no lançamento' )
aAdd( aHlpPor, 'do time sheet' )

PutHelp( "PNR5_TXTPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR5_TXTPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial' )

PutHelp( "PNR6_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do código' )

PutHelp( "PNR6_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ramal' )

PutHelp( "PNR6_RAMAL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_RAMAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNR6_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de CPART' )

PutHelp( "PNR6_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de DPART' )

PutHelp( "PNR6_DPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR6_DPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial' )

PutHelp( "PNR7_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo codigo' )

PutHelp( "PNR7_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNR7_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Endereço' )

PutHelp( "PNR7_ENDERE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_ENDERE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo porta' )

PutHelp( "PNR7_PORTA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_PORTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Autent' )

PutHelp( "PNR7_AUTENT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR7_AUTENT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo' )

PutHelp( "PNR8_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Servidor' )

PutHelp( "PNR8_CSERVI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_CSERVI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNR8_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Código' )

PutHelp( "PNR8_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNR8_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrião de Filial' )

PutHelp( "PNR8_EMAIL ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_EMAIL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçãio da senha' )

PutHelp( "PNR8_SENHA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR8_SENHA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Cadastro de Tipo' )
aAdd( aHlpPor, 'de Fatura' )

PutHelp( "PNR9_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Número Seqüêncial' )

PutHelp( "PNR9_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Fatura' )

PutHelp( "PNR9_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Sugerir no texto para Fatura (1 - Sim /' )
aAdd( aHlpPor, '2 - Não)' )

PutHelp( "PNR9_TXTFAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_TXTFAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Sugerir no texto para Relatório (1 - Sim' )
aAdd( aHlpPor, '/ 2 - Não)' )

PutHelp( "PNR9_TXTREL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_TXTREL" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a fatura é de Êxito ou não.' )

PutHelp( "PNR9_EXITO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NR9_EXITO" )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo Sequencial' )

PutHelp( "PNRA_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Sigla do Tipo de Honorários' )

PutHelp( "PNRA_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Honorários' )

PutHelp( "PNRA_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a cobrança é por Hora (1 -' )
aAdd( aHlpPor, 'Sim / 2 - Não)' )

PutHelp( "PNRA_COBRAH", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_COBRAH" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a cobrança é Fixo (1 - Sim /' )
aAdd( aHlpPor, '2 - Não)' )

PutHelp( "PNRA_COBRAF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_COBRAF" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se não é cobrável (1 - Sim / 2 -' )
aAdd( aHlpPor, 'Não)' )

PutHelp( "PNRA_NCOBRA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_NCOBRA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Ramo de Atividade está' )
aAdd( aHlpPor, 'ativo ou não' )

PutHelp( "PNRA_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Gerar Parcelas de Fixo Automaticamente?' )

PutHelp( "PNRA_PARCAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRA_PARCAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Área jurídica' )

PutHelp( "PNRB_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRB_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da área jurídica' )

PutHelp( "PNRB_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRB_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Desc da área jurídica' )

PutHelp( "PNRB_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRB_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a área está ativa' )

PutHelp( "PNRB_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRB_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo de Atividade' )
aAdd( aHlpPor, 'Time-sheet' )

PutHelp( "PNRC_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da atividade' )

PutHelp( "PNRC_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Flag que permite lançamentos de time' )
aAdd( aHlpPor, 'sheets com datas futuras' )

PutHelp( "PNRC_FUTURO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_FUTURO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da atividade' )

PutHelp( "PNRC_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a atividade tem participação' )
aAdd( aHlpPor, 'direta do cliente.' )

PutHelp( "PNRC_PART  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_PART" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de atividade será' )
aAdd( aHlpPor, 'utilizado como padrão na inclusão de' )
aAdd( aHlpPor, 'novos clientes' )

PutHelp( "PNRC_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de atividade será' )
aAdd( aHlpPor, 'faturada normalmente ou com o tempo' )
aAdd( aHlpPor, 'revisado zerado.' )

PutHelp( "PNRC_TEMPOZ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_TEMPOZ" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a atividade está ativa.' )

PutHelp( "PNRC_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRC_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Serviços' )
aAdd( aHlpPor, 'tabelados' )

PutHelp( "PNRD_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do serviço tabelado' )

PutHelp( "PNRD_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo Ctipo de Serviços' )
aAdd( aHlpPor, 'tabelados' )

PutHelp( "PNRD_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Tabeça' )

PutHelp( "PNRD_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao dos honorarios' )

PutHelp( "PNRD_DESCH ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_DESCH" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Serviço Tabelado está ativo' )

PutHelp( "PNRD_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Permitir o lançamento de time sheets' )

PutHelp( "PNRD_LANTS ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_LANTS" )

aHlpPor := {}
aAdd( aHlpPor, 'Cobrar o maior valor ente o valor' )
aAdd( aHlpPor, 'trabalhador e valor do serviço (1 -' )
aAdd( aHlpPor, 'Cobrar o mair valor / 2 -Cobrar o valor' )
aAdd( aHlpPor, 'do serviço)' )

PutHelp( "PNRD_COBMAI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_COBMAI" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de despesa que será utilziada no' )
aAdd( aHlpPor, 'compromisso a pagar para a taxa do' )
aAdd( aHlpPor, 'serviços tabelado' )

PutHelp( "PNRD_CDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_CDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo da despesa' )

PutHelp( "PNRD_DDESP ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_DDESP" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo da despesa que será' )
aAdd( aHlpPor, 'utilizada na cobrança do serviço' )

PutHelp( "PNRD_DESCD ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_DESCD" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Inpi' )

PutHelp( "PNRD_CINPI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_CINPI" )

aHlpPor := {}
aAdd( aHlpPor, 'Narrativa Padrão em Português' )

PutHelp( "PNRD_NARRAT", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRD_NARRAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tabela de' )
aAdd( aHlpPor, 'Serviços' )

PutHelp( "PNRE_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de serviços' )

PutHelp( "PNRE_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Moeda da tabela de serviços' )

PutHelp( "PNRE_MOEDA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_MOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Símbolo da moeda da tabela de serviços' )

PutHelp( "PNRE_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo da tabela de serviços' )

PutHelp( "PNRE_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de tabela de serviços' )

PutHelp( "PNRE_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Serviços' )

PutHelp( "PNRE_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRE_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNRF_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tabela de Honorários' )

PutHelp( "PNRF_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód moeda da tabela de honorários' )

PutHelp( "PNRF_MOEDA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_MOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da moeda da tabela de' )
aAdd( aHlpPor, 'honorários' )

PutHelp( "PNRF_DMOEDA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_DMOEDA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela de honorários' )

PutHelp( "PNRF_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a tabela de honorários está' )
aAdd( aHlpPor, 'ativa' )

PutHelp( "PNRF_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRF_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo de Carta de' )
aAdd( aHlpPor, 'Cobrança' )

PutHelp( "PNRG_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRG_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Relatório da Carta de Cobrança' )

PutHelp( "PNRG_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRG_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Relatório' )

PutHelp( "PNRG_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRG_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo ARQ de Tipo de Carta' )
aAdd( aHlpPor, 'de Cobrança' )

PutHelp( "PNRG_ARQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRG_ARQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Histórico de Tipo' )
aAdd( aHlpPor, 'de Despesas' )

PutHelp( "PNRH_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo de Despesa' )

PutHelp( "PNRH_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Coeficiente a multiplicar o valor da' )
aAdd( aHlpPor, 'despesa cobrada do cliente para calcular' )
aAdd( aHlpPor, 'o custo real nos relatórios gerenciais' )

PutHelp( "PNRH_PCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_PCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o tipo de despesa está ativo.' )

PutHelp( "PNRH_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de despesa' )

PutHelp( "PNRH_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Utilizar em todos os clientes o tipo de' )
aAdd( aHlpPor, 'despesa como Cobrável.' )

PutHelp( "PNRH_COBRAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_COBRAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a despesa vai utilizar' )
aAdd( aHlpPor, 'localidade.' )

PutHelp( "PNRH_LOCALI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_LOCALI" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Unitário da Despesa (Será' )
aAdd( aHlpPor, 'utilizado para calcular o valor das' )
aAdd( aHlpPor, 'despesas de quilometragem)' )

PutHelp( "PNRH_VALORU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_VALORU" )

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contábil a ser utilizada na' )
aAdd( aHlpPor, 'contabilização do WO da despesa' )

PutHelp( "PNRH_CCONTA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRH_CCONTA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo de' )
aAdd( aHlpPor, 'originação' )

PutHelp( "PNRI_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de originação' )

PutHelp( "PNRI_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se somente sócios poderão fazer' )
aAdd( aHlpPor, 'parte da originação' )

PutHelp( "PNRI_INCSOC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_INCSOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a originação obrigatória?' )

PutHelp( "PNRI_OBRIGA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_OBRIGA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de originação' )

PutHelp( "PNRI_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Prazo de validade em dias para calcular' )
aAdd( aHlpPor, 'a data final da originação' )

PutHelp( "PNRI_PRAZOV", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_PRAZOV" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor total permitida para a originação' )
aAdd( aHlpPor, 'que será validado na inclusão de' )
aAdd( aHlpPor, 'originações' )

PutHelp( "PNRI_SOMAOR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_SOMAOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de originação (1 - Cliente / 2 -' )
aAdd( aHlpPor, 'Caso / 3 - Ambos)' )

PutHelp( "PNRI_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a originação está ativa' )

PutHelp( "PNRI_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRI_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo de' )
aAdd( aHlpPor, 'originação' )

PutHelp( "PNRJ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRJ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Sequencial' )

PutHelp( "PNRJ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRJ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Relatório' )

PutHelp( "PNRJ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRJ_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Incica se o tipo de relatório está ativo' )

PutHelp( "PNRJ_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRJ_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo ARQ de Tipo de' )
aAdd( aHlpPor, 'Relatório de Faturamento' )

PutHelp( "PNRJ_ARQ   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRJ_ARQ" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Tipo da tab. serv' )
aAdd( aHlpPor, 'tabelados' )

PutHelp( "PNRK_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRK_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de serviços' )

PutHelp( "PNRK_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRK_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo da tabela de serviços' )

PutHelp( "PNRK_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRK_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Subárea jurídica' )

PutHelp( "PNRL_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód da subárea juríidica' )

PutHelp( "PNRL_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Cód da área jurídica' )

PutHelp( "PNRL_CAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_CAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição área jurídica' )

PutHelp( "PNRL_DAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_DAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Desc da subárea jurídica' )

PutHelp( "PNRL_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a subárea está Ativa' )

PutHelp( "PNRL_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRL_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Histórico de Tipo' )
aAdd( aHlpPor, 'de Despesas' )

PutHelp( "PNRM_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo da Despesa' )

PutHelp( "PNRM_CTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_CTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição amini de Histórico de Tipo de' )
aAdd( aHlpPor, 'Despesas' )

PutHelp( "PNRM_AMINI ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_AMINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do amfim de Histórico de Tipo' )
aAdd( aHlpPor, 'de Despesas' )

PutHelp( "PNRM_AMFIM ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_AMFIM" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de despesa' )

PutHelp( "PNRM_DTIPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_DTIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Coeficiente a multiplicar o valor da' )
aAdd( aHlpPor, 'despesa cobrada do cliente para calcular' )
aAdd( aHlpPor, 'o custo real nos relatórios gerenciais' )

PutHelp( "PNRM_PCORRE", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_PCORRE" )

aHlpPor := {}
aAdd( aHlpPor, 'Valor Unitário da Despesa (Será' )
aAdd( aHlpPor, 'utilizado para calcular o valor das' )
aAdd( aHlpPor, 'despesas de quilometragem)' )

PutHelp( "PNRM_VALORU", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRM_VALORU" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial de Categoria dos' )
aAdd( aHlpPor, 'participantes' )

PutHelp( "PNRN_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Categoria do participante' )

PutHelp( "PNRN_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Categoria' )

PutHelp( "PNRN_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Meta padrão para utilização no Business' )
aAdd( aHlpPor, 'Plan (Controladoria)' )

PutHelp( "PNRN_META  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_META" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se participantes dessa categoria' )
aAdd( aHlpPor, 'poderão assinar as Faturas' )

PutHelp( "PNRN_ASSINA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_ASSINA" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a categoria está Ativa' )

PutHelp( "PNRN_ATIVO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_ATIVO" )

aHlpPor := {}
aAdd( aHlpPor, 'Relevância para ordenaçao das categorias' )
aAdd( aHlpPor, 'nos relatórios de pré-fatura/fatura' )

PutHelp( "PNRN_RELEVA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRN_RELEVA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao da Filial do Sistema' )

PutHelp( "PNRO_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Ato Processual' )

PutHelp( "PNRO_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ato Processual' )

PutHelp( "PNRO_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Ato Processual' )

PutHelp( "PNRO_TIPO  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_TIPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Follow-Up Padrão' )

PutHelp( "PNRO_CFWPAD", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_CFWPAD" )

aHlpPor := {}
aAdd( aHlpPor, 'Ministério Publico' )

PutHelp( "PNRO_MINPUB", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_MINPUB" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Fase Processual' )

PutHelp( "PNRO_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fase Processual' )

PutHelp( "PNRO_DFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRO_DFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNRP_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRP_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Cargo' )

PutHelp( "PNRP_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRP_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descrição Cargo' )

PutHelp( "PNRP_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRP_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial do Sistema' )

PutHelp( "PNRQ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Tipo Assunto Juridico' )

PutHelp( "PNRQ_CTIPAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_CTIPAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Assunto' )

PutHelp( "PNRQ_DTIPAS", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_DTIPAS" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Area Juridica' )

PutHelp( "PNRQ_CAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_CAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Area Juridica' )

PutHelp( "PNRQ_DAREA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_DAREA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome do Campo do Titulo' )

PutHelp( "PNRQ_CAMPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_CAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao do Campo' )

PutHelp( "PNRQ_DCAMPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_DCAMPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Abreviar Campo?' )

PutHelp( "PNRQ_ABREV ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_ABREV" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Separador entre campos' )

PutHelp( "PNRQ_QTDCAR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_QTDCAR" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo para inclusão de caracteres que' )
aAdd( aHlpPor, 'serão usados como separador entre campos' )
aAdd( aHlpPor, 'da composição do titulo do caso.' )

PutHelp( "PNRQ_SEPARA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_SEPARA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Posicao do Campo' )

PutHelp( "PNRQ_POSICA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRQ_POSICA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNRR_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRR_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Modelo Follow-up' )

PutHelp( "PNRR_CFOLWP", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRR_CFOLWP" )

aHlpPor := {}
aAdd( aHlpPor, 'Campo de identificação do participante' )
aAdd( aHlpPor, 'através da sigla.' )

PutHelp( "PNRR_SIGLA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRR_SIGLA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Participante' )

PutHelp( "PNRR_CPART ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRR_CPART" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Participante' )

PutHelp( "PNRR_DADVOG", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRR_DADVOG" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de filial' )

PutHelp( "PNRS_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRS_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do advogado da parte contrária' )

PutHelp( "PNRS_CADVPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRS_CADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do advogado da Parte' )
aAdd( aHlpPor, 'Contrária.' )

PutHelp( "PNRS_DADVPC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRS_DADVPC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNRT_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Modelo Follow-up' )

PutHelp( "PNRT_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Geracao de Follow-up' )

PutHelp( "PNRT_TIPOGF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_TIPOGF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Tipo de Follow-up' )

PutHelp( "PNRT_CTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Tipo Follow-up' )

PutHelp( "PNRT_DTIPOF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DTIPOF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Tipo Data' )

PutHelp( "PNRT_DATAT ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DATAT" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Quantidade de Dias' )

PutHelp( "PNRT_QTDED ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_QTDED" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Hora Follow-up' )

PutHelp( "PNRT_HORAF ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_HORAF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Duracao Follow-up' )

PutHelp( "PNRT_DURACA", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DURACA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Preposto' )

PutHelp( "PNRT_CPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Preposto' )

PutHelp( "PNRT_DPREPO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DPREPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Advogado' )

PutHelp( "PNRT_CADVGC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CADVGC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Nome Advogado' )

PutHelp( "PNRT_DADVGC", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DADVGC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Cod Resultado Follow-up' )

PutHelp( "PNRT_CRESUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CRESUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Desc Resultado Follow-up' )

PutHelp( "PNRT_DRESUL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DRESUL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Sugestao Ato' )

PutHelp( "PNRT_CSUATO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CSUATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Sugestao Ato' )

PutHelp( "PNRT_DSUATO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DSUATO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Codigo Fase do Follow-up' )

PutHelp( "PNRT_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao Fase Follow-up' )

PutHelp( "PNRT_DFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Sugere Descricao' )

PutHelp( "PNRT_SUGDES", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_SUGDES" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Descricao' )

PutHelp( "PNRT_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRT_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )

PutHelp( "PNRU_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo EMAILR' )

PutHelp( "PNRU_EMAILR", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_EMAILR" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CORPO' )

PutHelp( "PNRU_CORPO ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_CORPO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Codigo' )

PutHelp( "PNRU_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição' )

PutHelp( "PNRU_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Decrição do Campo CC' )

PutHelp( "PNRU_CC    ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_CC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo CCO' )

PutHelp( "PNRU_CCO   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_CCO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do FRMPGO' )

PutHelp( "PNRU_FRMPGO", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_FRMPGO" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo ATIVA' )

PutHelp( "PNRU_ATIVA ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_ATIVA" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do campo CONLEI' )

PutHelp( "PNRU_CONLEI", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_CONLEI" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Campo PRIOR' )

PutHelp( "PNRU_PRIOR ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRU_PRIOR" )

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )

PutHelp( "PNRV_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRV_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNRV_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRV_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da categoria e-billing' )

PutHelp( "PNRV_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRV_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Categoria' )

PutHelp( "PNRV_CCATE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRV_CCATE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Categoria e-billing' )

PutHelp( "PNRV_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRV_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNRW_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRW_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do docuemtno padrão Ebilling' )

PutHelp( "PNRW_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRW_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do documento padrão Ebilling' )

PutHelp( "PNRW_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRW_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da filial da tabela' )

PutHelp( "PNRX_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRX_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Empresa para o Ebilling' )

PutHelp( "PNRX_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRX_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Empresa para o Ebilling' )

PutHelp( "PNRX_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRX_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNRX_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRX_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do padrão utilizado pela' )
aAdd( aHlpPor, 'empresa' )

PutHelp( "PNRX_DDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRX_DDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Filial' )

PutHelp( "PNRY_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRY_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNRY_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRY_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Fase ebilling' )

PutHelp( "PNRY_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRY_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código da Fase' )

PutHelp( "PNRY_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRY_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Fase' )

PutHelp( "PNRY_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRY_DESC" )

aHlpPor := {}
aAdd( aHlpPor, 'Desccrição de Filial do Sistema' )

PutHelp( "PNRZ_FILIAL", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_FILIAL" )

aHlpPor := {}
aAdd( aHlpPor, 'Código do padrão utilizado pela empresa' )

PutHelp( "PNRZ_CDOC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_CDOC" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da fase e-billing' )

PutHelp( "PNRZ_CFASE ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_CFASE" )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Tarefa e-billing' )

PutHelp( "PNRZ_COD   ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_COD" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição de Código Tarefa' )

PutHelp( "PNRZ_CTAREF", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_CTAREF" )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tarefa e-billing' )

PutHelp( "PNRZ_DESC  ", aHlpPor, {}, {}, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NRZ_DESC" )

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
Static Function KillInd()
Local aTabs := {"NQ3","NU9","NUA","NUB","NUC","NUD","NVF","NYE","NRV", "NWQ"}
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





//--------------------------------------------------------------------
/*/{Protheus.doc} KillSXB
Outros tratamentos especificos

@author TOTVS Protheus
@since  05/08/2014
@obs    Gerado por EXPORDIC - V.4.19.9.4 EFS / Upd. V.4.19.10 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function KillSXB()
Local aArea   := GetArea()
Local nI      := 0
Local aSXB := {{'SU5','6'},{'SA1','6'}}
Local nTamSeek  := Len( SXB->XB_ALIAS)

SXB->( dbSetOrder( 1 ) ) //XB_ALIAS+XB_TIPO

For nI := 1 To Len( aSXB )
	If aSXB[nI][2] == '*' // Apagar a consulta inteira
		If SXB->( dbSeek( PadR(aSXB[nI][1],nTamSeek)) )
			While !SXB->(EOF()) .AND. SXB->XB_ALIAS == aSXB[nI][1]
				RecLock( 'SXB', .F. )
				SXB->(dbDelete())
				SXB->(MsUnlock())
			EndDo
		EndIf
	Else // Apaga linha especifica
		If SXB->( dbSeek( PadR(aSXB[nI][1],nTamSeek) + aSXB[nI][2] ) )
			RecLock( 'SXB', .F. )
			SXB->(dbDelete())
			SXB->(MsUnlock())
		EndIf
	EndIf
Next

RestArea( aArea )
Return NIL


