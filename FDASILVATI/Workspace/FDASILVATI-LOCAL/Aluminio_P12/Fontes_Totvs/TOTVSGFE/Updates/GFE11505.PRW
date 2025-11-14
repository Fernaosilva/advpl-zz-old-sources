#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11505 บ Autor ณ TOTVS Protheus     บ Data ณ  22/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11505   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GFE11505( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualiza็ใo dos dicionแrios ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11505", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					Final( "Atualiza็ใo nใo Realizada.")
				EndIf
			Else
				If lOk
					Final( "Atualiza็ใo Concluํda." )
				Else
					Final( "Atualiza็ใo nใo Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11505" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11505" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  22/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
		// So adiciona no aRecnoSM0 se a empresa for diferente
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
				MsgStop( "Atualiza็ใo da empresa " + aRecnoSM0[nI][2] + " nใo efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
			
			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.
			
			If !lMan .And. !GFEUMANCAD("U_GFE11505", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( "Dicionแrio de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/ํndices" )

			// Alteracao fisica dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionแrio e da tabela.", "ATENวรO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto , aRecnoSM0[nI][2])
			
			GFEUMANATU("U_GFE11505")
			
			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  22/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local lTodosNao := .F.
Local lTodosSim := .T.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela GW2
//
aAdd( aSX3, {'GW2','01','GW2_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GW2','02','GW2_NRCONT','C',8,0,'Nr Contrato','Nr Contrato','Contract No.','Nr Contrato com Autonomo','Nr Contrato con Autonomo','Contract Number w/ Freela','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("GW2","GW2_NRCONT")','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','03','GW2_SITCON','C',1,0,'Situacao','Situacion','Status','Situacao Contrato','Situacion Contrato','Contract Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','V','R','','','1=Criado;2=Confirmado;3=Impresso;4=Cancelado','1=Creado;2=Confirmado;3=Impreso;4=Anulado','1=Created;2=Confirmed;3=Printing;4=Cancelled','','','','','1','S'} )
aAdd( aSX3, {'GW2','04','GW2_DTCRIA','D',8,0,'Dt Criacao','Fch Creacion','Creation Dt','Data de Criacao','Fecha de Creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','05','GW2_DTVENC','D',8,0,'Dt Vencto','Fch Vencto','Due Dt','Data Vencimento','Fecha Vencimiento','Due Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','06','GW2_CDPROP','C',14,0,'Proprietario','Propietario','Owner','Cod Proprietario','Cod Propietario','Owner Cd','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3AUT',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW2','07','GW2_NMABRV','C',12,0,'Nome Abrev','Nombr Abrev','Name Abrev','Nome Abreviado/Apelido','Nombre Abreviado/Apodo','Short Name / Nickname','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+M->GW2_CDPROP,"GU3_NMABRV"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','Posicione("GU3",1,xFilial("GU3")+GW2->GW2_CDPROP,"GU3_NMABRV")','','1','S'} )
aAdd( aSX3, {'GW2','08','GW2_QTDEIR','N',2,0,'Nr Depend.','Nr Depend.','Dependent Nr','Nr Dependentes','Nr Dependientes','Number of Dependents','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','09','GW2_CDMTR','C',6,0,'Motorista','Conductor','Driver','Codigo Motorista','Codigo Conductor','Driver Code','@!','ExistCpo("GUU")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUU',1,	Chr(146) + Chr(192),'','S','','N','A','R','','','','','','','','','054','1','S'} )
aAdd( aSX3, {'GW2','10','GW2_NMMTR','C',50,0,'Nom Motorist','Nom Conducto','Driver Name','Nome do Motorista','Nombre del Conductor','Driver Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+GW2->GW2_CDMTR,"GUU_NMMTR"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','11','GW2_DTIMPR','D',8,0,'Dt Impressao','Fc Impresion','Print Dt','Data Impressao.','Fecha Impresion','Print Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','12','GW2_VLMUDE','N',12,2,'Mult Atr Des','Mult Atr Des','Unl Del. Fin','Multa Atraso Descarga','Multa Atraso Descarga','Unload Delay Fine','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','13','GW2_VLMUEN','N',12,2,'Multa Atr En','Multa Atr En','Lt.Del.Fine','Multa Atrado na Entrega','Multa Atraso en Entrega','Late Delivery Fine','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW2','14','GW2_CDVEI1','C',16,0,'Veiculo 1','Vehiculo 1','Vehicle 1','Cod Veiculo 1','Codigo Vehiculo 1','Vehicle Cd 1','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI1,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','15','GW2_PLACA1','C',8,0,'Placa 1','Matricula 1','Plate 1','Placa do Veiculo 1','Matricula de Vehiculo 1','Vehicle Plate   1','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI2,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','16','GW2_CDVEI2','C',16,0,'Veiculo 2','Vehiculo 2','Vehicle 2','Cod Veiculo 2','Cod Vehiculo 2','Vehicle Cd 2','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI2,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','17','GW2_PLACA2','C',8,0,'Placa 2','Matricula 2','Plate 2','Placa do Veiculo 2.','Matricula de Vehiculo 2.','Vehicle Plate   2.','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI2,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','18','GW2_CDVEI3','C',16,0,'Veiculo 3','Vehiculo 3','Vehicle 3','Cod Veiculo 3','Cod Vehiculo 3','Vehicle Cd 3','@!','GFEExistC(' + DUPLAS  + 'GU8' + DUPLAS  + ',1,M->GW2_CDVEI3,' + DUPLAS  + 'GU8->GU8_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU8',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','19','GW2_PLACA3','C',8,0,'Placa 3','Matricula 3','Plate 3','Placa do Veiculo 3','Matricula de Vehiculo 3','Vehicle Plate   3','@R XXX-9999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU8",1,XFILIAL("GU8")+GW2->GW2_CDVEI3,"GU8_PLACA"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW2','20','GW2_LOCCAR','C',50,0,'Local Carga','Local Carga','Load Place','Local de Carregamento.','Local de Carrega','Loading Place','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','21','GW2_LOCDES','C',50,0,'Loc Descarga','Loc Descarga','Unload Plac.','Local de Descarga','Local de Descarga','Place of Unload','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','22','GW2_RESCAR','C',50,0,'Resp Carga','Resp Carga','Cargo Respon','Responsavel Carga','Responsable Carga','Responsible for Cargo','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','23','GW2_RESDES','C',30,0,'Resp. Descar','Resp. Descar','Unload Respo','Responsavel Descarga.','Responsable Descarga.','Responsible for Unload','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','24','GW2_PZCARG','C',12,0,'Prz Carga','Plz Carga','Load Deadl.','Prazo Carga','Plazo Carga','Load deadline','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','25','GW2_PZDESC','C',12,0,'Prz Descarga','Plz Descarga','Unld Deadlin','Prazo Descarga','Plazo Descarga','Unload Deadline','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','26','GW2_QTENTR','N',3,0,'Nr Entregas','Nr Entregas','Deliv. Nmr','Nr Entregas','Nr Entregas','Number os Deliveries','999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','27','GW2_PZENTR','C',12,0,'Prz Entrega','Plz Entrega','Delivery Dt.','Prazo Entrega','Plazo Entrega','Delivery Date','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','28','GW2_QTPESO','N',13,5,'Peso','Peso','Weight','Peso','Peso','Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','29','GW2_QTDIST','N',8,1,'Distancia','Distancia','Distance','Distancia','Distancia','Distance','@E 999,999.9','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','30','GW2_CIDORI','C',7,0,'Cidade Orig','Ciudad Orig','Orig City','Cidade Origem','Ciudad Origen','Origin City','9999999','GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GW2_CIDORI,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','3','S'} )
aAdd( aSX3, {'GW2','31','GW2_NMCIDO','C',50,0,'Cidade Orig','Ciudad Orige','Orig City','Cidade Origem','Ciudad Origen','Origin City','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW2->GW2_CIDORI,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','32','GW2_CIDDES','C',7,0,'Cidade Term','Ciudad Term','End City','Cidade T้rmino','Ciudad Termino','End City','9999999','GFEExistC(' + DUPLAS  + 'GU7' + DUPLAS  + ',1,M->GW2_CIDDES,' + DUPLAS  + 'GU7->GU7_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU7GUA',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','053','3','S'} )
aAdd( aSX3, {'GW2','33','GW2_NMCIDT','C',50,0,'Cidade Termi','Ciudad Termi','Final City','Cidade Termino','Ciudad Termino','City Termino','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GW2->GW2_CIDDES,"GU7_NMCID"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','34','GW2_TEST1','C',30,0,'Testemunha 1','Testigo 1','Witness 1','Nome da Testemunha 1','Nombre del Testigo 1','Witness 1 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','35','GW2_TEST2','C',30,0,'Testemunha 2','Testigo 2','Witness 2','Nome da Testemunha 2','Nombre del Testigo 2','Witness 2 Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW2','36','GW2_USUCRI','C',50,0,'Usuario','Usuario','User','Usuario Criacao','Usuario Creacion','User Creation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','37','GW2_ACINT','C',1,0,'Acao de Int','Accion Inte','Integr.Actio','Acao de Integracao','Accion de Integracion','Integration Action','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Financeiro;2=RH;3=Apropriacao Despesa','1=Financeiro;2=RH;3=Apropriacao Despesa','1=Financeiro;2=RH;3=Apropriacao Despesa','','','','','4','S'} )
aAdd( aSX3, {'GW2','38','GW2_SITFIN','C',1,0,'Situacao Fin','Situacion Fi','Fin.Status','Situacao Financeiro','Situaci๓n Financiero','Fin.Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Cancelamento','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Cancelamento','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Cancelamento','','','','','4','S'} )
aAdd( aSX3, {'GW2','39','GW2_DTFIN','D',8,0,'Dt Env Finan','Fch Env Fina','FinanSend.Dt','Data Envio ao Financeiro','Fecha Envio a Financiero','Date of Sending to Financ','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','40','GW2_HRFIN','C',5,0,'Hr Env Finan','Hr Env Finan','Fin.Send Hr','Hora Envio ao Financeiro','Hora Envio a Financiero','Send Hour to Financial','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','41','GW2_USUFIN','C',50,0,'Usr Env Fin','Usr Env Fin','Fin.Send Usr','Usuario Envio Financeiro','Usuario Envio Financiero','User Financial Send.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','42','GW2_SITRH','C',1,0,'Situacao RH','Situacion RH','HR Situation','Situacao Recursos Humanos','Situacion Recursos Humano','Human Resources Situation','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao','','','','','4','S'} )
aAdd( aSX3, {'GW2','43','GW2_DTRH','D',8,0,'Dt Env RH','Fch Env RH','HR Send. Dt','Data Envio ao RH','Fecha Envio a RRHH','Date of Sending to HR','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','44','GW2_HRRH','C',5,0,'Hr Env RH','Hr Env RH','HR Send Hr','Hora Envio ao RH','Hora Envio al RRHH','Send Hour to HR','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','45','GW2_USURH','C',50,0,'Usr Env RH','Usr Env RH','HR Send User','Usuario Envio RH','Usuario Envio RRHH','User HR Send.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','46','GW2_SITREC','C',1,0,'Sit Receb','Sit Recib','Receipt Stat','Situacao Recebedoria','Situaci necebedoria','Receipt Status','@!','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao;6=Nao se Aplica','','','','','4','S'} )
aAdd( aSX3, {'GW2','47','GW2_DTREC','D',8,0,'Dt Env Rec','Fch Env Rec','Dt Sent T.A.','Data Envio Recebedoria','Fecha Envio Rec.','Date Sent Tax Authority','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','48','GW2_HRREC','C',5,0,'Hr Env Rec','Hr Env Rec','Tm Sent T.A.','Hora Envio Recebedoria','Hora Envio Rec.','Time Sent Tax Authority','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','49','GW2_USUREC','C',50,0,'Usr Env Rec','Usr Env Rec','Us Sub TA','Usuแrio Envio Recebedoria','Usuario Envio Rec.','User Subm. Tax Auth.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','50','GW2_DTCANC','D',8,0,'Dt Cancela','Fch Anulacio','Cancel Date','Data Cancelamento','Fecha de Anulacion','Canceling Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','51','GW2_USUCAN','C',50,0,'Usuario Canc','Usuario Anul','Canc.User','Usuario Cancelamento.','Usuario Anulacion','User Canceling.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW2','52','GW2_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','53','GW2_VLISS','N',12,2,'ISS Recolher','ISS Recoger','ISS Payable','ISS a Recolher','ISS por Recoger','ISS Payable','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','54','GW2_VLBAIN','N',12,2,'Base INSS','Base INSS','INSS Base','Base de cแlculo INSS.','Base de calculo INSS.','INSS Calculation Base','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','55','GW2_VLINEM','N',12,2,'INSS Pat Em','INSS Pat Em','INSS Comp Pt','INSS parte Empresa','INSS parte Empresa','INSS Company part','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','56','GW2_VLDESC','N',12,2,'Descontos','Descuentos','Discounts','Valor de Desconto.','Valor de Descuento.','Discount Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','57','GW2_VLLIQ','N',12,2,'VL Liquido','VL Neto','Net Value','Valor Liquido','Valor Neto','Net Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','58','GW2_VLBAIR','N',12,5,'Base IR','Base IR','Base IR','Base IR','Base IR','Income Tax Base','@E 99,999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','59','GW2_VLINOE','N',12,2,'INSS Out Emp','INSS Otr Emp','INSS Oth Com','INSS Outras Empresas','INSS Otras Empresas','INSS Other Companys','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','60','GW2_VLFRET','N',12,2,'Frete Contr','Flete Contr','HiredFreight','Frete Contratado','Flete Contratado','Hired Freight','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','61','GW2_INSSPE','N',12,2,'INSS Periodo','INSS Periodo','Period INSS','INSS do Periodo.','INSS del Periodo.','INSS Period','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','62','GW2_VLSEST','N',12,2,'SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','SEST/SENAT','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','63','GW2_VLINSS','N',12,2,'INSS Terc re','INSS Terc re','INSS 3rd wit','INSS Terceiro Retido','INSS Tercero Retenido','INSS Third Party Withheld','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','64','GW2_VLDEDP','N',12,2,'Desc Depend','Desc Depend','Depnt. Disc.','Desconto Dependentes','Descuento Dependientes','Dependent Discount','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','65','GW2_VLIMP','N',12,2,'VL Impostos','VL Impuesto','Tax Value','Valor dos Impostos','Valor de los Impuestos','Tax Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','66','GW2_VLIRRF','N',12,2,'IRRF','IRRF','IRRF','Valor IRRF','Valor IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','67','GW2_VLADIC','N',12,2,'Adicionais','Adicionales','Additional','Valor Adicional','Valor Adicional','Additional Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','68','GW2_VLREIR','N',12,2,'VL DED IR','VL DED IR','IR Deduc.Val','VL Deduzir Base IR','VL Deducir Base IR','Inc.Tax Bas. Deduct. Rate','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','69','GW2_DSINCD','C',5,0,'Cod INSS Emp','Cod INSS Emp','Co.INSS Code','Cod Imposto INSS Empre','Cod Impuesto INSS Empre','Company INSS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSINCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','70','GW2_DSINCL','C',14,0,'Cla INSS Emp','Cla INSS Emp','Co.INSSClass','Class Imposto INSS Empres','Clas Impuesto INSS Empre','Company INSS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSINCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','71','GW2_DSIACD','C',5,0,'Cod INSS Aut','Cod INSS Aut','Freel.INSSCd','Cod Imposto INSS Aut๔nomo','Cod Impuesto INSS Auton.','Freelancer INSS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIACD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','72','GW2_DSIACL','C',14,0,'Cla INSS Aut','Cla INSS Aut','Freel.INSSCl','Class INSS Aut๔nomo','Clas INSS Autonomo','Freelancer INSS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIACL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','73','GW2_DSSSCD','C',5,0,'C SEST/SENAT','C SEST/SENAT','SEST/SENAT C','Cod SEST/SENAT','Cod SEST/SENAT','SEST/SENAT Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSSSCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','74','GW2_DSSSCL','C',14,0,'C SEST/SENAT','C SEST/SENAT','SEST/SENAT C','Class SEST/SENAT','Clas SEST/SENAT','SEST/SENAT Class.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSSSCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','75','GW2_DSIRCD','C',5,0,'Cod IRRF','Cod IRRF','IRRF Code','C๓digo Imposto IRRF','Codigo Impuesto IRRF','IRRF Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIRCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','76','GW2_DSIRCL','C',14,0,'Class IRR','Clas IRR','IRR Class','Classifica็ใo Imp IRRF','Clasificacion Imp IRRF','IRRF Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSIRCL","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','77','GW2_DSISCD','C',5,0,'Cod ISS Ret','Cod ISS Ret','Withh.ISS Cd','C๓digo Imposto ISS Retido','Codigo Impuesto ISS Ret','Withheld ISS Tax Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCD","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','78','GW2_DSISCL','C',14,0,'Cla ISS Ret','Cla ISS Ret','Withh.ISS Cl','Class ISS Retido','Clas. ISS Retenido','Withheld ISS Tax Class','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCL","")','',1,	Chr(128) + Chr(128),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','79','GW2_DSESCO','C',2,0,'Esp้cie do C','Esp.Contrato','Tp.Contract','Esp้cie do Contrato','Especie de Contrato','Type of Contract','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSESCO","")','',1,	Chr(158) + Chr(192),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','80','GW2_MOTFIN','M',10,0,'Mot Rej Fin','Mt.Rech.Fin','Fin.Rej.Rs.','Mot. Rejei็ใo Financeiro','Motivo Rechazo Financiero','Fin.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','81','GW2_MOTRH','M',10,0,'Mot Rej Rh','Mt.Rech.RRHH','RH rej.Rs.','Moto Rejei็ใo RH','Motivo Rechazo RRHH','RH Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW2','82','GW2_MOTREC','M',10,0,'Mot Rej Rec','Mt.Rech.Rec','Rec.Rej.Rs.','Mot. Rejei็ใo Recebimento','Mot.Rechazo Recibimiento','Rec.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
//
// Tabela GW3
//
aAdd( aSX3, {'GW3','01','GW3_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','1','S'} )
aAdd( aSX3, {'GW3','02','GW3_CDESP','C',5,0,'Especie','Especie','Type','Especie de documento','Especie de documento','Type of Document','@!','GFEExistC(' + DUPLAS  + 'GVT' + DUPLAS  + ',,,' + DUPLAS  + 'GVT->GVT_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GVTFRT',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','03','GW3_EMISDF','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Issuer of Document','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + ' .AND. GU3->GU3_TRANSP==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','052','1','S'} )
aAdd( aSX3, {'GW3','04','GW3_NMEMIS','C',80,0,'Nome Emissor','Nombr Emisor','Issuer Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_EMISDF,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_EMISDF,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','05','GW3_SERDF','C',5,0,'Serie','Serie','Series','Serie do Documento','Serie de Documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','06','GW3_NRDF','C',16,0,'Nr Documento','Nr Documento','Document Nm','Numero do Documento','Numero de Documento','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','07','GW3_DTEMIS','D',8,0,'Dt Emissao','Fc Emision','Issue Dt','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW3','08','GW3_TPDF','C',1,0,'Tipo','Tipo','Type','Tipo do documento','Tipo de documento','Type of Document','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Normal;2=Complementar Valor;3=Complementar Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico','1=Normal;2=Complementa Valor;3=Complementa Impuesto;4=Reentrega;5=Devolucion;6=Redespacho;7=Servicio','1=Normal;2=Additional Value;3=Additional Tax;4=Redelivery;5=Return;6=Redispatch;7=Service','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','09','GW3_DTENT','D',8,0,'Data Entrada','Fecha Entrad','Inflow Date','Data de Entrada','Fecha de Entrada','Inflow Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','DDATABASE','','1','S'} )
aAdd( aSX3, {'GW3','10','GW3_CFOP','C',6,0,'CFOP','CFOP','CFOP','CFOP','CFOP','CFPO','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','11','GW3_SIT','C',1,0,'Situacao','Situacion','Status','Situacao','Situacion','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Recebido;2=Bloqueado;3=Aprov.Sistema;4=Aprov.Usuario','1=Recibido;2=Bloqueado;3=Aprob.Sistema;4=Aprob.Usuario','1=Received;2=Blocked;3=System Approv.;4=User Approv.','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','12','GW3_USUIMP','C',50,0,'Usuar Entrad','Usuar Entrad','Infl.User','Usuario de Entrada','Usuario de Entrada','Inflow User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','13','GW3_CDREM','C',14,0,'Remetente','Remitente','Sender','Remetente','Remitente','Sender','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW3','14','GW3_NMREM','C',80,0,'Nome Remet','Nombre Remet','Sender Name','Nome do remetente','Nombre de remitente','Sender Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDREM,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDREM,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','15','GW3_CDDEST','C',14,0,'Destinatario','Destinatario','Recipient','Codigo do destinatario','Codigo del destinatario','Recipient Code','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','052','1','S'} )
aAdd( aSX3, {'GW3','16','GW3_NMDEST','C',80,0,'Nome Dest','Nombr Dest','Dest name','Nome do destinatario','Nombre de destinatario','Recipient Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDDEST,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDDEST,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW3','17','GW3_VLDF','N',12,2,'Valor Docto','Valor Docto','Doc. Value','Valor do documento frete','Valor del documento flete','Freight Document Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(155) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','18','GW3_TAXAS','N',9,2,'Taxas','Tasas','Fee Value','Valor das Taxas','Valor de las Tasas','Fee Value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','19','GW3_FRPESO','N',9,2,'Frete Peso','Flete Peso','Weig.Freight','Frete Peso','Flete Peso','Weight Fright','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','20','GW3_FRVAL','N',9,2,'Frete Valor','Flete Valor','Frei. Vl','Frete Valor','Flete Valor','Freight Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','21','GW3_PEDAG','N',9,2,'Vl Pedagio','Vl Peaje','Toll Value','Valor do pedagio','Valor de peaje','Toll value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','22','GW3_PDGFRT','C',1,0,'Pedag Frete','Peaje Flete','Freight Toll','Pedagio no valor do frete','Peaje en valor de flete','Toll in freight value','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','23','GW3_ICMPDG','C',1,0,'Pedag ICMS','Peaje ICMS','ICMS Toll','Pedagio na Base de ICMS','Peaje en Base de ICMS','ICMS-based Toll','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','1','S'} )
aAdd( aSX3, {'GW3','24','GW3_PDGPIS','C',1,0,'Pedag PIS/CF','Peaje PIS/CF','PIS/CF Toll','Pedagio base PIS/COFINS','Peaje base PIS/COFINS','PIS/COFINS base toll','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"2"','','1','S'} )
aAdd( aSX3, {'GW3','25','GW3_QTDCS','N',5,0,'Qtde Docto','Ctd Docto','Doc.Amt','Quantidade de Documentos','Cantidad de Documentos','Documents Amount','99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','26','GW3_QTVOL','N',5,0,'Qtde Volumes','Ctd Volumen','Vol.Amt','Quantidade de volumes','Cantidad de volumenes','Amount of volume','99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','27','GW3_VOLUM','N',12,5,'Volume','Volumen','Volume','Volume (m3)','Volumen (m3)','Volume (m3)','@E 999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','28','GW3_PESOR','N',13,5,'Peso','Peso','Weight','Peso (kg)','Peso (kg)','Weight (kg)','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','29','GW3_PESOC','N',13,5,'Peso Cubado','Peso Cubicad','Cubic Weight','Peso Cubado (kg)','Peso Cubicado (kg)','Cubic Weight (kg)','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','30','GW3_VLCARG','N',12,2,'Valor Carga','Valor Carga','Load Value','Valor da Carga','Valor de la Carga','Cargo Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','31','GW3_TPIMP','C',1,0,'Tipo Imposto','Tipo Impuest','Tax Type','Tipo de Imposto','Tipo de Impuesto','Tax Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'If(!Inclui,POSICIONE("GVT",1,XFILIAL("GVT")+GW3->GW3_CDESP,"GVT_TPIMP"),"")','',1,	Chr(214) + Chr(192),'','','','N','V','V','','','1=ICMS;2=ISS','1=ICMS;2=ISS','1=ICMS;2=ISS','','','','','1','S'} )
aAdd( aSX3, {'GW3','32','GW3_TRBIMP','C',1,0,'Tributacao','Tributacion','Taxation','Tipo de Tributacao','Tipo de Tributacion','Type of Taxation','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','1=Tributado;2=Isento/Nใo-tributado;3=Subs Tributแria;4=Diferido;5=Reduzido;6=Outros;7=Presumido','1=Tributado;2=Exento/No-tributado;3=Subs Tributaria;4=Diferido;5=Reducido;6=Otros;7=Presumido','1=Taxed;2=Exempted/Not taxed;3=Tax Replacement;4=Differed;5=Reduced;6=Others;7=Presumed','','','"1"','','1','S'} )
aAdd( aSX3, {'GW3','33','GW3_BASIMP','N',12,2,'Base Imposto','Base Impuest','Tax Base','Base de Calculo Imposto','Base de Calculo Impuesto','Tax Calc. Base','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','S','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','34','GW3_PCIMP','N',5,2,'Aliq Imposto','Alic Impuest','Tax Rate','Alํquota Imposto','Alicuota Impuesto','Tax Rate','@E 99.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','S','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','35','GW3_VLIMP','N',9,2,'Vl Imposto','Vl Impuesto','Tax Vl.','Valor do Imposto','Valor de Impuesto','Tax Value','@E 999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','36','GW3_IMPRET','N',9,2,'Val Imp Ret','Val Imp Ret','Withh Tax Vl','Valor Imposto Retido','Valor Impuesto Retenido','Withholding Tax Value','@E 999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(148) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','37','GW3_PCRET','N',6,2,'% Imp Retido','% Imp Reted','Withh Tax %','Percentual Imposto Retido','Porcentaje Impuesto Reten','Withholding Tax %','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(192),'','S','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','38','GW3_OBS','M',10,0,'Observacoes','Observacion','Notes','Observacoes','Observaciones','Notes','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','39','GW3_CRDICM','C',1,0,'Cred ICMS','Cred ICMS','ICMS Cred.','Permite Cr้dito de ICMS','Permite Credito de ICMS','Allow ICMS Credit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GW3','40','GW3_CTE','C',44,0,'Chave CT-e','Clave CT-e','CT-e Key','Chave do CT-e','Clave de CT-e','CT-e Key','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','41','GW3_MOTBLQ','M',10,0,'Mot Bloqueio','Mot Bloqueo','Block.Reason','Motivo do Bloqueio','Motivo del Bloqueo','Blockage Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','42','GW3_DTBLQ','D',8,0,'Dt Bloqueio','Fch Bloqueo','Blockage Dt','Data do Bloqueio','Fecha del Bloqueo','Blockage Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','43','GW3_USUBLQ','C',50,0,'Usuar Bloq','Usuar Bloq','Block.User','Usuario de Bloqueio','Usuario de Bloqueo','User of Block','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','44','GW3_MOTAPR','M',10,0,'Mot Aprovac','Mot Aprobac','Approv.Reas.','Motivo aprovacao usuario','Motivo aprobacion usuario','Reason of User Approval','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','45','GW3_DTAPR','D',8,0,'Dt Aprovacao','Fc Aprobacio','Approval Dt','Data da aprovacao','Fecha de aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','46','GW3_USUAPR','C',50,0,'Usuar Aprov','Usuar Aprob','Approv.User','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW3','47','GW3_EMIFAT','C',14,0,'Emis Fatura','Emis Factura','Invoice Issu','Emissor da Fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','052','3','S'} )
aAdd( aSX3, {'GW3','48','GW3_SERFAT','C',5,0,'Serie Fatura','Serie Factur','Invoice Seri','Serie da fatura','Serie de factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','49','GW3_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da Fatura','Numero de Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','50','GW3_DTEMFA','D',8,0,'Dt Emis Fat','Fc Emis Fact','Inv Issue Dt','Data de Emissao da Fatura','Fecha de Emision Factura','Invoice Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'GW3','51','GW3_FILFAT','C',2,0,'Filial Fat','Suc. Fact.','Inv. branch','Filial da Fatura','Sucursal de la Factura','Inv Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','033','3','S'} )
aAdd( aSX3, {'GW3','52','GW3_CDCONS','C',14,0,'Consignat','Consignat','Consignee','Codigo do consignatario','Codigo del consignatario','Consignee Code','@!','VAZIO().OR.GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',,,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','052','4','S'} )
aAdd( aSX3, {'GW3','53','GW3_NMCONS','C',80,0,'Nome Consig','Nombre Consi','ConsigneeNam','Nome do Consignatario','Nombre de Consignatario','Consignee Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDCONS,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW3->GW3_CDCONS,"GU3_NMEMIT")','059','4','S'} )
aAdd( aSX3, {'GW3','54','GW3_ORINR','C',16,0,'Nr Doc Orig','Nr Doc Orig','Ori Doc Nr','Numero do Docto de Origem','Numero de Docto de Origen','Number of Origin Document','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','55','GW3_ORISER','C',5,0,'Serie Orig','Serie Orig','Orig. Series','Serie do Docto de Origem','Serie Docto de Origen','Origin Doc. Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','56','GW3_ORIDTE','D',8,0,'Dt Emis Orig','Fc Emis Orig','Orig Iss Dt','Data Emissao Docto Origem','Fecha Emision Docto Orige','Issue Date of Origin Doc.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','57','GW3_ACINT','C',1,0,'Acao Integr','Accion Integ','Integr.Act.','Acao de Integracao','Accion de Integracion','Integration Action','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Fiscal;2=Aprop.Desp','1=Fiscal;2=Aprop.Desalojo','1=Fiscal;2=Dispatch Approp.','','','','','4','S'} )
aAdd( aSX3, {'GW3','58','GW3_DSOFDT','C',1,0,'Tipo Data OF','Tipo Fch OF','Tipo Date OF','Tipo Data OF Datasul','Tipo Fecha OF Datasul','Date OF Datasul Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','1=Data de Entrada;2=Data Financeira;3=Data Informada','1=Fecha de Entrada;2=Fecha Financiera;3=Fecha Informada','1=Inflow Date;2=Financial Date;3=Date Informed','','','','','4','S'} )
aAdd( aSX3, {'GW3','59','GW3_DTFIS','D',8,0,'Data Fiscal','Fecha Fiscal','Date Fiscal','Data Integracao Fiscal','Fecha Integracion Fiscal','Fiscal Integration Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','60','GW3_DSOFIT','C',16,0,'Item OF','Item OF','OF Item','Codigo Item Datasul OF','Codigo Item Datasul OF','Datesul OF Item Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','61','GW3_SITFIS','C',1,0,'Sit Fiscal','Sit Fiscal','Fiscal Statu','Situacao Fiscal','Situacion Fiscal','Fiscal Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao','1=Not Sent;2=Pending;3=Rejected;4=Update;5=Pendente Desatualizacao','','','','','4','S'} )
aAdd( aSX3, {'GW3','62','GW3_DTREC','D',8,0,'Data Receb','Fecha Recep.','Date Receb','Data Integr Recebedoria','Data Integr Recepcion','Receipt Integr.Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','63','GW3_SITREC','C',1,0,'Sit Receb','Sit Recep','Rec.Status','Situacao Recebedoria','Situac Recepcion','Rec.Status','@!','Pertence("123456")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado;5=Pendente Desatualizacao;6=Nao se Aplica','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao;6=Nao se Aplica','','','','','4','S'} )
aAdd( aSX3, {'GW3','64','GW3_PRITDF','C',30,0,'Cod Item Reg','Cod Item Reg','Rec.Item Cod','Cod Item Regi de Entrada','Cod Item Regi de Entrada','Infl.Rec.Item Code','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_PRITDF","")','',1,	Chr(150) + Chr(192),'','','','N','A','V','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','65','GW3_BASCOF','N',12,2,'Base Cofins','Base Cofins','COFINS Base','Valor Base Cofins','Valor Base Cofins','COFINS Base Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','66','GW3_VLCOF','N',12,2,'Valor Cofins','Valor Cofins','COFINS Value','Valor Cofins','Valor Cofins','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','67','GW3_BASPIS','N',12,2,'Base PIS','Base PIS','PIS Base','Valor Base PIS','Valor Base PIS','PIS Base Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','68','GW3_MOTFIS','M',10,0,'Mot Rej Fisc','Mt.Rech.Fisc','Tax Rej.rs.','Motivo de Rejei็ใo Fiscal','Motivo de Rechazo Fiscal','Tax Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','69','GW3_VLPIS','N',12,2,'Valor PIS','Valor PIS','PIS Value','Valor PIS','Valor PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW3','70','GW3_CRDPC','C',1,0,'Cred PIS/COF','Cred PIS/COF','PIS/COF Cred','Gera cr้dito PIS/COFINS','Gen credito PIS/C','Gen.PIS/COFINS cred.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nใo','1=Si;2=No','1=Yes;2=No','','','','','1','S'} )
aAdd( aSX3, {'GW3','71','GW3_MOTREC','M',10,0,'Mot Rej Rec','Mt.Rech.Rec','Rec.Rej.Rs.','Mot. de Rej. Recebimento','Mot.de Rechazo Recibimien','Rec.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'GW3','72','GW3_NATFRE','C',1,0,'Natur SPED','Natur SPED','','Natur Frt SPED-PIS/COFINS','Natur Frt SPED-PIS/COFINS','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"0"','',1,	Chr(150) + Chr(192),'','','','','','','','','0=Venda c/ ิnus;1=Vendas s/ ิnus;2=Compra c/ Cr้dito;3=Compra s/ Cr้dito;4=Transf Prod Acabado;5=Transf Prod Elabora็ใo;9=Outras','0=Venta c/ costo;1=Ventas s/ costo;2=Compra c/ credito;3=Compra s/ cr้dito;4=Transf.Prod.Acabado;5=Transf.Prod.Elaborac;9=Otro','','','','','','1','S'} )
aAdd( aSX3, {'GW3','73','GW3_TPCTB','C',1,0,'Tipo Contab','Tipo Contab','Account.Tp.','Tipo de Contabiliza็ใo','Tipo de Contabilizacion','Type of Accounting','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','1=Despesa;2=Custo;3=Nenhum','1=Gasto;2=Costo;3=Ningun','1=Expense;2=Cost;3=None','','','','','4','S'} )
//
// Tabela GW6
//
aAdd( aSX3, {'GW6','01','GW6_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW6','02','GW6_EMIFAT','C',14,0,'Emissor','Emisor','Issuer','Emissor da fatura','Emisor de la factura','Invoice Issuer','@!','GFEExistC(' + DUPLAS  + 'GU3' + DUPLAS  + ',1,M->GW6_EMIFAT,' + DUPLAS  + 'GU3->GU3_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ') .AND. GFEA070AV()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','inclui','','052','1','S'} )
aAdd( aSX3, {'GW6','03','GW6_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GW6->GW6_EMIFAT,"GU3_NMEMIT")','059','1','S'} )
aAdd( aSX3, {'GW6','04','GW6_SERFAT','C',5,0,'Serie','Serie','Series','Serie da fatura','Serie de factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW6','05','GW6_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da fatura','Numero de factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','1','S'} )
aAdd( aSX3, {'GW6','06','GW6_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Issue Date','Data de emissao','Fecha de emision','Issue Date','','GFEA070VD()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','07','GW6_VLFATU','N',12,2,'Vl Fatura','Vl Factura','Invoice Vl','Valor bruto da fatura','Valor bruto de factura','Invoice Gross Value','@E 999,999,999.99','NaoVazio()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(155) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','08','GW6_VLDESC','N',12,2,'Vl Desconto','Vl Descuento','Vl Discount','Valor de desconto','Valor de descuento','Discount Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','09','GW6_VLICMS','N',12,2,'Vl ICMS','Vl ICMS','ICMS Vl.','Valor de ICMS da fatura','Valor de ICMS de factura','Invoice ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','10','GW6_VLICRE','N',12,2,'Vl ICMS Ret','Vl ICMS Ret','With. ICMS','Valor de ICMS retido','Valor de ICMS retenido','Withheld ICMS value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','11','GW6_VLISS','N',12,2,'Vl ISS','Vl ISS','ISS Vl','Valor de ISS da fatura','Valor de ISS de factura','Invoice ISS value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','12','GW6_VLISRE','N',12,2,'Vl ISS Ret','Val ISS Ret','ISS Whh.Vl.','Valor de ISS retido','Valor de ISS retenido','ISS Withheld Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','A','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','13','GW6_VLJURO','N',12,2,'Vl Juros','Vl Intereses','Interests vl','Valor de juros','Valor de intereses','Interest Value','@E 999,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','14','GW6_DTCRIA','D',8,0,'Data Criacao','Fecha Creac.','Creation Dt','Data de criacao','Fecha de creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','15','GW6_DTVENC','D',8,0,'Data Venc','Fecha Venc','Expir.Date','Data de vencimento','Fecha de vencimiento','Expiration date','','GFEA070VD()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','16','GW6_ORIGEM','C',1,0,'Origem','Origen','Origin','Origem da fatura','Origen de la factura','Invoice Origin','@!','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','1=Importacao;2=Manual','1=Importacion;2=Manual','1=Import;2=Manual','','','','','1','S'} )
aAdd( aSX3, {'GW6','17','GW6_DTBLOQ','D',8,0,'Dt Bloqueio','Fch Bloqueo','Blockage Dt','Data de bloqueio','Fecha de bloqueo','Blockage Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','18','GW6_HRBLOQ','C',5,0,'Hr Bloqueio','Hr Bloqueo','Block.Hour','Hora de bloqueio','Hora de bloqueo','Blockage Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','19','GW6_USUBLO','C',50,0,'Usr Bloqueio','Usr Bloqueo','Block.User','Usuario de bloqueio','Usuario de bloqueo','User of block','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','20','GW6_MOTBLO','M',10,0,'Motivo Bloq','Motivo Bloq','Block. Reas','Motivo do bloqueio','Motivo del bloqueo','Blockage Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','21','GW6_SITAPR','C',1,0,'Sit. Aprov.','Sit. Aprobac','Appr.Status','Situacao Aprovacao','Situacion Aprobacion','Approval Status','@!','Pertence("1234")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','1=Recebida;2=Bloqueada;3=Aprovada Sistema;4=Aprovada Usuario','1=Recibida;2=Bloqueada;3=Aprobada Sistema;4=Aprobada Usuario','1=Received;2=Blocked;3=System Approved;4=User Approved','','','','','1','S'} )
aAdd( aSX3, {'GW6','22','GW6_DTAPR','D',8,0,'Data Aprov','Fecha Aprob','Appov Date','Data de aprovacao','Fecha de aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','23','GW6_HRAPR','C',5,0,'Hora Aprov','Hora Aprob','Approv.Hour','Hora de aprovacao','Hora de aprobacion','Approval Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','24','GW6_USUAPR','C',50,0,'Usr Aprov','Usr Aprob','Approv.Usr','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','25','GW6_MOTDES','M',80,0,'Motivo Desbl','Motivo Desbl','Unbl Reas.','Motivo do desbloqueio','Motivo de desbloqueo','Unlock Reason','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','26','GW6_SITFIN','C',1,0,'Sit. Financ.','Situacion Fi','Fin.Status','Situacao no Financeiro','Situaci๓n del Financiero','Financial Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(146) + Chr(192),'','','','S','V','R','','','1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Desatualizacao','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao','','','','','2','S'} )
aAdd( aSX3, {'GW6','27','GW6_DTFIN','D',8,0,'Dt Env Finan','Fc Env Finan','FinanSend.Dt','Data envio ao Financeiro','Fecha envio al Financiero','Financial Date Send','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','28','GW6_HRFIN','C',5,0,'Hr Env Finan','Hr Env Finan','Fin Send Hr','Hora envio ao Financeiro','Hora envio al Financiero','Financial Send Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','29','GW6_USUFIN','C',50,0,'Usr Env Fin','Usr Env Fin','Fin Send Usr','Usuario envio Financeiro','Usuario envio Financiero','User of financials sen','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'GW6','30','GW6_OBS','M',10,0,'Observacao','Observacion','Note','Observacao','Observacion','Note','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','31','GW6_DSICCD','C',5,0,'Cod ICMS Ret','Cod ICMS Ret','ICMS With.C.','C๓digo Imposto ICMS Retid','Codigo Impuesto ICMS Ret','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','32','GW6_DSICCL','C',14,0,'Cla ICMS Ret','Cla ICMS Ret','ICMS With.C.','Class Imposto ICMS Retido','Clas Impuesto ICMS Reten','ICMS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSICCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','33','GW6_DSISCD','C',5,0,'Cod ISS Ret','Cod ISS Ret','ISS With.Cat','C๓digo Imposto ISS Retido','Codigo Impuesto ISS Reten','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCD","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','34','GW6_DSISCL','C',14,0,'Cla ISS Ret','Cla ISS Ret','ISS With.Cat','Class Imposto ISS Retido','Clas Impuesto ISS Retenid','ISS Withh.Tax Catg.','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSISCL","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','35','GW6_DSESPF','C',2,0,'Esp Tit Fat','Esp Tit Fact','Inv.BillType','Esp้cie de Tํtulo Fatura','Especie de Tํtulo Factura','Invoice Bill type','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_DSESPF","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','36','GW6_PRNAT','C',10,0,'Natureza Tit','Natur. Titul','Bill Catg.','Natureza de Tํtulo','Naturaleza de Titulo','Bill Cartegory','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128),'GetNewPar("MV_PRNAT","")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','1','S'} )
aAdd( aSX3, {'GW6','37','GW6_MOTFIN','M',10,0,'Mot Rej Fin','Mt.Rech.Fin','Fin.Rej.Rs.','Mot. Rejei็ใo Financeiro','Motivo Rechazo Financiero','Fin.Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','2','S'} )
//
// Tabela GWJ
//
aAdd( aSX3, {'GWJ','01','GWJ_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWJ','02','GWJ_NRPF','C',8,0,'Pre-fatura','Pre-factura','Pre-Invoice','Numero da Pre-fatura','Numero de Factura Previa','Pre-Invoice Number','99999999','ExistChav("GWJ")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','Inclui','','','','S'} )
aAdd( aSX3, {'GWJ','03','GWJ_CDTRP','C',14,0,'Transp','Transp','Carrier','Transportador','Transportador','Carrier','@!','ExistCpo("GU3",GWJ_CDTRP)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWJ','04','GWJ_NMTRP','C',80,0,'Nome Transp','Nomb Transp','Carrier Name','Nome do Transportador','Nombre del Transportador','Carrier Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWJ->GWJ_CDTRP,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','POSICIONE("GU3",1,XFILIAL("GU3")+GWJ->GWJ_CDTRP,"GU3_NMEMIT")','059','','S'} )
aAdd( aSX3, {'GWJ','05','GWJ_SIT','C',1,0,'SItuacao','SItuacion','Status','Situacao','Situacion','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(151) + Chr(192),'','','','N','A','R','','','1=Pendente;2=Enviada;3=Confirmada;4=Cancelada','1=Pendiente;2=Enviada;3=Confirmada;4=Anulada','1=Pending;2=Sent;3=Confirmed;4=Canceled','','','"1"','','','S'} )
aAdd( aSX3, {'GWJ','06','GWJ_DTVCTO','D',8,0,'Data Vencto.','Fecha Vencto','Due Date','Data de Vencimento','Fecha de Vencimiento','Due Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','07','GWJ_DTIMPL','D',8,0,'Dt Criacao','Fch Creacion','Creation Dt','Data de criacao','Fecha de creacion','Creation Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'DDATABASE','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','08','GWJ_HRIMPL','C',5,0,'Hr Criacao','Hr Creacion','Creat. Hr','Horario de criacao','Horario de creacion','Creation Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'TIME()','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','09','GWJ_USUIMP','C',50,0,'Gerado Por','Generado Por','Generated by','Usuario Gerador','Usuario Generador','Generator User','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'cUserName','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','10','GWJ_DTAPR','D',8,0,'Data Aprov','Fecha Aprob','Approv Date','Data da Aprovacao','Fecha de la Aprobacion','Approval Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','11','GWJ_DSEPRO','C',2,0,'Esp Provisใo','Esp.Provisio','Tp.Estim','Esp้cie de Provisใo','Especie de Previsi๓n','Type of Estimation','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSEPRO","")','',1,	Chr(132) + Chr(128),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','12','GWJ_DSEPRE','C',2,0,'Esp Previsใo','Esp.Provisio','Tp.Estim','Esp้cie de Previsใo','Especie de Previsi๓n','Type of Estimation','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GetNewPar("MV_DSEPRE","")','',1,	Chr(132) + Chr(128),'','','','N','A','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','13','GWJ_HRAPR','C',5,0,'Hora Aprov','Hora Aprobac','Approv.Time','Hora da aprovacao','Hora de la aprobacion','Approval Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','14','GWJ_USUAPR','C',50,0,'Usuar Aprov','Usuar Aprob','Approv User','Usuario de aprovacao','Usuario de aprobacion','User of approval','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','15','GWJ_DTENV','D',8,0,'Data Envio','Fecha Envio','Submission D','Data de Envio','Fecha de Envio','Submission Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','16','GWJ_HRENV','C',5,0,'Hora Envio','Hora Envio','Send. Time','Horario de envio','Horario de envio','submission Hr','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','17','GWJ_USUENV','C',50,0,'Usuar Envio','Usuar Envio','Sub User','Usuario do envio','Usuario del envio','User of sending','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','18','GWJ_DTCANC','D',8,0,'Data Cancel','Fecha Anul.','Canc.Date','Data de cancelamento','Fecha de Anulacion','Canceling Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','19','GWJ_HRCAN','C',5,0,'Hora Cancel','Hora Anulac','Cancel Hour','Hora de cancelamento','Hora de anulacion','Canceling Hour','@R 99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','20','GWJ_USUCAN','C',50,0,'Usuar Cancel','Usuar Anulac','Cancel User','Usuario de cancelamento','Usuario de anulacion','User Canceling','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','21','GWJ_MOTCAN','M',10,0,'Motivo Canc','Motivo Anula','Canc Reason','Motivo do Cancelamento','Motivo de la anulacion','Canceling Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','22','GWJ_EMIFAT','C',14,0,'Emis Fatura','Emis Factura','Inv. Issue','Emissor da Fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GWJ','23','GWJ_SERFAT','C',5,0,'Serie Fatura','Serie Factur','Invoice Ser.','Serie da Fatura','Serie de la Factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','24','GWJ_NRFAT','C',16,0,'Nr Fatura','Nr Factura','Invoice Nmb','Numero da Fatura','Numero de la Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','25','GWJ_DTEMFA','D',8,0,'Dt Emis Fat','Fc Emis Fact','Inv Issue Dt','Data de Emissao da Fatura','Fecha de Emision Factura','Invoice Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','26','GWJ_FILFAT','C',2,0,'Filial Fat','Suc. Fact.','Inv. Branch','Filial da Fatura','Sucursal de la Factura','Inv. Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWJ','27','GWJ_SITFIN','C',1,0,'Sit. Financ.','Situacion Fi','Fin.Status','Situacao no Financeiro','Situaci๓n del Financiero','Financial Status','@!','Pertence("12345")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(134) + Chr(192),'','','','S','V','R','','','1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao','1=No Enviada;2=Pendiente;3=Rechazada;4=Actualizada;5=Pendente Desatualizacao','1=Not sent;2=Pending;3=Rejected;4=Updated;5=Pendente Desatualizacao','','','','','','S'} )
aAdd( aSX3, {'GWJ','28','GWJ_MOTFIN','M',80,0,'Mot Rejei็ใo','Mot.Rechazo','Rejec.Reason','Motivo Rejei็ใo','Motivo Rechazo','Rejection Reason','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWJ','29','GWJ_DTFIN','D',8,0,'Dt Envio Fin','Fc.Envio Fin','','Data Envio Financeiro','Fecha Envio Financiero','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Atualizando dicionแrio
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

				cMsg := "O campo " + aSX3[nI][nPosCpo] + " estแ com o " + SX3->( FieldName( nJ ) ) + ;
				" com o conte๚do" + CRLF + ;
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				"que serแ substituido pelo NOVO conte๚do" + CRLF + ;
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				"Deseja substituir ? "

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( "ATUALIZAวรO DE DICIONมRIOS E TABELAS", cMsg, { "Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos" }, 3, "Diferen็a de conte๚do - SX3" )
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a a็ใo [Sim p/Todos] ?" )
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta a็ใo [Nใo p/Todos]?" )
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  22/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FSAtuSX1( cTexto , cEmp)
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local aArrEx    := {"GFEA067", "GFEA097", "GFEA098", "GFEA099"}
Local nCont

For nCont := 1 To Len(aArrEx)
	
	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	SX1->( dbSeek(aArrEx[nCont]) )
	While !SX1->( Eof() ) .And. AllTrim(SX1->X1_GRUPO) == AllTrim(aArrEx[nCont])
	
		RecLock("SX1", .F.)
			dbDelete()
		MsUnlock("SX1")
	
		dbSelectArea("SX1")
		SX1->( dbSkip() )
	EndDo
	
Next nCont

SX1->( dbCloseArea() )

//Processo para apagar o registro depois de marcado como deletado
//mas ้ necessแrio colocar a empresa automaticamente, e saber de onde o zero depois da empresa vem.
//Senใo verificar como fazer com que um แlias jแ existente pode ser passado para acesso exclusivo ao inv้s de compartilhado.
/*dbUseArea( .T., , "SX1" + AllTrim(cEmp) + "0.DBF", "SX1TMP", .F., .F. )

dbSelectArea("SX1TMP")
PACK

SX1TMP->( dbCloseArea() )  */

cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
			 "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", "X1_VAR03"  , ;
			 "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_VAR04"  , "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", ;
			 "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", "X1_DEFENG5", "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , ;
			 "X1_HELP"   , "X1_PICTURE", "X1_IDFIL" }


//
// Perguntas GFEA067
//
aAdd( aSX1, {'GFEA067','01','Filial de ?','ฟDe Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','02','Filial ate ?','ฟA Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','03','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','04','Transportador ate ?','ฟA Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','05','Especie Docto de ?','ฟDe Especie Docto ?','Species Doc from ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','06','Especie Docto ate ?','ฟA Especie Docto ?','Doc Species to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','07','Serie de ?','ฟDe Serie ?','Series from ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','08','Serie ate ?','ฟA Serie ?','Series To ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','09','Nr Docto de ?','ฟDe Nบ Docto ?','Doc Number From ?','MV_CH0','C',16,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','10','Nr Docto ate ?','ฟA Nบ Docto ?','Doc Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','11','Data Entrada de ?','ฟDe Fecha Entrada ?','Inflow Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','12','Data Entrada ate ?','ฟA Fecha Entrada ?','Inflow Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','13','Nr Fatura de ?','ฟDe Nบ Factura ?','Invoice Number From ?','MV_CH1','C',16,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','14','Nr Fatura ate ?','ฟA Nบ Factura ?','Invoice Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','15','Data Emissao de ?','ฟDe Fecha Emision ?','Issue Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','16','Data Emissao ate ?','ฟA Fecha Emision ?','Issue Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','17','Data Transacao ?','ฟFecha Transaccion ?','Transaction Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','18','Tipo de Integracao ?','ฟTipo de Integracion ?','Type of Integration ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Fiscal','Fiscal','Tax','','Aprop Despesa','Atrib. Gasto','Exp. Appropria.','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','19','Acao ?','ฟAccion ?','Action ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA097
//
aAdd( aSX1, {'GFEA097','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','03','Transportador De ?','ฟDe Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','04','Transportador Ate ?','ฟA Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','05','Nr Fatura De ?','ฟDe Nบ Factura ?','From Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','06','Nr Fatura Ate ?','ฟA Nบ Factura ?','To Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','07','Serie De ?','ฟDe Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','08','Serie Ate ?','ฟA Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','09','Data Emissao De ?','ฟDe Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','10','Data Emissao Ate ?','ฟA Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','11','Acao ?','Acao ?','Acao ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','12','Data de transacao ?','ฟFecha de transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA098
//
aAdd( aSX1, {'GFEA098','01','Filial De ?','ฟDe Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','02','Filial Ate ?','ฟA Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','03','Proprietario De ?','ฟDe Propietario ?','From Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','04','Proprietario Ate ?','ฟA Propietario ?','To Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','05','Nr Contrato De ?','ฟDe Nบ Contrato ?','From Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','06','Nr Contrato Ate ?','ฟA Nบ Contrato ?','To Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','07','Data Emissao De ?','ฟDe Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','08','Data Emissao Ate ?','ฟA Fecha Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','09','Acao ?','Acao ?','Acao ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Atualizar','Atualizar','Atualizar','','Atu Rejeitado','Atu Rejeitado','Atu Rejeitado','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','10','Data de Transacao ?','ฟFecha de Transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','11','Tipo de Integra็ใo ?','ฟTipo de Integracion ?','Integration Type ?','MV_CH1','C',1,0,0,'C','','MV_PAR11','Financeiro','Financ.','Financial','','RH','RR.HH.','HR','','Aprop Despesas','Atrib. Gastos','Expense Aprop','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA099
//
aAdd( aSX1, {'GFEA099','01','Filial de ?','ฟDe sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','02','Filial ate ?','ฟA sucursal ?','Branch until ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','03','Transportador de ?','ฟDe Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','04','Transportador ate ?','ฟA Transportador ?','Carrier until ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','05','Nr Pr้-Fatura de ?','ฟNum.Fact.Previa De ?','Pre-Invoice Nr from ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','06','Nr Pr้-Fatura at้ ?','ฟNum.Fact.Previa A ?','Pre-invoice Nr until ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','07','Data Gera็ใo de ?','ฟFecha generacion de ?','Generation Date from ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','08','Data Gera็ใo at้ ?','ฟFecha generacion a ?','Generation Date until ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','09','Acao ?','Acao ?','Acao ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Atualizar','Atualizar','Atualizar','','Atu Rejeitada','Atu Rejeitada','Atu Rejeitada','','Desatualizar','Desatualizar','Desatualizar','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA099','10','Data de transa็ใo ?','ฟFecha de transaccion ?','Transaction Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR10)>GetMv("MV_DTULFE")','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Atualizando dicionแrio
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

cTexto += CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณESCEMPRESAบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Generica para escolha de Empresa, montado pelo SM0_ บฑฑ
ฑฑบ          ณ Retorna vetor contendo as selecoes feitas.                 บฑฑ
ฑฑบ          ณ Se nao For marcada nenhuma o vetor volta vazio.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EscEmpresa()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Parametro  nTipo                           ณ
//ณ 1  - Monta com Todas Empresas/Filiais      ณ
//ณ 2  - Monta so com Empresas                 ณ
//ณ 3  - Monta so com Filiais de uma Empresa   ณ
//ณ                                            ณ
//ณ Parametro  aMarcadas                       ณ
//ณ Vetor com Empresas/Filiais pre marcadas    ณ
//ณ                                            ณ
//ณ Parametro  cEmpSel                         ณ
//ณ Empresa que sera usada para montar selecao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

oDlg:cToolTip := "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualiza็ใo"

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
Message "Inverter Sele็ใo" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Mแscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando mแscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando mแscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Sele็ใo"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Sele็ใo" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณMARCATODOSบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para marcar/desmarcar todos os itens do    บฑฑ
ฑฑบ          ณ ListBox ativo                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณINVSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para inverter selecao do ListBox Ativo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณRETSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar que monta o retorno com as selecoes        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ MARCAMAS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para marcar/desmarcar usando mascaras               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] :=  lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ VERTODOS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para verificar se estao todos marcardos    บฑฑ
ฑฑบ          ณ ou nao                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  22/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.5 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
	MsgStop( "Nใo foi possํvel a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENวรO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
