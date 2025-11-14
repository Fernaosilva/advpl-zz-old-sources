#INCLUDE "PROTHEUS.CH" 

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
/*/{Protheus.doc} WMSNEWUPD
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function WMSNEWUPD( cEmpAmb, cFilAmb )
Local aSay      := {}
Local aButton   := {}
Local aMarcadas := {}
Local cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
Local cDesc6    := ""
Local cDesc7    := ""
Local lOk       := .F.
Local lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "WMSNEWUPD" )
				Else
					MsgStop( "Atualização não Realizada.", "WMSNEWUPD" )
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
			MsgStop( "Atualização não Realizada.", "WMSNEWUPD" )
		EndIf
	Else
		MsgStop( "Atualização não Realizada.", "WMSNEWUPD" )
	EndIf
EndIf

Return NIL
//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local aInfo     := {}
Local aRecnoSM0 := {}
Local cAux      := ""
Local cFile     := ""
Local cFileLog  := ""
Local cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
Local cTCBuild  := "TCGetBuild"
Local cTexto    := ""
Local cTopBuild := ""
Local lOpen     := .F.
Local lRet      := .T.
Local nI        := 0
Local nPos      := 0
Local nRecno    := 0
Local nX        := 0
Local oDlg      := NIL
Local oFont     := NIL
Local oMemo     := NIL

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
		
			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()
			
			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2()


			// Ajuste de dicionário
 			AjustaSx3() // Alterar propriedades de Campos
			AjustaSxB() // Cria Consulta padrão

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX()
			AjustaSIX() // Criação de indices do SC9 e SD1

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
					AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf
			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6()

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7()

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1()
			
			//----------------------------------------------------------------------------------
			//Popula a "tabela" LY para controle das operações/funções WMS.
			//Atualiza tabela DC5 para gravar a código da operação conforme a tabela LY criada.
			//----------------------------------------------------------------------------------
			CriaTabLY()
			
			//--------------------------
			// Ajusta helps do sistema
			//--------------------------
			oProcess:IncRegua1( "Helps do sistema..." )
			AjustaHlp()
			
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
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_CLOB"   , "X2_AUTREC" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
//
// Tabela D05
//
aAdd( aSX2, { ;
	'D05', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D05'+cEmpr, ; //X2_ARQUIVO
	'Recursos Fisicos', ; //X2_NOME
	'Recursos fisicos', ; //X2_NOMESPA
	'Physical Resouces', ; //X2_NOMEENG
	'C', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D05_FILIAL+D05_CODREC', ; //X2_UNICO
	'D05_FILIAL+D05_CODREC', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'C', ; //X2_MODOEMP
	'C', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D06
//
aAdd( aSX2, { ;
	'D06', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D06'+cEmpr, ; //X2_ARQUIVO
	'Distribuição de produtos', ; //X2_NOME
	'Distribucion de productos', ; //X2_NOMESPA
	'Product Distribution', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D06_FILIAL+D06_CODDIS', ; //X2_UNICO
	'D06_FILIAL+D06_CODDIS', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D07
//
aAdd( aSX2, { ;
	'D07', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D07'+cEmpr	, ; //X2_ARQUIVO
	'Docs de Entrada Distribuídos', ; //X2_NOME
	'Docs de Entrada Distribuidos', ; //X2_NOMESPA
	'Distributed Inflow Docs', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM', ; //X2_UNICO
	'D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D08
//
aAdd( aSX2, { ;
	'D08', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D08'+cEmpr, ; //X2_ARQUIVO
	'Pedidos de Venda Distribuídos', ; //X2_NOME
	'Pedidos de Venta Distribuidos', ; //X2_NOMESPA
	'Distributed Sales Orders', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D08_FILIAL+D08_CODDIS+D08_PEDIDO+D08_ITEM+D08_SEQUEN+D08_PRODUT', ; //X2_UNICO
	'D08_FILIAL+D08_CODDIS+D08_PEDIDO+D08_ITEM+D08_SEQUEN+D08_PRODUT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D09
//
aAdd( aSX2, { ;
	'D09', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D09'+cEmpr, ; //X2_ARQUIVO
	'Produtos À Distrib x Distrib', ; //X2_NOME
	'Productos por Distrib vs Distr', ; //X2_NOMESPA
	'Products to Distrib x Distrib', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D09_FILIAL+D09_CODDIS+D09_LOCAL+D09_PRODUT', ; //X2_UNICO
	'D09_FILIAL+D09_CODDIS+D09_LOCAL+D09_PRODUT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D10
//
aAdd( aSX2, { ;
	'D10', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D10'+cEmpr, ; //X2_ARQUIVO
	'Cliente x Endereço Blocado', ; //X2_NOME
	'Cliente x Direccion en Bloques', ; //X2_NOMESPA
	'Customer x Address', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D10_FILIAL+D10_CLIENT+D10_LOJA+D10_LOCAL', ; //X2_UNICO
	'D10_FILIAL+D10_CLIENT+D10_LOJA+D10_LOCAL', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D11
//
aAdd( aSX2, { ;
	'D11', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D11'+cEmpr, ; //X2_ARQUIVO
	'Produto x Componentes', ; //X2_NOME
	'Producto x Componentes', ; //X2_NOMESPA
	'Product x Component', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D11_FILIAL+D11_PRODUT+D11_PRDORI+D11_PRDCMP', ; //X2_UNICO
	'D11_FILIAL+D11_PRODUT+D11_PRDORI+D11_PRDCMP', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D12
//
aAdd( aSX2, { ;
	'D12', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D12'+cEmpr, ; //X2_ARQUIVO
	'Movimentos Serviços WMS', ; //X2_NOME
	'Movimientos Servicios WMS', ; //X2_NOMESPA
	'WMS Service Transactions', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D13
//
aAdd( aSX2, { ;
	'D13', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D13'+cEmpr, ; //X2_ARQUIVO
	'Movto Estoque por Endereço WMS', ; //X2_NOME
	'Movto Stock por Direccion WMS', ; //X2_NOMESPA
	'Stock Movmt by WMS Address', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D14
//
aAdd( aSX2, { ;
	'D14', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D14'+cEmpr, ; //X2_ARQUIVO
	'Saldo por Endereço WMS', ; //X2_NOME
	'Saldo por Direccion WMS', ; //X2_NOMESPA
	'Balace by WMS Address', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCR
//
aAdd( aSX2, { ;
	'DCR', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCR'+cEmpr, ; //X2_ARQUIVO
	'Relac. Mov. Distribuição', ; //X2_NOME
	'Lista Mov. Distribucion', ; //X2_NOMESPA
	'Distr.Oper.List', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER+DCR_SEQUEN', ; //X2_UNICO
	'DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER+DCR_SEQUEN', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D00
//
aAdd( aSX2, { ;
	'D00', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D00'+cEmpr, ; //X2_ARQUIVO
	'Endereçamento de Carga/Pedido', ; //X2_NOME
	'Direccionam de Cargas/Pedido', ; //X2_NOMESPA
	'Load/Order Addressing', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'N', ; //X2_PYME
	'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL', ; //X2_UNICO
	'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCS
//
aAdd( aSX2, { ;
	'DCS', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCS'+cEmpr, ; //X2_ARQUIVO
	'Documentos na Montagem de Vol.', ; //X2_NOME
	'Docum. en el montaje de Volum.', ; //X2_NOMESPA
	'Documents in Package Assembly', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO', ; //X2_UNICO
	'DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCT
//
aAdd( aSX2, { ;
	'DCT', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCT'+cEmpr, ; //X2_ARQUIVO
	'Itens dos docs. na Mont.Volume', ; //X2_NOME
	'Items de Docs. Mont. Volumen', ; //X2_NOMESPA
	'Doc items in Package Assembly', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT', ; //X2_UNICO
	'DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCU
//
aAdd( aSX2, { ;
	'DCU', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCU'+cEmpr, ; //X2_ARQUIVO
	'Montagem de Volumes', ; //X2_NOME
	'Montaje de Volumenes', ; //X2_NOMESPA
	'Volume Assembly', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCU_FILIAL+DCU_CODVOL+DCU_CODMNT', ; //X2_UNICO
	'DCU_FILIAL+DCU_CODVOL+DCU_CODMNT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCV
//
aAdd( aSX2, { ;
	'DCV', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCV'+cEmpr, ; //X2_ARQUIVO
	'Itens do Volume', ; //X2_NOME
	'Items del Volumen', ; //X2_NOMESPA
	'Volume Items', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN', ; //X2_UNICO
	'DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D15
//
aAdd( aSX2, { ;
	'D15', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D15'+cEmpr, ; //X2_ARQUIVO
	'Saldos Iniciais Endereco WMS', ; //X2_NOME
	'Saldos Iniciales Direccion W', ; //X2_NOMESPA
	'Opening Balances WMS Address', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)', ; //X2_UNICO
	'D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCY
//
aAdd( aSX2, { ;
	'DCY', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCY'+cEmpr, ; //X2_ARQUIVO
	'Itens do Recebimento', ; //X2_NOME
	'Items de recepcion', ; //X2_NOMESPA
	'Collection Items', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT', ; //X2_UNICO
	'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCZ
//
aAdd( aSX2, { ;
	'DCZ', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCZ'+cEmpr, ; //X2_ARQUIVO
	'Conferência por Operador', ; //X2_NOME
	'Verificacion del Embarque', ; //X2_NOMESPA
	'Shipment Checking', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCZ_FILIAL+DCZ_EMBARQ+DCZ_OPER+DCZ_PRDORI+DCZ_PROD+DCZ_LOTE+DCZ_SUBLOT', ; //X2_UNICO
	'DCZ_FILIAL+DCZ_EMBARQ+DCZ_OPER+DCZ_PRDORI+DCZ_PROD+DCZ_LOTE+DCZ_SUBLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0A
//
aAdd( aSX2, { ;
	'D0A', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0A'+cEmpr, ; //X2_ARQUIVO
	'Montagem Desmontagem WMS', ; //X2_NOME
	'Montaje desmontaje WMS', ; //X2_NOMESPA
	'WMS Disassembly Assembly', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0A_FILIAL+D0A_DOC', ; //X2_UNICO
	'D0A_FILIAL+D0A_DOC', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0B
//
aAdd( aSX2, { ;
	'D0B', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0B'+cEmpr, ; //X2_ARQUIVO
	'Itens Montagem Desmontagem WMS', ; //X2_NOME
	'Ítems Montaje Desmontaje WMS', ; //X2_NOMESPA
	'WMS Disassembly Assembly Items', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_CTRL', ; //X2_UNICO
	'D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_CTRL', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0C
//
aAdd( aSX2, { ;
	'D0C', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0C'+cEmpr, ; //X2_ARQUIVO
	'Rateio Itens Montagem Desmonta', ; //X2_NOME
	'Prorrat Ítems Montaje Desmonta', ; //X2_NOMESPA
	'Disassemb Assembly Items Prora', ; //X2_NOMEENG
	'E',; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0C_FILIAL+D0C_DOC+D0C_PRODUT+D0C_LOTECT+D0C_NUMLOT', ; //X2_UNICO
	'D0C_FILIAL+D0C_DOC+D0C_PRODUT+D0C_LOTECT+D0C_NUMLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0F
//
aAdd( aSX2, { ;
	'D0F', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0F'+cEmpr, ; //X2_ARQUIVO
	'Endereco Produtos Distribuidos', ; //X2_NOME
	'Ubicac Productos distribuidos', ; //X2_NOMESPA
	'Distributed Products Address', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0D
//
aAdd( aSX2, { ;
	'D0D', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0D'+cEmpr, ; //X2_ARQUIVO
	'Distribuição Separação', ; //X2_NOME
	'Distribución Separación', ; //X2_NOMESPA
	'Separation Distribution', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'', ; //X2_PYME
	'D0D_FILIAL+D0D_CODDIS+D0D_CARGA+D0D_PEDIDO', ; //X2_UNICO
	'D0D_FILIAL+D0D_CODDIS+D0D_CARGA+D0D_PEDIDO', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0E
//
aAdd( aSX2, { ;
	'D0E', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0E'+cEmpr, ; //X2_ARQUIVO
	'Distribuição Separação Item', ; //X2_NOME
	'Distribución Separación Ítem', ; //X2_NOMESPA
	'Item Separation Distribution', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'', ; //X2_PYME
	'D0E_FILIAL+D0E_CODDIS+D0E_CARGA+D0E_PEDIDO+D0E_PRDORI+D0E_PRODUT+D0E_LOTECT+D0E_NUMLOT', ; //X2_UNICO
	'D0E_FILIAL+D0E_CODDIS+D0E_CARGA+D0E_PEDIDO+D0E_PRDORI+D0E_PRODUT+D0E_LOTECT+D0E_NUMLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D01
//
aAdd( aSX2, { ;
	'D01', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D01'+cEmpr, ; //X2_ARQUIVO
	'Conferência de Carga/Pedido', ; //X2_NOME
	'Verificacion de Carga/Pedido', ; //X2_NOMESPA
	'Load/Order Check', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'N', ; //X2_PYME
	'D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO', ; //X2_UNICO
	'D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D02
//
aAdd( aSX2, { ;
	'D02', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D02'+cEmpr, ; //X2_ARQUIVO
	'Produtos Conf. De Carga/Pedido', ; //X2_NOME
	'Produtos Verif. De Carga/Pedid', ; //X2_NOMESPA
	'Load/Order Check Products', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'N', ; //X2_PYME
	'D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT', ; //X2_UNICO
	'D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D03
//
aAdd( aSX2, { ;
	'D03', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D03'+cEmpr, ; //X2_ARQUIVO
	'Operadores Conf. Carga/Pedido', ; //X2_NOME
	'Operadores Verif. Carga/Pedido', ; //X2_NOMESPA
	'Load/Order Check Operators', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'N', ; //X2_PYME
	'D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE', ; //X2_UNICO
	'D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D04
//
aAdd( aSX2, { ;
	'D04', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D04'+cEmpr, ; //X2_ARQUIVO
	'Produtos Por Operador da Conf.', ; //X2_NOME
	'Productos por Operador de Ver.', ; //X2_NOMESPA
	'Products per Check Operator', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'N', ; //X2_PYME
	'D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN', ; //X2_UNICO
	'D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela CBN
//
aAdd( aSX2, { ;
	'CBN', ; //X2_CHAVE
	cPath, ;  //X2_PATH
	'CBN'+cEmpr, ; //X2_ARQUIVO
	'Conferência NF', ; //X2_NOME
	'Conferência NF', ; //X2_NOMESPA
	'Conferência NF', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO //CBN_FILIAL+CBN_DOC+CBN_SERIE+CBN_FORNEC+CBN_LOJA+CBN_ITEM+CBN_PRODU
	'', ; //X2_DISPLAY //CBN_FILIAL+CBN_DOC+CBN_SERIE+CBN_FORNEC+CBN_LOJA+CBN_ITEM+CBN_PRODU
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'2', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0G
//
aAdd( aSX2, { ;
	'D0G', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0G'+cEmpr, ; //X2_ARQUIVO
	'Saldo a Distribuir WMS', ; //X2_NOME
	'Saldo por distribuir WMS', ; //X2_NOMESPA
	'WMS Balance to Distribute', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA+D0G_IDDCF', ; //X2_UNICO
	'D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA+D0G_IDDCF', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DH1
//
aAdd( aSX2, { ;
	'DH1', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DH1'+cEmpr, ; //X2_ARQUIVO
	'Esp Mov. Int . Estoque x Wms', ; //X2_NOME
	'Esp Mov. Int . Estoque x Wms', ; //X2_NOMESPA
	'Esp Mov. Int . Estoque x Wms', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela DCF
//
aAdd( aSX2, { ;
	'DCF', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'DCF'+cEmpr, ; //X2_ARQUIVO
	'Ordem de Serviço', ; //X2_NOME
	'Orden de Servicio', ; //X2_NOMESPA
	'Service Order', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'DCF_FILIAL+DCF_ID', ; //X2_UNICO
	'DCF_FILIAL+DCF_ID', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'2', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	42} ) //X2_MODULO
//
// Tabela D0H
//
aAdd( aSX2, { ;
	'D0H', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0H'+cEmpr, ; //X2_ARQUIVO
	'Conf Expedição x Ordem Serviço', ; //X2_NOME
	'Verif Expedic. vs. Ord Serv', ; //X2_NOMESPA
	'Dispatch Check x Service Order', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0H_FILIAL+D0H_CODEXP+D0H_IDDCF', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	0} ) //X2_MODULO
//
// Tabela D0I
//
aAdd( aSX2, { ;
	'D0I', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0I'+cEmpr, ; //X2_ARQUIVO
	'Mnt Volume x Ordem Serviço', ; //X2_NOME
	'Mnt Volumen vs. Ord. Servicio', ; //X2_NOMESPA
	'Volume Mnt x Service Order', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0I_FILIAL+D0I_CODMNT+D0I_IDDCF', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	0} ) //X2_MODULO
//
// Tabela D0J
//
aAdd( aSX2, { ;
	'D0J', ; //X2_CHAVE
	cPath, ; //X2_PATH
	'D0J'+cEmpr, ; //X2_ARQUIVO
	'Dist Separação x Ordem Serviço', ; //X2_NOME
	'Dist Separac vs. Ord Servicio', ; //X2_NOMESPA
	'Dist Separation x Service Orde', ; //X2_NOMEENG
	'E', ; //X2_MODO
	'', ; //X2_TTS
	'', ; //X2_ROTINA
	'S', ; //X2_PYME
	'D0J_FILIAL+D0J_CODDIS+D0J_IDDCF', ; //X2_UNICO
	'', ; //X2_DISPLAY
	'', ; //X2_SYSOBJ
	'', ; //X2_USROBJ
	'1', ; //X2_POSLGT
	'', ; //X2_CLOB
	'2', ; //X2_AUTREC
	'E', ; //X2_MODOEMP
	'E', ; //X2_MODOUN
	0} ) //X2_MODULO
//
// Tabela D0K
//
aAdd( aSX2, { ;
	'D0K'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'D0K'+cEmpr																, ; //X2_ARQUIVO
	'Itens das NF de Entrada'												, ; //X2_NOME
	'Ítems de las Fact. de Entrada'											, ; //X2_NOMESPA
	'Inflow Invoice Items'													, ; //X2_NOMEENG
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD+D0K_ITEM'	, ; //X2_UNICO
	'D0K_FILIAL+D0K_DOC+D0K_EMBARQ+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD'	, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'2'																		, ; //X2_CLOB
	'2'																		, ; //X2_AUTREC
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	2																		} ) //X2_MODULO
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
		If !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
		EndIf

		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )
Return NIL
//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//
u_Sx3aWmsNew(aSX3)
u_Sx3bWmsNew(aSX3)

//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )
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
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut := {}
Local aSIX    := {}
Local lAlt    := .F.
Local lDelInd := .F.
Local nI      := 0
Local nJ      := 0

AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
//
// Tabela D05
//
aAdd( aSIX, { ;
	'D05', ; //INDICE
	'1', ; //ORDEM
	'D05_FILIAL+D05_CODREC', ; //CHAVE
	'Cód. Recurso', ; //DESCRICAO
	'Cod. Recurso', ; //DESCSPA
	'Resource Cd', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D06
//
aAdd( aSIX, { ;
	'D06', ; //INDICE
	'1', ; //ORDEM
	'D06_FILIAL+D06_CODDIS+D06_SITDIS', ; //CHAVE
	'Cód Distrib + Sit. Distrib', ; //DESCRICAO
	'Cod Distrib + Sit. Distrib', ; //DESCSPA
	'Distr Code + Distr Status', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D07
//
aAdd( aSIX, { ;
	'D07', ; //INDICE
	'1', ; //ORDEM
	'D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM', ; //CHAVE
	'Cod. Distrib + Documento + Id Controle + Fornecedor + Loja + Produto +', ; //DESCRICAO
	'Cod. Distrib + Documento + Id Control + Proveedor + Tienda + Producto', ; //DESCSPA
	'Distr Code + Document + Control ID + Supplier + Store + Product + Item', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D07', ; //INDICE
	'2', ; //ORDEM
	'D07_FILIAL+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM', ; //CHAVE
	'Documento + Id Controle + Fornecedor + Loja + Produto + Item', ; //DESCRICAO
	'Documento + Id Control + Proveedor + Tienda + Producto + Item', ; //DESCSPA
	'Document + Control ID + Supplier + Store + Product + Item', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D08
//
aAdd( aSIX, { ;
	'D08', ; //INDICE
	'1', ; //ORDEM
	'D08_FILIAL+D08_CODDIS+D08_PEDIDO+D08_ITEM+D08_SEQUEN+D08_PRODUT', ; //CHAVE
	'Cod. Distrib + Pedido + Item + Seq. Liber + Produto', ; //DESCRICAO
	'Cod. Distrib + Pedido + Item + Sec. Autor + Producto', ; //DESCSPA
	'Distrb Code + Order + Item + Seq Author + Product', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D08', ; //INDICE
	'2', ; //ORDEM
	'D08_FILIAL+D08_PEDIDO+D08_ITEM+D08_SEQUEN+D08_PRODUT', ; //CHAVE
	'Pedido + Item + Seq. Liber + Produto', ; //DESCRICAO
	'Pedido + Item + Sec. Autor + Producto', ; //DESCSPA
	'Order + Item + Seq Author + Product', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D08', ; //INDICE
	'3', ; //ORDEM
	'D08_FILIAL+D08_PRODUT+D08_CODDIS', ; //CHAVE
	'Produto + Cod. Distrib', ; //DESCRICAO
	'Producto + Cod. Distrib', ; //DESCSPA
	'Product + Distrb Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D09
//
aAdd( aSIX, { ;
	'D09', ; //INDICE
	'1', ; //ORDEM
	'D09_FILIAL+D09_CODDIS+D09_LOCAL+D09_PRODUT', ; //CHAVE
	'Cod. Distrib + Armazém + Produto', ; //DESCRICAO
	'Cod. Distrib + Almacen + Producto', ; //DESCSPA
	'Distr Code + Warehouse + Product', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D10
//
aAdd( aSIX, { ;
	'D10', ; //INDICE
	'1', ; //ORDEM
	'D10_FILIAL+D10_CLIENT+D10_LOJA+D10_LOCAL', ; //CHAVE
	'Cliente + Loja + Armazém', ; //DESCRICAO
	'Cliente + Tienda + Almacen', ; //DESCSPA
	'Customer + Store + Warehouse', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D10', ; //INDICE
	'2', ; //ORDEM
	'D10_FILIAL+D10_LOCAL+D10_ENDER', ; //CHAVE
	'Armazém + Endereço', ; //DESCRICAO
	'Almacen + Direccion', ; //DESCSPA
	'Warehouse + Address', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D11
//
aAdd( aSIX, { ;
	'D11', ; //INDICE
	'1', ; //ORDEM
	'D11_FILIAL+D11_PRODUT+D11_PRDORI+D11_PRDCMP', ; //CHAVE
	'Produto Prin + Prod. Orig. + Componente', ; //DESCRICAO
	'Producto Pri + Prod. Orig. + Componente', ; //DESCSPA
	'Main Prod + Orig Prod + Component', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D11', ; //INDICE
	'2', ; //ORDEM
	'D11_FILIAL+D11_PRDCMP+D11_PRDORI+D11_PRODUT', ; //CHAVE
	'Componente + Prod. Orig. + Produto Prin', ; //DESCRICAO
	'Componente + Prod. Orig. + Producto Pri', ; //DESCSPA
	'Component + Orig Prod + Main Prod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D11', ; //INDICE
	'3', ; //ORDEM
	'D11_FILIAL+D11_PRDORI+D11_PRDCMP+D11_PRODUT', ; //CHAVE
	'Prod. Orig. + Componente + Produto Prin', ; //DESCRICAO
	'Prod. Orig. + Componente + Producto Pri', ; //DESCSPA
	'Orig Prod + Component + Main Prod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D11', ; //INDICE
	'4', ; //ORDEM
	'D11_FILIAL+D11_PRODUT+D11_SEQUEN', ; //CHAVE
	'Produto Prin + Sequencial', ; //DESCRICAO
	'Producto Pri + Secuencial', ; //DESCSPA
	'Main Prod + Sequential', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D12
//
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'1', ; //ORDEM
	'D12_FILIAL+D12_STATUS+D12_PRIORI+D12_CARGA+D12_DOC+D12_SERIE+D12_CLIFOR+D12_LOJA+D12_SERVIC+D12_ORDTAR+D12_ORDATI', ; //CHAVE
	'Status RF + Prioridade + Carga + Documento + Id Controle + Cód Cli/For', ; //DESCRICAO
	'Estatus RF + Prioridad + Carga + Documento + Id Control + Cod Cli/Prov', ; //DESCSPA
	'RF Status + Priority + Load + Document + Control ID + Code Cus/Sup + S', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'2', ; //ORDEM
	'D12_FILIAL+D12_SERVIC+D12_TAREFA+D12_ATIVID', ; //CHAVE
	'Cód. Serviço + Cód. Tarefa + Cód. Ativid', ; //DESCRICAO
	'Cod.Servicio + Cod. Tarea + Cod. Activid', ; //DESCSPA
	'Service Code + Task Code + Activity Cod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'3', ; //ORDEM
	'D12_FILIAL+D12_PRODUT+D12_LOTECT+D12_NUMLOT+D12_NUMSER', ; //CHAVE
	'Produto + Lote + Sub-Lote + Num Série', ; //DESCRICAO
	'Producto + Lote + SubLote + Num Serie', ; //DESCSPA
	'Product + Lot + Sub-Lot + Series Num', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'4', ; //ORDEM
	'D12_FILIAL+D12_IDDCF+D12_IDMOV+D12_IDOPER+D12_STATUS+D12_SERVIC+D12_TAREFA', ; //CHAVE
	'Id DCF + Id Movimento + Id Operação+Status RF + Cód. Serviço + Cód. Tarefa', ; //DESCRICAO
	'Id DCF + Id Movimient + Id Operacao + Estatus RF + Cod.Servicio + Cod. Tarea', ; //DESCSPA
	'Id DCF + Movement ID + Id Operacao + RF Status + Cod.Servicio + Cod. Tarea', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'5', ; //ORDEM
	'D12_FILIAL+D12_DOC+D12_SERIE+D12_CLIFOR+D12_LOJA+D12_SERVIC+D12_TAREFA', ; //CHAVE
	'Documento+Id Controle+Cód Cli/For+Loja+Cód. Serviço+Cód. Tarefa', ; //DESCRICAO
	'Documento+Id Control+Cod Cli/Prov+Tienda+Cod.Servicio+Cod. Tarea', ; //DESCSPA
	'Document+Id Control+Cod Cli/Prov+Tienda+Cod.Servicio+Cod. Tarea', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'6', ; //ORDEM
	'D12_FILIAL+D12_MAPSEP', ; //CHAVE
	'Map Sep', ; //DESCRICAO
	'Map Sep', ; //DESCSPA
	'Sep Map', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'7'	, ; //ORDEM
	'D12_FILIAL+D12_RHFUNC+D12_RADIOF+D12_STATUS+D12_DOC+D12_CLIFOR+D12_LOJA+D12_SERIE+D12_CARGA+D12_PRIORI+D12_SERVIC+D12_ORDTAR+D12_ORDATI+D12_RECHUM', ; //CHAVE
	'Função RH+Radio Freq.+Status RF+Documento+Cód Cli/For+Loja+Id Controle', ; //DESCRICAO
	'Funcion RRHH+Radio Frec.+Estatus RF+Documento+Cod Cli/Prov+Tienda+Id C', ; //DESCSPA
	'HR Function+Radio Frec.+Estatus RF+Documento+Cod Cli/Prov+Tienda+Id Co', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'8'	, ; //ORDEM
	'D12_FILIAL+D12_CODREC+D12_PRODUT', ; //CHAVE
	'Cod. Receb.+Produto', ; //DESCRICAO
	'Cod. Receb.+Producto', ; //DESCSPA
	'Cod. Receb.+Product', ; //DESCENG
	'U', ; //PROPRI
	'', ; //F3
	'FSD12001', ; //NICKNAME
 	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D12', ; //INDICE
	'9'	, ; //ORDEM
	'D12_FILIAL+D12_PRODUT+D12_ORDMOV+D12_IDDCF+D12_IDMOV+D12_IDOPER', ; //CHAVE
	'Produto+Ordem Mov.+Id DCF+Id Movimento+Id Operação', ; //DESCRICAO
	'Estatus RF+Cod.Servicio+Cod. Tarea+Id DCF+Id Movimient+Id Operacao', ; //DESCSPA
	'RF Status+Cod.Servicio+Cod. Tarea+Id DCF+Id Movimient+Id Operacao', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D13
//
aAdd( aSIX, { ;
	'D13', ; //INDICE
	'1', ; //ORDEM
	'D13_FILIAL+D13_LOCAL+D13_ENDER+D13_PRDORI+D13_PRODUT+D13_LOTECT+D13_NUMLOT+D13_NUMSER', ; //CHAVE
	'Armazém + Endereço + Produto Origem + Produto + Lote + Sub-Lote + Num de Série', ; //DESCRICAO
	'Almacen + Direccion + Produto Origem + Producto + Lote + SubLote + Num de Serie', ; //DESCSPA
	'Warehouse + Address + Produto Origem + Product + Store + Sub-Lot + Series Num', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D13', ; //INDICE
	'2', ; //ORDEM
	'D13_FILIAL+D13_DOC+D13_SERIE+D13_CLIFOR+D13_LOJA+D13_LOCAL+D13_ENDER', ; //CHAVE
	'Documento + Id Controle + Cod Cli/Forn + Loja + Armazém + Endereço', ; //DESCRICAO
	'Documento + Id Control + Cod Cli/Prov + Tienda + Almacen + Direccion', ; //DESCSPA
	'Document + Control ID + Cus/Supp Cod + Store + Warehouse + Address', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D13', ; //INDICE
	'3', ; //ORDEM
	'D13_FILIAL+D13_IDDCF+D13_IDMOV+D13_IDOPER', ; //CHAVE
	'Id DCF + Id Movto', ; //DESCRICAO
	'Id DCF + Id Movto', ; //DESCSPA
	'Id DCF + Id Trans', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D13', ; //INDICE
	'4', ; //ORDEM
	'D13_FILIAL+D13_PRODUT+D13_LOCAL+DTOS(D13_DTESTO)', ; //CHAVE
	'Produto + Armazém + Data Estoque', ; //DESCRICAO
	'Producto + Almacen + Fecha Stock', ; //DESCSPA
	'Product + Warehouse + Stock Date', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D14
//
aAdd( aSIX, { ;
	'D14', ; //INDICE
	'1', ; //ORDEM
	'D14_FILIAL+D14_LOCAL+D14_ENDER+D14_PRDORI+D14_PRODUT+D14_LOTECT+D14_NUMLOT+D14_NUMSER', ; //CHAVE
	'Armazém + Endereco + Prd Origem + Produto + Lote + Sub-Lote + Num de S', ; //DESCRICAO
	'Almacen + Direccion + Producto + Lote + SubLote + Num de Serie', ; //DESCSPA
	'Warehouse + Address + Product + Lot + Sub-Lot + Series Numb', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D14', ; //INDICE
	'2', ; //ORDEM
	'D14_FILIAL+D14_LOCAL+D14_PRODUT+D14_ESTFIS', ; //CHAVE
	'Armazém + Produto + Estrutura', ; //DESCRICAO
	'Almacen + Producto + Estructura', ; //DESCSPA
	'Warehouse + Product + Structure', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D14', ; //INDICE
	'3', ; //ORDEM
	'D14_FILIAL+D14_LOCAL+D14_PRODUT+D14_ENDER+D14_LOTECT+D14_NUMLOT+D14_NUMSER', ; //CHAVE
	'Armazém + Produto + Endereco + Lote + Sub-Lote + Num de Série', ; //DESCRICAO
	'Almacen + Producto + Direccion + Lote + SubLote + Num de Serie', ; //DESCSPA
	'Warehouse + Product + Address + Lot + Sub-Lot + Series Numb', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D14', ; //INDICE
	'4', ; //ORDEM
	'D14_FILIAL+D14_LOCAL+D14_ESTFIS+D14_ENDER', ; //CHAVE
	'Armazém+Estrutura+Endereço', ; //DESCRICAO
	'Almacen+Estructura+Direccion', ; //DESCSPA
	'Warehouse+Estructura+Direccion', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'	} ) //SHOWPESQ	
//
// Tabela D15
//
aAdd( aSIX, { ;
	'D15', ; //INDICE
	'1', ; //ORDEM
	'D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)', ; //CHAVE
	'Armazem + Endereço + Prd. Origem + Produto + Lote + Sub-Lote + Num de', ; //DESCRICAO
	'Almacén + Dirección + Prd. Origen + Producto + Lote + Sublote + Núm de', ; //DESCSPA
	'Warehouse + Address + Orig Prod + Product + Batch + Sub-Batch + Series', ; //DESCENG
	'S', ; //PROPRI
	'NNR+SBE+SB1+SB1'	, ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D15', ; //INDICE
	'2', ; //ORDEM
	'D15_FILIAL+D15_PRODUT+D15_LOTECT+D15_ENDER+D15_NUMSER+DTOS(D15_DATA)', ; //CHAVE
	'Produto + Lote + Endereço + Num de Série + Data Saldo', ; //DESCRICAO
	'Producto + Lote + Dirección + Núm de serie + Fch Saldo', ; //DESCSPA
	'Product + Batch + Address + Series No. + Bal Date', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCF
//
aAdd( aSIX, { ;
	'DCF', ; //INDICE
	'7', ; //ORDEM
	'DCF_FILIAL+DCF_DOCORI+DCF_SERORI', ; //CHAVE
	'Dco.Original + Serie Orig.', ; //DESCRICAO
	'Dcto.Orig. + Serie Orig.', ; //DESCSPA
	'Original Doc + Orig. Series', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCF', ; //INDICE
	'9', ; //ORDEM
	'DCF_FILIAL+DCF_ID+DCF_SEQUEN', ; //CHAVE
	'Seq. Ident. + Sequen', ; //DESCRICAO
	'Sec. Ident. + Sequen', ; //DESCSPA
	'Ident. Seq. + Sequen', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCF', ; //INDICE
	'A', ; //ORDEM
	'DCF_FILIAL+DCF_IDORI+DCF_SERVIC+DCF_ID+DCF_SEQUEN'	, ; //CHAVE
	'Id Origem+Cod. Serviço+Seq. Ident.+Sequencia', ; //DESCRICAO
	'Id Origem+Cod.Servicio+Sec. Ident.+Secuencia', ; //DESCSPA
	'Origin Id + Service Code + DCF_ID+Sequence', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ	
//
// Tabela DCR
//
aAdd( aSIX, { ;
	'DCR', ; //INDICE
	'1', ; //ORDEM
	'DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER+DCR_SEQUEN', ; //CHAVE
	'ID Origem + Seq. Ident. + ID movimento + ID Operação + Sequen', ; //DESCRICAO
	'ID Origen + Sec. Ident. + ID Movim. + ID Operacion', ; //DESCSPA
	'Origin ID + ID Seq + Movement ID + Operation ID', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCR', ; //INDICE
	'2', ; //ORDEM
	'DCR_FILIAL+DCR_IDMOV+DCR_IDOPER+DCR_IDORI+DCR_IDDCF', ; //CHAVE
	'ID movimento + ID Operação + ID Origem + Seq. Ident.', ; //DESCRICAO
	'ID Movim. + ID Operacion + ID Origen + Sec. Ident.', ; //DESCSPA
	'Movement ID + Operation ID + Origin ID + Id. Seq.', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCR', ; //INDICE
	'3', ; //ORDEM
	'DCR_FILIAL+DCR_IDDCF+DCR_SEQUEN', ; //CHAVE
	'Seq. Ident.+Sequen', ; //DESCRICAO
	'Sec. Ident.+Sequen', ; //DESCSPA
	'Id. Seq.+Sequen', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela SD3
//
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'1', ; //ORDEM
	'D3_FILIAL+D3_OP+D3_COD+D3_LOCAL', ; //CHAVE
	'Ord Produção + Produto + Armazem', ; //DESCRICAO
	'Ord. Prodn. + Producto + D', ; //DESCSPA
	'Prod.Order + Product + Warehouse', ; //DESCENG
	'S', ; //PROPRI
	'SC2+SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'2', ; //ORDEM
	'D3_FILIAL+D3_DOC+D3_COD', ; //CHAVE
	'Documento + Produto', ; //DESCRICAO
	'Documento + Producto', ; //DESCSPA
	'Document + Product', ; //DESCENG
	'S', ; //PROPRI
	'XXX+SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'3', ; //ORDEM
	'D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF', ; //CHAVE
	'Produto + Armazem + Sequencial + Tipo RE/DE', ; //DESCRICAO
	'Producto + Deposito + Secuencia + Tipo Sol/Dev', ; //DESCSPA
	'Product + Warehouse + Sequential + Req/Dev Type', ; //DESCENG
	'S', ; //PROPRI
	'SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'4', ; //ORDEM
	'D3_FILIAL+D3_NUMSEQ+D3_CHAVE+D3_COD', ; //CHAVE
	'Sequencial + Chave + Produto', ; //DESCRICAO
	'Secuencia + Clave + Producto', ; //DESCSPA
	'Sequential + Index + Product', ; //DESCENG
	'S', ; //PROPRI
	'XXX+XXX+SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'5', ; //ORDEM
	'D3_FILIAL+D3_TM+D3_COD', ; //CHAVE
	'TP Movimento + Produto', ; //DESCRICAO
	'Tp.Movimient + Producto', ; //DESCSPA
	'Movement Ty. + Product', ; //DESCENG
	'S', ; //PROPRI
	'SF5+SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'6', ; //ORDEM
	'D3_FILIAL+DTOS(D3_EMISSAO)+D3_NUMSEQ+D3_CHAVE+D3_COD', ; //CHAVE
	'DT Emissão + Sequencial + Chave + Produto', ; //DESCRICAO
	'Fch Emision + Secuencia + Clave + Producto', ; //DESCSPA
	'Issue Date + Sequential + Index + Product', ; //DESCENG
	'S', ; //PROPRI
	'XXX+XXX+XXX+SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'7', ; //ORDEM
	'D3_FILIAL+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ', ; //CHAVE
	'Produto + Armazem + DT Emissao + Sequencial', ; //DESCRICAO
	'Producto + Deposito + Fch Emision + Secuencia', ; //DESCSPA
	'Product + Warehouse + Issue Date + Sequential', ; //DESCENG
	'S', ; //PROPRI
	'SB1', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'8', ; //ORDEM
	'D3_FILIAL+D3_DOC+D3_NUMSEQ', ; //CHAVE
	'Documento + Sequencial', ; //DESCRICAO
	'Documento + Secuencia', ; //DESCSPA
	'Document + Sequential', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'9', ; //ORDEM
	'D3_FILIAL+D3_DOC+D3_ITEM+D3_CF', ; //CHAVE
	'Documento + Item Remito + Tipo RE/DE', ; //DESCRICAO
	'Documento + Item Remito + Tipo Sol/Dev', ; //DESCSPA
	'Document + Remito Item + Req/Dev Type', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'A', ; //ORDEM
	'D3_FILIAL+D3_PROJPMS+D3_TASKPMS+D3_COD+D3_LOCAL', ; //CHAVE
	'Cod.Projeto + Cod.Tarefa + Produto + Armazem', ; //DESCRICAO
	'Cod.Proyecto + Cod.Tarea + Producto + Deposito', ; //DESCSPA
	'Project Code + Task Code + Product + Warehouse', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'B', ; //ORDEM
	'D3_FILIAL+D3_ORDEM', ; //CHAVE
	'Ordem Servic', ; //DESCRICAO
	'Orden Servic', ; //DESCSPA
	'Service Ord.', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'C', ; //ORDEM
	'D3_FILIAL+D3_NODIA', ; //CHAVE
	'Seq. Diário', ; //DESCRICAO
	'Sec. Diario', ; //DESCSPA
	'Record Seq.', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'D', ; //ORDEM
	'D3_FILIAL+D3_CHAVEF1', ; //CHAVE
	'Chave NF', ; //DESCRICAO
	'Clave Fac', ; //DESCSPA
	'Inv Key', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'SD3', ; //INDICE
	'E', ; //ORDEM
	'D3_FILIAL+D3_COD+D3_IDENT', ; //CHAVE
	'Produto + Iden. OP Pai', ; //DESCRICAO
	'Producto + Iden.OP Fin.', ; //DESCSPA
	'Product + Main PO Iden', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
//
// Tabela D00
//
aAdd( aSIX, { ;
	'D00', ; //INDICE
	'1', ; //ORDEM
	'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL', ; //CHAVE
	'Carga + Pedido + Endereço + Cod. Volume', ; //DESCRICAO
	'Carga + Pedido + Direccion + Cód Volum', ; //DESCSPA
	'Load + Order + Address + Vol Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D00', ; //INDICE
	'2', ; //ORDEM
	'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODDOC+D00_CODVOL', ; //CHAVE
	'Carga + Pedido + Doca + Cod. Volume', ; //DESCRICAO
	'Carga + Pedido + Darsena + Cód Volum', ; //DESCSPA
	'Load + Order + Dock + Vol Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D00', ; //INDICE
	'3', ; //ORDEM
	'D00_FILIAL+D00_PEDIDO+D00_CODEND', ; //CHAVE
	'Pedido + Endereço ', ; //DESCRICAO
	'Pedido + Direccion', ; //DESCSPA
	'Order + Address', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D00', ; //INDICE
	'4', ; //ORDEM
	'D00_FILIAL+D00_CODEND+D00_CODVOL', ; //CHAVE
	'Endereço + Cod.Volume', ; //DESCRICAO
	'Direccion + Cód Volum', ; //DESCSPA
	'Address + Vol Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCS
//
aAdd( aSIX, { ;
	'DCS', ; //INDICE
	'1', ; //ORDEM
	'DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO', ; //CHAVE
	'Cod Montagem + Carga + Pedido', ; //DESCRICAO
	'Cód Montaje + Carga + Pedido', ; //DESCSPA
	'Assem Code + Load + Order', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCS', ; //INDICE
	'2', ; //ORDEM
	'DCS_FILIAL+DCS_CARGA+DCS_PEDIDO+DCS_CODMNT', ; //CHAVE
	'Carga + Pedido + Cod Montagem', ; //DESCRICAO
	'Carga + Pedido + Cód Montaje', ; //DESCSPA
	'Load + Order + Assem Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCU
//
aAdd( aSIX, { ;
	'DCU', ; //INDICE
	'1', ; //ORDEM
	'DCU_FILIAL+DCU_CODVOL+DCU_CODMNT', ; //CHAVE
	'Cod Montagem + Cod Volume', ; //DESCRICAO
	'Cod.Volum. + Cód Montaje', ; //DESCSPA
	'Vol. Cd. + Assemb Code', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCU', ; //INDICE
	'2', ; //ORDEM
	'DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODMNT+DCU_CODVOL', ; //CHAVE
	'Carga + Pedido + Cod.Volume + Cod Montagem', ; //DESCRICAO
	'Carga + Pedido + Cód Montaje + Cod.Volum.', ; //DESCSPA
	'Load + Order + Assemb Code + Vol. Cd.', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCT
//
aAdd( aSIX, { ;
	'DCT', ; //INDICE
	'1', ; //ORDEM
	'DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT', ; //CHAVE
	'Cod Montagem + Carga + Pedido + Prd. Origem + Produto + Lote + Sub-Lote', ; //DESCRICAO
	'Cód Montaje + Carga + Pedido + Prd. Origen + Cod.Producto + Lote + Sub', ; //DESCSPA
	'Assem Code + Load + Order + Origin Prod + Product Code + Lot + SubLot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCT', ; //INDICE
	'2', ; //ORDEM
	'DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO', ; //CHAVE
	'Cod Montamge + Carga + Pedido', ; //DESCRICAO
	'Cód Montaje + Carga + Pedido', ; //DESCSPA
	'Assem Code + Load + Order', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCV
//
aAdd( aSIX, { ;
	'DCV', ; //INDICE
	'1', ; //ORDEM
	'DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN', ; //CHAVE
	'Cod Montagem+Volume+Prd. Origem+Cod.Produto+Lote+SubLote+Item+Seq.Docto', ; //DESCRICAO
	'Cod Montaje + Volumen + Prod. Origen + Cod.Producto + Lote + Sublote +', ; //DESCSPA
	'Assemble Cd + Volume + Src Prod + Product Code + Lot + SubLot + Item +', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCV', ; //INDICE
	'2', ; //ORDEM
	'DCV_FILIAL+DCV_CODMNT+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN', ; //CHAVE
	'Cod Montagem + Prd. Origem + Cod.Produto + Lote + SubLote + Item + Seq', ; //DESCRICAO
	'Cod Montaje + Prod. Origen + Cod.Producto + Lote + Sublote + Ítem + Se', ; //DESCSPA
	'Assemble Cd + Src Prod + Product Code + Lot + SubLot + Item + Doc.Sequ', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCV', ; //INDICE
	'3', ; //ORDEM
	'DCV_FILIAL+DCV_CODMNT+DCV_CARGA+DCV_PEDIDO+DCV_CODVOL', ; //CHAVE
	'Cod Montagem + Carga + Pedido + Volume', ; //DESCRICAO
	'Cod Montaje + Carga + Pedido + Volumen', ; //DESCSPA
	'Assemble Cd + Cargo + Order + Volume', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCV', ; //INDICE
	'4', ; //ORDEM
	'DCV_FILIAL+DCV_CODVOL', ; //CHAVE
	'Volume', ; //DESCRICAO
	'Volumen', ; //DESCSPA
	'Volume', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCV', ; //INDICE
	'5', ; //ORDEM
	'DCV_FILIAL+DCV_PEDIDO+DCV_ITEM+DCV_SEQUEN+DCV_PRDORI', ; //CHAVE
	'Pedido + Item + Sequencia + Prd. Origem', ; //DESCRICAO
	'Pedido + Ítem + Sec.Documen + Prod. Origen', ; //DESCSPA
	'Order + Item + Doc.Sequence + Src Prod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCY
//
aAdd( aSIX, { ;
	'DCY', ; //INDICE
	'1', ; //ORDEM
	'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT', ; //CHAVE
	'Recebimento + Produto + Prd. Origem + Lote + Sub-Lote', ; //DESCRICAO
	'Embarque + Producto + Lote + Sublote', ; //DESCSPA
	'Shipment + Product + Lot + Sub-Lot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'1', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCY', ; //INDICE
	'2', ; //ORDEM
	'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_LOTE+DCY_SUBLOT+DCY_PROD', ; //CHAVE
	'Recebimento + Prd. Origem + Lote + Sub-Lote + Produto', ; //DESCRICAO
	'Embarque + Producto + Lote + Sublote', ; //DESCSPA
	'Shipment + Product + Lot + Sub-Lot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'2', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela DCZ
//
aAdd( aSIX, { ;
	'DCZ', ; //INDICE
	'1', ; //ORDEM
	'DCZ_FILIAL+DCZ_EMBARQ+DCZ_OPER+DCZ_PRDORI+DCZ_PROD+DCZ_LOTE+DCZ_SUBLOT', ; //CHAVE
	'Recebimento + Operador + Produto + Lote + Sub-Lote', ; //DESCRICAO
	'Embarque + Operador + Producto + Lote + Sublote', ; //DESCSPA
	'Shipment + Operator + Product + Lot + Sub-Lot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'1', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DCZ', ; //INDICE
	'2', ; //ORDEM
	'DCZ_FILIAL+DCZ_EMBARQ+DCZ_PRDORI+DCZ_LOTE+DCZ_SUBLOT+DCZ_PROD', ; //CHAVE
	'Recebimento + Prd. Origem + Lote + Sub-Lote + Produto', ; //DESCRICAO
	'Embarque + Producto + Lote + Sublote', ; //DESCSPA
	'Shipment + Product + Lot + Sub-Lot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'2', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0A
//
aAdd( aSIX, { ;
	'D0A', ; //INDICE
	'1', ; //ORDEM
	'D0A_FILIAL+D0A_DOC', ; //CHAVE
	'Documento', ; //DESCRICAO
	'Documento', ; //DESCSPA
	'Document', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0B
//
aAdd( aSIX, { ;
	'D0B', ; //INDICE
	'1', ; //ORDEM
	'D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_LOCAL+D0B_PRODUT+D0B_LOTECT+D0B_NUMLOT+D0B_ENDORI+D0B_ENDDES', ; //CHAVE
	'Documento+Armazém+Produto+Lote+Sub-Lote+End. Origem', ; //DESCRICAO
	'Documento + Tip. Mov. + Almacén + Producto + Lote + Sublote + Ubic. Origem', ; //DESCSPA
	'Document + Trans Tp + Warehouse + Product + Batch + Sub-Batch + Origin', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0B', ; //INDICE
	'2', ; //ORDEM
	'D0B_FILIAL+D0B_DOC+D0B_TIPMOV+D0B_CTRL', ; //CHAVE
	'Documento + Tip. Mov. + Ord Controle', ; //DESCRICAO
	'Documento + Tip. Mov. + Ord Control', ; //DESCSPA
	'Document + Trans Tp + Contr Order', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0C
//
aAdd( aSIX, { ;
	'D0C', ; //INDICE
	'1', ; //ORDEM
	'D0C_FILIAL+D0C_DOC+D0C_PRODUT+D0C_LOTECT+D0C_NUMLOT', ; //CHAVE
	'Documento + Producto + Lote + Sublote', ; //DESCRICAO
	'Documento + Producto + Lote + Sublote', ; //DESCSPA
	'Document + Product + Batch + Sub-Batch', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0D
//
aAdd( aSIX, { ;
	'D0D', ; //INDICE
	'1', ; //ORDEM
	'D0D_FILIAL+D0D_CODDIS+D0D_CARGA+D0D_PEDIDO+D0D_LOCDES', ; //CHAVE
	'Distribuição + Carga + Pedido + Local Dest.', ; //DESCRICAO
	'Distribución + Carga + Pedido + Local Dest.', ; //DESCSPA
	'Distribution + Load + Order + Dest Locat', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0D', ; //INDICE
	'2', ; //ORDEM
	'D0D_FILIAL+D0D_LOCDES+D0D_ENDDES+D0D_STATUS', ; //CHAVE
	'Local Dest. + End Dest. + Situação', ; //DESCRICAO
	'Local Dest. + Ubic Dest. + Situación', ; //DESCSPA
	'Dest Locat + Dest Address + Status', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0D', ; //INDICE
	'3', ; //ORDEM
	'D0D_FILIAL+D0D_CARGA+D0D_PEDIDO+D0D_LOCDES', ; //CHAVE
	'Carga + Pedido + Local Dest.', ; //DESCRICAO
	'Carga + Pedido + Local Dest.', ; //DESCSPA
	'Load + Order + Dest Locat', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ

//
// Tabela D0E
//
aAdd( aSIX, { ;
	'D0E', ; //INDICE
	'1', ; //ORDEM
	'D0E_FILIAL+D0E_CODDIS+D0E_CARGA+D0E_PEDIDO+D0E_LOCORI+D0E_PRDORI+D0E_PRODUT+D0E_LOTECT+D0E_NUMLOT', ; //CHAVE
	'Distribuicao+Carga+Pedido+Armaz. Ori.+Prd. Origem+Produto+Lote+Sub-Lote', ; //DESCRICAO
	'Distribución + Carga + Pedido + Local origen + Prod. Origen + Producto', ; //DESCSPA
	'Distribution + Load + Order + Origin Locat + Origin Prod + Product + B', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0E', ; //INDICE
	'2', ; //ORDEM
	'D0E_FILIAL+D0E_LOCORI+D0E_ENDORI+D0E_STATUS+D0E_PRODUT+D0E_LOTECT+D0E_NUMLOT', ; //CHAVE
	'Local Origem + End Origem + Situacao + Produto + Lote + Sub-Lote', ; //DESCRICAO
	'Local origen + Ubic Origen + Situación + Producto + Lote + Sublote', ; //DESCSPA
	'Origin Locat + Orig Address + Status + Product + Batch + Sub-Batch', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0E', ; //INDICE
	'3', ; //ORDEM
	'D0E_FILIAL+D0E_CARGA+D0E_PEDIDO+D0E_PRDORI+D0E_PRODUT+D0E_LOTECT+D0E_NUMLOT', ; //CHAVE
	'Carga + Pedido + Prd. Ori + Produto + Lote + Sub-Lote', ; //DESCRICAO
	'Carga + Pedido + Prod. Origen + Producto + Lote + Sublote', ; //DESCSPA
	'Load + Order + Origin Prod + Product + Batch + Sub-Batch', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
//
// Tabela D0F
//
aAdd( aSIX, { ;
	'D0F', ; //INDICE
	'1', ; //ORDEM
	'D0F_FILIAL+D0F_CODDIS+D0F_DOC+D0F_SERIE+D0F_FORNEC+D0F_LOJA+D0F_PRODUT+D0F_ITEM+D0F_ENDER', ; //CHAVE
	'Cod. Distrib + Documento + Id Controle + Fornecedor + Loja + Produto +', ; //DESCRICAO
	'Cód. Distrib + Documento + Id Control + Proveedor + Tienda + Producto', ; //DESCSPA
	'Distrib Code + Document + Control Id + Supplier + Store + Product + It', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D01
//
aAdd( aSIX, { ;
	'D01', ; //INDICE
	'1', ; //ORDEM
	'D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO', ; //CHAVE
	'Cód. Expediç + Carga + Pedido', ; //DESCRICAO
	'Cód. Expedic + Carga + Pedido', ; //DESCSPA
	'Dispatch Cod + Load + Order', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D01', ; //INDICE
	'2', ; //ORDEM
	'D01_FILIAL+D01_CARGA+D01_PEDIDO+D01_CODEXP', ; //CHAVE
	'Carga + Pedido + Cód. Expediç', ; //DESCRICAO
	'Carga + Pedido + Cód. Expedic', ; //DESCSPA
	'Load + Order + Dispatch Cod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D02
//
aAdd( aSIX, { ;
	'D02', ; //INDICE
	'1', ; //ORDEM
	'D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT', ; //CHAVE
	'Cód. Expediç + Carga + Pedido + Prd. Origem + Produto + Lote + Sub-Lot', ; //DESCRICAO
	'Cód. Expedic + Carga + Pedido + Prod. Orig. + Producto + Lote + Sublot', ; //DESCSPA
	'Dispatch Cd + Load + Order + Origin Prd + Product + Lot + Sub-lot', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D02', ; //INDICE
	'2', ; //ORDEM
	'D02_FILIAL+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT+D02_CODEXP', ; //CHAVE
	'Carga + Pedido + Prd. Origem + Produto + Lote + Sub-Lote + Cód. Expedi', ; //DESCRICAO
	'Carga + Pedido + Prod. Orig. + Producto + Lote + Sublote + Cód. Expedi', ; //DESCSPA
	'Load + Order + Origin Prd + Product + Lot + Sub-lot + Dispatch Cd', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D03
//
aAdd( aSIX, { ;
	'D03', ; //INDICE
	'1', ; //ORDEM
	'D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE', ; //CHAVE
	'Cód. Expediç + Carga + Pedido + Op. Embarque', ; //DESCRICAO
	'Cód. Expedic + Carga + Pedido + Op. Embarque', ; //DESCSPA
	'Dispatch Cd + Load + Order + Shipment Op.', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D04
//
aAdd( aSIX, { ;
	'D04', ; //INDICE
	'1', ; //ORDEM
	'D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN', ; //CHAVE
	'Cód. Expediç + Carga + Pedido + Operador + Prd. Origem + Produto + Lot', ; //DESCRICAO
	'Cód. Expedic + Carga + Pedido + Operador + Prod. Origen + Producto + L', ; //DESCSPA
	'Dispatch Cod + Load + Order + Operator + Origin Prod + Product + Lot +', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D04', ; //INDICE
	'2', ; //ORDEM
	'D04_FILIAL+D04_CODOPE+D04_CARGA+D04_PEDIDO+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_ITEM+D04_SEQUEN+D04_CODEXP', ; //CHAVE
	'Operador + Carga + Pedido + Prd. Origem + Produto + Lote + Sub-Lote +', ; //DESCRICAO
	'Operador + Carga + Pedido + Prod. Origen + Producto + Lote + Sublote +', ; //DESCSPA
	'Operator + Load + Order + Origin Prod + Product + Lot + Sub-lot + Item', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D04', ; //INDICE
	'3', ; //ORDEM
	'D04_FILIAL+D04_PEDIDO+D04_ITEM+D04_SEQUEN+D04_PRDORI', ; //CHAVE
	'Pedido + Item + Sequencia + Prd. Origem', ; //DESCRICAO
	'Pedido + Ítem + Secuencia + Prod. Origen', ; //DESCSPA
	'Order + Item + Sequence + Origin Prod', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela CBN
//
aAdd( aSIX, { ;
	'CBN', ; //INDICE
	'1', ; //ORDEM
	'CBN_FILIAL+CBN_DOC+CBN_SERIE+CBN_FORNEC+CBN_LOJA+CBN_ITEM+CBN_PRODU', ; //CHAVE
	'Produto Prin + Sequencial', ; //DESCRICAO
	'Producto Pri + Secuencial', ; //DESCSPA
	'Main Prod + Sequential', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0G
//
aAdd( aSIX, { ;
	'D0G', ; //INDICE
	'1', ; //ORDEM
	'D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA+D0G_IDDCF', ; //CHAVE
	'Produto + Armazém + Sequencial + Documento + Serie + Cod Cli/Forn + Lo', ; //DESCRICAO
	'Producto + Almacén + Secuencial + Documento + Serie + Cód Cli/Prov + T', ; //DESCSPA
	'Product + Warehouse + Sequence + Document + Series + Cust/Supp Cd + Ba', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0G', ; //INDICE
	'2', ; //ORDEM
	'D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_LOTECT+D0G_NUMLOT', ; //CHAVE
	'Produto+Armazém+Lote+Sub-Lote', ; //DESCRICAO
	'Producto + Almacén + Lote + Sublote', ; //DESCSPA
	'Product + Warehouse + Batch + Sub-Batch', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'D0G', ; //INDICE
	'3', ; //ORDEM
	'D0G_FILIAL+D0G_IDDCF', ; //CHAVE
	'Id OS DCF', ; //DESCRICAO
	'Id OS DCF', ; //DESCSPA
	'Id SO DCF', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'N'} ) //SHOWPESQ
//
// Tabela DH1
//
aAdd( aSIX, { ;
	'DH1', ; //INDICE
	'1', ; //ORDEM
	'DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ', ; //CHAVE
	'Número Sequencial', ; //DESCRICAO
	'Numero Secuencia', ; //DESCSPA
	'Sequential Number', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
aAdd( aSIX, { ;
	'DH1', ; //INDICE
	'2', ; //ORDEM
	'DH1_FILIAL+DH1_DOC+DH1_NUMSEQ', ; //CHAVE
	'Número Sequencial', ; //DESCRICAO
	'Numero Secuencia', ; //DESCSPA
	'Sequential Number', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
//
// Tabela D0H
//
aAdd( aSIX, { ;
	'D0H', ; //INDICE
	'1', ; //ORDEM
	'D0H_FILIAL+D0H_CODEXP+D0H_IDDCF', ; //CHAVE
	'Cod. Expedic. + Seq. Ident.', ; //DESCRICAO
	'Cód. Expedic + Sec. Ident.', ; //DESCSPA
	'Dispatch Cd + Ident Seq', ; //DESCENG
	'S', ; //PROPRI
	'', ; //F3
	'', ; //NICKNAME
	'S'} ) //SHOWPESQ
	//
	// Tabela D0I
	//
	aAdd( aSIX, { ;
		'D0I', ; //INDICE
		'1', ; //ORDEM
		'D0I_FILIAL+D0I_CODMNT+D0I_IDDCF', ; //CHAVE
		'Mnt. Volume + Seq. Ident.', ; //DESCRICAO
		'Mnt. Volume + Seq. Ident.', ; //DESCSPA
		'Mnt. Volume + Ident Seq', ; //DESCENG
		'S', ; //PROPRI
		'', ; //F3
		'', ; //NICKNAME
		'S'} ) //SHOWPESQ
	//
	// Tabela D0J
	//
	aAdd( aSIX, { ;
		'D0J', ; //INDICE
		'1', ; //ORDEM
		'D0J_FILIAL+D0J_CODDIS+D0J_IDDCF', ; //CHAVE
		'Dist. Separacao + Seq. Ident.', ; //DESCRICAO
		'Dist. Separa + Sec. Ident.', ; //DESCSPA
		'Sep Distr + Ident Seq', ; //DESCENG
		'S', ; //PROPRI
		'', ; //F3
		'', ; //NICKNAME
		'S'} ) //SHOWPESQ	
	//
	// Tabela D0K
	//
	aAdd( aSIX, { ;
		'D0K', ; //INDICE
		'1', ; //ORDEM
		'D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD+D0K_ITEM', ; //CHAVE
		'Recebimento + Documento + Serie + Forn/Cliente + Loja + Produto + Item NF', ; //DESCRICAO
		'Recepcion + Documento + Serie + Prov/Cliente + Tienda + Producto + Item Factura', ; //DESCSPA
		'Receiving + Document + Series + Sup/Cust + Store + Product + NF Item', ; //DESCENG
		'S', ; //PROPRI
		'', ; //F3
		'', ; //NICKNAME
		'S'} ) //SHOWPESQ	
	
	aAdd( aSIX, { ;
		'D0K', ; //INDICE
		'2', ; //ORDEM
		'D0K_FILIAL+D0K_DOC+D0K_EMBARQ+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD', ; //CHAVE
		'Documento + Recebimento + Serie + Forn/Cliente + Loja + Produto', ; //DESCRICAO
		'Documento + Recepcion + Serie + Prov/Cliente + Tienda + Producto ', ; //DESCSPA
		'Document + Receiving + Series + Sup/Cust + Store + Product ', ; //DESCENG
		'S', ; //PROPRI
		'', ; //F3
		'', ; //NICKNAME
		'S'} ) //SHOWPESQ	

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
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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

aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
             "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
             "X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
             "X6_PYME"   }
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSNEW', ; //X6_VAR
	'L', ; //X6_TIPO
	'Utiliza novo conceito WMS (Movimentações e Estoque', ; //X6_DESCRIC
	'Utiliza nuevo concepto WMS (Movimientos y Stock', ; //X6_DSCSPA
	'Use new WMS concept (Transactions and', ; //X6_DSCENG
	'por Endereço)', ; //X6_DESC1
	'por Direccion)', ; //X6_DSCSPA1
	'Stock by Address)', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'.F.', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSDPCA', ; //X6_VAR
	'C', ; //X6_TIPO
	'Distribuição automática pedido de compra (0-Não   ', ; //X6_DESCRIC
	'Distribuc. Automática pedido de compra (0-No', ; //X6_DSCSPA
	'Automatic distribution purchase order (0-Not use', ; //X6_DSCENG
	'utiliza;1-Direta;2-Proporcional ;3-Unidade'	, ; //X6_DESC1
	'utiliza;1-Directa;2-Proporcional ;3-Unidad', ; //X6_DSCSPA1
	';1-Direct;2-Proportional ;3-Industrial', ; //X6_DSCENG1
	'Industrial + proporcional)                        '	, ; //X6_DESC2
	'Industrial + proporcional)', ; //X6_DSCSPA2
	'+ proportional)', ; //X6_DSCENG2
	'0', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSBLQE', ; //X6_VAR
	'L', ; //X6_TIPO
	'Bloqueia saldo ate encerramento do endereçamento? ', ; //X6_DESCRIC
	'¿Bloquea saldo hasta cierre de la ubicación?', ; //X6_DSCSPA
	'Block balance until addressing closing?', ; //X6_DSCENG
	'', ; //X6_DESC1
	'', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'.T.', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSLCEX', ; //X6_VAR
	'C', ; //X6_TIPO
	'Local para itens com divergências de excesso na', ; //X6_DESCRIC
	'Lugar para items con divergencias de exceso en la', ; //X6_DSCSPA
	'Location for items with excess of divergence when', ; //X6_DSCENG
	'conferência de recebimento.', ; //X6_DESC1
	'verificacion de la recepcipon.', ; //X6_DSCSPA1
	'checking receiving.', ; //X6_DSCENG1
	'Deve ser diferente do MV_WMSLCFT', ; //X6_DESC2
	'Debe ser diferente del MV_WMSLCFT', ; //X6_DSCSPA2
	'Must be different from MV_WMSLCFT', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSLCFT', ; //X6_VAR
	'C', ; //X6_TIPO
	'Local para itens com divergências de falta na', ; //X6_DESCRIC
	'Lugar para items con divergencias de falta en la', ; //X6_DSCSPA
	'Location for items with lack of divergence when', ; //X6_DSCENG
	'conferência de recebimento.', ; //X6_DESC1
	'verificacion de la recepcion.', ; //X6_DSCSPA1
	'checking receiving.', ; //X6_DSCENG1
	'Deve ser diferente do MV_WMSLCEX', ; //X6_DESC2
	'Debe ser diferente del MV_WMSLCEX', ; //X6_DSCSPA2
	'Must be different from MV_WMSLCEX', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSENFT', ; //X6_VAR
	'C', ; //X6_TIPO
	'Endereço para itens com divergência de falta na', ; //X6_DESCRIC
	'Ubicación para ítems con divergencia de falta en', ; //X6_DSCSPA
	'Address for items with divergency of absence in', ; //X6_DSCENG
	'conferência de recebimento.', ; //X6_DESC1
	'la verificación de recepción.', ; //X6_DSCSPA1
	'verification of receipt.', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSTMEX', ; //X6_VAR
	'C', ; //X6_TIPO
	'Tipo de movimentação para atualizações de estoque', ; //X6_DESCRIC
	'Tipo de movimiento para actualizaciones de stock', ; //X6_DSCSPA
	'Type of movement for updating of stock', ; //X6_DSCENG
	'que serão geradas a partir de divergências de', ; //X6_DESC1
	'que se generarán a partir de divergencias de', ; //X6_DSCSPA1
	'generated from divergencies', ; //X6_DSCENG1
	'excesso na conferência de recebimento.', ; //X6_DESC2
	'exceso en la verificación de recepción.', ; //X6_DSCSPA2
	'of excess in verification of receipt.', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSSREX', ; //X6_VAR
	'C', ; //X6_TIPO
	'Servico para itens com divergencia de excesso na', ; //X6_DESCRIC
	'Serv. p/Ítems con divergencia de exceso en la', ; //X6_DSCSPA
	'Service for items with divergence of excess in', ; //X6_DSCENG
	'conferencia de recebimento.', ; //X6_DESC1
	'verificación de recepción.', ; //X6_DSCSPA1
	'verification of receipt.', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSROA', ; //X6_VAR
	'L', ; //X6_TIPO
	'Utiliza sequencia automático romaneio de embarque', ; //X6_DESCRIC
	'Utiliza Sec. Automática de lista de embarque', ; //X6_DSCSPA
	'Use automatic sequence shipment packing list', ; //X6_DSCENG
	'', ; //X6_DESC1
	'', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'.F.', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSROM', ; //X6_VAR
	'C', ; //X6_TIPO
	'Geracao automatica do codigo do romaneio de embarq', ; //X6_DESCRIC
	'Gener. Automática del Cód. de lista de embar', ; //X6_DSCSPA
	'Automatic generation of shipment packing list code', ; //X6_DSCENG
	'ue', ; //X6_DESC1
	'que', ; //X6_DSCSPA1
	'.', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'00000000', ; //X6_CONTEUD
	'00000000', ; //X6_CONTSPA
	'00000000', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	'S'} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSCRD', ; //X6_VAR
	'L', ; //X6_TIPO
	'Integra conferência de recebimento de múltiplos do', ; //X6_DESCRIC
	'Integra verificación de recepción de múltiples', ; //X6_DSCSPA
	'Integrating verification of receipt of multiples', ; //X6_DSCENG
	'cumentos WMS.', ; //X6_DESC1
	'documentos WMS.', ; //X6_DSCSPA1
	'WMS documents.', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'.F.', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSRRCL', ; //X6_VAR
	'C', ; //X6_TIPO
	'Restringir romaneio para receber apenas volumes co', ; //X6_DESCRIC
	'Restr. Lta. Embarq. p/recibir solo volúmenes con', ; //X6_DSCSPA
	'Restrict packing list to receive only volumes with', ; //X6_DSCENG
	'm o mesmo cliente e loja 0=Não Valida;1=Validar An', ; //X6_DESC1
	'el mismo cliente y Tda 0=No valida;1=Validar Ant.', ; //X6_DSCSPA1
	'the same customer and store 0=Not Validate; 1=Vali', ; //X6_DSCENG1
	't Faturamento;2=Validar Pos Faturamento;3=Ambos', ; //X6_DESC2
	'Facturación;2=Validar Post Facturación;3=Ambos', ; //X6_DSCSPA2
	't Invoicing;2=Validate Pos Invoicing;3=Both', ; //X6_DSCENG2
	'0', ; //X6_CONTEUD
	'0', ; //X6_CONTSPA
	'0', ; //X6_CONTENG
	'', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME

aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSFUNC', ; //X6_VAR
	'L', ; //X6_TIPO
	'Solicita a função do recurso na convocação', ; //X6_DESCRIC
	'Solicita función del recurso en convocación', ; //X6_DSCSPA
	'Request role of resource in call', ; //X6_DSCENG
	'', ; //X6_DESC1
	'', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'.F.', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME	
	
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSTMRE', ; //X6_VAR
	'C', ; //X6_TIPO
	'Tipo de movimentação de retirada do armazém atual ', ; //X6_DESCRIC
	'Tipo de movimiento de retirada de almacén actual', ; //X6_DSCSPA
	'', ; //X6_DSCENG
	'para a conferência de recebimento com divergência', ; //X6_DESC1
	'para verificación de recepción con divergencia', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME

aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSTMFT', ; //X6_VAR
	'C', ; //X6_TIPO
	'Tipo de movimentação de falta para a conferência  ', ; //X6_DESCRIC
	'Tipo de movimiento de falta para verificación', ; //X6_DSCSPA
	'', ; //X6_DSCENG
	'de recebimento com divergência', ; //X6_DESC1
	'de recepción con divergencia', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME

aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSSRFT', ; //X6_VAR
	'C', ; //X6_TIPO
	'Serviço de falta para a movimentação SD3 na confer', ; //X6_DESCRIC
	'Servicio de falta para movimiento SD3 en la', ; //X6_DSCSPA
	'', ; //X6_DSCENG
	'ência de recebimento com divergência', ; //X6_DESC1
	'verificación de recepción con divergencia', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME
	
aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSSRRE', ; //X6_VAR
	'C', ; //X6_TIPO
	'Serviço para a movimentação de retirada do armazém', ; //X6_DESCRIC
	'Servicio para movimiento retiro de almacén', ; //X6_DSCSPA
	'', ; //X6_DSCENG
	' atual, utilizado na conferência de recebimento.', ; //X6_DESC1
	' actual, utilizado en verificación de recepción.', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME

aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSENEX', ; //X6_VAR
	'C', ; //X6_TIPO
	'Endereço de excesso da conferência de recebimento', ; //X6_DESCRIC
	'Endereço de excesso da conferência de recebimento', ; //X6_DSCSPA
	'Endereço de excesso da conferência de recebimento', ; //X6_DSCENG
	'', ; //X6_DESC1
	'', ; //X6_DSCSPA1
	'', ; //X6_DSCENG1
	'', ; //X6_DESC2
	'', ; //X6_DSCSPA2
	'', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME	

aAdd( aSX6, { ;
	'  ', ; //X6_FIL
	'MV_WMSVLEP', ; //X6_VAR
	'N', ; //X6_TIPO
	'Não valida status DCF no estorno da Liberação do ', ; //X6_DESCRIC
	'Não valida status DCF no estorno da Liberação do ', ; //X6_DSCSPA
	'Não valida status DCF no estorno da Liberação do ', ; //X6_DSCENG
	'Pedido SC9. 0 ou 1=Não Utiliza;2=Estorna sem conf', ; //X6_DESC1
	'Pedido SC9. 0 ou 1=Não Utiliza;2=Estorna sem conf', ; //X6_DSCSPA1
	'Pedido SC9. 0 ou 1=Não Utiliza;2=Estorna sem conf', ; //X6_DSCENG1
	'irmação;3=Estona com confirmação', ; //X6_DESC2
	'irmação;3=Estona com confirmação', ; //X6_DSCSPA2
	'irmação;3=Estona com confirmação', ; //X6_DSCENG2
	'', ; //X6_CONTEUD
	'', ; //X6_CONTSPA
	'', ; //X6_CONTENG
	'S', ; //X6_PROPRI
	'', ; //X6_VALID
	'', ; //X6_INIT
	'', ; //X6_DEFPOR
	'', ; //X6_DEFSPA
	'', ; //X6_DEFENG
	''} ) //X6_PYME	
	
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
	Else
		lContinua := .T.
		lReclock  := .F.
		AutoGrLog( "Foi alterado o parâmetro " + aSX6[nI][1] + aSX6[nI][2])
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				// Se o parâmetro já existe, não altera o conteúdo
				If (!lReclock .And. ("X6_CONTEUD" $ aEstrut[nJ]))
					Loop
				EndIf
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
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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
Local aDelSX7   := {}

AutoGrLog( "Ínicio da Atualização" + " SX7" + CRLF )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }
//
// Campo D07_PRODUT
//
aAdd( aSX7, { ;
	'D07_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D07_DPROD', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D07_PRODUT', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D08_PRODUT
//
aAdd( aSX7, { ;
	'D08_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D08_DPROD', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	"xFilial('SB1')+M->D08_PRODUT", ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D09_PRODUT
//
aAdd( aSX7, { ;
	'D09_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D09_DPROD', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D09_PRODUT', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D11_PRDCMP
//
aAdd( aSX7, { ;
	'D11_PRDCMP', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D11_DPCOMP', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D11_PRDCMP', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	'INCLUI'} ) //X7_CONDIC
//
// Campo D11_PRDORI
//
aAdd( aSX7, { ;
	'D11_PRDORI', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D11_DPRDOR', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D11_PRDORI', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	'INCLUI'} ) //X7_CONDIC
//
// Campo D0A_PRODUT
//
aAdd( aSX7, { ;
	'D0A_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D0A_DESC', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D0A_PRODUT', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D0B_PRODUT
//
aAdd( aSX7, { ;
	'D0B_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D0B_DESC', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D0B_PRODUT', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D0C_PRODUT
//
aAdd( aSX7, { ;
	'D0C_PRODUT', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'SB1->B1_DESC', ; //X7_REGRA
	'D0C_DESC', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SB1', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SB1")+M->D0C_PRODUT', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Campo D1_OPER
//
aAdd( aSX7, { ;
	'D1_OPER', ; //X7_CAMPO
	'003', ; //X7_SEQUENC
	'A103CAT83()', ; //X7_REGRA
	'D1_CODLAN', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'N', ; //X7_SEEK
	'', ; //X7_ALIAS
	0, ; //X7_ORDEM
	'', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC

//
// Campo D07_PRODUT
//
aAdd( aSX7, { ;
	'DC5_OPERAC', ; //X7_CAMPO
	'001', ; //X7_SEQUENC
	'X5DESCRI()', ; //X7_REGRA
	'DC5_DESOPE', ; //X7_CDOMIN
	'P', ; //X7_TIPO
	'S', ; //X7_SEEK
	'SX5', ; //X7_ALIAS
	1, ; //X7_ORDEM
	'xFilial("SX5")+"LY"+M->DC5_OPERAC', ; //X7_CHAVE
	'S', ; //X7_PROPRI
	''} ) //X7_CONDIC
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

aDelSX7 := {}
aAdd(aDelSX7,{"D1_COD","D1_SERVIC"})
aAdd(aDelSX7,{"D1_COD","D1_ENDER"})
aAdd(aDelSX7,{"D1_COD","D1_TPESTR"})

For nI := 1 To Len( aDelSX7 )
	If SX7->( dbSeek( aDelSX7[nI][1]) )
		Do While SX7->(!Eof()) .And. Alltrim(SX7->X7_CAMPO) == AllTrim(aDelSX7[nI][1])
			If Alltrim(SX7->X7_CDOMIN) == AllTrim(aDelSX7[nI][2])
				RecLock( "SX7", .F. )
				dbDelete()
				SX7->(MsUnLock())
			EndIf
			SX7->(dbSkip())
		EndDo
	EndIf
Next nI

For nI := 1 To Len( aSX7 )
	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )
		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			AutoGrLog( "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
		EndIf

		RecLock( "SX7", .T. )
	Else
		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			AutoGrLog( "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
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

	If SX3->( dbSeek( SX7->X7_CAMPO ) ) .And. SX3->X3_TRIGGER != "S"
		RecLock( "SX3", .F. )
		SX3->X3_TRIGGER := "S"
		MsUnLock()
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
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local aDelSXB   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }
             
aAdd(aDelSXB,{"SBE"})
aAdd(aDelSXB,{"DC5"})

SXB->( dbSetOrder(1) )
For nI := 1 To Len( aDelSXB )
    While SXB->( dbSeek( aDelSXB[nI][1] ) )
        RecLock( "SXB", .F. )
        SXB->( dbDelete() )
        SXB->( msUnlock() )
    EndDo
next nI

//
// Consulta DC6
//
aAdd( aSXB, { ;
	'DC6'					, ; //XB_ALIAS
	'1'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'DB'					, ; //XB_COLUNA
	'Tarefa X Atividade'	, ; //XB_DESCRI
	'Tarea vs. Actividad'	, ; //XB_DESCSPA
	'Task x Activity'		, ; //XB_DESCENG
	'DC6'					, ; //XB_WCONTEM
	'DC6'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'			, ; //XB_ALIAS
	'2'				, ; //XB_TIPO
	'01'			, ; //XB_SEQ
	'01'			, ; //XB_COLUNA
	'Cod. Tarefa'	, ; //XB_DESCRI
	'Cod. Tarea'	, ; //XB_DESCSPA
	'Task Code'		, ; //XB_DESCENG
	''				, ; //XB_WCONTEM
	''				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'			, ; //XB_ALIAS
	'3'				, ; //XB_TIPO
	'01'			, ; //XB_SEQ
	'01'			, ; //XB_COLUNA
	'Cadastra Novo'	, ; //XB_DESCRI
	'Incluye Nuevo'	, ; //XB_DESCSPA
	'Add New'		, ; //XB_DESCENG
	''				, ; //XB_WCONTEM
	'#WMSA080XBI#WMSA080XBV'} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'			, ; //XB_ALIAS
	'4'				, ; //XB_TIPO
	'01'			, ; //XB_SEQ
	'01'			, ; //XB_COLUNA
	'Cod. Tarefa'	, ; //XB_DESCRI
	'Cod. Tarea'	, ; //XB_DESCSPA
	'Task Code'		, ; //XB_DESCENG
	''				, ; //XB_WCONTEM
	'DC6_TAREFA'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'			, ; //XB_ALIAS
	'4'				, ; //XB_TIPO
	'01'			, ; //XB_SEQ
	'02'			, ; //XB_COLUNA
	'Des. Tarefa'	, ; //XB_DESCRI
	'Des. Tarea'	, ; //XB_DESCSPA
	'Task Desc.'	, ; //XB_DESCENG
	''				, ; //XB_WCONTEM
	"Tabela('L2', DC6->DC6_TAREFA, .F.)"} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'			, ; //XB_ALIAS
	'5'				, ; //XB_TIPO
	'01'			, ; //XB_SEQ
	''				, ; //XB_COLUNA
	''				, ; //XB_DESCRI
	''				, ; //XB_DESCSPA
	''				, ; //XB_DESCENG
	''				, ; //XB_WCONTEM
	'DC6->DC6_TAREFA'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC6'				, ; //XB_ALIAS
	'6'					, ; //XB_TIPO
	'01'				, ; //XB_SEQ	
	'01'				, ; //XB_COLUNA
	'Filtra Ordem 01'	, ; //XB_DESCRI
	'Filtra Orden 01'	, ; //XB_DESCSPA
	'Filter Order 01'	, ; //XB_DESCENG
	''					, ; //XB_WCONTEM
	'DC6->DC6_ORDEM == WmsConsDC6()'} ) //XB_CONTEM
//
// Consulta SBELOC
//
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'1', ; //XB_TIPO
	'01', ; //XB_SEQ
	'DB', ; //XB_COLUNA
	'Endereços do Armazém', ; //XB_DESCRI
	'Ubicaciones almacén', ; //XB_DESCSPA
	'Warehouse Address', ; //XB_DESCENG
	'SBE', ; //XB_CONTEM
	'SBE'} ) //XB_WCONTEM
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'2', ; //XB_TIPO
	'01', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Armazém + Endereço', ; //XB_DESCRI
	'Almacén + Ubicación', ; //XB_DESCSPA
	'Warehouse +Address', ; //XB_DESCENG
	'', ; //XB_CONTEM
	''} ) //XB_WCONTEM
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Armazem', ; //XB_DESCRI
	'Almacén', ; //XB_DESCSPA
	'Warehouse', ; //XB_DESCENG
	'BE_LOCAL', ; //XB_CONTEM
	'BE_LOCAL'} ) //XB_WCONTEM
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'02', ; //XB_COLUNA
	'Endereco', ; //XB_DESCRI
	'Ubicacion', ; //XB_DESCSPA
	'Address', ; //XB_DESCENG
	'BE_LOCALIZ', ; //XB_CONTEM
	'BE_LOCALIZ'} ) //XB_WCONTEM
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'5', ; //XB_TIPO
	'01', ; //XB_SEQ
	'', ; //XB_COLUNA
	'', ; //XB_DESCRI
	'', ; //XB_DESCSPA
	'', ; //XB_DESCENG
	'SBE->BE_LOCALIZ', ; //XB_CONTEM
	'SBE->BE_LOCALIZ'} ) //XB_WCONTEM
aAdd( aSXB, { ;
	'SBELOC', ; //XB_ALIAS
	'6', ; //XB_TIPO
	'01', ; //XB_SEQ
	'', ; //XB_COLUNA
	'', ; //XB_DESCRI
	'', ; //XB_DESCSPA
	'', ; //XB_DESCENG
	'SBE->BE_LOCAL == NNR->NNR_CODIGO .And. SBE->BE_ESTFIS $ @#FiltSBELoc()', ; //XB_CONTEM
	''} ) //XB_WCONTEM
//
// Consulta DC2
//
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'1', ; //XB_TIPO
	'01', ; //XB_SEQ
	'DB', ; //XB_COLUNA
	'NORMA DE PALETIZACAO', ; //XB_DESCRI
	'NORMA DE PALLETS', ; //XB_DESCSPA
	'PALLET. NORM', ; //XB_DESCENG
	'DC2', ; //XB_WCONTEM
	'DC2'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'2', ; //XB_TIPO
	'01', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Código Norma', ; //XB_DESCRI
	'Codigo Norma', ; //XB_DESCSPA
	'Norm Code', ; //XB_DESCENG
	'', ; //XB_WCONTEM
	''} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'2', ; //XB_TIPO
	'02', ; //XB_SEQ
	'02', ; //XB_COLUNA
	'Descrição', ; //XB_DESCRI
	'Descripcion', ; //XB_DESCSPA
	'Description', ; //XB_DESCENG
	'', ; //XB_WCONTEM
	''} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'2', ; //XB_TIPO
	'03', ; //XB_SEQ
	'03', ; //XB_COLUNA
	'Unitizador', ; //XB_DESCRI
	'Unitizador', ; //XB_DESCSPA
	'Unitizer', ; //XB_DESCENG
	'', ; //XB_WCONTEM
	''} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'3', ; //XB_TIPO
	'01', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Cadastra Novo', ; //XB_DESCRI
	'Incluye Nuevo', ; //XB_DESCSPA
	'Add New', ; //XB_DESCENG
	'01', ; //XB_WCONTEM
	'01'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Código Norma', ; //XB_DESCRI
	'Codigo Norma', ; //XB_DESCSPA
	'Norm Code', ; //XB_DESCENG
	'DC2_CODNOR', ; //XB_WCONTEM
	'DC2_CODNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'02', ; //XB_COLUNA
	'Descrição', ; //XB_DESCRI
	'Descripcion', ; //XB_DESCSPA
	'Description', ; //XB_DESCENG
	'DC2_DESNOR', ; //XB_WCONTEM
	'DC2_DESNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'03', ; //XB_COLUNA
	'Unitizador', ; //XB_DESCRI
	'Unitizador', ; //XB_DESCSPA
	'Unitizer', ; //XB_DESCENG
	'DC2_CODUNI', ; //XB_WCONTEM
	'DC2_CODUNI'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'01', ; //XB_SEQ
	'04', ; //XB_COLUNA
	'Lastro', ; //XB_DESCRI
	'Lastre', ; //XB_DESCSPA
	'Ballast', ; //XB_DESCENG
	'DC2_LASTRO', ; //XB_WCONTEM
	'DC2_LASTRO'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'02', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Descr. Norma', ; //XB_DESCRI
	'Descr. Norma', ; //XB_DESCSPA
	'Rule Desc.', ; //XB_DESCENG
	'DC2_DESNOR', ; //XB_WCONTEM
	'DC2_DESNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'02', ; //XB_SEQ
	'02', ; //XB_COLUNA
	'Código Norma', ; //XB_DESCRI
	'Codigo Norma', ; //XB_DESCSPA
	'Rule Code', ; //XB_DESCENG
	'DC2_CODNOR', ; //XB_WCONTEM
	'DC2_CODNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'02', ; //XB_SEQ
	'03', ; //XB_COLUNA
	'Unitizador', ; //XB_DESCRI
	'Unitizador', ; //XB_DESCSPA
	'Unitizer', ; //XB_DESCENG
	'DC2_CODUNI', ; //XB_WCONTEM
	'DC2_CODUNI'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'02', ; //XB_SEQ
	'04', ; //XB_COLUNA
	'Lastro', ; //XB_DESCRI
	'Lastre', ; //XB_DESCSPA
	'Ballast', ; //XB_DESCENG
	'DC2_LASTRO', ; //XB_WCONTEM
	'DC2_LASTRO'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'03', ; //XB_SEQ
	'01', ; //XB_COLUNA
	'Unitizador', ; //XB_DESCRI
	'Unitizador', ; //XB_DESCSPA
	'Unitizer', ; //XB_DESCENG
	'DC2_CODUNI', ; //XB_WCONTEM
	'DC2_CODUNI'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'03', ; //XB_SEQ
	'02', ; //XB_COLUNA
	'Código Norma', ; //XB_DESCRI
	'Codigo Norma', ; //XB_DESCSPA
	'Rule Code', ; //XB_DESCENG
	'DC2_CODNOR', ; //XB_WCONTEM
	'DC2_CODNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'03', ; //XB_SEQ
	'03', ; //XB_COLUNA
	'Descr. Norma', ; //XB_DESCRI
	'Descr. Norma', ; //XB_DESCSPA
	'Rule Desc.', ; //XB_DESCENG
	'DC2_DESNOR', ; //XB_WCONTEM
	'DC2_DESNOR'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'4', ; //XB_TIPO
	'03', ; //XB_SEQ
	'04', ; //XB_COLUNA
	'Lastro', ; //XB_DESCRI
	'Lastre', ; //XB_DESCSPA
	'Ballast', ; //XB_DESCENG
	'DC2_LASTRO', ; //XB_WCONTEM
	'DC2_LASTRO'} ) //XB_CONTEM
aAdd( aSXB, { ;
	'DC2', ; //XB_ALIAS
	'5', ; //XB_TIPO
	'01', ; //XB_SEQ
	'', ; //XB_COLUNA
	'', ; //XB_DESCRI
	'', ; //XB_DESCSPA
	'', ; //XB_DESCENG
	'DC2->DC2_CODNOR', ; //XB_WCONTEM
	'DC2->DC2_CODNOR'} ) //XB_CONTEM
//
// Consulta SBE
//
aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'1'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'DB'					, ; //XB_COLUNA
	'Localização Fisica'	, ; //XB_DESCRI
	'Ubicacion Fisica'		, ; //XB_DESCSPA
	'Physical Location'		, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'SBE'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'2'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'01'					, ; //XB_COLUNA
	'Local + Localização'	, ; //XB_DESCRI
	'Deposito + Ubicacion'	, ; //XB_DESCSPA
	'Warehouse + Address'	, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	''						} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'3'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'01'					, ; //XB_COLUNA
	'Cadastra Novo'			, ; //XB_DESCRI
	'Incluye Nuevo'			, ; //XB_DESCSPA
	'Add New'				, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'01'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'4'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'01'					, ; //XB_COLUNA
	'Local'					, ; //XB_DESCRI
	'Deposito'				, ; //XB_DESCSPA
	'Warehouse'				, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'BE_LOCAL'				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'4'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'02'					, ; //XB_COLUNA
	'Localiz.'				, ; //XB_DESCRI
	'Ubicacion'				, ; //XB_DESCSPA
	'Address'				, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'BE_LOCALIZ'			} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'4'						, ; //XB_TIPO
	'02'					, ; //XB_SEQ
	'04'					, ; //XB_COLUNA
	'Localiz.'				, ; //XB_DESCRI
	'Ubicacion'				, ; //XB_DESCSPA
	'Location'				, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'BE_LOCALIZ'			} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBE'					, ; //XB_ALIAS
	'5'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	''						, ; //XB_COLUNA
	''						, ; //XB_DESCRI
	''						, ; //XB_DESCSPA
	''						, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'SBE->BE_LOCALIZ'		} ) //XB_CONTEM
//
// Consulta DC5
//
aAdd( aSXB, { ;
	'DC5'					, ; //XB_ALIAS
	'1'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'DB'					, ; //XB_COLUNA
	'Servico X Tarefa'		, ; //XB_DESCRI
	'Servicio vs. Tarea'	, ; //XB_DESCSPA
	'Service x Task'		, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	'DC5'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'					, ; //XB_ALIAS
	'2'						, ; //XB_TIPO
	'01'					, ; //XB_SEQ
	'01'					, ; //XB_COLUNA
	'Codigo Servico'		, ; //XB_DESCRI
	'Codigo Servicio'		, ; //XB_DESCSPA
	'Service Code'			, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	''						} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'					, ; //XB_ALIAS
	'2'						, ; //XB_TIPO
	'02'					, ; //XB_SEQ
	'02'					, ; //XB_COLUNA
	'Codigo Tarefa'			, ; //XB_DESCRI
	'Codigo Tarea'			, ; //XB_DESCSPA
	'Task Code'				, ; //XB_DESCENG
	''						, ; //XB_WCONTEM
	''						} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'3'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'01'						, ; //XB_COLUNA
	'Cadastra Novo'				, ; //XB_DESCRI
	'Registra Nuevo'			, ; //XB_DESCSPA
	'Add New'					, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'#WMSA070XBI#WMSA070XBV'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'01'						, ; //XB_COLUNA
	'Codigo Servico'			, ; //XB_DESCRI
	'Codigo Servicio'			, ; //XB_DESCSPA
	'Service Code'				, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5_SERVIC'				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'02'						, ; //XB_COLUNA
	'Descricao Servico'			, ; //XB_DESCRI
	'Descripcion Servicio'		, ; //XB_DESCSPA
	'Service Description'		, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	"Tabela('L4', DC5->DC5_SERVIC, .F.)"	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'03'						, ; //XB_COLUNA
	'Codigo Tarefa'				, ; //XB_DESCRI
	'Codigo Tarea'				, ; //XB_DESCSPA
	'Task Code'					, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5_TAREFA'				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'04'						, ; //XB_COLUNA
	'Descricao Tarefa'			, ; //XB_DESCRI
	'Descripcion Tarea'			, ; //XB_DESCSPA
	'Task Description'			, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	"Tabela('L2', DC5->DC5_TAREFA, .F.)"	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'02'						, ; //XB_SEQ
	'01'						, ; //XB_COLUNA
	'Codigo Tarefa'				, ; //XB_DESCRI
	'Codigo Tarea'				, ; //XB_DESCSPA
	'Task Code'					, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5_TAREFA'				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'02'						, ; //XB_SEQ
	'02'						, ; //XB_COLUNA
	'Descricao Tarefa'			, ; //XB_DESCRI
	'Descripcion Tarea'			, ; //XB_DESCSPA
	'Task Description'			, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	"Tabela('L2', DC5->DC5_TAREFA, .F.)"	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'02'						, ; //XB_SEQ
	'03'						, ; //XB_COLUNA
	'Codigo Servico'			, ; //XB_DESCRI
	'Codigo Servicio'			, ; //XB_DESCSPA
	'Service Code'				, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5_SERVIC'				} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'4'							, ; //XB_TIPO
	'02'						, ; //XB_SEQ
	'04'						, ; //XB_COLUNA
	'Descricao Servico'			, ; //XB_DESCRI
	'Descripcion Servicio'		, ; //XB_DESCSPA
	'Service Description'		, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	"Tabela('L4', DC5->DC5_SERVIC, .F.)"} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'5'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	''							, ; //XB_COLUNA
	''							, ; //XB_DESCRI
	''							, ; //XB_DESCSPA
	''							, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5->DC5_SERVIC'			} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DC5'						, ; //XB_ALIAS
	'6'							, ; //XB_TIPO
	'01'						, ; //XB_SEQ
	'01'						, ; //XB_COLUNA
	'Filtra Ordem 01'			, ; //XB_DESCRI
	'Filtra Orden 01'			, ; //XB_DESCSPA
	'Filter Order 01'			, ; //XB_DESCENG
	''							, ; //XB_WCONTEM
	'DC5->DC5_ORDEM == WmsConsDC5()'	} ) //XB_CONTEM
 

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
				If FieldPos( aEstrut[nJ] ) > 0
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
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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
             "X1_IDFIL"  }
//
// Perguntas WMSA325
//
aAdd( aSX1, { ;
	'WMSA325', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Distribuição De?', ; //X1_PERGUNT
	'¿De Distribucion?', ; //X1_PERSPA
	'Distribution From?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA32501.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA325', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Distribuição Até?', ; //X1_PERGUNT
	'¿A Distribucion?', ; //X1_PERSPA
	'Distribution To?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA32502.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA325', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Data Geração De?', ; //X1_PERGUNT
	'¿De Fecha Generacion?', ; //X1_PERSPA
	'Generation Date From?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA32503.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA325', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Data Geração Até?', ; //X1_PERGUNT
	'¿A  Fecha Generacion?', ; //X1_PERSPA
	'Generation Date To?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20490101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA32504.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA325', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Situação Distribuição?', ; //X1_PERGUNT
	'¿Situacion Distribucion?', ; //X1_PERSPA
	'Distribution Status?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'Aberta', ; //X1_DEF01
	'Abierta', ; //X1_DEFSPA1
	'Open', ; //X1_DEFENG1
	'1', ; //X1_CNT01
	'', ; //X1_VAR02
	'Distribuída', ; //X1_DEF02
	'Distribuida', ; //X1_DEFSPA2
	'Distributed', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Cancelada', ; //X1_DEF03
	'Anulada', ; //X1_DEFSPA3
	'Canceled', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Todos', ; //X1_DEF04
	'Todos', ; //X1_DEFSPA4
	'All', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA32505.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA3251
//
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém?', ; //X1_PERGUNT
	'¿De Almacen?', ; //X1_PERSPA
	'Warehouse From?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'01', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325109.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Documento De?', ; //X1_PERGUNT
	'¿De Documento?', ; //X1_PERSPA
	'Document From?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	9, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325101.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Documento Até?', ; //X1_PERGUNT
	'¿A  Documento?', ; //X1_PERSPA
	'Document To?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	9, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325102.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Fornecedor De?', ; //X1_PERGUNT
	'¿De Proveedor?', ; //X1_PERSPA
	'Supplier From?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCPO("SA2")', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SA2', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325103.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Fornecedor Até?', ; //X1_PERGUNT
	'¿A Proveedor?', ; //X1_PERSPA
	'Supplier To?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SA2', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325104.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Loja De?', ; //X1_PERGUNT
	'¿De Tienda?', ; //X1_PERSPA
	'Store From?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325105.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Loja Até?', ; //X1_PERGUNT
	'¿A Tienda?', ; //X1_PERSPA
	'Store To?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325106.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Data Emissão De?', ; //X1_PERGUNT
	'¿De Fecha de Emision?', ; //X1_PERSPA
	'Issue Date From?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325107.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Data Emissão Até?', ; //X1_PERGUNT
	'¿A Fecha de Emision?', ; //X1_PERSPA
	'Issue Date To?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20490101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325108.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Pedido de Compra De?', ; //X1_PERGUNT
	'¿De pedido de compra ?', ; //X1_PERSPA
	'Purchase Order From ?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Pedido de Compra Até?', ; //X1_PERGUNT
	'¿A pedido de compra ?', ; //X1_PERSPA
	'Purchase Order To ?', ; //X1_PERENG
	'MV_CHB', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Iif(MV_PAR10=="1",NaoVazio(),.T.)', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3251', ; //X1_GRUPO
	'12', ; //X1_ORDEM
	'Restringir Pedido de Compra?', ; //X1_PERGUNT
	'¿Restringir pedido de compra ?', ; //X1_PERSPA
	'Restrict Purchase Order ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR12', ; //X1_VAR01
	'Sim', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Nao', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA3252
//
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém', ; //X1_PERGUNT
	'¿De Almacen?', ; //X1_PERSPA
	'Warehouse From?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'01', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325209.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Pedido De?', ; //X1_PERGUNT
	'¿De Pedido?', ; //X1_PERSPA
	'Order From?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325201.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Pedido Até?', ; //X1_PERGUNT
	'¿A Pedido?', ; //X1_PERSPA
	'Order To?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325202.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Cliente De?', ; //X1_PERGUNT
	'¿De Cliente?', ; //X1_PERSPA
	'Customer From?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCPO("SA1")', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SA1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325203.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Cliente Até?', ; //X1_PERGUNT
	'¿A Cliente?', ; //X1_PERSPA
	'Customer To?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SA1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325204.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Loja De?', ; //X1_PERGUNT
	'¿De Tienda?', ; //X1_PERSPA
	'Store From?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325205.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Loja Até?', ; //X1_PERGUNT
	'¿A Tienda?', ; //X1_PERSPA
	'Store To?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325206.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Data Liberação De?', ; //X1_PERGUNT
	'¿De Fecha Autorizacion?', ; //X1_PERSPA
	'Release Date From?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325207.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA3252', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Data Liberação Até?', ; //X1_PERGUNT
	'¿A Fecha Autorizacion?', ; //X1_PERSPA
	'Release Date To?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20490101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.DLGA325208.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA225
//
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product From ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product To ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Endereço De?', ; //X1_PERGUNT
	'¿De ubicación ?', ; //X1_PERSPA
	'Address From ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA225', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Endereço Até?', ; //X1_PERGUNT
	'¿A ubicación ?', ; //X1_PERSPA
	'Address To ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSC015
//
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCPO("SB1")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product To ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Filial De?', ; //X1_PERGUNT
	'¿De sucursal ?', ; //X1_PERSPA
	'Branch From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC015', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Filial Até?', ; //X1_PERGUNT
	'¿A sucursal ?', ; //X1_PERSPA
	'Branch To ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA510
//
aAdd( aSX1, { ;
	'WMSA510', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém?', ; //X1_PERGUNT
	'¿Almacén ?', ; //X1_PERSPA
	'Warehouse ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'01', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA510', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto?', ; //X1_PERGUNT
	'¿Producto ?', ; //X1_PERSPA
	'Product ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("SB1")', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'004', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA510', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Lote?', ; //X1_PERGUNT
	'¿Lote ?', ; //X1_PERSPA
	'Batch ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA510', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Sub-Lote?', ; //X1_PERGUNT
	'¿Sublote ?', ; //X1_PERSPA
	'Sub-Batch ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA510', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Operação?', ; //X1_PERGUNT
	'¿Operación ?', ; //X1_PERSPA
	'Operation ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	2, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'Montagem', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Desmontagem', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL

//
// Perguntas WMSA520
//
aAdd( aSX1, { ;
	'WMSA520', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém?', ; //X1_PERGUNT
	'¿Almacen?', ; //X1_PERSPA
	'Warehouse?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'01', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA520', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto?', ; //X1_PERGUNT
	'¿Producto ?', ; //X1_PERSPA
	'Product ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("SB1")', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'004', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA520', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Lote?', ; //X1_PERGUNT
	'¿Lote ?', ; //X1_PERSPA
	'Batch ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA520', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Sub-Lote?', ; //X1_PERGUNT
	'¿Sublote ?', ; //X1_PERSPA
	'Sub-Batch ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA520', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Operação?', ; //X1_PERGUNT
	'¿Operación ?', ; //X1_PERSPA
	'Operation ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	2, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'Montagem', ; //X1_DEF01
	'Montaje', ; //X1_DEFSPA1
	'Assembly', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Desmontagem', ; //X1_DEF02
	'Desmontaje', ; //X1_DEFSPA2
	'Disassembly', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL

//
// Perguntas WMSA530
//
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém?', ; //X1_PERGUNT
	'¿Almacen?', ; //X1_PERSPA
	'Warehouse?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto?', ; //X1_PERGUNT
	'¿Producto ?', ; //X1_PERSPA
	'Product ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio() .And. ExistCPO("SB1")', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Lote?', ; //X1_PERGUNT
	'¿Lote ?', ; //X1_PERSPA
	'Batch ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Sub-Lote?', ; //X1_PERGUNT
	'¿Sublote ?', ; //X1_PERSPA
	'Sub-Batch ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'@!', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Endereço de?', ; //X1_PERGUNT
	'¿De ubicación ?', ; //X1_PERSPA
	'Address from ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA530', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Endereço até?', ; //X1_PERGUNT
	'¿A ubicación ?', ; //X1_PERSPA
	'Address to ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA421
//
aAdd( aSX1, { ;
	'WMSA421', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Carga De?', ; //X1_PERGUNT
	'¿De carga ?', ; //X1_PERSPA
	'Load From ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DAK', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA421', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Carga Até?', ; //X1_PERGUNT
	'¿A carga ?', ; //X1_PERSPA
	'Load To ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DAK', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA421', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Data Geracao De?', ; //X1_PERGUNT
	'¿De fecha de generación ?', ; //X1_PERSPA
	'Generation Date From ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA421', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Data Geracao Até?', ; //X1_PERGUNT
	'¿A fecha de generación ?', ; //X1_PERSPA
	'Generation Date To ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA421', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Refresh Autom.Tela?', ; //X1_PERGUNT
	'¿Refresh Autom.Pantalla ?', ; //X1_PERSPA
	'Refresh Autom Screen ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	2, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1º Reg', ; //X1_DEFSPA1
	'Refresh 1s Rec', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Últ.Reg', ; //X1_DEFSPA2
	'Refresh Lst Rec', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh No.Reg.', ; //X1_DEF03
	'Refresh Nº Reg.', ; //X1_DEFSPA3
	'Refresh Same R', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA410
//
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'De Carga ?', ; //X1_PERGUNT
	'¿De Carga ?', ; //X1_PERSPA
	'From Cargo ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par01) .Or. ExistCpo("DAK")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41001.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Ate Carga ?', ; //X1_PERGUNT
	'¿A Carga ?', ; //X1_PERSPA
	'To Cargo ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41002.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'De Pedido ?', ; //X1_PERGUNT
	'¿De Pedido ?', ; //X1_PERSPA
	'From Order ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par03) .Or. ExistCpo("SC5")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41003.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Ate Pedido ?', ; //X1_PERGUNT
	'¿A Pedido ?', ; //X1_PERSPA
	'To Order ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41004.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'De Data Liberacao ?', ; //X1_PERGUNT
	'¿De Fecha Liberacion ?', ; //X1_PERSPA
	'From Release Date ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41005.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Ate Data Liberacao ?', ; //X1_PERGUNT
	'¿A Fecha Liberacion ?', ; //X1_PERSPA
	'To Release Date ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41006.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Filtrar Pedido?', ; //X1_PERGUNT
	'¿Filtrar pedido ?', ; //X1_PERSPA
	'Filter Order ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'Não Faturados', ; //X1_DEF01
	'Não Faturados', ; //X1_DEFSPA1
	'Não Faturados', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Faturados', ; //X1_DEF02
	'Faturados', ; //X1_DEFSPA2
	'Faturados', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Ambos', ; //X1_DEF03
	'Ambos', ; //X1_DEFSPA3
	'Ambos', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL	
aAdd( aSX1, { ;
	'WMSA410', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Atualiza Autom.Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Update Autom Screen ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1o Reg', ; //X1_DEFSPA1
	'Refresh 1st Re', ; //X1_DEFENG1
	'3', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Ult.Reg', ; //X1_DEFSPA2
	'Refresh Last Re', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'Refresh Mismo R', ; //X1_DEFSPA3
	'Refresh Same R', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA430
//
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto?', ; //X1_PERSPA
	'Product From?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCpo("SB1")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43001.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto?', ; //X1_PERSPA
	'Product To?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFSPA1
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43002.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Zona de Armazenagem?', ; //X1_PERGUNT
	'¿Zona de almacenaje?', ; //X1_PERSPA
	'Storage Zone?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio() .And. ExistCpo("DC4")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'000001', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC4', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43003.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Armazém?', ; //X1_PERGUNT
	'¿Almacen?', ; //X1_PERSPA
	'Warehouse?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio() .And. ExistCpo("NNR")', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'01', ; //X1_DEFSPA1
	'01', ; //X1_DEFENG1
	'01', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43004.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Endereço De?', ; //X1_PERGUNT
	'¿De direccion?', ; //X1_PERSPA
	'Address From?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43005.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA430', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Endereço Até?', ; //X1_PERGUNT
	'¿A direccion?', ; //X1_PERSPA
	'Address To?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFSPA1
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA43006.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSR450
//
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par01) .Or. ExistCpo("SB1")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'.WMSR45001.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product To ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'.WMSR45002.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Endereco De?', ; //X1_PERGUNT
	'¿De ubicación ?', ; //X1_PERSPA
	'Address From ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45003.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Endereco Até?', ; //X1_PERGUNT
	'¿A ubicación ?', ; //X1_PERSPA
	'Address To ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45004.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par05) .Or. ExistCpo("NNR")', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'.WMSR45005.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'.WMSR45006.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Estrutura De?', ; //X1_PERGUNT
	'¿De estructura ?', ; //X1_PERSPA
	'Structure From ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par07) .Or. ExistCpo("DC8")', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45007.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Estrutura Até?', ; //X1_PERGUNT
	'¿A estructura ?', ; //X1_PERSPA
	'Structure To ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45008.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Período De?', ; //X1_PERGUNT
	'¿De período ?', ; //X1_PERSPA
	'Period From ?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20000101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45009.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Período Até?', ; //X1_PERGUNT
	'¿A período ?', ; //X1_PERSPA
	'Period To ?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20401212', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45010.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR450', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Classificação?', ; //X1_PERGUNT
	'¿Clasificación ?', ; //X1_PERSPA
	'Classification ?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'Ent.Qtd. Prod.', ; //X1_DEF01
	'Ent.Cant. Prod.', ; //X1_DEFSPA1
	'Infl Qty Prod', ; //X1_DEFENG1
	'1'	, ; //X1_CNT01
	'', ; //X1_VAR02
	'Ent.Qtd.Mov.', ; //X1_DEF02
	'Ent.Cant.Mov.', ; //X1_DEFSPA2
	'Infl Qty Prod', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Sai.Qtd.Prod.', ; //X1_DEF03
	'Sal.Cant.Prod.', ; //X1_DEFSPA3
	'Outf Qty Prod', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sai.Qtd.Mov.', ; //X1_DEF04
	'Sal.Cant.Mov.', ; //X1_DEFSPA4
	'Outf Qty Movem', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45011.', ; //X1_HELP
	'9'	, ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSR451
//
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par01) .Or. ExistCpo("SB1")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'.WMSR45101.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product To ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'.WMSR45102.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Endereco De?', ; //X1_PERGUNT
	'¿De ubicación ?', ; //X1_PERSPA
	'Address From ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45103.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Endereco Até?', ; //X1_PERGUNT
	'¿A ubicación ?', ; //X1_PERSPA
	'Address To ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45104.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par05) .Or. ExistCpo("NNR")', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'.WMSR45105.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'.WMSR45106.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Estrutura De?', ; //X1_PERGUNT
	'¿De estructura ?', ; //X1_PERSPA
	'Structure From ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par07) .Or. ExistCpo("DC8")', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45107.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Estrutura Até?', ; //X1_PERGUNT
	'¿A estructura ?', ; //X1_PERSPA
	'Structure To ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45108.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Período De?', ; //X1_PERGUNT
	'¿De período ?', ; //X1_PERSPA
	'Period From ?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20000101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45109.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Período Até?', ; //X1_PERGUNT
	'¿A período ?', ; //X1_PERSPA
	'Period To ?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20401212', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45110.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR451', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Classificação?', ; //X1_PERGUNT
	'¿Clasificación ?', ; //X1_PERSPA
	'Classification ?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'Ent.Qtd. Prod.', ; //X1_DEF01
	'Ent.Cant. Prod.', ; //X1_DEFSPA1
	'Infl Qty Prod', ; //X1_DEFENG1
	'1'	, ; //X1_CNT01
	'', ; //X1_VAR02
	'Ent.Qtd.Mov.', ; //X1_DEF02
	'Ent.Cant.Mov.', ; //X1_DEFSPA2
	'Infl Qty Prod', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Sai.Qtd.Prod.', ; //X1_DEF03
	'Sal.Cant.Prod.', ; //X1_DEFSPA3
	'Outf Qty Prod', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sai.Qtd.Mov.', ; //X1_DEF04
	'Sal.Cant.Mov.', ; //X1_DEFSPA4
	'Outf Qty Movem', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSR45111.', ; //X1_HELP
	'9'	, ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSR456
//
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazem De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'S', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Armazem Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'S', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product From ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'S', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product To ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'S', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Lote De?', ; //X1_PERGUNT
	'¿De lote ?', ; //X1_PERSPA
	'Batch From ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SD5', ; //X1_F3
	'S', ; //X1_PYME
	'068', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Lote Até?', ; //X1_PERGUNT
	'¿A lote ?', ; //X1_PERSPA
	'Batch To ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SD5', ; //X1_F3
	'S', ; //X1_PYME
	'068', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Sub-Lote De?', ; //X1_PERGUNT
	'¿De sublote ?', ; //X1_PERSPA
	'Sub-Batch From ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'BLS', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Sub-Lote Até?', ; //X1_PERGUNT
	'¿A sublote ?', ; //X1_PERSPA
	'Sub-Batch To ?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'BLS', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Data De?', ; //X1_PERGUNT
	'¿De fecha ?', ; //X1_PERSPA
	'Date From ?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Data Até?', ; //X1_PERGUNT
	'¿A fecha ?', ; //X1_PERSPA
	'Date To ?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20490101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Endereco De?', ; //X1_PERGUNT
	'¿De ubicación ?', ; //X1_PERSPA
	'Address From ?', ; //X1_PERENG
	'MV_CHB', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'12', ; //X1_ORDEM
	'Endereco Até?', ; //X1_PERGUNT
	'¿A ubicación ?', ; //X1_PERSPA
	'Address To ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR12', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'13', ; //X1_ORDEM
	'Num Serie De?', ; //X1_PERGUNT
	'¿De número de serie ?', ; //X1_PERSPA
	'Series Number From ?', ; //X1_PERENG
	'MV_CHD', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	20, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR13', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'14', ; //X1_ORDEM
	'Num Serie Até?', ; //X1_PERGUNT
	'¿A número de serie ?', ; //X1_PERSPA
	'Series Number To ?', ; //X1_PERENG
	'MV_CHE', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	20, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR14', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'15', ; //X1_ORDEM
	'Exibe Quantidades em qual UM?', ; //X1_PERGUNT
	'¿Muestra cantidades en UM ?', ; //X1_PERSPA
	'Displays Qty in which UM ?', ; //X1_PERENG
	'MV_CHF', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR15', ; //X1_VAR01
	'1a UM', ; //X1_DEF01
	'1a UM', ; //X1_DEFSPA1
	'1st UM', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'2a UM', ; //X1_DEF02
	'2a UM', ; //X1_DEFSPA2
	'2nd UM', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456', ; //X1_GRUPO
	'16', ; //X1_ORDEM
	'Lista Produtos sem Movimento?', ; //X1_PERGUNT
	'¿Lista productos sin Movim. ?', ; //X1_PERSPA
	'Lists Products without Movem ?', ; //X1_PERENG
	'MV_CHG', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR16', ; //X1_VAR01
	'Sim', ; //X1_DEF01
	'Si', ; //X1_DEFSPA1
	'Yes', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Nao', ; //X1_DEF02
	'No', ; //X1_DEFSPA2
	'No', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSR456'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Sequência Impressão'													, ; //X1_PERGUNT
	'¿Secuencia impresión ?'												, ; //X1_PERSPA
	'Printing Sequence ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	'Digitação'																, ; //X1_DEF01
	'Digitación'															, ; //X1_DEFSPA1
	'Typing'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Cálculo'																, ; //X1_DEF02
	'Cálculo'																, ; //X1_DEFSPA2
	'Calculation'															, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
//
// Perguntas DLA260
//
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazem De?', ; //X1_PERGUNT
	'¿De Deposito?', ; //X1_PERSPA
	'From Warehouse?', ; //X1_PERENG
	'mv_ch1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Armazem Até?', ; //X1_PERGUNT
	'¿A Deposito?', ; //X1_PERSPA
	'To Warehouse?', ; //X1_PERENG
	'mv_ch2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'naovazio', ; //X1_VALID
	'mv_par02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'S', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Zona de Armazen. De?', ; //X1_PERGUNT
	'¿De Zona Deposito?', ; //X1_PERSPA
	'From Warehousing Zn?', ; //X1_PERENG
	'mv_ch3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC4', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Zona de Armazen.Até?', ; //X1_PERGUNT
	'¿A Zona Deposito?', ; //X1_PERSPA
	'To Warehousing Zone?', ; //X1_PERENG
	'mv_ch4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC4', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Estrutura De?', ; //X1_PERGUNT
	'¿De Estructura?', ; //X1_PERSPA
	'From Structure?', ; //X1_PERENG
	'mv_ch5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Estrutura Até?', ; //X1_PERGUNT
	'¿A Estructura?', ; //X1_PERSPA
	'To Structure?', ; //X1_PERENG
	'mv_ch6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DC8', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Endereco De?', ; //X1_PERGUNT
	'¿De Ubicacion?', ; //X1_PERSPA
	'From Address?', ; //X1_PERENG
	'mv_ch7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA260', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Endereco Até?', ; //X1_PERGUNT
	'¿A Ubicacion?', ; //X1_PERSPA
	'To Address?', ; //X1_PERENG
	'mv_ch8', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'mv_par08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SBE'	, ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA390
//
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Carga De?', ; //X1_PERGUNT
	'¿De Carga?', ; //X1_PERSPA
	'From Cargo?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41001.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Carga Até?', ; //X1_PERGUNT
	'¿A Carga?', ; //X1_PERSPA
	'To Cargo?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41002.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Pedido De?', ; //X1_PERGUNT
	'¿De Pedido?', ; //X1_PERSPA
	'From Order?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G',; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41003.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Pedido Até?', ; //X1_PERGUNT
	'¿A Pedido?', ; //X1_PERSPA
	'To Order?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41004.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Data Geracao De?', ; //X1_PERGUNT
	'¿De Fecha Liberacion?', ; //X1_PERSPA
	'From Release Date?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41005.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Data Geracao Até?', ; //X1_PERGUNT
	'¿A Fecha Liberacion?', ; //X1_PERSPA
	'To Release Date?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20350101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41006.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA390', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Atualiza Autom.Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Updates Autom Screen ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1o Reg', ; //X1_DEFSPA1
	'Refresh 1st Re', ; //X1_DEFENG1
	'3', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Ult.Reg', ; //X1_DEFSPA2
	'Refresh Last Re', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA540
//
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Carga De?', ; //X1_PERGUNT
	'¿De Carga?', ; //X1_PERSPA
	'From Cargo?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par01) .Or. ExistCpo("DAK")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41001.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Carga Até?', ; //X1_PERGUNT
	'¿A Carga?', ; //X1_PERSPA
	'To Cargo?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41002.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Pedido De?', ; //X1_PERGUNT
	'¿De Pedido?', ; //X1_PERSPA
	'From Order?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par03) .Or. ExistCpo("SC5")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41003.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Pedido Até?', ; //X1_PERGUNT
	'¿A Pedido?', ; //X1_PERSPA
	'To Order?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41004.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Data Liberacao De?', ; //X1_PERGUNT
	'¿De Fecha Liberacion?', ; //X1_PERSPA
	'From Release Date?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41005.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Data Liberacao Até?', ; //X1_PERGUNT
	'¿A Fecha Liberacion?', ; //X1_PERSPA
	'To Release Date?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20350101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA41006.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA540', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Atualiza Autom.Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Updates Autom Screen ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1o Reg', ; //X1_DEFSPA1
	'Refresh 1st Re', ; //X1_DEFENG1
	'3', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Ult.Reg', ; //X1_DEFSPA2
	'Refresh Last Re', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA495
//
aAdd( aSX1, { ;
	'WMSA495', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De Almacen?', ; //X1_PERSPA
	'From Warehouse?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCpo("NNR")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA49501.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA495', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A  Almacen?', ; //X1_PERSPA
	'To Warehouse?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'ZZ', ; //X1_DEF01
	'ZZ', ; //X1_DEFSPA1
	'ZZ', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'NNR', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA49502.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA495', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'¿De Producto?', ; //X1_PERSPA
	'Product From?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Vazio() .Or. ExistCpo("SB1")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA49503.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA495', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'¿A Producto?', ; //X1_PERSPA
	'Product To?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Naovazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'ZZZZZZZZZZZZZZZ', ; //X1_DEF01
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFSPA1
	'ZZZZZZZZZZZZZZZ', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'S', ; //X1_PYME
	'', ; //X1_GRPSXG
	'.WMSA49504.', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA332B
//
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Mapa Separação?', ; //X1_PERGUNT
	'¿Mapa de separación ?', ; //X1_PERSPA
	'Separation Map ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Operador?', ; //X1_PERGUNT
	'¿Operador ?', ; //X1_PERSPA
	'Operator ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DCD', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Data Inicial?', ; //X1_PERGUNT
	'¿Fecha inicial ?', ; //X1_PERSPA
	'Start Date ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Data Final?', ; //X1_PERGUNT
	'¿Fecha final ?', ; //X1_PERSPA
	'End Date ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Hora Inicial?', ; //X1_PERGUNT
	'¿Hora inicial ?', ; //X1_PERSPA
	'Start Time ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'99:99:99', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332B', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Hora Final?', ; //X1_PERGUNT
	'¿Hora final ?', ; //X1_PERSPA
	'End Time ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'99:99:99', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA332
//
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Serviço De?', ; //X1_PERGUNT
	'De Servicio?', ; //X1_PERSPA
	'From Service?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	3, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'L4', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Serviço Até?', ; //X1_PERGUNT
	'A Servicio?', ; //X1_PERSPA
	'To Service?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	3, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'L4', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Data De?', ; //X1_PERGUNT
	'¿De fecha ?', ; //X1_PERSPA
	'Date From ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Data Até?', ; //X1_PERGUNT
	'¿A fecha ?', ; //X1_PERSPA
	'Date To ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20990101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Carga De?', ; //X1_PERGUNT
	'De Carga?', ; //X1_PERSPA
	'From Load?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DAK', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Carga Até?', ; //X1_PERGUNT
	'A Carga?', ; //X1_PERSPA
	'To Load?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DAK', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Docto.Conferência Recebto.De?', ; //X1_PERGUNT
	'¿De Doct.Verif. Recep. ?', ; //X1_PERSPA
	'Receipt Verif Doc From ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Docto.Conferência Recebto.Até?', ; //X1_PERGUNT
	'¿A Doct.Verif.Recep. ?', ; //X1_PERSPA
	'Receipt Verif Doc To ?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Documento De?', ; //X1_PERGUNT
	'De Documento?', ; //X1_PERSPA
	'From Document?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	9, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'018', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Documento Até?', ; //X1_PERGUNT
	'A Documento?', ; //X1_PERSPA
	'To Document?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	9, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'018', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Armazém De?', ; //X1_PERGUNT
	'¿De almacén ?', ; //X1_PERSPA
	'Warehouse From ?', ; //X1_PERENG
	'MV_CHB', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'12', ; //X1_ORDEM
	'Armazém Até?', ; //X1_PERGUNT
	'¿A almacén ?', ; //X1_PERSPA
	'Warehouse To ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR12', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'024', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'13', ; //X1_ORDEM
	'Produto De?', ; //X1_PERGUNT
	'De Producto?', ; //X1_PERSPA
	'From Product?', ; //X1_PERENG
	'MV_CHD', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR13', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'14', ; //X1_ORDEM
	'Produto Até?', ; //X1_PERGUNT
	'A Producto?', ; //X1_PERSPA
	'To Product?', ; //X1_PERENG
	'MV_CHE', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR14', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB1', ; //X1_F3
	'', ; //X1_PYME
	'030', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'15', ; //X1_ORDEM
	'Filtrar Finalizados?', ; //X1_PERGUNT
	'¿Filtrar finalizados ?', ; //X1_PERSPA
	'Filter Finalized ?', ; //X1_PERENG
	'MV_CHF', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR15', ; //X1_VAR01
	'Sim', ; //X1_DEF01
	'Si', ; //X1_DEFSPA1
	'Yes', ; //X1_DEFENG1
	'2', ; //X1_CNT01
	'', ; //X1_VAR02
	'Não', ; //X1_DEF02
	'No', ; //X1_DEFSPA2
	'No', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'16', ; //X1_ORDEM
	'Atualiza Autom.Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Updates Autom Screen ?', ; //X1_PERENG
	'MV_CHG', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR16', ; //X1_VAR01
	'Refresh 1o Reg ', ; //X1_DEF01
	'Refresh 1o Reg ', ; //X1_DEFSPA1
	'Refresh 1st Re ', ; //X1_DEFENG1
	'3', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Ult.Reg', ; //X1_DEFSPA2
	'Refresh Last Re', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'Refresh Mesmo R', ; //X1_DEFSPA3
	'Refresh Mesmo R', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh    ', ; //X1_DEF04
	'Sin Refresh    ', ; //X1_DEFSPA4
	'No Refresh     ', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'17', ; //X1_ORDEM
	'Estorna Serviço Automático?', ; //X1_PERGUNT
	'¿Revierte Serv. Automático ?', ; //X1_PERSPA
	'Reversal Autom Service ?', ; //X1_PERENG
	'MV_CHH', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR17', ; //X1_VAR01
	'Sim', ; //X1_DEF01
	'Si', ; //X1_DEFSPA1
	'Yes', ; //X1_DEFENG1
	'2', ; //X1_CNT01
	'', ; //X1_VAR02
	'Não', ; //X1_DEF02
	'No', ; //X1_DEFSPA2
	'No', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'18', ; //X1_ORDEM
	'Cliente/Fornec De?', ; //X1_PERGUNT
	'', ; //X1_PERSPA
	'', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR18', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DL2', ; //X1_F3
	'N', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'19', ; //X1_ORDEM
	'Cliente/Fornec Até?', ; //X1_PERGUNT
	'', ; //X1_PERSPA
	'', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR19', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'DL2', ; //X1_F3
	'N', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'20', ; //X1_ORDEM
	'Loja De?', ; //X1_PERGUNT
	'¿De tienda ?', ; //X1_PERSPA
	'Store From ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR20', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'N', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'21', ; //X1_ORDEM
	'Loja Até?', ; //X1_PERGUNT
	'¿A tienda ?', ; //X1_PERSPA
	'Store To ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	2, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR21', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'N', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA332', ; //X1_GRUPO
	'22', ; //X1_ORDEM
	'Mapa de Separação?', ; //X1_PERGUNT
	'¿Mapa de separación ?', ; //X1_PERSPA
	'Separation Map ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR22', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas DLA150
//
aAdd( aSX1, { ;
	'DLA150', ; //X1_GRUPO
	'20', ; //X1_ORDEM
	'Docto.Conferência Recebto.De?', ; //X1_PERGUNT
	'¿De Docto.Verif.Recep ?', ; //X1_PERSPA
	'Receipt Verif Doc From ?', ; //X1_PERENG
	'MV_CHK', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR20', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLA150', ; //X1_GRUPO
	'21', ; //X1_ORDEM
	'Docto.Conferência Recebto.Até?', ; //X1_PERGUNT
	'¿A Docto.Verif.Recep. ?', ; //X1_PERSPA
	'Receipt Verif Doc To ?', ; //X1_PERENG
	'MV_CHL', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR21', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA320
//
aAdd( aSX1, { ;
	'WMSA320', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Embarque De?', ; //X1_PERGUNT
	'¿De embarque ?', ; //X1_PERSPA
	'Shipment From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA320', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Embarque Até?', ; //X1_PERGUNT
	'¿A embarque ?', ; //X1_PERSPA
	'Shipment To ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA320', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Data De?', ; //X1_PERGUNT
	'¿De fecha ?', ; //X1_PERSPA
	'Date From ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20160101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA320', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Data Até?', ; //X1_PERGUNT
	'¿A fecha ?', ; //X1_PERSPA
	'Date To ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20160101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA320', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Atualiza Autom. Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Updates Autom Screen ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1º Reg', ; //X1_DEFSPA1
	'Refresh 1st Rec', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Últ.Reg', ; //X1_DEFSPA2
	'Refresh Lst Rec', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'Refresh mismo R', ; //X1_DEFSPA3
	'Refresh Same R', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMR310
//
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Quantidade?', ; //X1_PERGUNT
	'¿Cantidad?', ; //X1_PERSPA
	'Quantity?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_CHA', ; //X1_VAR01
	'1a.UM', ; //X1_DEF01
	'1a.UM', ; //X1_DEFSPA1
	'1st UM', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'2a.UM', ; //X1_DEF02
	'2a.UM', ; //X1_DEFSPA2
	'2nd UM', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'U.M.I.', ; //X1_DEF03
	'U.M.I.', ; //X1_DEFSPA3
	'U.M.I.', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Nao Imprime', ; //X1_DEF04
	'No Imprime', ; //X1_DEFSPA4
	'Does not Print', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'1a e 2a.UM', ; //X1_DEF05
	'1a e 2a.UM', ; //X1_DEFSPA5
	'1st and 2nd UM', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Docto.Conferência Recebto.De?', ; //X1_PERGUNT
	'¿De Docto.Verif. Recep. ?', ; //X1_PERSPA
	'Receipt Verif Doc From ?', ; //X1_PERENG
	'MV_CHB', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'12', ; //X1_ORDEM
	'Docto.Conferência Recebto.Até?', ; //X1_PERGUNT
	'¿A Docto.Verif. Recep. ?', ; //X1_PERSPA
	'Receipt Verif Doc To ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR12', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'13', ; //X1_ORDEM
	'Tipo de Separação? ', ; //X1_PERGUNT
	'¿Tipo de separación ?', ; //X1_PERSPA
	'SeparationType ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	3, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR13', ; //X1_VAR01
	'Carga', ; //X1_DEF01
	'Carga', ; //X1_DEFSPA1
	'Cargo', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Conferência', ; //X1_DEF02
	'Verificación', ; //X1_DEFSPA2
	'Verification', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Doc/Pedido', ; //X1_DEF03
	'Doc/Pedido', ; //X1_DEFSPA3
	'Doc/Order', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'14', ; //X1_ORDEM
	'Mapa?', ; //X1_PERGUNT
	'¿Mapa ?', ; //X1_PERSPA
	'Map ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR14', ; //X1_VAR01
	'Gera e Imprime', ; //X1_DEF01
	'Genera e Imprim', ; //X1_DEFSPA1
	'Gener and Print', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Imprime', ; //X1_DEF02
	'Imprime', ; //X1_DEFSPA2
	'Print', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMR310', ; //X1_GRUPO
	'15', ; //X1_ORDEM
	'Mapa de Separação?', ; //X1_PERGUNT
	'¿Mapa de separación ?', ; //X1_PERSPA
	'Separation Map ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR15', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas DLR220
//
aAdd( aSX1, { ;
	'DLR220', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Tipo de Separacao?', ; //X1_PERGUNT
	'¿Tipo de Separacion?', ; //X1_PERSPA
	'Separation type?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'Pedido', ; //X1_DEF01
	'Pedido', ; //X1_DEFSPA1
	'Order', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Carga', ; //X1_DEF02
	'Carga', ; //X1_DEFSPA2
	'Load', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Conferência', ; //X1_DEF03
	'Verificacion', ; //X1_DEFSPA3
	'Checking', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'N', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLR220', ; //X1_GRUPO
	'16', ; //X1_ORDEM
	'Gera e Imprime ?', ; //X1_PERGUNT
	'¿Genera e imprime ?', ; //X1_PERSPA
	'Generate and Print ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	1, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR16', ; //X1_VAR01
	'Gera e Imprime', ; //X1_DEF01
	'Genera e imprim', ; //X1_DEFSPA1
	'Gen and Print', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Imprime', ; //X1_DEF02
	'Imprime', ; //X1_DEFSPA2
	'Print', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'DLR220', ; //X1_GRUPO
	'17', ; //X1_ORDEM
	'Mapa de Separação?', ; //X1_PERGUNT
	'¿Mapa de separación ?', ; //X1_PERSPA
	'Separation Map ?', ; //X1_PERENG
	'', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR17', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSC040
//
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Romaneio de?', ; //X1_PERGUNT
	'¿De lista de embarque ?', ; //X1_PERSPA
	'Packing List from ?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Romaneio até?', ; //X1_PERGUNT
	'¿A lista de embarque ?', ; //X1_PERSPA
	'Packing list to ?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Volume de?', ; //X1_PERGUNT
	'¿De volumen ?', ; //X1_PERSPA
	'Volume from ?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Volume até?', ; //X1_PERGUNT
	'¿A volumen ?', ; //X1_PERSPA
	'Volume to ?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Carga de?', ; //X1_PERGUNT
	'¿De carga ?', ; //X1_PERSPA
	'Position from ?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Carga até?', ; //X1_PERGUNT
	'¿A carga ?', ; //X1_PERSPA
	'Position to ?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Pedido de?', ; //X1_PERGUNT
	'¿De pedido ?', ; //X1_PERSPA
	'Order from ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'08', ; //X1_ORDEM
	'Pedido até?', ; //X1_PERGUNT
	'¿A pedido ?', ; //X1_PERSPA
	'Order to ?', ; //X1_PERENG
	'MV_CH7', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR08', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'09', ; //X1_ORDEM
	'Produto de?', ; //X1_PERGUNT
	'¿De producto ?', ; //X1_PERSPA
	'Product from ?', ; //X1_PERENG
	'MV_CH8', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR09', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB5', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'10', ; //X1_ORDEM
	'Produto até', ; //X1_PERGUNT
	'¿A producto ?', ; //X1_PERSPA
	'Product to ?', ; //X1_PERENG
	'MV_CH9', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	15, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR10', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'SB5', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'11', ; //X1_ORDEM
	'Lote de?', ; //X1_PERGUNT
	'¿De lote ?', ; //X1_PERSPA
	'Batch from ?', ; //X1_PERENG
	'MV_CHA', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR11', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'12', ; //X1_ORDEM
	'Lote até?', ; //X1_PERGUNT
	'¿A lote ?', ; //X1_PERSPA
	'Batch to ?', ; //X1_PERENG
	'MV_CHB', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	10, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR12', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'13', ; //X1_ORDEM
	'Sub-Lote de?', ; //X1_PERGUNT
	'¿De sublote ?', ; //X1_PERSPA
	'Sub-Batch from ?', ; //X1_PERENG
	'MV_CHC', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR13', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'14', ; //X1_ORDEM
	'Sub-Lote até?', ; //X1_PERGUNT
	'¿A sublote ?', ; //X1_PERSPA
	'Sub-Batch to ?', ; //X1_PERENG
	'MV_CHD', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR14', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'15', ; //X1_ORDEM
	'Situação?', ; //X1_PERGUNT
	'¿Situación ?', ; //X1_PERSPA
	'Status ?', ; //X1_PERENG
	'MV_CHE', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	3, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR15', ; //X1_VAR01
	'Não Liberado', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'Liberado', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Todos', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'16', ; //X1_ORDEM
	'Data Início de?', ; //X1_PERGUNT
	'¿De fecha inicial ?', ; //X1_PERSPA
	'Start Date from ?', ; //X1_PERENG
	'MV_CHF', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR16', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSC040', ; //X1_GRUPO
	'17', ; //X1_ORDEM
	'Data Início até?', ; //X1_PERGUNT
	'¿A fecha inicial ?', ; //X1_PERSPA
	'Start Date to ?', ; //X1_PERENG
	'MV_CHG', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR17', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA412
//
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'01', ; //X1_ORDEM
	'Carga De?', ; //X1_PERGUNT
	'¿De Carga?', ; //X1_PERSPA
	'From Cargo?', ; //X1_PERENG
	'MV_CH0', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par01) .Or. ExistCpo("DAK")', ; //X1_VALID
	'MV_PAR01', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'02', ; //X1_ORDEM
	'Carga Até?', ; //X1_PERGUNT
	'¿A Carga?', ; //X1_PERSPA
	'To Cargo?', ; //X1_PERENG
	'MV_CH1', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR02', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'03', ; //X1_ORDEM
	'Pedido De?', ; //X1_PERGUNT
	'¿De Pedido?', ; //X1_PERSPA
	'From Order?', ; //X1_PERENG
	'MV_CH2', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'Empty(Mv_par03) .Or. ExistCpo("SC5")', ; //X1_VALID
	'MV_PAR03', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'04', ; //X1_ORDEM
	'Pedido Até?', ; //X1_PERGUNT
	'¿A Pedido?', ; //X1_PERSPA
	'To Order?', ; //X1_PERENG
	'MV_CH3', ; //X1_VARIAVL
	'C', ; //X1_TIPO
	6, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR04', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'ZZZZZZ', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'05', ; //X1_ORDEM
	'Data Geracao De?', ; //X1_PERGUNT
	'¿De Fecha Liberacion?', ; //X1_PERSPA
	'From Release Date?', ; //X1_PERENG
	'MV_CH4', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR05', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20010101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'06', ; //X1_ORDEM
	'Data Geracao Até?', ; //X1_PERGUNT
	'¿A Fecha Liberacion?', ; //X1_PERSPA
	'To Release Date?', ; //X1_PERENG
	'MV_CH5', ; //X1_VARIAVL
	'D', ; //X1_TIPO
	8, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'G', ; //X1_GSC
	'NaoVazio()', ; //X1_VALID
	'MV_PAR06', ; //X1_VAR01
	'', ; //X1_DEF01
	'', ; //X1_DEFSPA1
	'', ; //X1_DEFENG1
	'20350101', ; //X1_CNT01
	'', ; //X1_VAR02
	'', ; //X1_DEF02
	'', ; //X1_DEFSPA2
	'', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'', ; //X1_DEF04
	'', ; //X1_DEFSPA4
	'', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA412', ; //X1_GRUPO
	'07', ; //X1_ORDEM
	'Atualiza Autom.Tela?', ; //X1_PERGUNT
	'¿Actualiza Autom.Pantalla ?', ; //X1_PERSPA
	'Updates Autom Screen ?', ; //X1_PERENG
	'MV_CH6', ; //X1_VARIAVL
	'N', ; //X1_TIPO
	1, ; //X1_TAMANHO
	0, ; //X1_DECIMAL
	0, ; //X1_PRESEL
	'C', ; //X1_GSC
	'', ; //X1_VALID
	'MV_PAR07', ; //X1_VAR01
	'Refresh 1o Reg', ; //X1_DEF01
	'Refresh 1o Reg', ; //X1_DEFSPA1
	'Refresh 1st Re', ; //X1_DEFENG1
	'3', ; //X1_CNT01
	'', ; //X1_VAR02
	'Refresh Ult.Reg', ; //X1_DEF02
	'Refresh Ult.Reg', ; //X1_DEFSPA2
	'Refresh Last Re', ; //X1_DEFENG2
	'', ; //X1_CNT02
	'', ; //X1_VAR03
	'Refresh Mesmo R', ; //X1_DEF03
	'', ; //X1_DEFSPA3
	'', ; //X1_DEFENG3
	'', ; //X1_CNT03
	'', ; //X1_VAR04
	'Sem Refresh', ; //X1_DEF04
	'Sin Refresh', ; //X1_DEFSPA4
	'No Refresh', ; //X1_DEFENG4
	'', ; //X1_CNT04
	'', ; //X1_VAR05
	'', ; //X1_DEF05
	'', ; //X1_DEFSPA5
	'', ; //X1_DEFENG5
	'', ; //X1_CNT05
	'', ; //X1_F3
	'', ; //X1_PYME
	'', ; //X1_GRPSXG
	'', ; //X1_HELP
	'', ; //X1_PICTURE
	''} ) //X1_IDFIL
//
// Perguntas WMSA320A
//

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Documento De ?'														, ; //X1_PERGUNT
	'¿De documento ?'														, ; //X1_PERSPA
	'Document From ?'														, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'018'																	, ; //X1_GRPSXG
	''														           	, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Documento Até ?'														, ; //X1_PERGUNT
	'¿A documento ?'														, ; //X1_PERSPA
	'Document To ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	9																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	'ZZZZZZZZZ'																, ; //X1_DEFENG1
	'ZZZZZZZZZ'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'018'																	, ; //X1_GRPSXG
	''				           											, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Fornecedor De ?'														, ; //X1_PERGUNT
	'¿De proveedor ?'														, ; //X1_PERSPA
	'Supplier From ?'														, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	''         															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Fornecedor Até ?'														, ; //X1_PERGUNT
	'¿A proveedor ?'														, ; //X1_PERSPA
	'Supplier To ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	'ZZZZZZ'																, ; //X1_DEFENG1
	'ZZZZZZ'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	''         															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Loja De ?'																, ; //X1_PERGUNT
	'¿De tienda ?'															, ; //X1_PERSPA
	'Store From ?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'002'																	, ; //X1_GRPSXG
	''         															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Loja Até ?'															, ; //X1_PERGUNT
	'¿A tienda ?'															, ; //X1_PERSPA
	'Store To ?'															, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	'ZZ'																	, ; //X1_DEFENG1
	'ZZ'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	'002'																	, ; //X1_GRPSXG
	''         															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Data Digitação De ?'												, ; //X1_PERGUNT
	'¿De fecha emision ?'												, ; //X1_PERSPA
	'Issue Date From ?'													, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	'01/01/10'																, ; //X1_DEFENG1
	'01/01/10'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''	           														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Data Digitação Até ?'											   , ; //X1_PERGUNT
	'¿A fecha emision ?'													, ; //X1_PERSPA
	'Issue Date To ?'														, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	'12/31/15'																, ; //X1_DEFENG1
	'31/12/15'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''         															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
aAdd( aSX1, { ;
	'WMSA320A'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Tipo Conferência?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	'Pré-Nota'																, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Docto Entrada'														, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
//
// Perguntas WMSA100
//

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Armazem De ?'														, ; //X1_PERGUNT
	'¿De Almacen ?'														, ; //X1_PERSPA
	'Warehouse From ?'													, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'NNR'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	'024'																	, ; //X1_GRPSXG
	'.WMSA10001.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Armazem Ate ?'														, ; //X1_PERGUNT
	'¿A  Almacen ?'														, ; //X1_PERSPA
	'Warehouse To ?'														, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZ'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'NNR'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	'024'																	, ; //X1_GRPSXG
	'.WMSA10002.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Zona de ?'															, ; //X1_PERGUNT
	'¿De Zona ?'															, ; //X1_PERSPA
	'Zone From ?'															, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DC4'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10003.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Zona Ate ?'															, ; //X1_PERGUNT
	'¿A  Zona ?'															, ; //X1_PERSPA
	'Zone To ?'															, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZ'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DC4'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10004.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Endereco De ?'														, ; //X1_PERGUNT
	'¿De Direccion ?'														, ; //X1_PERSPA
	'Address From ?'														, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SBE'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10005.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Endereco Ate ?'														, ; //X1_PERGUNT
	'¿A  Direccion ?'														, ; //X1_PERSPA
	'Address To ?'														, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ'														, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SBE'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10006.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Produto De ?'														, ; //X1_PERGUNT
	'¿De Producto ?'														, ; //X1_PERSPA
	'Product From ?'														, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SB1'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	'030'																	, ; //X1_GRPSXG
	'.WMSA10007.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Produto Ate ?'														, ; //X1_PERGUNT
	'¿A  Producto ?'														, ; //X1_PERSPA
	'Product To ?'														, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ'														, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SB1'																	, ; //X1_F3
	'N'																		, ; //X1_PYME
	'030'																	, ; //X1_GRPSXG
	'.WMSA10008.'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Somente Picking Fixo ?'												, ; //X1_PERGUNT
	'¿Solo Picking Fijo ?'												, ; //X1_PERSPA
	'Only Fixed Picking ?'												, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par09'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10009.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'WMSA100'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Percentual Reabastecimento ?'										, ; //X1_PERGUNT
	'¿Porcentaje Reabastecimiento ?'									, ; //X1_PERSPA
	'Resupply Percentage ?'												, ; //X1_PERENG
	'MV_CHA'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	2																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'100'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	'N'																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.WMSA10010.'															, ; //X1_HELP
	'@E 999.99'																, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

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
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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
Local aDelSx9   := {}

AutoGrLog( "Ínicio da Atualização" + " SX9" + CRLF )

aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
             "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }
//
// Domínio SA1
//
aAdd( aSX9, { ;
	'SA1', ; //X9_DOM
	'065', ; //X9_IDENT
	'D08', ; //X9_CDOM
	'A1_COD+A1_LOJA', ; //X9_EXPDOM
	'D08_CLIENT+D08_LOJA', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SA1', ; //X9_DOM
	'066', ; //X9_IDENT
	'D10', ; //X9_CDOM
	'A1_COD+A1_LOJA', ; //X9_EXPDOM
	'D10_CLIENT+D10_LOJA', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
//
// Domínio SA2
//
aAdd( aSX9, { ;
	'SA2', ; //X9_DOM
	'033', ; //X9_IDENT
	'D07', ; //X9_CDOM
	'A2_COD', ; //X9_EXPDOM
	'D07_FORNEC', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
//
// Domínio SB1
//
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'095', ; //X9_IDENT
	'D07', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D07_PRODUT', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'096', ; //X9_IDENT
	'D08', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D08_PRODUT', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'097', ; //X9_IDENT
	'D09', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D09_PRODUT', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'1', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'098', ; //X9_IDENT
	'D11', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D11_PRDCMP', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'N', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'101', ; //X9_IDENT
	'D12', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D12_PRODUT', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'N', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'102', ; //X9_IDENT
	'D13', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D13_PRODUT', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'N', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE
aAdd( aSX9, { ;
	'SB1', ; //X9_DOM
	'103', ; //X9_IDENT
	'D14', ; //X9_CDOM
	'B1_COD', ; //X9_EXPDOM
	'D14_PRDORI', ; //X9_EXPCDOM
	'S', ; //X9_PROPRI
	'1', ; //X9_LIGDOM
	'N', ; //X9_LIGCDOM
	'', ; //X9_CONDSQL
	'S', ; //X9_USEFIL
	'S', ; //X9_VINFIL
	'S', ; //X9_CHVFOR
	'S'} ) //X9_ENABLE

aDelSx9 := {}
aAdd(aDelSX9,{"DCTDCF"})
aAdd(aDelSX9,{"DCVDCF"})
aAdd(aDelSX9,{"D02DCF"})
aAdd(aDelSX9,{"D04DCF"})
dbSelectArea("SX9")
SX9->(dbSetOrder(2)) //X9_CDOM+X9_DOM
For nI := 1 To Len( aDelSX9 )
	If SX9->(dbSeek( aDelSX9[nI][1]))
		RecLock( "SX9", .F. )
		dbDelete()
		SX9->(MsUnLock())
	EndIf
Next nI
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
Local aRet      := {}
Local aSalvAmb  := GetArea()
Local aSalvSM0  := {}
Local aVetor    := {}
Local cMascEmp  := "??"
Local cVar      := ""
Local lChk      := .F.
Local lOk       := .F.
Local lTeveMarc := .F.
Local oNo       := LoadBitmap( GetResources(), "LBNO" )
Local oOk       := LoadBitmap( GetResources(), "LBOK" )
Local oDlg, oChkMar, oLbx, oMascEmp, oSay
Local oButDMar, oButInv, oButMarc, oButOk, oButCanc
Local aMarcadas := {}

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
oLbx:cToolTip :=  oDlg:cTitle
oLbx:lHScroll := .F. // NoScroll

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
Local nI := 0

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
Local nI := 0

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
Local nI    := 0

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
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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
@since  18/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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
/*/{Protheus.doc} AjustaSx3
Funcao para ajsuta o sx3

