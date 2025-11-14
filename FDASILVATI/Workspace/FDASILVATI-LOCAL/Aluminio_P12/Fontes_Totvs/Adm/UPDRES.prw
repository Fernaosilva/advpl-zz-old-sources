#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDRES.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDRES
Função de update de dicionários para compatibilização
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDRES( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"Rotina de atualização do dicionário de dados"
Local   cDesc1    := STR0002 //"Esta rotina tem como objetivo realizar a atualização do dicionários do sistema"
Local   cDesc2    := STR0003 //"Este processo deve ser realizado em modo exclusivo! "
Local   cDesc3    := STR0004 //"Faça um backup dos dicionários e base de dados antes do processamento!" 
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
		If lAuto .OR. MsgNoYes( STR0005 , cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0006, STR0007, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0008 , "UPDRES" ) //"Atualização Realizada."
				Else
					MsgStop( STR0009, "UPDRES" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0010 ) //"Atualização Concluída."
				Else
					Final( STR0011 ) //"Atualização não Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "UPDRES" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDRES" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc(lEnd, aMarcadas)
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )


			oProcess:IncRegua1( STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			FSAtuSX2( @cTexto )


			FSAtuSX3( @cTexto )


			oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
			FSAtuSX6( @cTexto )


			oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos"
			FSAtuSX7( @cTexto )


			oProcess:IncRegua1( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de pastas"
			FSAtuSXA( @cTexto )


			oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			FSAtuSXB( @cTexto )


			oProcess:IncRegua1( STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de relacionamentos"
			FSAtuSX9( @cTexto )


			oProcess:IncRegua1( STR0029 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de perguntas"
			FSAtuSX1( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0030 + CRLF //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0031 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0032 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0034 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0035 + DtoC( dDataBase )  + CRLF //" DataBase...........: "
			cAux += STR0036 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Ínicio.: "
			cAux += STR0037 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0038 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0039 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0040 + GetVersao(.T.)  + CRLF //" Versão.............: "
			cAux += STR0041 + __cUserId + " " +  cUserName + CRLF //" Usuário TOTVS .....: "
			cAux += STR0042 + GetComputerName() + CRLF //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0043 + CRLF //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0044 + aInfo[nPos][1] + CRLF //" Usuário da Rede....: "
				cAux += STR0045 + aInfo[nPos][2] + CRLF //" Estação............: "
				cAux += STR0046 + aInfo[nPos][5] + CRLF //" Programa Inicial...: "
				cAux += STR0037 + aInfo[nPos][6] + CRLF //" Environment........: "
				cAux += STR0047 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexão............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0048 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0049 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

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
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += STR0050 + " SX2" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, {'FL0',cPath,'FL0'+cEmpr,'Log de Integração','Log de Integracion','Integration Log',0,'E','','','S','FL0_FILIAL+FL0_CODIGO','E','E',6} )
aAdd( aSX2, {'FL1',cPath,'FL1'+cEmpr,'Pedidos Reserve com Erro','Pedidos Reserve con Error','Reservation Orders with Errors',0,'E','','','S','FL1_FILIAL+FL1_LICENC+FL1_IDPED','E','E',6} )
aAdd( aSX2, {'FL2',cPath,'FL2'+cEmpr,'BKO Agência x BKO Protheus','BKO Agencia vs BKO Protheus','BKO Branch X BKO Protheus',0,'C','','','S','FL2_FILIAL+FL2_BKOEMP','C','C',6} )
aAdd( aSX2, {'FL3',cPath,'FL3'+cEmpr,'Niveis de Cargo','Niveles de Cargo','Position Levels',0,'E','','','S','FL3_FILIAL+FL3_NIVEL','E','E',6} )
aAdd( aSX2, {'FL4',cPath,'FL4'+cEmpr,'Campos Obrigatório SRA/RD0','Campo obligatorio SRA/RD0','Required Fields SRA/RD0',0,'C','','','S','FL4_FILIAL+FL4_ALIAS+FL4_CAMPO','C','C',6} )
aAdd( aSX2, {'FL5',cPath,'FL5'+cEmpr,'Solicitacoes de Viagem','Solicitudes de Viaje','Travel Requests',0,'E','','','S','FL5_FILIAL+FL5_VIAGEM','E','E',6} )
aAdd( aSX2, {'FL6',cPath,'FL6'+cEmpr,'Reservas','Reservas','Reservations',0,'E','','','S','FL6_FILIAL+FL6_VIAGEM+FL6_ITEM','E','E',6} )
aAdd( aSX2, {'FL7',cPath,'FL7'+cEmpr,'Passagens Aereas','Pasajes aereos','Air Tickets',0,'E','','','S','FL7_FILIAL+FL7_VIAGEM+FL7_ITEM+FL7_SUBITM','E','E',6} )
aAdd( aSX2, {'FL8',cPath,'FL8'+cEmpr,'Rodoviario','Terrestre','Road',0,'E','','','S','FL8_FILIAL+FL8_VIAGEM+FL8_ITEM+FL8_SUBITM','E','E',6} )
aAdd( aSX2, {'FL9',cPath,'FL9'+cEmpr,'Hospedagem','Hospedaje','Lodging',0,'E','','','S','FL9_FILIAL+FL9_VIAGEM+FL9_ITEM+FL9_SUBITM','E','E',6} )
aAdd( aSX2, {'FLA',cPath,'FLA'+cEmpr,'Seguro Viagem','Seguro Viaje','Travel Insurance',0,'E','','','S','FLA_FILIAL+FLA_VIAGEM+FLA_ITEM+FLA_SUBITM','E','E',6} )
aAdd( aSX2, {'FLB',cPath,'FLB'+cEmpr,'Locacao','Arrendamiento','Rental',0,'E','','','S','FLB_FILIAL+FLB_VIAGEM+FLB_ITEM+FLB_SUBITM','E','E',6} )
aAdd( aSX2, {'FLC',cPath,'FLC'+cEmpr,'Passageiros','Pasajeros','Passangers',0,'E','','','S','FLC_FILIAL+FLC_VIAGEM+FLC_PARTIC','E','E',6} )
aAdd( aSX2, {'FLD',cPath,'FLD'+cEmpr,'Adiantamento de Viagem','Anticipo de Viaje','Trip Advance',0,'E','','','S','FLD_FILIAL+FLD_VIAGEM+FLD_PARTIC+FLD_ADIANT','E','E',6} )
aAdd( aSX2, {'FLE',cPath,'FLE'+cEmpr,'Item da prestação de contas','Item de prestacion de cuentas','Rendering of Accounts Item',0,'E','','','N','','E','E',6} )
aAdd( aSX2, {'FLF',cPath,'FLF'+cEmpr,'Prestação de Contas','Prestacion de Cuentas','Rendering of Accounts',0,'E','','','N','FLF_FILIAL+FLF_TIPO+FLF_PRESTA+FLF_PARTIC','E','E',6} )
aAdd( aSX2, {'FLG',cPath,'FLG'+cEmpr,'Tipos de Despesa','Tipos de Gasto','Expense Types',0,'C','','','S','FLG_FILIAL+FLG_CODIGO','E','C',6} )
aAdd( aSX2, {'FLH',cPath,'FLH'+cEmpr,'Rateio por Centro de Custo','Prorrateo por Centro de Costo','Apportionment by Cost Center',0,'E','','','S','FLH_FILIAL+FLH_VIAGEM+FLH_ITEM+FLH_CC','E','E',6} )
aAdd( aSX2, {'FLI',cPath,'FLI'+cEmpr,'Grupos de Acesso','Grupos de Acceso','Access Group',0,'C','','','S','FLI_FILIAL+FLI_GRUPO','E','C',6} )
aAdd( aSX2, {'FLJ',cPath,'FLJ'+cEmpr,'Aprovadores da Reserva','Aprobadores de la Reserva','Reservation Approvers',0,'E','','','S','FLJ_FILIAL+FLJ_VIAGEM+FLJ_ITEM+FLJ_SUBITM','E','E',6} )
aAdd( aSX2, {'FLK',cPath,'FLK'+cEmpr,'Gupo de Despesa','Grupo de Gasto','Expense Group',0,'C','','','S','FLK_FILIAL+FLK_GRUPO','E','C',6} )
aAdd( aSX2, {'FLL',cPath,'FLL'+cEmpr,'ParticipantesxGrupo de Acesso','Particip. vs. Grupo de Acceso','Participators x Access Group',0,'C','','','S','FLL_FILIAL+FLL_PARTIC','E','C',6} )
aAdd( aSX2, {'FLM',cPath,'FLM'+cEmpr,'Liberação do Adiantamento','Liberacion de Anticipo','Advance Release',0,'E','','','S','FLM_FILIAL+FLM_VIAGEM+FLM_PARTIC+FLM_ADIANT+FLM_SEQ+FLM_TIPO','E','E',6} )
aAdd( aSX2, {'FLN',cPath,'FLN'+cEmpr,'Aprovação Prestação de Contas','Aprobacion Prest. de Cuentas','Rendering of Accounts Approval',0,'E','','','N','FLN_FILIAL+FLN_TIPO+FLN_PRESTA+FLN_PARTIC+FLN_SEQ+FLN_TPAPR','E','E',6} )
aAdd( aSX2, {'FLO',cPath,'FLO'+cEmpr,'Histórico Reserve Pendente','Historial Reserve Pendiente','Pendg. Reserve History',0,'E','','','S','FLO_FILIAL+FLO_CODIGO','E','E',6} )
aAdd( aSX2, {'FLP',cPath,'FLP'+cEmpr,'Aprovador por Centro de Custo','Aprobador por Centro de Costo','Approver by Cost Center',0,'C','','','S','FLP_FILIAL+FLP_CCUSTO+FLP_CODAPR','E','C',6} )
aAdd( aSX2, {'FLQ',cPath,'FLQ'+cEmpr,'Confirmação Valores Viagem','Confirmacion Valores Viaje','Trip Values Confirmation',0,'E','','','N','FLQ_FILIAL+FLQ_CONFER','E','E',6} )
aAdd( aSX2, {'FLR',cPath,'FLR'+cEmpr,'Itens Confirmação de Valores','Items Confirm. de Valores','Value Confirmation Items',0,'E','','','N','FLR_FILIAL+FLR_CONFER+FLR_VIAGEM+FLR_ITEMVI+FLR_PARTIC','E','E',6} )
aAdd( aSX2, {'FLS',cPath,'FLS'+cEmpr,'Vigência de Tipos de Despesa','Vigencia de tipos de gasto','Types of Cost Period',0,'C','','','S','FLS_FILIAL+FLS_CODIGO+DTOS(FLS_DTINI)','E','C',6} )
aAdd( aSX2, {'FLT',cPath,'FLT'+cEmpr,'Vigência do Grupo de Despesa','Vigencia del grupo de gasto','Group of Cost Period',0,'C','','','S','FLT_CODIGO+DTOS(FLT_DTINI)','E','C',6} )
aAdd( aSX2, {'FLU',cPath,'FLU'+cEmpr,'Passageiro por Pedido','Pasajero por Pedido','Passanger by Order',0,'E','','','S','FLU_FILIAL+FLU_VIAGEM+FLU_ITEM+FLU_PARTIC','E','E',6} )
aAdd( aSX2, {'FLV',cPath,'FLV'+cEmpr,'Pedido vs. Conferência','Pedido vs. Conferencia','Orders x Conference',0,'E','','','N','FLV_FILIAL+FLV_CONFER+FLV_VIAGEM+FLV_ITEM','E','E',6} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0051 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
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

		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0052 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local aAlterSX3	:= {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += STR0050 + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := {	{ "X3_ARQUIVO"	, 0 }, { "X3_ORDEM"	, 0 }, { "X3_CAMPO"	, 0 }, { "X3_TIPO"	, 0 }, { "X3_TAMANHO"	, 0 }, { "X3_DECIMAL"	, 0 }, ;
             	{ "X3_TITULO"	, 0 }, { "X3_TITSPA"	, 0 }, { "X3_TITENG"	, 0 }, { "X3_DESCRIC"	, 0 }, { "X3_DESCSPA"	, 0 }, { "X3_DESCENG"	, 0 }, ;
             	{ "X3_PICTURE"	, 0 }, { "X3_VALID"	, 0 }, { "X3_USADO"	, 0 }, { "X3_RELACAO"	, 0 }, { "X3_F3"		, 0 }, { "X3_NIVEL"	, 0 }, ;
             	{ "X3_RESERV"	, 0 }, { "X3_CHECK"	, 0 }, { "X3_TRIGGER"	, 0 }, { "X3_PROPRI"	, 0 }, { "X3_BROWSE"	, 0 }, { "X3_VISUAL"	, 0 }, ;
             	{ "X3_CONTEXT"	, 0 }, { "X3_OBRIGAT"	, 0 }, { "X3_VLDUSER"	, 0 }, { "X3_CBOX"	, 0 }, { "X3_CBOXSPA"	, 0 }, { "X3_CBOXENG"	, 0 }, ;
             	{ "X3_PICTVAR"	, 0 }, { "X3_WHEN"	, 0 }, { "X3_INIBRW"	, 0 }, { "X3_GRPSXG"	, 0 }, { "X3_FOLDER"	, 0 }, { "X3_PYME"	, 0 }, ;
             	{ "X3_AGRUP"	, 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

aAdd( aSX3, {'CTT','68','CTT_RESERV','C',1,0,'Sinc Reserve','Sinc Reserve','Res. Synch','Sincronização com Reserve','Sincronizacion con Reserv','Reserve Synchronization','@!',"Pertence('1234')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,Chr(128) + Chr(128),'','','','N','V','R','','','1=Pendente inclusão;2=Pendente alteração;3=Pendente exclusão;4=Sincronizado','1=Pendiente inclusion;2=Pendiente modific;3=Pendiente borrado;4=Sincronizado','1=Pending addition;2=Pending edition;3=Pending deletion;4=Synchronized','','','','','','S',''} )
aAdd( aSX3, {'CTT','69','CTT_INTRES','C',1,0,'Int. Reserve','Int. Reserve','Int. Reserve','Integra ao Reserve','Integra el Reserve','Integrates the Reserve','@!',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,Chr(128) + Chr(128),'','','','S','A','R','','','1=Sim; 2=Não','1=Si; 2=No','1=Yes; 2=No','','','','','','S',''} )
aAdd( aSX3, {'FL0','01','FL0_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL0','02','FL0_CODIGO','C',12,0,'Cód. do log','Cod de log','Log Code','Código do log','Codigo de log','Log Code','@!','NaoVazio() .And. ExistChav("FL0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetSXENum("FL0","FL0_CODIGO")','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL0','03','FL0_ENTIDA','C',3,0,'Entidade','Ente','Entity','Entidade do log','Ente del log','Log entity','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL0','04','FL0_DATA','D',8,0,'Data do log','Fecha de log','Log Date','Data do registro do log','Fecha de registro de log','Log record Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL0','05','FL0_HORA','C',8,0,'Hora do log','Hora de log','Log Hour','Hora do registro do log','Hora del registro de log','Log record time','@R 99:99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'Time()','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL0','06','FL0_DESCRI','M',10,0,'Desc. do log','Desc. de log','Log Des','Descrição do log','Descripcion de log','Log Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL1','01','FL1_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal do Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL1','02','FL1_LICENC','C',20,0,'Licenciado','Licenciado','Licensee','Licenciado Reserve','Licenciado Reserva','Reservation License','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL1','03','FL1_IDPED','C',8,0,'ID pedido','ID Pedido','Order ID','ID do Pedido no Rerserve','ID Pedido en el Rerserve','Order ID Reserve','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','01','FL2_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal do Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL2','02','FL2_BKOAGE','C',20,0,'BKO Agência','BKO Agencia','BKO Branch','Código Empresa Agência','Codigo Empresa Agencia','Branch Company Code','','existchav("FL2",,2)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','03','FL2_BKOEMP','C',20,0,'BKO Empresa','BKO Empresa','BKO Company','Código da Empresa/Filial','Codigo de Empresa/Suc','Company Code/Branch','','existchav("FL2",,1) .and.ExistCpo("SM0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','EMP',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','04','FL2_USER','C',30,0,'Usuário Inte','Usuario Int','Int User','Usuário de Integração Res','Usuario de Integrac. Res','Res Integration User','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','05','FL2_PSWRES','C',30,0,'Senha Integr','Contras. Int','Integr Passw','Senha Integração Reserve','Contras. Integ. Reserve','Reserve Integr Passw.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','06','FL2_LICENC','C',20,0,'Licenciado','Licenciado','Licensee','Licenciado no Reserve','Licenciado Reserva','reservation License','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','07','FL2_GRPEMP','C',30,0,'Grupo Empres','Grupo empr.','Company Grp','Grupo de Empresas','Grupo de empresas','Company Group','','',Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(160) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(214) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL2','08','FL2_CC','C',1,0,'Centro Custo','Centro costo','Cost Center','Centro Custo Compart.','Centro costo compart.','Shared Cost Center','!','Pertence("12")',Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(160) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,Chr(214) + Chr(128),'','','','','','','','','1=Empresa;2=Grupo','1=Empresa;2=Grupo','1=Company;2=Group','','','','','','S',''} )
aAdd( aSX3, {'FL2','09','FL2_CLIENT','C',1,0,'Cliente','Cliente','Client','Compartilhamento Cliente','Comparte cliente','Shared Client','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(132) + Chr(128),'','','','','A','R','','','1=Empresa;2=Grupo','1=Empresa;2=Grupo','1=Company;2=Group','','','','','','S',''} )
aAdd( aSX3, {'FL3','01','FL3_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal do Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL3','02','FL3_NIVEL','C',6,0,'Nivel Cargo','Nivel cargo','Position Lev','Nivel Cargo','Nivel cargo','Position Level','','ExistChav("FL3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL3','03','FL3_DESCRI','C',80,0,'Descrição','Descripcion','Description','Descrição do Nivel','Descripcion de Nivel','Level Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL4','01','FL4_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL4','02','FL4_ALIAS','C',3,0,'Tabela','Tabla','Table','Tabela do Sistema','Tabla del sistema','Sistem Table','@!','Pertence("SRA.RD0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','SRA=Funcionarios;RD0=Participantes','SRA=Empleados;RD0=Participantes','SRA=Employees;RD0=Participants','','','','','','S',''} )
aAdd( aSX3, {'FL4','03','FL4_CAMPO','C',10,0,'Campo Obrig.','Campo oblig.','Required Fld','Campo Obrigatório','Campo obligatorio','Required Field','@!','ExistCpo("SX3",,2)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RESSX3',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL4','04','FL4_CPODES','C',12,0,'Descrição','Descripcion','Description','Descrição do Campo','Descripcion del campo','Field Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(INCLUI,"",POSICIONE("SX3",2,FL4->FL4_CAMPO,"X3_TITULO"))','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','POSICIONE("SX3",2,ADI->ADI_CAMPO,"X3_TITULO")','','','S',''} )
aAdd( aSX3, {'FL5','01','FL5_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL5','02','FL5_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Codigo da Viagem','Codigo del viaje','Trip Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("FL5","FL5_VIAGEM")','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','03','FL5_CODORI','C',10,0,'Origem','Origen','Origin','Codigo origem da viagem','Codigo origen del viaje','Travel Origin Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','04','FL5_DESORI','C',40,0,'Desc.Origem','Desc.Origen','Origin Desc','Descricao da Origem','Descripcion del origen','Target Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','05','FL5_CODDES','C',10,0,'Cod. Destino','Cod. Destino','Target Code','Codigo do Local Destino','Codigo del lugar destino','Target Client Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','06','FL5_DESDES','C',40,0,'Desc.Destino','Desc.Destino','Target Desc','Descricao do Destino','Descripcion del destino','Target Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','07','FL5_DTINI','D',8,0,'Data Inicial','Fch.Inicial','Start Dt','Data de inicio da viagem','Fch. Inicio del viaje','Trip start date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','08','FL5_DTFIM','D',8,0,'Dt Final','Fch.Final','End Dt','Data final da viagem','Fch. Final del viaje','Trip end date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','09','FL5_NACION','C',1,0,'Nacional','Nacional','Domestic','Indica viagem nacional','Indica viaje nacional','Enter domestic trip','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S',''} )
aAdd( aSX3, {'FL5','10','FL5_IDRESE','C',10,0,'ID Reserve','ID Reserve','Reserve ID','Codigo do grupo reserve','Codigo del grupo reserve','Reserve group code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','11','FL5_LICRES','C',30,0,'Lic.Reserve','Lic.Reserva','Reserve Lic','Licenciado Reserve','Licenciado Reserva','Licensee Reserve','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','12','FL5_STATUS','C',1,0,'Status','Estatus','Status','Status da Solicitação','Estatus de la solicitud','Request status','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','1=Aguardando Conferência;2=Conferida;3=Finalizada;4=Cancelado','1=Esperando verificacion;2=Verificada;3=Finalizada','1=Awaiting Conference;2=Checked;3=Terminated','','','','','','S',''} )
aAdd( aSX3, {'FL5','13','FL5_OBS','M',10,0,'Observacao','Observacion','Note','Observacao sobre a viagem','Observac.sobre el viaje','Note on trip','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','14','FL5_CLIENT','C',6,0,'Cliente','Cliente','Client','Codigo do cliente destino','Codigo del cliente dest.','Target Client Code','@!','ExistCpo("SA1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SA1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','001','','S',''} )
aAdd( aSX3, {'FL5','15','FL5_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Cliente','Tienda del cliente','Client Store','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','002','','S',''} )
aAdd( aSX3, {'FL5','16','FL5_NOME','C',40,0,'Nome','Nombre','Name','Nome do Cliente','Nombre del cliente','Client Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'Posicione("SA1",1, xFilial("SA1")  + M->FL5_CLIENT + M->FL5_LOJA,"A1_NOME")','',1,Chr(132) + Chr(128),'','','','N','A','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','17','FL5_CC','C',9,0,'Centro Custo','Centro costo','Cost Center','Cod. Centro Custo','Cod. Centro costo','Cost Center Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTT',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','004','','S',''} )
aAdd( aSX3, {'FL5','18','FL5_ADIANT','C',1,0,'Adiantamento','Anticipo','Advance','Viagem com adiantamento','Viaje con anticipo','Travel with advance','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S',''} )
aAdd( aSX3, {'FL5','19','FL5_VALCOB','N',14,2,'Vlr Cobrado','Val.Cobrado','Charge Value','Valor Cobrado do Cliente','Valor cobrado del cliente','Client Charge Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL5','20','FL5_PEDIDO','C',6,0,'Pedido','Pedido','Order','Pedido de Venda','Pedido de venta','Sales order','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','01','FL6_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL6','02','FL6_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao de Viagem','Solicitud de viaje','Trip Request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','03','FL6_ITEM','C',2,0,'Item Viagem','Item viaje','Trip Item','Item Solicitacao Viagem','Item solicitud viaje','Trip Request Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','04','FL6_LICENC','C',30,0,'Licenciado','Licenciado','Licensed','Licenciado Reserve','Licenciado Reserva','Reserve Licensed','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','05','FL6_IDRESE','C',10,0,'ID Reserve','ID Reserve','Reserve ID','ID do site Reserve','ID del site Reserve','Reserve site ID','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','06','FL6_DTCRIA','D',8,0,'Dt.Criacao','Fch.Creacion','Creation Dt','Data de Criacao','Fecha de creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','07','FL6_TIPO','C',1,0,'Tipo Reserva','Tipo Reserva','Reserv Type','Tipo da Reserva','Tipo de reserva','Reservation Type','',"Pertence('123456')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','1=Aereo;2=Hotel;3=Carro;4=Seguro;5=Rodoviario;6=Outros','1=Aereo;2=Hotel;3=Coche;4=Seguro;5=Transp.Carretera;6=Otros','1=Air;2=Hotel;3=Car;4=Insurance;5=Road;6=Others','','','','','','S',''} )
aAdd( aSX3, {'FL6','08','FL6_TOTFEE','N',15,2,'Total Fee','Total Fee','Total Fee','Valor total Fee','Valor total Fee','Fee Total Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','09','FL6_DTEMIS','D',8,0,'Dt Emissao','Fch.Emision','Issue Dt','Data Emissao da Reserva','Fecha emision reserva','Reserve Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','10','FL6_LOCALI','C',20,0,'Localizador','Localizador','Localizer','Codigo do Localizador','Codigo del localizador','Localizer Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','11','FL6_LOCPAS','C',20,0,'Loc.Passivo','Loc.Pasivo','Passive Loc','Localizador Passivo','Localizador pasivo','Passive Locator','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','12','FL6_ORIRES','C',2,0,'Orig.Reserva','Orig.Reserva','Reserv Orig','Origem da Reserva','Origen de la reserva','Reservation Origin','',"Pertence('0 1 2 10 11 12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','0=Manual;1=Self Booking;2=Reserva Direta;10=Portal Online;11=Reserva Indireta;12=Consulta Online','0=Manual;1=Self Booking;2=Reserva directa;10=Portal Online;11=Reserva indirecta;12=Consulta Online','0=Manual;1=Self Booking;2=Direct Reservation;10=Online Portal;11=Indirect Reservation;12=Online Inquiry','','','','','','S',''} )
aAdd( aSX3, {'FL6','13','FL6_DTRESE','D',8,0,'Dt.Reserva','Fch.Reserva','Reserve Dt','Data da Reserva','Fecha de la reserva','Reserve Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','14','FL6_TARPAX','N',15,2,'Trf. Passag.','Trf.Pasajero','Fee Passeng','Tarifa por Passageiro','Tarifa por pasajero','Fee per Passenger','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','15','FL6_TAXPAX','N',15,2,'Taxa Passag.','Taxa Pasaj.','Passeng Fee','Taxa por Passageiro','Tasa por pasajero','Fee per Passenger','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','16','FL6_TAXSER','N',15,2,'Taxa Servico','Tasa servic.','Service Fee','Valor da Taxa de Servico','Valor tasa de servicio','Service Fee Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','17','FL6_TARACO','N',15,2,'Tarifa Acord','Tarifa Acuer','Fee Agreemen','Valor da Tarifa Acordo','Valor Tarifa Acuerdo','Fee Agreement Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','18','FL6_TARPRO','N',15,2,'Tarifa Promo','Tarifa Prom.','Promo Fee','Tarifa Promocional','Tarifa promocional','Promotional Fee','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','19','FL6_TARREF','N',15,2,'Tarifa Refer','Tarifa ref.','Refer Fee','Tarifa de Referencia','Tarifa de referencia','Reference Fee','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','20','FL6_MENTAR','N',15,2,'Menor Tarifa','Menor tarifa','Lower Fee','Valor da menor tarifa','Valor de la menor tarifa','Fee lower value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','21','FL6_MOEDA','C',2,0,'Moeda Tarifa','Moneda tarif','Fee Currency','Cod. da Moeda Tarifa','Cod. Moneda tarifa','Fee currency code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','22','FL6_MOETAX','C',2,0,'Moeda Taxa','Moneda tasa','Currency Rat','Cod. Moeda da Taxa','Cod. Moneda de la tasa','Fee currency code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','23','FL6_MULTA','N',15,2,'Multa','Multa','Penalty','Valor da Multa','Valor de la multa','Penalty Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','24','FL6_CREDIT','N',15,2,'Credito','Credito','Credit','Valor do Credito','Valor del credito','Credit Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','25','FL6_TOTAL','N',15,2,'Total','Total','Total','Valor Total da Reserva','Valor total de la reserva','Reservation Total Value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','26','FL6_IDSOL','C',10,0,'ID Solic.','ID Solic.','Requ ID','ID no Reserve Solicitante','ID en Reserve Solicitante','Reqiestomg Reserve ID','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','27','FL6_NOMESO','C',40,0,'Nome Solic.','Nombre solic','Req name','Nome do Solicitante','Nombre del solicitante','Requester Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','28','FL6_PARTSO','C',6,0,'Partic.Solic','Partic.Solic','Req Partic','Cod. Participante Solic.','Cod. Participante Solic.','Req Participant Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','29','FL6_IDRESP','C',10,0,'ID Resp.','ID Resp.','Resp ID','ID Reserve Responsavel','ID Reserve Responsable','Reserve Responsible ID','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','30','FL6_NOMERE','C',40,0,'Nome Resp.','Nombre resp.','Resp. Name','Nome do Responsavel','Nombre del responsable','Responsible name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','32','FL6_VINFOR','N',14,2,'Informado','Informado','Entered','Valor Informado','Valor informado','Entered Value','@E 99,999,999,999.99','Positivo() .and. FNA685VFL6()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','34','FL6_PARTRE','C',6,0,'Partic. Resp','Partic. Resp','Resp Partic','Cod. Participante Resp.','Cod. Participante Resp.','Resp Participant Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','35','FL6_IDREMA','C',10,0,'ID Remarc.','ID Remarc.','Remark ID','ID do Pedido Remarcacao','ID del pedido remarcacion','Remark Order ID','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','36','FL6_STATUS','C',1,0,'Status','Estatus','Status','Status da Conferencia','Estatus de la Verificac.','Conference Status','',"Pertence('0123')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','','','','','0=Não conferido;1=Conferido Parcialmente;2=Conferido Totalmente;3=Cancelado','0=No verificado;1=Verificado parcialmente;2=Verificado totalmente;3=Anulado','0=Not checked;1=Partially Checked;2=Totally Checked;3=Canceled','','','','','','S',''} )
aAdd( aSX3, {'FL6','37','FL6_FPAGTO','C',2,0,'Forma Pgto','Forma pago','Paymt Method','Forma de Pagamento','Forma de pago','Payment Method','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','2=Fat.Agencia;4=Cartao Corp;5=Cartao Pes;6=A Vista;7=Cartao Vir.;8=Orgao Gov.;9=Fat.Direto;10=Checkout','2=Fact.Agencia;4=Tarj.Corp;5=Tarj.Per;6=Al cont.;7=Tarj.Vir.;8=Organo Gub.;9=Fact.Directa;10=Checkout','2=Agency inc.;4=Corp. Card;5=Pers. Card;6=Cash;7=Vl Card.;8=Gov Organ;9=Direct Factor;10=Checkout','','','','','','S',''} )
aAdd( aSX3, {'FL6','38','FL6_BKOFAT','C',10,0,'BKO Fatura','BKO Factura','BKO Invoice','BKO da empresa Faturar','BKO de la empresa Factur.','BKO of Invoicing company','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','39','FL6_MOTIVO','C',25,0,'Motivo','Motivo','Reason','Motivo da Viagem','Motivo del viaje','Trip reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','40','FL6_ATIVI','C',40,0,'Atividade','Actividad','Activity','Atividade','Actividad','Activity','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','41','FL6_EXTRA1','C',25,0,'Adiantamento','Anticipo','Advance','Adiantamento','Anticipo','Advance','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','42','FL6_EXTRA2','C',25,0,'Cpo Extra2','Cpo.Extra2','Extra Field2','Campo Extra 2','Campo extra 2','Extra Field 2','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','43','FL6_EXTRA3','C',40,0,'Cpo Extra3','Cpo.Extra3','Extra Field3','Campo Extra 3','Campo extra 3','Extra Field 3','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL6','44','FL6_VCONFE','N',14,2,'Vl Conferido','Val.Verif.','Check Value','Valor Conferido','Valor verificado','Checked Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','01','FL7_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL7','02','FL7_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Codigo da Viagem','Codigo del viaje','Trip Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','03','FL7_ITEM','C',2,0,'Item Viagem','Item viaje','Trip Item','Item da Viagem Reserva','Item del viaje reserva','Trip Reservation Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','04','FL7_SUBITM','C',2,0,'Subitem','Subitem','Subitem','Subitem da reserva','Subitem de la reserva','Reservation Subitem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','05','FL7_DSAIDA','D',8,0,'Data Saida','Fch.Salida','Exit Date','Data de saida do voo','Fch.salida del vuelo','Flight dparture date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','06','FL7_HSAIDA','C',5,0,'Hora Saida','Hora salida','Depart Time','Horario de saida do voo','Horario de salida vuelo','Flight departure time','99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','07','FL7_CODORI','C',10,0,'Cod.Origem','Cod.Origen','Origin Code','Cod. do aerporto origem','Cod.del aerpuerto origen','Origin Aeroport Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','08','FL7_ORIGEM','C',40,0,'Nome Origem','Nombre orig.','Origin Name','Nome aeroporto origem','Nombre aeropuerto origen','Origin Airport Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','09','FL7_DCHEGA','D',8,0,'Data chegada','Fch.Llegada','Arrival date','Data de chegada do voo','Fch.llegada del vuelo','Flight Arrival Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','10','FL7_HCHEGA','C',5,0,'Hora Chegada','Hora llegada','Arrival Time','Horario de chegada do voo','Horario llegada vuelo','Flight arrival Time','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','11','FL7_CODES','C',10,0,'Cod.Destino','Cod.Destino','Target Code','Codigo aeroporto destino','Codigo aeropuerto destino','Target Aeroport Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','12','FL7_DESTIN','C',40,0,'Destino','Destino','Target','Aeroporto Destino','Aeropuerto destino','Target Aeroport','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','13','FL7_CODCIA','C',20,0,'Cia Aerea','Cia.Aerea','Company','Codigo da Companhia aerea','Codigo compania aerea','Company Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','14','FL7_NOME','C',40,0,'Nome','Nombre','Name','Nome da companhia','Nombre de la compania','Company Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','15','FL7_CLASSE','C',40,0,'Classe','Clase','Class','Classe da Passagem','Clase del pasaje','Ticket Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','16','FL7_VOO','C',40,0,'Voo','Vuelo','Flight','Codigo do Voo','Codigo del vuelo','Flight Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','17','FL7_STATUS','C',40,0,'Status','Estatus','Status','Status da Reserva','Estatus de la reserva','Reservation Status','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','18','FL7_TE','C',3,0,'Tp. Entrada','Tp. Entrada','Inflow Type','Tipo de Entrada','Tipo de Entrada','Inflow Type','@!','ExistCpo("SF4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SF4',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL7','19','FL7_PROD','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','ExistCpo("SB1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','030','','S',''} )
aAdd( aSX3, {'FL8','01','FL8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL8','02','FL8_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao de Viagem','Solicitud de viaje','Trip request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','03','FL8_ITEM','C',2,0,'Item','Item','Item','Item da Viagem','Item del viaje','Trip Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','04','FL8_SUBITM','C',2,0,'Subitem','Subitem','Subitem','Subitem da Reserva','Subitem de la reserva','Reservation subitem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','05','FL8_DSAIDA','D',8,0,'Data Saida','Fch.Salida','Departure Dt','Data de Saida do Onibus','Fch.Salida del autobus','Bus depart date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','06','FL8_HSAIDA','C',5,0,'Hora Saida','Hora Salida','Depart Time','Horario saida do onibus','Horario salida autobus','Bus departure time','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','07','FL8_CODORI','C',10,0,'Cod.Origem','Cod.Origen','Origin Code','Codigo origem rodoviaria','Codigo origen carretera','Roadway origin code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','08','FL8_ORIGEM','C',40,0,'Origem','Origen','Origin','Nome rodoviaria de origem','Nomb. Carretera de origen','Origin roadway name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','09','FL8_DCHEGA','D',8,0,'Dt.Chegada','Fch.Llegada','Arrival Dt','Data de chegada do onibus','Fecha llegada del autobus','Bus arrival date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','10','FL8_HCHEGA','C',5,0,'Hora Chegada','Hora llegada','Arrival Time','Horario chegada destino','Horario llegada destino','Target arrival time','99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','11','FL8_CODDES','C',10,0,'Cod.Destino','Cod.Destino','Target Code','Cod.Rodoviario Destino','Cod. Carretera destino','Roadway target code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','12','FL8_DESTIN','C',40,0,'Destino','Destino','Target','Rodoviaria Destino','Carretera Destino','Target roadway','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','13','FL8_CODCIA','C',15,0,'Cod.Comp.','Cod.Comp.','Comp Code','Cod.da comp. rodoviaria','Cod.de comp.trans.carr.','Roadway comp code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','14','FL8_NOME','C',40,0,'Nome','Nombre','Name','Nome da companhia','Nombre de la compania','Company Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','15','FL8_CLASSE','C',40,0,'Classe','Clase','Class','Classe do onibus','Clase del autobus','Bus Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL8','16','FL8_PROD','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','ExistCpo("SB1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','030','','S',''} )
aAdd( aSX3, {'FL8','17','FL8_TE','C',3,0,'Tp. Entrada','Tp. Entrada','Inflow Type','Tipo de Entrada','Tipo de Entrada','Inflow Type','@!','ExistCpo("SF4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SF4',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','01','FL9_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','Ststem Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FL9','02','FL9_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Codigo da Viagem','Codigo del viaje','Trip Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','03','FL9_ITEM','C',2,0,'Item Viagem','Item viaje','Trip Item','Item da viagem','Item del viaje','Trip Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','04','FL9_SUBITM','C',2,0,'Subitem','Subitem','Subitem','Subitem da Viagem','Subitem del viaje','Trip Subitem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','05','FL9_CODCID','C',10,0,'Cod.Cidade','Cod.Ciudad','City Code','Código da cidade do hotel','Codigo ciudad del hotel','Hotel City Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','06','FL9_CIDADE','C',40,0,'Cidade','Ciudad','City','Nome da cidade','Nombre de la ciudad','City name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','07','FL9_CODHOT','C',15,0,'Codigo Hotel','Codigo Hotel','Hotel Code','Codigo do hotel','Codigo del hotel','Hotel Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','08','FL9_NOME','C',40,0,'Nome','Nombre','Name','Nome do Hotel','Nombre del hotel','Hotel Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','09','FL9_DCHKIN','D',8,0,'Dt. Checkin','Fc. Checkin','Checkin Date','Data do checkin','Fch. del Checkin','Checkin Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','10','FL9_HCHKIN','C',5,0,'Hr. Check-in','Hr. Check-in','Checkin Time','Hora do check-in','Hora del check-in','Check-in Time','99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','11','FL9_DCHKOU','D',8,0,'Dt.Check-Out','Fc.Check-Out','Checkout Dt','Data do Check-Out','Fch. del Check-Out','Checkout Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','12','FL9_HCHKOU','C',5,0,'Hr Check-Out','Hr Check-Out','Checkout Tm','Horário do Check-Out','Horario del Check-Out','Check-out Time','99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','13','FL9_CATEG','C',40,0,'Categoria','Categoria','Category','Categoria da acomodação','Categoria de la Acomodac.','Accomodation category','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','14','FL9_DIARIA','N',3,0,'Diarias','Diarias','Days','Num. diarias reservadas','Num. diarias reservadas','Num reserved days','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','15','FL9_CNPJ','C',14,0,'CNPJ','RCPJ','CNPJ','CNPJ do Hotel','CPJ del Hotel','Hotel CNPJ','@R 99.999.999/9999-99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FL9','16','FL9_PROD','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','ExistCpo("SB1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','030','','S',''} )
aAdd( aSX3, {'FL9','17','FL9_TE','C',3,0,'Tp. Entrada','Tp. Entrada','Inflow Type','Tipo de Entrada','Tipo de Entrada','Inflow Type','@!','ExistCpo("SF4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SF4',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','01','FLA_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLA','02','FLA_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Cod. Solicitacao Viagem','Cod. Solicitud Viaje','Travel Request Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','03','FLA_ITEM','C',2,0,'Item','Item','Item','Item da viagem','Item del viaje','Trip Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','04','FLA_SUBITM','C',2,0,'Subitem','Subitem','Subitem','Subitem da reserva','Subitem de la reserva','Reservation subitem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','05','FLA_INICIO','D',8,0,'Inicio','Inicio','Start','Inicio da Validade','Inicio de la validez','Start Validity','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','06','FLA_FINAL','D',8,0,'Final','Final','End','Final da Validade','Final de la validez','End Validity','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','07','FLA_CODCID','C',10,0,'Cod.Cidade','Cod.Ciudad','City Code','Codigo da cidade','Codigo de la ciudad','City Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','08','FLA_CIDADE','C',40,0,'Cidade','Ciudad','City','Nome da cidade','Nombre de la ciudad','City Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','09','FLA_CODSEG','C',10,0,'Cod.Segurado','Cod.Asegurad','Insured Code','Codigo do segurado','Codigo del asegurado','Insured Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','10','FLA_NOME','C',40,0,'Seguradora','Aseguradora','Insurer','Nome da Seguradora','Nombre de la aseguradora','Insurer Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','11','FLA_PLANO','C',40,0,'Plano','Plan','Plan','Descricao do plano','Descripcion del plan','Plan Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','12','FLA_DIARIA','N',3,0,'Diarias','Diarias','Days','Numero de diarias','Numero de diarias','Number of Days','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLA','13','FLA_PROD','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','ExistCpo("SB1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','030','','S',''} )
aAdd( aSX3, {'FLA','14','FLA_TE','C',3,0,'Tp. Entrada','Tp. Entrada','Inflow Type','Tipo de Entrada','Tipo de Entrada','Inflow Type','@!','ExistCpo("SF4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SF4',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','01','FLB_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLB','02','FLB_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao da Viagem','Solicitud de viaje','Trip Request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','03','FLB_ITEM','C',2,0,'Item','Item','Item','Item da viagem','Item del viaje','Trip Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','04','FLB_SUBITM','C',2,0,'Subitem','Subitem','Subitem','Subitem da viagem','Subitem del viaje','Trip Subitem','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','05','FLB_CODRET','C',10,0,'Cod.Cidade','Cod.Ciudad','City Code','Codigo da Cidade Retirada','Codigo de la ciudad Ret.','Pickup City Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','06','FLB_CIDRET','C',40,0,'Cidade Ret.','Cidade Ret.','Pickup City','Cidade retirada veiculo','Ciudad retiro vehiculo','Vehicle Pickup City','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','07','FLB_DRETIR','D',8,0,'Retirada','Retiro','Pickup','Data de Retirada Veiculo','Fch. de Retiro del Vehic.','Vehicle Pickup Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','08','FLB_CODDEV','C',10,0,'Cod.Devol.','Cod.Devol.','Return Code','Codigo cidade devolucao','Codigo ciudad devolucion','Return City Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','09','FLB_CIDDEV','C',40,0,'Cidade Devol','Cidade Devol','Return City','Cidade de Devolucao Veic.','Ciudad de Devoluc. Vehic.','Vehicle Return City','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','10','FLB_DDEVOL','D',8,0,'Devolucao','Devolucion','Return','Data de devolucao','Fecha de devolucion','Return Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','11','FLB_LOCDEV','C',40,0,'Local Devol.','Lugar devol.','Return locat','Local de devolução','Lugar de devolucion','Return Location','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','12','FLB_IDLOC','C',10,0,'Cod.Locadora','Cod.Rentador','Car Rent Cod','Codigo da locadora','Codigo de la rentadora','Car Rental Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','13','FLB_NOME','C',40,0,'Locadora','Rentadora','Car Rental','Nome da locadora','Nombre de la rentadora','Car Rental Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','14','FLB_TIPVEI','C',40,0,'Tipo Veiculo','Tp.Vehiculo','Vehicle Type','Tipo do veiculo','Tipo del vehiculo','Vehicle Type','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','15','FLB_DIARIA','N',3,0,'Diarias','Diarias','Days','Numero de diarias','Numero de diarias','Number of Days','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLB','16','FLB_PROD','C',15,0,'Produto','Producto','Product','Produto','Producto','Product','@!','ExistCpo("SB1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','030','','S',''} )
aAdd( aSX3, {'FLB','17','FLB_TE','C',3,0,'Tp. Entrada','Tp. Entrada','Inflow Type','Tipo de entrada','Tipo de entrada','Inflow Type','@!','ExistCpo("SF4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SF4',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLC','01','FLC_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLC','02','FLC_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao de Viagem','Solicitud de viaje','Trip Request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLC','03','FLC_PARTIC','C',6,0,'Cod.Partic.','Cod.Partic.','Part. Code','Cod. Participante','Cod. Participante','Participant Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLC','04','FLC_IDRESE','C',9,0,'Id Reserve','Id Reserva','Reserve ID','Id Passageiro na Reserve','Id Pasajero en la reserva','Passenger ID on Reserve','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLC','05','FLC_NOME','C',40,0,'Participante','Participante','Participant','Nome do Passageiro','Nombre del pasajero','Passenger Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLC','06','FLC_BILHET','C',20,0,'Bilhete','Billete','Ticket','Bilhete do Passageiro','Billete del pasajero','Passenger Ticket','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLD','01','FLD_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','R','','','','','','','','','033','0','S',''} )
aAdd( aSX3, {'FLD','02','FLD_VIAGEM','C',10,0,'Cod. Viagem','Cod. Viaje','Trip Code','Código da Viagem','Codigo del viaje','Trip Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','03','FLD_ITEM','C',2,0,'Item','Item','Item','Item da Reserva','Item de la reserva','Reservation Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','04','FLD_PARTIC','C',6,0,'Cód. Partic.','Cod. Partic.','Parti Code','Código do Participante','Codigo del participante','Participant Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','05','FLD_NOMEPA','C',40,0,'Participante','Participante','Participant','Nome do Participante','Nombre del participante','Participant name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_PARTIC,1,"")','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_PARTIC,1,"")','','0','S',''} )
aAdd( aSX3, {'FLD','06','FLD_ADIANT','C',2,0,'Adiantamento','Anticipo','Advance','Código do Adiantamento','Codigo del anticipo','Advance Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','07','FLD_SOLIC','C',6,0,'Cód. Solic.','Cod. Solic.','Req Code','Código do Solicitante','Codigo del solicitante','Requester Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','08','FLD_NOMESO','C',40,0,'Solicitante','Solicitante','Requester','Nome do Solicitante','Nombre del solicitante','Requester Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_SOLIC,1,"")','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_SOLIC,1,"")','','0','S',''} )
aAdd( aSX3, {'FLD','09','FLD_DTSOLI','D',8,0,'Dt. Solicit.','Fch.Solicit.','Request Dt.','Data da Solicitação','Fecha de solicitud','Request Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','10','FLD_DTPREV','D',8,0,'Dt. Prev. Pg','Fc. Prev. Pg','Forec.Pay.Dt','Dt. de Previsão do Pagto','Fch. de Prevision de pago','Forecast Payment Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','11','FLD_DTPAGT','D',8,0,'Dt. Pagto.','Fch.Pago','Payment Dt','Dt. do Pagamento','Fch. del pago','Payment Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','12','FLD_VALOR','N',15,2,'Valor','Valor','Value','Valor do Adiantamento','Valor del anticipo','Advance Value','@E 999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','13','FLD_MOEDA','C',1,0,'Moeda','Moneda','Currency','Moeda','Moneda','Currency','','Pertence(" 123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(132) + Chr(128),'','','','S','A','R','','','1=Real;2=Dolar;3=Euro','1=Real;2=Dolar;3=Euro','1=Real;2=Dollar;3=Euro','','','','','0','S',''} )
aAdd( aSX3, {'FLD','14','FLD_VALAPR','N',15,2,'Vl. Aprovado','Val.Aprobado','Approved Vl','Valor Aprovado','Valor aprobado','Approved Value','@E 999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','15','FLD_APROV','C',6,0,'Cód. Aprov.','Cód. Aprob.','Approver Cd.','Código do Aprovador','Codigo del aprobador','Approver Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','16','FLD_NOMEAP','C',40,0,'Aprovador','Aprobador','Approver','Nome do Aprovador','Nombre del aprobador','Approver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_APROV,1,"")','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLD->FLD_APROV,1,"")','','0','S',''} )
aAdd( aSX3, {'FLD','17','FLD_DTAPRO','D',8,0,'Dt. Aprov.','Fch.Aprob.','Approval Dt.','Data da Aprovação','Fecha de la aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDatabase','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','18','FLD_OBSAPR','C',100,0,'Obs. Aprov.','Obs. Aprob.','Appr Note','Obs. Aprovação','Obs. Aprobacion','Approval Note','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','19','FLD_STATUS','C',1,0,'Status','Estatus','Status','Status do Adiantamento','Estatus del anticipo','Advance Status','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','0=Negado;1=Solicitado;2=Aprovado;3=Liberado Pagamento;4=Pago;6=Bloqueado;7=Sem Valor;8=Avaliação Gestor;9=Cancelado','','','','','','','0','S',''} )
aAdd( aSX3, {'FLD','20','FLD_ENCERR','C',1,0,'Encerrado','Finalizado','Closed','Adiantamento Encerrado','Anticipo finalizado','Closed Advance','9',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"2"','',1,Chr(132) + Chr(128),'','','','','A','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','','','','0','S',''} )
aAdd( aSX3, {'FLD','21','FLD_FORNEC','C',6,0,'Fornecedor','Proveedor','Supplier','Código do Fornecedor','Codigo del proveedor','Supplier Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FOR',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','001','1','S',''} )
aAdd( aSX3, {'FLD','22','FLD_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Fornecedor','Tienda del proveedor','Supplier Store','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','002','1','S',''} )
aAdd( aSX3, {'FLD','23','FLD_PREFIX','C',3,0,'Prefixo','Prefijo','Prefix','Prefixo do Título','Prefijo del titulo','Title Prefix','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLD','24','FLD_TIPO','C',3,0,'Tipo','Tipo','Type','Tipo do Título','Tipo de titulo','Title Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','05',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLD','25','FLD_TITULO','C',9,0,'Num. Título','No. Titulo','Title Num','Número do Título','Numero del titulo','Title Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','018','1','S',''} )
aAdd( aSX3, {'FLD','26','FLD_PARCEL','C',1,0,'Parcela','Cuota','Installment','Parcela do Título','Cuota del titulo','Installment Title','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','011','1','S',''} )
aAdd( aSX3, {'FLD','27','FLD_JUSTIF','M',80,0,'Justific.','Justific.','Reason','Justificativa','Justificativa','Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','0','S',''} )
aAdd( aSX3, {'FLE','01','FLE_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLE','02','FLE_TIPO','C',1,0,'Tipo','Tipo','Type','Tipo da Prest. de Contas','Tipo de prest. de cuentas','Rendering Accounts Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','03','FLE_PRESTA','C',10,0,'Pres. Contas','Pres.Cuentas','Rend Account','Prestação de Contas','Prestacion de cuentas','Rendering Accounts','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','04','FLE_PARTIC','C',6,0,'Cod. Partic.','Cod. Partic.','Partic Code','Código do Participante','Codigo del participante','Participant Code','@!','ExistCpo("RD0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','RD0',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','05','FLE_ITEM','C',3,0,'Item','Item','Item','Item prestação de contas','Item prestacion de cuenta','Rendering Accounts Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','06','FLE_DATA','D',8,0,'Data','Fecha','Date','Data da despesa','Fecha del gasto','Expense date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','07','FLE_DESPES','C',6,0,'Despesa','Gasto','Expense','Código da Despesa','Codigo del gasto','Expense Code','@!',"ExistCpo('FLG')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FLG',1,Chr(133) + Chr(128),'','S','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','08','FLE_DESCRI','C',40,0,'Descrição','Descripcion','Description','Descrição da Despesa','Descripcion del gasto','Expense Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IIF(!INCLUI,GETADVFVAL("FLG","FLG_DESCRI",XFILIAL("FLG")+FLE->FLE_DESPES,1,""),"")','',1,Chr(132) + Chr(128),'','','','','V','V','','','','','','','','GETADVFVAL("FLG","FLG_DESCRI",XFILIAL("FLG")+FLE->FLE_DESPES,1,"")','','','S',''} )
aAdd( aSX3, {'FLE','09','FLE_GRUPO','C',6,0,'Grupo','Grupo','Group','Grupo da Despesa','Grupo del gasto','Expense Group','@!','ExistCpo("FLK")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FLK',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','10','FLE_QUANT','N',4,0,'Quantidade','Cantidad','Quantity','Quantidade da despesa','Cantidad del gasto','Qtty expense','@E 9,999','Positivo() .And. !Vazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','11','FLE_MOEDA','C',1,0,'Moeda','Moneda','Currency','Moeda','Moneda','Currency','@!','Pertence("1239")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(133) + Chr(128),'','','','','A','R','','','1=Real;2=Dolar;3=Euro;9=Outras','1=Real;2=Dolar;3=Euro;9=Otras','1=Real;2=Dollar;3=Euro;9=Others','','','','','','S',''} )
aAdd( aSX3, {'FLE','12','FLE_TOTAL','N',15,2,'Valor Total','Valor total','Total Value','Valor Total da Despesa','Valor total del gasto','Total Expense Value','@E 999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','13','FLE_TXCONV','N',15,2,'Tx.Conversão','Ts.Convers.','Convers Rate','Taxa de conversão','Tasa de conversion','Conversion rate','@E 999,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','M->FLE_MOEDA == "9"','','','','S',''} )
aAdd( aSX3, {'FLE','14','FLE_VALREE','N',15,2,'Reembolsável','Reembolsable','Reimburs','Valor Reembolsável','Valor reembolsable','Reimburs value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','15','FLE_VALNRE','N',15,2,'Não Reembol.','No Reembol.','Not Reimburs','Valor Não Reembolsavel','Valor no reembolsable','Not reimburs value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','16','FLE_DESCON','N',15,2,'Desconto','Descuento','Discount','Valor de Desconto','Valor de descuento','Discount Value','@E 999,999,999,999.99','Positivo() .And. F677VLDESC()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','17','FLE_DETDES','C',100,0,'Detalhe Desc','Detalle desc','Disc Detail','Detalhe do Desconto','Detalle del descuento','Discount Detail','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLE','18','FLE_VALUNI','N',15,2,'Val. Unit.','Val. Unit.','Unit Value','Valor unitário','Valor unitario','Unit value','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','01','FLF_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLF','02','FLF_TIPO','C',1,0,'Tipo','Tipo','Type','Tipo da Prestação','Tipo de la financiacion','Rendering Type','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'"2"','',1,Chr(133) + Chr(128),'','','','S','V','R','','','1=Viagem;2=Avulsa','1=Viaje;2=Avulsa','1=Trip;2=Detached','','','','','1','S',''} )
aAdd( aSX3, {'FLF','03','FLF_PRESTA','C',10,0,'Pres. Contas','Pres.Cuentas','Rend Account','Cod. Prestação de Contas','Cod.Prestacion de cuentas','Rendering of Accoutns Cod','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'FINA677NEW(M->FLF_TIPO)','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','04','FLF_VIAGEM','C',10,0,'Cod. Viagem','Cod. Viaje','Trip Code','Codigo da viagem','Codigo del viaje','Trip Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','05','FLF_ITEM','C',2,0,'Item','Item','Item','Item da Reserva','Item de la reserva','Reserve Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','06','FLF_PARTIC','C',6,0,'Cod. Partic.','Cod. Partic.','Partic Code','Código do Participante','Codigo del participante','Participant Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(133) + Chr(128),'','S','','S','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','07','FLF_NOMEPA','C',40,0,'Participante','Participante','Participant','Nome do participante','Nombre del participante','Participant Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+M->FLF_PARTIC,1,"")','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLF->FLF_PARTIC,1,"")','','1','S',''} )
aAdd( aSX3, {'FLF','08','FLF_EMISSA','D',8,0,'Emissão','Emision','Issue','Data de Emissão','Fecha de emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','09','FLF_DTINI','D',8,0,'Saída','Salida','Departure','Data de Saída','Fecha de salida','Departure Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','','1','S',''} )
aAdd( aSX3, {'FLF','10','FLF_DTFIM','D',8,0,'Chegada','Llegada','Arrival','Data de chegada','Fecha de llegada','Arrival date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','','1','S',''} )
aAdd( aSX3, {'FLF','11','FLF_NACION','C',1,0,'Nacional','Nacional','Domestic','Viagem Nacional','Viaje Nacional','Domestic Trip','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','M->FLF_TIPO == "2"','','','1','S',''} )
aAdd( aSX3, {'FLF','12','FLF_MOTIVO','M',80,0,'Motivo','Motivo','Reason','Motivo da Viagem','Motivo del viaje','Trip Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','A','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','13','FLF_CLIENT','C',6,0,'Cliente','Cliente','Client','Código do Cliente','Codigo del cliente','Client Code','@!','ExistCpo("SA1",M->FLF_CLIENT)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SA1',1,Chr(132) + Chr(128),'','S','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','001','1','S',''} )
aAdd( aSX3, {'FLF','14','FLF_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Cliente','Tienda del cliente','Client Store','@!','ExistCpo("SA1",M->FLF_CLIENT+M->FLF_LOJA)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','S','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','002','1','S',''} )
aAdd( aSX3, {'FLF','15','FLF_RAZAO','C',40,0,'Nome Cliente','Nombre clien','Client Name','Nome do Cliente','Nombre del cliente','Client Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IIF(!INCLUI,GETADVFVAL("SA1","A1_NOME",XFILIAL("SA1")+FLF->FLF_CLIENT+FLF->FLF_LOJA,1,""), "")','',1,Chr(132) + Chr(128),'','','','S','V','V','','','','','','','','GETADVFVAL("SA1","A1_NOME",XFILIAL("SA1")+FLF->FLF_CLIENT+FLF->FLF_LOJA,1,"")','','1','S',''} )
aAdd( aSX3, {'FLF','16','FLF_CC','C',9,0,'Centro Custo','Centro costo','Cost Center','Centro de Custo','Centro de costo','Cost Center','@!',"Vazio() .Or. ExistCpo('CTT')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTT',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','M->FLF_TIPO == "2"','','004','1','S',''} )
aAdd( aSX3, {'FLF','17','FLF_DTFECH','D',8,0,'Fechamento','Cierre','Closing','Data do Fechamento','Fecha de cierre','Closing Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','18','FLF_STATUS','C',1,0,'Status','Estatus','Status','Status da prestação','Estatus de la prestacion','Rendering Status','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','19','FLF_FATCLI','N',3,0,'% Cliente','% Cliente','% Client','% Faturamento do cliente','% Facturacion del cliente','% Client Invoicing','@E 999','Positivo() .And. (M->FLF_FATCLI + M->FLF_FATEMP) <= 100',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','','1','S',''} )
aAdd( aSX3, {'FLF','20','FLF_FATEMP','N',3,0,'% Empresa','% Empresa','% Company','% Faturamento Empresa','% Facturacion empresa','% Company Invoicing','@E 999','Positivo() .And. (M->FLF_FATCLI + M->FLF_FATEMP) <= 100',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','M->FLF_TIPO == "2"','','','1','S',''} )
aAdd( aSX3, {'FLF','21','FLF_RECPAG','C',1,0,'Receb/Pagam','Cobro/Pago','Receiv/Paym','Recebimento ou Pagamento','Cobro o pago','Receive or Payment','@!','Pertence("PR")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'FLF','22','FLF_CONFER','C',6,0,'Cod. Confer.','Cod. Verif.','Confer Code','Código do conferente','Codigo del verificacion','Confer Code','@!','ExistCpo("RD0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','23','FLF_NOMECF','C',40,0,'Conferente','Verificador','Confer','Nome do conferente','Nombre del verificador','Conferent Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IIF(!INCLUI,GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLF->FLF_CONFER,1,""),"")','',1,Chr(132) + Chr(128),'','','','','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLF->FLF_CONFER,1,"")','','1','S',''} )
aAdd( aSX3, {'FLF','24','FLF_DTCONF','D',8,0,'Conferencia','Verificacion','Conference','Data da Conferência','Fecha de verificacion','Conference Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','25','FLF_OBCONF','C',100,0,'Obs. Confer.','Obs. Verif.','Confer Note','Observação da conferência','Observacion verificacion','Conference Note','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','A','R','','','','','','','','','','1','S',''} )
aAdd( aSX3, {'FLF','26','FLF_CLIFOR','C',6,0,'Cli/For','Cli/Pro','Cli/Supp','Cliente / Fornec.','Cliente / Proveed.','Client / Suppl','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','001','2','S',''} )
aAdd( aSX3, {'FLF','27','FLF_FLOJA','C',2,0,'Loja Cli/For','Tien.Cli/Pro','Sto Cli/Supp','Loja Cliente/Fornecedor','Tienda Cliente/Proveedor','Store Client/Supplier','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','002','2','S',''} )
aAdd( aSX3, {'FLF','28','FLF_PREFIX','C',3,0,'Prefixo','Prefijo','Prefix','Prefixo do Titulo','Prefijo del titulo','Title Prefix','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'FLF','29','FLF_TIPTIT','C',3,0,'Tipo Titulo','Tipo Titulo','Title Type','Tipo do Título','Tipo del titulo','Title Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'FLF','30','FLF_TITULO','C',9,0,'Num. Titulo','Num. Titulo','Num Type','NUmero do Título','Numero del titulo','Title Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','018','2','S',''} )
aAdd( aSX3, {'FLF','31','FLF_PARCEL','C',1,0,'Parcela','Cuota','Installment','Parcela do Título','Cuota del titulo','Title Installment','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','011','2','S',''} )
aAdd( aSX3, {'FLF','32','FLF_PEDIDO','C',6,0,'Pedido','Pedido','Order','Pedido Gerado','Pedido generado','Generated Order','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','33','FLF_VALCOB','N',14,2,'Vlr Cobrado','Val.Cobrado','Charged Val','Valor Cobrado do Cliente','Valor cobrado del cliente','Client Charged Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','34','FLF_TDESP1','N',15,2,'Tot. Desp. 1','Tot.Gasto 1','Tot Exp 1','Total Despesa Moeda 1','Total gasto moneda 1','Total Expense Currency 1','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','35','FLF_TDESP2','N',15,2,'Tot. Desp. 2','Tot.Gasto 2','Tot Exp 2','Total Despesa Moeda 2','Total gasto moneda 2','Total Expense Currency 2','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','36','FLF_TDESP3','N',15,2,'Tot. Desp. 3','Tot.Gasto 3','Tot Exp 3','Total Despesa Moeda 3','Total gasto moneda 3','Total Expense Currency 3','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','37','FLF_TVLRE1','N',15,2,'Tot.Reemb.1','Tot.Reemb.1','Tot Reimb 1','Total Reembolsavel Moeda1','Total reembols. moneda 1','Total Reimburs Currency 1','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','38','FLF_TVLRE2','N',15,2,'Tot.Reemb. 2','Tot.Reemb. 2','Tot Reimb 2','Total Reembolsável Moeda2','Total reembols. moneda 2','Total Reimburs Currency 2','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','39','FLF_TVLRE3','N',15,2,'Tot.Reemb. 3','Tot.Reemb. 3','Tot Reimb 3','Total Reembolsavel Moeda3','Total reembols. moneda 3','Total Reimburs Currency 3','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','40','FLF_TDESC1','N',15,2,'Tot. Desco 1','Tot. Desc. 1','Tot Disc 1','Total Desconto Moeda 1','Total descuento moneda 1','Total Discount Currency 1','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','41','FLF_TDESC2','N',15,2,'Tot. Desco 2','Tot. Desc. 2','Tot Disc 2','Total Desconto Moeda 2','Total descuento moneda 2','Total Discount Currency 2','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','42','FLF_STATMX','C',1,0,'Fecham.Moeda','Cierre moned','Closing Curr','Fecham. Moeda Estrangeira','Cierre moneda extranjera','Closing Foreign Currency','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,Chr(132) + Chr(128),'','','','N','V','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S',''} )
aAdd( aSX3, {'FLF','43','FLF_TDESC3','N',15,2,'Tot. Desco 3','Tot.Desc. 3','Tot Disc 3','Total Desconto Moeda 3','Total descuento moneda 3','Total Discount Currency 3','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','44','FLF_TADIA1','N',15,2,'Tot. Adia.M1','Tot.Ant..M1','Tot Adv C1','Total de Adiantam. Moeda1','Total de anticipo moneda1','Total Advance Currency 1','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','45','FLF_TADIA2','N',15,2,'Tot. Adia M2','Tot.Ant. M2','Tot Adv C1','Total de Adiantam. Moeda2','Total de anticipo moneda2','Total Advance Currency 2','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','46','FLF_TADIA3','N',15,2,'Tot. Adia M3','Tot.Ant. M3','Tot Adv C1','Total de Adiantam. Moeda3','Total de anticipo moneda3','Total Advance Currency 3','@E 999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLF','47','FLF_DTBAIX','D',8,0,'Dt Baixa','Fch.Baja','Write-off Dt','Data da baixa do titulo','Fecha baja del titulo','Title Write-off Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'FLF','48','FLF_ABONO','C',1,0,'Abono','Bono','Waiver','Titulo Abono','Titulo bono','Waiver Title','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"2"','',1,Chr(128) + Chr(128),'','','','N','V','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','','','','2','S',''} )
aAdd( aSX3, {'FLG','01','FLG_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','Branch of System','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLG','02','FLG_CODIGO','C',6,0,'Codigo Desp','Codigo Gasto','Expense Code','Codigo da Despesa','Codigo del gasto','Expense Code','999999','ExistChav("FLG")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLG','03','FLG_DESCRI','C',40,0,'Descricao','Descripcion','Description','Descricao Tipo de Despesa','Descripcion tipo de gasto','Expense Type Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLG','04','FLG_LIMITE','C',1,0,'Tipo Limite','Tipo limite','Limit Type','Tipo Limite da Despesa','Tipo limite del gasto','Expense Limit Type','','Pertence("0123") .AND. FN679LIMVL()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,Chr(132) + Chr(128),'','','','N','A','R','','','0=Sem Limite;1=Limite Diario;2=Limite Total;3=Limite/Despesa','0=Sin limite;1=Limite diario;2=Limite total;3=Limite/Gasto','0=Without Limit;1=Daily Limit;2=Total Limit;3=Limit/Expenses','','','','','','S',''} )
aAdd( aSX3, {'FLG','05','FLG_GRUPO','C',6,0,'Grupo','Grupo','Group','Codigo do Grupo de Despes','Codigo del grupo de gasto','Expense Group Code','','ExistCpo("FLK") .OR. Vazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FLK',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLG','06','FLG_CONTA','C',20,0,'Conta Contab','Cuenta Cont.','Ledger Acct.','Codigo da Conta Contabil','Codigo cuenta contable','Code of Ledger Account','@!','ExistCpo("CT1")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CT1',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','003','','S',''} )
aAdd( aSX3, {'FLH','01','FLH_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLH','02','FLH_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao da viagem','Solicitud del viaje','Trip Request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLH','03','FLH_ITEM','C',2,0,'Item','Item','Item','Item da reserva','Item de la reserva','Reservation item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLH','04','FLH_CC','C',9,0,'Centro Custo','Centro costo','Cost Center','Cod. Centro de Custo','Cod. Centro de costo','Cost Center Code','@!','ExistCPO("CTT")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTT',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','004','','S',''} )
aAdd( aSX3, {'FLH','05','FLH_PORCEN','N',6,2,'Porcentagem','Porcentaje','Percentage','Porcentagem de rateio','Porcentaje de prorrateo','Apportion.Percentage','@E 999.99%','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLI','01','FLI_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLI','02','FLI_GRUPO','C',6,0,'Grupo','Grupo','Group','Grupo de Acesso','Grupo de acceso','Access Group','','ExistChav("FLI")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLI','03','FLI_DESCRI','C',40,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del grupo','Group Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLI','04','FLI_RESPON','C',6,0,'Responsavel','Responsable','Responsible','Codigo do Responsavel','Codigo del responsable','Code Responsible','','FN683VALID("FLI")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(133) + Chr(128),'','S','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLI','05','FLI_NOME','C',40,0,'Nome','Nombre','Name','Nome do Responsavel','Nombre del responsable','Name Responsible','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(INCLUI,"",Posicione("RD0",1,xFilial("RD0")+FLI->FLI_RESPON,"RD0_NOME"))','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','01','FLJ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLJ','02','FLJ_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Codigo da Viagem','Codigo del viaje','Trip Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','03','FLJ_ITEM','C',2,0,'Pedido','Pedido','Order','Pedido da Viagem','Pedido del viaje','Trip Order','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','04','FLJ_SUBITM','C',2,0,'Sequencia','Secuencia','Sequence','Sequencia da Aprovação','Secuencia de aprobacion','Approval Sequence','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','05','FLJ_PARTIC','C',6,0,'Cód. Aprov.','Cod. Aprob.','App.Code','Código do Aprovador','Codigo del aprobador','Approver Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','06','FLJ_NOME','C',40,0,'Aprovador','Aprobador','Approver','Nome do Aprovador','Nombre del aprobador','Approver Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLJ','07','FLJ_EMAIL','C',200,0,'Email','E-mail','Email','Email do aprovador','E-mail del aprobador','Approver Email','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLK','01','FLK_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del sistema','Branch of System','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLK','02','FLK_GRUPO','C',6,0,'Grupo','Grupo','Group','Grupo de despesas','Grupo de gastos','Expense Group','','ExistChav("FLK")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLK','03','FLK_DESCRI','C',40,0,'Descricao','Descripcion','Description','Descricao do Grupo','Descripcion del grupo','Description of Group','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLK','04','FLK_LIMITE','C',1,0,'Tipo Limite','Tipo limite','Limit Type','Tipo do Limite da Despesa','Tipo del limite del gasto','Expense Limit Type','','Pertence("012") .AND. FN681LIMVL()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,Chr(133) + Chr(128),'','','','N','A','R','','','0=Sem Limite;1=Limite Diario;2=Limite Total','0=Sin limite;1=Limite diario;2=Limite total','0=Without Limit;1=Daily Limit;2=Total Limit','','','','','','S',''} )
aAdd( aSX3, {'FLL','01','FLL_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLL','02','FLL_GRUPO','C',6,0,'Grupo','Grupo','Group','Codigo do Grupo de Acesso','Codigo grupo de acceso','Access Group Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLL','03','FLL_PARTIC','C',6,0,'Participante','Participante','Participant','Codigo do Participante','Codigo del participante','Participant Code','','FN683VALID("FLL")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLL','04','FLL_NOME','C',40,0,'Nome','Nombre','Name','Nome do Participante','Nombre del participante','Particpant Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(INCLUI,"",Posicione("RD0",1,xFilial("RD0")+FLL->FLL_PARTIC,"RD0_NOME"))','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','01','FLM_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLM','02','FLM_VIAGEM','C',10,0,'Cod. Viagem','Cod. Viaje','Trip Code','Código da Viagem','Codigo del viaje','Trip Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','03','FLM_PARTIC','C',6,0,'Participante','Participante','Participant','Código do Participante','Codigo del participante','Participant Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','04','FLM_ADIANT','C',2,0,'Adiantamento','Anticipo','Advance','Código do Adiantamento','Codigo del anticipo','Advance Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','05','FLM_SEQ','C',1,0,'Seq.','Sec.','Seq','Sequência de Liberação','Secuencia de autorizacion','Release Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','06','FLM_APROV','C',6,0,'Cód. Aprov.','Cod. Aprob.','Approv.Code','Código do Aprovador','Codigo del aprobador','Approver Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','07','FLM_NOMEAP','C',40,0,'Aprovador','Aprobador','Approver','Nome do Aprovador','Nombre del aprobador','Approver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+ FLM_APROV,1,"")','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+ FLM_APROV,1,"")','','','S',''} )
aAdd( aSX3, {'FLM','08','FLM_STATUS','C',1,0,'Status','Estatus','Status','Status da Liberação','Estatus liberacion','Release Status','@!','Pertence("0123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','0=Indisponível;1=Ag. Liberação; 2=Aprovada;3=Reprovada','0=Indisponible;1=Ag. Autorizacion; 2=Aprobada;3=Reprobada','0=Unavailable;1=Release Ag.; 2=Approved;3=Rejected','','','','','','S',''} )
aAdd( aSX3, {'FLM','09','FLM_DTLIB','D',8,0,'Dt.Liberação','Fch.Autoriz.','Release Dt','Dt. da Liberação','Fch. de autorizacion','Release Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLM','10','FLM_TIPO','C',1,0,'Tipo','Tipo','Type','Tipo da liberação','Tipo de la liberacion','Release Type','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(132) + Chr(128),'','','','','V','R','','','1=Original;2=Substituto','1=Original;2=Sustituto','1=Original;2=Replacement','','','','','','S',''} )
aAdd( aSX3, {'FLN','01','FLN_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLN','02','FLN_TIPO','C',1,0,'Tipo','Tipo','Type','Tipo da Prestação','Tipo de prestacion','Type of Service','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(133) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLN','03','FLN_PRESTA','C',10,0,'Prest.Contas','Prest.Cuenta','Rend.Account','Prestação de Contas','Prestacion de cuentas','Rendering Accounts','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(133) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLN','04','FLN_PARTIC','C',6,0,'Participante','Participante','Participant','Código do Participante','Codigo del participante','Participant Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(133) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLN','05','FLN_SEQ','C',1,0,'Seq.','Sec.','Seq.','Sequencia de Aprovação','Secuencia de aprobacion','Approval Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(184),'','',1,Chr(133) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLN','06','FLN_TPAPR','C',1,0,'Tp. Aprov.','Tp. Aprob.','Approv Type','Tipo da Aprovação','Tipo de aprobacion','Approval Type','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(132) + Chr(128),'','','','','V','R','','','1=Original;2=Substituto','1=Original;2=Sustituto','1=Original;2=Replacement','','','','','','S',''} )
aAdd( aSX3, {'FLN','07','FLN_APROV','C',6,0,'Cód. Aprov.','Cod. Aprob.','Approv. Code','Código do Aprovador','Codigo del aprobador','Approver Code','@!','ExistCpo("RD0")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(133) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLN','08','FLN_NOMEAP','C',40,0,'Aprovador','Aprobador','Approver','Nome do Aprovador','Nombre del aprobador','Approver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLN->FLN_APROV,1,"")','',1,Chr(132) + Chr(128),'','','','','V','V','','','','','','','','GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLN->FLN_APROV,1,"")','','','S',''} )
aAdd( aSX3, {'FLN','09','FLN_STATUS','C',1,0,'Status','Estatus','Status','Status da aprovação','Estatus aprobacion','Approval Status','@!','Pertence("1234")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,Chr(132) + Chr(128),'','','','','V','R','','','0=Indisponivel;1=Em Avaliação;2=Aprovada;3=Reprovada;4=Cancelada','0=Indisponible;1=En evaluacion;2=Aprobada;3=Reprobada;4=Anulada','0=Unavailable;1=Under analysis;2=Approved;3=Rejected;4=Canceled','','','','','','S',''} )
aAdd( aSX3, {'FLN','10','FLN_DTAPRO','D',8,0,'Avaliado em','Evaluado el','Evaluated in','Data da Avaliação','Fecha de la evaluacion','Evaluation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLO','01','FLO_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLO','02','FLO_CODIGO','C',12,0,'Cód. do Hist','Cod.Histor.','Hist Code','Código do Histórico','Codigo del historial','History code','@!','NaoVazio() .And. ExistChav("FLO")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetSXENum("FLO","FLO_CODIGO")','',1,Chr(133) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLO','03','FLO_LICENC','C',20,0,'Licenciado','Licenciado','Licensee','Licenciado Reserve','Licenciado Reserve','Licensee Reserve','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLO','04','FLO_IDPED','C',8,0,'ID Pedido','ID Pedido','Order ID','ID do Pedido no Reserve','ID Pedido en el Reserve','Order ID on Reservation','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLO','05','FLO_HISTOR','C',200,0,'Histórico','Historial','History','Histórico para o pedido','Historial para el pedido','Order history','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLP','01','FLP_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLP','02','FLP_CCUSTO','C',9,0,'C. Custo','C. Costo','Cost Center','Cod. C. Custo','Cod. C. Costo','Cost Center Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTT',1,Chr(133) + Chr(128),'','','','N','V','R','','','','','','','','','004','','S',''} )
aAdd( aSX3, {'FLP','03','FLP_CODAPR','C',6,0,'Cod. Aprov.','Cod. Aprob.','Approv Code','Cod. Aprovador','Cod. Aprobador','Approver Code','@!','CTBA31Valid()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLP','04','FLP_NOMAPR','C',30,0,'Nome','Nombre','Name','Nome Aprov.','Nombre aprob.','Aprover Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETADVFVAL("RD0","RD0_NOME",XFILIAL("RD0")+FLP->FLP_CODAPR,1,"")','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','01','FLQ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(152),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLQ','02','FLQ_CONFER','C',10,0,'Conferencia','Verificacion','Conference','Codigo da Conferencia','Codigo de la verificacion','Conference Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("FLQ", "FLQ_CONFER")','',1,Chr(213) + Chr(192),'','','','S','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','03','FLQ_FORNEC','C',6,0,'Fornecedor','Proveedor','Supplier','Codigo Fornecedor','Codigo proveedor','Supplier Code','@!','ExistCpo("SA2")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FOR',1,Chr(215) + Chr(192),'','S','','S','A','R','','','','','','','','','001','','S',''} )
aAdd( aSX3, {'FLQ','04','FLQ_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Fornecedor','Tienda del proveedor','Supplier Store','@!','ExistCpo("SA2",M->FLQ_FORNEC+M->FLQ_LOJA)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(215) + Chr(128),'','S','','S','','','','','','','','','','','002','','S',''} )
aAdd( aSX3, {'FLQ','05','FLQ_NOMEFO','C',40,0,'Nome Fornec.','Nombre prov.','Supplier Nam','Nome do Fornecedor','Nombre del proveedor','Supplier Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'If(!INCLUI,Posicione("SA2",1,xFilial("SA2")+FLQ->FLQ_FORNEC+FLQ->FLQ_LOJA,"A2_NOME")," ")','Posicione("SA2",1,xFilial("SA2")+FLQ->FLQ_FORNEC,"A2_NOME")',1,Chr(214) + Chr(128),'','','','S','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','06','FLQ_TOTAL','N',14,2,'Valor Total','Valor total','Total Value','Valor Total Conferência','Valor total verificacion','Conference Total Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(246) + Chr(192),'','','','S','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','07','FLQ_HISTOR','C',80,0,'Historico','Historial','History','Historico da Conferencia','Historial verificacion','Check History','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(255) + Chr(192),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','08','FLQ_DATA','D',8,0,'Data Confer.','Fch.Verif.','Conf Date','Data da Conferencia','Fecha de verificacion','Conference Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,Chr(215) + Chr(192),'','','','S','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','09','FLQ_PREFIX','C',3,0,'Prefixo','Prefijo','Prefix','Prefixo do Titulo','Prefijo del titulo','Title Prefix','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(214) + Chr(65),'','','','N','A','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','10','FLQ_NUMTIT','C',9,0,'No. Titulo','No.Titulo','Title No.','Numero do Titulo','Numero del titulo','Title Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(214) + Chr(192),'','','','','A','','','','','','','','','','018','','S',''} )
aAdd( aSX3, {'FLQ','11','FLQ_PARC','C',1,0,'Parcela','Cuota','Installment','Parcela do Titulo','Cuota del titulo','Title Installment','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(214) + Chr(192),'','','','','V','','','','','','','','','','011','','S',''} )
aAdd( aSX3, {'FLQ','12','FLQ_STATUS','C',1,0,'Status','Estatus','Status','Status do Conferencia','Estatus de verificacion','Conference Status','',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'1'",'',1,Chr(214) + Chr(192),'','','','','V','','','','1=Confirmada;2=Estornada','1=Confirmada;2=Revertida','1=Confirmed;2=Reversed','','','','','','S',''} )
aAdd( aSX3, {'FLQ','13','FLQ_VENCTO','D',8,0,'Vencimento','Vencimiento','Due Date','Vencimento Previsto','Vencimiento previsto','Foreseen Due Date','','M->FLQ_VENCTO>dDatabase',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','14','FLQ_PEDIDO','C',6,0,'Ped. Compra','Ped. Compra','Purch. Order','Pedido de Compra','Pedido de Compra','Purchase Order','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'F686GetSC7()','',1,Chr(134) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','15','FLQ_TPPGTO','C',1,0,'Tipo Pagto.','Tipo Pago','Paym. Type','Tipo de Pagamento','Tipo de Pago','Payment Type','@!','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','A','R','','','1=Contas a pagar;2=Pedido de compra;3=Documento de entrada','1=Cuentas por pagar;2=Pedido de compra;3=Documento de entrada','1=Accounts Payable;2=Purchase Order;3=Inbound Document','','','','','','S',''} )
aAdd( aSX3, {'FLQ','16','FLQ_NATUR','C',10,0,'Natureza','Modalidad','Class','Natureza financeira','Modalidad financiera','Financial Class','@!','FinVldNat( .F., M->FLQ_NATUR, 1 )',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SED',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','17','FLQ_TIPO','C',3,0,'Tipo','Tipo','Type','Tipo do titulo','Tipo de titulo','Title Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','05',1,Chr(134) + Chr(192),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','18','FLQ_COND','C',3,0,'Cond. Pagto.','Cond. Pago','Paym. Term','Código condição de pagto.','Codigo Condic. de pago','Payment Term Code','','ExistCpo("SE4")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SE4',1,Chr(134) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','19','FLQ_ORIGEM','C',8,0,'Origem','Origen','Source','Rotina de Origem','Rutina de Origen','Source Routine','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','20','FLQ_DNATUR','C',30,0,'Desc Natur','Desc Modal','Desc Class','Descricao da Natureza','Descripcion del Modalidad','Class Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLQ','21','FLQ_DCPAG','C',15,0,'Desc.Cond.Pg','Mod.Cond.Pg','Pay Class Cd.','Descricao da Cond.Pagto','Descripcion Condicione de Pago','Payment Term Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("SED",1,XFILIAL("SED")+FLQ->FLQ_NATUR,"ED_DESCRIC")," ")','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','01','FLR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(132) + Chr(128),'IF(!INCLUI,POSICIONE("SE4",1,XFILIAL("SE4")+FLQ->FLQ_COND,"E4_DESCRI")," ")','','','','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLR','02','FLR_CONFER','C',10,0,'Conferencia','Verificac.','Check','Codigo da Conferencia','Codigo de verificacion','Check Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','03','FLR_VIAGEM','C',10,0,'Cod. Viagem','Cod. Viaje','Trip Code','Codigo da Viagem','Codigo del viaje','Trip Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','04','FLR_ITEMVI','C',2,0,'Item Viagem','Item viaje','Trip Item','Código Item Viagem','Codigo item viaje','Trip Item Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(135) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','05','FLR_PARTIC','C',6,0,'Participante','Participante','Participant','Código Participante','Codigo participante','Participant Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','06','FLR_VALOR','N',14,2,'Valor','Valor','Value','Valor Informado','Valor informado','Entered Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLR','07','FLR_DESCRI','C',80,0,'Descricao','Descripcion','Description','Descrição da Despesa','Descripcion del gasto','Expense Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','01','FLS_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLS','02','FLS_CODIGO','C',6,0,'Codigo Desp.','Codigo gasto','Expense Code','Codigo da Despesa','Codigo del gasto','Expense Code','999999','ExitChav("FLG")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','03','FLS_DTINI','D',8,0,'Data Inicio','Fch.Inicio','Start Date','Data inicio Vigencia','Fecha inicio vigencia','Validity Start Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','04','FLS_DTFIM','D',8,0,'Data Final','Fch.Final','End Date','Data Final da Vigencia','Fecha final vigencia','Validity End Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','05','FLS_VALUNI','N',14,2,'Val. Unit.','Val. Unit.','Unit Value','Valor Unitário','Valor unitario','Unit Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','06','FLS_LIMITS','N',14,2,'Lim.Sem Pern','Lim.Sin Pern','Lim w/h Over','Limite sem Pernoite','Limite sin pernoctar','Limit w/h Overnight','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','07','FLS_LIMITP','N',14,2,'Limite Perno','Limite Pern.','Lim Overnigh','Limite com Pernoite','Limite con pernoctar','Limit with Overnight','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','08','FLS_LIMM02','N',14,2,'Lim. Moeda 2','Lim.Moneda 2','Lim Curr 02','Limite Moeda 02','Limite moneda 02','Limit Currency 02','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLS','09','FLS_LIMM03','N',14,2,'Lim. Moeda 3','Lim.Moneda 3','Lim Curre 04','Limite Moeda 03','Limite moneda 03','Limit Currency 03','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','01','FLT_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLT','02','FLT_CODIGO','C',6,0,'Codigo Desp.','Codigo gasto','Expense Code','Codigo da Despesa','Codigo del gasto','Expense Code','999999','ExitChav("FLK")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','03','FLT_DTINI','D',8,0,'Data Inicio','Fch.Inicio','Start Date','Data Inicio Vigencia','Fecha inicio vigencia','Validity Start Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','04','FLT_DTFIM','D',8,0,'Data Final','Fch.Final','End Date','Data Final da Vigencia','Fecha final vigencia','Validity End Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','05','FLT_LIMITS','N',14,2,'Lim.Sem Pern','Lim.Sin Pern','Lim w/h Over','Limite sem Pernoite','Limite sin pernoctar','LImit w/h Overnight','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','06','FLT_LIMITP','N',14,2,'Limite Perno','Limite Pern.','Lim Overnigh','Limite com Pernoite','Limite con pernoctar','Limit with Overnight','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','07','FLT_LIMM02','N',14,2,'Lim. Moeda 2','Lim. Mon. 2','Lim Curr 02','Limite Despesa Moeda 02','Limite gasto moneda 02','Expense Limit Currency 02','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLT','08','FLT_LIMM03','N',14,2,'Lim. Moeda 3','Lim. Mon. 3','Lim Curr 03','Limite Despesa Moeda 03','Limite gasto moneda 03','Expense Limit Currency 04','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','01','FLU_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del sistema','System Branch','','FNA685VFLU()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLU','02','FLU_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Solicitacao da Viagem','Solicitud del viaje','Trip Request','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','03','FLU_ITEM','C',2,0,'Item','Item','Item','Item da Viagem','Item del viaje','Trip Item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','04','FLU_PARTIC','C',6,0,'Cod.Partic.','Cod.Partic.','Partic Code','Cod. Participante','Cod. Participante','Participant Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','05','FLU_IDRESE','C',9,0,'Id Reserve','Id Reserve','IR Reserver','Id Passageiro Reserve','Id Pasajero Reserve','Passenger Reserve ID','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','06','FLU_NOME','C',40,0,'Participante','Participante','Participant','Nome do Passageiro','Nombre del pasajero','Passenger Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','07','FLU_BILHET','C',20,0,'Bilhete','Billete','Ticket','Bilhete do Passageiro','Billete del pasajero','Passenger Ticket','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','08','FLU_VCONFE','N',14,2,'Valor Confer','Valor verif.','Check Value','Valor Conferido','Valor verificado','Checked Value','@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','V','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLU','09','FLU_VINFOR','N',14,2,'Valor Inform','Valor inform','Enter Value','Valor informado','Valor informado','Entered Value','@E 99,999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','','','','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLV','01','FLV_FILIAL','C',8,0,'Filial','Sucursal','Branch','Filial do Sistema','Suc. del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(128) + Chr(128),'','','','N','A','R','','','','','','','','','033','','S',''} )
aAdd( aSX3, {'FLV','02','FLV_CONFER','C',10,0,'Conf.Serviço','Conf.Servici','Serv. Check','Conferência do serviço','Conferencia del servicio','Service Check','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLV','03','FLV_VIAGEM','C',10,0,'Viagem','Viaje','Trip','Viagem do pedido','Viaje del pedido','Order Trip','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLV','04','FLV_ITEM','C',2,0,'Item','Item','Item','Item do pedido','Item del pedido','Order Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLV','05','FLV_VALOR','N',16,2,'Valor','Valor','Value','Valor conferido','Valor conferido','Value Checked','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','','S',''} )
aAdd( aSX3, {'FLV','06','FLV_STATUS','C',1,0,'Status','Estatus','Status','Status do registro','Estatus del registro','Record Status','',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),"'1'",'',1,Chr(134) + Chr(128),'','','','N','A','R','','','1=Ativo;2=Estornado','1=Ativo;2=Revertido','1=Active;2=Reversed','','','','','','S',''} )
aAdd( aSX3, {'RD0','48','RD0_RESERV','C',1,0,'Reserve','Reserve','Reserve','Situação no Reserve','Situacion en el Reserve','Reserve Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"0"','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','49','RD0_NVLCAR','C',6,0,'Nível Cargo','Nivel Cargo','Position Lev','Nível do Cargo','Nivel del cargo','Position Level','@!',"Vazio() .Or. ExistCpo('FL3')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FL3',1,Chr(132) + Chr(128),'','S','','N','A','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','50','RD0_DSCNVL','C',80,0,'Desc. Nível','Desc. Nivel','Desc. Level','Desc. do nível do cargo','Desc. del Nivel del cargo','Desc. position level','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("FL3",1,XFILIAL("FL3")+RD0->RD0_NVLCAR,"FL3_DESCRI")," ")','',1,Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','51','RD0_LOGINR','C',50,0,'Login Reserv','Login Reserv','Login Reserv','Login do Sistema Reserve','Login del Sistema Reserve','Login on Reserve System','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','52','RD0_IDRESE','C',9,0,'ID Reserve','ID Reserve','ID Reserve','ID no Sistema Reserve','ID en el Sistema Reserve','ID on Reserve System','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','53','RD0_EMPATU','C',2,0,'Emp. Atual','Emp. Actual','Curr. Comp.','Empresa de atuação','Empresa de actuacion','Current Company','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cEmpAnt','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','54','RD0_FILATU','C',2,0,'Filial Atual','Suc. Actual','Curr. Branch','Filial de atuação','Sucursal de actuacion','Working Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cFilAnt','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','033','2','S',''} )
aAdd( aSX3, {'RD0','55','RD0_EMPANT','C',2,0,'Emp Anterior','Emp Anterior','Prev. Comp.','Empresa Anterior','Empresa anterior','Previous Company','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','56','RD0_FILANT','C',2,0,'Fil Anterior','Suc Anterior','Prev. Branch','Filial Anterior','Sucursal anterior','Previosu Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','033','2','S',''} )
aAdd( aSX3, {'RD0','57','RD0_PERMAD','C',1,0,'Perm. Adto.','Perm. Ant.','All. Adv.','Permite Adiantamento','Permite Anticipo','Allows Advance','@!',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'2'",'',1,Chr(132) + Chr(128),'','','','N','A','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','','','','2','S',''} )
aAdd( aSX3, {'RD0','58','RD0_APSUBS','C',6,0,'Substituto','Sustituto','Replacement','Substituto','Sustituto','Replacement','@!',"Vazio() .Or. (Existcpo('RD0') .And. M->RD0_APSUBS <> M->RD0_CODIGO .OR. GetMV('MV_RESAPRT') == '1'))",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','59','RD0_APROPC','C',6,0,'Aprovador','Aprobador','Approver','Aprovador','Aprobador','Approver','@!',"Vazio() .Or. (Existcpo('RD0') .And. (M->RD0_APROPC <> M->RD0_CODIGO .OR. GetMV('MV_RESAPRT') == '1'))",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'RD0','60','RD0_FORNEC','C',6,0,'Fornecedor','Proveedor','Supplier','Código do Fornecedor','Codigo del proveedor','Supplier Code','@!',"Vazio() .Or. (ExistCpo('SA2',M->RD0_FORNEC,,,,.F.))",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','FOR',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','001','2','S',''} )
aAdd( aSX3, {'RD0','61','RD0_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Fornecedor','Tienda del proveedor','Supplier Store','@!',"Vazio() .Or. (ExistCpo('SA2',M->RD0_FORNECE+M->RD0_LOJA))",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','002','2','S',''} )
aAdd( aSX3, {'RD0','62','RD0_USRPRE','C',6,0,'Sub.Prst.Cta','Sub.Prst.Cta','Sub.Prst.Cta','Subst. Prest. Cta.','Subst. Prest. Cta.','Subst. Prest. Cta.','@!',"Vazio() .Or. (Existcpo('RD0') .And. M->RD0_USRPRE <> M->RD0_CODIGO)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RD0',1,Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','2','S',''} )
aAdd( aSX3, {'SA1','N2','A1_RESERVE','C',1,0,'Reserve','Reserve','Reserve','Situação no Reserve','Situacion en Reserve','Reserve Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,Chr(128) + Chr(128),'','','','N','V','R','','','1=Pendente inclusão;2=Pendente alteração;3=Pendente exclusão;4=Sincronizado','1=Pendiente inclusion;2=Pendiente modificacion;3=Pendiente borrado;4=Sincronizado','1=Pending inclusion;2=Pending change;3=Pending Deletion;4=Synchonized','','','','','','S',''} )
aAdd( aSX3, {'SA1','N3','A1_RESFAT','C',1,0,'Fat. Viagem','Fact. Viaje','Travel Ivc','Forma Faturamento Viagem','Forma facturacion viaje','Travel Invoicing Way','9',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,Chr(132) + Chr(128),'','','','N','A','R','','','1=Nota Normal;2=Nota Debito','1=Fact.Normal;2=Nota debito','1=Regular Note;2=Debt Note','','','','','','S',''} )

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

	EndIf

	oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"                                                                                                                                                                                                                                                                                               
Next nI


// Atualizado em 22-02-2017
aAdd( aAlterSX3, { "FL6_STATUS" } )

//
// Atualizar informa‡?es do SX3
//

For nI := 1 To Len( aAlterSX3 )

	SX3->( dbSetOrder( 2 ) )
	
	If SX3->( MsSeek( PadR( aAlterSX3[nI,1], nTamSeek ) ) )
		
		cSeqAtu	:= SX3->X3_ORDEM

		Reclock("SX3",.F.)
		nPosAlt	:= aScan( aSx3, { |x| x[nPosCpo] == aAltersX3[nI,1] } )

		For nJ := 1 To Len( aSX3[nPosAlt] )

			If nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nPosAlt][nJ] ) )
			EndIf
			
		Next nJ

		dbCommit()
		MsUnLock()

	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices
@author TOTVS
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += STR0055 + " SIX" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

aAdd( aSIX, {'FL0','1','FL0_FILIAL+FL0_CODIGO','Cód. do log','Cod de log','Log Code','S','','','S'} )
aAdd( aSIX, {'FL0','2','FL0_FILIAL+DTOS(FL0_DATA)+FL0_HORA+FL0_ENTIDA','Data do log + Hora do log + Entidade','Fecha de log + Hora de log + Ente','Log Date + Log Hour + Entity','S','','','S'} )
aAdd( aSIX, {'FL0','3','FL0_FILIAL+FL0_ENTIDA+DTOS(FL0_DATA)+FL0_HORA','Entidade + Data do log + Hora do log','Ente + Fecha de log + Hora de log','Entity + Log Date + Log Hour','S','','','S'} )
aAdd( aSIX, {'FL1','1','FL1_FILIAL+FL1_LICENC+FL1_IDPED','Licenciado + ID pedido','Licenciado + ID Pedido','Licensee + Order ID','S','','','S'} )
aAdd( aSIX, {'FL2','1','FL2_FILIAL+FL2_BKOEMP+FL2_LICENC','BKO Empresa + Licenciado','BKO Empresa + Licenciado','BKO Company + Licensee','S','','','S'} )
aAdd( aSIX, {'FL2','2','FL2_FILIAL+FL2_BKOAGE','BKO Agência','BKO Agencia','BKO Branch','S','','','S'} )
aAdd( aSIX, {'FL3','1','FL3_FILIAL+FL3_NIVEL','Nivel Cargo','Nivel cargo','Position Lev','S','','','S'} )
aAdd( aSIX, {'FL3','2','FL3_FILIAL+FL3_DESCRI','Descrição','Descripcion','Description','S','','','S'} )
aAdd( aSIX, {'FL4','1','FL4_FILIAL+FL4_ALIAS+FL4_CAMPO','Tabela + Campo Obrig.','Tabla + Campo oblig.','Table + Required Fld','S','','','S'} )
aAdd( aSIX, {'FL5','1','FL5_FILIAL+FL5_VIAGEM','Viagem','Viaje','Trip','S','','','S'} )
aAdd( aSIX, {'FL6','1','FL6_FILIAL+FL6_VIAGEM+FL6_ITEM','Viagem + Item Viagem','Viaje + Item viaje','Trip + Trip Item','S','','','S'} )
aAdd( aSIX, {'FL6','2','FL6_FILIAL+FL6_VIAGEM+FL6_PARTSO','Viagem + Partic.Solic','Viaje + Partic.Solic','Trip + Req Partic','S','','','S'} )
aAdd( aSIX, {'FL6','3','FL6_FILIAL+FL6_IDRESE','Id Reserve','Id Reserve','Id Reserve','S','','','S'} )
aAdd( aSIX, {'FL7','1','FL7_FILIAL+FL7_VIAGEM+FL7_ITEM+FL7_SUBITM','Viagem + Item Viagem + Subitem','Viaje + Item viaje + Subitem','Trip + Trip Item + Subitem','S','','','S'} )
aAdd( aSIX, {'FL8','1','FL8_FILIAL+FL8_VIAGEM+FL8_ITEM+FL8_SUBITM','Viagem + Item + Subitem','Viaje + Item + Subitem','Trip + Item + Subitem','S','','','S'} )
aAdd( aSIX, {'FL9','1','FL9_FILIAL+FL9_VIAGEM+FL9_ITEM+FL9_SUBITM','Viagem + Item Viagem + Subitem','Viaje + Item viaje + Subitem','Trip + Trip Item + Subitem','S','','','S'} )
aAdd( aSIX, {'FLA','1','FLA_FILIAL+FLA_VIAGEM+FLA_ITEM+FLA_SUBITM','Viagem + Item + Subitem','Viaje + Item + Subitem','Trip + Item + Subitem','S','','','S'} )
aAdd( aSIX, {'FLB','1','FLB_FILIAL+FLB_VIAGEM+FLB_ITEM+FLB_SUBITM','Viagem + Item + Subitem','Viaje + Item + Subitem','Trip + Item + Subitem','S','','','S'} )
aAdd( aSIX, {'FLC','1','FLC_FILIAL+FLC_VIAGEM+FLC_PARTIC','Viagem + Cod.Partic.','Viaje + Cod.Partic.','Trip + Part. Code','S','','','S'} )
aAdd( aSIX, {'FLD','1','FLD_FILIAL+FLD_VIAGEM+FLD_PARTIC+FLD_ADIANT','Cod. Viagem + Cód. Partic. + Adiantamento','Cod. Viaje + Cod. Partic. + Anticipo','Trip Code + Parti Code + Advance','S','','','S'} )
aAdd( aSIX, {'FLD','2','FLD_FILIAL+FLD_PARTIC+FLD_VIAGEM+FLD_ADIANT','Cód. Partic. + Cod. Viagem + Adiantamento','Cod. Partic. + Cod. Viaje + Anticipo','Parti Code + Trip Code + Advance','S','','','S'} )
aAdd( aSIX, {'FLD','3','FLD_FILIAL+FLD_STATUS+FLD_VIAGEM+FLD_PARTIC+FLD_ADIANT','Status + Cod. Viagem + Cód. Partic. + Adiantamento','Estatus + Cod. Viaje + Cod. Partic. + Anticipo','Status + Trip Code + Parti Code + Advance','S','','','S'} )
aAdd( aSIX, {'FLD','4','FLD_FILIAL+DTOS(FLD_DTPREV)+FLD_PARTIC+FLD_VIAGEM+FLD_ADIANT','Dt. Prev. Pg + Cód. Partic. + Cod. Viagem + Adiantamento','Fc. Prev. Pg + Cod. Partic. + Cod. Viaje + Anticipo','Forec.Pay.Dt + Parti Code + Trip Code + Advance','S','','','S'} )
aAdd( aSIX, {'FLD','5','FLD_FILIAL+FLD_VIAGEM+FLD_ITEM','Cod. Viagem + Item','Cod. Viaje + Item','Trip Code + Item','S','','','S'} )
aAdd( aSIX, {'FLD','6','FLD_FILIAL+FLD_PREFIX+FLD_TITULO+FLD_PARCEL+FLD_TIPO+FLD_FORNEC+FLD_LOJA','Prefixo + Num. Título + Parcela + Tipo + Fornecedor + Loja','Prefijo + No. Titulo + Cuota + Tipo + Proveedor + Tienda','Prefix + Title Num + Installment + Type + Supplier + Store','S','','','S'} )
aAdd( aSIX, {'FLE','1','FLE_FILIAL+FLE_TIPO+FLE_PRESTA+FLE_PARTIC+FLE_ITEM','Tipo + Pres. Contas + Cod. Partic. + Item','Tipo + Pres.Cuentas + Cod. Partic. + Item','Type + Rend Account + Partic Code + Item','S','','','S'} )
aAdd( aSIX, {'FLF','1','FLF_FILIAL+FLF_TIPO+FLF_PRESTA+FLF_PARTIC','Tipo + Pres. Contas + Cod. Partic.','Tipo + Pres.Cuentas + Cod. Partic.','Type + Rend Account + Partic Code','S','','','S'} )
aAdd( aSIX, {'FLF','2','FLF_FILIAL+FLF_VIAGEM+FLF_PARTIC','Cod. Viagem + Cod. Partic.','Cod. Viaje + Cod. Partic.','Trip Code + Partic Code','S','','','S'} )
aAdd( aSIX, {'FLF','3','FLF_FILIAL+FLF_RECPAG+FLF_PREFIX+FLF_TITULO+FLF_PARCEL+FLF_TIPTIT+FLF_CLIFOR+FLF_FLOJA','Receb/Pagam + Prefixo + Num. Titulo + Parcela + Tipo Titulo + Cli/For','Cobro/Pago + Prefijo + Num. Titulo + Cuota + Tipo Titulo + Cli/Pro + T','Receiv/Paym + Prefix + Num Type + Installment + Title Type + Cli/Supp','S','','','S'} )
aAdd( aSIX, {'FLG','1','FLG_FILIAL+FLG_CODIGO','Codigo Desp','Codigo Gasto','Expense Code','S','','','S'} )
aAdd( aSIX, {'FLH','1','FLH_FILIAL+FLH_VIAGEM+FLH_ITEM+FLH_CC','Viagem + Item + Centro Custo','Viaje + Item + Centro costo','Trip + Item + Cost Center','S','','','S'} )
aAdd( aSIX, {'FLI','1','FLI_FILIAL+FLI_GRUPO','Grupo','Grupo','Group','S','','','S'} )
aAdd( aSIX, {'FLI','2','FLI_FILIAL+FLI_RESPON','Responsavel','Responsable','Responsible','S','','','S'} )
aAdd( aSIX, {'FLJ','1','FLJ_FILIAL+FLJ_VIAGEM+FLJ_ITEM+FLJ_SUBITM','Viagem + Pedido + Sequencia','Viaje + Pedido + Secuencia','Trip + Order + Sequence','S','','','S'} )
aAdd( aSIX, {'FLK','1','FLK_FILIAL+FLK_GRUPO','Grupo','Grupo','Group','S','','','S'} )
aAdd( aSIX, {'FLL','1','FLL_FILIAL+FLL_GRUPO+FLL_PARTIC','Grupo + Participante','Grupo + Participante','Group + Participant','S','','','S'} )
aAdd( aSIX, {'FLL','2','FLL_FILIAL+FLL_PARTIC','Participante','Participante','Participant','S','','','S'} )
aAdd( aSIX, {'FLM','1','FLM_FILIAL+FLM_VIAGEM+FLM_PARTIC+FLM_ADIANT+FLM_SEQ+FLM_TIPO','Cod. Viagem + Participante + Adiantamento + Seq. + Tipo','Cod. Viaje + Participante + Anticipo + Sec. + Tipo','Trip Code + Participant + Advance + Seq + Type','S','','','S'} )
aAdd( aSIX, {'FLM','2','FLM_FILIAL+FLM_APROV+FLM_VIAGEM+FLM_PARTIC+FLM_ADIANT','Cód. Aprov. + Cod. Viagem + Participante + Adiantamento','Cod. Aprob. + Cod. Viaje + Participante + Anticipo','Approv.Code + Trip Code + Participant + Advance','S','','','S'} )
aAdd( aSIX, {'FLN','1','FLN_FILIAL+FLN_TIPO+FLN_PRESTA+FLN_PARTIC+FLN_SEQ+FLN_TPAPR','Tipo + Prest.Contas + Participante + Seq. + Tp. Aprov.','Tipo + Prest.Cuenta + Participante + Sec. + Tp. Aprob.','Type + Rend.Account + Participant + Seq. + Approv Type','S','','','S'} )
aAdd( aSIX, {'FLO','1','FLO_FILIAL+FLO_LICENC+FLO_IDPED','Licenciado + ID Pedido','Licenciado + ID Pedido','Licensee + Order ID','S','','','S'} )
aAdd( aSIX, {'FLP','1','FLP_FILIAL+FLP_CCUSTO+FLP_CODAPR','C. Custo + Cod. Aprov.','C. Costo + Cod. Aprob.','Cost Center + Approv Code','S','','','S'} )
aAdd( aSIX, {'FLQ','1','FLQ_FILIAL+FLQ_CONFER','Conferencia','Verificacion','Conference','S','','','S'} )
aAdd( aSIX, {'FLR','1','FLR_FILIAL+FLR_CONFER+FLR_VIAGEM+FLR_ITEMVI+FLR_PARTIC','Conferencia + Cod. Viagem + Item Viagem + Participante','Verificac. + Cod. Viaje + Item viaje + Participante','Check + Trip Code + Trip Item + Participant','S','','','S'} )
aAdd( aSIX, {'FLS','1','FLS_FILIAL+FLS_CODIGO+DTOS(FLS_DTINI)','Codigo Desp. + Data Inicio','Codigo gasto + Fch.Inicio','Expense Code + Start Date','S','','','S'} )
aAdd( aSIX, {'FLT','1','FLT_FILIAL+FLT_CODIGO+DTOS(FLT_DTINI)','Codigo Desp. + Data Inicio','Codigo gasto + Fch.Inicio','Expense Code + Start Date','S','','','S'} )
aAdd( aSIX, {'FLU','1','FLU_FILIAL+FLU_VIAGEM+FLU_ITEM+FLU_PARTIC','Viagem + Item + Cod.Partic.','Viaje + Item + Cod.Partic.','Trip + Item + Partic Code','S','','','S'} )
aAdd( aSIX, {'FLU','2','FLU_FILIAL+FLU_VIAGEM+FLU_PARTIC','Viagem + Cod.Partic.','Viaje + Cod.Partic.','Trip + Partic Code','S','','','S'} )
aAdd( aSIX, {'FLV','1','FLV_FILIAL+FLV_CONFER+FLV_VIAGEM+FLV_ITEM','Conf.Serviço + Viagem + Item','Conf.Servici + Viaje + Item','Serv. Check + Trip + Item','S','','','S'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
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

	oProcess:IncRegua2( STR0053 ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0052 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0050 + " SX6" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_RESAPRT','C','Define se participante pode ser aprovador','Define se participante pode ser aprovador','Define se participante pode ser aprovador ','1=Sim,2=Nao','1=Sim,2=Nao','1=Sim,2=Nao','','','','','1','1','S','S'} )	 
aAdd( aSX6, {'  ','MV_RESADDI','N','Define o valor diário para composição','Define el valor diario para composicion','Define daily value for composition','do adiantamento de viagem','de anticipo de viaje','of allowance for traveling','','','','','50','50','S','S'} )
aAdd( aSX6, {'  ','MV_RESADDU','N','Define a quantidade de dias úteis antes do inicio','Define la cant de dias habiles antes del inicio','Define number of business days before start','da viagem para geração da data de previsão de','de viaje para generacion de fecha de prevision de','of travel to generate forecast date of','pagamento do adiantamento','pago de anticipo','allowance payment','','3','3','S','S'} )
aAdd( aSX6, {'  ','MV_RESADFX','N','Define o valor fixo para composição','Define el valor fijo para composicion','Define fixed value for composition','do adiantamento de viagem','de anticipo de viaje','of allowance for traveling','','','','','40','40','S','S'} )
aAdd( aSX6, {'  ','MV_RESADSP','N','Define o valor de adiantamento sem pernoite','Define el valor de anticipo sin pernoctar','Define prepayment value without overnight stay','','','','','','','','50','50','S','S'} )
aAdd( aSX6, {'  ','MV_RESAMB','C','URL do ambiente Reserve em utilização.','URL del entorno Reserve en utilizacion.','URL of Reserve environment in use.','','','','','','','http://totvs.reserve.com.br','http://totvs.reserve.com.br','http://totvs.reserve.com.br','S','S'} )
aAdd( aSX6, {'  ','MV_RESAPRO','C','Aprovador padrão para os participantes que não','Aprobador estandar para los participantes que no','Std approver for participants who','possuem um Aprovador associado.','tienen un aprobador asociado.','have an Approver linked.','','','','','000013','000013','S','S'} )
aAdd( aSX6, {'  ','MV_RESAVIS','C','Indica se os e-mails de aviso do processo de','Indica si los emails de aviso del proceso de','Indicate if emails process warning of','viagens serão enviados: 1 = Sim ou 2 = Não','viajes se enviaran: 1 = Si o 2 = No','travels will be sent: 1 = Yes or 2 = No','','','','','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_RESCAD','C','Define as exportações habilitadas do Protheus para','Define las exportaciones activadas del Protheus pa','Identify exportations enabled of Protheus to','o Reserve (0=Não/1=Sim). Ex. 010 (0=C.Custo/','ra el Reserve (0=No/1=Si). Ex. 010 (0=C.Costo/','Reserve (0=No/1=Yes). E.g. 010 (0-C.Center/','1=Clientes/0=Participantes).','1=Clientes/0=Participantes).','1=Customers/0=Participants).','','111','111','S','S'} )
aAdd( aSX6, {'  ','MV_RESCAGE','C','Identifica o código do fornecedor que corresponde','Identifica el codigo del proveedor que corresponde','Identify supplier code which corresponds','a agencia de viagem e será usado como padrão','a la agencia de viaje y se usara como estandar','travel agency and will be used as a standard','na conferencia de das faturas','en la verificacion de las facturas','in invoice checking','','F2','F2','S','S'} )
aAdd( aSX6, {'  ','MV_RESCLIP','C','Define Cliente|Loja padrão para geração de título','Define Cliente|Tda estandar para gener. de titulo','Define standard Customer|Shop to generate document','título a receber referente a prestação de contas','titulo a cobrar referente a la prestacion de ctas','receivable document referring to expense control','de viagem.','de viaje.','of travel.','','CLI009|01','CLI009|01','S','S'} )
aAdd( aSX6, {'  ','MV_RESCPGT','C','Código da condição de pagamento usada para criar o','Codigo de la condicion de pago usada para crear el','Code of payment method used to create','pedido de faturamento da viagem .','pedido de facturacion del viaje.','travel invoicing order','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESCTT','C','Centro de Custo incluso no Reserve para identifi','Centro de Costo incluso en Reserve para identifi','Cost Center added to Reserve to identify apportion','car rateio com o cliente.Estrutura: Código;Descri','car prorrateo con el cliente Estructura:Cod; Descr','with the customer. Structure: Code;Description;','ção;Indicador de inclusão no Reserve(0=Não,1=Sim).','pcion; Indicador de Inclus. en Reserve(0=No,1=Si)','Inclusion indicator on Reserve (0=No,1=Yes).','','','','S','S'} )
aAdd( aSX6, {'  ','MV_RESDATR','N','Define a quantidade de dias para prestação de cont','Define la cantidad de dias para rendir cuentas','Define number of days for expense control','as após o termino da viagem.','despues del fin del viaje.','after end of travel.','','','','','60','60','S','S'} )
aAdd( aSX6, {'  ','MV_RESDIAS','N','Número de dias para consulta de pedidos no Sistema','Numero de dias para consultar pedidos en el Sistem','Number of days for inquire System Orders','Reserve.','a Reserve.','Reservation.','','','','180','180','180','S','S'} )
aAdd( aSX6, {'  ','MV_RESEXP','C','Forma de exportação dos cadastros para o Sistema','Forma de exportacion de archivos para el Sistema','Export method of registers to the Reser System.','Reserve. 0=Desativado,1=Online,2=Scheduler,','Reserve. 0=Desactivado,1=Online,2=Scheduler,','0=Deactivated,1=Online,2=Scheduler,','3=Online e Scheduler','3=Online y Scheduler','3=Online and Scheduler','','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_RESGRAC','C','Grupo de Acesso padrão, se não preenchido','Grupo de Acceso estandar, si no se rellena,','Std Group of Access, if not fulfilled','vai respeitar as políticas de acesso cadastradas','respetara las políticas de acceso registradas','will wait for entered policies of access','na rotina de Grupos de Acesso','en la rutina de Grupos de Acceso','in routine of Access Groups','','','','S','S'} )
aAdd( aSX6, {'  ','MV_RESGVIA','C','Grupo de Usuários do Departamento de Viagens','Grupo de Usuarios del Departamento de Viajes','Group of Users of Travel Dept.','Informe os códigos dos usuários (ID do Usuário','Informe los codigos de los usuarios (ID del Usuari',"Enter users' codes (User ID",'Protheus), separados por ;','o Protheus), separados por ;','Protheus), separated by ;','','000012;000009;000010;000000;000003;000004;000002;000001','000012;000009;000010;000000;000003;000004;000002;000001','S','S'} )
aAdd( aSX6, {'  ','MV_RESLAGE','C','Identifica a loja do fornecedor que corresponde a','Identifica la tienda del proveeedor que correspond','Identify shop of supplier which corresponds to','agencia de viagem e será usada como padrão na','e a la agencia de viaje y se usara como estandar e','travel agency and will be used as a standard in','conferencia de das faturas','n la verificacion de las facturas','invoice checking','','01','01','S','S'} )
aAdd( aSX6, {'  ','MV_RESMAIL','C','E-mail(s) do(s) destinatário(s) separados por “;”.','E-mail(s) de destinatario(s) separados por “;”.','E-mails(s) of the target(s) separated by ";".','','','','','','','','nagy@totvs.com.br','nagy@totvs.com.br','S','S'} )
aAdd( aSX6, {'  ','MV_RESNABP','C','Define a natureza dos títulos de abono a','Define la modalidad de los titulos de abono por','Define type of bonus documents to','pagar gerados pela prestação de contas.','pagar generados por la rendicion de cuentas.','pay generated by expense control.','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESNABR','C','Define a natureza dos títulos de abono a receber','Define la Mod. de los titulos de abono por cobrar','Define type of bonus documents to receive','gerados pela prestação de contas.','generados por la rendicion de cuentas.','generated by expense control.','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESNTAD','C','Define a natureza dos títulos de adiantamentos','Define la modalidad de titulos de anticipos','Define type of prepayment documents','gerados pelo sistema.','generados por el sistema.','generated by the system.','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESNTCF','C','Natureza do titulo usado para geração de contas a','Modalidad del titulo usado para generar cuentas po','Type of document used to generate account of','pagar referente a conferencia. Se deixado em','r pagar referente a verificacion. Si se deja en','pay referring to checking. If left in','branco não será gerado o titulo','blanco, no se generara el titulo','blank document will not be generated','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESNTCP','C','Define a Natureza de títulos a pagar relacionados','Define la modalidad de titulos a pagar relacionado','Define Type of related payable documents','à prestação de contas.','a la prestacion de cuentas','to expense control.','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESNTCR','C','Define a Natureza de títulos a receber relacionado','Define modalidad de titulos a cobrar relacionado','Define Type of related receivable documents','à prestação de contas.','a la prestacion de cuentas','to expense control.','','','','','001','001','S','S'} )
aAdd( aSX6, {'  ','MV_RESPABN','C','Define prefixo do título de abono gerado pela','Define prefijo del titulo de abono generado por la','Define prefix of bonus document generated by','prestação de contas.','rendicion de cuentas.','expense control.','','','','','ABN','ABN','S','S'} )
aAdd( aSX6, {'  ','MV_RESPCAT','N','Define a quantidade máxima de dias que a Prestação','Define la cantidad max de dias que la Prestacion','Define maximum number of days that Installment','de Contas pode ficar em aberto após o termino da','de Ctas peude quedar pend. luego de final. de','of Accounts can be opened after the end of','viagem.','viaje.','travel.','','10','10','S','S'} )
aAdd( aSX6, {'  ','MV_RESPERA','C','Define os tipos de viagem que permitem solicitação','Define los tipos de viaje que permiten solicitud','Define types of travel which allow request','de adiantamento.  1– Todas, 2- Nacional ou','de anticipo.  1– Todas, 2- Nacional o','of allowance. 1-All; 2-Domestic or','3 - Internacional','3 - Internacional','3 - International','','1','1','S','S'} )
aAdd( aSX6, {'  ','MV_RESPFCP','C','Define o Prefixo de títulos a pagar relacionados à','Define el Prefijo de titulos a pagar relacionados','Define Prefix of payable documents related to','prestação de contas.','con prestacion de cuentas','expense control.','','','','','VIA','VIA','S','S'} )
aAdd( aSX6, {'  ','MV_RESPFCR','C','Define o Prefixo de títulos a receber relacionados','Define el Prefijo de titulos a cobrar relacionados','Define Prefix of related receivable documents','à prestação de contas.','con prestacion de cuentas','to expense control.','','','','','VIA','VIA','S','S'} )
aAdd( aSX6, {'  ','MV_RESPRCF','C','Prefixo do titulo usado para geração de contas a','Prefijo del titulo usado para generar cuentas por','Prefix of document used for account generation to','pagar referente a conferencia. Se deixado em','pagar referente a verificacion. Si se deja en','pay referring to checking. If left in','branco não será gerado o titulo','blanco, no se generara el titulo','blank document will not be generated','','CNF','CNF','S','S'} )
aAdd( aSX6, {'  ','MV_RESPREF','C','Define o prefixo dos títulos a pagar','Define el prefijo de titulos a pagar','Define prefix of payable documents','dos adiantamentos à participantes.','de los anticipos a los participantes','of allowance to participants.','','','','','AVU','AVU','S','S'} )
aAdd( aSX6, {'  ','MV_RESPRFP','C','Define o prefixo dos títulos a pagar dos','Define el prefijo de los titulos a pagar de los','Define prefix of payable documents of','adiantamentos à participantes, solicitados no','anticipos a participantes solicitados en el','allowances to participants, requested in','Protheus.','Protheus.','Protheus','','VGM','VGM','S','S'} )
aAdd( aSX6, {'  ','MV_RESPROD','C','Código do Produto que será faturado contra o','Codigo del Producto que se facturara contra el','Code of Product which will be invoiced against','cliente com o valor da viagem.','cliente con el valor del viaje.','customer with travel amount.','','','','','35','35','S','S'} )
aAdd( aSX6, {'  ','MV_RESQTPC','N','Define a quantidade máxima de prestações de contas','Define la cant max de prestaciones de cuentas','Define maximum number of expense control','em aberto por participante.','pendientes por participante.','open by perticipant.','','','','','5','5','S','S'} )
aAdd( aSX6, {'  ','MV_RESTES1','C','Código do TES que ser utilizado nos pedido de','Codigo del TES que se utilizara en los pedido de','TES code which is used in order of','de viagem com nota normal','de viaje con factura normal','of travel with regular note','','','','','501','501','S','S'} )
aAdd( aSX6, {'  ','MV_RESTES2','C','Código do TES que ser utilizado nos pedido de','Codigo del TES que se utilizara en los pedido de','TES code which is used in order of','viagem com nota de debito','viaje con nota de debito','travel with debt note','','','','','501','501','S','S'} )
aAdd( aSX6, {'  ','MV_RESTPAD','C','Define o Tipo dos títulos de adiantamentos gerados','Define el tipo de titulos de anticipso generados','Define Type of documents in allowance generated','pelo sistema.','por el sistema.','by the system.','','','','','DP','DP','S','S'} )
aAdd( aSX6, {'  ','MV_RESTPCF','C','Tipo do título usado para a geração de contas a','Tipo de titulo usado para generar cuentas por','Type of document used to account generation to','pagar referente a conferencia. Se deixado em','pagar referente a verificacion. Si se deja en','pay referring to checking. If left in','branco não será gerado o titulo','blanco, no se generara el titulo','blank document will not be generated','','DP','DP','S','S'} )
aAdd( aSX6, {'  ','MV_RESTPPC','C','Define o tipo do titulo a pagar gerado pela','Def. el tipo del titulo por pagar generado por la','Define type of payable document generated by','prestação de contas.','rendicion de cuentas.','expense control.','','','','','DP','DP','S','S'} )
aAdd( aSX6, {'  ','MV_RESTPPR','C','Define o tipo do titulo a receber gerado','Def. el tipo de titulo por cobrar generado','Define type of receivable document generated','pela prestação de contas.','por la rendicion de cuentas.','by expense control.','','','','','DP','DP','S','S'} )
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

	oProcess:IncRegua2( STR0054 ) //"Atualizando Arquivos (SX6)..."

Next nI

cTexto += CRLF + STR0052 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos
@author TOTVS 
@since  03/06/2014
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

cTexto  += STR0050 + " SX7" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, {'FLE_DESPES','001','GETADVFVAL("FLG","FLG_DESCRI",XFILIAL("FLG")+M->FLE_DESPES,1,"")','FLE_DESCRI','P','','',0,'','S',''} )
aAdd( aSX7, {'FLE_DESPES','002','GETADVFVAL("FLG","FLG_GRUPO",XFILIAL("FLG")+M->FLE_DESPES,1,"")','FLE_GRUPO','P','','',0,'','S',''} )
aAdd( aSX7, {'FLF_CLIENT','001','GETADVFVAL("SA1","A1_NOME",XFILIAL("SA1")+M->FLF_CLIENT+M->FLF_LOJA,1,"")','FLF_RAZAO','P','','',0,'','S',''} )
aAdd( aSX7, {'FLF_LOJA','001','GETADVFVAL("SA1","A1_NOME",XFILIAL("SA1")+M->FLF_CLIENT+M->FLF_LOJA,1,"")','FLF_RAZAO','P','','',0,'','S',''} )
aAdd( aSX7, {'FLF_PARTIC','001','F677NomePa()','FLF_NOMEPA','P','','',0,'','S',''} )
aAdd( aSX7, {'FLI_RESPON','001','M->FLI_NOME:=RD0->RD0_NOME','FLI_NOME','P','S','RD0',1,'XFilial("RD0")+M->FLI_RESPON','S',''} )
aAdd( aSX7, {'FLL_PARTIC','001','M->FLL_NOME:=RD0->RD0_NOME','FLL_NOME','P','S','RD0',1,'XFilial("RD0")+M->FLL_PARTIC','S',''} )
aAdd( aSX7, {'FLP_CODAPR','001','M->FLP_NOMAPR:=RD0->RD0_NOME','FLP_NOMAPR','P','S','RD0',1,'XFilial("RDd0")+M->FLP_CODAPR','S',''} )
aAdd( aSX7, {'FLQ_FORNEC','001','SA2->A2_NOME','FLQ_NOMEFO','P','S','SA2',1,'xFilial("SA2")+M->FLQ_FORNECE+M->FLQ_LOJA','S',''} )
aAdd( aSX7, {'FLQ_LOJA','001','SA2->A2_NOME','FLQ_NOMEFO','P','S','SA2',1,'xFilial("SA2")+M->FLQ_FORNECE+M->FLQ_LOJA','S',''} )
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
	oProcess:IncRegua2( STR0055 ) //"Atualizando Arquivos (SX7)..."

Next nI

If SX7->(dbSeek("FLF_PARTIC"+"001"))
	Reclock("SX7",.F.)
	SX7->X7_REGRA := "F677NomePa()"
	SX7->(MsUnlock())
EndIf

RestArea( aAreaSX3 )

cTexto += CRLF + STR0052 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local lAlterou  := .F.

cTexto  += STR0050 + " SXA" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" , "XA_AGRUP"  , "XA_TIPO"     }

aAdd( aSXA, {'FLD','0','Adiantamento','Anticipo','Advance','S','',''} )
aAdd( aSXA, {'FLD','1','Financeiro','Financiero','Financial','S','',''} )
aAdd( aSXA, {'FLF','1','Prestação','Rendicion','Installment','S','',''} )
aAdd( aSXA, {'FLF','2','Financeiro','Financiero','Financial','S','',''} )
aAdd( aSXA, {'RD0','1','Dados Gerais','Datos generales','General Data','S','',''} )
aAdd( aSXA, {'RD0','2','Viagem','Viaje','Trip','S','',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf

		lAlterou := .F.

		While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]

			If 	SXA->XA_AGRUP == aSXA[nI][7]
				lAlterou := .T.
				RecLock( "SXA", .T. )
				For nJ := 1 To Len( aSXA[nI] )
					If FieldPos( aEstrut[nJ] ) > 0
						FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			EndIf

			SXA->( dbSkip() )

		End

		oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SXA)..."

	EndIf

Next nI

cTexto += CRLF + STR0052 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao
@author TOTVS 
@since  03/06/2014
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

cTexto  += STR0050 + " SXB" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

aAdd( aSXB, {'FL3','1','01','DB','Niveis de Cargo','Niveles de Cargo','Position Levels','FL3'} )
aAdd( aSXB, {'FL3','2','01','01','Nível','Nivel','Level',''} )
aAdd( aSXB, {'FL3','2','02','02','Descrição','Descripcion','Description',''} )
aAdd( aSXB, {'FL3','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'FL3','4','01','01','Nível Cargo','Nivel Cargo','Position level','FL3_NIVEL'} )
aAdd( aSXB, {'FL3','4','01','02','Descrição','Descripcion','Description','FL3_DESCRI'} )
aAdd( aSXB, {'FL3','4','02','03','Descrição','Descripcion','Description','FL3_DESCRI'} )
aAdd( aSXB, {'FL3','4','02','04','Nível Cargo','Nivel Cargo','Position level','FL3_NIVEL'} )
aAdd( aSXB, {'FL3','5','01','','','','','FL3->FL3_NIVEL'} )
aAdd( aSXB, {'FL5','1','01','DB','Viagens','Viajes','Trips','FL5'} )
aAdd( aSXB, {'FL5','2','01','01','Viagens','Viajes','Trips',''} )
aAdd( aSXB, {'FL5','4','01','01','Viagem','Viaje','Trip','FL5_VIAGEM'} )
aAdd( aSXB, {'FL5','4','01','02','Origem','Origen','Origin','FL5_DESORI'} )
aAdd( aSXB, {'FL5','4','01','03','Destino','Destino','Destination','FL5_DESDES'} )
aAdd( aSXB, {'FL5','4','01','04','Data Inicio','Fecha Inicio','Start Date','FL5_DTINI'} )
aAdd( aSXB, {'FL5','4','01','05','Data Final','Fecha Final','End Date','FL5_DTFIM'} )
aAdd( aSXB, {'FL5','5','01','','','','','FL5->FL5_VIAGEM'} )
aAdd( aSXB, {'FLF','1','01','DB','Prestação de contas','Rendicion de cuentas','Accounts Setlem.','FLF'} )
aAdd( aSXB, {'FLF','2','01','01','Tipo + Prestação','Tipo + Rendicion','Type + Installment',''} )
aAdd( aSXB, {'FLF','4','01','01','Tipo','Tipo','Type','FLF_TIPO'} )
aAdd( aSXB, {'FLF','4','01','02','Prestação','Rendicion','Installment','FLF_PRESTA'} )
aAdd( aSXB, {'FLF','5','01','','','','','FLF_PRESTA'} )
aAdd( aSXB, {'FLG','1','01','DB','Tipos de Despesa','Tipos de Gasto','Expense Types','FLG'} )
aAdd( aSXB, {'FLG','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'FLG','4','01','01','Codigo','Codigo','Code','FLG_CODIGO'} )
aAdd( aSXB, {'FLG','4','01','02','Descricao','Descripcion','Description','FLG_DESCRI'} )
aAdd( aSXB, {'FLG','5','01','','','','','FLG->FLG_CODIGO'} )
aAdd( aSXB, {'FLK','1','01','DB','Grupos de Despesa','Grupos de gasto','Expense Groups','FLK'} )
aAdd( aSXB, {'FLK','2','01','01','Grupo','Grupo','Group',''} )
aAdd( aSXB, {'FLK','4','01','01','Grupo','Grupo','Group','FLK_GRUPO'} )
aAdd( aSXB, {'FLK','4','01','02','Descricao','Descripcion','Description','FLK_DESCRI'} )
aAdd( aSXB, {'FLK','5','01','','','','','FLK->FLK_GRUPO'} )
aAdd( aSXB, {'RESSX3','1','01','RE','Campos do Sistema','Campos del sistema','System Fields','SX5'} )
aAdd( aSXB, {'RESSX3','2','01','01','','','','FinA673SX3()'} )
aAdd( aSXB, {'RESSX3','5','01','','','','','SX3->X3_CAMPO'} )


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

					cMsg := STR0057 + aSXB[nI][1] + STR0058 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
					STR0059 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0060 + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0061 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0075, STR0076, STR0077, STR0078 }, 3, STR0079 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0085 + CRLF + STR0086 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0080 + CRLF + STR0081 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"	
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0062 ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

cTexto += CRLF + STR0052 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas
@author TOTVS 
@since  03/06/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1( cTexto )
Local aEstrut		:= {}
Local aSX1			:= {}
Local aStruDic		:= SX1->( dbStruct() )
Local cAlias		:= ""
Local nI			:= 0
Local nJ			:= 0
Local nTam1		:= Len( SX1->X1_GRUPO )
Local nTam2		:= Len( SX1->X1_ORDEM )

cTexto  += STR0050 + cAlias + CRLF + CRLF //"Ínicio da Atualização "

aEstrut := {	"X1_GRUPO"		, "X1_ORDEM"	, "X1_PERGUNT"	, "X1_PERSPA"	, "X1_PERENG"	, "X1_VARIAVL"	, "X1_TIPO"	, ;
             	"X1_TAMANHO"	, "X1_DECIMAL"	, "X1_PRESEL"	, "X1_GSC"		, "X1_VALID"	, "X1_VAR01"	, "X1_DEF01"	, ;
             	"X1_DEFSPA1"	, "X1_DEFENG1"	, "X1_CNT01"	, "X1_VAR02"	, "X1_DEF02"	, "X1_DEFSPA2"	, "X1_DEFENG2"	, ;
             	"X1_CNT02"		, "X1_VAR03"	, "X1_DEF03"	, "X1_DEFSPA3"	, "X1_DEFENG3"	, "X1_CNT03"	, "X1_VAR04"	, ;
             	"X1_DEF04"		, "X1_DEFSPA4", "X1_DEFENG4"	, "X1_CNT04"	, "X1_VAR05"	, "X1_DEF05"	, "X1_DEFSPA5"	, ;
             	"X1_DEFENG5"	, "X1_CNT05"	, "X1_F3"		, "X1_PYME"	, "X1_GRPSXG"	, "X1_HELP"	, "X1_PICTURE"	, ;
             	"X1_IDFIL" }

aAdd( aSX1, {'FINA663','01','Da data ?','¿De Fecha ?','From Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA66301.','',''} )
aAdd( aSX1, {'FINA663','02','Até a data ?','¿A Fecha ?','To Date ?','MV_CH2','D',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA66302.','',''} )
aAdd( aSX1, {'FINA663','03','Entidade ?','¿Entidad ?','Entity ?','MV_CH3','C',3,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA66303.','@!',''} )
aAdd( aSX1, {'FINA685','01','Pedido Reserve ?','¿Pedido Reserve ?','Reserve Order ?','MV_CH0','C',10,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'FINA685','02','Tipo ?','¿Tipo ?','Type ?','MV_CH1','C',1,0,1,'C','','','Aereo','Aereo','By Air','','','Hotel','Hotel','Hotel','','','Carro','Auto','Car','','','Rodoviario','Terrestre','By Road','','','Seguro','Seguro','Insurance','','','','','','',''} )
aAdd( aSX1, {'FINA685','03','Empresa ?','¿Empresa ?','Company ?','MV_CH2','C',40,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'FINA685','04','Participante ?','¿Participante ?','Participant ?','MV_CH3','C',6,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','RD0','','','','',''} )
aAdd( aSX1, {'FINA685','05','Data Inicio ?','¿Fecha Inicio ?','Start Date ?','MV_CH4','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'FINA685','06','Data Final ?','¿Fecha Final ?','End Date ?','MV_CH5','D',8,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'FINA686','01','Pagamento ?','¿Pago ?','Payment ?','MV_CH1','N',1,0,2,'C','','mv_par01','Contas a pagar','Cuentas por pag','Accounts Payabl','','','Ped. de compras','Ped. de compras','Purchase Order','','','Doc. Entrada','Doc. Entrada','Inflow Doc','','','','','','','','','','','','','N','','.FINA68601.','9',''} )
aAdd( aSX1, {'FINA686A','01','Data de ?','¿De Fecha ?','Date from ?','MV_CH1','D',8,0,0,'G','','mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA686A01.','',''} )
aAdd( aSX1, {'FINA686A','02','Data até ?','¿A Fecha ?','Date to ?','MV_CH2','D',8,0,0,'G','','mv_par02','','','','ZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','','','','.FINA686A02.','',''} )
aAdd( aSX1, {'FINA686A','03','Viagem de ?','¿De Viaje ?','Trip from ?','MV_CH3','C',10,0,0,'G','','mv_par03','','','','','','','','','','','','','','','','','','','','','','','','','FL5','','','.FINA686A03.','',''} )
aAdd( aSX1, {'FINA686A','04','Viagem até ?','¿A Viaje ?','Trip to ?','MV_CH4','C',10,0,0,'G','','mv_par04','','','','ZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','FL5','','','.FINA686A04.','',''} )
aAdd( aSX1, {'FINA686A','05','Seleciona Tipo ?','¿Selecciona Tipo ?','Select Type ?','MV_CH5','N',1,0,1,'C','','mv_par05','Sim','Si','Yes','','','Não','No','No','','','','','','','','','','','','','','','','','','','','.FINA686A05.','',''} )
aAdd( aSX1, {'FINA686A','06','Ordenar por: ','Ordenar por: ','Ordenar por: ','MV_CH6','C',1,0,1,'C','','mv_par06','Viagem','Viagem','Viagem','','','IDReserve','IDReserve','IDReserve','','','','','','','','','','','','','','','','','','','','.FINA686A06.','',''} )
aAdd( aSX1, {'FINA686B','01','Produto para Aereo ?','¿Producto para aereo ?','Product for Aerial ?','MV_CH1','C',15,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','030','.FINA686B01.','@!',''} )
aAdd( aSX1, {'FINA686B','02','TES para Aereo ?','¿TES para aereo ?','TES for Aerial ?','MV_CH2','C',3,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SF4','','','.FINA686B02.','@!',''} )
aAdd( aSX1, {'FINA686B','03','Produto para Hotel ?','¿Producto para hotel ?','Product for Hotel ?','MV_CH3','C',15,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','030','.FINA686B03.','@!',''} )
aAdd( aSX1, {'FINA686B','04','TES para Hotel ?','¿TES para Hotel ?','TES for Hotel ?','MV_CH4','C',3,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SF4','','','.FINA686B04.','@!',''} )
aAdd( aSX1, {'FINA686B','05','Produto para Locação ?','¿Producto para alquiler ?','Product for Rent ?','MV_CH5','C',15,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','030','.FINA686B05.','@!',''} )
aAdd( aSX1, {'FINA686B','06','TES para  Locação ?','¿TES para alquiler ?','TES for Rent ?','MV_CH6','C',3,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SF4','','','.FINA686B06.','@!',''} )
aAdd( aSX1, {'FINA686B','07','Produto para Seguro ?','¿Producto para seguro ?','Product for Insurance ?','MV_CH7','C',15,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','030','.FINA686B07.','@!',''} )
aAdd( aSX1, {'FINA686B','08','TES para Seguro ?','¿TES para seguro ?','TES for Insurance ?','MV_CH8','C',3,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SF4','','','.FINA686B08.','@!',''} )
aAdd( aSX1, {'FINA686B','09','Produto para Rodoviário ?','¿Producto para terrestre ?','Product for Road ?','MV_CH9','C',15,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','030','.FINA686B09.','@!',''} )
aAdd( aSX1, {'FINA686B','10','TES para Rodoviário ?','¿TES para terrestre ?','TES for Road ?','MV_CHA','C',3,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','','SF4','','','.FINA686B10.','@!',''} )
aAdd( aSX1, {'FINR678','01','Do colaborador ?','¿De colaborador ?','From Employee ?','MV_CH1','C',6,0,0,'G','','MV_VAR01','','','','','','','','','','','','','','','','','','','','','','','','','RD0','S','','.FINR67801.','',''} )
aAdd( aSX1, {'FINR678','02','Até o colaborador ?','¿A colaborador ?','To Employee ?','MV_CH2','C',6,0,0,'G','','MV_VAR02','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','RD0','S','','.FINR67802.','',''} )
aAdd( aSX1, {'FINR678','03','Da prestação ?','¿De cuota ?','From installment ?','MV_CH3','C',10,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67803.','',''} )
aAdd( aSX1, {'FINR678','04','Até a prestação ?','¿A cuota ?','To Employee ?','MV_CH4','C',10,0,0,'G','','MV_PAR04','','','','ZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67804.','',''} )
aAdd( aSX1, {'FINR678','05','Da emissão ?','¿De emision ?','From Issue ?','MV_CH5','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67805.','',''} )
aAdd( aSX1, {'FINR678','06','Até a emissão ?','¿A emision ?','To Issue ?','MV_CH6','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67806.','',''} )
aAdd( aSX1, {'FINR678','07','Do cliente ?','¿De cliente ?','From Customer ?','MV_CH7','C',6,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','CLI','S','001','.FINR67807.','',''} )
aAdd( aSX1, {'FINR678','08','Da loja ?','¿De tienda ?','From shop ?','MV_CH8','C',2,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','CLJ','S','002','.FINR67808.','',''} )
aAdd( aSX1, {'FINR678','09','Até o cliente ?','¿A cliente ?','To Customer ?','MV_CH9','C',6,0,0,'G','','MV_PAR09','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','CLI','S','001','.FINR67809.','',''} )
aAdd( aSX1, {'FINR678','10','Até a loja ?','¿A tienda ?','To Shop ?','MV_CHA','C',2,0,0,'G','','MV_PAR10','','','','ZZ','','','','','','','','','','','','','','','','','','','','','CLJ','S','002','.FINR67810.','',''} )
aAdd( aSX1, {'FINR678','11','Da saída ?','¿De salida ?','From Exit ?','MV_CHB','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67811.','',''} )
aAdd( aSX1, {'FINR678','12','Até a saída ?','¿A salida ?','To exit ?','MV_CHC','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67812.','',''} )
aAdd( aSX1, {'FINR678','13','Da chegada ?','¿De llegada ?','From Arrival ?','MV_CHD','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67813.','',''} )
aAdd( aSX1, {'FINR678','14','Até a chegada ?','¿A llegada ?','To Arrival ?','MV_CHE','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.FINR67814.','',''} )
aAdd( aSX1, {'FINR678','15','Do centro de custo ?','¿De centro de costo ?','From Cost Center ?','MV_CHF','C',9,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','CTT','S','004','.FINR67815.','',''} )
aAdd( aSX1, {'FINR678','16','Até o centro de custo ?','¿A centro de costo ?','To Cost Center ?','MV_CHG','C',9,0,0,'G','','MV_PAR16','','','','ZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','CTT','S','004','.FINR67816.','',''} )
aAdd( aSX1, {'FINR678','17','Tipo de viagem ?','¿Tipo de viaje ?','Travel Type ?','MV_CHH','N',1,0,1,'C','','MV_PAR17','Ambos','Ambos','Both','','','Nacional','Nacional','National','','','Internacional','Internacional','International','','','','','','','','','','','','','S','','.FINR67817.','',''} )
aAdd( aSX1, {'F677REC','01','Recálculo por linha ?','¿Recalculo por linea ?','Recalculation by line ?','MV_CH0','N',1,0,2,'C','','MV_PAR01','Habilitado','Habilitado','Enabled','','','Desabilitado','Deshabilitado','Disabled','','','','','','','','','','','','','','','.F677REC01.','',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( STR0063 ) //"Atualizando Arquivos (SX1)..."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
	Else
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + STR0052 + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento
@author TOTVS 
@since  03/06/2014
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

cTexto  += STR0050 + " SX9" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }


aAdd( aSX9, {'FL3','001','RD0','FL3_NIVEL','RD0_NVLCAR','S','1','N','','S','S'} )
aAdd( aSX9, {'FLG','001','FLE','FLG_CODIGO','FLE_DESPES','S','1','N','','S','S'} )
aAdd( aSX9, {'FLI','001','FLL','FLI_GRUPO','FLL_GRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'FLK','001','FLG','FLK_GRUPO','FLG_GRUPO','S','1','N','','S','S'} )
aAdd( aSX9, {'FLK','002','FLE','FLK_GRUPO','FLE_GRUPO','S','1','N','','S','S'} )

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

		oProcess:IncRegua2( STR0064 ) //"Atualizando Arquivos (SX9)..."

	EndIf

Next nI

cTexto += CRLF + STR0052 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author TOTVS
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

oDlg:cToolTip := STR0065 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0066 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0015 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0067   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0068  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0068 Of oDlg //"Inverter Seleção"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0015 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0069  Of oDlg //"Máscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0087    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0070    Of oDlg //"Marcar usando máscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0088 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0071 Of oDlg //"Desmarcar usando máscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0072  Enable Of oDlg //"Confirma a Seleção"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0073 Enable Of oDlg //"Abandona a Seleção"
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

@author TOTVS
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

@author TOTVS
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

@author TOTVS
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

@author TOTVS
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

@author TOTVS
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

@author TOTVS
@since  03/06/2014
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
	MsgStop( STR0082 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0083, STR0084 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