@author TOTVS Protheus
@since  19/01/2016
@obs   Materiais
@version 1.0
/*/
//--------------------------------------------------------------------
STATIC Function AjustaSx3()
Local aArea   := GetArea()
Local aCampos := {}
Local aDelSX3 := {}
Local nI      := 0

	aDelSx3 := {}
	aAdd(aDelSx3,{'DCS_IDDCF'})
	
	aAdd(aDelSx3,{'DCT_IDDCF'})
	aAdd(aDelSx3,{'DCT_QTLIBE'})
	
	aAdd(aDelSX3,{'DCU_IDDCF'})
	aAdd(aDelSX3,{'DCU_OPERAD'})
	aAdd(aDelSX3,{'DCU_NOMOPE'})
	aAdd(aDelSX3,{'DCU_QTORIG'})
	aAdd(aDelSX3,{'DCU_DATA'})
	aAdd(aDelSX3,{'DCU_HORA'})
	
	aAdd(aDelSX3,{'DCV_IDDCF'})
	aAdd(aDelSX3,{'DCV_QTORIG'})
	aAdd(aDelSX3,{'DCV_DATA'})
	aAdd(aDelSX3,{'DCV_HORA'})
	
	aAdd(aDelSX3,{'D00_IDDCF'})
	
	aAdd(aDelSX3,{'D01_IDDCF'})
	
	aAdd(aDelSX3,{'D02_IDDCF'})
	
	aAdd(aDelSX3,{'D04_IDDCF'})
	
	aAdd(aDelSX3,{'DC3_DISSEP'})
	aAdd(aDelSX3,{'DC3_TIPMNT'})
	
	aAdd(aDelSX3,{'DC6_MNTVOL'})
	aAdd(aDelSX3,{'DC6_DISSEP'})
	
	aAdd(aDelSX3,{'D12_TIPMNT'})
	
	aAdd(aDelSX3,{'D2_IDDCF'})
	
	aAdd(aDelSx3,{'D7_TPESTR'})
	
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	For nI := 1 To Len( aDelSX3 )
		If SX3->( dbSeek( aDelSX3[nI][1]) )
			RecLock( "SX3", .F. )
			dbDelete()
			SX3->(MsUnLock())
		EndIf
	Next nI

	If SX3->(dBSeek("B7_COD"))
		If Empty(SX3->X3_VALID)
			RecLock("SX3")
		    SX3->X3_VALID := "FindFunction('MTVerPai') .And. MTVerPai()"
		    MsUnlock()
		ElseIf !("FindFunction('MTVerPai') .And. MTVerPai()" $ SX3->X3_VALID)
			RecLock("SX3")
		    SX3->X3_VALID :=  Alltrim(SX3->X3_VALID) + " .And. FindFunction('MTVerPai') .And. MTVerPai()"
		    MsUnlock()
		EndIf
	EndIf

	If SX3->(dBSeek("DC_PRODUTO"))
		If Empty(SX3->X3_VALID)
			RecLock("SX3")
		    Replace SX3->X3_VALID With "FindFunction('MTVerPai') .And. MTVerPai()"
		    MsUnlock()
		ElseIf !("FindFunction('MTVerPai') .And. MTVerPai()" $ SX3->X3_VALID)
			RecLock("SX3")
			Replace SX3->X3_VALID With  Alltrim(SX3->X3_VALID) + " .And. FindFunction('MTVerPai') .And. MTVerPai()"
			MsUnlock()
		EndIf
	EndIf
	
	/// Implementado melhoria para quando ultilizar o novo WMS o cliente poder preencher a amarração de crossdoking
	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		If SX3->(dbSeek("C6_PEDCOM")) .AND. Empty(SX3->X3_VALID)
		    RecLock("SX3",.F.)
		    SX3->X3_VALID 	:= 'A410ComCons()'
		    SX3->X3_USADO 	:='€€€€€€€€€€€€€€ '
		    SX3->X3_F3		:='SC7WMS'
		    SX3->X3_BROWSE	:= 'S'
		    SX3->X3_VISUAL	:= 'A'
		    SX3->X3_CONTEXT	:= 'R'
		    MsUnLock()
		EndIf

		If SX3->(dbSeek("C6_ITPC")) .AND. SX3->X3_BROWSE	<> 'S'
		    RecLock("SX3",.F.)
		    SX3->X3_USADO 	:='€€€€€€€€€€€€€€ '
		    SX3->X3_BROWSE	:= 'S'
		    SX3->X3_VISUAL	:= 'V'
		    SX3->X3_CONTEXT	:= 'R'
		    MsUnLock()
		EndIf

		If SX3->(dbSeek("C6_FILPED")) .AND. SX3->X3_BROWSE	<> 'S'
		    RecLock("SX3",.F.)
		    SX3->X3_USADO 	:='€€€€€€€€€€€€€€ '
		    SX3->X3_BROWSE	:= 'S'
		    SX3->X3_VISUAL	:= 'V'
		    SX3->X3_CONTEXT	:= 'R'
		    MsUnLock()
		EndIf
	EndIf
	
	//Ajusta tamanho dos campos de descrição da tabela DCQ para corresponder ao tamanho das descrições da tabela DC5 
	If SX3->(dbSeek("DCQ_DESSER"))
		RecLock("SX3",.F.)
	 	SX3->X3_TAMANHO := 55
	 	SX3->(MsUnlock())
	EndIf
	If SX3->(dbSeek("DCQ_DESTAR"))
		RecLock("SX3",.F.)
	 	SX3->X3_TAMANHO := 55
	 	SX3->(MsUnlock())	 
	EndIf
	If SX3->(dbSeek("DCQ_DESATI"))
		RecLock("SX3",.F.)
	 	SX3->X3_TAMANHO := 55
	 	SX3->(MsUnlock())	 
	EndIf
	
	//Alteração da picture do lote WMS para vazio, para respeitar a regra existente na SB8
	aCampos := {"DCT_LOTE",  "DCV_LOTE",  "D14_LOTECT","D12_LOTECT","D13_LOTECT","D15_LOTECT","D0F_LOTECT",;
	            "D0E_LOTECT","D0G_LOTECT","D0B_LOTECT","D0C_LOTECT","D07_LOTECT","D08_LOTECT","DH1_LOTECT","D0A_LOTECT"}
	
	For nI := 1 To Len(aCampos)
		If SX3->(dbSeek(aCampos[nI])) 
			RecLock("SX3",.F.)
			SX3->X3_PICTURE := ""
			MsUnLock()
		EndIf
	Next nI
	
	//Ajuste na ordem dos campos de operção (DC5)
	dbSelectArea( "SX3" )
	dbSetOrder(2)
	If SX3->( dbSeek( "DC5_OPERAC") )
		RecLock( "SX3", .F. )
		SX3->X3_ORDEM :=  "08"
		SX3->(MsUnLock())
	EndIf
	If SX3->( dbSeek( "DC5_DESOPE") )
		RecLock( "SX3", .F. )
		SX3->X3_ORDEM :=  "09"
		SX3->(MsUnLock())
	EndIf
	If SX3->( dbSeek( "DCW_TPCONF") )
		RecLock( "SX3", .F. )
		SX3->X3_ORDEM :=  "03"
		SX3->(MsUnLock())
	EndIf
	RestArea(aArea)
Return .T.
//--------------------------------------------------------------------
/*/{Protheus.doc} AjustaSxB
Funcao para ajsuta o sxB

@author TOTVS Protheus
@since  19/01/2016
@obs   Materiais
@version 1.0
/*/
//--------------------------------------------------------------------
STATIC Function AjustaSxB()
Local aArea := GetArea()
Local aSXB	:= {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Local i := 1
Local j := 1

	Aadd(aSXB,{"SC7WMS","1","01","DB" ,"Itens Ped. Compra"   ,"Ítems Ped. Compra"   ,"Purchase Order Items"   ,"SC7" })
	Aadd(aSXB,{"SC7WMS","2","01","04" ,"Produto + Numero Pc" ,"Producto + Pc" ,"Prod + Pc" ,"" })
	Aadd(aSXB,{"SC7WMS","4","01","01" ,"Filial"              ,"Sucursal"            ,"Branch"              ,"C7_FILIAL" })
	Aadd(aSXB,{"SC7WMS","4","01","02" ,"Item"                ,"Ítem"                ,"Item"                ,"C7_ITEM" })
	Aadd(aSXB,{"SC7WMS","4","01","03" ,"Produto"             ,"Producto"            ,"Product"             ,"C7_PRODUTO" })
	Aadd(aSXB,{"SC7WMS","4","01","04" ,"Numero PC"           ,"Número PC"           ,"PC Number"           ,"C7_NUM" })
	Aadd(aSXB,{"SC7WMS","5","01",""   ,""                    ,""                    ,""                    ,"SC7->C7_NUM" })
	Aadd(aSXB,{"SC7WMS","5","02",""   ,""                    ,""                    ,""                    ,"SC7->C7_ITEM" })
	Aadd(aSXB,{"SC7WMS","5","03",""   ,""                    ,""                    ,""                    ,"SC7->C7_FILIAL" })
	Aadd(aSXB,{"SC7WMS","6","01",""   ,""                    ,""                    ,""                    ,"SC7->C7_PRODUTO == aCols[n][2]" })

	dbSelectArea("SXB")
	dbSetOrder(1)
	For i := 1 To Len(aSXB)
	    If !Empty(aSXB[i][1])
	        If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
	            lSXB := .T.
	            RecLock("SXB",.T.)
	            For j:=1 To Len(aSXB[i])
	                If !Empty(FieldName(FieldPos(aEstrut[j])))
	                    FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
	                EndIf
	            Next j
	            dbCommit()
	            MsUnLock()
	        EndIf
	    EndIf
	Next i
	RestArea(aArea)
Return .T.
//--------------------------------------------------------------------
/*/{Protheus.doc} AjustaSIX
Funcao para criar indices que auxiliam na performance dos processo do wms.
para as tabelas SD1 e SC9
@author felipe.m
@since  03/05/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AjustaSIX()
Local aAreaAnt := GetArea()
Local lExist := .F.
Local cOrdem := ""

	// C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST,C9_BLCRED
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))
	If SIX->(dbSeek("SC9"))
		Do While SIX->(!Eof()) .And. SIX->INDICE == "SC9"
			If "C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED" $ SIX->CHAVE
				lExist := .T.
				Exit
			EndIf
			cOrdem := SIX->ORDEM
			SIX->(dbSkip())
		EndDo
	EndIf
	
	If !lExist
		RecLock( "SIX", .T. )
		SIX->INDICE    := "SC9"
		SIX->ORDEM     := Soma1(cOrdem)
		SIX->CHAVE     := "C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED"
		SIX->DESCRICAO := "Pedido + Item + Sequen + Produto + Blq Estoque + Blq Credito"
		SIX->PROPRI    := "S"
		SIX->SHOWPESQ  := "N"
		SIX->(MsUnLock())
	EndIf
	
	lExist := .F.
	
	// D1_FILIAL+D1_IDDCF+D1_CODDIS
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))
	If SIX->(dbSeek("SD1"))
		Do While SIX->(!Eof()) .And. SIX->INDICE == "SD1"
			If "D1_FILIAL+D1_IDDCF+D1_CODDIS" $ SIX->CHAVE
				lExist := .T.
				Exit
			EndIf
			cOrdem := SIX->ORDEM
			SIX->(dbSkip())
		EndDo
	EndIf
	
	If !lExist
		RecLock( "SIX", .T. )
		SIX->INDICE    := "SD1"
		SIX->ORDEM     := Soma1(cOrdem)
		SIX->CHAVE     := "D1_FILIAL+D1_IDDCF+D1_CODDIS"
		SIX->DESCRICAO := "Id DCF + Cod Distrib"
		SIX->PROPRI    := "S"
		SIX->SHOWPESQ   := "N"
		SIX->(MsUnLock())
	EndIf

	lExist := .F.

	// C6_FILIAL+C6_PRODUTO+C6_PEDCOM+C6_ITPC
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))
	If SIX->(dbSeek("SC6"))
		Do While SIX->(!Eof()) .And. SIX->INDICE == "SC6"
			If "C6_FILIAL+C6_PRODUTO+C6_PEDCOM+C6_ITPC" $ SIX->CHAVE
				lExist := .T.
				Exit
			EndIf
			cOrdem := SIX->ORDEM
			SIX->(dbSkip())
		EndDo
	EndIf
	
	If !lExist
		RecLock( "SIX", .T. )
		SIX->INDICE    := "SC6"
		SIX->ORDEM     := Soma1(cOrdem)
		SIX->CHAVE     := "C6_FILIAL+C6_PRODUTO+C6_PEDCOM+C6_ITPC"
		SIX->DESCRICAO := "Produto + Ped.Compra + Item PC"
		SIX->PROPRI    := "S"
		SIX->SHOWPESQ  := "N"
		SIX->(MsUnLock())
	EndIf
	
	lExist := .F.
	
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))
	If SIX->(dbSeek("DCU"))
		Do While SIX->(!Eof()) .And. SIX->INDICE == "DCU"
			If "DCU_FILIAL+DCU_ROMEMB" $ SIX->CHAVE
				lExist := .T.
				Exit
			EndIf
			cOrdem := SIX->ORDEM
			SIX->(dbSkip())
		EndDo
	EndIf
	
	If !lExist
		RecLock( "SIX", .T. )
		SIX->INDICE    := "DCU"
		SIX->ORDEM     := Soma1(cOrdem)
		SIX->CHAVE     := "DCU_FILIAL+DCU_ROMEMB"
		SIX->DESCRICAO := "Romaneio"
		SIX->PROPRI    := "S"
		SIX->SHOWPESQ  := "S"
		SIX->(MsUnLock())
	EndIf
	
	lExist := .F.
	
	dbSelectArea("SIX")
	SIX->(dbSetOrder(1))
	If SIX->(dbSeek("SB7"))
		Do While SIX->(!Eof()) .And. SIX->INDICE == "SB7"
			If "B7_FILIAL+B7_LOCAL+B7_LOCALIZ+B7_STATUS" $ SIX->CHAVE
				lExist := .T.
				Exit
			EndIf
			cOrdem := SIX->ORDEM
			SIX->(dbSkip())
		EndDo
	EndIf
	
	If !lExist
		RecLock( "SIX", .T. )
		SIX->INDICE    := "SB7"
		SIX->ORDEM     := Soma1(cOrdem)
		SIX->CHAVE     := "B7_FILIAL+B7_LOCAL+B7_LOCALIZ+B7_STATUS"
		SIX->DESCRICAO := "Armazém + Endereço + Situação"
		SIX->PROPRI    := "S"
		SIX->SHOWPESQ  := "N"
		SIX->(MsUnLock())
	EndIf

	RestArea(aAreaAnt)
Return Nil

//--------------------------------------------------------------------
// Função para atualização de Helps
//--------------------------------------------------------------------
Static Function AjustaHlp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
	aHlpPor := {"Não é possível movimentar produto Pai!"}
	aHlpSpa := {"No es posible mover el producto"," Principal."}
	PutHelp("PAVERPAIMOV",aHlpPor,aHlpEng,aHlpSpa,.T.)
    
	aHlpPor := {"Não é possivel transferir produto com"," estrutura Pai e Filhos!"}
	aHlpSpa := {"No es posible transferir el producto"," con la estructura Principal y"," secundarios."}
	PutHelp("PAVERPAITRF",aHlpPor,aHlpEng,aHlpSpa,.T.)
	
	aHlpPor := {"Para efetuar transferência de estruturas"," deverá ser utilizada a transferência"," WMS no módulo SIGAWMS."}                                        
	aHlpSpa := {"Para efectuar la transferencia de estruc","turas debe utilizarse la transferencia"," WMS en el módulo SIGAWMS."}
	PutHelp("SAVERPAITRF",aHlpPor,aHlpEng,aHlpSpa,.T.)
	
	aHlpPor:= {"Não é possível inventariar produto Pai!"}
	aHlpSpa := {"No es posible inventariar el producto"," Principal."}
	PutHelp("PA270VERPAI",aHlpPor,aHlpEng,aHlpSpa,.T.)
Return Nil
