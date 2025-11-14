#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GFEU115  º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ GFEU115    - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function GFEU115A( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFEU115A", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					Final( "Atualização não Realizada.")
				EndIf
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFEU115A" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFEU115A" )

	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSTProc  º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSTProc    - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			If !lMan .And. !GFEUMANCAD("U_GFEU115A", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de arquivos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de índices - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de parâmetros - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de gatilhos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de pastas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de consultas padrão - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de perguntas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Helps de Campo - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )

			GFEUMANATU("U_GFEU115A")

			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SX2" + CRLF + CRLF

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
				 "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
				 "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO"}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela GU1
//
aAdd( aSX2, {'GU1',cPath,'GU1'+cEmpr,'GRUPOS DE EMITENTES','GRUPOS DE EMITENTES','ISSUERS GROUPS',0,'C','','','S','GU1_FILIAL+GU1_CDGREM','C','C',78} )
//
// Tabela GU2
//
aAdd( aSX2, {'GU2',cPath,'GU2'+cEmpr,'CONTATOS DOS EMITENTES','CONTACTOS DE EMITENTES','ISSUERS CONTACTS',0,'C','','','S','GU2_FILIAL+GU2_CDEMIT+GU2_SEQ','C','C',78} )
//
// Tabela GU3
//
aAdd( aSX2, {'GU3',cPath,'GU3'+cEmpr,'EMITENTES DE TRANSPORTE','EMITENTES DE TRANSPORTE','CARRIER ISSUERS',0,'C','','','S','GU3_FILIAL+GU3_CDEMIT','C','C',78} )
//
// Tabela GU4
//
aAdd( aSX2, {'GU4',cPath,'GU4'+cEmpr,'TIPO X MOTIVO OCORRENCIA','TIPO VS. MOTIVO OCURRENCIA','TYPE X OCCURRENCE REASON',0,'C','','','S','GU4_FILIAL+GU4_CDMOT+GU4_CDTIPO','C','C',78} )
//
// Tabela GU5
//
aAdd( aSX2, {'GU5',cPath,'GU5'+cEmpr,'TIPO DA OCORRENCIA','TIPO DE OCURRENCIA','TYPE OF OCCURRENCE',0,'C','','','S','GU5_FILIAL+GU5_CDTIPO','C','C',78} )
//
// Tabela GU6
//
aAdd( aSX2, {'GU6',cPath,'GU6'+cEmpr,'MOTIVO DA OCORRENCIA','MOTIVO DE OCURRENCIA','OCCURRENCE REASON',0,'C','','','S','GU6_FILIAL+GU6_CDMOT','C','C',78} )
//
// Tabela GU7
//
aAdd( aSX2, {'GU7',cPath,'GU7'+cEmpr,'CIDADES','CIUDADES','CITIES',0,'C','','','S','GU7_FILIAL+GU7_NRCID','C','C',78} )
//
// Tabela GU8
//
aAdd( aSX2, {'GU8',cPath,'GU8'+cEmpr,'VEICULOS','VEHICULOS','VEHICLES',0,'C','','','S','GU8_FILIAL+GU8_CDVEIC','C','C',78} )
//
// Tabela GU9
//
aAdd( aSX2, {'GU9',cPath,'GU9'+cEmpr,'REGIOES','REGIONES','AREAS',0,'C','','','S','GU9_FILIAL+GU9_NRREG','C','C',78} )
//
// Tabela GUA
//
aAdd( aSX2, {'GUA',cPath,'GUA'+cEmpr,'REGIAO X CIDADE','REGION VS. CIUDAD','AREA X CITY',0,'C','','','S','GUA_FILIAL+GUA_NRCID+GUA_NRREG','C','C',78} )
//
// Tabela GUB
//
aAdd( aSX2, {'GUB',cPath,'GUB'+cEmpr,'CLASSIFICACOES DE FRETE','CLASIFICAC. DE FLETE','FREIGHT CLASSIFICATION',0,'C','','','S','GUB_FILIAL+GUB_CDCLFR','C','C',78} )
//
// Tabela GUC
//
aAdd( aSX2, {'GUC',cPath,'GUC'+cEmpr,'COMPONENTE TARIFA X EMITENTE','COMPONENTE TARIFA VS. EMITENTE','COMPONENT FEE X ISSUER',0,'C','','','S','GUC_FILIAL+GUC_CDEMIT+GUC_NRTAB+GUC_NRNEG+GUC_CDFXTV+GUC_NRROTA+GUC_CDCOMP+GUC_EMICOM','C','C',78} )
//
// Tabela GUD
//
aAdd( aSX2, {'GUD',cPath,'GUD'+cEmpr,'UNID. MEDIDA X ATRIB. CALCULO','UNID. MEDIDA VS. ATRIB. CALC.','MEASUREM. UNIT X ATRIB. CALC.',0,'C','','','S','GUD_FILIAL+GUD_UNIMED','C','C',78} )
//
// Tabela GUE
//
aAdd( aSX2, {'GUE',cPath,'GUE'+cEmpr,'CONTA CONTABIL','CUENTA CONTABLE','LEDGER ACCOUNT',0,'C','','','S','GUE_FILIAL+GUE_CTACTB','C','C',78} )
//
// Tabela GUF
//
aAdd( aSX2, {'GUF',cPath,'GUF'+cEmpr,'CONTAS X GRUPOS CONTABEIS','CUENTAS VS. GRUPOS CONTAB.','ACCOUNTS X ACCOUNTING GROUPS',0,'C','','','S','GUF_FILIAL+GUF_GRP1+GUF_GRP2+GUF_GRP3+GUF_GRP4+GUF_GRP5+GUF_GRP6+GUF_GRP7','C','C',78} )
//
// Tabela GUG
//
aAdd( aSX2, {'GUG',cPath,'GUG'+cEmpr,'UNITIZADORES DE CARGA','UNITIZADORES DE CARGA','CARGO UNITILI.',0,'C','','','S','GUG_FILIAL+GUG_CDUNIT','C','C',78} )
//
// Tabela GUH
//
aAdd( aSX2, {'GUH',cPath,'GUH'+cEmpr,'CENTROS DE CUSTO','CENTROS DE COSTO','COST CENTER',0,'C','','','S','GUH_FILIAL+GUH_CCUSTO','C','C',78} )
//
// Tabela GUI
//
aAdd( aSX2, {'GUI',cPath,'GUI'+cEmpr,'FAIXAS DE IRRF','RANGOS DE IRRF','IRRF RANGES',0,'C','','','S','GUI_FILIAL+DTOS(GUI_INIVAL)+GUI_SEQ','C','C',78} )
//
// Tabela GUJ
//
aAdd( aSX2, {'GUJ',cPath,'GUJ'+cEmpr,'Filtro Documento de Carga','Filtro Documento de Carga','Filter Load Document',0,'E','','','S','GUJ_FILIAL+GUJ_CAMPO+GUJ_VALOR','E','E',78} )
//
// Tabela GUK
//
aAdd( aSX2, {'GUK',cPath,'GUK'+cEmpr,'Item Embarcador','Item Embarcador','Shipping Item',0,'C','','','S','GUK_FILIAL+GUK_ITEM','C','C',78} )
//
// Tabela GUL
//
aAdd( aSX2, {'GUL',cPath,'GUL'+cEmpr,'REGIAO X FAIXA DE CEP','REGION VS. RANGO DE CP','AREA X CEP RANGE',0,'C','','','S','GUL_FILIAL+GUL_NRREG+GUL_CEPINI','C','C',78} )
//
// Tabela GUM
//
aAdd( aSX2, {'GUM',cPath,'GUM'+cEmpr,'Centro de Custo x Conta','Centro de Costo vs. Cuenta','Cost Center x Account',0,'C','','','S','GUM_FILIAL+GUM_CCUSTO+GUM_CTACTB','C','C',78} )
//
// Tabela GUP
//
aAdd( aSX2, {'GUP',cPath,'GUP'+cEmpr,'TABELA DE IRRF','TABLA DE IRRF','IRRF TABLE',0,'C','','','S','GUP_FILIAL+DTOS(GUP_INIVAL)','C','C',78} )
//
// Tabela GUQ
//
aAdd( aSX2, {'GUQ',cPath,'GUQ'+cEmpr,'TIPOS DE ITENS','TIPO DE ITEMS','TYPES OF ITEMS',0,'C','','','S','GUQ_FILIAL+GUQ_TPITEM','C','C',78} )
//
// Tabela GUR
//
aAdd( aSX2, {'GUR',cPath,'GUR'+cEmpr,'EXCECOES DE TRIBUTACAO DE ICMS','EXCEC. DE TRIBUT. DE ICMS','ICMS TAX EXCEPTIONS',0,'C','','','S','GUR_FILIAL+GUR_UF+GUR_UFDEST+GUR_TPITEM+GUR_CDTPOP+GUR_TPCLFR+GUR_TRIBT+GUR_TRTRAN+GUR_TRIBR+GUR_TRREM+GUR_TRIBD+GUR_TRDEST+GUR_USO+GUR_CICMS','C','C',78} )
//
// Tabela GUS
//
aAdd( aSX2, {'GUS',cPath,'GUS'+cEmpr,'CONTAS CONTABEIS X FILIAIS','CUENTAS CONTAB VS. SUC.','LEDGER ACCOUNTS X BRANCHES',0,'C','','','S','GUS_FILIAL+GUS_FILCTB','C','C',78} )
//
// Tabela GUT
//
aAdd( aSX2, {'GUT',cPath,'GUT'+cEmpr,'ALIQUOTAS DE ICMS POR UF','ALICUOTAS DE ICMS POR UF','ICMS RATE PER STATE',0,'C','','','S','GUT_FILIAL+GUT_UF','C','C',78} )
//
// Tabela GUU
//
aAdd( aSX2, {'GUU',cPath,'GUU'+cEmpr,'MOTORISTAS E AJUDANTES','CONDUCTORES Y AYUD.','DRIVERS AND HELPERS',0,'C','','','S','GUU_FILIAL+GUU_CDMTR','C','C',78} )
//
// Tabela GUV
//
aAdd( aSX2, {'GUV',cPath,'GUV'+cEmpr,'CONVERSAO UNIDADE MEDIDA','CONVERSION UNIDAD MEDIDA','CONVERSION MEASUR. UNIT',0,'C','','','S','GUV_FILIAL+GUV_UNIDE+GUV_UNIPAR','C','C',78} )
//
// Tabela GUW
//
aAdd( aSX2, {'GUW',cPath,'GUW'+cEmpr,'CALENDARIO PARA FRETES','CALENDARIO PARA FLETES','CALENDAR FOR FREIGHTS',0,'C','','','S','GUW_FILIAL+DTOS(GUW_DATA)','C','C',78} )
//
// Tabela GUX
//
aAdd( aSX2, {'GUX',cPath,'GUX'+cEmpr,'USUARIOS APROV TABELA FRETE','USUARIOS APROB TABLA FLETE','APPROV USERS FREIGHT TABLE',0,'C','','','S','GUX_FILIAL+GUX_USUAPR','C','C',78} )
//
// Tabela GUY
//
aAdd( aSX2, {'GUY',cPath,'GUY'+cEmpr,'COMPONENTE TABELA FRETE','COMPONENTE TABLA FLETE','FREIGHT TABLE COMPONENT',0,'C','','','S','GUY_FILIAL+GUY_CDEMIT+GUY_NRTAB+GUY_NRNEG+GUY_CDCOMP','C','C',78} )
//
// Tabela GUZ
//
aAdd( aSX2, {'GUZ',cPath,'GUZ'+cEmpr,'FAIXA ENTREGA TAB FRETE','RANGO ENTREGA TAB FLETE','DELIVERY RANGE FREIGHT TABLE',0,'C','','','S','GUZ_FILIAL+GUZ_CDEMIT+GUZ_NRTAB+GUZ_NRNEG+GUZ_SEQFAI','C','C',78} )
//
// Tabela GV0
//
aAdd( aSX2, {'GV0',cPath,'GV0'+cEmpr,'TABELA GENERICA CADASTRO','TABLA GENERICA ARCHIVO','GENERIC REGISTRATION TABLE',0,'C','','','S','GV0_FILIAL+GV0_TABELA+GV0_CHAVE','C','C',78} )
//
// Tabela GV1
//
aAdd( aSX2, {'GV1',cPath,'GV1'+cEmpr,'COMPONENTE TARIFA TAB FRETE','COMPONENTE TARIFA TAB FLETE','COMPON FREIGHT TABLE FEE',0,'C','','','S','GV1_FILIAL+GV1_CDEMIT+GV1_NRTAB+GV1_NRNEG+GV1_CDFXTV+GV1_NRROTA+GV1_CDCOMP','C','C',78} )
//
// Tabela GV2
//
aAdd( aSX2, {'GV2',cPath,'GV2'+cEmpr,'COMPONENTE DE FRETE','COMPONENTE DE FLETE','FREIGHT COMPONENT',0,'C','','','S','GV2_FILIAL+GV2_CDCOMP','C','C',78} )
//
// Tabela GV3
//
aAdd( aSX2, {'GV3',cPath,'GV3'+cEmpr,'TIPOS DE VEICULO','TIPOS DE VEHICULO','TYPES OF VEHICLE',0,'C','','','S','GV3_FILIAL+GV3_CDTPVC','C','C',78} )
//
// Tabela GV4
//
aAdd( aSX2, {'GV4',cPath,'GV4'+cEmpr,'TIPOS DE OPERACAO','TIPOS DE OPERACION','TYPES OF OPERATION',0,'C','','','S','GV4_FILIAL+GV4_CDTPOP','C','C',78} )
//
// Tabela GV5
//
aAdd( aSX2, {'GV5',cPath,'GV5'+cEmpr,'TIPOS DE DOCUMENTOS DE CARGA','TIPO DE DOCUMENTOS DE CARGA','TYPES OF CARGO DOCUMENT',0,'C','','','S','GV5_FILIAL+GV5_CDTPDC','C','C',78} )
//
// Tabela GV6
//
aAdd( aSX2, {'GV6',cPath,'GV6'+cEmpr,'TARIFA DA TABELA DE FRETE','TARIFA DE TABLA DE FLETE','FREIGHT TABLE FEE',0,'C','','','S','GV6_FILIAL+GV6_CDEMIT+GV6_NRTAB+GV6_NRNEG+GV6_CDFXTV+GV6_NRROTA','C','C',78} )
//
// Tabela GV7
//
aAdd( aSX2, {'GV7',cPath,'GV7'+cEmpr,'FAIXA/TP VEIC TAB FRETE','RANGO/TP VEIC TAB FLETE','RANGE/TP VEHIC FREIGHT TABLE',0,'C','','','S','GV7_FILIAL+GV7_CDEMIT+GV7_NRTAB+GV7_NRNEG+GV7_CDFXTV','C','C',78} )
//
// Tabela GV8
//
aAdd( aSX2, {'GV8',cPath,'GV8'+cEmpr,'ROTA DA TABELA DE FRETE','RUTA DE LA TABLA DE FLETE','FREIGHT TABLE ROUTE',0,'C','','','S','GV8_FILIAL+GV8_CDEMIT+GV8_NRTAB+GV8_NRNEG+GV8_NRROTA','C','C',78} )
//
// Tabela GV9
//
aAdd( aSX2, {'GV9',cPath,'GV9'+cEmpr,'NEGOCIACAO TABELA DE FRETE','NEGOCIAC. TABLA DE FLETE','NEGOT. FREIGHT TABLE',0,'C','','','S','GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_NRNEG','C','C',78} )
//
// Tabela GVA
//
aAdd( aSX2, {'GVA',cPath,'GVA'+cEmpr,'TABELA DE FRETE','TABLA DE FLETE','FREIGHT TABLE',0,'C','','','S','GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB','C','C',78} )
//
// Tabela GVB
//
aAdd( aSX2, {'GVB',cPath,'GVB'+cEmpr,'COMPONENTE TABELA VINCULO','COMPONENTE TABLA VINCULO','COMPON. RELATION TABLE',0,'C','','','S','GVB_FILIAL+GVB_CDEMIT+GVB_NRTAB+GVB_CDCOMP','C','C',78} )
//
// Tabela GVC
//
aAdd( aSX2, {'GVC',cPath,'GVC'+cEmpr,'OPERAÇÃO','OPERACION','OPERATION',0,'E','','','S','GVC_FILIAL+GVC_CDOPER','E','E',78} )
//
// Tabela GVD
//
aAdd( aSX2, {'GVD',cPath,'GVD'+cEmpr,'Endereços Mercadorias','Direccion Mercaderias','Goods Addresses',0,'E','','','S','GVD_FILIAL+GVD_CDENDE','E','E',78} )
//
// Tabela GVE
//
aAdd( aSX2, {'GVE',cPath,'GVE'+cEmpr,'VISITANTE','VISITANTE','VISITOR',0,'C','','','S','GVE_FILIAL+GVE_CDVISI','C','C',78} )
//
// Tabela GVF
//
aAdd( aSX2, {'GVF',cPath,'GVF'+cEmpr,'Pontos de Controle','Puntos de Control','Control Points',0,'E','','','S','GVF_FILIAL+GVF_CDPTCT','E','E',78} )
//
// Tabela GVG
//
aAdd( aSX2, {'GVG',cPath,'GVG'+cEmpr,'Perguntas','Preguntas','Questions',0,'C','','','S','GVG_FILIAL+GVG_CDPERG','C','C',78} )
//
// Tabela GVH
//
aAdd( aSX2, {'GVH',cPath,'GVH'+cEmpr,'Ponto Controle Pergunta','Punto Control Pregunta','Question Control Point',0,'E','','','S','GVH_FILIAL+GVH_CDPERG+GVH_CDPTCT','E','E',78} )
//
// Tabela GVI
//
aAdd( aSX2, {'GVI',cPath,'GVI'+cEmpr,'Config Operação','Config Operacion','Operat. Config',0,'E','','','S','GVI_FILIAL+GVI_CDOPER+GVI_SEQ','E','E',78} )
//
// Tabela GVJ
//
aAdd( aSX2, {'GVJ',cPath,'GVJ'+cEmpr,'Config Operação Pont Controle','Config Operacion Punto Control','Config Operat Control Point',0,'E','','','S','GVJ_FILIAL+GVJ_CDOPER+GVJ_SEQ+GVJ_CDPTCT+GVJ_ORDEM','E','E',78} )
//
// Tabela GVK
//
aAdd( aSX2, {'GVK',cPath,'GVK'+cEmpr,'Fila Endereço Mercadoria','Cola Direccion Mercaderia','Line Address Good',0,'E','','','S','GVK_FILIAL+GVK_CDENDE+GVK_SEQ','E','E',78} )
//
// Tabela GVL
//
aAdd( aSX2, {'GVL',cPath,'GVL'+cEmpr,'Recorrencia Agendamento','Recurrencia Agendamiento','Scheduling Recurrence',0,'E','','','S','GVL_FILIAL+GVL_CDEMIT+GVL_CDOPER','E','E',78} )
//
// Tabela GVM
//
aAdd( aSX2, {'GVM',cPath,'GVM'+cEmpr,'Restrição','Restriccion','Restriction',0,'E','','','S','GVM_FILIAL+GVM_TPEMIT+GVM_CDEMIT','E','E',78} )
//
// Tabela GVN
//
aAdd( aSX2, {'GVN',cPath,'GVN'+cEmpr,'Tabela Suframa','Tabla Suframa','Suframa Table',0,'C','','','S','GVN_FILIAL+GVN_TABSUF','C','C',78} )
//
// Tabela GVO
//
aAdd( aSX2, {'GVO',cPath,'GVO'+cEmpr,'faixa tabela suframa','intervalo tabla suframa','Suframa table range',0,'C','','','S','GVO_FILIAL+GVO_TABSUF+GVO_SEQ','C','C',78} )
//
// Tabela GVP
//
aAdd( aSX2, {'GVP',cPath,'GVP'+cEmpr,'Usuário patios e portarias','Usuario patios y porterias','Gate and yard user',0,'E','','','S','GVP_FILIAL+GVP_CDUSUR+GVP_CDPTCT','E','E',78} )
//
// Tabela GVT
//
aAdd( aSX2, {'GVT',cPath,'GVT'+cEmpr,'ESPECIES DE DOCUMENTO DE FRETE','ESPECIES DE DOCUMENTO DE FLETE','SPECIES OF FREIGHT DOCUMENT',0,'C','','','S','GVT_FILIAL+GVT_CDESP','C','C',78} )
//
// Tabela GW0
//
aAdd( aSX2, {'GW0',cPath,'GW0'+cEmpr,'TABELA GENERICA MOVIMENTACAO','TABLA GENERICA MOVIMIENTO','GENERIC TRANSACTION TABLE',0,'E','','','S','GW0_FILIAL+GW0_TABELA+GW0_CHAVE','E','E',78} )
//
// Tabela GW1
//
aAdd( aSX2, {'GW1',cPath,'GW1'+cEmpr,'DOCUMENTOS DE CARGA','DOCUMENTOS DE CARGA','CARGO DOCUMENTS',0,'E','','','S','GW1_FILIAL+GW1_EMISDC+GW1_CDTPDC+GW1_SERDC+GW1_NRDC','E','E',78} )
//
// Tabela GW2
//
aAdd( aSX2, {'GW2',cPath,'GW2'+cEmpr,'CONTRATOS COM AUTONOMOS','CONTRATOS CON AUTONOMOS','CONTRACT WITH AUTONOMOUS',0,'E','','','S','GW2_FILIAL+GW2_NRCONT','E','E',78} )
//
// Tabela GW3
//
aAdd( aSX2, {'GW3',cPath,'GW3'+cEmpr,'DOCUMENTOS DE FRETE','DOCUMENTOS DE FLETE','FREIGHT DOCUMENTS',0,'E','','','S','GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)','E','E',78} )
//
// Tabela GW4
//
aAdd( aSX2, {'GW4',cPath,'GW4'+cEmpr,'DOCTOS CARGA DOS DOCTOS FRETE','DOCTOS CARGA DE DOCTOS FLETE','CARGO DOC FROM FREIGHT DOCS',0,'E','','','S','GW4_FILIAL+GW4_EMISDF+GW4_CDESP+GW4_SERDF+GW4_NRDF+DTOS(GW4_DTEMIS)+GW4_EMISDC+GW4_SERDC+GW4_NRDC+GW4_TPDC','E','E',78} )
//
// Tabela GW5
//
aAdd( aSX2, {'GW5',cPath,'GW5'+cEmpr,'VL ADIC CONTRATO','VAL ADIC CONTRATO','CONTRACT ADDITIONAL VALUE',0,'E','','','S','GW5_FILIAL+GW5_NRCONT+GW5_CDVLAD','E','E',78} )
//
// Tabela GW6
//
aAdd( aSX2, {'GW6',cPath,'GW6'+cEmpr,'FATURA DE FRETE','FACTURA DE FLETE','FREIGHT INVOICE',0,'E','','','S','GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT+GW6_DTEMIS','E','E',78} )
//
// Tabela GW7
//
aAdd( aSX2, {'GW7',cPath,'GW7'+cEmpr,'Rateio Contábil Fatura','Prorrateo contable factura','Account Prorate Invoice',0,'E','','','S','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_SEQ','E','E',78} )
//
// Tabela GW8
//
aAdd( aSX2, {'GW8',cPath,'GW8'+cEmpr,'ITENS DO DOCUMENTO DE CARGA','ITEMS DE DOCUMENTO DE CARGA','CARGO DOCUMENT ITEMS',0,'E','','','S','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_SEQ','E','E',78} )
//
// Tabela GW9
//
aAdd( aSX2, {'GW9',cPath,'GW9'+cEmpr,'Rateio Contábil Contrato','Prorrateo contable contrato','Account Prorate Contract',0,'E','','','S','GW9_FILIAL+GW9_NRCONT+GW9_SEQ','E','E',78} )
//
// Tabela GWA
//
aAdd( aSX2, {'GWA',cPath,'GWA'+cEmpr,'MOVIMENTO CONTABIL','MOVIMIENTO CONTABLE','ACCOUNTING MOVEMENT',0,'E','','','S','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_SEQ','E','E',78} )
//
// Tabela GWB
//
aAdd( aSX2, {'GWB',cPath,'GWB'+cEmpr,'UNITIZADORES DO DOCTO DE CARGA','UNITIZADORES DE DOCTO DE CARGA','CARGO DOCT UNIT.',0,'E','','','S','GWB_FILIAL+GWB_EMISDC+GWB_CDTPDC+GWB_SERDC+GWB_NRDC+GWB_CDUNIT','E','E',78} )
//
// Tabela GWD
//
aAdd( aSX2, {'GWD',cPath,'GWD'+cEmpr,'OCORRENCIAS','OCURRENCIAS','OCCURRENCES',0,'E','','','S','GWD_FILIAL+GWD_NROCO','E','E',78} )
//
// Tabela GWF
//
aAdd( aSX2, {'GWF',cPath,'GWF'+cEmpr,'CALCULO DE FRETE','CALCULO DE FLETE','CALCULATION OF FREIGHT',0,'E','','','S','GWF_FILIAL+GWF_NRCALC','E','E',78} )
//
// Tabela GWG
//
aAdd( aSX2, {'GWG',cPath,'GWG'+cEmpr,'TABELA DO CALCULO DE FRETE','TABLA DE CALCULO DE FLETE','FREIGHT CALCULATION TABLE',0,'E','','','S','GWG_FILIAL+GWG_NRCALC+GWG_CDCLFR+GWG_CDTPOP','E','E',78} )
//
// Tabela GWH
//
aAdd( aSX2, {'GWH',cPath,'GWH'+cEmpr,'DOCUMENTO DO CALCULO DE FRETE','DOCUMENTO DE CALCULO DE FLETE','FREIGHT CALCULATION DOC',0,'E','','','S','GWH_FILIAL+GWH_NRCALC+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC','E','E',78} )
//
// Tabela GWI
//
aAdd( aSX2, {'GWI',cPath,'GWI'+cEmpr,'COMPONENTE DO CALCULO DE FRETE','COMPONENTE DE CALCULO DE FLETE','COMPONENT FROM FREIGHT CALCULA',0,'E','','','S','GWI_FILIAL+GWI_NRCALC+GWI_CDCLFR+GWI_CDTPOP+GWI_CDCOMP','E','E',78} )
//
// Tabela GWJ
//
aAdd( aSX2, {'GWJ',cPath,'GWJ'+cEmpr,'PRE-FATURAS DE FRETE','FACT PREV DE FLETE','FREIGHT PRE-INV',0,'E','','','S','GWJ_FILIAL+GWJ_NRPF','E','E',78} )
//
// Tabela GWK
//
aAdd( aSX2, {'GWK',cPath,'GWK'+cEmpr,'RATEIO CONTABIL PRE-FATURA','PRORRATEO CONTABLE FACTURA PRE','ACCOUNT PRORATE PRE-INVOICE',0,'E','','','S','GWK_FILIAL+GWK_NRPF+GWK_SEQ','E','E',78} )
//
// Tabela GWL
//
aAdd( aSX2, {'GWL',cPath,'GWL'+cEmpr,'OCORRENCIA X DOCTO CARGA','OCURRENCIA VS. DOCTO CARGA','OCCURRENCE X LOAD DOC',0,'E','','','S','GWL_FILIAL+GWL_NROCO+GWL_FILDC+GWL_EMITDC+GWL_SERDC+GWL_NRDC+GWL_TPDC','E','E',78} )
//
// Tabela GWM
//
aAdd( aSX2, {'GWM',cPath,'GWM'+cEmpr,'RATEIO CONTABIL DE FRETE','PROR. CONTAB. DE FLETE','FREIGHT ACCOUNTING APPORTIONME',0,'E','','','S','GWM_FILIAL+GWM_TPDOC+GWM_CDESP+GWM_CDTRP+GWM_SERDOC+GWM_NRDOC+DTOS(GWM_DTEMIS)+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC+GWM_GRPCTB','E','E',78} )
//
// Tabela GWN
//
aAdd( aSX2, {'GWN',cPath,'GWN'+cEmpr,'ROMANEIOS DE CARGA','LISTA DE EMBARQ. DE CARGA','TALLY LOAD',0,'E','','','S','GWN_FILIAL+GWN_NRROM','E','E',78} )
//
// Tabela GWO
//
aAdd( aSX2, {'GWO',cPath,'GWO'+cEmpr,'AJUSTE DE FRETE','AJUSTE DE FLETE','FREIGHT ADJUSTMENT',0,'E','','','S','GWO_FILIAL+GWO_NRCALC+DTOS(GWO_DTAJUS)+GWO_HRAJUS','E','E',78} )
//
// Tabela GWU
//
aAdd( aSX2, {'GWU',cPath,'GWU'+cEmpr,'TRECHOS DO ITINERARIO','TRECHOS DEL ITINERARIO','ROUTE PARTS',0,'E','','','S','GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ','E','E',78} )
//
// Tabela GWV
//
aAdd( aSX2, {'GWV',cPath,'GWV'+cEmpr,'Agendamento','Agendamiento','Scheduling',0,'E','','','S','GWV_FILIAL+GWV_NRAGEN','E','E',78} )
//
// Tabela GWW
//
aAdd( aSX2, {'GWW',cPath,'GWW'+cEmpr,'Agendamento Docto Carga','Agendamiento Docto Carga','Cargo Doc Schedul',0,'E','','','S','GWW_FILIAL+GWW_NRAGEN+GWW_CDTPDC+GWW_EMISDC+GWW_SERDC+GWW_NRDC','E','E',78} )
//
// Tabela GWX
//
aAdd( aSX2, {'GWX',cPath,'GWX'+cEmpr,'Agendamento End Mercadoria','Agendaminto End Mercaderia','Good Address Sched',0,'E','','','S','GWX_FILIAL+GWX_NRAGEN+GWX_CDENDE','E','E',78} )
//
// Tabela GWY
//
aAdd( aSX2, {'GWY',cPath,'GWY'+cEmpr,'Agendam Tipo Veículo','Agendam Tipo Vehiculo','Tp vehicle Schedu',0,'E','','','S','GWY_FILIAL+GWY_NRAGEN+GWY_CDTPVC','E','E',78} )
//
// Tabela GWZ
//
aAdd( aSX2, {'GWZ',cPath,'GWZ'+cEmpr,'Agendamento Visitante','Agendamiento Visitante','Vistor Scheduling',0,'E','','','S','GWZ_FILIAL+GWZ_NRAGEN+GWZ_CDVISI','E','E',78} )
//
// Tabela GX1
//
aAdd( aSX2, {'GX1',cPath,'GX1'+cEmpr,'Agendamento Motorista','Agendamiento Conductor','Driver Scheduling',0,'E','','','S','GX1_FILIAL+GX1_NRAGEN+GX1_CDMTR','E','E',78} )
//
// Tabela GX2
//
aAdd( aSX2, {'GX2',cPath,'GX2'+cEmpr,'Agendamento Restrição','Agendamiento Restriccion','Restriction Scheduling',0,'E','','','S','GX2_FILIAL+GX2_NRAGEN+GX2_SEQ','E','E',78} )
//
// Tabela GX3
//
aAdd( aSX2, {'GX3',cPath,'GX3'+cEmpr,'Movimentação','Movimiento','Movement',0,'E','','','S','GX3_FILIAL+GX3_NRMOV','E','E',78} )
//
// Tabela GX4
//
aAdd( aSX2, {'GX4',cPath,'GX4'+cEmpr,'Movimentação Ponto Controle','Movimiento Punto Control','Control Point Transaction',0,'E','','','S','GX4_FILIAL+GX4_NRMOV+GX4_CDPTCT+GX4_SEQ','E','E',78} )
//
// Tabela GX5
//
aAdd( aSX2, {'GX5',cPath,'GX5'+cEmpr,'Movimen Ponto Cotrole Pergunta','Movim PUnto Cotrol Pregunta','Trans Control Point Question',0,'E','','','S','GX5_FILIAL+GX5_NRMOV+GX5_CDPTCT+GX5_SEQ+GX5_CDPERG','E','E',78} )
//
// Tabela GX6
//
aAdd( aSX2, {'GX6',cPath,'GX6'+cEmpr,'Movimentação Veículo','Movimiento Vehiculo','Vehicle Transaction',0,'E','','','S','GX6_FILIAL+GX6_NRMOV+GX6_CDVEIC','E','E',78} )
//
// Tabela GX7
//
aAdd( aSX2, {'GX7',cPath,'GX7'+cEmpr,'Movimentação Visitante','Movimiento Visitante','Vistior Movementation',0,'E','','','S','GX7_FILIAL+GX7_NRMOV+GX7_CDVISI','E','E',78} )
//
// Tabela GX8
//
aAdd( aSX2, {'GX8',cPath,'GX8'+cEmpr,'Movimentação Motorista','Movimiento Conductor','Driver Movementation',0,'E','','','S','GX8_FILIAL+GX8_NRMOV+GX8_CDMTR','E','E',78} )
//
// Tabela GXA
//
aAdd( aSX2, {'GXA',cPath,'GXA'+cEmpr,'Movim Pto Controle Doc Carga','Movim Pto Control Doc Carga','Cargo Doc cont Point Transc',0,'E','','','S','GXA_FILIAL+GXA_NRMOV+GXA_CDPTCT+GXA_SEQ+GXA_CDTPDC+GXA_EMISDC+GXA_SERDC+GXA_NRDC','E','E',78} )
//
// Tabela GXB
//
aAdd( aSX2, {'GXB',cPath,'GXB'+cEmpr,'Movimen Ponto Controle Chamado','Movim.Punto Control Llamado','Call Contr Point Transact',0,'E','','','S','GXB_FILIAL+GXB_NRMOV+GXB_CDPTCT+GXB_PTSEQ+GXB_SEQ','E','E',78} )
//
// Tabela GXE
//
aAdd( aSX2, {'GXE',cPath,'GXE'+cEmpr,'LOTE CONTABIL PARA INTEGRACAO','LOTE CONTAB. PARA INTEGRAC.','ACCOUNTING LOT FOR INTEGRATION',0,'E','','','S','GXE_FILIAL+GXE_CODLOT','E','E',78} )
//
// Tabela GXF
//
aAdd( aSX2, {'GXF',cPath,'GXF'+cEmpr,'LANCAMENTO CONTABIL INTEGRACAO','ASTO. CONTAB. INTEGRAC.','INTREGRATION ACCOUNTING ENTRY',0,'E','','','S','GXF_FILIAL+GXF_CODLOT+GXF_SEQ','E','E',78} )
//
// Tabela GXG
//
aAdd( aSX2, {'GXG',cPath,'GXG'+cEmpr,'EDI - DOCUMENTOS DE FRETE','EDI - DOCUMENTOS DE FLETE','EDI - FREIGHT DOCUMENTS',0,'E','','','S','GXG_FILIAL+GXG_NRIMP','E','E',78} )
//
// Tabela GXH
//
aAdd( aSX2, {'GXH',cPath,'GXH'+cEmpr,'EDI - DOC CARGA DO DOC FRETE','EDI - DOC CARGA DEL DOC FLETE','EDI - CARGO DOC OF FREIGHT DOC',0,'E','','','S','GXH_FILIAL+GXH_NRIMP+GXH_SEQ','E','E',78} )
//
// Tabela GXI
//
aAdd( aSX2, {'GXI',cPath,'GXI'+cEmpr,'EDI FATURA FRETE','EDI FACTURA FLETE','EDI FREIGHT INVOICE',0,'E','','','S','GXI_FILIAL+GXI_NRIMP','E','E',78} )
//
// Tabela GXJ
//
aAdd( aSX2, {'GXJ',cPath,'GXJ'+cEmpr,'EDI - DOC FRETE FATURA','EDI - DOC FLETE FACTURA','EDI - INVOICE FREIGHT DOC',0,'E','','','S','GXJ_FILIAL+GXJ_NRIMP+GXJ_SEQ','E','E',78} )
//
// Tabela GXL
//
aAdd( aSX2, {'GXL',cPath,'GXL'+cEmpr,'EDI - OCORRENCIAS DE ENTREGA','EDI - OCURRENCIAS DE ENTREGA','EDI - DELIVERY OCCURRENCES',0,'E','','','S','GXL_FILIAL+GXL_NRIMP','E','E',78} )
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
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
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
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			Else
				cTexto += "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
				 "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela GU1
//
aAdd( aSIX, {'GU1','1','GU1_FILIAL+GU1_CDGREM','Grupo','Grupo','Group','S','','','S'} )
aAdd( aSIX, {'GU1','2','GU1_FILIAL+GU1_DSGREM+GU1_CDGREM','Descricao + Grupo','Descripcion + Grupo','Description + Group','S','','GU1_DESCR','S'} )
aAdd( aSIX, {'GU1','3','GU1_FILIAL+GU1_SIT+GU1_CDGREM','Situacao + Grupo','Situacion + Grupo','Situation + Group','S','','GU1_SIT','S'} )
//
// Tabela GU2
//
aAdd( aSIX, {'GU2','1','GU2_FILIAL+GU2_CDEMIT+GU2_SEQ','Cod Emit + Sequencia','Cod Emisor + Secuencia','Issuer Cd. + Sequence','S','','CODEMITSEQ','S'} )
aAdd( aSIX, {'GU2','2','GU2_FILIAL+GU2_CDEMIT+GU2_NOME','Cod Emit + Nome','Cod Emisor + Nombre','Issuer Cd. + Name','S','','CDEMITNOME','S'} )
aAdd( aSIX, {'GU2','3','GU2_FILIAL+GU2_CDEMIT+GU2_PSEUD','Cod Emit + Atende por','Cod Emisor + Apodo','Issuer Cd. + Known as','S','','CDEMITPSEU','S'} )
aAdd( aSIX, {'GU2','4','GU2_FILIAL+GU2_CDEMIT+GU2_RECPRE','Cod Emit + Rec Pre-fat','Cod Emisor + Rec Pre-fact','Issuer Cd. + Rec Pre-inv','S','','CDEMITPRE','S'} )
//
// Tabela GU3
//
aAdd( aSIX, {'GU3','1','GU3_FILIAL+GU3_CDEMIT','Cod Emitente','Cod Emisor','Cod Issuer','S','','CODIGO','S'} )
aAdd( aSIX, {'GU3','2','GU3_FILIAL+GU3_NMEMIT','Nome','Nombre','Name','S','','NOME','S'} )
aAdd( aSIX, {'GU3','3','GU3_FILIAL+GU3_NMABRV','Nome Abrev','Nombre Abrev','Name Abrev','S','','NOME ABREV','S'} )
aAdd( aSIX, {'GU3','4','GU3_FILIAL+GU3_NMFAN','Nome Fant','Nombre Fant','Trade Name','S','','NOME FANT','S'} )
aAdd( aSIX, {'GU3','5','GU3_FILIAL+GU3_TRANSP','Transp?','¿Transp?','Carrier','S','','TRANSP','S'} )
aAdd( aSIX, {'GU3','6','GU3_FILIAL+GU3_AUTON','Autonomo?','¿Autonomo?','Autonomous','S','','AUTONOMO','S'} )
aAdd( aSIX, {'GU3','7','GU3_FILIAL+GU3_NRCID','Nr Cidade','Nr Ciudad','City No.','S','','CIDADE','S'} )
aAdd( aSIX, {'GU3','8','GU3_FILIAL+DTOS(GU3_DTIMPL)','Dt Cadastro','Fc Registro','Registr. Dt','S','','DT CADASTR','S'} )
aAdd( aSIX, {'GU3','9','GU3_FILIAL+GU3_CDGREM','Cod Grupo','Cod Grupo','Group Cd.','S','','GRUPO','S'} )
aAdd( aSIX, {'GU3','A','GU3_FILIAL+GU3_ORIGEM','Origem','Origen','Origin','S','','ORIGEM','S'} )
aAdd( aSIX, {'GU3','B','GU3_FILIAL+GU3_IDFED','CNPJ/CPF','RFC/CPF','CNPJ/CPF','S','','IDFEDERAL','S'} )
//
// Tabela GU4
//
aAdd( aSIX, {'GU4','1','GU4_FILIAL+GU4_CDMOT+GU4_CDTIPO','Motivo + Tipo','Motivo + Tipo','Reason + Type','S','','','S'} )
aAdd( aSIX, {'GU4','2','GU4_FILIAL+GU4_CDTIPO','Tipo','Tipo','Type','S','','','S'} )
//
// Tabela GU5
//
aAdd( aSIX, {'GU5','1','GU5_FILIAL+GU5_CDTIPO','Tipo','Tipo','Type','S','','','S'} )
aAdd( aSIX, {'GU5','2','GU5_FILIAL+GU5_DESC','Descricao','Descripcion','Description','S','','','S'} )
//
// Tabela GU6
//
aAdd( aSIX, {'GU6','1','GU6_FILIAL+GU6_CDMOT','Motivo','Motivo','Reason','S','','','S'} )
aAdd( aSIX, {'GU6','2','GU6_FILIAL+GU6_DESC','Descricao','Descripcion','Description','S','','','S'} )
//
// Tabela GU7
//
aAdd( aSIX, {'GU7','1','GU7_FILIAL+GU7_NRCID','Cidade','Ciudad','City','S','','','S'} )
aAdd( aSIX, {'GU7','2','GU7_FILIAL+GU7_NMCID+GU7_CDPAIS','Nome + Pais','Nombre + Pais','Name + Country','S','','','S'} )
aAdd( aSIX, {'GU7','3','GU7_FILIAL+GU7_NMCID+GU7_CDUF','Nome + Estado','Nombre + Estado','Name + State','S','','NOMEUF','S'} )
//
// Tabela GU8
//
aAdd( aSIX, {'GU8','1','GU8_FILIAL+GU8_CDVEIC','Cod Veiculo','Cod Vehiculo','Vehicle Cd','S','','PK','S'} )
aAdd( aSIX, {'GU8','2','GU8_FILIAL+GU8_PLACA','Placa','Matricula','Plate','S','','PLACA','S'} )
aAdd( aSIX, {'GU8','3','GU8_FILIAL+GU8_CDPROP+GU8_CDVEIC','Proprietário + Cod Veiculo','Propietario + Cod Vehiculo','Owner + Vehicle Cd','S','','PROPRIETAR','S'} )
aAdd( aSIX, {'GU8','4','GU8_FILIAL+GU8_TPPROP+GU8_CDVEIC','Tipo Prop + Cod Veiculo','Tipo Prop + Cod Vehiculo','Owner Type + Vehicle Cd','S','','TIPO PROP','S'} )
aAdd( aSIX, {'GU8','5','GU8_FILIAL+GU8_CDTPVC+GU8_CDPROP+GU8_CDVEIC','Tipo Veiculo + Proprietário + Cod Veiculo','Tip Vehiculo + Propietario + Cod Vehiculo','Vehicle Type + Owner + Vehicle Cd','S','','TIPO VEIC','S'} )
aAdd( aSIX, {'GU8','6','GU8_FILIAL+GU8_SIT+GU8_CDPROP+GU8_CDVEIC','Situacao + Proprietário + Cod Veiculo','Situacion + Propietario + Cod Vehiculo','Situation + Owner + Vehicle Cd','S','','SITUACAO','S'} )
//
// Tabela GU9
//
aAdd( aSIX, {'GU9','1','GU9_FILIAL+GU9_NRREG','Regiao','Region','Region','S','','','S'} )
aAdd( aSIX, {'GU9','2','GU9_FILIAL+GU9_NMREG','Nome','Nombre','Name','S','','','S'} )
aAdd( aSIX, {'GU9','3','GU9_FILIAL+GU9_CDUF+GU9_NRREG','Estado + Regiao','Estado + Region','State + Region','S','','','S'} )
//
// Tabela GUA
//
aAdd( aSIX, {'GUA','1','GUA_FILIAL+GUA_NRREG+GUA_NRCID','Regiao + Cidade','Region + Ciudad','Region + City','S','','','S'} )
aAdd( aSIX, {'GUA','2','GUA_FILIAL+GUA_NRCID','Cidade','Ciudad','City','S','','','S'} )
//
// Tabela GUB
//
aAdd( aSIX, {'GUB','1','GUB_FILIAL+GUB_CDCLFR','Classific','Clasificacio','Classificati','S','','PK','S'} )
aAdd( aSIX, {'GUB','2','GUB_FILIAL+GUB_SIT+GUB_CDCLFR','Situacao + Classific','Situacion + Clasificacio','Situation + Classificati','S','','SIT+COD','S'} )
aAdd( aSIX, {'GUB','3','GUB_FILIAL+GUB_DSCLFR','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
//
// Tabela GUC
//
aAdd( aSIX, {'GUC','1','GUC_FILIAL+GUC_CDEMIT+GUC_NRTAB+GUC_NRNEG+GUC_CDFXTV+GUC_NRROTA+GUC_CDCOMP+GUC_EMICOM','Emitente + Tabela + Negociacao + Seq Faixa + Rota + Componente + Clien','Emisor + Tabla + Negociacion + Sec Faja + Ruta + Componente + Cliente','Issuer + Table + Negotiation + Seq Range + Route + Component + Custome','S','','','S'} )
//
// Tabela GUD
//
aAdd( aSIX, {'GUD','1','GUD_FILIAL+GUD_UNIMED','Unid. Medida','Unid. Medida','Unit Measur.','S','','','S'} )
//
// Tabela GUE
//
aAdd( aSIX, {'GUE','1','GUE_FILIAL+GUE_CTACTB','Cta Contabil','Cta Contable','Led. Account','S','','','S'} )
//
// Tabela GUF
//
aAdd( aSIX, {'GUF','1','GUF_FILIAL+GUF_GRP1+GUF_GRP2+GUF_GRP3+GUF_GRP4+GUF_GRP5+GUF_GRP6+GUF_GRP7','Grupo 1 + Grupo 2 + Grupo 3 + Grupo 4 + Grupo 5 + Grupo 6 + Grupo 7','Grupo 1 + Grupo 2 + Grupo 3 + Grupo 4 + Grupo 5 + Grupo 6 + Grupo 7','Group 1 + Group 2 + Group 3 + Group 4 + Group 5 + Group 6 + Group 7','S','','','S'} )
aAdd( aSIX, {'GUF','2','GUF_FILIAL+GUF_CTFRET+GUF_CCFRET','Conta Frete + CCusto Frete','Cuenta Flete + CCosto Flete','Freight Acct + Freight CC','S','','','S'} )
aAdd( aSIX, {'GUF','3','GUF_FILIAL+GUF_CCFRET+GUF_CTFRET','CCusto Frete + Conta Frete','CCosto Flete + Cuenta Flete','Freight CC + Freight Acct','S','','','S'} )
//
// Tabela GUG
//
aAdd( aSIX, {'GUG','1','GUG_FILIAL+GUG_CDUNIT','Unitizador','Unitizador','Unitizer','S','','PK','S'} )
aAdd( aSIX, {'GUG','2','GUG_FILIAL+GUG_DSUNIT','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
//
// Tabela GUH
//
aAdd( aSIX, {'GUH','1','GUH_FILIAL+GUH_CCUSTO','Cent. Custo','CentroCosto','Cost Center','S','','','S'} )
//
// Tabela GUI
//
aAdd( aSIX, {'GUI','1','GUI_FILIAL+DTOS(GUI_INIVAL)+GUI_SEQ','Dt Ini Val + Sequencia','Fch Ini Val + Secuencia','Ini Due Dt + Sequence','S','','','S'} )
//
// Tabela GUJ
//
aAdd( aSIX, {'GUJ','1','GUJ_FILIAL+GUJ_CAMPO+GUJ_VALOR','Campo + Valor','Campo + Valor','Field + Value','S','','','S'} )
aAdd( aSIX, {'GUJ','2','GUJ_FILIAL+GUJ_TABELA+GUJ_CAMPO','Tabela + Campo','Tabla + Campo','Table + Field','S','','','S'} )
//
// Tabela GUK
//
aAdd( aSIX, {'GUK','1','GUK_FILIAL+GUK_ITEM','Item','Item','Item','S','','','S'} )
//
// Tabela GUL
//
aAdd( aSIX, {'GUL','1','GUL_FILIAL+GUL_NRREG+GUL_CEPINI','Regiao + CEP Inicial','Region + CP Inicial','Region + In. Post. Cd','S','','','S'} )
aAdd( aSIX, {'GUL','2','GUL_FILIAL+GUL_CEPINI+GUL_CEPFIM','CEP Inicial + CEP Final','CP Inicial + CP Final','In. Post. Cd + Fin. Post.Cd','S','','','S'} )
//
// Tabela GUM
//
aAdd( aSIX, {'GUM','1','GUM_FILIAL+GUM_CCUSTO+GUM_CTACTB','Centro Custo + Conta Ctb','Centro Costo + Cta Contable','Cost Center + Ledger','S','','','S'} )
aAdd( aSIX, {'GUM','2','GUM_FILIAL+GUM_CTACTB+GUM_CCUSTO','Conta Ctb + Centro Custo','Cta Contable + Centro Costo','Ledger + Cost Center','S','','','S'} )
//
// Tabela GUP
//
aAdd( aSIX, {'GUP','1','GUP_FILIAL+DTOS(GUP_INIVAL)','Dt Ini Val','Fch Ini Val','Ini Due Dt','S','','','S'} )
//
// Tabela GUQ
//
aAdd( aSIX, {'GUQ','1','GUQ_FILIAL+GUQ_TPITEM','Tipo de Item','Tipo de Item','Item Type','S','','PK','S'} )
aAdd( aSIX, {'GUQ','2','GUQ_FILIAL+GUQ_SIT+GUQ_TPITEM','SItuacao + Tipo de Item','SItuacion + Tipo de Item','Status + Item Type','S','','SIT+COD','S'} )
aAdd( aSIX, {'GUQ','3','GUQ_FILIAL+GUQ_DSTPIT','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
//
// Tabela GUR
//
aAdd( aSIX, {'GUR','1','GUR_FILIAL+GUR_UF+GUR_UFDEST+GUR_TPITEM+GUR_CDTPOP+GUR_TPCLFR+GUR_TRIBT+GUR_TRTRAN+GUR_TRIBR+GUR_TRREM+GUR_TRIBD+GUR_TRDEST+GUR_USO','UF + UF Dest + Tipo Item + Tipo Oper + Clas Frete + Transp Contr + Reg','UF + UF Dest + Tipo Item + Tipo Oper + Clas Flete + Transp Contr + Reg','State + Dest. State + Item Type + Tp.Oper. + Freight Clas + Taxp.Trasf','S','','PK','S'} )
aAdd( aSIX, {'GUR','2','GUR_FILIAL+GUR_UF+GUR_PRIOR','UF + Prioridade','UF + Prioridad','State + Priority','S','','UF','S'} )
//
// Tabela GUS
//
aAdd( aSIX, {'GUS','1','GUS_FILIAL+GUS_FILCTB','Filial','Filial','Branch','S','','','S'} )
//
// Tabela GUT
//
aAdd( aSIX, {'GUT','1','GUT_FILIAL+GUT_UF','Unid Feder','Unid Feder','State','S','','PK','S'} )
//
// Tabela GUU
//
aAdd( aSIX, {'GUU','1','GUU_FILIAL+GUU_CDMTR','Cod Mot/Ajud','Cod Con/Ayud','Driv/Assist','S','','PK','S'} )
aAdd( aSIX, {'GUU','2','GUU_FILIAL+GUU_IDFED','CPF','RFC','CPF','S','','CPF','S'} )
aAdd( aSIX, {'GUU','3','GUU_FILIAL+GUU_NMMTR','Nome','Nombre','Name','S','','NOME','S'} )
aAdd( aSIX, {'GUU','4','GUU_FILIAL+GUU_PSEUD','Pseud/Apelid','Seudo/Apodo','Pseud/Nickn','S','','APELIDO','S'} )
aAdd( aSIX, {'GUU','5','GUU_FILIAL+GUU_CDTRP+GUU_TPMTR','Transp + Tipo','Transp + Tipo','Carrier + Type','S','','TRANSP','S'} )
aAdd( aSIX, {'GUU','6','GUU_FILIAL+GUU_SIT+GUU_TPMTR','Sit Mot/Ajud + Tipo','Sit Mot/Ayud + Tipo','Driv/Assist + Type','S','','SITUACAO','S'} )
//
// Tabela GUV
//
aAdd( aSIX, {'GUV','1','GUV_FILIAL+GUV_UNIDE+GUV_UNIPAR','Unid. De + Unid. Para','Unid. De + Unid. Para','Unit from + Unit To','S','','','S'} )
aAdd( aSIX, {'GUV','2','GUV_FILIAL+GUV_UNIPAR+GUV_UNIDE','Unid. Para + Unid. De','Unid. Para + Unid. De','Unit To + Unit from','S','','','S'} )
//
// Tabela GUW
//
aAdd( aSIX, {'GUW','1','GUW_FILIAL+DTOS(GUW_DATA)','Data','Fecha','Date','S','','PK','S'} )
aAdd( aSIX, {'GUW','2','GUW_FILIAL+GUW_TPDIA+DTOS(GUW_DATA)','Tipo Dia + Data','Tipo Dia + Fecha','Day Type + Date','S','','TIPODIA','S'} )
//
// Tabela GUX
//
aAdd( aSIX, {'GUX','1','GUX_FILIAL+GUX_USUAPR','Cod Usu Apr','Cod Usu Apr','Appr.Usr. Co','S','','','S'} )
//
// Tabela GUY
//
aAdd( aSIX, {'GUY','1','GUY_FILIAL+GUY_CDEMIT+GUY_NRTAB+GUY_NRNEG+GUY_CDCOMP','Emitente + Tabela + Negociacao + Componente','Emisor + Tabla + Negociacion + Componente','Issuer + Table + Negotiation + Component','S','','','S'} )
aAdd( aSIX, {'GUY','2','GUY_FILIAL+GUY_CDEMIT+GUY_NRTAB+GUY_CDCOMP','Emitente + Tabela + Componente','Emisor + Tabla + Componente','Issuer + Table + Component','S','','PK2','S'} )
//
// Tabela GUZ
//
aAdd( aSIX, {'GUZ','1','GUZ_FILIAL+GUZ_CDEMIT+GUZ_NRTAB+GUZ_NRNEG+GUZ_SEQFAI','Emitente + Tabela + Negociacao + Seqüencia','Emisor + Tabla + Negociacion + Secuencia','Issuer + Table + Negotiation + Sequence','S','','','S'} )
//
// Tabela GV0
//
aAdd( aSIX, {'GV0','1','GV0_FILIAL+GV0_TABELA+GV0_CHAVE','TABELA + CHAVE','TABLA + CLAVE','TABLE + KEY','S','','','S'} )
//
// Tabela GV1
//
aAdd( aSIX, {'GV1','1','GV1_FILIAL+GV1_CDEMIT+GV1_NRTAB+GV1_NRNEG+GV1_CDFXTV+GV1_NRROTA+GV1_CDCOMP','Emitente + Tabela + Negociacao + Seq Faixa + Rota + Componente','Emisor + Tabla + Negociacion + Sec Rango + Ruta + Componente','Issuer + Table + Negotiation + Range Seq. + Route + Component','S','','','S'} )
//
// Tabela GV2
//
aAdd( aSIX, {'GV2','1','GV2_FILIAL+GV2_CDCOMP','Componente','Componente','Component','S','','','S'} )
aAdd( aSIX, {'GV2','2','GV2_FILIAL+GV2_DSCOMP','Descricao','Descripcion','Description','S','','','S'} )
//
// Tabela GV3
//
aAdd( aSIX, {'GV3','1','GV3_FILIAL+GV3_CDTPVC','Tipo Veiculo','Tipo Vehicul','Vehicle Type','S','','PK','S'} )
aAdd( aSIX, {'GV3','2','GV3_FILIAL+GV3_DSTPVC','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
aAdd( aSIX, {'GV3','3','GV3_FILIAL+GV3_SIT+GV3_CDTPVC','Situacao + Tipo Veiculo','Situacion + Tipo Vehicul','Situation + Vehicle Type','S','','SITUACAO','S'} )
//
// Tabela GV4
//
aAdd( aSIX, {'GV4','1','GV4_FILIAL+GV4_CDTPOP','Tipo Oper','Tipo Oper','Oper Type','S','','PK','S'} )
aAdd( aSIX, {'GV4','2','GV4_FILIAL+GV4_SIT+GV4_CDTPOP','Situacao + Tipo Oper','Situacion + Tipo Oper','Situation + Oper Type','S','','SITUACAO','S'} )
aAdd( aSIX, {'GV4','3','GV4_FILIAL+GV4_DSTPOP','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
//
// Tabela GV5
//
aAdd( aSIX, {'GV5','1','GV5_FILIAL+GV5_CDTPDC','Tipo Docto','Tipo Docto','Doc. Type','S','','PK','S'} )
aAdd( aSIX, {'GV5','2','GV5_FILIAL+GV5_DSTPDC','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
aAdd( aSIX, {'GV5','3','GV5_FILIAL+GV5_SIT+GV5_CDTPDC','Situacao + Tipo Docto','Situacion + Tipo Docto','Situation + Doc. Type','S','','SITUACAO','S'} )
//
// Tabela GV6
//
aAdd( aSIX, {'GV6','1','GV6_FILIAL+GV6_CDEMIT+GV6_NRTAB+GV6_NRNEG+GV6_CDFXTV+GV6_NRROTA','Emitente + Tabela + Negociacao + Seq Faixa + Rota','Emisor + Tabla + Negociacion + Sec Rango + Ruta','Issuer + Table + Negotiation + Range Seq. + Route','S','','','S'} )
//
// Tabela GV7
//
aAdd( aSIX, {'GV7','1','GV7_FILIAL+GV7_CDEMIT+GV7_NRTAB+GV7_NRNEG+GV7_CDFXTV','Emitente + Tabela + Negociacao + Seq Faixa','Emisor + Tabla + Negociacion + Sec Rango','Issuer + Table + Negotiation + Range Seq.','S','','','S'} )
aAdd( aSIX, {'GV7','2','GV7_FILIAL+GV7_CDEMIT+GV7_NRTAB+GV7_NRNEG+GV7_CDTPVC','Emitente + Tabela + Negociacao + Tipo Veículo','Emisor + Tabla + Negociacion + Tipo Vehic.','Issuer + Table + Negotiation + Vehicle Type','S','','','S'} )
//
// Tabela GV8
//
aAdd( aSIX, {'GV8','1','GV8_FILIAL+GV8_CDEMIT+GV8_NRTAB+GV8_NRNEG+GV8_NRROTA','Emitente + Tabela + Negociacao + Rota','Emisor + Tabla + Negociacion + Ruta','Issuer + Table + Negotiation + Route','S','','','S'} )
//
// Tabela GV9
//
aAdd( aSIX, {'GV9','1','GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_NRNEG','Emitente + Tabela + Negociacao','Emisor + Tabla + Negociacion','Issuer + Table + Negotiation','S','','','S'} )
aAdd( aSIX, {'GV9','2','GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_CDCLFR+GV9_CDTPOP+DTOS(GV9_DTVALI)','Emitente + Tabela + Class Frete + Tipo Oper. + Vigencia De','Emisor + Tabla + Clase Flete + Tipo Oper. + Vigencia De','Issuer + Table + Freight Clas + Oper Type + Date from','S','','','S'} )
//
// Tabela GVA
//
aAdd( aSIX, {'GVA','1','GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB','Emitente + Tabela','Emisor + Tabla','Issuer + Table','S','','','S'} )
aAdd( aSIX, {'GVA','2','GVA_FILIAL+GVA_EMIVIN+GVA_TABVIN','Emit. Base + Tabela Base','Emit. Base + Tabla Base','Base Issuer + Base Tb','S','','','S'} )
//
// Tabela GVB
//
aAdd( aSIX, {'GVB','1','GVB_FILIAL+GVB_CDEMIT+GVB_NRTAB+GVB_CDCOMP','Emitente + Tabela + Componente','Emisor + Tabla + Componente','Issuer + Table + Component','S','','','S'} )
//
// Tabela GVC
//
aAdd( aSIX, {'GVC','1','GVC_FILIAL+GVC_CDOPER','Operação','Operacion','Operation','S','','','S'} )
//
// Tabela GVD
//
aAdd( aSIX, {'GVD','1','GVD_FILIAL+GVD_CDENDE','Endereço','Direccion','Address','S','','','S'} )
//
// Tabela GVE
//
aAdd( aSIX, {'GVE','1','GVE_FILIAL+GVE_CDVISI','Visitante','Visitante','Visitor','S','','','N'} )
//
// Tabela GVF
//
aAdd( aSIX, {'GVF','1','GVF_FILIAL+GVF_CDPTCT','Pto. Control','Pto. Control','ControlPoint','S','','','S'} )
//
// Tabela GVG
//
aAdd( aSIX, {'GVG','1','GVG_FILIAL+GVG_CDPERG','Pergunta','Pregunta','Question','S','','','S'} )
//
// Tabela GVH
//
aAdd( aSIX, {'GVH','1','GVH_FILIAL+GVH_CDPERG+GVH_CDPTCT','Pergunta + Pto Controle','Pregunta + Pto Control','Question + Control Pt','S','','','S'} )
aAdd( aSIX, {'GVH','2','GVH_FILIAL+GVH_CDPTCT+GVH_CDPERG','Pto Controle + Pergunta','Pto Control + Pregunta','Control Pt + Question','S','','','S'} )
//
// Tabela GVI
//
aAdd( aSIX, {'GVI','1','GVI_FILIAL+GVI_CDOPER+GVI_SEQ','Operação + Seq','Operacion + Sec','Operation + Seq','S','','','S'} )
//
// Tabela GVJ
//
aAdd( aSIX, {'GVJ','1','GVJ_FILIAL+GVJ_CDOPER+GVJ_SEQ+GVJ_CDPTCT+GVJ_ORDEM','Operação + Sequencia + Pto Controle + Ordem','Operacion + Secuencia + Pto Control + Orden','Operation + Sequence + Control Pt + Order','S','','','S'} )
aAdd( aSIX, {'GVJ','2','GVJ_FILIAL+GVJ_CDPTCT+GVJ_ORDEM+GVJ_CDOPER+GVJ_SEQ','Pto Controle + Ordem + Operação + Sequencia','Pto Control + Orden + Operacion + Secuencia','Control Pt + Order + Operation + Sequence','S','','','S'} )
//
// Tabela GVK
//
aAdd( aSIX, {'GVK','1','GVK_FILIAL+GVK_CDENDE+GVK_SEQ','Endereço + Sequencia','Direccion + Secuencia','Address + Sequence','S','','','S'} )
aAdd( aSIX, {'GVK','2','GVK_FILIAL+GVK_NRMOV+GVK_CDPTCT+GVK_PTSEQ','Nr Movimento + Pto Controle + Seq Pto Ct','Nr Movimient + Pto Control + Sec Pto Ct','Transact Nm + Cnt Point + Ctrl Pt. Seq','S','','','S'} )
//
// Tabela GVL
//
aAdd( aSIX, {'GVL','1','GVL_FILIAL+GVL_CDEMIT+GVL_CDOPER','Cod Emitente + Operação','Cod Emisor + Operacion','Iss. Cd + Operation','S','','','S'} )
aAdd( aSIX, {'GVL','2','GVL_FILIAL+GVL_CDOPER','Operação','Operacion','Operation','S','','','S'} )
//
// Tabela GVM
//
aAdd( aSIX, {'GVM','1','GVM_FILIAL+GVM_TPEMIT+GVM_CDEMIT','Tipo + Código','Tipo + Codigo','Type + Code','S','','','S'} )
//
// Tabela GVN
//
aAdd( aSIX, {'GVN','1','GVN_FILIAL+GVN_TABSUF','Tab Suframa','Tab Suframa','Suframa Tabl','S','','','S'} )
aAdd( aSIX, {'GVN','2','GVN_FILIAL+DTOS(GVN_INIVIG)+GVN_TABSUF','Dt Ini Vig + Tab Suframa','Fch Ini Vig + Tab Suframa','Eff Start Dt + Suframa Tabl','S','','','S'} )
//
// Tabela GVO
//
aAdd( aSIX, {'GVO','1','GVO_FILIAL+GVO_TABSUF+GVO_SEQ','Cod Tab Suf + Seq Fx Suf','Cod Tab Suf + Sec Rg Suf','Suf Tab Code + Suf Rng Seq','S','','','S'} )
//
// Tabela GVP
//
aAdd( aSIX, {'GVP','1','GVP_FILIAL+GVP_CDUSUR+GVP_CDPTCT','usuario + Pto. Control','Usuario + Pto. Control','User + Cont.Pto.','S','','','S'} )
//
// Tabela GVT
//
aAdd( aSIX, {'GVT','1','GVT_FILIAL+GVT_CDESP','Especie','Especie','Type','S','','PK','S'} )
aAdd( aSIX, {'GVT','2','GVT_FILIAL+GVT_DSESP','Descricao','Descripcion','Description','S','','DESCRICAO','S'} )
aAdd( aSIX, {'GVT','3','GVT_FILIAL+GVT_SIT+GVT_CDESP','Situacao + Especie','Situacion + Especie','Situation + Type','S','','SITUACAO','S'} )
//
// Tabela GW0
//
aAdd( aSIX, {'GW0','1','GW0_FILIAL+GW0_TABELA+GW0_CHAVE','TABELA + CHAVE','TABLA + CLAVE','TABLE + KEY','S','','PK','S'} )
//
// Tabela GW1
//
aAdd( aSIX, {'GW1','1','GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Tipo Docto + Emissor + Serie + Numero','Tipo Docto + Emisor + Serie + Numero','Doc. Type + Issuer + Series + Number','S','','PK','S'} )
aAdd( aSIX, {'GW1','2','GW1_FILIAL+GW1_SIT+DTOS(GW1_DTIMPL)','Situacao + Dt Implant','Situacion + Fc Implement','Situation + Depl. Dt','S','','SIT+DTIMPL','S'} )
aAdd( aSIX, {'GW1','3','GW1_FILIAL+GW1_ENVEDI+DTOS(GW1_DTIMPL)','Enviado EDI + Dt Implant','Enviado EDI + Fc Implement','EDI Sent + Depl. Dt','S','','EDI','S'} )
aAdd( aSIX, {'GW1','4','GW1_FILIAL+DTOS(GW1_DTEMIS)+GW1_EMISDC','Data Emissao + Emissor','Fecha Emis. + Emisor','Issue Date + Issuer','S','','DTEMISS','S'} )
aAdd( aSIX, {'GW1','5','GW1_FILIAL+GW1_ORIGEM+DTOS(GW1_DTIMPL)','Origem + Dt Implant','Origen + Fc Implement','Origin + Depl. Dt','S','','ORIGEM','S'} )
aAdd( aSIX, {'GW1','6','GW1_FILIAL+GW1_CDREM+DTOS(GW1_DTIMPL)','Remetente + Dt Implant','Remitente + Fc Implement','Sender + Depl. Dt','S','','REMETENTE','S'} )
aAdd( aSIX, {'GW1','7','GW1_FILIAL+GW1_CDDEST+DTOS(GW1_DTIMPL)','Destinatario + Dt Implant','Destinatario + Fc Implement','Recipient + Depl. Dt','S','','DESTINAT','S'} )
aAdd( aSIX, {'GW1','8','GW1_FILIAL+GW1_NRDC','Numero','Numero','Number','S','','NRDC','S'} )
aAdd( aSIX, {'GW1','9','GW1_FILIAL+GW1_NRROM+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Nr Romaneio + Tipo Docto + Emissor + Serie + Numero','Nr Lis Embar + Tipo Docto + Emisor + Serie + Numero','Manif.Dt. + Doc. Type + Issuer + Series + Number','S','','ROMANEIO','S'} )
aAdd( aSIX, {'GW1','A','GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC','Tipo Docto + Emissor + Serie + Numero','Tipo Docto + Emisor + Serie + Numero','Doc. Type + Issuer + Series + Number','S','','','S'} )
aAdd( aSIX, {'GW1','B','GW1_FILIAL+GW1_SERDC+GW1_NRDC','Serie + Numero','Serie + Numero','Series + Number','S','','SERNRDC','S'} )
//
// Tabela GW2
//
aAdd( aSIX, {'GW2','1','GW2_FILIAL+GW2_NRCONT','Nr Contrato','Nr Contrato','Contract No.','S','','','S'} )
aAdd( aSIX, {'GW2','2','GW2_FILIAL+GW2_CDPROP+GW2_NRCONT','Proprietario + Nr Contrato','Propietario + Nr Contrato','Owner + Contract No.','S','','','S'} )
//
// Tabela GW3
//
aAdd( aSIX, {'GW3','1','GW3_FILIAL+GW3_CDESP+GW3_EMISDF+GW3_SERDF+GW3_NRDF+DTOS(GW3_DTEMIS)','Especie + Emissor + Serie + Nr Documento + Dt Emissao','Especie + Emisor + Serie + Nr Documento + Fc Emision','Type + Issuer + Series + Document Nm + Issue Dt','S','','PK','S'} )
aAdd( aSIX, {'GW3','2','GW3_FILIAL+GW3_CDREM+DTOS(GW3_DTENT)','Remetente + Data Entrada','Remitente + Fecha Entrad','Sender + Inflow Date','S','','REMETENTE','S'} )
aAdd( aSIX, {'GW3','3','GW3_FILIAL+GW3_CDDEST+DTOS(GW3_DTENT)','Destinatario + Data Entrada','Destinatario + Fecha Entrad','Recipient + Inflow Date','S','','DESTINATAR','S'} )
aAdd( aSIX, {'GW3','4','GW3_FILIAL+GW3_CDCONS+DTOS(GW3_DTENT)','Consignat + Data Entrada','Consignat + Fecha Entrad','Consignee + Inflow Date','S','','CONSIGNAT','S'} )
aAdd( aSIX, {'GW3','5','GW3_FILIAL+DTOS(GW3_DTENT)','Data Entrada','Fecha Entrad','Inflow Date','S','','DT ENTRADA','S'} )
aAdd( aSIX, {'GW3','6','GW3_FILIAL+GW3_SITFIS+DTOS(GW3_DTENT)','Sit Fiscal + Data Entrada','Sit Fiscal + Fecha Entrad','Fiscal Statu + Inflow Date','S','','SIT FISCAL','S'} )
aAdd( aSIX, {'GW3','7','GW3_FILIAL+GW3_SIT+DTOS(GW3_DTENT)','GW3_SIT+Data Entrada','GW3_SIT+Fecha Entrad','GW3_SIT+Inflow Date','S','','SIT DOCTO','S'} )
aAdd( aSIX, {'GW3','8','GW3_FILIAL+GW3_FILFAT+GW3_EMIFAT+GW3_SERFAT+GW3_NRFAT+DTOS(GW3_DTEMFA)','Filial Fat + Emis Fatura + Serie Fatura + Nr Fatura + Dt Emis Fat','Suc. Fact. + Emis Factura + Serie Factur + Nr Factura + Fc Emis Fact','Inv. branch + Invoice Issu + Invoice Seri + Invoice Nmb + Inv Issue Dt','S','','FATURA','S'} )
aAdd( aSIX, {'GW3','9','GW3_FILIAL+GW3_SERDF+GW3_NRDF','Serie + Nr Documento','Serie + Nr Documento','Series + Document Nm','S','','SERNRDF','S'} )
aAdd( aSIX, {'GW3','A','GW3_FILIAL+GW3_EMISDF+GW3_SERDF+GW3_NRDF','Emissor + Serie + Nr Documento','Emisor + Serie + Nr Documento','Issuer + Series + Document Nm','S','','CHAVEEDI','S'} )
//
// Tabela GW4
//
aAdd( aSIX, {'GW4','1','GW4_FILIAL+GW4_EMISDF+GW4_CDESP+GW4_SERDF+GW4_NRDF+DTOS(GW4_DTEMIS)+GW4_EMISDC+GW4_SERDC+GW4_NRDC+GW4_TPDC','Emissor DF + Especie Doc + Serie DF + Numero DF + Data Emissao + Emiss','Emisor DF + Especie Doc + Serie DF + Numero DF + Fecha Emis. + Emisor','DF Issuer + Doc Type + DF Series + DF Nmb + Issue Date + Issuer DC + C','S','','PK','S'} )
aAdd( aSIX, {'GW4','2','GW4_FILIAL+GW4_EMISDC+GW4_SERDC+GW4_NRDC+GW4_TPDC','Emissor DC + Serie DC + Nr Doc Carga + Tp Doc Carga','Emisor DC + Serie DC + Nr Doc Carga + Tp Doc Carga','Issuer DC + C.Doc. serie + Cargo Doc Nr + Cargo Doc Tp','S','','DC','S'} )
//
// Tabela GW5
//
aAdd( aSIX, {'GW5','1','GW5_FILIAL+GW5_NRCONT+GW5_CDVLAD','Contrato + Ident. Valor','Contrato + Ident. Valor','Contract + Ident. Value','S','','','S'} )
//
// Tabela GW6
//
aAdd( aSIX, {'GW6','1','GW6_FILIAL+GW6_EMIFAT+GW6_SERFAT+GW6_NRFAT','Emissor + Serie + Nr Fatura','Emisor + Serie + Nr Factura','Issuer + Series + Invoice Nmb','S','','','S'} )
//
// Tabela GW7
//
aAdd( aSIX, {'GW7','1','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_SEQ','Emissor + Serie + Nr Fatura + Dt Emissao + Sequência','Emisor + Serie + Num Factura + Fch.Emisión + Secuencia','Issuer + Series + Invoice No. + Issue Date + Sequence','S','','','S'} )
aAdd( aSIX, {'GW7','2','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_CTACTB+GW7_CCUSTO+GW7_LANCTO+GW7_TRANS','Emissor + Serie + Nr Fatura + Dt Emissao + Cta Contábil + Centro Custo','Emisor + Serie + Num Factura + Fch.Emisión + Cta Contable + Centro Cos','Issuer + Series + Invoice No. + Issue Date + Ledger Acct. + Cost Cente','S','','','S'} )
//
// Tabela GW8
//
aAdd( aSIX, {'GW8','1','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_ITEM','Tipo Docto + Emissor + Serie + Numero Docto + Item','Tipo Docto + Emisor + Serie + Numero Docto + Item','Doc. Type + Issuer + Series + Doc Nmb + Item','S','','PK','S'} )
aAdd( aSIX, {'GW8','2','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_SEQ','Tipo Docto + Emissor + Serie + Numero Docto + Sequencia','Tipo Docto + Emisor + Serie + Numero Docto + Secuencia','Doc. Type + Issuer + Series + Doc Nmb + Sequence','S','','SEQUENCIA','S'} )
//
// Tabela GW9
//
aAdd( aSIX, {'GW9','1','GW9_FILIAL+GW9_NRCONT+GW9_SEQ','Nr Contrato + Sequencia','Nr Contrato + Secuencia','Contract No. + Sequence','S','','','S'} )
aAdd( aSIX, {'GW9','2','GW9_FILIAL+GW9_NRCONT+GW9_CTACTB+GW9_CCUSTO+GW9_LANCTO+GW9_TRANS','Nr Contrato + Cta Contábil + Centro Custo + Lancto + Tp Trans','Nr Contrato + Cta Contable + Centro Costo + Asiento + Tp Trans','Contract No. + Ledger Acct. + Cost Center + Entry +','S','','','S'} )
//
// Tabela GWA
//
aAdd( aSIX, {'GWA','1','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_SEQ','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
aAdd( aSIX, {'GWA','2','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_CTACRE+GWA_CTADEB+GWA_SITCTB','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
aAdd( aSIX, {'GWA','3','GWA_FILIAL+GWA_TPDOC+GWA_NRDOC','Tipo Docto + Nr. Docto','Tipo Docto + Nr. Docto','Doc. Type + Doc Number','S','','','S'} )
aAdd( aSIX, {'GWA','4','GWA_FILIAL+GWA_CODLOT+DTOS(GWA_DTMOV)','Cod Lot + Data Movto.','Cod Lot + Fecha Movto.','Lot Code + Date Movto.','S','','CODLOTE','S'} )
aAdd( aSIX, {'GWA','5','GWA_FILIAL+DTOS(GWA_DTMOV)','Data Movto.','Fecha Movto.','Date Movto.','S','','DTMOVTO','S'} )
aAdd( aSIX, {'GWA','6','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_CTACRE+GWA_CCCRE+GWA_CTADEB+GWA_CCDEB+GWA_SITCTB','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
//
// Tabela GWB
//
aAdd( aSIX, {'GWB','1','GWB_FILIAL+GWB_NRDC','Numero Docto','Numero Docto','Doc Nmb','S','','NR DOCTO','S'} )
aAdd( aSIX, {'GWB','2','GWB_FILIAL+GWB_CDTPDC+GWB_EMISDC+GWB_SERDC+GWB_NRDC+GWB_CDUNIT','Tipo Docto + Emis Docto + Serie + Numero Docto + Cod Unitiz','Tipo Docto + Emis Docto + Serie + Numero Docto + Cod Unitiz','Doc. Type + Doc.Issuer + Series + Doc Nmb + Unitiz. Cd.','S','','PKEY','S'} )
//
// Tabela GWD
//
aAdd( aSIX, {'GWD','1','GWD_FILIAL+GWD_NROCO','Ocorrencia','Ocurrencia','Ocurrence','S','','','S'} )
aAdd( aSIX, {'GWD','2','GWD_FILIAL+GWD_CDTIPO+GWD_CDMOT','Tipo + Motivo','Tipo + Motivo','Type + Reason','S','','','S'} )
aAdd( aSIX, {'GWD','3','GWD_FILIAL+GWD_NRMOV+GWD_CDPTCT','Nr Mov + Pto Controle','Nr Mov + Pto Control','Trans. No. + Control Poin','S','','','S'} )
//
// Tabela GWF
//
aAdd( aSIX, {'GWF','1','GWF_FILIAL+GWF_NRCALC','Calculo','Calculo','Calculation','S','','','S'} )
aAdd( aSIX, {'GWF','2','GWF_FILIAL+GWF_NRCONT','Nr Contrato','Nr Contrato','Contract No.','S','','','S'} )
aAdd( aSIX, {'GWF','3','GWF_FILIAL+GWF_FILPRE+GWF_NRPREF','Fil. Pre-fat + Nr Pre-fat.','Suc. Pre-fac + Nr Pre-fact.','Pre-Inv Bran + Pre Inv Nmb','S','','','S'} )
aAdd( aSIX, {'GWF','4','GWF_FILIAL+GWF_NRROM','Romaneio','List Embarqu','Manifest','S','','','S'} )
//
// Tabela GWG
//
aAdd( aSIX, {'GWG','1','GWG_FILIAL+GWG_NRCALC+GWG_CDCLFR+GWG_CDTPOP','Calculo + Class Frete + Tipo Oper.','Calculo + Clasif Flete + Tipo Oper.','Calculation + Freight Clas + Oper Type','S','','','S'} )
aAdd( aSIX, {'GWG','2','GWG_FILIAL+GWG_CDEMIT+GWG_NRTAB+GWG_NRNEG','Emitente + Tabela + Negociacao','Emisor + Tabla + Negociacion','Issuer + Table + Negot.','S','','NRNEG','S'} )
//
// Tabela GWH
//
aAdd( aSIX, {'GWH','1','GWH_FILIAL+GWH_NRCALC+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC','Calculo + Tipo Docto + Emissor DC + Serie + Numero DC','Calculo + Tipo Docto + Emisor DC + Serie + Numero DC','Calculation + Doc. Type + Issuer DC + Series + DC Nmb','S','','','S'} )
aAdd( aSIX, {'GWH','2','GWH_FILIAL+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC+GWH_NRCALC','Tipo Docto + Emissor DC + Serie + Numero DC + Calculo','Tipo Docto + Emisor DC + Serie + Numero DC + Calculo','Doc. Type + Issuer DC + Series + DC Nmb + Calculation','S','','','S'} )
//
// Tabela GWI
//
aAdd( aSIX, {'GWI','1','GWI_FILIAL+GWI_NRCALC+GWI_CDCLFR+GWI_CDTPOP+GWI_CDCOMP','Calculo + Class Frete + Tipo Oper. + Componente','Calculo + Class Flete + Tipo Oper. + Componente','Calculation + Freight Clas + Oper Type + Component','S','','','S'} )
//
// Tabela GWJ
//
aAdd( aSIX, {'GWJ','1','GWJ_FILIAL+GWJ_NRPF','Pre-fatura','Pre-factura','Pre-Invoice','S','','PK','S'} )
aAdd( aSIX, {'GWJ','2','GWJ_FILIAL+GWJ_CDTRP+GWJ_SIT','Transp + SItuacao','Transp + SItuacion','Carrier + Status','S','','TRANSP','S'} )
aAdd( aSIX, {'GWJ','3','GWJ_FILIAL+DTOS(GWJ_DTIMPL)+GWJ_NRPF','Dt Criacao + Pre-fatura','Fch Creacion + Pre-factura','Creation Dt + Pre-Invoice','S','','DATAIMPL','S'} )
aAdd( aSIX, {'GWJ','4','GWJ_FILIAL+DTOS(GWJ_DTENV)+GWJ_NRPF','Data Envio + Pre-fatura','Fecha Envio + Pre-factura','Submission D + Pre-Invoice','S','','DATA ENV','S'} )
aAdd( aSIX, {'GWJ','5','GWJ_FILIAL+DTOS(GWJ_DTCANC)+GWJ_NRPF','Data Cancel + Pre-fatura','Fecha Anul. + Pre-factura','Canc.Date + Pre-Invoice','S','','DATA CANC','S'} )
aAdd( aSIX, {'GWJ','6','GWJ_FILIAL+GWJ_SIT+DTOS(GWJ_DTIMPL)','SItuacao + Dt Criacao','SItuacion + Fch Creacion','Status + Creation Dt','S','','SITUACAO','S'} )
aAdd( aSIX, {'GWJ','7','GWJ_FILIAL+GWJ_FILFAT+GWJ_EMIFAT+GWJ_SERFAT+GWJ_NRFAT','Filial Fat + Emis Fatura + Serie Fatura + Nr Fatura','Suc. Fact. + Emis Factura + Serie Factur + Nr Factura','Inv. Branch + Inv. Issue + Invoice Ser. + Invoice Nmb','S','','','S'} )
//
// Tabela GWK
//
aAdd( aSIX, {'GWK','1','GWK_FILIAL+GWK_NRPF+GWK_SEQ','Pré-fatura + Sequência','Factur.Previ + Secuencia','Pre Invoice + Sequence','S','','','S'} )
aAdd( aSIX, {'GWK','2','GWK_FILIAL+GWK_NRPF+GWK_CTACTB+GWK_CCUSTO+GWK_LANCTO+GWK_TRANS','Pré-fatura + Cta Contábil + Centro Custo + Lancto + Tp Trans','Factur.Previ + Cta Contable + Centro Costo + Asiento + Tp Trans','Pre Invoice + Ledger Acct. + Cost Center + Entry + Tp.Trans.','S','','','S'} )
//
// Tabela GWL
//
aAdd( aSIX, {'GWL','1','GWL_FILIAL+GWL_NROCO+GWL_FILDC+GWL_EMITDC+GWL_SERDC+GWL_NRDC','Ocorrencia + Filial DC + Emit DC + Serie DC + Numero DC','Ocurrencia + Sucursal DC + Emisor DC + Serie DC + Numero DC','Occurrence + Branch DC + Issuer DC + C.D.Series + DC Nmb','S','','','S'} )
aAdd( aSIX, {'GWL','2','GWL_FILIAL+GWL_NRDC+GWL_FILDC+GWL_EMITDC+GWL_SERDC+GWL_NROCO','Numero DC + Filial DC + Emit DC + Serie DC + Ocorrencia','Numero DC + Sucursal DC + Emisor DC + Serie DC + Ocurrencia','DC Nmb + Branch DC + Issuer DC + C.D.Series + Occurrence','S','','DC','S'} )
//
// Tabela GWM
//
aAdd( aSIX, {'GWM','1','GWM_FILIAL+GWM_TPDOC+GWM_CDESP+GWM_CDTRP+GWM_SERDOC+GWM_NRDOC+GWM_DTEMIS+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC+GWM_GRPCTB','Tipo Docto + Especie DF + Transp. + Serie Docto + Nr Docto + Data Emis','Tipo Docto + Especie DF + Transp. + Serie Docto + Nr Docto + Fecha Emi','Doc. Type + Specie DF + Carrier + Doc. Series + Doc Nmb + Issue Date +','S','','','S'} )
aAdd( aSIX, {'GWM','2','GWM_FILIAL+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC','Tipo DC + Emissor DC + Serie DC + Nr DC','Tipo DC + Emisor DC + Serie DC + Nr DC','LD Type + Issuer DC + C.D.Series + DC Nm','S','','','S'} )
//
// Tabela GWN
//
aAdd( aSIX, {'GWN','1','GWN_FILIAL+GWN_NRROM','Nr Romaneio','Nr Lista Emb','Manifest Nr','S','','PK','S'} )
aAdd( aSIX, {'GWN','2','GWN_FILIAL+GWN_CDTRP+GWN_SIT','Transp + Situacao','Transp + Situacion','Carrier + Situation','S','','TRANSP','S'} )
aAdd( aSIX, {'GWN','3','GWN_FILIAL+DTOS(GWN_DTIMPL)','Data Criacao','Fecha Creac.','Creation Dt','S','','DATA CRIAC','S'} )
aAdd( aSIX, {'GWN','4','GWN_FILIAL+DTOS(GWN_DTSAI)','Dt Said/Entr','Fc Salid/Ent','Outf/Inf Dt','S','','DT SAI/ENT','S'} )
aAdd( aSIX, {'GWN','5','GWN_FILIAL+GWN_CDTPOP','Tipo Oper','Tipo Oper','Oper Type','S','','TIPOPER','S'} )
//
// Tabela GWO
//
aAdd( aSIX, {'GWO','1','GWO_FILIAL+GWO_NRCALC+DTOS(GWO_DTAJUS)+GWO_HRAJUS','Nr Calculo + Dt Ajuste + Hr Ajuste','Nr Calculo + Fc Ajuste + Hr Ajuste','Calcul. No. + Adjustm. Dt. + Adjust Hr','S','','','S'} )
aAdd( aSIX, {'GWO','2','GWO_FILIAL+GWO_SITAJU+GWO_NRCALC','Sit Ajuste + Nr Calculo','Sit Ajuste + Nr Calculo','Adj.Status + Calcul. No.','S','','SITUACAO','S'} )
//
// Tabela GWU
//
aAdd( aSIX, {'GWU','1','GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+GWU_SERDC+GWU_NRDC+GWU_SEQ','Tipo Docto + Emissor + Serie + Numero Docto + Sequencia','Tipo Docto + Emisor + Serie + Numero Docto + Secuencia','Doc. Type + Issuer + Series + Doc Nmb + Sequence','S','','PK','S'} )
aAdd( aSIX, {'GWU','2','GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+DTOS(GWU_DTENT)+GWU_HRENT','Tipo Docto + Emissor + Dt Entrega + Hora Entrega','Tipo Docto + Emisor + Fch Entrega + Hora Entrega','Doc. Type + Issuer + Deliv. Date + Deliv. Time','S','','ENTREGA','S'} )
aAdd( aSIX, {'GWU','3','GWU_FILIAL+GWU_CDTPDC+GWU_EMISDC+DTOS(GWU_DTPENT)+GWU_HRPENT','Tipo Docto + Emissor + Dt Prev Entr + Hr Prev Entr','Tipo Docto + Emisor + Fc Prev Entr + Hr Prev Entr','Doc. Type + Issuer + Est Deliv Dt + Del Exp hr','S','','PREVENTREG','S'} )
aAdd( aSIX, {'GWU','4','GWU_FILIAL+GWU_NRDC','Numero Docto','Numero Docto','Doc Nmb','S','','NRDOCTO','S'} )
//
// Tabela GWV
//
aAdd( aSIX, {'GWV','1','GWV_FILIAL+GWV_NRAGEN','Agendamento','Agendamiento','Scheduling','S','','','S'} )
aAdd( aSIX, {'GWV','2','GWV_FILIAL+GWV_CDOPER','Cod Operação','Cod Operacio','Operation Cd','S','','','S'} )
aAdd( aSIX, {'GWV','3','GWV_FILIAL+GWV_CDEMIT','Emitente','Emisor','Issuer','S','','','S'} )
aAdd( aSIX, {'GWV','4','GWV_FILIAL+GWV_NRMOV','Nr Mov','Nr Mov','Mov. Nr.','S','','','S'} )
aAdd( aSIX, {'GWV','5','GWV_FILIAL+GWV_CDEMIT+DTOS(GWV_DTAGEN)+GWV_HRAGEN','Emitente + Dt Agend + Hr Agend','Emisor + Fc Agenda + Hr Agend','Issuer + Sched Dt + Sched Hour','S','','','S'} )
//
// Tabela GWW
//
aAdd( aSIX, {'GWW','1','GWW_FILIAL+GWW_NRAGEN+GWW_CDTPDC+GWW_EMISDC+GWW_SERDC+GWW_NRDC','Nr Agend + Tipo Docto + Emissor + Serie + Nr Doc Carga','Nr Program + Tipo Docto + Emisor + Serie + Nr Doc Carga','Sched. Nr. + Type Doct + Issuer + Series + Shp Doc Nr.','S','','','S'} )
aAdd( aSIX, {'GWW','2','GWW_FILIAL+GWW_CDTPDC+GWW_EMISDC+GWW_SERDC+GWW_NRDC','Tipo Docto + Emissor + Serie + Nr Doc Carga','Tipo Docto + Emisor + Serie + Nr Doc Carga','Type Doct + Issuer + Series + Shp Doc Nr.','S','','','S'} )
//
// Tabela GWX
//
aAdd( aSIX, {'GWX','1','GWX_FILIAL+GWX_NRAGEN+GWX_CDENDE','Nr Agend + Cod Ender','Nr Program + Cod.Direccio','Sched. Nr. + Addr. Code','S','','','S'} )
//
// Tabela GWY
//
aAdd( aSIX, {'GWY','1','GWY_FILIAL+GWY_NRAGEN+GWY_CDTPVC','Nr Agend + Tipo Veiculo','Nr Program + Tipo Vehic.','Sched. Nr. + Vehicle Type','S','','','S'} )
aAdd( aSIX, {'GWY','2','GWY_FILIAL+GWY_CDTPVC','Tipo Veiculo','Tipo Vehic.','Vehicle Type','S','','','S'} )
//
// Tabela GWZ
//
aAdd( aSIX, {'GWZ','1','GWZ_FILIAL+GWZ_NRAGEN+GWZ_CDVISI','Nr Agend + Cod Visit','Nr Program + Cod.Visit.','Sched. Nr. + Vist. Cd','S','','','S'} )
aAdd( aSIX, {'GWZ','2','GWZ_FILIAL+GWZ_CDVISI','Cod Visit','Cod.Visit.','Vist. Cd','S','','','S'} )
//
// Tabela GX1
//
aAdd( aSIX, {'GX1','1','GX1_FILIAL+GX1_NRAGEN+GX1_CDMTR','Nr Agend + Cod Mot/Ajud','Nr Agendam + Cod Con/Ayud','Sched. No. + Cd Driv/Assi','S','','','S'} )
aAdd( aSIX, {'GX1','2','GX1_FILIAL+GX1_CDMTR','Cod Mot/Ajud','Cod Con/Ayud','Cd Driv/Assi','S','','','S'} )
//
// Tabela GX2
//
aAdd( aSIX, {'GX2','1','GX2_FILIAL+GX2_NRAGEN+GX2_SEQ','Nr Agend + Sequencia','Nr Program + Secuencia','Sched. Nr. + Sequence','S','','','S'} )
//
// Tabela GX3
//
aAdd( aSIX, {'GX3','1','GX3_FILIAL+GX3_NRMOV','Nr Mov','Nr Mov','Mov. Nr.','S','','','S'} )
aAdd( aSIX, {'GX3','2','GX3_FILIAL+GX3_CDOPER+GX3_SEQ','Cod Operação + Sequencia','Cod Operacio + Secuencia','Opert Cd + Sequence','S','','','S'} )
aAdd( aSIX, {'GX3','3','GX3_FILIAL+GX3_CDEMIT','Cod Emitente','Cod Emisor','Issuer Cd','S','','','S'} )
//
// Tabela GX4
//
aAdd( aSIX, {'GX4','1','GX4_FILIAL+GX4_NRMOV+GX4_CDPTCT+GX4_SEQ','Nr Mov + Pto Controle + Sequência','Nr Mov + Pto Control + Secuencia','Mov. Nr. + Ctrl Point + Sequence','S','','','S'} )
aAdd( aSIX, {'GX4','2','GX4_FILIAL+GX4_CDENDE','Cod Endereço','Cod Direccio','Address Code','S','','','S'} )
aAdd( aSIX, {'GX4','3','GX4_FILIAL+GX4_CDPTCT+GX4_SEQ','Pto Controle + Sequência','Pto Control + Secuencia','Ctrl Point + Sequence','S','','','S'} )
aAdd( aSIX, {'GX4','4','GX4_FILIAL+GX4_NRMOV+GX4_SEQ+GX4_CDPTCT','Nr Mov + Sequência + Pto Controle','Nr Mov + Secuencia + Pto Control','Mov. Nr. + Sequence + Ctrl Point','S','','','S'} )
//
// Tabela GX5
//
aAdd( aSIX, {'GX5','1','GX5_FILIAL+GX5_NRMOV+GX5_CDPTCT+GX5_SEQ+GX5_CDPERG','Nr Mov + Pto Controle + Seq + Cod Pergunta','Nr Mov + Pto Control + Sec + Cod Pregunta','Transact Nmb + Cont Point + Seq + Quest Cd','S','','','S'} )
//
// Tabela GX6
//
aAdd( aSIX, {'GX6','1','GX6_FILIAL+GX6_NRMOV+GX6_CDVEIC','Nr Mov + Cod Veículo','Nr Mov + Cod.Vehiculo','Mov. Nr. + Veh Cd','S','','','S'} )
aAdd( aSIX, {'GX6','2','GX6_FILIAL+GX6_CDVEIC','Cod Veículo','Cod.Vehiculo','Veh Cd','S','','','S'} )
//
// Tabela GX7
//
aAdd( aSIX, {'GX7','1','GX7_FILIAL+GX7_NRMOV+GX7_CDVISI','Nr Mov + Visitante','Nr Mov + Visitante','Mov. Nr. + Visitor','S','','','S'} )
aAdd( aSIX, {'GX7','2','GX7_FILIAL+GX7_CDVISI','Visitante','Visitante','Visitor','S','','','S'} )
//
// Tabela GX8
//
aAdd( aSIX, {'GX8','1','GX8_FILIAL+GX8_NRMOV+GX8_CDMTR','Nr Mov + Cod Mot/Aju','Nr Movim + Cod Cond/Ayu','Movem Nmb + Cd. Driv/Ass','S','','','S'} )
aAdd( aSIX, {'GX8','2','GX8_FILIAL+GX8_CDMTR','Cod Mot/Aju','Cod Cond/Ayu','Cd. Driv/Ass','S','','','S'} )
//
// Tabela GXA
//
aAdd( aSIX, {'GXA','1','GXA_FILIAL+GXA_NRMOV+GXA_CDPTCT+GXA_SEQ+GXA_CDTPDC+GXA_EMISDC+GXA_SERDC+GXA_NRDC','Nr mov + Pto Controle + Seq + Tipo DC + Emissor + Serie + Nr Doc Carga','Nr mov + Pto Control + Sec + Tipo DC + Emisor + Serie + Nr Doc Carga','Transac Nmb + Control Poin + Seq + CD Type + Issuer + Series + Ship. D','S','','','S'} )
aAdd( aSIX, {'GXA','2','GXA_FILIAL+GXA_CDTPDC+GXA_EMISDC+GXA_SERDC+GXA_NRDC','Tipo DC + Emissor + Serie + Nr Doc Carga','Tipo DC + Emisor + Serie + Nr Doc Carga','CD Type + Issuer + Series + Ship. Doc Nr','S','','','S'} )
//
// Tabela GXB
//
aAdd( aSIX, {'GXB','1','GXB_FILIAL+GXB_NRMOV+GXB_CDPTCT+GXB_PTSEQ+GXB_SEQ','Nr Mov + Pto Controle + Seq PT + Sequencia','Nr Mov + Pto Control + Sec PT + Secuencia','Mov. Nr. + Ctrl Point + PT Seq. + Sequence','S','','','S'} )
//
// Tabela GXE
//
aAdd( aSIX, {'GXE','1','GXE_FILIAL+GXE_CODLOT','Cod Lote','Cod Lote','Lot Cd','S','','LOTE','S'} )
aAdd( aSIX, {'GXE','2','GXE_FILIAL+GXE_FILDE+GXE_FILATE+DTOS(GXE_DTDE)+DTOS(GXE_DTATE)','Filial De + Filial Ate + Data De + Data Ate','De Sucursal + A Sucursal + De Fecha + Fecha Ate','Branch De + Branch Ate + Date From + Date To','S','','PERIODO','S'} )
aAdd( aSIX, {'GXE','3','GXE_FILIAL+GXE_SIT+DTOS(GXE_DTCRIA)','Situacao + Data Criacao','Situacion + Fecha Creac.','Status + Creation Dt','S','','SITUACAO','S'} )
aAdd( aSIX, {'GXE','4','GXE_FILIAL+DTOS(GXE_DTDE)','Data De','De Fecha','Date From','S','','DATADE','S'} )
//
// Tabela GXF
//
aAdd( aSIX, {'GXF','1','GXF_FILIAL+GXF_CODLOT+GXF_SEQ','Cod Lote + Sequencia','Cod Lote + Secuencia','Lot Cd + Sequence','S','','CHAVE','S'} )
//
// Tabela GXG
//
aAdd( aSIX, {'GXG','1','GXG_FILIAL+GXG_NRIMP','Seq Import','Sec Import','Imp.Seq.','S','','PK','S'} )
aAdd( aSIX, {'GXG','2','GXG_FILIAL+DTOS(GXG_DTIMP)','Data Import','Fecha Import','Date Import','S','','','S'} )
aAdd( aSIX, {'GXG','3','GXG_FILIAL+GXG_EMISDF+DTOS(GXG_DTIMP)','Emissor + Data Import','Emisor + Fecha Import','Issuer + Date Import','S','','','S'} )
aAdd( aSIX, {'GXG','4','GXG_FILIAL+GXG_EDISIT+GXG_NRIMP','Sit EDI + Seq Import','Sit EDI + Sec Import','EDI Status + Imp.Seq.','S','','','S'} )
//
// Tabela GXH
//
aAdd( aSIX, {'GXH','1','GXH_FILIAL+GXH_NRIMP+GXH_SEQ','Nr Import + Sequencial','Nº Import + Secuencial','Imp.No. + Sequence','S','','PK','S'} )
//
// Tabela GXI
//
aAdd( aSIX, {'GXI','1','GXI_FILIAL+GXI_NRIMP','Seq Import','Sec Import','Imp.Seq.','S','','PK','S'} )
aAdd( aSIX, {'GXI','2','GXI_FILIAL+DTOS(GXI_DTIMP)','Data Import','Fecha Import','Import Date','S','','','S'} )
aAdd( aSIX, {'GXI','3','GXI_FILIAL+GXI_EMIFAT+DTOS(GXI_DTIMP)+GXI_EDIARQ','Emissor + Data Import + Arquivo','Emisor + Fecha Import + Archivo','Issuer + Import Date + File','S','','','S'} )
aAdd( aSIX, {'GXI','4','GXI_FILIAL+GXI_EDISIT+GXI_NRIMP','Situacao + Seq Import','Situacion + Sec Import','Status + Imp.Seq.','S','','','S'} )
//
// Tabela GXJ
//
aAdd( aSIX, {'GXJ','1','GXJ_FILIAL+GXJ_NRIMP+GXJ_SEQ','Seq Import + Seq Registro','Sec Import + Sec Registro','Import Seq. + Rec.Series','S','','PK','S'} )
//
// Tabela GXL
//
aAdd( aSIX, {'GXL','1','GXL_FILIAL+GXL_NRIMP','Seq Import','Sec Import','Imp.Seq.','S','','PK','S'} )
aAdd( aSIX, {'GXL','2','GXL_FILIAL+DTOS(GXL_DTIMP)','Data Import','Fecha Import','Import Date','S','','','S'} )
aAdd( aSIX, {'GXL','3','GXL_FILIAL+GXL_CDTRP+GXL_NRIMP','Cod Transp + Seq Import','Cod Transp + Sec Import','Carrier Cd + Imp.Seq.','S','','','S'} )
aAdd( aSIX, {'GXL','4','GXL_FILIAL+GXL_EDISIT+GXL_NRIMP','Situacao + Seq Import','Situacion + Sec Import','Status + Imp.Seq.','S','','','S'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .F.
		RecLock( "SIX", .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		 StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
			cTexto += "Índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		EndIf

		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf

	EndIf

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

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

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
				 "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_PROPRI" , "X6_PYME" }


aAdd( aSX6, {'  ','MV_APRTAB','C','Indica se havera controle de aprovacao de tabela','Indica si habra control de aprobacion de tabla','Indicates if there is approval control of table of','de frete. 1=Sim; 2=Nao','de flete. 1=Si; 2=No','freight. 1=Yes; 2=No','','','','S','S'} )
aAdd( aSX6, {'  ','MV_BASINS','N','Percentual sobre os rendimentos brutos que define','Porcentaje sobre los ingresos brutos que define','Percentage on gross yields that defines INSS','a base de calculo do INSS, parte autonomo.','la base de calculo del INSS, parte autonomo.','calculation base, self-employed party.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_BASIRF','N','Percentual sobre os rendimentos brutos que define','Porcentaje sobre los ingresos brutos que define','Percentage on  gross yields that establish','a base de calculo do IRRF.','la base de calculo del IRRF.','IRRF calculation base.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CADERP','C','Informar a origem dos cadastros.','Informar el origen de los archivos.','Inform source of registration.',"O valor 'S' indica que a origem dos cadastros",'El valor ôSö indica que el origen de los archivos','ôSö value indicates registrations are originated',"será no ERP. O valor 'N' indica que sera no GFE.",'sera en ERP. El valor "N" ind. que sera en FRT.','in ERP. Value "N" indicates FRT.','S','S'} )
aAdd( aSX6, {'  ','MV_CADFRO','C','Informar se integra GFE com Frotas','Informar si integra GFE con Flotas','Enter integration between GFE and Fleets','O valor "S" indica q realiza integração com Frota','El valor "S" indica q realiza integrac. con Flota','"Y" indicates integration with Fleet','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CADOMS','C','Cadastros de Veículo, Tipo de Veículo e Motorista','Archivo de Vehiculo, Tipo de Vehiculo y Conductor','Vehicle, type of vehicle and driver files','pelo SIGAOMS.','por el SIGAOMS.','by SIGAOMS.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALDEV','C','Indica se é permitido alterar o valor de frete de','Indica si se permite modificar el valor de flete','Indicates if you can change freight value of',"cálculo de devolução. 'S'-Sim, 'N'-Não.","del calculo de devolucion. 'S'-Si, 'N'-No.","return calculation. 'S'-Yes, 'N'-No.",'','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALREN','C','Indica se é permitido alterar o valor do frete do','Indica si se permite modificar el valor del flete','Indicates if you can change freight value of',"cálculo de reentrega. 'S'-Sim, 'N'-Não.","de calculo de reentrega. 'S'-Si, 'N'-No.","redelivery calculation. 'S'-Yes, 'N'-No.",'','','','S','S'} )
aAdd( aSX6, {'  ','MV_CALSER','C','Indica se é permitido alterar o valor do frete do','Indica si se permite modificar el valor del flete','Indicates if you can change freight value of',"cálculo de serviço. 'S'-Sim, 'N'-Não.","del calculo de servicio. 'S'-Si, 'N'-No.","service calculation. 'S'-Yes, 'N'-No.",'','','','S','S'} )
aAdd( aSX6, {'  ','MV_CDCLFR','C','Código da Classificação de Frete Padrão usado na i','Codigo de Clasificacion de Flete Estandar usado en','Standard Freight Classification Code used in the','mportação de Documentos de Carga','importacion de Documentos de Carga','import of Cargo Documents','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFAGRUP','C','S=Indica que o agrupamento dos documentos de frete','S=Indica que la agrupacion de docum. de flete','S=Indicates the group of freight documents will','sera considerado na conferencia de faturas.','se considerara en la verif. de factura','be considered in invoice checking.','','','','S','S'} )
aAdd( aSX6, {'  ','MV_CFCONPG','C','S=Indica que a condicao de pagamento eh um criteri','S=Indica que la cond. de pago es un criterio','S=Indicates the payment term is a criterion to be','o a ser considerado na conferencia de faturas.','que se considerara en la verif. de facturas.','considered in invoice checking.','','','','S','S'} )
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

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
				 "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo GU3_CDEMFT
//
aAdd( aSX7, {'GU3_CDEMFT','001','GETADVFVAL("GU3","GU3_NMEMIT",XFILIAL("GU3")+M->GU3_CDEMFT,1,"")','GU3_NMEMFT','P','N','',0,'','S',''} )
//
// Campo GU3_NRCID
//
aAdd( aSX7, {'GU3_NRCID','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GU3_NRCID,"GU7_NMCID")','GU3_NMCID','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU3_NRCID','002','POSICIONE("GU7",1,XFILIAL("GU7")+M->GU3_NRCID,"GU7_CDUF")','GU3_UF','P','N','',0,'','S',''} )
//
// Campo GU3_TRANSP
//
aAdd( aSX7, {'GU3_TRANSP','001','IF(M->GU3_TRANSP $ "1",M->GU3_CDEMIT,"")','GU3_CDEMFT','P','','',0,'','S',''} )
//
// Campo GU4_CDMOT
//
aAdd( aSX7, {'GU4_CDMOT','001','STRZERO(VAL(M->GU4_CDMOT),6)','GU4_CDMOT','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU4_CDMOT','002','POSICIONE("GU6",1,XFILIAL("GU6")+M->GU4_CDMOT,"GU6_DESC")','GU4_DSMOT','P','N','',0,'','S',''} )
//
// Campo GU5_CDTIPO
//
aAdd( aSX7, {'GU5_CDTIPO','001','STRZERO(VAL(M->GU5_CDTIPO),6)','GU5_CDTIPO','P','N','',0,'','S',''} )
//
// Campo GU7_CDPAIS
//
aAdd( aSX7, {'GU7_CDPAIS','001','Posicione("SYA",1,xFilial("SYA")+M->GU7_CDPAIS,"YA_DESCR")','GU7_NMPAIS','P','N','',0,'','S',''} )
//
// Campo GU7_CDUF
//
aAdd( aSX7, {'GU7_CDUF','001','GFEA020SIG()','GU7_SIGLA','P','N','',0,'','S',''} )
//
// Campo GU8_CDPROP
//
aAdd( aSX7, {'GU8_CDPROP','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GU8_CDPROP,"GU3_NMEMIT")','GU8_NMPROP','P','N','',0,'','S',''} )
//
// Campo GU8_CDTPVC
//
aAdd( aSX7, {'GU8_CDTPVC','001','Posicione("GV3",1,xFilial("GV3")+M->GU8_CDTPVC,"GV3_ALTURA")','GU8_ALTUR','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU8_CDTPVC','002','Posicione("GV3",1,xFilial("GV3")+M->GU8_CDTPVC,"GV3_LARGUR")','GU8_LARGUR','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU8_CDTPVC','003','Posicione("GV3",1,xFilial("GV3")+M->GU8_CDTPVC,"GV3_COMPRI")','GU8_COMPRI','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU8_CDTPVC','004','Posicione("GV3",1,xFilial("GV3")+M->GU8_CDTPVC,"GV3_VOLUT")','GU8_VOLUT','P','N','',0,'','S',''} )
aAdd( aSX7, {'GU8_CDTPVC','005','Posicione("GV3",1,xFilial("GV3")+M->GU8_CDTPVC,"GV3_CARGUT")','GU8_CARGUT','P','N','',0,'','S',''} )
//
// Campo GU9_CDPAIS
//
aAdd( aSX7, {'GU9_CDPAIS','001','Posicione("SYA",1,xFilial("SYA")+M->GU9_CDPAIS,"YA_DESCR")','GU9_NMPAIS','P','N','',0,'','S',''} )
//
// Campo GU9_NRREG
//
aAdd( aSX7, {'GU9_NRREG','001','STRZERO(VAL(M->GU9_NRREG),6)','GU9_NRREG','P','N','',0,'','S',''} )
//
// Campo GUA_NRCID
//
aAdd( aSX7, {'GUA_NRCID','001','Posicione("GU7",1,xFilial("GU7")+M->GUA_NRCID,"GU7_NMCID")','GUA_NMCID','P','N','',0,'','S',''} )
//
// Campo GUF_CTCOFI
//
aAdd( aSX7, {'GUF_CTCOFI','001','Posicione("GUE",1,xFilial("GUE")+M->GUF_CTCOFI,"GUE_TITULO")','GUF_DSCTCO','P','N','',0,'','S',''} )
//
// Campo GUF_CTFRET
//
aAdd( aSX7, {'GUF_CTFRET','001','Posicione("GUE",1,xFilial("GUE")+M->GUF_CTFRET,"GUE_TITULO")','GUF_DSCTFR','P','N','',0,'','S',''} )
//
// Campo GUF_CTICMS
//
aAdd( aSX7, {'GUF_CTICMS','001','Posicione("GUE",1,xFilial("GUE")+M->GUF_CTICMS,"GUE_TITULO")','GUF_DSCTIC','P','N','',0,'','S',''} )
//
// Campo GUF_CTINEM
//
aAdd( aSX7, {'GUF_CTINEM','001','Posicione("GUE",1,xFilial("GUE")+M->GUF_CTINEM,"GUE_TITULO")','GUF_DSCTIE','P','N','',0,'','S',''} )
//
// Campo GUF_CTPIS
//
aAdd( aSX7, {'GUF_CTPIS','001','Posicione("GUE",1,xFilial("GUE")+M->GUF_CTPIS,"GUE_TITULO")','GUF_DSCTPI','P','N','',0,'','S',''} )
//
// Campo GUS_CCCOFI
//
aAdd( aSX7, {'GUS_CCCOFI','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCCOFI,"GUH_DESC")','GUS_DSCCCO','P','N','',0,'','S',''} )
//
// Campo GUS_CCFRET
//
aAdd( aSX7, {'GUS_CCFRET','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCFRET,"GUH_DESC")','GUS_DSCCFR','P','N','',0,'','S',''} )
//
// Campo GUS_CCICMS
//
aAdd( aSX7, {'GUS_CCICMS','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCICMS,"GUH_DESC")','GUS_DSCCIC','P','N','',0,'','S',''} )
//
// Campo GUS_CCINSS
//
aAdd( aSX7, {'GUS_CCINSS','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCINSS,"GUH_DESC")','GUS_DSCCIN','P','N','',0,'','S',''} )
//
// Campo GUS_CCIRRF
//
aAdd( aSX7, {'GUS_CCIRRF','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCIRRF,"GUH_DESC")','GUS_DSCCIR','P','N','',0,'','S',''} )
//
// Campo GUS_CCISS
//
aAdd( aSX7, {'GUS_CCISS','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCISS,"GUH_DESC")','GUS_DSCCIS','P','N','',0,'','S',''} )
//
// Campo GUS_CCPIS
//
aAdd( aSX7, {'GUS_CCPIS','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCPIS,"GUH_DESC")','GUS_DSCCPI','P','N','',0,'','S',''} )
//
// Campo GUS_CCSEST
//
aAdd( aSX7, {'GUS_CCSEST','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCSEST,"GUH_DESC")','GUS_DSCCSE','P','N','',0,'','S',''} )
//
// Campo GUS_CCTRCO
//
aAdd( aSX7, {'GUS_CCTRCO','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCTRCO,"GUH_DESC")','GUS_DCCTCO','P','N','',0,'','S',''} )
//
// Campo GUS_CCTRIC
//
aAdd( aSX7, {'GUS_CCTRIC','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCTRIC,"GUH_DESC")','GUS_DCCTIC','P','N','',0,'','S',''} )
//
// Campo GUS_CCTRIN
//
aAdd( aSX7, {'GUS_CCTRIN','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCTRIN,"GUH_DESC")','GUS_DCCTIN','P','N','',0,'','S',''} )
//
// Campo GUS_CCTRPI
//
aAdd( aSX7, {'GUS_CCTRPI','001','POSICIONE("GUH",1,XFILIAL("GUH")+M->GUS_CCTRPI,"GUH_DESC")','GUS_DCCTPI','P','N','',0,'','S',''} )
//
// Campo GUS_CTCOFI
//
aAdd( aSX7, {'GUS_CTCOFI','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTCOFI,"GUE_TITULO")','GUS_DSCOFI','P','N','',0,'','S',''} )
//
// Campo GUS_CTFRET
//
aAdd( aSX7, {'GUS_CTFRET','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTFRET,"GUE_TITULO")','GUS_DSCTFR','P','N','',0,'','S',''} )
//
// Campo GUS_CTICMS
//
aAdd( aSX7, {'GUS_CTICMS','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTICMS,"GUE_TITULO")','GUS_DSCTIC','P','N','',0,'','S',''} )
//
// Campo GUS_CTINSS
//
aAdd( aSX7, {'GUS_CTINSS','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTINSS,"GUE_TITULO")','GUS_DSCTIN','P','N','',0,'','S',''} )
//
// Campo GUS_CTIRRF
//
aAdd( aSX7, {'GUS_CTIRRF','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTIRRF,"GUE_TITULO")','GUS_DSCTIR','P','N','',0,'','S',''} )
//
// Campo GUS_CTISS
//
aAdd( aSX7, {'GUS_CTISS','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTISS,"GUE_TITULO")','GUS_DSCTIS','P','N','',0,'','S',''} )
//
// Campo GUS_CTPIS
//
aAdd( aSX7, {'GUS_CTPIS','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTPIS,"GUE_TITULO")','GUS_DSCTPI','P','N','',0,'','S',''} )
//
// Campo GUS_CTPROV
//
aAdd( aSX7, {'GUS_CTPROV','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTPROV,"GUE_TITULO")','GUS_DSCTPR','P','N','',0,'','S',''} )
//
// Campo GUS_CTSEST
//
aAdd( aSX7, {'GUS_CTSEST','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTSEST,"GUE_TITULO")','GUS_DSCTSE','P','N','',0,'','S',''} )
//
// Campo GUS_CTTRCO
//
aAdd( aSX7, {'GUS_CTTRCO','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTTRCO,"GUE_TITULO")','GUS_DSCTTC','P','N','',0,'','S',''} )
//
// Campo GUS_CTTRIC
//
aAdd( aSX7, {'GUS_CTTRIC','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTTRIC,"GUE_TITULO")','GUS_DSCTTI','P','N','',0,'','S',''} )
//
// Campo GUS_CTTRIN
//
aAdd( aSX7, {'GUS_CTTRIN','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTTRIN,"GUE_TITULO")','GUS_DSCTRI','P','N','',0,'','S',''} )
//
// Campo GUS_CTTRPI
//
aAdd( aSX7, {'GUS_CTTRPI','001','Posicione("GUE",1,xFilial("GUE")+M->GUS_CTTRPI,"GUE_TITULO")','GUS_DSCTTP','P','N','',0,'','S',''} )
//
// Campo GUU_CDTRP
//
aAdd( aSX7, {'GUU_CDTRP','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GUU_CDTRP,"GU3_NMEMIT")','GUU_NMTRP','P','N','',0,'','S',''} )
//
// Campo GUV_UNIDE
//
aAdd( aSX7, {'GUV_UNIDE','001','Posicione("SAH",1,xFilial("GUV")+M->GUV_UNIDE,"AH_UMRES")','GUV_DESUDE','P','N','',0,'','S',''} )
//
// Campo GUV_UNIPAR
//
aAdd( aSX7, {'GUV_UNIPAR','001','Posicione("SAH",1,xFilial("GUV")+M->GUV_UNIPAR,"AH_UMRES")','GUV_DESUPA','P','N','',0,'','S',''} )
//
// Campo GUX_USUAPR
//
aAdd( aSX7, {'GUX_USUAPR','001','UsrRetName(M->GUX_USUAPR)','GUX_NOMUSR','P','N','',0,'','S',''} )
aAdd( aSX7, {'GUX_USUAPR','002','UsrRetMail(M->GUX_USUAPR)','GUX_EMAUSR','P','N','',0,'','S',''} )
//
// Campo GV6_CDFXTV
//
aAdd( aSX7, {'GV6_CDFXTV','001','GFEASEQFX()','GV6_INFFXA','P','N','',0,'','S',''} )
//
// Campo GV6_NRROTA
//
aAdd( aSX7, {'GV6_NRROTA','001','GFEAINFROT()','GV6_INFROT','P','N','',0,'','S',''} )
//
// Campo GV7_CDTPVC
//
aAdd( aSX7, {'GV7_CDTPVC','001','POSICIONE("GV3",1,XFILIAL("GV3")+M->GV7_CDTPVC,"GV3_DSTPVC")','GV7_DSTPVC','P','N','',0,'','S',''} )
//
// Campo GV8_CDDEST
//
aAdd( aSX7, {'GV8_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GV8_CDDEST,"GU3_NMEMIT")','GV8_NMDEST','P','N','',0,'','S',''} )
//
// Campo GV8_CDPADS
//
aAdd( aSX7, {'GV8_CDPADS','001','POSICIONE("SYA",1,XFILIAL("SYA")+M->GV8_CDPADS,"YA_DESCR")','GV8_DSPADS','P','','',0,'','S',''} )
//
// Campo GV8_CDPAOR
//
aAdd( aSX7, {'GV8_CDPAOR','001','POSICIONE("SYA",1,XFILIAL("SYA")+M->GV8_CDPAOR,"YA_DESCR")','GV8_DSPAOR','P','','',0,'','S',''} )
//
// Campo GV8_CDREM
//
aAdd( aSX7, {'GV8_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GV8_CDREM,"GU3_NMEMIT")','GV8_NMREM','P','N','',0,'','S',''} )
//
// Campo GV8_NRCIDS
//
aAdd( aSX7, {'GV8_NRCIDS','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GV8_NRCIDS,"GU7_NMCID")','GV8_DSCIDS','P','','',0,'','S',''} )
//
// Campo GV8_NRCIOR
//
aAdd( aSX7, {'GV8_NRCIOR','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GV8_NRCIOR,"GU7_NMCID")','GV8_DSCIOR','P','','',0,'','S',''} )
//
// Campo GV8_NRREDS
//
aAdd( aSX7, {'GV8_NRREDS','001','POSICIONE("GU9",1,XFILIAL("GU9")+M->GV8_NRREDS,"GU9_NMREG")','GV8_DSREDS','P','','',0,'','S',''} )
//
// Campo GV8_NRREOR
//
aAdd( aSX7, {'GV8_NRREOR','001','POSICIONE("GU9",1,XFILIAL("GU9")+M->GV8_NRREOR,"GU9_NMREG")','GV8_DSREOR','P','','',0,'','S',''} )
//
// Campo GV9_CDCLFR
//
aAdd( aSX7, {'GV9_CDCLFR','001','Posicione("GUB",1,xFilial("GUB")+M->GV9_CDCLFR,"GUB_DSCLFR")','GV9_DSCLFR','P','N','',0,'','S',''} )
//
// Campo GV9_CDTPOP
//
aAdd( aSX7, {'GV9_CDTPOP','001','Posicione("GV4",1,xFilial("GV4")+M->GV9_CDTPOP,"GV4_DSTPOP")','GV9_DSTPOP','P','N','',0,'','S',''} )
//
// Campo GV9_COMFXE
//
aAdd( aSX7, {'GV9_COMFXE','001','Posicione("GV2",1,xFilial("GV2")+M->GV9_COMFXE,"GV2_DSCOMP")','GV9_DSCOFX','P','N','',0,'','S',''} )
//
// Campo GV9_COMIMP
//
aAdd( aSX7, {'GV9_COMIMP','001','Posicione("GV2",1,xFilial("GV2")+M->GV9_COMIMP,"GV2_DSCOMP")','GV9_DSCOMP','P','N','',0,'','S',''} )
//
// Campo GV9_COMMIN
//
aAdd( aSX7, {'GV9_COMMIN','001','Posicione("GV2",1,xFilial("GV2")+M->GV9_COMMIN,"GV2_DSCOMP")','GV9_DSCOMN','P','N','',0,'','S',''} )
//
// Campo GVA_CDEMIT
//
aAdd( aSX7, {'GVA_CDEMIT','001','posicione("GU3",1,xfilial("GU3")+M->GVA_CDEMIT,"GU3_NMEMIT")','GVA_NMEMIT','P','N','',0,'','S',''} )
//
// Campo GVA_EMIVIN
//
aAdd( aSX7, {'GVA_EMIVIN','001','POSICIONE("GU3",1,xFILIAL("GU3")+M->GVA_EMIVIN,"GU3_NMEMIT")','GVA_NMEMIV','P','N','',0,'','S',''} )
//
// Campo GVB_CDCOMP
//
aAdd( aSX7, {'GVB_CDCOMP','001','POSICIONE("GV2",1,XFILIAL("GV2")+M->GVB_CDCOMP,"GV2_DSCOMP")','GVB_DSCOMP','P','N','',0,'','S',''} )
//
// Campo GVD_SIT
//
aAdd( aSX7, {'GVD_SIT','001','GFEA514DT()','GVD_DTSIT','X','N','',0,'','S',''} )
aAdd( aSX7, {'GVD_SIT','002','GFEA514HR()','GVD_HRSIT','X','N','',0,'','S',''} )
//
// Campo GVE_NRCID
//
aAdd( aSX7, {'GVE_NRCID','001','Posicione("GU7",1,xFilial("GU7")+M->GVE_NRCID,"GU7_NMCID")','GVE_NMCID','P','N','',0,'','S',''} )
aAdd( aSX7, {'GVE_NRCID','002','Posicione("GU7",1,xFilial("GU7")+M->GVE_NRCID,"GU7_CDUF")','GVE_UF','P','N','',0,'','S',''} )
//
// Campo GVH_CDPERG
//
aAdd( aSX7, {'GVH_CDPERG','001','POSICIONE("GVG",1,xFilial("GVG")+M->GVH_CDPERG,"GVG_DSPERG")','GVH_DSPERG','P','','',0,'','S',''} )
//
// Campo GVI_CDOPER
//
aAdd( aSX7, {'GVI_CDOPER','001','Posicione("GVC",1,xFilial("GVC")+M->GVI_CDOPER,"GVC_DSOPER")','GVI_DSOPER','P','','',0,'','S',''} )
aAdd( aSX7, {'GVI_CDOPER','002','GFEA518PRE()','GVI_SEQ','P','','',0,'','S',''} )
//
// Campo GVJ_CDPTCT
//
aAdd( aSX7, {'GVJ_CDPTCT','001','Posicione("GVF",1,xFilial("GVF")+M->GVJ_CDPTCT,"GVF_DSPTCT")','GVJ_DSPTCT','P','','',0,'','S',''} )
//
// Campo GVL_CDEMIT
//
aAdd( aSX7, {'GVL_CDEMIT','001','Posicione("GU3",1,xFilial("GU3")+M->GVL_CDEMIT,"GU3_NMEMIT")','GVL_NMEMIT','X','N','',0,'','S',''} )
aAdd( aSX7, {'GVL_CDEMIT','002','GFEA512TP()','GVL_TPEMIT','X','N','',0,'','S',''} )
//
// Campo GVL_CDOPER
//
aAdd( aSX7, {'GVL_CDOPER','001','Posicione("GVC",1,xFilial("GVC")+M->GVL_CDOPER,"GVC_DSOPER")','GVL_DESOPE','X','','',0,'','S',''} )
//
// Campo GVM_CDEMIT
//
aAdd( aSX7, {'GVM_CDEMIT','001','GFEA513EMI()','GVM_DSEMIT','X','N','',0,'','S',''} )
//
// Campo GVP_CDUSUR
//
aAdd( aSX7, {'GVP_CDUSUR','001','UsrRetName(FwFldGet("GVP_CDUSUR"))','GVP_NOMUSR','P','n','',0,'','S',''} )
//
// Campo GW1_CDDEST
//
aAdd( aSX7, {'GW1_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_CDDEST,"GU3_NMEMIT")','GW1_NMDEST','P','N','',0,'','S',''} )
//
// Campo GW1_CDREM
//
aAdd( aSX7, {'GW1_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_CDREM,"GU3_NMEMIT")','GW1_NMREM','P','N','',0,'','S',''} )
//
// Campo GW1_EMISDC
//
aAdd( aSX7, {'GW1_EMISDC','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW1_EMISDC,"GU3_NMEMIT")','GW1_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW1_ENTNRC
//
aAdd( aSX7, {'GW1_ENTNRC','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GW1_ENTNRC,"GU7_NMCID")','GW1_ENTCID','P','N','',0,'','S',''} )
aAdd( aSX7, {'GW1_ENTNRC','002','POSICIONE("GU7",1,XFILIAL("GU7")+M->GW1_ENTNRC,"GU7_CDUF")','GW1_ENTUF','P','N','',0,'','S',''} )
//
// Campo GW2_CDMTR
//
aAdd( aSX7, {'GW2_CDMTR','001','Posicione("GUU",1,XFILIAL("GUU")+M->GW2_CDMTR,"GUU_NMMTR")','GW2_NMMTR','P','N','',0,'','S',''} )
//
// Campo GW2_CDPROP
//
aAdd( aSX7, {'GW2_CDPROP','001','posicione("GU3",1,xFilial("GU3")+M->GW2_CDPROP,"GU3_NMABRV")','GW2_NMABRV','P','N','',0,'','S',''} )
//
// Campo GW2_CDVEI1
//
aAdd( aSX7, {'GW2_CDVEI1','001','Posicione("GU8",1,XFILIAL("GU8")+M->GW2_CDVEI1,"GU8_PLACA")','GW2_PLACA1','P','N','',0,'','S',''} )
//
// Campo GW2_CDVEI2
//
aAdd( aSX7, {'GW2_CDVEI2','001','Posicione("GU8",1,XFILIAL("GU8")+M->GW2_CDVEI2,"GU8_PLACA")','GW2_PLACA2','P','N','',0,'','S',''} )
//
// Campo GW2_CDVEI3
//
aAdd( aSX7, {'GW2_CDVEI3','001','POSICIONE("GU8",1,XFILIAL("GU8")+M->GW2_CDVEI3,"GU8_PLACA")','GW2_PLACA3','P','N','',0,'','S',''} )
//
// Campo GW2_CIDDES
//
aAdd( aSX7, {'GW2_CIDDES','001','posicione("GU7",1,XFILIAL("GU7")+M->GW2_CIDDES,"GU7_NMCID")','GW2_NMCIDT','P','N','',0,'','S',''} )
//
// Campo GW2_CIDORI
//
aAdd( aSX7, {'GW2_CIDORI','001','posicione("GU7",1,XFILIAL("GU7")+M->GW2_CIDORI,"GU7_NMCID")','GW2_NMCIDO','P','N','',0,'','S',''} )
//
// Campo GW3_BASIMP
//
aAdd( aSX7, {'GW3_BASIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_BASIMP','002','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
//
// Campo GW3_CDCONS
//
aAdd( aSX7, {'GW3_CDCONS','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDCONS,"GU3_NMEMIT")','GW3_NMCONS','P','N','',0,'','S',''} )
//
// Campo GW3_CDDEST
//
aAdd( aSX7, {'GW3_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDDEST,"GU3_NMEMIT")','GW3_NMDEST','P','N','',0,'','S',''} )
//
// Campo GW3_CDESP
//
aAdd( aSX7, {'GW3_CDESP','001','GFEA65GTRB()','GW3_TRBIMP','P','N','',0,'','S',''} )
//
// Campo GW3_CDREM
//
aAdd( aSX7, {'GW3_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDREM,"GU3_NMEMIT")','GW3_NMREM','P','N','',0,'','S',''} )
//
// Campo GW3_EMISDF
//
aAdd( aSX7, {'GW3_EMISDF','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_EMISDF,"GU3_NMEMIT")','GW3_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW3_PCIMP
//
aAdd( aSX7, {'GW3_PCIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
//
// Campo GW3_PCRET
//
aAdd( aSX7, {'GW3_PCRET','001','GFEA065IMP()','GW3_BASIMP','P','','',0,'','S',''} )
//
// Campo GW3_TRBIMP
//
aAdd( aSX7, {'GW3_TRBIMP','001','GFEA065ISE()','GW3_PCIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','002','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','003','GFEA065PRE()','GW3_PCRET','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','004','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
//
// Campo GW4_EMISDC
//
aAdd( aSX7, {'GW4_EMISDC','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW4_EMISDC,"GU3_NMEMIT")','GW4_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW6_EMIFAT
//
aAdd( aSX7, {'GW6_EMIFAT','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW6_EMIFAT,"GU3_NMEMIT")','GW6_NMEMIT','P','N','',0,'','S',''} )
//
// Campo GW8_CDCLFR
//
aAdd( aSX7, {'GW8_CDCLFR','001','POSICIONE("GUB",1,XFILIAL("GUB")+M->GW8_CDCLFR,"GUB_DSCLFR")','GW8_DSCLFR','P','N','',0,'','S',''} )
//
// Campo GW8_ITEM
//
aAdd( aSX7, {'GW8_ITEM','001','GFE044CLF()','GW8_CDCLFR','P','','',0,'','S',''} )
aAdd( aSX7, {'GW8_ITEM','002','GFE044ITEM()','GW8_TPITEM','P','','',0,'','S',''} )
aAdd( aSX7, {'GW8_ITEM','003','GFE044DESC()','GW8_DSITEM','P','','',0,'','S',''} )
//
// Campo GW8_TPITEM
//
aAdd( aSX7, {'GW8_TPITEM','001','POSICIONE("GUQ",1,XFILIAL("GUQ")+M->GW8_TPITEM,"GUQ_DSTPIT")','GW8_DSTPIT','P','N','',0,'','S',''} )
//
// Campo GWB_CDUNIT
//
aAdd( aSX7, {'GWB_CDUNIT','001','POSICIONE("GUG",1,XFILIAL("GUG")+M->GWB_CDUNIT,"GUG_DSUNIT")','GWB_DSUNIT','P','N','',0,'','S',''} )
//
// Campo GWD_CDMOT
//
aAdd( aSX7, {'GWD_CDMOT','001','POSICIONE("GU6",1,XFILIAL("GU6")+M->GWD_CDMOT,"GU6_DESC")','GWD_DSMOT','P','N','',0,'','S',''} )
//
// Campo GWD_CDTIPO
//
aAdd( aSX7, {'GWD_CDTIPO','001','STRZERO(VAL(M->GWD_CDTIPO),6)','GWD_CDTIPO','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWD_CDTIPO','002','POSICIONE("GU5",1,XFILIAL("GU5")+M->GWD_CDTIPO,"GU5_DESC")','GWD_DSTIPO','P','N','',0,'','S',''} )
//
// Campo GWD_NROCO
//
aAdd( aSX7, {'GWD_NROCO','001','STRZERO(VAL(M->GWD_NROCO),7)','GWD_NROCO','P','N','',0,'','S',''} )
//
// Campo GWF_CIDDES
//
aAdd( aSX7, {'GWF_CIDDES','001','Posicione("GU7",1,xFilial("GU7")+M->GWF_CIDDES,"GU7_NMCID")','GWF_NMCIDE','P','N','',0,'','S',''} )
//
// Campo GWF_CIDORI
//
aAdd( aSX7, {'GWF_CIDORI','001','Posicione("GU7",1,xFilial("GU7")+M->GWF_CIDORI,"GU7_NMCID")','GWF_NMCIOR','P','N','',0,'','S',''} )
//
// Campo GWF_EMIDES
//
aAdd( aSX7, {'GWF_EMIDES','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIDES,"GU3_NMEMIT")','GWF_NMDEST','P','N','',0,'','S',''} )
//
// Campo GWF_EMIPAG
//
aAdd( aSX7, {'GWF_EMIPAG','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIPAG,"GU3_NMEMIT")','GWF_NMPAG','P','N','',0,'','S',''} )
//
// Campo GWF_EMIRED
//
aAdd( aSX7, {'GWF_EMIRED','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIRED,"GU3_NMEMIT")','GWF_NMRED','P','N','',0,'','S',''} )
//
// Campo GWF_EMIREM
//
aAdd( aSX7, {'GWF_EMIREM','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_EMIREM,"GU3_NMEMIT")','GWF_NMREM','P','N','',0,'','S',''} )
//
// Campo GWF_TRANSP
//
aAdd( aSX7, {'GWF_TRANSP','001','Posicione("GU3",1,xFilial("GU3")+M->GWF_TRANSP,"GU3_NMEMIT")','GWF_NMTRP','P','N','',0,'','S',''} )
//
// Campo GWN_CDCLFR
//
aAdd( aSX7, {'GWN_CDCLFR','001','POSICIONE("GUB",1,XFILIAL("GUB")+M->GWN_CDCLFR,"GUB_DSCLFR")','GWN_DSCLFR','P','N','',0,'','S',''} )
//
// Campo GWN_CDMTR
//
aAdd( aSX7, {'GWN_CDMTR','001','POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR,"GUU_NMMTR")','GWN_NMMTR','P','N','',0,'','S',''} )
//
// Campo GWN_CDMTR2
//
aAdd( aSX7, {'GWN_CDMTR2','001','POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR2,"GUU_NMMTR")','GWN_NMMTR2','P','N','',0,'','S',''} )
//
// Campo GWN_CDTRP
//
aAdd( aSX7, {'GWN_CDTRP','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_CDTRP,"GU3_NMEMIT")','GWN_DSTRP','P','N','',0,'','S',''} )
//
// Campo GWN_NRCIDD
//
aAdd( aSX7, {'GWN_NRCIDD','001','Posicione("GU7",1,xFilial("GU7")+M->GWN_NRCIDD,"GU7_NMCID")','GWN_NMCIDD','P','N','',0,'','S',''} )
//
// Campo GWU_CDTRP
//
aAdd( aSX7, {'GWU_CDTRP','001','Posicione("GU3",1,xFilial("GU3")+M->GWU_CDTRP,"GU3_NMEMIT")','GWU_NMTRP','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWU_CDTRP','002','Posicione("GU3",1,xFilial("GU3")+M->GWU_CDTRP,"GU3_NRCID")','GWU_NRCIDD','P','N','',0,'','S',''} )
//
// Campo GWU_NRCIDD
//
aAdd( aSX7, {'GWU_NRCIDD','001','POSICIONE("GU7",1,XFILIAL("GU7")+M->GWU_NRCIDD,"GU7_NMCID")','GWU_NMCIDD','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWU_NRCIDD','002','POSICIONE("GU7",1,XFILIAL("GU7")+M->GWU_NRCIDD,"GU7_CDUF")','GWU_UFD','P','N','',0,'','S',''} )
//
// Campo GWV_CDEMIT
//
aAdd( aSX7, {'GWV_CDEMIT','001','Posicione("GU3",1,xFilial("GU3")+M->GWV_CDEMIT,"GU3_NMEMIT")','GWV_NMEMIT','X','N','',0,'','S',''} )
aAdd( aSX7, {'GWV_CDEMIT','002','GFEA517TP()','GWV_TPEMIT','X','N','',0,'','S',''} )
//
// Campo GWV_CDOPER
//
aAdd( aSX7, {'GWV_CDOPER','001','Posicione("GVC",1,xFilial("GVC")+M->GWV_CDOPER,"GVC_DSOPER")','GWV_DSOPER','X','N','',0,'','S',''} )
//
// Campo GWX_CDENDE
//
aAdd( aSX7, {'GWX_CDENDE','001','Posicione("GVD",1,xFilial("GVD")+M->GWX_CDENDE,"GVD_DSENDE")','GWX_DSENDE','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWX_CDENDE','002','Posicione("GVD",1,xFilial("GVD")+M->GWX_CDENDE,"GVD_SIT")','GWX_SIT','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWX_CDENDE','003','Posicione("GVD",1,xFilial("GVD")+M->GWX_CDENDE,"GVD_IDOCUP")','GWX_IDOCUP','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWX_CDENDE','004','Posicione("GVD",1,xFilial("GVD")+M->GWX_CDENDE,"GVD_QTPOFI")','GWX_QTPOFI','P','N','',0,'','S',''} )
//
// Campo GWY_CDTPVC
//
aAdd( aSX7, {'GWY_CDTPVC','001','Posicione("GV3",1,xFilial("GV3")+M->GWY_CDTPVC,"GV3_DSTPVC")','GWY_DSTPVC','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWY_CDTPVC','002','Posicione("GV3",1,xFilial("GV3")+M->GWY_CDTPVC,"GV3_SIT")','GWY_SIT','P','N','',0,'','S',''} )
//
// Campo GWZ_CDVISI
//
aAdd( aSX7, {'GWZ_CDVISI','001','Posicione("GVE",1,xFilial("GVE")+M->GWZ_CDVISI,"GVE_NMVISI")','GWZ_NMVISI','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWZ_CDVISI','002','Posicione("GVE",1,xFilial("GVE")+M->GWZ_CDVISI,"GVE_IDFUNC")','GWZ_IDFUNC','P','N','',0,'','S',''} )
aAdd( aSX7, {'GWZ_CDVISI','003','Posicione("GVE",1,xFilial("GVE")+M->GWZ_CDVISI,"GVE_CPF")','GWZ_CPF','P','N','',0,'','S',''} )
//
// Campo GX1_CDMTR
//
aAdd( aSX7, {'GX1_CDMTR','001','Posicione("GUU",1,xFilial("GUU")+M->GX1_CDMTR,"GUU_NMMTR")','GX1_NMMTR','P','','',0,'','S',''} )
aAdd( aSX7, {'GX1_CDMTR','002','Posicione("GUU",1,xFilial("GUU")+M->GX1_CDMTR,"GUU_TPMTR")','GX1_TPMTR','P','','',0,'','S',''} )
aAdd( aSX7, {'GX1_CDMTR','003','Posicione("GUU",1,xFilial("GUU")+M->GX1_CDMTR,"GUU_SIT")','GX1_SIT','P','','',0,'','S',''} )
//
// Campo GX3_CDEMIT
//
aAdd( aSX7, {'GX3_CDEMIT','001','Posicione("GU3",1,xFilial("GU3")+M->GX3_CDEMIT,"GU3_NMEMIT")','GX3_NMEMIT','P','','',0,'','S',''} )
//
// Campo GX3_CDOPER
//
aAdd( aSX7, {'GX3_CDOPER','001','GVI->GVI_SEQ','GX3_SEQ','P','N','',0,'','S',''} )
//
// Campo GX4_QTPESO
//
aAdd( aSX7, {'GX4_QTPESO','001','If(!IsBlind(),"1","2")','GX4_IDPEDI','P','n','',0,'','S',''} )
aAdd( aSX7, {'GX4_QTPESO','002','If(!IsBlind(),cUserName,"")','GX4_USUPES','','','',0,'','S',''} )
//
// Campo GX5_CDPERG
//
aAdd( aSX7, {'GX5_CDPERG','001','Posicione("GVG",1,xFilial("GVG")+M->GX5_CDPERG,"GVG_DSPERG")','GX5_DSPERG','','','',0,'','S',''} )
//
// Campo GX6_CDVEIC
//
aAdd( aSX7, {'GX6_CDVEIC','001','Posicione("GU8",1,xFilial("GU8")+FwFldGet("GX6_CDVEIC"),"GU8_PLACA")','GX6_PLACA','P','N','',0,'','S',''} )
//
// Campo GX7_CDVISI
//
aAdd( aSX7, {'GX7_CDVISI','001','Posicione("GVE",1,XFILIAL("GVE")+M->GX7_CDVISI,"GVE_NMVISI")','GX7_NMVISI','P','','',0,'','S',''} )
//
// Campo GX8_CDMTR
//
aAdd( aSX7, {'GX8_CDMTR','001','POSICIONE("GUU",1,XFILIAL("GUU")+M->GX8_CDMTR,"GUU_NMMTR")','GX8_NMMTR','','','',0,'','S',''} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXA º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela GU3
//
aAdd( aSXA, {'GU3','1','Geral','General','General','S'} )
aAdd( aSXA, {'GU3','2','Endereco','Direccion','Address','S'} )
aAdd( aSXA, {'GU3','3','Contato','Contacto','Contact','S'} )
aAdd( aSXA, {'GU3','4','Fiscal','Fiscal','Fiscal','S'} )
aAdd( aSXA, {'GU3','5','Transportador','Transportador','Carrier','S'} )
aAdd( aSXA, {'GU3','6','Autonomo','Autonomo','Autonomous','S'} )
//
// Tabela GV9
//
aAdd( aSXA, {'GV9','1','Principal','Capital','Main','S'} )
aAdd( aSXA, {'GV9','2','Impostos','Impuestos','Taxes','S'} )
//
// Tabela GVA
//
aAdd( aSXA, {'GVA','1','Principal','Capital','Main','S'} )
aAdd( aSXA, {'GVA','2','Vinculo','Vinculo','Relation','S'} )
//
// Tabela GW1
//
aAdd( aSXA, {'GW1','1','GERAL','GENERAL','GENERAL','S'} )
//
// Tabela GW2
//
aAdd( aSXA, {'GW2','1','Principal','Principal','Main','S'} )
aAdd( aSXA, {'GW2','2','Veículos','Vehiculos','Vehicles','S'} )
aAdd( aSXA, {'GW2','3','Serviços','Servicios','Services','S'} )
aAdd( aSXA, {'GW2','4','Atualizações','Actualizaciones','Updates','S'} )
//
// Tabela GW3
//
aAdd( aSXA, {'GW3','1','Principal','Principal','Main','S'} )
aAdd( aSXA, {'GW3','2','Auditoria','Auditoria','Audit','S'} )
aAdd( aSXA, {'GW3','3','Cobrança','Cobro','Collection','S'} )
aAdd( aSXA, {'GW3','4','Outros','Otros','','S'} )
//
// Tabela GW6
//
aAdd( aSXA, {'GW6','1','Principal','Principal','Main','S'} )
aAdd( aSXA, {'GW6','2','Outros','Otros','Other','S'} )
//
// Tabela GWF
//
aAdd( aSXA, {'GWF','1','Geral','General','General','S'} )
aAdd( aSXA, {'GWF','2','Impostos','Impuestos','Taxes','S'} )
aAdd( aSXA, {'GWF','3','Diversos','Diversos','Sundry','S'} )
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

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

cTexto  += "Inicio da Atualizacao" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
				 "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta DLB
//
aAdd( aSXB, {'DLB','1','01','DB','Filiais','Sucursales','Branches','SM0'} )
aAdd( aSXB, {'DLB','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'DLB','4','01','01','Codigo','Codigo','Code','M0_CODFIL'} )
aAdd( aSXB, {'DLB','4','01','02','Filial','Sucursal','Branch','M0_FILIAL'} )
aAdd( aSXB, {'DLB','4','01','03','Municipio','Municipio','Municipal District','M0_CIDENT'} )
aAdd( aSXB, {'DLB','4','01','04','Estado','Estado','State','M0_ESTENT'} )
aAdd( aSXB, {'DLB','5','01','','','','','SM0->M0_CODFIL'} )
aAdd( aSXB, {'DLB','6','01','01','','','','SM0->M0_CODIGO == cEmpAnt'} )
//
// Consulta FRTGV7
//
aAdd( aSXB, {'FRTGV7','1','01','RE','Faixa Soma','Rango Suma','Range Sum','GV7'} )
aAdd( aSXB, {'FRTGV7','2','01','01','Faixa Soma','Rango Suma','Range Sum','FRTGV7F3()'} )
aAdd( aSXB, {'FRTGV7','5','01','','','','','VAR_IXB'} )
//
// Consulta GFEGVM
//
aAdd( aSXB, {'GFEGVM','1','01','RE','Consulta Especifica','Consulta Especifica','Specific Query','GVM'} )
aAdd( aSXB, {'GFEGVM','2','01','01','','','','GFEGVMF3()'} )
aAdd( aSXB, {'GFEGVM','5','01','','','','','cRetorno'} )
//
// Consulta GFEGW1
//
aAdd( aSXB, {'GFEGW1','1','01','DB','Documento de Carga','Documento de Carga','Load Document','GW1'} )
aAdd( aSXB, {'GFEGW1','2','01','01','Tipo docto+emissor+s','Tipo docto+emisor+s','Tp doc+issuer+se','PK'} )
aAdd( aSXB, {'GFEGW1','4','01','01','Numero','Numero','Number','GW1_NRDC'} )
aAdd( aSXB, {'GFEGW1','4','01','02','Emissor','Emisor','Issuer','GW1_EMISDC'} )
aAdd( aSXB, {'GFEGW1','4','01','03','Serie','Serie','Series','GW1_SERDC'} )
aAdd( aSXB, {'GFEGW1','4','01','04','Tipo Docto','Tipo Docto','Tp Doct','GW1_CDTPDC'} )
aAdd( aSXB, {'GFEGW1','4','01','05','Data Emissao','Fecha Emision','Issue Date','GW1_DTEMIS'} )
aAdd( aSXB, {'GFEGW1','4','01','06','Remetente','Remitente','Sender','GW1_CDREM'} )
aAdd( aSXB, {'GFEGW1','4','01','07','Destinatario','Destinatario','Recipient','GW1_CDDEST'} )
aAdd( aSXB, {'GFEGW1','5','01','','','','','GW1->GW1_NRDC'} )
aAdd( aSXB, {'GFEGW1','5','02','','','','','GW1->GW1_CDTPDC'} )
aAdd( aSXB, {'GFEGW1','5','03','','','','','GW1->GW1_EMISDC'} )
aAdd( aSXB, {'GFEGW1','5','04','','','','','GW1->GW1_SERDC'} )
//
// Consulta GFEGW4
//
aAdd( aSXB, {'GFEGW4','1','01','DB','Documentos de Carga','Documentos de Carga','Cargo Documents','GW1'} )
aAdd( aSXB, {'GFEGW4','2','01','01','GW1_CDTPDC+GW1_EMISD','GW1_CDTPDC+GW1_EMISD','GW1_CDTPDC+GW1_EMISD',''} )
aAdd( aSXB, {'GFEGW4','2','02','08','Numero','Numero','Number',''} )
aAdd( aSXB, {'GFEGW4','4','01','01','Nr Docto Carga','Nr Docto Carga','Cargo Doc.Number','GW1_NRDC'} )
aAdd( aSXB, {'GFEGW4','4','01','02','Tipo Docto Carga','Tipo Docto Carga','Cargo Type of Doc.','GW1_CDTPDC'} )
aAdd( aSXB, {'GFEGW4','4','01','03','Série Docto Carga','Serie Docto Carga','Cargo Doc.Series','GW1_SERDC'} )
aAdd( aSXB, {'GFEGW4','4','01','04','Emissor Docto Carga','Emisor Docto Carga','Cargo Doc.Issuer','GW1_EMISDC'} )
aAdd( aSXB, {'GFEGW4','4','02','05','Numero','Numero','Number','GW1_NRDC'} )
aAdd( aSXB, {'GFEGW4','4','02','06','Tipo Docto','Tipo Docto','Tp.of Document','GW1_CDTPDC'} )
aAdd( aSXB, {'GFEGW4','4','02','07','Serie','Serie','Series','GW1_SERDC'} )
aAdd( aSXB, {'GFEGW4','4','02','08','Emissor','Emisor','Issue','GW1_EMISDC'} )
aAdd( aSXB, {'GFEGW4','5','01','','','','','GW1->GW1_NRDC'} )
aAdd( aSXB, {'GFEGW4','5','02','','','','','GW1->GW1_CDTPDC'} )
aAdd( aSXB, {'GFEGW4','5','03','','','','','GW1->GW1_SERDC'} )
aAdd( aSXB, {'GFEGW4','5','04','','','','','GW1->GW1_EMISDC'} )
//
// Consulta GFESX3
//
aAdd( aSXB, {'GFESX3','1','01','RE','Cons Campos Sistema','Cons Campos Sistema','Cons.System Fields','SX3'} )
aAdd( aSXB, {'GFESX3','2','01','01','','','','GFEF3SX3()'} )
aAdd( aSXB, {'GFESX3','5','01','','','','','SX3->X3_CAMPO'} )
//
// Consulta GU1
//
aAdd( aSXB, {'GU1','1','01','DB','Grupos de Emitentes','Grupos de Emitentes','Issuers Group','GU1'} )
aAdd( aSXB, {'GU1','2','01','01','Codigo do Grupo+desc','Codigo do Grupo+desc','Group Cd + desc','CDDSGREMIT'} )
aAdd( aSXB, {'GU1','2','02','02','Descricao+grupo','Descricao+Grupo','Description + group','GU1_DESCR'} )
aAdd( aSXB, {'GU1','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU1','4','01','01','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1','4','01','02','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1','4','02','01','Descricao','Descripcion','Description','GU1_DSGREM'} )
aAdd( aSXB, {'GU1','4','02','02','Grupo','Grupo','Group','GU1_CDGREM'} )
aAdd( aSXB, {'GU1','5','01','','','','','GU1->GU1_CDGREM'} )
aAdd( aSXB, {'GU1','6','01','','','','','GU1->GU1_SIT=="1"'} )
//
// Consulta GU3
//
aAdd( aSXB, {'GU3','1','01','DB','Emitentes Transporte','Emitentes Transporte','Issuers Transport','GU3'} )
aAdd( aSXB, {'GU3','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuers Code','CODIGO'} )
aAdd( aSXB, {'GU3','4','01','01','Cod Emitente','Cod Emitente','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','01','03','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','01','04','Nome Fant','Nomb Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','01','05','Filial?','¿Sucursal?','Branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','01','06','Transp?','¿Transp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','01','07','Cliente?','¿Cliente?','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','01','08','Fornecedor?','¿Proveedor?','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','01','09','Autonomo?','¿Autonomo?','Autonomous?','GU3_AUTON'} )
aAdd( aSXB, {'GU3','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','6','01','','','','','GU3->GU3_SIT=="1"'} )
//
// Consulta GU3AUT
//
aAdd( aSXB, {'GU3AUT','1','01','DB','Emitentes Autonomos','Emisores Autonomos','Autonomous Issuer','GU3'} )
aAdd( aSXB, {'GU3AUT','2','01','06','Autonomo?','¿Autonomo?','Autonomous?','AUTONOMO'} )
aAdd( aSXB, {'GU3AUT','4','01','01','Cod Emitente','Cod Emisor','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','03','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','01','04','Insc INSS','Insc INSS','INSS Subsc','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','01','05','Dependentes','Dependientes','Dependants','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','01','06','Insc ANTT','Insc ANTT','ANTT Inscr','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','6','01','','','','','GU3->GU3_AUTON=="1" .AND. GU3->GU3_SIT=="1"'} )
//
// Consulta GU3GUC
//
aAdd( aSXB, {'GU3GUC','1','01','DB','Emitente Cliente','Emisor Cliente','Customer Issuer','GU3'} )
aAdd( aSXB, {'GU3GUC','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuer Code','CODIGO'} )
aAdd( aSXB, {'GU3GUC','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU3GUC','4','01','01','Cod Emitente','Cod Emisor','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','03','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','01','04','Nome Fant','Nomb Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','6','01','','','','','GU3->GU3_CLIEN == "1" .AND. GU3->GU3_SIT == "1"'} )
//
// Consulta GU3GVA
//
aAdd( aSXB, {'GU3GVA','1','01','DB','Emitente Transporte','Emisor Transporte','Transport Issuer','GU3'} )
aAdd( aSXB, {'GU3GVA','2','01','01','Codigo do Emitente','Codigo del Emisor','Issuer Cd','CODIGO'} )
aAdd( aSXB, {'GU3GVA','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU3GVA','4','01','01','Cod Emitente','Cod Emisor','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','6','01','','','','','(GU3->GU3_TRANSP == "1" .OR. GU3->GU3_AUTON == "1") .AND. GU3->GU3_SIT == "1"'} )
//
// Consulta GU3TR2
//
aAdd( aSXB, {'GU3TR2','1','01','DB','Transportadores','Transportadores','Carriers','GU3TRP'} )
aAdd( aSXB, {'GU3TR2','2','01','05','Transportador?','¿Transportador?','Carrier?','TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','01','01','Cod Emitente','Cod Emisor','Issuer Cd','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','01','03','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','01','04','Transp?','¿Transp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','01','05','Autonomo?','¿Autonomo?','Autonomous?','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','5','01','','','','','GU3TRP->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','6','01','','','','','GU3TRP->GU3_SIT=="1" .AND. (GU3TRP->GU3_TRANSP=="1" .OR. GU3TRP->GU3_AUTON=="1")'} )
//
// Consulta GU3TRP
//
aAdd( aSXB, {'GU3TRP','1','01','DB','Transportadores','Transportadores','Carriers','GU3'} )
aAdd( aSXB, {'GU3TRP','2','01','05','Transportador?','Transportador','Carrier',''} )
aAdd( aSXB, {'GU3TRP','4','01','01','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','02','Nome Abrev','Abrev. Nombre','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','01','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','6','01','','','','','GU3->GU3_SIT=="1".AND.(GU3->GU3_TRANSP=="1".OR. GU3->GU3_AUTON=="1")'} )
//
// Consulta GU4GU6
//
aAdd( aSXB, {'GU4GU6','1','01','DB','Motivo de Ocorrencia','Motivo de Ocurrencia','Occurrence Reason','GU4'} )
aAdd( aSXB, {'GU4GU6','2','01','01','Motivo+tipo','Motivo+tipo','Reason+type',''} )
aAdd( aSXB, {'GU4GU6','4','01','01','Motivo','Motivo','Reason','GU4_CDMOT'} )
aAdd( aSXB, {'GU4GU6','4','01','02','Tipo','Tipo','Type','GU4_CDTIPO'} )
aAdd( aSXB, {'GU4GU6','4','01','03','Descricao','Descripcion','Description','POSICIONE("GU6",1,xFilial("GU6")+GU4->GU4_CDMOT,"GU6_DESC")'} )
aAdd( aSXB, {'GU4GU6','5','01','','','','','GU4->GU4_CDMOT'} )
//
// Consulta GU4GWD
//
aAdd( aSXB, {'GU4GWD','1','01','DB','Tipo x Motivo Ocor','Tipo vs. Mot Ocurr','Type x Occur Reason','GU4'} )
aAdd( aSXB, {'GU4GWD','2','01','01','Motivo + Tipo','Motivo + Tipo','Reason + Type',''} )
aAdd( aSXB, {'GU4GWD','4','01','01','Motivo','Motivo','Reason','GU4_CDMOT'} )
aAdd( aSXB, {'GU4GWD','4','01','02','Descrição','Descripcion','Description','POSICIONE("GU6",1,xFilial("GU6")+GU4->GU4_CDMOT,"GU6_DESC")'} )
aAdd( aSXB, {'GU4GWD','5','01','','','','','GU4->GU4_CDMOT'} )
aAdd( aSXB, {'GU4GWD','6','01','','','','','GU4->GU4_CDTIPO==M->GWD_CDTIPO'} )
//
// Consulta GU5GWD
//
aAdd( aSXB, {'GU5GWD','1','01','DB','Tipo de Ocorrencia','Tipo de Ocurrencia','Type of Occurrence','GU5'} )
aAdd( aSXB, {'GU5GWD','2','01','01','Tipo','Tipo','Type',''} )
aAdd( aSXB, {'GU5GWD','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU5GWD','4','01','01','Tipo','Tipo','Type','GU5_CDTIPO'} )
aAdd( aSXB, {'GU5GWD','4','01','02','Descricao','Descripcion','Description','GU5_DESC'} )
aAdd( aSXB, {'GU5GWD','4','01','03','Evento','Evento','Event','GU5_EVENTO'} )
aAdd( aSXB, {'GU5GWD','5','01','','','','','GU5->GU5_CDTIPO'} )
aAdd( aSXB, {'GU5GWD','6','01','','','','','GU5->GU5_SIT=="1"'} )
//
// Consulta GU6
//
aAdd( aSXB, {'GU6','1','01','DB','Motivo de Ocorrência','Motivo de Ocurrencia','Reason for Occurrenc','GU6'} )
aAdd( aSXB, {'GU6','2','01','01','Motivo','Motivo','Reason',''} )
aAdd( aSXB, {'GU6','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'GU6','4','01','01','Motivo','Motivo','Reason','GU6_CDMOT'} )
aAdd( aSXB, {'GU6','4','01','02','Descricao','Descripcion','Description','GU6_DESC'} )
aAdd( aSXB, {'GU6','4','01','03','Situacao','Situacion','Status','GU6_SIT'} )
aAdd( aSXB, {'GU6','4','02','04','Descricao','Descripcion','Description','GU6_DESC'} )
aAdd( aSXB, {'GU6','4','02','05','Motivo','Motivo','Reason','GU6_CDMOT'} )
aAdd( aSXB, {'GU6','4','02','06','Situacao','Situacion','Status','GU6_SIT'} )
aAdd( aSXB, {'GU6','5','01','','','','','GU6->GU6_CDMOT'} )
//
// Consulta GU6GWD
//
aAdd( aSXB, {'GU6GWD','1','01','DB','Motivo de Ocorrencia','Motivo de Ocurrencia','Reason of Occurrence','GU6'} )
aAdd( aSXB, {'GU6GWD','2','01','01','Motivo','Motivo','Reason','GU6'} )
aAdd( aSXB, {'GU6GWD','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU6GWD','4','01','01','Motivo','Motivo','Reason','GU6_CDMOT'} )
aAdd( aSXB, {'GU6GWD','4','01','02','Descricao','Descripcion','Description','GU6_DESC'} )
aAdd( aSXB, {'GU6GWD','4','01','03','Provocador','Provocador','Teaser','GU6_PROVOC'} )
aAdd( aSXB, {'GU6GWD','5','01','','','','','GU6->GU6_CDMOT'} )
aAdd( aSXB, {'GU6GWD','5','02','','','','','GU6->GU6_DESC'} )
aAdd( aSXB, {'GU6GWD','6','01','','','','','GU6->GU6_SIT'} )
//
// Consulta GU7
//
aAdd( aSXB, {'GU7','1','01','DB','CIDADE','CIUDAD','CITY','GU7'} )
aAdd( aSXB, {'GU7','2','01','01','Cidade','Ciudad','City',''} )
aAdd( aSXB, {'GU7','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU7','4','01','01','Cidade','Ciudad','City','GU7_NRCID'} )
aAdd( aSXB, {'GU7','4','01','02','Nome','Nombre','Name','GU7_NMCID'} )
aAdd( aSXB, {'GU7','4','01','03','UF','UF','State','GU7_CDUF'} )
aAdd( aSXB, {'GU7','4','01','04','Pais','Pais','Country','GU7_CDPAIS'} )
aAdd( aSXB, {'GU7','5','01','','','','','GU7->GU7_NRCID'} )
aAdd( aSXB, {'GU7','5','02','','','','','GU7->GU7_NMCID'} )
aAdd( aSXB, {'GU7','5','03','','','','','GU7->GU7_CDUF'} )
aAdd( aSXB, {'GU7','6','01','','','','','GU7->GU7_SIT=="1"'} )
//
// Consulta GU7GUA
//
aAdd( aSXB, {'GU7GUA','1','01','DB','Cidades','Ciudades','Cities','GU7'} )
aAdd( aSXB, {'GU7GUA','2','01','01','Cidade','Ciudad','City',''} )
aAdd( aSXB, {'GU7GUA','2','02','02','Nome+uf+pais','Nomb+uf+pais','Name+state+country',''} )
aAdd( aSXB, {'GU7GUA','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU7GUA','4','01','01','Cidade','Ciudad','City','GU7_NRCID'} )
aAdd( aSXB, {'GU7GUA','4','01','02','Nome','Nombre','Name','GU7_NMCID'} )
aAdd( aSXB, {'GU7GUA','4','01','03','UF','UF','State','GU7_CDUF'} )
aAdd( aSXB, {'GU7GUA','4','01','04','Pais','Pais','Country','GU7_CDPAIS'} )
aAdd( aSXB, {'GU7GUA','4','02','01','Nome','Nombre','Name','GU7_NMCID'} )
aAdd( aSXB, {'GU7GUA','4','02','02','UF','UF','State','GU7_CDUF'} )
aAdd( aSXB, {'GU7GUA','4','02','03','Pais','Pais','Country','GU7_CDPAIS'} )
aAdd( aSXB, {'GU7GUA','4','02','04','Cidade','Ciudad','City','GU7_NRCID'} )
aAdd( aSXB, {'GU7GUA','5','01','','','','','GU7->GU7_NRCID'} )
aAdd( aSXB, {'GU7GUA','6','01','','','','','GU7->GU7_SIT=="1"'} )
//
// Consulta GU8
//
aAdd( aSXB, {'GU8','1','01','DB','Veiculos','Vehiculos','Vehicles','GU8'} )
aAdd( aSXB, {'GU8','2','01','01','Cod Veiculo','Cod Vehiculo','Vehicle Cd','PK'} )
aAdd( aSXB, {'GU8','4','01','01','Cod Veiculo','Cod Vehiculo','Vehicle Cd','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8','4','01','02','Placa','Matricula','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8','4','01','03','Proprietario','Propietario','Owner','GU8_CDPROP'} )
aAdd( aSXB, {'GU8','4','01','04','Situacao','Situacion','Status','GU8_SIT'} )
aAdd( aSXB, {'GU8','5','01','','','','','GU8->GU8_CDVEIC'} )
aAdd( aSXB, {'GU8','6','01','','','','','GU8->GU8_SIT=="1"'} )
//
// Consulta GU8PLC
//
aAdd( aSXB, {'GU8PLC','1','01','DB','Veículo (placa)','Vehiculo (placa)','Vehicle (Plate)','GU8'} )
aAdd( aSXB, {'GU8PLC','2','01','02','Placa','Placa','Plate',''} )
aAdd( aSXB, {'GU8PLC','4','01','01','Placa','Placa','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8PLC','4','01','02','Cod Veiculo','Cod Vehiculo','Vehicle Code','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8PLC','4','01','03','Proprietário','Propietario','Owner','GU8_CDPROP'} )
aAdd( aSXB, {'GU8PLC','4','01','04','Nome Proprietário','Nombre Propietario','Owner Name','POSICIONE("GU3",1,XFILIAL("GU3")+GU8->GU8_CDPROP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GU8PLC','4','01','05','Carga Útil','Carga Util','Useful Load','GU8_CARGUT'} )
aAdd( aSXB, {'GU8PLC','4','01','06','Volume Útil','Volumen Util','Useful Volum','GU8_VOLUT'} )
aAdd( aSXB, {'GU8PLC','5','01','','','','','GU8->GU8_PLACA'} )
aAdd( aSXB, {'GU8PLC','6','01','','','','','GU8->GU8_SIT=="1"'} )
//
// Consulta GU8RPL
//
aAdd( aSXB, {'GU8RPL','1','01','DB','Veículos Proprietar','Vehiculos Propiet.','Own.Vehicles','GU8'} )
aAdd( aSXB, {'GU8RPL','2','01','02','GU8_FILIAL + GU8_PLA','GU8_FILIAL + GU8_PLA','GU8_FILIAL + GU8_PLA',''} )
aAdd( aSXB, {'GU8RPL','4','01','01','Placa','Placa','Plate','GU8_PLACA'} )
aAdd( aSXB, {'GU8RPL','4','01','02','Cod Veículo','Cod. vehiculo','Vehicle Code','GU8_CDVEIC'} )
aAdd( aSXB, {'GU8RPL','4','01','03','Cod Proprietário','Cod. propietario','Owner Code','GU8_CDPROP'} )
aAdd( aSXB, {'GU8RPL','4','01','04','Nome Proprietário','Nombre propietario','Owner Name','POSICIONE("GU3",1,XFILIAL("GU3")+GU8->GU8_CDPROP,"GU3_NMEMIT")'} )
aAdd( aSXB, {'GU8RPL','4','01','05','Carga Útil','Carga util','Useful Load','GU8_CARGUT'} )
aAdd( aSXB, {'GU8RPL','4','01','06','Volume Útil','Volumen util','Useful Volume','GU8_VOLUT'} )
aAdd( aSXB, {'GU8RPL','5','01','','','','','GU8->GU8_PLACA'} )
aAdd( aSXB, {'GU8RPL','6','01','','','','','GFEA50TRPL()'} )
//
// Consulta GU9
//
aAdd( aSXB, {'GU9','1','01','DB','Regioes','Regiones','Areas','GU9'} )
aAdd( aSXB, {'GU9','2','01','01','Regiao','Region','Area',''} )
aAdd( aSXB, {'GU9','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU9','4','01','01','Regiao','Region','Area','GU9_NRREG'} )
aAdd( aSXB, {'GU9','4','01','02','Nome','Nombre','Name','GU9_NMREG'} )
aAdd( aSXB, {'GU9','4','01','03','Situacao','Situacion','Status','GU9_SIT'} )
aAdd( aSXB, {'GU9','5','01','','','','','GU9->GU9_NRREG'} )
//
// Consulta GU9GUA
//
aAdd( aSXB, {'GU9GUA','1','01','DB','Regioes','Regiones','Areas','GU9'} )
aAdd( aSXB, {'GU9GUA','2','01','01','Regiao','Region','Area',''} )
aAdd( aSXB, {'GU9GUA','2','02','02','Nome','Nombre','Name',''} )
aAdd( aSXB, {'GU9GUA','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GU9GUA','4','01','01','Regiao','Region','Area','GU9_NRREG'} )
aAdd( aSXB, {'GU9GUA','4','01','02','Nome','Nombre','Name','GU9_NMREG'} )
aAdd( aSXB, {'GU9GUA','4','01','03','UF','UF','State','GU9_CDUF'} )
aAdd( aSXB, {'GU9GUA','4','01','04','Pais','Pais','Country','GU9_CDPAIS'} )
aAdd( aSXB, {'GU9GUA','4','02','01','Nome','Nombre','Name','GU9_NMREG'} )
aAdd( aSXB, {'GU9GUA','4','02','02','UF','UF','State','GU9_CDUF'} )
aAdd( aSXB, {'GU9GUA','4','02','03','Pais','Pais','Country','GU9_CDPAIS'} )
aAdd( aSXB, {'GU9GUA','4','02','04','Regiao','Region','Area','GU9_NRREG'} )
aAdd( aSXB, {'GU9GUA','5','01','','','','','GU9->GU9_NRREG'} )
aAdd( aSXB, {'GU9GUA','6','01','','','','','GU9->GU9_SIT=="1"'} )
//
// Consulta GUB
//
aAdd( aSXB, {'GUB','1','01','DB','Classificacoes Frete','Clasificac. Flete','Freight Classif.','GUB'} )
aAdd( aSXB, {'GUB','2','01','02','Situacao+classific','Situac.+clasific','Status+classif.','SIT+COD'} )
aAdd( aSXB, {'GUB','2','02','03','Descricao','Descripcion','Description','DESCRICAO'} )
aAdd( aSXB, {'GUB','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GUB','4','01','01','Classific','Clasific','Classification','GUB_CDCLFR'} )
aAdd( aSXB, {'GUB','4','01','02','Descricao','Descripcion','Description','GUB_DSCLFR'} )
aAdd( aSXB, {'GUB','4','01','03','Situacao','Situacion','Status','GUB_SIT'} )
aAdd( aSXB, {'GUB','4','02','01','Descricao','Descripcion','Description','GUB_DSCLFR'} )
aAdd( aSXB, {'GUB','4','02','02','Classific','Clasific','Classification','GUB_CDCLFR'} )
aAdd( aSXB, {'GUB','4','02','03','Situacao','Situacion','Status','GUB_SIT'} )
aAdd( aSXB, {'GUB','5','01','','','','','GUB->GUB_CDCLFR'} )
aAdd( aSXB, {'GUB','6','01','','','','','GUB->GUB_SIT=="1"'} )
//
// Consulta GUE
//
aAdd( aSXB, {'GUE','1','01','DB','Contas Contabeis','Cuentas Contables','Ledger Account','GUE'} )
aAdd( aSXB, {'GUE','2','01','01','Cta Contabil','Cta Contable','Ledger Account',''} )
aAdd( aSXB, {'GUE','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GUE','4','01','01','Cta Contabil','Cta Contable','Ledger Account','GUE_CTACTB'} )
aAdd( aSXB, {'GUE','4','01','02','Titulo','Titulo','Bill','GUE_TITULO'} )
aAdd( aSXB, {'GUE','5','01','','','','','GUE->GUE_CTACTB'} )
//
// Consulta GUECD
//
aAdd( aSXB, {'GUECD','1','01','DB','Cod. Cta Contábil','Cód.Cta.Contable','Ledger Code','GUE'} )
aAdd( aSXB, {'GUECD','2','01','01','Cta Contábil','Cta.Contable','Ledger',''} )
aAdd( aSXB, {'GUECD','4','01','01','Cta Contábil','Cta.Contable','Ledger','GUE_CTACTB'} )
aAdd( aSXB, {'GUECD','4','01','02','Titulo','Título','Bill','GUE_TITULO'} )
aAdd( aSXB, {'GUECD','5','01','','','','','GUE_CTACTB'} )
//
// Consulta GUG
//
aAdd( aSXB, {'GUG','1','01','DB','Unitizadores Carga','Unitizadores Carga','Load Unitized','GUG'} )
aAdd( aSXB, {'GUG','2','01','01','Unitizador','Unitizador','Unitized','PK'} )
aAdd( aSXB, {'GUG','2','02','02','Descricao','Descripcion','Description','DESCRICAO'} )
aAdd( aSXB, {'GUG','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GUG','4','01','01','Unitizador','Unitizador','Unitized','GUG_CDUNIT'} )
aAdd( aSXB, {'GUG','4','01','02','Descricao','Descripcion','Description','GUG_DSUNIT'} )
aAdd( aSXB, {'GUG','4','01','03','TARA','TARA','TARE','GUG_TARA'} )
aAdd( aSXB, {'GUG','4','01','04','Volume','Volumen','Volume','GUG_VOLUME'} )
aAdd( aSXB, {'GUG','4','01','05','Vol Ocupado','Vol Ocupado','Occupied Vol','GUG_VOLOCU'} )
aAdd( aSXB, {'GUG','4','02','01','Descricao','Descripcion','Description','GUG_DSUNIT'} )
aAdd( aSXB, {'GUG','4','02','02','Unitizador','Unitizador','Unitized','GUG_CDUNIT'} )
aAdd( aSXB, {'GUG','4','02','03','TARA','TARA','TARE','GUG_TARA'} )
aAdd( aSXB, {'GUG','4','02','04','Volume','Volumen','Volum','GUG_VOLUME'} )
aAdd( aSXB, {'GUG','4','02','05','Vol Ocupado','Vol Ocupado','Occupied vol','GUG_VOLOCU'} )
aAdd( aSXB, {'GUG','5','01','','','','','GUG->GUG_CDUNIT'} )
aAdd( aSXB, {'GUG','6','01','','','','','GUG->GUG_SIT=="1"'} )
//
// Consulta GUH
//
aAdd( aSXB, {'GUH','1','01','DB','Centro de Custo','Centro de costo','Cost Center','GUH'} )
aAdd( aSXB, {'GUH','2','01','01','Centro de custo','Centro de costo','Cost Center',''} )
aAdd( aSXB, {'GUH','4','01','01','Centro de Custo','Centro de Costo','Cost Center','GUH_CCUSTO'} )
aAdd( aSXB, {'GUH','4','01','02','Descrição','Descripcion','Description','GUH_DESC'} )
aAdd( aSXB, {'GUH','5','01','','','','','GUH_CCUSTO'} )
aAdd( aSXB, {'GUH','5','02','','','','','GUH_DESC'} )
//
// Consulta GUHCD
//
aAdd( aSXB, {'GUHCD','1','01','DB','Cod. Centro de Custo','Cód.Centro de Costo','Cost Center Code','GUH'} )
aAdd( aSXB, {'GUHCD','2','01','01','Cent. Custo','Centro de Costo','Cost Center',''} )
aAdd( aSXB, {'GUHCD','4','01','01','Cent. Custo','Centro de Costo','Cost Center','GUH_CCUSTO'} )
aAdd( aSXB, {'GUHCD','4','01','02','Descrição','Descripción','Description','GUH_DESC'} )
aAdd( aSXB, {'GUHCD','5','01','','','','','GUH_CCUSTO'} )
//
// Consulta GUQ
//
aAdd( aSXB, {'GUQ','1','01','DB','Tipos de Itens','Tipo de Itens','Tp of items','GUQ'} )
aAdd( aSXB, {'GUQ','2','01','02','Tipo de Item+situaca','Tipo de Item+situac.','Tp Item+status','SIT+COD'} )
aAdd( aSXB, {'GUQ','2','02','03','Descricao','Descripcion','Description','DESCRICAO'} )
aAdd( aSXB, {'GUQ','3','01','01','Cadastra Novo','Archivo Nuevo','Register new','01'} )
aAdd( aSXB, {'GUQ','4','01','01','Tipo de Item','Tipo de Item','Tp of Item','GUQ_TPITEM'} )
aAdd( aSXB, {'GUQ','4','01','02','Descricao','Descripcion','Description','GUQ_DSTPIT'} )
aAdd( aSXB, {'GUQ','4','01','03','SItuacao','SItuacion','Status','GUQ_SIT'} )
aAdd( aSXB, {'GUQ','4','02','01','Descricao','Descripcion','Description','GUQ_DSTPIT'} )
aAdd( aSXB, {'GUQ','4','02','02','Tipo de Item','Tipo de Item','Type of Item','GUQ_TPITEM'} )
aAdd( aSXB, {'GUQ','4','02','03','SItuacao','SItuacion','Status','GUQ_SIT'} )
aAdd( aSXB, {'GUQ','5','01','','','','','GUQ->GUQ_TPITEM'} )
aAdd( aSXB, {'GUQ','5','02','','','','','GUQ->GUQ_DSTPIT'} )
aAdd( aSXB, {'GUQ','6','01','','','','','GUQ->GUQ_SIT=="1"'} )
//
// Consulta GUQCD
//
aAdd( aSXB, {'GUQCD','1','01','DB','Código Tp. Item','Codigo Tp. Item','Tp.Item Code','GUQ'} )
aAdd( aSXB, {'GUQCD','2','01','01','Tipo de Item','Tipo de Item','Type of Item',''} )
aAdd( aSXB, {'GUQCD','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GUQCD','4','01','01','Tipo de Item','Tipo de Item','Type of Item','GUQ_TPITEM'} )
aAdd( aSXB, {'GUQCD','4','01','02','Descrição','Descripcion','Description','GUQ_DSTPIT'} )
aAdd( aSXB, {'GUQCD','4','01','03','Situação','Situacion','Status','GUQ_SIT'} )
aAdd( aSXB, {'GUQCD','5','01','','','','','GUQ_TPITEM'} )
aAdd( aSXB, {'GUQCD','6','01','','','','','GUQ->GUQ_SIT == "1"'} )
//
// Consulta GUU
//
aAdd( aSXB, {'GUU','1','01','DB','MOTORISTAS/AJUDANTES','CONDUCTORES/AYUD.','DRIVERS/HELPERS','GUU'} )
aAdd( aSXB, {'GUU','2','01','01','Cod Mot/Ajud','Cod Cond/Ayud','Reas/Help Cd','PK'} )
aAdd( aSXB, {'GUU','2','02','02','Cpf','CPF','CPF','CPF'} )
aAdd( aSXB, {'GUU','2','03','03','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GUU','2','04','04','Pseud/Apelid','Seud/Apodo','Psed/Nick Name','APELIDO'} )
aAdd( aSXB, {'GUU','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GUU','4','01','01','Cod Mot/Ajud','Cod Con/Ayud','Reas/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','01','02','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','01','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','01','04','Pseud/Apelid','Seud/Apodo','Pseu/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','01','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','01','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','02','01','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','02','02','Cod Mot/Ajud','Cod Cond/Ayud','Reas/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','02','03','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','02','04','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','02','05','Pseud/Apelid','Seud/Apodo','Pseud/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','02','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','03','01','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','03','02','Cod Mot/Ajud','Cod Cond/Ayud','Readon/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','03','03','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','03','04','Pseud/Apelid','Seud/Apodo','Pseud/Nick Name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','03','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','03','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','4','04','01','Pseud/Apelid','Pseud/Apelid','Pseud/Nick name','GUU_PSEUD'} )
aAdd( aSXB, {'GUU','4','04','02','Cod Mot/Ajud','Cod Cond/Ayud','Reason/Help Cd','GUU_CDMTR'} )
aAdd( aSXB, {'GUU','4','04','03','Nome','Nombre','Name','GUU_NMMTR'} )
aAdd( aSXB, {'GUU','4','04','04','Tipo','Tipo','Type','GUU_TPMTR'} )
aAdd( aSXB, {'GUU','4','04','05','CPF','CPF','CPF','GUU_IDFED'} )
aAdd( aSXB, {'GUU','4','04','06','Situacao','Situacion','Status','GUU_SIT'} )
aAdd( aSXB, {'GUU','5','01','','','','','GUU->GUU_CDMTR'} )
aAdd( aSXB, {'GUU','6','01','','','','','GUU->GUU_SIT=="1"'} )
//
// Consulta GUYA
//
aAdd( aSXB, {'GUYA','1','01','DB','Comp. Tab. Frte c/ F','Comp. Tab. Fle c/ F','Comp. Tab Freight cF','GUY'} )
aAdd( aSXB, {'GUYA','2','01','01','Emitente+tabela+nego','Emisor+tabla+neg.','Issuer+table+trading',''} )
aAdd( aSXB, {'GUYA','4','01','01','Emitente','Emisor','Issuer','GUY_CDEMIT'} )
aAdd( aSXB, {'GUYA','4','01','02','Tabela','Tabla','Table','GUY_NRTAB'} )
aAdd( aSXB, {'GUYA','4','01','03','Negociacao','Negociacion','Trading','GUY_NRNEG'} )
aAdd( aSXB, {'GUYA','4','01','04','Componente','Componente','Component','GUY_CDCOMP'} )
aAdd( aSXB, {'GUYA','5','01','','','','','GUY->GUY_CDCOMP'} )
aAdd( aSXB, {'GUYA','6','01','','','','','GUY->GUY_CDEMIT==M->GV6_CDEMIT .AND. GUY->GUY_NRTAB==M->GV6_NRTAB .AND. GUY->GUY_NRNEG==M->GV6_NRNEG'} )
//
// Consulta GV2FRT
//
aAdd( aSXB, {'GV2FRT','1','01','DB','Componente de Frete','Componente de Flete','Freight Component','GV2'} )
aAdd( aSXB, {'GV2FRT','2','01','01','Componente','Componente','Component',''} )
aAdd( aSXB, {'GV2FRT','2','02','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'GV2FRT','3','01','01','Cadastra Novo','Archivo Nuevo','Register new','01'} )
aAdd( aSXB, {'GV2FRT','4','01','01','Componente','Componente','Component','GV2_CDCOMP'} )
aAdd( aSXB, {'GV2FRT','4','01','02','Descricao','Descripcion','Description','GV2_DSCOMP'} )
aAdd( aSXB, {'GV2FRT','4','01','03','Calc. Sobre','Calc. Sobre','Calc. On','GV2_ATRCAL'} )
aAdd( aSXB, {'GV2FRT','4','02','01','Descricao','Descripcion','Description','GV2_DSCOMP'} )
aAdd( aSXB, {'GV2FRT','4','02','02','Componente','Componente','Component','GV2_CDCOMP'} )
aAdd( aSXB, {'GV2FRT','4','02','03','Calc. Sobre','Calc. Sobre','Calc. on','GV2_ATRCAL'} )
aAdd( aSXB, {'GV2FRT','5','01','','','','','GV2->GV2_CDCOMP'} )
//
// Consulta GV3
//
aAdd( aSXB, {'GV3','1','01','DB','Tipos de Veiculo','Tipos de Vehiculo','Types of Vehicle','GV3'} )
aAdd( aSXB, {'GV3','2','01','01','Tipo Veiculo','Tipo Vehiculo','Tp Vehicle','PK'} )
aAdd( aSXB, {'GV3','2','02','02','Descricao','Descripcion','Description','DESCRICAO'} )
aAdd( aSXB, {'GV3','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GV3','4','01','01','Filial','Sucursal','Branch','GV3_FILIAL'} )
aAdd( aSXB, {'GV3','4','01','02','Tipo Veiculo','Tipo Vehiculo','Tp Vehicle','GV3_CDTPVC'} )
aAdd( aSXB, {'GV3','4','01','03','Descricao','Descripcion','Description','GV3_DSTPVC'} )
aAdd( aSXB, {'GV3','4','01','04','Situacao','Situacion','Status','GV3_SIT'} )
aAdd( aSXB, {'GV3','4','01','05','Posicao','Posicion','Position','GV3_POSCOM'} )
aAdd( aSXB, {'GV3','4','01','06','Carga Util','Carga Util','Us. Cargo','GV3_CARGUT'} )
aAdd( aSXB, {'GV3','4','01','07','Volume Util','Volum. Util','Us Volume','GV3_VOLUT'} )
aAdd( aSXB, {'GV3','4','02','01','Filial','Sucursal','Branch','GV3_FILIAL'} )
aAdd( aSXB, {'GV3','4','02','02','Descricao','Descripcion','Description','GV3_DSTPVC'} )
aAdd( aSXB, {'GV3','4','02','03','Tipo Veiculo','Tipo Vehiculo','Tp Vehicle','GV3_CDTPVC'} )
aAdd( aSXB, {'GV3','4','02','04','Situacao','Situacion','Status','GV3_SIT'} )
aAdd( aSXB, {'GV3','4','02','05','Posicao','Posicion','Position','GV3_POSCOM'} )
aAdd( aSXB, {'GV3','4','02','06','Carga Util','Carga Util','Useful Cargo','GV3_CARGUT'} )
aAdd( aSXB, {'GV3','4','02','07','Volume Util','Volum. Util','Us. Volume','GV3_VOLUT'} )
aAdd( aSXB, {'GV3','5','01','','','','','GV3->GV3_CDTPVC'} )
aAdd( aSXB, {'GV3','6','01','','','','','GV3_SIT=="1"'} )
//
// Consulta GV4
//
aAdd( aSXB, {'GV4','1','01','DB','Tipos de Operacao','Tipos de Operacion','Tp Operation','GV4'} )
aAdd( aSXB, {'GV4','2','01','02','Situacao+tipo Oper','Situacao+tipo Oper','Status+tp Oper','SITUACAO'} )
aAdd( aSXB, {'GV4','2','02','03','Descricao','Descripcion','Description','DESCRICAO'} )
aAdd( aSXB, {'GV4','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GV4','4','01','01','Tipo Oper','Tipo Oper','Tp Operation','GV4_CDTPOP'} )
aAdd( aSXB, {'GV4','4','01','02','Descricao','Descripcion','Description','GV4_DSTPOP'} )
aAdd( aSXB, {'GV4','4','01','03','Sentido','Sentido','Direction','GV4_SENTID'} )
aAdd( aSXB, {'GV4','4','02','01','Descricao','Descripcion','Description','GV4_DSTPOP'} )
aAdd( aSXB, {'GV4','4','02','02','Tipo Oper','Tipo Oper','Tp Operation','GV4_CDTPOP'} )
aAdd( aSXB, {'GV4','4','02','03','Sentido','Sentido','Direction','GV4_SENTID'} )
aAdd( aSXB, {'GV4','5','01','','','','','GV4->GV4_CDTPOP'} )
aAdd( aSXB, {'GV4','6','01','','','','','GV4->GV4_SIT=="1"'} )
//
// Consulta GV5
//
aAdd( aSXB, {'GV5','1','01','DB','Tipos de Documentos','Tipo de Documentos','Tp Documents','GV5'} )
aAdd( aSXB, {'GV5','2','01','01','Tipo docto','Tipo docto','Tp Doc','PK'} )
aAdd( aSXB, {'GV5','2','02','02','Descricao','Descripcion','description','DESCRICAO'} )
aAdd( aSXB, {'GV5','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GV5','4','01','01','Tipo Docto','Tipo Docto','Tp Doc','GV5_CDTPDC'} )
aAdd( aSXB, {'GV5','4','01','02','Descricao','Descripcion','Description','GV5_DSTPDC'} )
aAdd( aSXB, {'GV5','4','01','03','Situacao','Situacion','Status','GV5_SIT'} )
aAdd( aSXB, {'GV5','4','01','04','Tipo Transp','Tipo Transp','Tp Transp','GV5_TPTRP'} )
aAdd( aSXB, {'GV5','4','01','05','Sentido','Sentido','Direction','GV5_SENTID'} )
aAdd( aSXB, {'GV5','4','02','01','Descricao','Descripcion','Description','GV5_DSTPDC'} )
aAdd( aSXB, {'GV5','4','02','02','Tipo Docto','Tipo Docto','Tp Doc','GV5_CDTPDC'} )
aAdd( aSXB, {'GV5','4','02','03','Situacao','Situacion','Status','GV5_SIT'} )
aAdd( aSXB, {'GV5','4','02','04','Tipo Transp','Tipo Transp','Tp Transp','GV5_TPTRP'} )
aAdd( aSXB, {'GV5','4','02','05','Sentido','Sentido','Direction','GV5_SENTID'} )
aAdd( aSXB, {'GV5','5','01','','','','','GV5->GV5_CDTPDC'} )
aAdd( aSXB, {'GV5','6','01','','','','','GV5->GV5_SIT=="1"'} )
//
// Consulta GV7
//
aAdd( aSXB, {'GV7','1','01','DB','Faixa/Tipo Veiculo','Rango/Tipo Vehicu','Range/Tp Vehicle','GV7'} )
aAdd( aSXB, {'GV7','2','01','01','Emitente+tabela+nego','Emisor+tabla+neg','Issuer+table+trading',''} )
aAdd( aSXB, {'GV7','4','01','01','Emitente','Emisor','Issuer','GV7_CDEMIT'} )
aAdd( aSXB, {'GV7','4','01','02','Tabela','Tabla','Table','GV7_NRTAB'} )
aAdd( aSXB, {'GV7','4','01','03','Negociacao','Negociacion','Trading','GV7_NRNEG'} )
aAdd( aSXB, {'GV7','4','01','04','Seq Faixa','Sec. Rango','Range Seq.','GV7_CDFXTV'} )
aAdd( aSXB, {'GV7','4','01','05','Qtde. Final','Cant. Final','Final Amount','GV7_QTFXFI'} )
aAdd( aSXB, {'GV7','5','01','','','','','GV7->GV7_CDFXTV'} )
//
// Consulta GV7A
//
aAdd( aSXB, {'GV7A','1','01','DB','Faixa/ Tipo Veic.','Rango/ Tipo Vehic.','Range/Vehc. Type','GV7'} )
aAdd( aSXB, {'GV7A','2','01','01','Emitente+tabela+nego','Emisor+tabla+neg','Issuer+table+trading',''} )
aAdd( aSXB, {'GV7A','4','01','01','Emitente','Emisor','Issuer','GV7_CDEMIT'} )
aAdd( aSXB, {'GV7A','4','01','02','Tabela','Tabla','Table','GV7_NRTAB'} )
aAdd( aSXB, {'GV7A','4','01','03','Negociacao','Negociacion','Trading','GV7_NRNEG'} )
aAdd( aSXB, {'GV7A','4','01','04','Seq Faixa','Sec. Rango','Range Seq.','GV7_CDFXTV'} )
aAdd( aSXB, {'GV7A','5','01','','','','','GV7->GV7_CDFXTV'} )
aAdd( aSXB, {'GV7A','6','01','','','','','GV7->GV7_CDEMIT==M->GV6_CDEMIT .AND. GV7->GV7_NRTAB==M->GV6_NRTAB .AND.  GV7->GV7_NRNEG==M->GV6_NRNEG'} )
//
// Consulta GV7ESP
//
aAdd( aSXB, {'GV7ESP','1','01','RE','Consulta da Faixa','Consulta del Rango','Query Range','GV7'} )
aAdd( aSXB, {'GV7ESP','2','01','01','','','','GFEAGV7FX()'} )
aAdd( aSXB, {'GV7ESP','5','01','','','','','GV7->GV7_CDFXTV'} )
//
// Consulta GV8A
//
aAdd( aSXB, {'GV8A','1','01','DB','Rota de Frete c/ Fil','Ruta de Flete c/ Suc','freight route w br','GV8'} )
aAdd( aSXB, {'GV8A','2','01','01','Emitente+tabela+nego','Emsor+tabla+neg','Issuer+table+trading',''} )
aAdd( aSXB, {'GV8A','4','01','01','Emitente','Emisor','Issuer','GV8_CDEMIT'} )
aAdd( aSXB, {'GV8A','4','01','02','Tabela','Tabla','Table','GV8_NRTAB'} )
aAdd( aSXB, {'GV8A','4','01','03','Negociacao','Negociacion','Trading','GV8_NRNEG'} )
aAdd( aSXB, {'GV8A','4','01','04','Rota','Ruta','Route','GV8_NRROTA'} )
aAdd( aSXB, {'GV8A','5','01','','','','','GV8->GV8_NRROTA'} )
aAdd( aSXB, {'GV8A','6','01','','','','','GV8->GV8_CDEMIT == M->GV6_CDEMIT .AND. GV8->GV8_NRTAB == M->GV6_NRTAB .AND. GV8->GV8_NRNEG == M->GV6_NRNEG'} )
//
// Consulta GV8ROT
//
aAdd( aSXB, {'GV8ROT','1','01','RE','Consulta de Rota','Consulta de Ruta','Query Route','GV8'} )
aAdd( aSXB, {'GV8ROT','2','01','01','','','','GFEAGV7ROT()'} )
aAdd( aSXB, {'GV8ROT','5','01','','','','','GV8->GV8_NRROTA'} )
//
// Consulta GV9
//
aAdd( aSXB, {'GV9','1','01','DB','Negociacao Tab Frete','Negociac. Tab Flete','Trading Freight Tabl','GV9'} )
aAdd( aSXB, {'GV9','2','01','01','Emitente+tabela+nego','Emisor+tabla+neg.','Issuer+table+trading',''} )
aAdd( aSXB, {'GV9','4','01','01','Emitente','Emisor','Issuer','GV9_CDEMIT'} )
aAdd( aSXB, {'GV9','4','01','02','Tabela','Tabla','Table','GV9_NRTAB'} )
aAdd( aSXB, {'GV9','4','01','03','Negociacao','Negociac.','Trading','GV9_NRNEG'} )
aAdd( aSXB, {'GV9','4','01','04','Class Frete','Clas Flete','Freight Class','GV9_CDCLFR'} )
aAdd( aSXB, {'GV9','4','01','05','Tipo Oper.','Tipo Oper.','Tp Operation','GV9_CDTPOP'} )
aAdd( aSXB, {'GV9','4','01','06','Vigencia De','De Vigencia','Effectiveness From','GV9_DTVALI'} )
aAdd( aSXB, {'GV9','5','01','','','','','GV9->GV9_CDEMIT'} )
aAdd( aSXB, {'GV9','5','02','','','','','GV9->GV9_NRTAB'} )
aAdd( aSXB, {'GV9','5','03','','','','','GV9->GV9_NRNEG'} )
//
// Consulta GV9P
//
aAdd( aSXB, {'GV9P','1','01','DB','Negociação /Parametr','Negociacion /Paramet','Negoc./Param.','GV9'} )
aAdd( aSXB, {'GV9P','2','01','01','GV9_FILIAL+GV9_CDEMI','GV9_FILIAL+GV9_CDEMI','GV9_FILIAL+GV9_CDEMI',''} )
aAdd( aSXB, {'GV9P','4','01','01','Emitente','Emitente','Issuer','GV9_CDEMIT'} )
aAdd( aSXB, {'GV9P','4','01','02','Tabela','Tabla','Table','GV9_NRTAB'} )
aAdd( aSXB, {'GV9P','4','01','03','Negociação','Negociación','Negociation','GV9_NRNEG'} )
aAdd( aSXB, {'GV9P','5','01','','','','','GV9_NRNEG'} )
//
// Consulta GVA1
//
aAdd( aSXB, {'GVA1','1','01','RE','Tabela','Tabla','Table','GVA'} )
aAdd( aSXB, {'GVA1','2','01','01','','','','GFEGVAF3()'} )
aAdd( aSXB, {'GVA1','5','01','','','','','VAR_IXB'} )
//
// Consulta GVA2
//
aAdd( aSXB, {'GVA2','1','01','DB','Tabela Frete Normal','Tabla Flete Normal','Normal Freight Table','GVA'} )
aAdd( aSXB, {'GVA2','2','01','01','Emitente+tabela','Emisor+tabla','Issuer+table',''} )
aAdd( aSXB, {'GVA2','4','01','01','Emitente','Emisor','Issuer','GVA_CDEMIT'} )
aAdd( aSXB, {'GVA2','4','01','02','Tabela','Tabla','Table','GVA_NRTAB'} )
aAdd( aSXB, {'GVA2','4','01','03','Descricao','Descripcion','Description','GVA_DSTAB'} )
aAdd( aSXB, {'GVA2','4','01','04','Data Criacao','Fecha Creac.','Date Creation','GVA_DTCRIA'} )
aAdd( aSXB, {'GVA2','4','01','05','Hora Criacao','Hora Creacion','Time Creation','GVA_HRCRIA'} )
aAdd( aSXB, {'GVA2','5','01','','','','','GVA->GVA_CDEMIT'} )
aAdd( aSXB, {'GVA2','5','02','','','','','GVA->GVA_NRTAB'} )
aAdd( aSXB, {'GVA2','6','01','','','','','GVA_TPTAB=="1"'} )
//
// Consulta GVA3
//
aAdd( aSXB, {'GVA3','1','01','DB','Tabela de Frete','Tabla de Flete','Freight Table','GVA'} )
aAdd( aSXB, {'GVA3','2','01','01','Emitente + Tabela','Emitente + Tabla','Issuer + Table',''} )
aAdd( aSXB, {'GVA3','4','01','01','Tabela','Tabla Utilizada','Table','GVA_NRTAB'} )
aAdd( aSXB, {'GVA3','4','01','02','Descrição','Descripcion','Description','GVA_DSTAB'} )
aAdd( aSXB, {'GVA3','4','01','03','Tipo','Tipo','Type','GVA_TPTAB'} )
aAdd( aSXB, {'GVA3','4','01','04','Data Criação','Fecha Creacion','Creation Date','GVA_DTCRIA'} )
aAdd( aSXB, {'GVA3','4','01','05','Hora Criação','Hora Creacion','Creation Time','GVA_HRCRIA'} )
aAdd( aSXB, {'GVA3','5','01','','','','','GVA_NRTAB'} )
aAdd( aSXB, {'GVA3','6','01','','','','','GVA->GVA_CDEMIT==M->GWU_TRP'} )
//
// Consulta GVA4
//
aAdd( aSXB, {'GVA4','1','01','DB','Tabela de Frete','Tabla de Flete','Freight Table','GVA'} )
aAdd( aSXB, {'GVA4','2','01','01','Emitente+Tabela','Emisor+Tabla','Issuer+Table',''} )
aAdd( aSXB, {'GVA4','4','01','01','Tabela','Tabla','Table','GVA_NRTAB'} )
aAdd( aSXB, {'GVA4','4','01','02','Descrição','Descripcion','Description','GVA_DSTAB'} )
aAdd( aSXB, {'GVA4','4','01','03','Tipo','Tipo','Type','GVA_TPTAB'} )
aAdd( aSXB, {'GVA4','4','01','04','Data Criação','Fch. Creacion','Creation Date','GVA_DTCRIA'} )
aAdd( aSXB, {'GVA4','4','01','05','Hora Criação','Hora Creacion','Creation Time','GVA_HRCRIA'} )
aAdd( aSXB, {'GVA4','5','01','','','','','GVA_NRTAB'} )
aAdd( aSXB, {'GVA4','6','01','','','','','GVA->GVA_CDEMIT==M->GWU_TRPCOM'} )
//
// Consulta GVABF
//
aAdd( aSXB, {'GVABF','1','01','DB','Tabela de Frete','Tabla de Flete','Freight Table','GVA'} )
aAdd( aSXB, {'GVABF','2','01','01','Emitente+tabela','Emitente+tabla','Issuer + Table',''} )
aAdd( aSXB, {'GVABF','4','01','01','Emitente','Emitente','Issuer','GVA_CDEMIT'} )
aAdd( aSXB, {'GVABF','4','01','02','Tabela','Tabea','Table','GVA_NRTAB'} )
aAdd( aSXB, {'GVABF','4','01','03','Descricao','Descripcion','Description','GVA_DSTAB'} )
aAdd( aSXB, {'GVABF','4','01','04','Tipo','Tipo','Type','GVA_TPTAB'} )
aAdd( aSXB, {'GVABF','4','01','05','Data Criacao','Fecha Creacion','Creation Date','GVA_DTCRIA'} )
aAdd( aSXB, {'GVABF','4','01','06','Hora Criacao','Hora Creacion','Creation Time','GVA_HRCRIA'} )
aAdd( aSXB, {'GVABF','5','01','','','','','GVA->GVA_CDEMIT'} )
aAdd( aSXB, {'GVABF','5','02','','','','','GVA->GVA_NRTAB'} )
aAdd( aSXB, {'GVABF','6','01','','','','','GVA->GVA_TPTAB == "1" .AND. (GVA->GVA_CDEMIT != FwFldGet(GVA_CDEMIT) .OR. GVA->GVA_NRTAB != FwFldGet("GVA_NRTAB"))'} )
//
// Consulta GVAP
//
aAdd( aSXB, {'GVAP','1','01','DB','Tabela de Frete/Para','Tabla de Flete /A','Freig.Table/Par.','GVA'} )
aAdd( aSXB, {'GVAP','2','01','01','GVA_FILIAL+GVA_CDEMI','GVA_FILIAL+GVA_CDEMI','GVA_FILIAL+GVA_CDEMI',''} )
aAdd( aSXB, {'GVAP','4','01','01','Emitente','Emitente','Issuer','GVA_CDEMIT'} )
aAdd( aSXB, {'GVAP','4','01','02','Tabela','Tabla','Table','GVA_NRTAB'} )
aAdd( aSXB, {'GVAP','5','01','','','','','GVA_NRTAB'} )
//
// Consulta GVC
//
aAdd( aSXB, {'GVC','1','01','DB','Operação','Operacion','Operation','GVC'} )
aAdd( aSXB, {'GVC','2','01','01','Operação','Operacion','Operation',''} )
aAdd( aSXB, {'GVC','4','01','01','Cod Operação','Cod.Operacion','Operation Code','GVC_CDOPER'} )
aAdd( aSXB, {'GVC','4','01','02','Descrição','Descripcion','Description','GVC_DSOPER'} )
aAdd( aSXB, {'GVC','4','01','03','Sentido','Sentido','Direction','GVC_SENTID'} )
aAdd( aSXB, {'GVC','5','01','','','','','GVC_CDOPER'} )
//
// Consulta GVD
//
aAdd( aSXB, {'GVD','1','01','DB','Endereço Mercadoria','Direccion Mercaderia','Merchandise Address','GVD'} )
aAdd( aSXB, {'GVD','2','01','01','End Mercadoria','Dir.Mercaderia','Merchandise Add.',''} )
aAdd( aSXB, {'GVD','4','01','01','Cod Endereço','Cod.Direccion','Address Code','GVD_CDENDE'} )
aAdd( aSXB, {'GVD','4','01','02','Desc Endereço','Desc.Direccion','Address Desc.','GVD_DSENDE'} )
aAdd( aSXB, {'GVD','4','01','03','Sentido','Sentido','Direction','GVD_SENTID'} )
aAdd( aSXB, {'GVD','4','01','04','Situação','Situacion','Status','GVD_SIT'} )
aAdd( aSXB, {'GVD','5','01','','','','','GVD->GVD_CDENDE'} )
aAdd( aSXB, {'GVD','5','02','','','','','GVD->GVD_DSENDE'} )
aAdd( aSXB, {'GVD','6','01','','','','','GVD->GVD_SIT=="1"'} )
//
// Consulta GVE
//
aAdd( aSXB, {'GVE','1','01','DB','Visitante','Visitante','Visitor','GVE'} )
aAdd( aSXB, {'GVE','2','01','01','Visitante','Visitante','Visitor',''} )
aAdd( aSXB, {'GVE','4','01','01','Cód Visitante','Cod.Visitante','Visitor Code','GVE_CDVISI'} )
aAdd( aSXB, {'GVE','4','01','02','Nome Visitante','Nombre Visitante','Visitor Name','GVE_NMVISI'} )
aAdd( aSXB, {'GVE','4','01','03','CPF','CPF','CPF','GVE_CPF'} )
aAdd( aSXB, {'GVE','5','01','','','','','GVE->GVE_CDVISI'} )
aAdd( aSXB, {'GVE','5','02','','','','','GVE->GVE_NMVISI'} )
//
// Consulta GVF
//
aAdd( aSXB, {'GVF','1','01','DB','Ponto de Controle','Punto de Control','Control Point','GVF'} )
aAdd( aSXB, {'GVF','2','01','01','Código Ponto Control','Codigo Punto Control','Control Point Cd',''} )
aAdd( aSXB, {'GVF','4','01','01','Pto Controle','Pto Control','Control Pt','GVF_CDPTCT'} )
aAdd( aSXB, {'GVF','4','01','02','Descrição','Descripcion','Description','GVF_DSPTCT'} )
aAdd( aSXB, {'GVF','5','01','','','','','GVF_CDPTCT'} )
//
// Consulta GVG
//
aAdd( aSXB, {'GVG','1','01','DB','Perguntas','Preguntas','Questions','GVG'} )
aAdd( aSXB, {'GVG','2','01','01','Código Pergunta','Codigo Pregunta','Questions Code',''} )
aAdd( aSXB, {'GVG','4','01','01','Cód Pergunta','Cod Pregunta','Question Code','GVG_CDPERG'} )
aAdd( aSXB, {'GVG','4','01','02','Desc Pergunta','Desc Pregunta','Question Desc','GVG_DSPERG'} )
aAdd( aSXB, {'GVG','5','01','','','','','GVG_CDPERG'} )
//
// Consulta GVI
//
aAdd( aSXB, {'GVI','1','01','DB','Configuração Operaçã','Configuracion Operac','Oper. Configuration','GVI'} )
aAdd( aSXB, {'GVI','2','01','01','Operação + Seq PC','Operacion + Sec PC','Operation + PC Seq',''} )
aAdd( aSXB, {'GVI','4','01','01','Operação','Operacion','Operation','GVI_CDOPER'} )
aAdd( aSXB, {'GVI','4','01','02','Seq','Sec','Seq','GVI_SEQ'} )
aAdd( aSXB, {'GVI','5','01','','','','','GVI->GVI_CDOPER'} )
//
// Consulta GVTFRT
//
aAdd( aSXB, {'GVTFRT','1','01','DB','Especie Docto Frete','Especie Docto Flete','Species Freight Doc','GVT'} )
aAdd( aSXB, {'GVTFRT','2','01','01','Especie','Especie','Species','PK'} )
aAdd( aSXB, {'GVTFRT','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GVTFRT','4','01','01','Especie','Especie','Especies','GVT_CDESP'} )
aAdd( aSXB, {'GVTFRT','4','01','02','Descricao','Descripcion','Description','GVT_DSESP'} )
aAdd( aSXB, {'GVTFRT','4','01','03','Tipo Imposto','Tipo Impuesto','Tp Tax','GVT_TPIMP'} )
aAdd( aSXB, {'GVTFRT','4','01','04','Situacao','Situacion','Status','GVT_SIT'} )
aAdd( aSXB, {'GVTFRT','5','01','','','','','GVT->GVT_CDESP'} )
aAdd( aSXB, {'GVTFRT','6','01','','','','',"GVT->GVT_SIT == '1'"} )
//
// Consulta GW1
//
aAdd( aSXB, {'GW1','1','01','DB','Documento Carga','Documento Carga','Cargo Document','GW1'} )
aAdd( aSXB, {'GW1','2','01','01','Tipo docto+emissor+s','Tipo docto+emisor+s','Tp doc + issuer+ ser','PK'} )
aAdd( aSXB, {'GW1','3','01','01','Cadastra Novo','Archivo Nuevo','Register New','01'} )
aAdd( aSXB, {'GW1','4','01','01','Emissor','Emisor','Issuer','GW1_EMISDC'} )
aAdd( aSXB, {'GW1','4','01','02','Tipo Docto','Tipo Docto','Tp Doct','GW1_CDTPDC'} )
aAdd( aSXB, {'GW1','4','01','03','Numero','Numero','Number','GW1_NRDC'} )
aAdd( aSXB, {'GW1','4','01','04','Serie','Serie','Series','GW1_SERDC'} )
aAdd( aSXB, {'GW1','4','01','05','Data Emissao','Fecha Emision','Issue Date','GW1_DTEMIS'} )
aAdd( aSXB, {'GW1','4','01','06','Situacao','Situacion','Status','GW1_SIT'} )
aAdd( aSXB, {'GW1','5','01','','','','','GW1->GW1_NRDC'} )
//
// Consulta GW1F3
//
aAdd( aSXB, {'GW1F3','1','01','RE','Documento de Carga','Documento de Carga','Cargo Document','GW1'} )
aAdd( aSXB, {'GW1F3','2','01','01','','','','GFEGW1F3()'} )
aAdd( aSXB, {'GW1F3','5','01','','','','','GW1->GW1_NRDC'} )
aAdd( aSXB, {'GW1F3','5','02','','','','','GW1->GW1_CDTPDC'} )
aAdd( aSXB, {'GW1F3','5','03','','','','','GW1->GW1_EMISDC'} )
aAdd( aSXB, {'GW1F3','5','04','','','','','GW1->GW1_SERDC'} )
//
// Consulta GW1FIL
//
aAdd( aSXB, {'GW1FIL','1','01','DB','DOC CARGA FILIAL','DOC CARGA SUCURSAL','BRANCH CARGO DOC','GW1'} )
aAdd( aSXB, {'GW1FIL','2','01','01','Tipo docto+emissor+s','Tipo docto+emisor+s','Tp doct + issuer +se','PK'} )
aAdd( aSXB, {'GW1FIL','4','01','01','Numero','Numero','Number','GW1_NRDC'} )
aAdd( aSXB, {'GW1FIL','4','01','02','Filial','Sucursal','Branch','GW1_FILIAL'} )
aAdd( aSXB, {'GW1FIL','4','01','03','Emissor','Emisor','Issuer','GW1_EMISDC'} )
aAdd( aSXB, {'GW1FIL','4','01','04','Serie','Serie','Series','GW1_SERDC'} )
aAdd( aSXB, {'GW1FIL','4','01','05','Tipo Docto','Tipo Docto','Tp Document','GW1_CDTPDC'} )
aAdd( aSXB, {'GW1FIL','5','01','','','','','GW1->GW1_NRDC'} )
aAdd( aSXB, {'GW1FIL','5','02','','','','','GW1->GW1_FILIAL'} )
aAdd( aSXB, {'GW1FIL','5','03','','','','','GW1->GW1_EMISDC'} )
aAdd( aSXB, {'GW1FIL','5','04','','','','','GW1->GW1_SERDC'} )
aAdd( aSXB, {'GW1FIL','5','05','','','','','GW1->GW1_CDTPDC'} )
//
// Consulta GW1RID
//
aAdd( aSXB, {'GW1RID','1','01','DB','','','','GW1'} )
aAdd( aSXB, {'GW1RID','2','01','01','Tipo docto + Emissor','Tipo docto + Emisor','Doc. Type + Issuer',''} )
aAdd( aSXB, {'GW1RID','4','01','01','Numero','Numero','Number','GW1_NRDC'} )
aAdd( aSXB, {'GW1RID','4','01','02','Emissor','Emisor','Issuer','GW1_EMISDC'} )
aAdd( aSXB, {'GW1RID','4','01','03','Tipo Docto','Tipo Docto','Doc. Type','GW1_CDTPDC'} )
aAdd( aSXB, {'GW1RID','4','01','04','Serie','Serie','Series','GW1_SERDC'} )
aAdd( aSXB, {'GW1RID','4','01','05','Data Emissao','Fecha Emision','Issue Date','GW1_DTEMIS'} )
aAdd( aSXB, {'GW1RID','5','01','','','','','GW1_NRDC'} )
aAdd( aSXB, {'GW1RID','5','02','','','','','GW1_CDTPDC'} )
aAdd( aSXB, {'GW1RID','5','03','','','','','GW1_EMISDC'} )
aAdd( aSXB, {'GW1RID','5','04','','','','','GW1_SERDC'} )
aAdd( aSXB, {'GW1RID','6','01','','','','','!Empty(GW1->GW1_NRROM) .And. Posicione("GWN",1,xFilial("GWN")+GW1->GW1_NRROM,"GWN_SIT") $ "12"'} )
//
// Consulta GWJ
//
aAdd( aSXB, {'GWJ','1','01','DB','Pré-faturas de frete','Fact Previa de Flete','Freight Pre-Inv','GWJ'} )
aAdd( aSXB, {'GWJ','2','01','01','Nr Pré-fatura','Nr Fact.Previa','Pre-Invoice Nmb',''} )
aAdd( aSXB, {'GWJ','2','02','02','Transp+Situação','Transp+Situacion','Trans+Status',''} )
aAdd( aSXB, {'GWJ','2','03','03','Data Geração+Nr Pré-','Fecha Generacion+Nr','Gen. Dt +Pre Nmb',''} )
aAdd( aSXB, {'GWJ','4','01','01','Filial','Sucursal','Branch','GWJ_FILIAL'} )
aAdd( aSXB, {'GWJ','4','01','02','Pré-fatura','Fact.Previa','Pre-Invoice','GWJ_NRPF'} )
aAdd( aSXB, {'GWJ','4','01','03','Data Geração','Fecha Generacion','Generation Date','GWJ_DTIMPL'} )
aAdd( aSXB, {'GWJ','4','01','04','Transportador','Transportista','Carrier','GWJ_CDTRP'} )
aAdd( aSXB, {'GWJ','4','01','05','Data Envio','Fecha Envio','Submission date','GWJ_DTENV'} )
aAdd( aSXB, {'GWJ','4','01','06','Situação','Situación','Status','GWJ_SIT'} )
aAdd( aSXB, {'GWJ','4','02','07','Filial','Sucursal','Branch','GWJ_FILIAL'} )
aAdd( aSXB, {'GWJ','4','02','08','Transportador','Transportista','Carrier','GWJ_CDTRP'} )
aAdd( aSXB, {'GWJ','4','02','09','Situação','Situación','Status','GWJ_SIT'} )
aAdd( aSXB, {'GWJ','4','02','10','Pré-fatura','Fact.Previa','Pre-Invoice','GWJ_NRPF'} )
aAdd( aSXB, {'GWJ','4','02','11','Data Geração','Fecha Generacion','Generation Date','GWJ_DTIMPL'} )
aAdd( aSXB, {'GWJ','4','02','12','Data Envio','Fecha Envio','Submission Date','GWJ_DTENV'} )
aAdd( aSXB, {'GWJ','4','03','13','Filial','Sucursal','Branch','GWJ_FILIAL'} )
aAdd( aSXB, {'GWJ','4','03','14','Data Geração','Fecha Generacion','Generation Date','GWJ_DTIMPL'} )
aAdd( aSXB, {'GWJ','4','03','15','Pré-fatura','Fact.Previa','Pre-Invoice','GWJ_NRPF'} )
aAdd( aSXB, {'GWJ','4','03','16','Transp','Transp','Trans','GWJ_CDTRP'} )
aAdd( aSXB, {'GWJ','4','03','17','Data Envio','Fecha Envio','Submission Date','GWJ_DTENV'} )
aAdd( aSXB, {'GWJ','4','03','18','Situação','Situación','Status','GWJ_SIT'} )
aAdd( aSXB, {'GWJ','5','01','','','','','GWJ->GWJ_NRPF'} )
aAdd( aSXB, {'GWJ','8','01','','','','','GFEC055'} )
//
// Consulta GWV
//
aAdd( aSXB, {'GWV','1','01','DB','Agendamento','Agendamiento','Scheduling','GWV'} )
aAdd( aSXB, {'GWV','2','01','01','Agendamento','Agendamiento','Scheduling',''} )
aAdd( aSXB, {'GWV','4','01','01','Nr Agendamento','Nr.Agendamiento','Scheduling Nr.','GWV_NRAGEN'} )
aAdd( aSXB, {'GWV','4','01','02','Nr Movimentação','Nr.Movimiento','Movement Nr.','GWV_NRMOV'} )
aAdd( aSXB, {'GWV','4','01','03','Cod Operação','Cod. Operacion','Operation Code','GWV_CDOPER'} )
aAdd( aSXB, {'GWV','4','01','04','Cod Emitente','Cod.Emitente','Issuer Code','GWV_CDEMIT'} )
aAdd( aSXB, {'GWV','4','01','05','Nome Emitente','Nombre Emitente','Issuer Name','GWV_NMEMIT'} )
aAdd( aSXB, {'GWV','4','01','06','Tipo Emitente','Tipo Emitente','Issuer Type','GWV_TPEMIT'} )
aAdd( aSXB, {'GWV','5','01','','','','','GWV->GWV_NRAGEN'} )
//
// Consulta GWVABR
//
aAdd( aSXB, {'GWVABR','1','01','DB','NR AGENDAMENTO','NR AGENDAMIENTO','SCHEDULING NO','GWV'} )
aAdd( aSXB, {'GWVABR','2','01','01','AGENDAMENTO','AGENDAMIENTO','SCHEDULING',''} )
aAdd( aSXB, {'GWVABR','4','01','01','AGENGAMENTO','AGENDAMIENTO','SCHEDULING','GWV_NRAGEN'} )
aAdd( aSXB, {'GWVABR','4','01','02','COD OPERAÇÃO','COD OPERACION','OPERATION CODE','GWV_CDOPER'} )
aAdd( aSXB, {'GWVABR','4','01','03','EMISSOR','EMISOR','ISSUER','GWV_CDEMIT'} )
aAdd( aSXB, {'GWVABR','4','01','04','DT AGEND','FC AGENDA','SCHED DT','GWV_DTAGEN'} )
aAdd( aSXB, {'GWVABR','4','01','05','HR AGEBD','HR AGEND','SCHED TIME','GWV_HRAGEN'} )
aAdd( aSXB, {'GWVABR','5','01','','','','','GWV->GWV_NRAGEN'} )
aAdd( aSXB, {'GWVABR','6','01','','','','','(GWV->GWV_SIT == "1" .And. Empty(GWV->GWV_NRMOV)) .Or. GWV->GWV_NRMOV == GX3->GX3_NRMOV'} )
//
// Consulta GX3
//
aAdd( aSXB, {'GX3','1','01','DB','Registro Moviment','Registro Movimient','Movement Record','GX3'} )
aAdd( aSXB, {'GX3','2','01','01','Nr Mov','Nr Mov','Movement No.',''} )
aAdd( aSXB, {'GX3','4','01','01','Nr Mov','Nr Mov','Movement No.','GX3_NRMOV'} )
aAdd( aSXB, {'GX3','4','01','02','Cod Operação','Cod Operacion','Operation Code','GX3_CDOPER'} )
aAdd( aSXB, {'GX3','4','01','03','Sequencia','Secuencia','Sequence','GX3_SEQ'} )
aAdd( aSXB, {'GX3','4','01','04','Cod Emitente','Cod Emitente','Issuer Code','GX3_CDEMIT'} )
aAdd( aSXB, {'GX3','5','01','','','','','GX3->GX3_NRMOV'} )
aAdd( aSXB, {'GX3','6','01','','','','','!(GX3->GX3_SIT $ "5,6")'} )
//
// Consulta GXE086
//
aAdd( aSXB, {'GXE086','1','01','DB','Lot Contab Reen/Elim','Lote Contab.Reen/Bor','Lot Account. Reim/El','GXE'} )
aAdd( aSXB, {'GXE086','2','01','01','Cod Lot','Cod. Lote','Lot Code',''} )
aAdd( aSXB, {'GXE086','4','01','01','Cod Lote','Cod. Lote','Lot Code','GXE_CODLOT'} )
aAdd( aSXB, {'GXE086','4','01','02','Data Criação','Fecha Creacion','Creation Date','GXE_DTCRIA'} )
aAdd( aSXB, {'GXE086','4','01','03','Filial de','De Sucursal','Branch from','GXE_FILDE'} )
aAdd( aSXB, {'GXE086','4','01','04','Filial até','A Sucursal','Branch to','GXE_FILATE'} )
aAdd( aSXB, {'GXE086','4','01','05','Data Movto de','De Fecha Movto','Movement Date from','GXE_DTDE'} )
aAdd( aSXB, {'GXE086','4','01','06','Data Movto até','A Fecha Movto','Movement Date to','GXE_DTATE'} )
aAdd( aSXB, {'GXE086','4','01','07','Situação','Situacion','Status','GXE_SIT'} )
aAdd( aSXB, {'GXE086','5','01','','','','','GXE_CODLOT'} )
aAdd( aSXB, {'GXE086','6','01','','','','','GXE->GXE_SIT != "4"'} )
//
// Consulta SAH
//
aAdd( aSXB, {'SAH','1','01','DB','Unidades de Medida','Unidades de Medida','Units of Measurement','SAH'} )
aAdd( aSXB, {'SAH','2','01','01','Código','Codigo','Code','SAH->AH_UNIMED'} )
aAdd( aSXB, {'SAH','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'SAH','4','01','01','Código','Codigo','Code','SAH->AH_UNIMED'} )
aAdd( aSXB, {'SAH','4','01','02','Descr. Resumida','Descripcion Resumida','Summ. Description','SAH->AH_UMRES'} )
aAdd( aSXB, {'SAH','4','01','03','Descrição','Descripcion','Description','SAH->AH_DESCPO'} )
aAdd( aSXB, {'SAH','5','01','01','','','','SAH->AH_UNIMED'} )
//
// Consulta SYA
//
aAdd( aSXB, {'SYA','1','01','DB','Paises','Paises','Countries','SYA'} )
aAdd( aSXB, {'SYA','2','01','02','Descricao','Descripcion','Description',''} )
aAdd( aSXB, {'SYA','2','02','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'SYA','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'SYA','4','01','01','Descricao','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYA','4','01','02','Codigo','Codigo','Code','YA_CODGI'} )
aAdd( aSXB, {'SYA','4','02','01','Codigo','Codigo','Code','YA_CODGI'} )
aAdd( aSXB, {'SYA','4','02','02','Descricao','Descripcion','Description','YA_DESCR'} )
aAdd( aSXB, {'SYA','5','01','','','','','SYA->YA_CODGI'} )
//
// Consulta USR
//
aAdd( aSXB, {'USR','1','01','US','Usuários','Usuarios','Users',''} )
aAdd( aSXB, {'USR','5','01','','','','','ID'} )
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

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrao " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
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
							cTexto += "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padroes (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
			 "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
			 "X1_DEFSPA1", "X1_DEFENG1", "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", "X1_VAR03"  , ;
			 "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_VAR04"  , "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", ;
			 "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", "X1_DEFENG5", "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , ;
			 "X1_HELP"   , "X1_PICTURE", "X1_IDFIL" }

//
// Perguntas GFEA015
//
aAdd( aSX1, {'GFEA015','01','Ano ?','¿Ano ?','Year ?','MV_CH0','C',4,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','02','Segunda-feira ?','¿Lunes ?','Monday ?','MV_CH0','C',1,0,1,'C','','MV_PAR02','Util','Habil','Working Day','','Nao-util','No habil','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','03','Terca-feira ?','¿Martes ?','Tuesday ?','MV_CH0','C',1,0,1,'C','','MV_PAR03','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','04','Quarta-feira ?','¿Miercoles ?','Wednesday ?','MV_CH0','C',1,0,1,'C','','MV_PAR04','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','05','Quinta-feira ?','¿Jueves ?','Thursday ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','06','Sexta-feira ?','¿Viernes ?','Friday ?','MV_CH0','C',1,0,1,'C','','MV_PAR06','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','07','Sabado ?','¿Sabado ?','Saturday ?','MV_CH0','C',1,0,2,'C','','MV_PAR07','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA015','08','Domingo ?','¿Domingo ?','Sunday ?','MV_CH0','C',1,0,2,'C','','MV_PAR08','Util','Habil','Working Day','','Nao-util','No habill','Calendar Day','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA040
//
aAdd( aSX1, {'GFEA040','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','03','Data Implantacao de ?','¿De Fecha Implantacion ?','From Deployment Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','04','Data Implantacao ate ?','¿A Fecha Implantacion ?','To Deployment Day ?','MV_CH0','D',8,0,0,'S','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA040','05','Situacao ?','¿Situacion ?','Status ?','MV_CH0','C',1,0,0,'C','','MV_PAR05','Todas','Todas','All','','Digitado','Digitado','Entered','','Liberado','Liberado','Released','','Bloqueado','Bloqueado','Blocked','','Cancelado','Anulado','Cancelled','','S','','','',''} )

//
// Perguntas GFEA050
//
aAdd( aSX1, {'GFEA050','01','Série de ?','¿De Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA050','02','Série até ?','¿A Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA050','03','Número Docto de ?','¿De Numero Docto ?','Doc Number from ?','MV_CH0','C',16,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA050','04','Número Docto ate ?','¿A Numero Docto ?','Doc Number to ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA050','05','Nr Região de ?','¿De Nr Region ?','Region No. from ?','MV_CH0','C',6,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GU9','S','','','',''} )
aAdd( aSX1, {'GFEA050','06','Nr Região até ?','¿A Nr Region ?','Region No. to ?','MV_CH0','C',6,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU9','S','','','',''} )
aAdd( aSX1, {'GFEA050','07','Cidade Destino de ?','¿De Ciudad Destino ?','From Destination City ?','MV_CH0','C',7,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFEA050','08','Cidade Destino até ?','¿A Ciudad Destino ?','Target City to ?','MV_CH0','C',7,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFEA050','09','Destinatário de ?','¿De Destinatario ?','Recipient from ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA050','10','Destinatário até ?','¿A Destinatario ?','Recipient to ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA050','11','Tipo Docto de ?','¿De Tipo Docto ?','From Type of Document ?','MV_CH1','C',5,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA050','12','Tipo Docto ate ?','¿A Tipo Docto ?','To Type of Document ?','MV_CH1','C',5,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA050','13','Data Prev Saída de ?','¿De Fech Prev Salida ?','Est. Outflow Dt. from ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA050','14','Data Prev Saída até ?','¿A Fech Prev Salida ?','Est. Outflow Dt. to ?','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA050','15','Data Emissão de ?','¿De Fecha Emision ?','Issue Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA050','16','Data Emissão até ?','¿A Fecha Emision ?','Issue Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA055
//
aAdd( aSX1, {'GFEA055','01','Tipo de Geracao ?','¿Tipo de Generacion ?','Type of Generation ?','MV_CH0','C',1,0,1,'C','','MV_PAR01','Simulacao','Simulacion','Simulation','','Geracao','Generacion','Generation','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','02','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','03','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','04','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA055','05','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA055','06','Tipo Operacao de ?','¿De Tipo Operacion ?','From Type of Operation ?','MV_CH0','C',10,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA055','07','Tipo Operacao ate ?','¿A Tipo Operacion ?','To Type of Operation ?','MV_CH0','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA055','08','Classific Frete de ?','¿De Clasific Flete ?','From Fleet Classif. ?','MV_CH0','C',4,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA055','09','Classific Frete ate ?','¿A Clasific Flete ?','To Fleet Classifc. ?','MV_CH0','C',4,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA055','10','Data Calculo de ?','¿De Fecha Calculo ?','From Calculation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','11','Data Calculo ate ?','¿A Fecha Calculo ?','To Calculation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','12','Data Limite Ent/Sai ?','¿Fecha Limite Ent/Sal ?','Inf/Out Limit Date ?','MV_CH1','D',9,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','13','Tipo Normal ?','¿Tipo Normal ?','Type Regular ?','MV_CH1','C',1,0,1,'C','','MV_PAR13','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','14','Tipo Compl Valor ?','¿Tipo Compl Valor ?','Tp Value Compl ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','15','Tipo Compl Imposto ?','¿Tipo Compl Impuesto ?','Type Tax Compl ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','16','Tipo Reentrega ?','¿Tipo Reentrega ?','Redeliver Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','17','Tipo Devolucao ?','¿Tipo Devolucion ?','Type of Return ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','18','Tipo Redespacho ?','¿Tipo Redespacho ?','Redispatch Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA055','19','Tipo Servico ?','¿Tipo Servicio ?','Type of Service ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA056
//
aAdd( aSX1, {'GFEA056','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','03','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA056','04','Transportador ate ?','¿De Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA056','05','Data de Geracao de ?','¿De Fecha de Generacion ?','From Generation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','06','Data de Geracao ate ?','¿A Fecha de Generacion ?','To Generation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','07','Nr Pre-fatura de ?','¿De Nº Factura Previa ?','Pre-Inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA056','08','Nr Pre-fatura ate ?','¿A Nº Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA056','09','Tipo Docto Carga de ?','¿De Tipo Docto Carga ?','Type Cargo Doc from ?','MV_CH0','C',5,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA056','10','Tipo Docto Carga ate ?','¿A Tipo Docto Carga ?','Type Cargo Doc to ?','MV_CH1','C',5,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA056','11','Tipo Normal ?','¿Tipo Normal ?','Regular Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','12','Tipo Compl Valor ?','¿Tipo Compl Valor ?','Type Compl Value ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','13','Tipo Compl Imposto ?','¿Tipo Compl Impuesto ?','Tp Compl. Tax ?','MV_CH1','C',1,0,1,'C','','MV_PAR13','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','14','Tipo Reentrega ?','¿Tipo Reentrega ?','Redeliver Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','15','Tipo Devolucao ?','¿Tipo Devolucion ?','Return Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','16','Tipo Redespacho ?','¿Tipo Redespacho ?','Redispatch Type ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','17','Tipo Servico ?','¿Tipo Servicio ?','Type of Service ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','18','Pendentes ?','¿Pendientes ?','Pending ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','19','Enviadas ?','¿Enviadas ?','Issued ?','MV_CH1','C',1,0,2,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','20','Confirmadas ?','¿Confirmadas ?','Confirmed ?','MV_CH2','C',1,0,2,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','21','Vinculadas a Fatura ?','¿Vinculadas a Factura ?','Related to Invoice ?','MV_CH2','C',1,0,2,'C','','MV_PAR21','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','22','Canceladas ?','¿Anuladas ?','Canceled ?','MV_CH2','C',1,0,2,'C','','MV_PAR22','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA056','23','Enviar por e-mail ?','¿Enviar por e-mail ?','Issue by e-mail ?','MV_CH2','C',1,0,2,'C','','MV_PAR23','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA057
//
aAdd( aSX1, {'GFEA057','01','Filial de ?','¿De Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','02','Filial ate ?','¿A Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','03','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA057','04','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA057','05','Nr Pre-fatura de ?','¿De Nº Factura Previa ?','Pre-inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA057','06','Nr Pre-fatura ate ?','¿A Nº Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GWJ','S','','','',''} )
aAdd( aSX1, {'GFEA057','07','Considerar Pendentes ?','¿Considerar Pendientes ?','Consider Pendings ?','MV_CH0','C',1,0,2,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','08','Considerar Enviadas ?','¿Considerar Enviadas ?','Consider Sent ?','MV_CH0','C',1,0,1,'C','','MV_PAR08','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA057','09','Consid Confirmadas ?','¿Consid Confirmadas ?','Confirmed Consd. ?','MV_CH0','C',1,0,2,'C','','MV_PAR09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA062
//
aAdd( aSX1, {'GFEA062','01','Emitente de ?','¿De Emisor ?','Issuer from ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA062','02','Emitente ate ?','¿A Emisor ?','Issuer to ?','MV_CH0','C',14,0,0,'G','NaoVazio()','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA062','03','Tabela de ?','¿De Tabla ?','Table from ?','MV_CH0','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GVA2','S','','','',''} )
aAdd( aSX1, {'GFEA062','04','Tabela ate ?','¿A Tabla ?','Table to ?','MV_CH0','C',6,0,0,'G','NaoVazio()','MV_PAR04','','','','','','','','','','','','','','','','','','','','GVA2','S','','','',''} )
aAdd( aSX1, {'GFEA062','05','Data Negociação de ?','¿Fecha Negociacion de ?','Negotiation Date from ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA062','06','Data Negociação ate ?','¿Fecha Negociacion a ?','Negotiation Date to ?','MV_CH0','D',8,0,0,'G','(MV_PAR06>=MV_PAR05)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA062','07','Tipo Operacao de ?','¿De Tipo Operacion ?','Type operation from ?','MV_CH0','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA062','08','Tipo Operacao ate ?','¿A Tipo Operacion ?','Type operation to ?','MV_CH0','C',10,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA062','09','Class Frete de ?','¿De Clas Flete ?','Class Freight from ?','MV_CH0','C',4,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA062','10','Class Frete ate ?','¿A Clas Flete ?','Class Freight To ?','MV_CH1','C',4,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )

//
// Perguntas GFEA064
//
aAdd( aSX1, {'GFEA064','01','Emitente De ?','¿De Emisor ?','Issuer From ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3GVA','S','','','',''} )
aAdd( aSX1, {'GFEA064','02','Emitente Ate ?','¿A Emisor ?','Issuer To ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3GVA','S','','','',''} )
aAdd( aSX1, {'GFEA064','03','Tabela De ?','¿De Tabla ?','Table From ?','MV_CH0','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','04','Tabela Ate ?','¿A Tabla ?','Table To ?','MV_CH0','C',6,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','05','Negociacao De ?','¿De Negociacion ?','Negotiation From ?','MV_CH0','C',6,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','06','Negociacao Ate ?','¿De Negociacion ?','Negotiation To ?','MV_CH0','C',6,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','07','Vigencia De ?','¿De Vigencia ?','Effectiveness from ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','08','Vigencia Ate ?','¿A Vigencia ?','Effectiveness to ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA064','09','Class Frete De ?','¿De Clas Flete ?','Freight Class From ?','MV_CH0','C',4,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA064','10','Class Frete Ate ?','¿A Clas Flete ?','Freight Class To ?','MV_CH1','C',4,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )

//
// Perguntas GFEA065
//
aAdd( aSX1, {'GFEA065','01','Especie De ?','¿De Especie ?','Species From ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','02','Especie Ate ?','¿A Especie ?','Species To ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','03','Serie De ?','¿De Serie ?','Series From ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','04','Serie Ate ?','¿A Serie ?','Series To ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','05','Nr Docto Frete De ?','¿De Nº Docto Flete ?','Freight Doc nmb from ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','06','Nr Docto Frete Ate ?','¿A Nº Docto Flete ?','Freight Doc nmb to ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','07','Emissor De ?','¿De Emisor ?','Issuer From ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA065','08','Emissor Ate ?','¿A Emisor ?','Issuer To ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFEA065','09','Data Emissao De ?','¿De Fecha Emision ?','Issue Date From ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','10','Data Emissao Ate ?','¿A Fecha Emision ?','Issue Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','11','Data Entrada De ?','¿De Fecha Entrada ?','Inflow Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','12','Data Entrada Ate ?','¿A Fecha Entrada ?','Inflow Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','13','Situacao ?','¿Situacion ?','Status ?','MV_CH1','C',1,0,1,'C','','MV_PAR13','BLOQUEADO','BLOQUEADO','BLOCKED','','APROV SISTEMA','APROB SISTEMA','SYSTEM APPROV.','','APROV USUARIO','APROB USUARIO','USER APPROV.','','TODOS','TODOS','ALL','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','14','Normal ?','¿Normal ?','Regular ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','15','Complementar Valor ?','¿Complementar Valor ?','Complement value ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','16','Complementar Imposto ?','¿Complement. Impuesto ?','Complem. tax ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','17','Reentrega ?','¿Reentrega ?','Redeliver ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','18','Devolucao ?','¿Devolucion ?','Return ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','19','Redespacho ?','¿Redespacho ?','Redispatch ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA065','20','Servico ?','¿Servicio ?','Service ?','MV_CH2','C',1,0,1,'C','','MV_PAR20','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA067
//
aAdd( aSX1, {'GFEA067','01','Filial de ?','¿De Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','02','Filial ate ?','¿A Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','03','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','04','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','05','Especie Docto de ?','¿De Especie Docto ?','Species Doc from ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','06','Especie Docto ate ?','¿A Especie Docto ?','Doc Species to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','07','Serie de ?','¿De Serie ?','Series from ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','08','Serie ate ?','¿A Serie ?','Series To ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','09','Nr Docto de ?','¿De Nº Docto ?','Doc Number From ?','MV_CH0','C',16,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','10','Nr Docto ate ?','¿A Nº Docto ?','Doc Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','11','Data Entrada de ?','¿De Fecha Entrada ?','Inflow Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','12','Data Entrada ate ?','¿A Fecha Entrada ?','Inflow Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','13','Nr Fatura de ?','¿De Nº Factura ?','Invoice Number From ?','MV_CH1','C',16,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','14','Nr Fatura ate ?','¿A Nº Factura ?','Invoice Number To ?','MV_CH1','C',16,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','15','Data Emissao de ?','¿De Fecha Emision ?','Issue Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','16','Data Emissao ate ?','¿A Fecha Emision ?','Issue Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','17','Data Transacao ?','¿Fecha Transaccion ?','Transaction Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','18','Tipo de Integracao ?','¿Tipo de Integracion ?','Type of Integration ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Fiscal','Fiscal','Tax','','Aprop Despesa','Atrib. Gasto','Exp. Appropria.','','Ambos','Ambos','Both','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA067','19','Acao ?','¿Accion ?','Action ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Envio','Envio','Submission','','Reenvio','Reenvio','Resubmission','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA070
//
aAdd( aSX1, {'GFEA070','01','Filial de ?','¿De Sucursal ?','Branch from ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','02','Filial ate ?','¿A Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','03','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','04','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','05','Nr Fatura de ?','¿De Nº Factura ?','Invoice number from ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','06','Nr Fatura ate ?','¿A Nº Factura ?','Invoice number to ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','07','Serie de ?','¿De Serie ?','Series from ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','08','Serie ate ?','¿A Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','09','Data Emissao de ?','¿De Fecha Emision ?','Issue date from ?','MV_CH0','C',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','10','Data Emissao ate ?','¿A Fecha Emision ?','Issue date to ?','MV_CH1','C',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','11','Nao-enviados ?','¿No enviados ?','Not-submitted ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070','12','Rejeitados ?','¿Rechazados ?','Rejected ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA070A
//
aAdd( aSX1, {'GFEA070A','01','Da Especie Docto ?','¿De Especie Docto ?','From Doc Specie ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070A','02','Ate Especie Docto ?','¿A Especie Docto ?','To Issuer Doc ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070A','03','Do Emissor Docto ?','¿De Emisor Docto ?','From Issuer Doc ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA070A','04','Ate Emissor Docto ?','¿A Emisor Docto ?','To Issuer Doc ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA070A','05','Da Serie Docto ?','¿De Serie Docto ?','From Doc Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA070A','06','Ate Serie Docto ?','¿A Serie Docto ?','To Doc Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA070A','07','Do Nr Docto ?','¿De Nº Docto ?','From Doc Number ?','MV_CH0','C',16,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070A','08','Ate Nr Docto ?','¿A Nº Docto ?','To Doc Number ?','MV_CH0','C',16,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070A','09','Da Data Emissao Doc ?','¿De Fecha Emision Doc ?','From Doc Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070A','10','Ate Data Emissao Doc ?','¿A Fecha Emision Doc ?','To Doc Issue Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA070B
//
aAdd( aSX1, {'GFEA070B','01','Da Pre-fatura ?','¿Da Factura Previa ?','From Pre-Invoice ?','MV_CH0','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070B','02','Ate Pre-fatura ?','¿A Factura Previa ?','To Pre-Invoice ?','MV_CH0','C',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070B','03','Da Data Criacao ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA070B','04','Ate Data Criacao ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA081
//
aAdd( aSX1, {'GFEA081','01','De Transportador ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G',"If(Empty(MV_PAR01),.T.,ExistCpo('GU3',MV_PAR01))",'MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA081','02','Ate Transportador ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G',"If(atecodigo('GU3',MV_PAR01,MV_PAR02),.T.,.F.)",'MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA081','03','De Romaneio ?','¿De List. de Embarque ?','Tally from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA081','04','Ate Romaneio ?','¿A List. de Embarque ?','Tally to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA081','05','De Classificacao ?','¿De Clasificacion ?','From Classification ?','MV_CH0','C',4,0,0,'G',"If(Empty(MV_PAR05),.T.,ExistCpo('GUB',MV_PAR05))",'MV_PAR05','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA081','06','Ate Classificacao ?','¿A Clasificacion ?','To Classification ?','MV_CH0','C',4,0,0,'G',"If(atecodigo('GUB',MV_PAR05,MV_PAR06),.T.,.F.)",'MV_PAR06','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA081','07','De Tipo Operacao ?','¿De Tipo Operacion ?','From Type Operation ?','MV_CH0','C',10,0,0,'G',"If(Empty(MV_PAR07),.T.,ExistCpo('GV4',MV_PAR07))",'MV_PAR07','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA081','08','Ate Tipo Operacao ?','¿A Tipo Operacion ?','To Type Operation ?','MV_CH0','C',10,0,0,'G',"If(atecodigo('GV4',MV_PAR07,MV_PAR08),.T.,.F.)",'MV_PAR08','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA081','09','De Data Criacao ?','¿De Fecha Creacion ?','Creation Date From ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA081','10','Ate Data Criacao ?','¿A Fecha Creacion ?','Creatin Date To ?','MV_CH1','D',8,0,0,'G','(MV_PAR10 >= MV_PAR09)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA081','11','Considerar calculados ?','¿Considerar calculados ?','Consider calculated ?','','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','Não','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA082
//
aAdd( aSX1, {'GFEA082','01','Transportador ?','¿Transportador ?','Carrier ?','MV_CH0','C',14,0,0,'G',"ExistCpo('GU3',MV_PAR01)",'MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA082','02','Classificacao Frete ?','¿Clasificacion Flete ?','Freight Classification ?','MV_CH0','C',4,0,0,'G',"Vazio().OR.ExistCpo('GUB',MV_PAR02)",'MV_PAR02','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFEA082','03','Tipo Operacao ?','¿Tipo Operacion ?','Operation Type ?','MV_CH0','C',10,0,0,'G',"Vazio().OR.ExistCpo('GV4',MV_PAR03)",'MV_PAR03','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFEA082','04','Tipo Documento Carga ?','¿Tipo Documento Carga ?','Cargo Type Document ?','MV_CH0','C',5,0,0,'G',"Vazio().OR.ExistCpo('GV5',MV_PAR04)",'MV_PAR04','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA082','05','De Data Criacao ?','¿De Fecha Creacion ?','Creation Date From ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA082','06','Ate Data Criacao ?','¿A Fecha Creacion ?','Creation Date To ?','MV_CH0','D',8,0,0,'G','(MV_PAR06 >= MV_PAR05).AND.(YEAR(MV_PAR05)==YEAR(MV_PAR06))','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA083
//
aAdd( aSX1, {'GFEA083','01','Documento ?','¿Documento ?','Document ?','','C',1,0,1,'C','','','Documento Carga','Documento Carga','Load Doc','','Romaneio','Lista de Embarq','packing list','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA083','02','Tipo Documento Carga ?','¿Tipo Documento Carga ?','Tp Cargo Document ?','','C',5,0,0,'G','','','','','','','','','','','','','','','','','','','','','','GV5','','','','',''} )
aAdd( aSX1, {'GFEA083','03','Emissor Documento Carga ?','¿Emisor Documento Carga ?','Issuer Cargo Document ?','','C',14,0,0,'G','','','','','','','','','','','','','','','','','','','','','','GU3','','','','',''} )
aAdd( aSX1, {'GFEA083','04','Série Documento Carga ?','¿Serie Documento Carga ?','Cargo Series Document ?','','C',5,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA083','05','Nr Documento Carga/Romaneio ?','¿Nº Documento Carga/List.Emb.','Cargo/Packing slip doc numbe ?','','C',16,0,0,'G','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )

//
// Perguntas GFEA085
//
aAdd( aSX1, {'GFEA085','01','Romaneio De ?','¿De Lista. de Embarque ?','Tally From ?','MV_CH0','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA085','02','Romaneio Ate ?','¿A List. de Embarque ?','Tally To ?','MV_CH0','C',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA085','03','Usuario ?','¿Usuario ?','User ?','MV_CH0','C',50,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA085','04','Dt Solicitacao De ?','¿De Fecha Solicitud ?','Request Dt from ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA085','05','Dt Solicitacao Ate ?','¿A Fch Solicitud ?','Request Date to ?','MV_CH0','D',8,0,0,'G','(MV_PAR05>=MV_PAR04)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA085','06','Hr Solicitacao De ?','¿De Hr Solicitud ?','Request Hr From ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','@R 99:99',''} )
aAdd( aSX1, {'GFEA085','07','Hr Solicitacao Ate ?','¿A Hr Solicitud ?','Request Hour to ?','MV_CH0','C',5,0,0,'G','(MV_PAR07>=MV_PAR06)','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','@R 99:99',''} )
aAdd( aSX1, {'GFEA085','08','Situacao ?','¿Situacion ?','Status ?','MV_CH0','C',1,0,1,'C','','MV_PAR08','Solicitados','Solicitados','Requested','','Aprovados','Aprobados','Approved','','Reprovados','Reprobados','Disapproved','','Todos','Todos','All','','','','','','S','','','',''} )

//
// Perguntas GFEA093
//
aAdd( aSX1, {'GFEA093','01','Selecao por Doc Carga ?','¿Selecc. por Doc Carga ?','Selection per Cargo Doc ?','MV_CH0','C',1,0,1,'C','','MV_PAR01','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','02','Da Serie DC ?','¿Da Serie DC ?','From DC Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA093','03','Ate Serie DC ?','¿A Serie DC ?','To DC Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA093','04','Do Numero DC ?','¿De Numero DC ?','From DC Number ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','05','Ate Numero DC ?','¿A Numero DC ?','To DC Number ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','06','Do Tipo DC ?','¿De Tipo DC ?','From DC Type ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA093','07','Ate Tipo DC ?','¿A Tipo DC ?','To DC Type ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GV5','S','','','',''} )
aAdd( aSX1, {'GFEA093','08','Da Data Emissao DC ?','¿De Fecha Emision DC ?','From DC Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','09','Ate Data Emissao DC ?','¿A Fecha Emision DC ?','To DC Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','10','DC em romaneio nao calc ?','¿DC en list. embarq. no calc.','DC under not calc tally ?','MV_CH1','C',1,0,1,'C','','MV_PAR10','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','11','DC bloqueado ?','¿DC bloqueado ?','Blocked DC ?','MV_CH1','C',1,0,2,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','12','Selecao por Romaneio ?','¿Selec. por List. de Embarque','Selection per tally ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','13','Do Romaneio ?','¿De Lista de Embarque ?','From Tally ?','MV_CH1','C',10,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','14','Ate Romaneio ?','¿A Lista de Embarque ?','To Tally ?','MV_CH1','C',10,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','15','Da Data Criacao ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','16','Ate Data Criacao ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','17','Da Data Saida ?','¿De Fecha Salida ?','From Exit Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','18','Ate Data Saida ?','¿A Fecha Salida ?','To Exit date ?','MV_CH1','D',8,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','19','Considera data info ?','¿Considera fecha info. ?','Consider info date ?','MV_CH1','C',1,0,2,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','20','Data Contabil ?','¿Fecha Contable ?','Accounting Date ?','MV_CH2','D',8,0,0,'G','','MV_PAR20','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA093','21','Atualiza utl fecham ?','¿Actualiza utl cierre ?','Update last clos ?','MV_CH2','C',1,0,2,'C','','MV_PAR21','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA094
//
aAdd( aSX1, {'GFEA094','01','Da Filial ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','02','Até a Filial ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','03','Da Data Referencia ?','¿De Fecha Referencia ?','From Reference Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','04','Ate Data Referencia ?','¿A Fecha Referencia ?','To Reference Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','05','Todos Transport. ?','¿Todos Transport. ?','All Carriers ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','06','Codigo Transportador ?','¿Codigo Transportador ?','Carrier Code ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA094','07','Considerar Calculos ?','¿Considerar Calculos ?','Consider calculations ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Todos','Todos','All','','C/ DC sem saida','C/ DC sin salid','W DC w/o exit','','Frete realizado','Flete realizado','Freight Perf','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA094','08','Data de Estorno ?','¿Fecha de Reversion ?','Return Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA095
//
aAdd( aSX1, {'GFEA095','01','Docto a contabilizar ?','¿Docto por contabilizar ?','Document to be accounted ?','MV_CH0','C',1,0,1,'C','','MV_PAR01','Docto Frete','Docto Flete','Freight Doc','','Fatura','Factura','Invoice','','Contrato','Contrato','Contract','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','02','Do Transportador ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA095','03','Ate Transportador ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA095','04','Da Serie ?','¿De Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA095','05','Ate Serie ?','¿A Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','01','S','','','',''} )
aAdd( aSX1, {'GFEA095','06','Do Docto/Fatura ?','¿De Docto/Factura ?','From Doc/Inv ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','07','Ate Docto/Fatura ?','¿A Docto/Factura ?','To Doc/Inv ?','MV_CH0','C',16,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','08','Da Data Entrada ?','¿De Fecha Entrada ?','From Delivery Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','09','Ate Data Entrada ?','¿A Fecha Entrada ?','To Delivery Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','10','Da Data Integr Fin ?','¿De Fecha Integr Fin ?','Full Final Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','11','Ate Data Integr Fin ?','¿A Fch Integr Fin ?','Full Final Date To ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','13','Do Contrato ?','¿De Contrato ?','From Contract ?','MV_CH1','C',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','14','Ate Contrato ?','¿A Contrato ?','To contract ?','MV_CH1','C',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','15','Da Data Impressao ?','¿De Fecha Impresion ?','From Print Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA095','16','Ate Data Impressao ?','¿A Fecha Impresion ?','To Printing Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA096
//
aAdd( aSX1, {'GFEA096','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','03','Data de ?','¿De Fecha ?','From Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','04','Data ate ?','¿A Fecha ?','To Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','05','Resumir por conta ?','¿Resumir por cuenta ?','Sum by account ?','MV_CH0','C',1,0,2,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','06','Referencia por ?','¿Referencia por ?','Reperence per ?','MV_CH0','C',1,0,1,'C','','MV_PAR06','Periodo','Periodo','Period','','Dia','Dia','Day','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','07','Considerar Provisoes ?','¿Considerar Provisiones ?','Consider Provisions ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','08','Acao ?','¿Accion ?','Action ?','MV_CH0','C',1,0,1,'C','','MV_PAR08','Enviar Lotes','Enviar Lotes','Send Lots','','Reenviar Lotes','Reenviar Lotes','Resend Lots','','Eliminar Lotes','Eliminar Lotes','Exclude Lots','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA096','09','Cod Lote de ?','¿De Cod.Lote ?','Lot Code From ?','MV_CH0','C',12,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GXE086','S','','','@!',''} )
aAdd( aSX1, {'GFEA096','10','Cod Lote até ?','¿A Cod.Lote ?','Lot Code to ?','MV_CH0','C',12,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GXE086','S','','','@!',''} )

//
// Perguntas GFEA097
//
aAdd( aSX1, {'GFEA097','01','Filial De ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','02','Filial Ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','03','Transportador De ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','04','Transportador Ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','05','Nr Fatura De ?','¿De Nº Factura ?','From Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','06','Nr Fatura Ate ?','¿A Nº Factura ?','To Invoice No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','07','Serie De ?','¿De Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','08','Serie Ate ?','¿A Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','09','Data Emissao De ?','¿De Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','10','Data Emissao Ate ?','¿A Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','11','Nao Enviados ?','¿No Enviados ?','No Sent ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','12','Rejeitados ?','¿Rechazados ?','Rejected ?','MV_CH1','C',1,0,1,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA097','13','Data de transacao ?','¿Fecha de transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA098
//
aAdd( aSX1, {'GFEA098','01','Filial De ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','02','Filial Ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','03','Proprietario De ?','¿De Propietario ?','From Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','04','Proprietario Ate ?','¿A Propietario ?','To Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','05','Nr Contrato De ?','¿De Nº Contrato ?','From Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','06','Nr Contrato Ate ?','¿A Nº Contrato ?','To Contract No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','07','Data Emissao De ?','¿De Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','08','Data Emissao Ate ?','¿A Fecha Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','09','Nao Enviados ?','¿No Enviados ?','Not Sent ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','10','Rejeitados ?','¿Rechazados ?','Rejected ?','MV_CH1','C',1,0,1,'C','','MV_PAR10','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','11','Data de Transacao ?','¿Fecha de Transaccion ?','Operation Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA098','12','Tipo de Integração ?','¿Tipo de Integracion ?','Integration Type ?','','C',1,0,0,'C','','MV_PAR12','Financeiro','Financ.','Financial','','RH','RR.HH.','HR','','Aprop Despesas','Atrib. Gastos','Expense Aprop','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA100
//
aAdd( aSX1, {'GFEA100','01','De Data Criacao ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA100','02','Ate Data Criacao ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','(MV_PAR02>=MV_PAR01)','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA100','03','Calculos de Entrada ?','¿Calculos de Entrada ?','Inflow Calculations ?','MV_CH0','C',1,0,2,'C','','MV_PAR03','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA101
//
aAdd( aSX1, {'GFEA101','01','Proprietario De ?','¿De Propietario ?','From Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','02','Proprietario Ate ?','¿A Propietario ?','To Owner ?','MV_CH0','C',14,0,0,'G','NaoVazio()','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','03','Data de Criacao De ?','¿De Fecha de Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','04','Data de Criacao Ate ?','¿A Fecha de Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','(MV_PAR04>=MV_PAR03)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','05','Data de Vencimento ?','¿Fecha de Vencimiento ?','Due Date ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','06','Testemunha 1 ?','¿Testigo 1 ?','Witness 1 ?','MV_CH0','C',20,0,0,'G','NaoVazio()','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','07','Testemunha 2 ?','¿Testigo 2 ?','Witness 2 ?','MV_CH0','C',20,0,0,'G','NaoVazio()','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA101','08','Calculos de Entrada ?','¿Calculos de Entrada ?','Inflow Calculations ?','MV_CH0','C',1,0,2,'C','','MV_PAR08','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA102
//
aAdd( aSX1, {'GFEA102','01','Contrato De ?','¿De Contrato ?','From Contract ?','MV_CH0','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA102','02','Contrato Ate ?','¿A Contrato ?','To Contract ?','MV_CH0','C',8,0,0,'G','NaoVazio().and.(MV_PAR02>=MV_PAR01)','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA102','03','Reimpressao ?','¿Reimpresion ?','Reprint ?','MV_CH0','C',1,0,2,'C','','MV_PAR03','SIM','SI','YES','','NAO','NO','NO','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA110
//

aAdd( aSX1, {'GFEA110','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','02','Filia ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','03','Nr Docto de ?','¿De Nº Docto ?','From Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','04','Nr Docto ate ?','¿A Nº Docto ?','To Document No. ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','05','Dt Saida de ?','¿De Fch Salida ?','From Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','06','Dt Saida ate ?','¿A Fecha Salida ?','To Outflow Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','07','Dt Emissao de ?','¿De Fch Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','08','Dt Emissao ate ?','¿A Fch Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','09','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','10','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','11','Somente Embarcados ?','¿Solamente Embarcados ?','Only Shipped ?','MV_CH1','C',1,0,2,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','12','Romaneio de ?','¿De Lista de Embarque ?','Tally from ?','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','13','Romaneio ate ?','¿A Lista de Embarque ?','Tally to ?','MV_CH1','C',10,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','14','Enviar sem Dt Saida ?','¿Enviar sin Fch Salida ?','Send w/o Exit Date ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','15','Enviar Itens ?','¿Enviar Items ?','Send items ?','MV_CH1','C',1,0,2,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','16','Reenviar documentos ?','¿Reenviar documentos ?','Resend documents ?','MV_CH1','C',1,0,2,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','17','Saída ?','¿Salida ?','Outflow ?','MV_CH1','C',1,0,2,'C','','MV_PAR17','Arquivo','Archivo','File','','Diretório','Directorio','Directory','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA110','18','Destino ?','¿Destino ?','Destination ?','MV_CH1','C',50,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA111
//
aAdd( aSX1, {'GFEA111','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','03','Nr. Pre-Fatura de ?','¿De Nº Factura Previa ?','Pre-inv number from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','04','Nr. Pre-Fatura ate ?','¿A Nº Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','05','Manter Data Corrente ?','¿Mantener Fecha Corriente ?','Keep Current Date ?','MV_CH0','C',1,0,2,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','06','Data de Criacao de ?','¿De Fecha de Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','07','Data de Criacao ate ?','¿A Fecha de Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','08','Data Vencimento de ?','¿De Fecha Vencimiento ?','From Due Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','09','Data Vencimento ate ?','¿A Fecha Vencimiento ?','To Due Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','10','Data Limite de ?','¿De Fecha Limite ?','From Limit Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','11','Data Limite ate ?','¿A Fecha Limite ?','To Limit Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','12','Dt Cancelamento de ?','¿De Fecha Anulacion ?','From Cancellation Dt. ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','13','Dt Cancelamento ate ?','¿A Fecha Anulacion ?','To Cancellation Dt. ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','14','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','15','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','16','Criadas ?','¿Creadas ?','Created ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','17','Enviadas ?','¿Enviadas ?','Sent ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','18','Aprovadas ?','¿Aprobadas ?','Approved ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','19','Canceladas ?','¿Anuladas ?','Cancelled ?','MV_CH1','C',1,0,2,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','20','Reenviar PreFaturas ?','¿Reenviar Facturas Previas ?','Resend Pre-Inv ?','MV_CH1','C',1,0,2,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','21','Saida ?','¿Salida ?','Outflow ?','MV_CH1','C',1,0,2,'C','','MV_PAR21','Arquivo','Archivo','File','','Diretorio','Directorio','Directory','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA111','22','Destino ?','¿Destino ?','Destination ?','MV_CH1','C',50,0,0,'G','','MV_PAR22','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA115
//
aAdd( aSX1, {'GFEA115','01','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA115','02','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA115','03','Diretorio Importacao ?','¿Directorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA115','04','Diretorio Backup OK ?','¿Directorio Backup OK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA115','05','Diretorio Backup NOK ?','¿Directorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA116
//
aAdd( aSX1, {'GFEA116','01','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA116','02','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA116','03','Filial das Faturas ?','¿Sucursal de Facturas ?','Invoice Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','04','Diretorio Importacao ?','¿Directorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','05','Diretorio Backup OK ?','¿Directorio Backup OK ?','OK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA116','06','Diretorio Backup NOK ?','¿Directorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA117
//
aAdd( aSX1, {'GFEA117','01','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA117','02','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEA117','03','Filial Ocorrencias ?','¿Sucursal de Ocurrencias ?','Occurrence Branch ?','MV_CH0','C',2,0,0,'G','GFEA117VLF(MV_PAR03)','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','04','Diretorio Importacao ?','¿Directorio Importacion ?','Import Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR04)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','05','Diretorio Backup ?','¿Directorio Backup ?','Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR05)','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEA117','06','Diretorio Backup NOK ?','¿Directorio Backup NOK ?','NOK Backup Directory ?','MV_CH0','C',99,0,0,'G','!Empty(MV_PAR06)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFEA517
//
aAdd( aSX1, {'GFEA517','01','Agendamento De ?','¿De Programacion ?','Scheduling from ?','','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','02','Agendamento Ate ?','¿A Programacion ?','Scheduling to ?','','C',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','03','Emitente De ?','¿De Emitente ?','Issuer from ?','','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','04','Emitente Ate ?','¿A Emitente ?','Issuer to ?','','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','05','Operação De ?','¿De Operacion ?','Operation From ?','','C',9,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','06','Operação Até ?','¿A Operacion ?','Operation To ?','','C',9,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','07','Data Agendamento De ?','¿De Fecha Programacion ?','Scheduling Date From ?','','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','08','Data Agendamento Ate ?','¿A Fecha Programacion ?','Scheduling Date To ?','','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','09','Hora Agendamento De ?','¿De Hora Programacion ?','Scheduling Hour From ?','','C',4,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','10','Hora Agendamento Ate ?','¿A Hora Programacion ?','Scheduling Hour To ?','','C',4,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','11','Documento de Carga De ?','¿De Documento de Carga ?','Cargo Document From ?','','C',16,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEA517','12','Documento de Carga Ate ?','¿A Documento de Carga ?','Cargo Document To ?','','C',16,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','',''} )

//
// Perguntas GFEC050
//
aAdd( aSX1, {'GFEC050','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','03','Situacao ?','¿Situacion ?','Status ?','MV_CH0','C',1,0,0,'C','','MV_PAR03','Digitado','Digitado','Entered','','Impresso','Impreso','Printed','','Liberado','Liberado','Released','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','04','Data Criacao de ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','05','Data Criacao ate ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC050','06','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEC050','07','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )

//
// Perguntas GFEC055
//
aAdd( aSX1, {'GFEC055','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','02','FIlial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','03','SItuacao ?','¿SItuacion ?','Status ?','MV_CH0','C',1,0,5,'C','','MV_PAR03','Pendente','Pendiente','Pending','','Enviada','Enviada','Sent','','Confirmada','Confirmada','Confirmed','','Cancelada','Anulada','Cancelled','','Todas','Todas','All','','S','','','',''} )
aAdd( aSX1, {'GFEC055','04','Data de Criacao de ?','¿De Fecha de Creacion ?','From Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','05','Data de Criacao ate ?','¿A Fecha de Creacion ?','To Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFEC055','06','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFEC055','07','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )

//
// Perguntas GFER021
//
aAdd( aSX1, {'GFER021','01','Regiao Inicial ?','¿Region Inicial ?','Initial Region ?','MV_CH0','C',6,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU9','S','','','',''} )
aAdd( aSX1, {'GFER021','02','Regiao Final ?','¿Region Final ?','Final Region ?','MV_CH0','C',6,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU9','S','','','',''} )

//
// Perguntas GFER031
//
aAdd( aSX1, {'GFER031','01','Nr Ocorrencia de ?','¿De Nº Ocurrencia ?','From Occurrence No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','02','Nr Ocorrencia ate ?','¿A Nº Ocurrencia ?','To Occurrence No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','03','Data Ocorrencia de ?','¿De Fecha Ocurrencia ?','From Occurrence Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','04','Data Ocorrencia ate ?','¿A Fecha Ocurrencia ?','To Occurrence Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','05','Data Baixa de ?','¿De Fecha Baja ?','Write-off date from ?','MV_CH0','D',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','06','Data Baixa ate ?','¿A Fecha Baja ?','Write-off date to ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','07','Tipo Ocorrencia de ?','¿De Tipo Ocurrencia ?','From Type of Occurrence ?','MV_CH0','C',6,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','08','Tipo Ocorrencia ate ?','¿A Tipo Ocurrencia ?','To Type of Occurrence ?','MV_CH0','C',6,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','09','Motivo de ?','¿De Motivo ?','From Reason ?','MV_CH0','C',6,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','10','Motivo Ate ?','¿A Motivo ?','To Reason ?','MV_CH1','C',6,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','11','Situacao Ocorrencia ?','¿Situacion Ocurrencia ?','Occurrence Status ?','MV_CH1','C',1,0,1,'C','','MV_PAR11','Pendente','Pendiente','Pending','','Aprovada','Aprobada','Approved','','Reprovada','Reprobada','Reproved','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','12','Usuario Criacao de ?','¿De Usuario Creacion ?','From Cretion User ?','MV_CH1','C',50,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER031','13','Usuario Criacao Ate ?','¿A Usuario Creacion ?','To Creation User ?','MV_CH1','C',50,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER032
//
aAdd( aSX1, {'GFER032','01','Serie DC de ?','¿De Serie DC ?','Series DC from ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','02','Serie DC ate ?','¿A Serie DC ?','Series DC to ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','03','Nr DC de ?','¿De Nº DC ?','Number DC from ?','MV_CH0','C',16,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','04','Nr DC ate ?','¿A Nº DC ?','Number DC to ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','05','Tipo DC de ?','¿De Tipo DC ?','Type DC from ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','06','Tipo DC ate ?','¿A Tipo DC ?','Type DC to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','07','Dt emissao de ?','¿De Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','08','Dt emissao ate ?','¿A Fecha Emision ?','To Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','09','Remetente de ?','¿De Remitente ?','Sender from ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','10','Remetente ate ?','¿A Remitente ?','Sender to ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','11','Destinatario de ?','¿De Destinatario ?','Receiver from ?','MV_CH1','C',14,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','12','Destinatario ate ?','¿A Destinatario ?','Receiver to ?','MV_CH1','C',14,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','13','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','14','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','15','Romaneio Carga de ?','¿De Lista de Embarq. Carga ?','Tally load from ?','MV_CH1','C',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','16','Romaneio Carga ate ?','¿A Lista de Embarq. Carga ?','Tally load to ?','MV_CH1','C',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','17','Regiao Comercial de ?','¿De Region Comercial ?','Commercial area from ?','MV_CH1','C',12,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER032','18','Regiao Comercial ate ?','¿A Region Comercial ?','Commercial area to ?','MV_CH1','C',12,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER033
//
aAdd( aSX1, {'GFER033','01','Tipo Ocorrencia de ?','¿De Tipo Ocurrencia ?','From Type of Occurrence ?','MV_CH0','C',6,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','02','Tipo Ocorrencia ate ?','¿A Tipo Ocurrencia ?','To Type of Occurrence ?','MV_CH0','C',6,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','03','Motivo de ?','¿De Motivo ?','From Reason ?','MV_CH0','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','04','Motivo ate ?','¿A Motivo ?','To Reason ?','MV_CH0','C',6,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','05','Nr Ocorrencia de ?','¿De Nº Ocurrencia ?','Occurrence number from ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','06','Nr Ocorrencia ate ?','¿A Nº Ocurrencia ?','To Occurrence No. ?','MV_CH0','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','07','Data Ocorrencia de ?','¿De Fecha Ocurrencia ?','From Occurrence Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER033','08','Data Ocorrencia ate ?','¿A Fecha Ocurrencia ?','To Occurrence Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER040
//
aAdd( aSX1, {'GFER040','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','02','Filial até ?','¿A Sucursal ?','Branch to ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','03','Emissor de ?','¿De Emisor ?','Issuer from ?','MV_CH0','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFER040','04','Emissor até ?','¿A Emisor ?','Issuer to ?','MV_CH0','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFER040','05','Serie de ?','¿De Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','06','Série até ?','¿A Serie ?','Series to ?','MV_CH0','C',5,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','07','Nr Documento de ?','¿De Nº Documento ?','Doc Number from ?','MV_CH0','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','08','Nr Documento até ?','¿A Nr Documento ?','Document No. to ?','MV_CH0','C',10,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','09','Data Emissão de ?','¿De Fecha Emision ?','Issue Date from ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','10','Data Emissão até ?','¿A Fecha Emision ?','Issue Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','11','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH1','C',14,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER040','12','Transportador ate ?','¿A Transportador ?','Carrier to ?','MV_CH1','C',14,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER040','13','Data de Saída de ?','¿De Fecha de Salida ?','Outflow Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','14','Data de Saída até ?','¿A Fecha de Salida ?','Outflow Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','15','Data de Entrega de ?','¿De Fecha de Entrega ?','Delivery Date from ?','MV_CH1','D',8,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','16','Data de Entrega até ?','¿A Fecha de Entrega ?','Delivery Date to ?','MV_CH1','D',8,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','17','Classif Frete de ?','¿De Clasif Flete ?','From Fleet Classif. ?','MV_CH1','C',5,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER040','18','Classif Frete até ?','¿A Clasif. Flete ?','Freight Class. to ?','MV_CH1','C',5,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER040','19','Digitado ?','¿Digitado ?','Entered ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','20','Bloqueado ?','¿Bloqueado ?','Blocked ?','MV_CH2','C',1,0,1,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','21','Pendente ?','¿Pendiente ?','Pending ?','MV_CH2','C',1,0,1,'C','','MV_PAR21','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','22','Embarcado ?','¿Embarcado ?','Shipped ?','MV_CH2','C',1,0,1,'C','','MV_PAR22','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','23','Entregue ?','¿Entregado ?','Delivered ?','MV_CH2','C',1,0,1,'C','','MV_PAR23','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','24','Retornado ?','¿Retornado ?','Returned ?','MV_CH2','C',1,0,1,'C','','MV_PAR24','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','25','Cancelado ?','¿Anulado ?','Cancelled ?','MV_CH2','C',1,0,1,'C','','MV_PAR25','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','26','Item de ?','¿De Item ?','From Item ?','MV_CH2','C',16,0,0,'G','','MV_PAR26','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','27','Item até ?','¿A Item ?','Item to ?','MV_CH2','C',16,0,0,'G','','MV_PAR27','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER040','28','Nr Cidade de ?','¿De Nº Ciudad ?','City nmb from ?','MV_CH2','C',7,0,0,'G','','MV_PAR28','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFER040','29','Nr Cidade até ?','¿A Nr Ciudad ?','City No. to ?','MV_CH2','C',7,0,0,'G','','MV_PAR29','','','','','','','','','','','','','','','','','','','','GU7','S','','','9999999',''} )
aAdd( aSX1, {'GFER040','30','UF de ?','¿De UF ?','From State ?','MV_CH3','C',2,0,0,'G','','MV_PAR30','','','','','','','','','','','','','','','','','','','','12','S','','','',''} )
aAdd( aSX1, {'GFER040','31','UF até ?','¿A UF ?','State to ?','MV_CH3','C',2,0,0,'G','','MV_PAR31','','','','','','','','','','','','','','','','','','','','12','S','','','',''} )

//
// Perguntas GFER050
//
aAdd( aSX1, {'GFER050','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','03','Numero Romaneio de ?','¿De Numero Lista de Embarque ?','Tally nymber from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','04','Numero Romaneio ate ?','¿A Numero Lista de Embarque ?','Tally number to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','05','Situacao ?','¿Situacion ?','Status ?','MV_CH0','C',1,0,4,'C','','MV_PAR05','Digitado','Digitado','Typed','','Impresso','Impreso','Printing','','Liberado','Liberado','Released','','Qualquer','Cualquier','Any','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','06','Calculado ?','¿Calculado ?','Calculated ?','MV_CH0','C',1,0,3,'C','','MV_PAR06','Sim','Si','Yes','','Nao','No','No','','Indiferente','Indiferente','Indifferent','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','07','Data Criacao de ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','08','Data Criacao ate ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','09','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER050','10','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH1','C',14,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER050','11','Tipo de Operacao de ?','¿De Tipo de Operacion ?','From Type of Operation ?','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER050','12','Tipo de Operacao ate ?','¿A Tipo de Operacion ?','To Type of Operation ?','MV_CH1','C',10,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER050','13','Data de Saida de ?','¿De Fecha de Salida ?','From Outflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','14','Data de Saida ate ?','¿A Fecha de Salida ?','To Outflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER050','15','Classific Frete de ?','¿De Clasific Flete ?','From Fleet Classif. ?','MV_CH1','C',4,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER050','16','Classific Frete ate ?','¿A Clasific Flete ?','To Fleet Classif. ?','MV_CH1','C',4,0,0,'G','','MV_PAR16','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER050','17','Tipo Veiculo de ?','¿De Tipo Vehiculo ?','From Type of Vehicle ?','MV_CH1','C',10,0,0,'G','','MV_PAR17','','','','','','','','','','','','','','','','','','','','GV3','S','','','',''} )
aAdd( aSX1, {'GFER050','18','Tipo Veiculo ate ?','¿A Tipo Vehiculo ?','To Type of Vehicle ?','MV_CH1','C',10,0,0,'G','','MV_PAR18','','','','','','','','','','','','','','','','','','','','GV3','S','','','',''} )

//
// Perguntas GFER055
//
aAdd( aSX1, {'GFER055','01','Filial de ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','02','Filial ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','03','Nr Pre-fatura de ?','¿De Nº Factura Previa ?','Pre inv nmb from ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','04','Nr Pre-fatura ate ?','¿A Nº Factura Previa ?','Pre-inv nmb to ?','MV_CH0','C',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','05','Situacao ?','¿Situacion ?','Status ?','MV_CH0','C',1,0,5,'C','','MV_PAR05','Pendente','Pendiente','Pending','','Enviada','Enviada','Sent','','Confirmada','Confirmada','Confirmed','','Cancelada','Anulada','Cancelled','','Todas','Todas','All','','S','','','',''} )
aAdd( aSX1, {'GFER055','06','Data de Criacao de ?','¿De Fecha de Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','07','Data de Criacao ate ?','¿A Fecha de Creacion ?','To Cretion Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','08','Transportador de ?','¿De Transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER055','09','Transportador ate ?','¿A Transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER055','10','Data de Envio de ?','¿De Fecha de Envio ?','From Sending Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','11','Data de Envio ate ?','¿A Fecha de Envio ?','To Sending Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','12','Data de Vencto de ?','¿De Fecha de Vencto ?','From Due Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER055','13','Data de Vencto ate ?','¿A Fecha de Vencto ?','To Due Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER061
//
aAdd( aSX1, {'GFER061','01','Transportador de ?','¿De Transportador ?','Carrier from ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFER061','02','Transportador até ?','¿A Transportador ?','Carrier to ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3','S','','','',''} )
aAdd( aSX1, {'GFER061','03','Nr Tabela de ?','¿De Nº de Lista ?','Table No. from ?','MV_CH0','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','04','Nr Tabela até ?','¿A Nº de Lista ?','Table No. to ?','MV_CH0','C',6,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','05','Tipo da Tabela ?','¿Tipo de la Lista ?','Table Type ?','MV_CH0','C',1,0,3,'C','','MV_PAR05','Normal','Normal','Regular','','Vínculo','Vinculo','Relationship','','Ambos','Ambos','Both','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','06','Situação da Tabela ?','¿Situacion de la Lista ?','Table Status ?','MV_CH0','C',1,0,3,'C','','MV_PAR06','Liberada','Liberada','Released','','Em Negociação','En Negociacion','Under Negot.','','Todas','Todas','All','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','07','Vigência ?','¿Vigencia ?','Validity ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Todas','Todas','All','','Na data','En la fecha','On','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','08','Vigente em ?','¿Vigente en ?','Effective in ?','MV_CH0','D',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','09','Lotação ?','¿Capacidad ?','Assignment ?','MV_CH0','C',1,0,3,'C','','MV_PAR09','Fracionada','Fraccionada','Split','','Fechada','Cerrada','Closed','','Ambas','Ambas','Both','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER061','10','Tipo Operação de ?','¿De Tipo de Operacion ?','Operation Type from ?','MV_CH1','C',10,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER061','11','Tipo Operação de ?','¿A Tipo de Operacion ?','Operation Type to ?','MV_CH1','C',10,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER061','12','Classif Frete de ?','¿De Clasif Flete ?','Freight Classification from ?','MV_CH1','C',4,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER061','13','Classif Frete até ?','¿A Clasif Flete ?','Freight Classification to ?','MV_CH1','C',4,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )

//
// Perguntas GFER065
//
aAdd( aSX1, {'GFER065','01','Especie De ?','¿De Especie ?','species from ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GVTFRT','S','','','',''} )
aAdd( aSX1, {'GFER065','02','Especie Ate ?','¿A Especie ?','Species to ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GVTFRT','S','','','',''} )
aAdd( aSX1, {'GFER065','03','Serie De ?','¿De Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','04','Serie Ate ?','¿A Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','05','Nr Docto Frete De ?','¿De Nº Docto Flete ?','Freight Doc nmb from ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','06','Nr Docto Frete Ate ?','¿A Nº Docto Flete ?','Freight Doc nmb to ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','07','Emissor De ?','¿De Emisor ?','From Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER065','08','Emissor Ate ?','¿A Emisor ?','To Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER065','09','Data Emissao De ?','¿De Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','10','Data Emissao Ate ?','¿A Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR10>=MV_PAR09)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','11','Data Entrada De ?','¿De Fecha Entrada ?','From Inflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','12','Data Entrada Ate ?','¿A Fecha Entrada ?','To Inflow Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR12>=MV_PAR11)','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','13','Situacao ?','¿Situacion ?','Status ?','MV_CH1','C',1,0,5,'C','','MV_PAR13','Recebido','Recibido','Received','','Bloqueado','Bloqueado','Blocked','','Aprov. Sistema','Aprob. Sistema','System Approv.','','Aprov. Usuario','Aprob. Usuario','User Approv.','','Todos','Todos','All','','S','','','',''} )
aAdd( aSX1, {'GFER065','14','Normal ?','¿Normal ?','Regular ?','MV_CH1','C',1,0,1,'C','','MV_PAR14','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','15','Complem.Valor ?','¿Complem.Valor ?','Value Compl. ?','MV_CH1','C',1,0,1,'C','','MV_PAR15','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','16','Complem. Imposto ?','¿Complem. Impuesto ?','Tax Complem. ?','MV_CH1','C',1,0,1,'C','','MV_PAR16','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','17','Reentrega ?','¿Reentrega ?','Redeliver ?','MV_CH1','C',1,0,1,'C','','MV_PAR17','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','18','Devolucao ?','¿Devolucion ?','Return ?','MV_CH1','C',1,0,1,'C','','MV_PAR18','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','19','Redespacho ?','¿Redespacho ?','Redispatch ?','MV_CH1','C',1,0,1,'C','','MV_PAR19','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER065','20','Servico ?','¿Servicio ?','Service ?','MV_CH2','C',1,0,1,'C','','MV_PAR20','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER070
//
aAdd( aSX1, {'GFER070','01','Filial De ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',5,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','02','Filial Ate ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',5,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','03','Serie De ?','¿De Serie ?','From Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','04','Serie Ate ?','¿A Serie ?','To Series ?','MV_CH0','C',5,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','05','Fatura De ?','¿De Factura ?','From Invoice ?','MV_CH0','C',16,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','06','Fatura Ate ?','¿A Factura ?','To Invoice ?','MV_CH0','C',16,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','07','Emissor De ?','¿De Emisor ?','From Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER070','08','Emissor Ate ?','¿A Emisor ?','To Issuer ?','MV_CH0','C',14,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER070','09','Data Emissao De ?','¿De Fecha Emision ?','From Issue Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','10','Data Emissao Ate ?','¿A Fecha Emision ?','To Issue Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR10>=MV_PAR09)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','11','Data Entrada De ?','¿De Fecha Entrada ?','From Inflow Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','12','Data Entrada Ate ?','¿A Fecha Entrada ?','To Inflow Date ?','MV_CH1','D',8,0,0,'G','(MV_PAR12>=MV_PAR11)','MV_PAR12','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER070','13','Situacao ?','¿Situacion ?','Status ?','MV_CH1','C',1,0,5,'C','','MV_PAR13','Recebida','Recibida','Received','','Bloqueada','Bloqueada','Blocked','','Aprov. Sistema','Aprob. Sistema','System Approv.','','Aprov. Usuario','Aprob. Usuario','User Approv.','','Todos','Todos','All','','S','','','',''} )

//
// Perguntas GFER081
//
aAdd( aSX1, {'GFER081','01','Do transportador ?','¿Del transportador ?','From Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER081','02','Ate transportador ?','¿A transportador ?','To Carrier ?','MV_CH0','C',14,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )
aAdd( aSX1, {'GFER081','03','Do romaneio ?','¿De lista de embarque ?','From tally ?','MV_CH0','C',8,0,0,'S','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER081','04','Ate romaneio ?','¿A lista de embarque ?','To tally ?','MV_CH0','C',8,0,0,'S','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER081','05','Da classific frete ?','¿De clasific flete ?','From fleet classif. ?','MV_CH0','C',4,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER081','06','Ate classific frete ?','¿A clasific flete ?','To fleet classif. ?','MV_CH0','C',4,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GUB','S','','','',''} )
aAdd( aSX1, {'GFER081','07','Do Tipo Operacao ?','¿De Tipo Operacion ?','From Type of Operation ?','MV_CH0','C',3,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER081','08','Ate Tipo Operacao ?','¿A Tipo Operacion ?','To Type of Operation ?','MV_CH0','C',3,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GV4','S','','','',''} )
aAdd( aSX1, {'GFER081','09','Da Data Criacao ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'S','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER081','10','Ate Data Criacao ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH1','D',8,0,0,'S','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER090
//
aAdd( aSX1, {'GFER090','01','Da Filial ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','02','Ate Filial ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','03','Da Data Movimento ?','¿De Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','04','Ate Data Movimento ?','¿A Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER090','05','Da Conta Contabil ?','¿De Cuenta Contable ?','From Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER090','06','Ate Conta Contabil ?','¿A Cuenta Contable ?','To Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER090','07','Situacao Envio ERP ?','¿Situacion Envio ERP ?','Status ERP Submission ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Enviados','Enviados','Submitted','','Nao Enviados','No Enviados','Not Submitted','','Todos','Todos','All','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER091
//
aAdd( aSX1, {'GFER091','01','Da Filial ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','02','Ate Filial ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','03','Da Data Movimento ?','¿De Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','04','Ate Data Movimento ?','¿A Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','05','Da Conta Contabil ?','¿De Cuenta Contable ?','From Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER091','06','Ate Conta Contabil ?','¿A Cuenta Contable ?','To Ledger Account ?','MV_CH0','C',20,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GUE','S','','','',''} )
aAdd( aSX1, {'GFER091','07','Do Centro de Custo ?','¿De Centro de Costo ?','?','MV_CH0','C',20,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','GUHCD','S','','','',''} )
aAdd( aSX1, {'GFER091','08','Até Centro de Custo ?','¿A Centro de Costo ?','?','MV_CH0','C',20,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','GUHCD','S','','','',''} )
aAdd( aSX1, {'GFER091','09','Modo de Impressao ?','¿Modo de Impresion ?','Printing Mode ?','MV_CH0','C',1,0,2,'C','','MV_PAR09','Resumido','Resumido','Summarized','','Detalhado','Detallado','Detailed','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER091','10','Situacao Envio ERP ?','¿Situacion Envio ERP ?','Status ERP Submission ?','MV_CH0','C',1,0,2,'C','','MV_PAR10','Todos','Todos','All','','Nao Enviados','No Enviados','Not Submitted','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER092
//
aAdd( aSX1, {'GFER092','01','Da Filial ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','02','Ate Filial ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','03','Da Data Movimento ?','¿De Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','04','Ate Data Movimento ?','¿A Fecha Movimiento ?','To Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','05','Todos Transport. ?','¿Todos Transport. ?','All carriers ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER092','06','Codigo Transportador ?','¿Codigo Transportador ?','Carrier Code ?','MV_CH0','C',14,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','GU3TRP','S','','','',''} )

//
// Perguntas GFER093
//
aAdd( aSX1, {'GFER093','01','Da Filial ?','¿De Sucursal ?','From Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','02','Ate Filial ?','¿A Sucursal ?','To Branch ?','MV_CH0','C',2,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','03','Da Data Movimento ?','¿De Fecha Movimiento ?','From Movement Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','04','Ata Data Movimento ?','¿A Fecha Movimiento ?','To Mov Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','05','Listar Provisao ?','¿Listar Provision ?','Provision List ?','MV_CH0','C',1,0,1,'C','','MV_PAR05','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','06','Apenas calc s/ prov ?','¿Solo calc s/ prov ?','Only calc w/o prov ?','MV_CH0','C',1,0,2,'C','','MV_PAR06','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','07','Apenas calc s/ cont ?','¿Solo calc s/ cont ?','Only calc. w/o accn ?','MV_CH0','C',1,0,2,'C','','MV_PAR07','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','08','Apenas prov s/ rom ?','¿Solo prov s/ lista embarq. ?','Only prov w/o tally ?','MV_CH0','C',1,0,2,'C','','MV_PAR08','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','09','Listar Realizacao ?','¿Listar Realizacion ?','List Executions ?','MV_CH0','C',1,0,1,'C','','MV_PAR09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','10','Apenas fat c/ dif ?','¿Solo fact c/ dif. ?','Only inv w dif ?','MV_CH1','C',1,0,2,'C','','MV_PAR10','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','11','Lista docto frete ?','¿Lista docto flete ?','List freight doc ?','MV_CH1','C',1,0,2,'C','','MV_PAR11','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER093','12','Apenas docto s/ mov ?','¿Solo docto s/ mov ?','Only doc w/o mov ?','MV_CH1','C',1,0,2,'C','','MV_PAR12','Sim','Si','Yes','','Nao','No','No','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER100
//
aAdd( aSX1, {'GFER100','01','Proprietario De ?','¿De Propietario ?','From Owner ?','MV_CH0','C',14,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER100','02','Proprietario Ate ?','¿A Propietario ?','To Owner ?','MV_CH0','C',14,0,0,'G','NaoVazio()','MV_PAR02','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER100','03','Data Criacao De ?','¿De Fecha Creacion ?','From Creation Date ?','MV_CH0','D',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER100','04','Data Criacao Ate ?','¿A Fecha Creacion ?','To Creation Date ?','MV_CH0','D',8,0,0,'G','(MV_PAR04>=MV_PAR03)','MV_PAR04','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER100','05','Contrato De ?','¿De Contrato ?','From Contract ?','MV_CH0','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aSX1, {'GFER100','06','Contrato Ate ?','¿A Contrato ?','To Contract ?','MV_CH0','C',8,0,0,'G','(MV_PAR06>=MV_PAR05)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','S','','','',''} )

//
// Perguntas GFER510
//
aAdd( aSX1, {'GFER510','01','Agendamento De ?','¿De Programacion ?','Scheduling From ?','','C',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','02','Agendamento Ate ?','¿A Programacion ?','Scheduling To ?','','C',8,0,0,'G','(MV_PAR02>=MV_PAR01)','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','03','Emitente De ?','¿De Emitente ?','Issuer From ?','','C',14,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','04','Emitente Ate ?','¿A Emitente ?','Issuer To ?','','C',14,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','05','Operação De ?','¿De Operacion ?','Operation From ?','','C',9,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','06','Operação Ate ?','¿A Operacion ?','Operation To ?','','C',9,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','07','Data Agendamento De ?','¿De Fecha Programacion ?','Scheduling Date From ?','','D',8,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','08','Data Agendamento Até ?','¿A Fecha Programacion ?','Scheduling Date From ?','','D',8,0,0,'G','(MV_PAR08>=MV_PAR07)','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','09','Hora Agendamento De ?','¿De Hora Programacion ?','Scheduling Hour From ?','','C',5,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','10','Hora Agendamento Ate ?','¿A Hora Programacion ?','Scheduling Hour To ?','','C',5,0,0,'G','(MV_PAR10>=MV_PAR09)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','11','Situação ?','¿Situacion ?','Status ?','','C',1,0,1,'C','','MV_PAR11','Aberto','En abierto','Pending','','Concluído','Concluido','Concluded','','Cancelado','Anulado','Canceled','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFER510','12','Modo de Impressã ?','¿Modo de Impresion ?','Printing Mode ?','','C',1,0,1,'C','','MV_PAR12','Resumido','Resumido','Resumed','','Detalhado','Detallado','Detailed','','','','','','','','','','','','','','','','','',''} )

//
// Perguntas GFEX001
//
aAdd( aSX1, {'GFEX001','01','Log Cálculo ?','¿Log Calculo ?','Calculation Log ?','MV_CH0','C',1,0,1,'C','','MV_PAR01','Sim','Si','Yes','','Não','No','No','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','02','Tipo Cálculo ?','¿Tipo Calculo ?','Calculation Type ?','MV_CH0','C',1,0,1,'C','','MV_PAR02','Ambos','Ambos','Both','','Gravar','Grabar','Save','','Simular','Simular','Simulate','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','03','Agrupador ?','¿Agrupador ?','Grouping ?','MV_CH0','C',8,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','04','Nr Docto Carga ?','¿Nº Docto Carga ?','Nmb Cargo Doc ?','MV_CH0','C',16,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','GW1','','','','',''} )
aAdd( aSX1, {'GFEX001','05','Período De ?','¿De Periodo ?','Period From ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','06','Período Até ?','¿A Periodo ?','Period To ?','MV_CH0','D',8,0,0,'G','(MV_PAR06>=MV_PAR05)','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','07','Log Rateio Contabil ?','¿Log Prorr. Contab. ?','Log Acc. Apport ?','MV_CH0','C',1,0,1,'C','','MV_PAR07','Sim','Si','Yes','','Não','No','No','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','08','Nr Cálculo ?','¿Nº Calculo ?','Calculation Number ?','MV_CH0','C',8,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','09','Nr Docto Frete ?','¿Nº Docto Flete ?','Freight Doc Number ?','MV_CH0','C',16,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','10','Período De ?','¿De Periodo ?','Period From ?','MV_CH0','D',8,0,0,'G','NaoVazio()','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aSX1, {'GFEX001','11','Período Até ?','¿A Periodo ?','Period to ?','MV_CH0','D',8,0,0,'G','(MV_PAR11>=MV_PAR10)','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','',''} )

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

cTexto += CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela GU1
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGU1_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU1_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Remetente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código do Remetente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Remitente.' )

PutHelp( "PGU1_CDGREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU1_CDGREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Remetente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Descrição do Remetente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Remitente.' )

PutHelp( "PGU1_DSGREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU1_DSGREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o código do emitente de' )
aAdd( aHlpPor, 'transporte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuing group in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del grupo de' )
aAdd( aHlpSpa, 'emisores en el sistema' )

PutHelp( "PGU1_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU1_SIT   " + CRLF

//
// Helps Tabela GU2
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código do Emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Emisor.' )

PutHelp( "PGU2_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da sequência do contato em' )
aAdd( aHlpPor, 'relação à lista de contato do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Número da sequência do contato em' )
aAdd( aHlpEng, 'relação à lista de contato do emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la secuencia del contacto con' )
aAdd( aHlpSpa, 'relacion a la lista de contacto del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU2_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do contato do' )
aAdd( aHlpPor, 'emitente no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a situação do contato do' )
aAdd( aHlpEng, 'emitente no sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del contacto del' )
aAdd( aHlpSpa, 'emisor en el sistema.' )

PutHelp( "PGU2_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome do contato do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o nome do contato do emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre del contacto del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU2_NOME  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_NOME  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o apelido ou pseudônimo pelo' )
aAdd( aHlpPor, 'qual o contato responde.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o apelido ou pseudônimo pelo' )
aAdd( aHlpEng, 'qual o contato responde.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el apodo o seudonimo con el' )
aAdd( aHlpSpa, 'cual se identifica al contacto.' )

PutHelp( "PGU2_PSEUD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_PSEUD " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a qual setor da empresa do' )
aAdd( aHlpPor, 'emitente o contato está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a qual setor da empresa do' )
aAdd( aHlpEng, 'emitente o contato está vinculado.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar a que sector de la empresa del' )
aAdd( aHlpSpa, 'emisor esta vinculado el contacto.' )

PutHelp( "PGU2_SETOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_SETOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o cargo do contato no' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar qual o cargo do contato no' )
aAdd( aHlpEng, 'emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar cual es el cargo del contacto' )
aAdd( aHlpSpa, 'en el emisor.' )

PutHelp( "PGU2_CARGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_CARGO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço eletrônico do' )
aAdd( aHlpPor, 'contato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o endereço eletrônico do' )
aAdd( aHlpEng, 'contato.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion electranica del' )
aAdd( aHlpSpa, 'contacto.' )

PutHelp( "PGU2_EMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_EMAIL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone principal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do telefone principal.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'principal.' )

PutHelp( "PGU2_FONE1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_FONE1 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'principal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do ramal do telefone' )
aAdd( aHlpEng, 'principal.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono principal.' )

PutHelp( "PGU2_RAMAL1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_RAMAL1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone' )
aAdd( aHlpPor, 'alternativo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do telefone' )
aAdd( aHlpEng, 'alternativo.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'alternativo.' )

PutHelp( "PGU2_FONE2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_FONE2 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'alternativo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do ramal do telefone' )
aAdd( aHlpEng, 'alternativo.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono alternativo.' )

PutHelp( "PGU2_RAMAL2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_RAMAL2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone de fax.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do telefone de fax.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono de fax.' )

PutHelp( "PGU2_FAX   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_FAX   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do fax.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o número do ramal do fax.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'fax.' )

PutHelp( "PGU2_RAMALF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_RAMALF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o contato recebe as' )
aAdd( aHlpPor, 'pré-faturas de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se o contato recebe as' )
aAdd( aHlpEng, 'pré-faturas de frete.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el contacto recibe las' )
aAdd( aHlpSpa, 'facturas previas de flete.' )

PutHelp( "PGU2_RECPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_RECPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar quaisquer informações' )
aAdd( aHlpPor, 'relevantes a respeito do contato' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar quaisquer informações' )
aAdd( aHlpEng, 'relevantes a respeito do contato' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar cualquier informacion' )
aAdd( aHlpSpa, 'importante al respecto del contacto.' )

PutHelp( "PGU2_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU2_OBS   " + CRLF

//
// Helps Tabela GU3
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o código do emitente de' )
aAdd( aHlpPor, 'transporte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuing group in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del grupo de' )
aAdd( aHlpSpa, 'emisores en el sistema' )

PutHelp( "PGU3_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a razão social quando empresa' )
aAdd( aHlpPor, 'ou o nome quando pessoal física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a razão social quando empresa' )
aAdd( aHlpEng, 'ou o nome quando pessoal física.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la razon social cuando sea' )
aAdd( aHlpSpa, 'empresa o el nombre cuando sea persona' )
aAdd( aHlpSpa, 'fisica.' )

PutHelp( "PGU3_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpPor, 'ou o apelido/psedônimo quando pessoa' )
aAdd( aHlpPor, 'física .' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar o nome fantasia quando empresa' )
aAdd( aHlpEng, 'ou o apelido/psedônimo quando pessoa' )
aAdd( aHlpEng, 'física .' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre fantasia cuando sea' )
aAdd( aHlpSpa, 'empresa o el apodo/sedonimo cuando sea' )
aAdd( aHlpSpa, 'persona fisica.' )

PutHelp( "PGU3_NMFAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMFAN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome Abreviado do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Nome Abreviado do Emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre Abreviado del Emisor.' )

PutHelp( "PGU3_NMABRV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMABRV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a natureza jurídica do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar a natureza jurídica do' )
aAdd( aHlpEng, 'emitente.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la naturaleza juridica del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_NATUR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NATUR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do grupo de emitentes' )
aAdd( aHlpPor, 'relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of group of issuers related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del grupo de emisores' )
aAdd( aHlpSpa, 'relacionado.' )

PutHelp( "PGU3_CDGREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDGREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de criação quando' )
aAdd( aHlpPor, 'empresa ou a data de nascimento quando' )
aAdd( aHlpPor, 'pessoa física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter creation date of company or' )
aAdd( aHlpEng, "individual's birth date." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de creacion cuando la' )
aAdd( aHlpSpa, 'empresa o la fecha de nacimiento cuando' )
aAdd( aHlpSpa, 'sea persona fisica.' )

PutHelp( "PGU3_DTNASC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DTNASC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de criação do emitente no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of issuer in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de creacion del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do cadastramento do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin of issuer registration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Origen del registro del emisor.' )

PutHelp( "PGU3_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do emitente no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of issuer in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é uma Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform is Issuer is a Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es una Sucursal.' )

PutHelp( "PGU3_EMFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMFIL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um' )
aAdd( aHlpPor, 'Transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un' )
aAdd( aHlpSpa, 'Transportador.' )

PutHelp( "PGU3_TRANSP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um cliente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a customer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un cliente.' )

PutHelp( "PGU3_CLIEN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CLIEN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um Fornecedor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is a Supplier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es un Proveedor.' )

PutHelp( "PGU3_FORN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FORN  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é um Autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is self-employee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor es Autonomo.' )

PutHelp( "PGU3_AUTON ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AUTON " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuer address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion del emisor.' )

PutHelp( "PGU3_ENDER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENDER " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o complemento do endereço do' )
aAdd( aHlpPor, 'emitente, se houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform supplement of issuer address, if' )
aAdd( aHlpEng, 'any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el complemento de la direccion' )
aAdd( aHlpSpa, 'del emisor, si lo hubiera.' )

PutHelp( "PGU3_COMPL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_COMPL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Bairro do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's district." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Barrio del Emisor.' )

PutHelp( "PGU3_BAIRRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_BAIRRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's zip code (CEP)." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CP del Emisor.' )

PutHelp( "PGU3_CEP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CEP   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade do emitente' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of issuer city in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la ciudad del' )
aAdd( aHlpSpa, 'emisor en el sistema.' )

PutHelp( "PGU3_NRCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da cidade do emitente no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, "Name of issuer's city in the system." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la ciudad del emisor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU3_NMCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'UF do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'State of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Estado/Provincia/Region del Emisor.' )

PutHelp( "PGU3_UF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_UF    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CNPJ ou CPF do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter CNPJ or CPF of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CNPJ o CPF del Emisor.' )

PutHelp( "PGU3_IDFED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IDFED " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o regime de tributação do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter regime of issuer taxation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el regimen de tributacion del' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente é contribuinte de' )
aAdd( aHlpPor, 'ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ICMS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ICMS' )

PutHelp( "PGU3_CONICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição estadual' )
aAdd( aHlpPor, 'quando empresa ou o número do RG quando' )
aAdd( aHlpPor, 'pessoa física.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of state registration of' )
aAdd( aHlpEng, 'company or identity card number (RG) of' )
aAdd( aHlpEng, 'individual.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion' )
aAdd( aHlpSpa, 'estatal cuando la empresa o el numero' )
aAdd( aHlpSpa, 'del D.I. cuando sea persona fisica.' )

PutHelp( "PGU3_IE    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IE    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Órgão de Expedição do' )
aAdd( aHlpPor, 'documento de identificação do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter issuing agency of identification' )
aAdd( aHlpEng, 'document of issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Organismo Expedidor del' )
aAdd( aHlpSpa, 'documento de identificacion del emisor.' )

PutHelp( "PGU3_ORGEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ORGEXP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição municipal' )
aAdd( aHlpPor, 'do eminte, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter city registration number of' )
aAdd( aHlpEng, 'issuer, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion' )
aAdd( aHlpSpa, 'municipal del emisor, si lo hay.' )

PutHelp( "PGU3_IM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_IM    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da Caixa Postal do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's mail box number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la Casilla de' )
aAdd( aHlpSpa, 'Correos del Emisor.' )

PutHelp( "PGU3_CXPOS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXPOS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço de correio' )
aAdd( aHlpPor, 'eletrônico do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's e-mail address." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion de correo' )
aAdd( aHlpSpa, 'electronico del emisor.' )

PutHelp( "PGU3_EMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_EMAIL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Emitente é contribuinte de' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the Issuer is ISS taxpayer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el Emitente es contribuyente' )
aAdd( aHlpSpa, 'de ISS' )

PutHelp( "PGU3_CONISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CONISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone principal' )
aAdd( aHlpPor, 'para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter main phone number to contact' )
aAdd( aHlpEng, 'issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'principal para contacto con el emisor.' )

PutHelp( "PGU3_FONE1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FONE1 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'principal para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter extension of main phone number to' )
aAdd( aHlpEng, 'contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono principal para contacto con el' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_RAMAL1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMAL1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone' )
aAdd( aHlpPor, 'alternativo para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter alternative phone number to' )
aAdd( aHlpEng, 'contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'alternativo para contacto con el emisor.' )

PutHelp( "PGU3_FONE2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FONE2 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do telefone' )
aAdd( aHlpPor, 'alternativo para contato com o emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter extension of alternative phone' )
aAdd( aHlpEng, 'number to contact issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'telefono alternativo para contacto con' )
aAdd( aHlpSpa, 'el emisor.' )

PutHelp( "PGU3_RAMAL2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMAL2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone do' )
aAdd( aHlpPor, 'emitente para envio de fax.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's fax number." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono del' )
aAdd( aHlpSpa, 'emisor para envio de fax.' )

PutHelp( "PGU3_FAX   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FAX   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do ramal do fax do' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's fax number extension." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la extension del' )
aAdd( aHlpSpa, 'fax del emisor.' )

PutHelp( "PGU3_RAMALF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_RAMALF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Site do Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter issuer's website." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Sitio del Emisor.' )

PutHelp( "PGU3_WSITE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_WSITE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o emitente gera movimentos' )
aAdd( aHlpPor, 'de autônomos no sistema, quando' )
aAdd( aHlpPor, 'proprietário autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if issuer generates transfers of' )
aAdd( aHlpEng, 'autonomous in the system, in the event' )
aAdd( aHlpEng, 'of autonomous owner.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor genera movimientos' )
aAdd( aHlpSpa, 'de autonomos en el sistema, cuando sea' )
aAdd( aHlpSpa, 'propietario autonomo.' )

PutHelp( "PGU3_MVTERC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MVTERC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição na ANTT' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in ANTT in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'la ANTT cuando sea autonomo.' )

PutHelp( "PGU3_ANTT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ANTT  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da inscrição no INSS' )
aAdd( aHlpPor, 'quando autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform registration number in INSS in' )
aAdd( aHlpEng, 'the event of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la inscripcion en' )
aAdd( aHlpSpa, 'el INSS cuando sea autonomo.' )

PutHelp( "PGU3_INSS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_INSS  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de dependentes para' )
aAdd( aHlpPor, 'cálculo da dedução de IRRF quando' )
aAdd( aHlpPor, 'autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of dependants for' )
aAdd( aHlpEng, 'calculation of deduction of IRRF in case' )
aAdd( aHlpEng, 'of autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de dependientes para' )
aAdd( aHlpSpa, 'el calculo de la deduccion de IRRF' )
aAdd( aHlpSpa, 'cuando sea autonomo.' )

PutHelp( "PGU3_NRDEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NRDEP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente gera Frete' )
aAdd( aHlpPor, 'Combinado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer generates Combined' )
aAdd( aHlpEng, 'Freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor gera Flete' )
aAdd( aHlpSpa, 'Combinado.' )

PutHelp( "PGU3_FRCOMB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_FRCOMB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente é transportador' )
aAdd( aHlpPor, 'de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer is billing carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor es transportador' )
aAdd( aHlpSpa, 'de Facturacion.' )

PutHelp( "PGU3_CDEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CDEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Transportador de Faturamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of billing carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Transportador de Facturacion.' )

PutHelp( "PGU3_NMEMFT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_NMEMFT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Nr maximo de doctos carga' )
aAdd( aHlpPor, 'para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform maximum number of documents for' )
aAdd( aHlpEng, 'issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Nº maximo de doctos carga' )
aAdd( aHlpSpa, 'para el Emisor.' )

PutHelp( "PGU3_MAXDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_MAXDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Infomar se permite agrupar documentos de' )
aAdd( aHlpPor, 'carga para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it enables grouping of load' )
aAdd( aHlpEng, 'documents for Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Infomar si se permite agrupar documentos' )
aAdd( aHlpSpa, 'de carga para el Emisor.' )

PutHelp( "PGU3_AGRDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_AGRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a ação que deverá ser tomada' )
aAdd( aHlpPor, 'para ocorrencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter action that must be taken for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la accion que debe tomarse para' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGU3_ACOCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACOCO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite Pré-Fatura por Filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'Branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si emite Factura Previa por' )
aAdd( aHlpSpa, 'Sucursal.' )

PutHelp( "PGU3_PFFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFFIL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por UF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues Pre-Invoice per' )
aAdd( aHlpEng, 'State.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGU3_PFUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFUF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por' )
aAdd( aHlpPor, 'Classificação de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per' )
aAdd( aHlpEng, 'freight Classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Clasificacion de flete.' )

PutHelp( "PGU3_PFCLAS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCLAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se emite pré-fatura por Tipo de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it issues pre-invoice per type' )
aAdd( aHlpEng, 'of freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se emite factura previa por' )
aAdd( aHlpSpa, 'Tipo de flete.' )

PutHelp( "PGU3_PFTPFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFTPFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of normal type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Normal.' )

PutHelp( "PGU3_PFNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp Valor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of value component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp Valor.' )

PutHelp( "PGU3_PFCPVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPVL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Comp ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of ICMS component type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Comp ICMS.' )

PutHelp( "PGU3_PFCPIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFCPIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Devolução.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of return type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar los' )
aAdd( aHlpSpa, 'calculos del Tipo Devolucion.' )

PutHelp( "PGU3_PFDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFDEV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redispatch type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deban considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Redespacho.' )

PutHelp( "PGU3_PFREDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Reentrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of redelivery type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Reentrega.' )

PutHelp( "PGU3_PFREEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFREEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deve considerar cálculos do' )
aAdd( aHlpPor, 'Tipo Serviço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it must consider calculations' )
aAdd( aHlpEng, 'of service type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se deben considerar calculos' )
aAdd( aHlpSpa, 'del Tipo Servicio.' )

PutHelp( "PGU3_PFSERV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PFSERV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente exige entrega' )
aAdd( aHlpPor, 'obrigatória.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer required mandatory' )
aAdd( aHlpEng, 'delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor exige entrega' )
aAdd( aHlpSpa, 'obligatoria.' )

PutHelp( "PGU3_ENTOBR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ENTOBR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o sistema deverá calcular o' )
aAdd( aHlpPor, 'vencimento da pré-fatura para o' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if system must calculate maturity' )
aAdd( aHlpEng, 'of pre-invoice for issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el sistema debe calcular el' )
aAdd( aHlpSpa, 'vencimiento de la factura previa para el' )
aAdd( aHlpSpa, 'emisor.' )

PutHelp( "PGU3_CALCVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CALCVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo para vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter term for maturity.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo para vencimiento.' )

PutHelp( "PGU3_PRAZO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_PRAZO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tratamento para a Data de Vencimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Tratamento para a Data de Vencimento.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tratamiento para la Fecha de' )
aAdd( aHlpSpa, 'Vencimiento.' )

PutHelp( "PGU3_ACAOVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ACAOVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frequência Dia Base' )
aAdd( aHlpPor, 'ou Dia da Semana.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of frequency of Base Dar or' )
aAdd( aHlpEng, 'Week Day.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de frecuencia Dia Base' )
aAdd( aHlpSpa, 'o Dia de la Semana.' )

PutHelp( "PGU3_TPFREQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TPFREQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 1.' )

PutHelp( "PGU3_DBAS1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS1 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 2.' )

PutHelp( "PGU3_DBAS2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS2 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 3.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 3.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 3.' )

PutHelp( "PGU3_DBAS3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS3 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 4.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 4.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 4.' )

PutHelp( "PGU3_DBAS4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS4 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Dia Base 5.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Base Day 5.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Dia Base 5.' )

PutHelp( "PGU3_DBAS5 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_DBAS5 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Seguna-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Monday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Lunes.' )

PutHelp( "PGU3_SEGUN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEGUN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Terça-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Tuesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Martes.' )

PutHelp( "PGU3_TERCA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_TERCA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quarta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Wednesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Miercoles.' )

PutHelp( "PGU3_QUARTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUARTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Quinta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Thursday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Jueves.' )

PutHelp( "PGU3_QUINTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_QUINTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se considera a Sexta-Feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if it considers Friday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se considera el Viernes.' )

PutHelp( "PGU3_SEXTA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SEXTA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Emitente possui o regime' )
aAdd( aHlpPor, 'de ICMS Presumido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Issuer has presumed ICMS' )
aAdd( aHlpEng, 'regime.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Emisor tiene el regimen' )
aAdd( aHlpSpa, 'de ICMS Presumido.' )

PutHelp( "PGU3_ICMPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_ICMPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ICMS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ICMS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ICMS del Transportador' )

PutHelp( "PGU3_APUICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual é a forma de apuração do' )
aAdd( aHlpPor, 'ISS do Transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter which is the Carrier ISS' )
aAdd( aHlpEng, 'calculation method' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe cual es la forma de calculo del' )
aAdd( aHlpSpa, 'ISS del Transportador' )

PutHelp( "PGU3_APUISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_APUISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if calculation of ICMS of carrier' )
aAdd( aHlpEng, 'freight per tax replacement' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el calculo del ICMS del' )
aAdd( aHlpSpa, 'flete del transportador debe calcularse' )
aAdd( aHlpSpa, 'por sustitucion tributaria.' )

PutHelp( "PGU3_SBTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_SBTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o codigo ONU' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the issuer issues Knowledge of' )
aAdd( aHlpEng, 'Electronic Freight, when carrying' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el emisor, cuando es un' )
aAdd( aHlpSpa, 'transportador, emite Conocimiento de' )
aAdd( aHlpSpa, 'Flete Electronico.' )

PutHelp( "PGU3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CTE   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo Observação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field Note.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo Observacion.' )

PutHelp( "PGU3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Confirção automática da Pré-Fatura' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Confirmacion automatica de la factura' )
aAdd( aHlpSpa, 'previa' )

PutHelp( "PGU3_CAUTPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CAUTPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Caixa Postal EDI do' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter EDI mail box of Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Casilla de' )
aAdd( aHlpSpa, 'Correos EDI del Emisor.' )

PutHelp( "PGU3_CXEDI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU3_CXEDI " + CRLF

//
// Helps Tabela GU4
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do Motivo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of Reason of Occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del Motivo de la' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU4_CDMOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU4_CDMOT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do Motivo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of reason for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del Motivo de la' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU4_DSMOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU4_DSMOT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo da Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Currency Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Tipo de la Ocurrencia.' )

PutHelp( "PGU4_CDTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU4_CDTIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do Tipo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of reason for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del Tipo de' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU4_DSTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU4_DSTIPO" + CRLF

//
// Helps Tabela GU5
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do Tipo da Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Currency Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Tipo de Ocurrencia.' )

PutHelp( "PGU5_CDTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_CDTIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do Tipo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of reason for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del Tipo de' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU5_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_DESC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual será o evento para o tipo' )
aAdd( aHlpPor, 'da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter what event is for type of' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar cual sera el evento para el' )
aAdd( aHlpSpa, 'tipo de ocurrencia.' )

PutHelp( "PGU5_EVENTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_EVENTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se deverá realizar o Rateio do' )
aAdd( aHlpPor, 'Serviço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if Service Apportionment must be' )
aAdd( aHlpEng, 'performed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si se debe realizar el' )
aAdd( aHlpSpa, 'Prorrateo del Servicio.' )

PutHelp( "PGU5_RATPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_RATPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a ação deverá ser tomada' )
aAdd( aHlpPor, 'para o tipo da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter what action must be taken for' )
aAdd( aHlpEng, 'occurrence type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar que accion debe tomarse para el' )
aAdd( aHlpSpa, 'tipo de ocurrencia.' )

PutHelp( "PGU5_ACAODF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_ACAODF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo de cálculo o tipo' )
aAdd( aHlpPor, 'de ocorrência deverá gerar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform what type of calculation the' )
aAdd( aHlpEng, 'occurrence type must generate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar que tipo de calculo debe' )
aAdd( aHlpSpa, 'generar el tipo de ocurrencia.' )

PutHelp( "PGU5_TPCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_TPCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a situação para o tipo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status for type of Occurrence' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion para el tipo de' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU5_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o tipo de ocorrência deverá' )
aAdd( aHlpPor, 'cancelar o Documento de Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if type of occurrence must cancel' )
aAdd( aHlpEng, 'Load Document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el tipo de ocurrencia debe' )
aAdd( aHlpSpa, 'anular el Documento de Carga.' )

PutHelp( "PGU5_CANCDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU5_CANCDC" + CRLF

//
// Helps Tabela GU6
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do Motivo da Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of occurrence reason.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Motivo de Ocurrencia.' )

PutHelp( "PGU6_CDMOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU6_CDMOT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do Motivo da' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of reason for' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del Motivo de la' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGU6_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU6_DESC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o provocador da Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter causer of occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el provocador de la Ocurrencia.' )

PutHelp( "PGU6_PROVOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU6_PROVOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o Motivo irá permitir a' )
aAdd( aHlpPor, 'aprovação automatica da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if reason enables automatic' )
aAdd( aHlpEng, 'approval of occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el Motivo permitira la' )
aAdd( aHlpSpa, 'aprobacion automatica de la ocurrencia.' )

PutHelp( "PGU6_APRAUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU6_APRAUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do motivo da' )
aAdd( aHlpPor, 'ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the description of reason of' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del motivo de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGU6_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU6_SIT   " + CRLF

//
// Helps Tabela GU7
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying city in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la ciudad en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU7_NRCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_NRCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item do codigo ONU' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete name of city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre completo de la ciudad.' )

PutHelp( "PGU7_NMCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_NMCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of state where city is located.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del estado donde esta situada la' )
aAdd( aHlpSpa, 'ciudad.' )

PutHelp( "PGU7_CDUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_CDUF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying country.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el pais.' )

PutHelp( "PGU7_CDPAIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_CDPAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of country where city is located' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del pais donde esta situada la' )
aAdd( aHlpSpa, 'ciudad.' )

PutHelp( "PGU7_NMPAIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_NMPAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'City acronym' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sigla de la ciudad.' )

PutHelp( "PGU7_SIGLA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_SIGLA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate if value of SUFRAMA is' )
aAdd( aHlpEng, 'calculated based on the table for this' )
aAdd( aHlpEng, 'city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor de la tasa SUFRAMA se' )
aAdd( aHlpSpa, 'calcula con base en la tabla para esta' )
aAdd( aHlpSpa, 'ciudad.' )

PutHelp( "PGU7_SUFRAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_SUFRAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of postal code that starts the' )
aAdd( aHlpEng, 'range of valid postal codes for the' )
aAdd( aHlpEng, 'city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de CP que inicia el rango de CP' )
aAdd( aHlpSpa, 'valido para la ciudad.' )

PutHelp( "PGU7_CEPINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_CEPINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of postal code that ends the range' )
aAdd( aHlpEng, 'of valid postal codes for the city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de CP que finaliza el rango de CP' )
aAdd( aHlpSpa, 'valido para la ciudad.' )

PutHelp( "PGU7_CEPFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_CEPFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'O produto está bloqueado para inventário' )
aAdd( aHlpPor, 'nesta data, portanto não pode ser' )
aAdd( aHlpPor, 'movimentado.' )
aHlpEng := {}
aAdd( aHlpEng, 'The product is blocked for inventory in' )
aAdd( aHlpEng, 'this date. Therefore, it cannot be' )
aAdd( aHlpEng, 'moved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'El producto esta bloqueado para' )
aAdd( aHlpSpa, 'inventario en esta fecha, por lo tanto' )
aAdd( aHlpSpa, 'no puede moverse.' )

PutHelp( "PGU7_PCISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_PCISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'A movimentação será efetuada se estiver' )
aAdd( aHlpPor, 'fora da data em que o produto está sendo' )
aAdd( aHlpPor, 'inventariado.' )
aHlpEng := {}
aAdd( aHlpEng, 'The movement will be performed if it is' )
aAdd( aHlpEng, 'out of date when product is being' )
aAdd( aHlpEng, 'inventoried.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'El movimiento se realizara si esta fuera' )
aAdd( aHlpSpa, 'de la fecha en la cual se esta' )
aAdd( aHlpSpa, 'inventariando el producto.' )

PutHelp( "PGU7_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU7_SIT   " + CRLF

//
// Helps Tabela GU8
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the unique identification of the' )
aAdd( aHlpEng, 'vehicle in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la identificación unica del' )
aAdd( aHlpSpa, 'vehiculo en el sistema' )

PutHelp( "PGU8_CDVEIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_CDVEIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the code of vehicle type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de vehiculo.' )

PutHelp( "PGU8_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate the vehicle license plate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la matricula del vehiculo.' )

PutHelp( "PGU8_PLACA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_PLACA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the state of license plate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Estado/Provincia/Region de' )
aAdd( aHlpSpa, 'la matricula.' )

PutHelp( "PGU8_UFPLAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_UFPLAC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the issuer code of carrier or' )
aAdd( aHlpEng, 'branch with which the vehicle is' )
aAdd( aHlpEng, 'associated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de emisor del' )
aAdd( aHlpSpa, 'transportador o sucursal a la cual esta' )
aAdd( aHlpSpa, 'vinculada el vehiculo.' )

PutHelp( "PGU8_CDPROP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_CDPROP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código de retenção do IVA /' )
aAdd( aHlpPor, 'IR, para cada percentual no cálculo do' )
aAdd( aHlpPor, 'imposto.' )
aHlpEng := {}
aAdd( aHlpEng, "Name of issuer that is vehicle's owner." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor propietario del' )
aAdd( aHlpSpa, 'vehiculo.' )

PutHelp( "PGU8_NMPROP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_NMPROP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the ownership relation of vehicle' )
aAdd( aHlpEng, 'with shipper.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la relacion de propiedad del' )
aAdd( aHlpSpa, 'vehiculo con el embarcador.' )

PutHelp( "PGU8_TPPROP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_TPPROP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform type of access granted to vehicle' )
aAdd( aHlpEng, 'according to shipper policy.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de acceso concedido al' )
aAdd( aHlpSpa, 'vehiculo de acuerdo con la política del' )
aAdd( aHlpSpa, 'embarcador.' )

PutHelp( "PGU8_TPACES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_TPACES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform status of the vehicle in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del vehiculo en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU8_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o País de Origem.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of reason for status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del motivo para la' )
aAdd( aHlpSpa, 'situacion.' )

PutHelp( "PGU8_DSSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_DSSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of vehicle registration in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del registro del vehiculo en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGU8_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o veículo assumiu a Situação' )
aAdd( aHlpPor, 'atual.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date which the vehicle has its current' )
aAdd( aHlpEng, 'status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que el vehiculo presento la' )
aAdd( aHlpSpa, 'Situacion actual.' )

PutHelp( "PGU8_DTSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_DTSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a altura do veículo em metros.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the vehicle height in meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la altura del vehiculo en' )
aAdd( aHlpSpa, 'metros.' )

PutHelp( "PGU8_ALTUR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_ALTUR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a largura do veículo em metros.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the vehicle width in meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el ancho del vehiculo en metros.' )

PutHelp( "PGU8_LARGUR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_LARGUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o comprimento do veículo em' )
aAdd( aHlpPor, 'metros.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the vehicle length in meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el largo del vehiculo en metros.' )

PutHelp( "PGU8_COMPRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_COMPRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a capacidade útil do veículo em' )
aAdd( aHlpPor, 'metros cúbicos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the vehicle useful capacity in' )
aAdd( aHlpEng, 'cubic meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la capacidad util del vehiculo' )
aAdd( aHlpSpa, 'en metros cubicos.' )

PutHelp( "PGU8_VOLUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_VOLUT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a capacidade útil de carga do' )
aAdd( aHlpPor, 'veículo em quilogramas.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the vehicle useful capacity in' )
aAdd( aHlpEng, 'kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la capacidad util de carga del' )
aAdd( aHlpSpa, 'vehiculo en kilos.' )

PutHelp( "PGU8_CARGUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_CARGUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Register any relevant information about' )
aAdd( aHlpEng, 'the vehicle.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Registrar cualquier informacion que sea' )
aAdd( aHlpSpa, 'relevante sobre el vehiculo.' )

PutHelp( "PGU8_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU8_OBS   " + CRLF

//
// Helps Tabela GU9
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la tienda.' )

PutHelp( "PGU9_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_NRREG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la tienda.' )

PutHelp( "PGU9_NMREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_NMREG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of region state. The region may' )
aAdd( aHlpEng, 'have cities of other states.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del estado donde esta situada la' )
aAdd( aHlpSpa, 'region. La region puede tener ciudades' )
aAdd( aHlpSpa, 'de otros estados.' )

PutHelp( "PGU9_CDUF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_CDUF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se a data do recibo deverá ser' )
aAdd( aHlpPor, 'antecipada para o primeiro dia útil caso' )
aAdd( aHlpPor, 'recaia em feriado  ou dia não útil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform whether the receipt date must be' )
aAdd( aHlpEng, 'anticipated to the first business day in' )
aAdd( aHlpEng, 'case it is a holiday or non-business' )
aAdd( aHlpEng, 'day.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si la fecha del recibo debe' )
aAdd( aHlpSpa, 'anticiparse para el primer dia habil si' )
aAdd( aHlpSpa, 'cae en feriado  o en dia no habil.' )

PutHelp( "PGU9_CDPAIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_CDPAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nome do país informado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Display the name of the informed' )
aAdd( aHlpEng, 'country.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta el nombre del pais informado.' )

PutHelp( "PGU9_NMPAIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_NMPAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a versão EAN (European Article' )
aAdd( aHlpPor, 'Numbering) do codigo de barras utilizado' )
aAdd( aHlpPor, 'no produto, esta informação será' )
aAdd( aHlpPor, 'utilizada para o layout do registro' )
aAdd( aHlpPor, '88EAN do SINTEGRA MG. Exemplo de versões' )
aAdd( aHlpPor, 'do codigo EAN (08, 12, 13 ou 14).' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the EAN version (European Article' )
aAdd( aHlpEng, 'Numbering) of bar code used in the' )
aAdd( aHlpEng, 'product. This information is used for' )
aAdd( aHlpEng, 'the layout of record 88EAN in SINTEGRA' )
aAdd( aHlpEng, 'MG. Example of versions of code EAN (08,' )
aAdd( aHlpEng, '12, 13 or 14).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la version EAN (European Article' )
aAdd( aHlpSpa, 'Numbering) del codigo de barras' )
aAdd( aHlpSpa, 'utilizado en el producto, esta' )
aAdd( aHlpSpa, 'informacion se utilizara para el layout' )
aAdd( aHlpSpa, 'del registro 88EAN del SINTEGRA MG.' )
aAdd( aHlpSpa, 'Ejemplo de versiones del codigo EAN (08,' )
aAdd( aHlpSpa, '12, 13 o 14).' )

PutHelp( "PGU9_SIGLA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_SIGLA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if region comprises other' )
aAdd( aHlpEng, 'cities of the state, when compared to' )
aAdd( aHlpEng, 'other regions in the same freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la region abarca las otras' )
aAdd( aHlpSpa, 'ciudades del estado, cuando confrontada' )
aAdd( aHlpSpa, 'con otras regiones dentro de una misma' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGU9_DEMCID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_DEMCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates region enabled to be used in' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la region esta habilitada para' )
aAdd( aHlpSpa, 'uso en el sistema.' )

PutHelp( "PGU9_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GU9_SIT   " + CRLF

//
// Helps Tabela GUA
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies region in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la region en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGUA_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUA_NRREG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o número da cidade.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the city number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el numero de la ciudad.' )

PutHelp( "PGUA_NRCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUA_NRCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da cidade informada por intermédio' )
aAdd( aHlpPor, 'do campo número da cidade.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of the city informed by the city' )
aAdd( aHlpEng, 'number field.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la ciudad informada por' )
aAdd( aHlpSpa, 'intermedio del campo numero de la' )
aAdd( aHlpSpa, 'ciudad.' )

PutHelp( "PGUA_NMCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUA_NMCID " + CRLF

//
// Helps Tabela GUB
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a Loja.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform code that identifies freight' )
aAdd( aHlpEng, 'classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo que identifica la' )
aAdd( aHlpSpa, 'clasificacion de flete.' )

PutHelp( "PGUB_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUB_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descriçao da classificação de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform description of freight' )
aAdd( aHlpEng, 'classification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion de la' )
aAdd( aHlpSpa, 'clasificacion de flete.' )

PutHelp( "PGUB_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUB_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situaçao da classificaçao de' )
aAdd( aHlpPor, 'frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform status of freight classification' )
aAdd( aHlpEng, 'in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion de la' )
aAdd( aHlpSpa, 'clasificacion de flete en el sistema.' )

PutHelp( "PGUB_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUB_SIT   " + CRLF

//
// Helps Tabela GUC
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta relacionada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUC_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGUC_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGUC_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Freight Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGUC_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUC_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUC_CDFXTV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_CDFXTV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a rota na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying route in freight' )
aAdd( aHlpEng, 'negotiation table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ruta en la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGUC_NRROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_NRROTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o componente de' )
aAdd( aHlpPor, 'frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying component of freight in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el componente de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGUC_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, cliente, ao qual' )
aAdd( aHlpPor, 'está associado o componente da tabela de' )
aAdd( aHlpPor, 'frete com valores diferenciados.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, customer, to which' )
aAdd( aHlpEng, 'freight table component with different' )
aAdd( aHlpEng, 'values is associated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, cliente, al cual esta' )
aAdd( aHlpSpa, 'asociado el componente de la tabla de' )
aAdd( aHlpSpa, 'flete con valores especiales.' )

PutHelp( "PGUC_EMICOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_EMICOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor cobrado independente da quantidade' )
aAdd( aHlpPor, 'transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value charged regardless of amount' )
aAdd( aHlpEng, 'carried.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor cobrado independientemente de la' )
aAdd( aHlpSpa, 'cantidad transportada.' )

PutHelp( "PGUC_VLFIXN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLFIXN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual a ser aplicado sobre a' )
aAdd( aHlpPor, 'quantidade transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage to be applied over carrier' )
aAdd( aHlpEng, 'amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje que se aplicara sobre la' )
aAdd( aHlpSpa, 'cantidad transportada.' )

PutHelp( "PGUC_PCNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_PCNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete que será multiplicado' )
aAdd( aHlpPor, 'pela quantidade transportada ou pela' )
aAdd( aHlpPor, 'quantidade de frações.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight value to be multiplied by' )
aAdd( aHlpEng, 'carrier amount or amount of fractions.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete que se multiplicara por' )
aAdd( aHlpSpa, 'la cantidad transportada o por la' )
aAdd( aHlpSpa, 'cantidad de fracciones.' )

PutHelp( "PGUC_VLUNIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLUNIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que define o tamanho da fração' )
aAdd( aHlpPor, 'pela qual a quantidade total' )
aAdd( aHlpPor, 'transportada será dividida, chegando-se' )
aAdd( aHlpPor, 'a quantidade de frações.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value defining size of fraction by which' )
aAdd( aHlpEng, 'total amount carried is divided,' )
aAdd( aHlpEng, 'reaching amount of fractions.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que define el tamano de la' )
aAdd( aHlpSpa, 'fraccion por la cual la cantidad total' )
aAdd( aHlpSpa, 'transportada se dividira, llegandose a' )
aAdd( aHlpSpa, 'la cantidad de fracciones.' )

PutHelp( "PGUC_VLFRAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLFRAC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete mínimo que será cobrado' )
aAdd( aHlpPor, 'que será cobrado para este componente,' )
aAdd( aHlpPor, 'caso a soma do valor fixo com o' )
aAdd( aHlpPor, 'percentual e o valor unitário seja' )
aAdd( aHlpPor, 'menor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Minimum freight value to be charged by' )
aAdd( aHlpEng, 'this component, if the sum of fixed' )
aAdd( aHlpEng, 'value with percentage and unit value is' )
aAdd( aHlpEng, 'lower.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete minimo que se cobrara' )
aAdd( aHlpSpa, 'para este componente, si la suma del' )
aAdd( aHlpSpa, 'valor fijo con el porcentaje y el valor' )
aAdd( aHlpSpa, 'unitario fuera menor.' )

PutHelp( "PGUC_VLMINN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLMINN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual aplicado sobre a quantidade' )
aAdd( aHlpPor, 'transportada que define o limite até o' )
aAdd( aHlpPor, 'qual é aplicada a tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage applied on amount carried' )
aAdd( aHlpEng, 'defining limit until regular fee is' )
aAdd( aHlpEng, 'applied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje aplicado sobre la cantidad' )
aAdd( aHlpSpa, 'transportada que define ek limite hasta' )
aAdd( aHlpSpa, 'el cual se aplica la tarifa normal.' )

PutHelp( "PGUC_PCLIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_PCLIM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que define a quantidade' )
aAdd( aHlpPor, 'transportada limite até a qual é' )
aAdd( aHlpPor, 'aplicada a tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value defining limit amount carried to' )
aAdd( aHlpEng, 'which regular fee is applied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que define la cantidad' )
aAdd( aHlpSpa, 'transportada limite hasta la cual se' )
aAdd( aHlpSpa, 'aplica la tarifa normal.' )

PutHelp( "PGUC_VLLIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLLIM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor cobrado independente da quantidade' )
aAdd( aHlpPor, 'transportada, quando esta excede o valor' )
aAdd( aHlpPor, 'ou o percentual limites da tarifa' )
aAdd( aHlpPor, 'normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value charged regardless of amount' )
aAdd( aHlpEng, 'carried, when it exceeds limit value or' )
aAdd( aHlpEng, 'percentage of regular fee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor cobrado independientemente de la' )
aAdd( aHlpSpa, 'cantidad transportada, cuando esta' )
aAdd( aHlpSpa, 'excede el valor o el porcentaje limite' )
aAdd( aHlpSpa, 'de la tarifa normal.' )

PutHelp( "PGUC_VLFIXE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLFIXE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual a ser aplicado sobre a' )
aAdd( aHlpPor, 'quantidade transportada, quando esta' )
aAdd( aHlpPor, 'excede os limites para a tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage to be applied over carried' )
aAdd( aHlpEng, 'amount, when it exceeds limits for' )
aAdd( aHlpEng, 'regular fee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje que se aplicara sobre la' )
aAdd( aHlpSpa, 'cantidad transportada, cuando esta' )
aAdd( aHlpSpa, 'excede los limites para la tarifa' )
aAdd( aHlpSpa, 'normal.' )

PutHelp( "PGUC_PCEXTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_PCEXTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete que será multiplicado' )
aAdd( aHlpPor, 'pela quantidade transportada ou pela' )
aAdd( aHlpPor, 'quantidade de frações, quando se excede' )
aAdd( aHlpPor, 'os limites da tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight value to be multiplied by' )
aAdd( aHlpEng, 'carried amount or fraction amount when' )
aAdd( aHlpEng, 'regular fee limits are exceeded.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete que se multiplicara por' )
aAdd( aHlpSpa, 'la cantidad transportada o por la' )
aAdd( aHlpSpa, 'cantidad de fracciones, cuando se excede' )
aAdd( aHlpSpa, 'los limites de la tarifa normal.' )

PutHelp( "PGUC_VLUNIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_VLUNIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica de que forma será calculado o' )
aAdd( aHlpPor, 'frete sobre a quantidade transportada' )
aAdd( aHlpPor, 'que excede os valores limites da tarifa' )
aAdd( aHlpPor, 'normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates the way that freight is' )
aAdd( aHlpEng, 'calculated on the carried amount' )
aAdd( aHlpEng, 'exceeding regular fee limits.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica de que forma se calculara el' )
aAdd( aHlpSpa, 'flete sobre la cantidad transportada que' )
aAdd( aHlpSpa, 'excede los valores limites de la tarifa' )
aAdd( aHlpSpa, 'normal.' )

PutHelp( "PGUC_CALCEX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUC_CALCEX" + CRLF

//
// Helps Tabela GUD
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da Unidade de Medida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of unit of measurement' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Unidad de Medida.' )

PutHelp( "PGUD_UNIMED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUD_UNIMED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Atributo de Cálculo para a Unidade de' )
aAdd( aHlpPor, 'Medida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Attribute of Calculation for Measurement' )
aAdd( aHlpEng, 'Unit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Atributo de Calculo para la Unidad de' )
aAdd( aHlpSpa, 'Medida.' )

PutHelp( "PGUD_ATRCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUD_ATRCAL" + CRLF

//
// Helps Tabela GUE
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo da conta contabil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la cuenta contable.' )

PutHelp( "PGUE_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUE_CTACTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUE_TITULO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUE_TITULO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação da Conta Contabil' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la cuenta contable' )

PutHelp( "PGUE_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUE_SIT   " + CRLF

//
// Helps Tabela GUF
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (código, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP1.' )

PutHelp( "PGUF_GRP1  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP1  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP2' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP2.' )

PutHelp( "PGUF_GRP2  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP2  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP3' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP3.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP3.' )

PutHelp( "PGUF_GRP3  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP3  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP4.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP4.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (código, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP4.' )

PutHelp( "PGUF_GRP4  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP4  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP5.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP5.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP5.' )

PutHelp( "PGUF_GRP5  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP5  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP6.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP6.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP6.' )

PutHelp( "PGUF_GRP6  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP6  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP7.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP7.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este relacionado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP7.' )

PutHelp( "PGUF_GRP7  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_GRP7  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se as contas contábeis serão' )
aAdd( aHlpPor, 'utilizadas para provisão e realização' )
aAdd( aHlpPor, 'das despesas de frete, ou somente para' )
aAdd( aHlpPor, 'realização.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if ledger accounts will be' )
aAdd( aHlpEng, 'used for provision and registration of' )
aAdd( aHlpEng, 'freight expenses, or registration only.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si las cuentas contables se' )
aAdd( aHlpSpa, 'utilizaran para provision y realizacion' )
aAdd( aHlpSpa, 'de los gastos de flete, o solo para' )
aAdd( aHlpSpa, 'realizacion.' )

PutHelp( "PGUF_USO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_USO   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para débito da despesa' )
aAdd( aHlpPor, 'com frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for debit of expense with' )
aAdd( aHlpEng, 'freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para debito de gasto con' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGUF_CTFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_CTFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta' )
aHlpEng := {}
aAdd( aHlpEng, 'Account description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Cuenta.' )

PutHelp( "PGUF_DSCTFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_DSCTFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para débito da despesa' )
aAdd( aHlpPor, 'com INSS, parte empresa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for debit of expense with' )
aAdd( aHlpEng, 'INSS, company part.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para debito del gasto' )
aAdd( aHlpSpa, 'con INSS, parte empresa.' )

PutHelp( "PGUF_CTINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_CTINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta' )
aHlpEng := {}
aAdd( aHlpEng, 'Account description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Cuenta.' )

PutHelp( "PGUF_DSCTIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_DSCTIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for COFINS credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de COFINS.' )

PutHelp( "PGUF_CTCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_CTCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta' )
aHlpEng := {}
aAdd( aHlpEng, 'Account description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Cuenta.' )

PutHelp( "PGUF_DSCTCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_DSCTCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for ICMS credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de ICMS.' )

PutHelp( "PGUF_CTICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_CTICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta' )
aHlpEng := {}
aAdd( aHlpEng, 'Account description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Cuenta.' )

PutHelp( "PGUF_DSCTIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_DSCTIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de PIS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for PIS credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de PIS.' )

PutHelp( "PGUF_CTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_CTPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta' )
aHlpEng := {}
aAdd( aHlpEng, 'Account description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Cuenta.' )

PutHelp( "PGUF_DSCTPI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUF_DSCTPI" + CRLF

//
// Helps Tabela GUG
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar um identificador para o' )
aAdd( aHlpPor, 'unitizador no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier for the unitizer in' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un identificador para el' )
aAdd( aHlpSpa, 'unitizador en el sistema.' )

PutHelp( "PGUG_CDUNIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_CDUNIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar uma descriçao para o unitizador' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform a description for the unitizer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar una descripcion para el' )
aAdd( aHlpSpa, 'unitizador.' )

PutHelp( "PGUG_DSUNIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_DSUNIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso do unitizador, quando' )
aAdd( aHlpPor, 'vazio, em quilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the unitizer weight, when empty,' )
aAdd( aHlpEng, 'in kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el peso del unitizador, cuando' )
aAdd( aHlpSpa, 'vacio, en kilogramos.' )

PutHelp( "PGUG_TARA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_TARA  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o volume do unitizador em' )
aAdd( aHlpPor, 'metros cúbicos' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the volume of unitizer in cubic' )
aAdd( aHlpEng, 'meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el volumen del unitizador en' )
aAdd( aHlpSpa, 'metros cubicos.' )

PutHelp( "PGUG_VOLUME", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_VOLUME" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o espaço que o unitizador ocupa' )
aAdd( aHlpPor, 'em metros cúbicos' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the space occupied by the' )
aAdd( aHlpEng, 'unitizer in cubic meters.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el espacio que el unitizador' )
aAdd( aHlpSpa, 'ocupa en metros cubicos.' )

PutHelp( "PGUG_VOLOCU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_VOLOCU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do unitizador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of unitizer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del unitizador.' )

PutHelp( "PGUG_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUG_SIT   " + CRLF

//
// Helps Tabela GUH
//
aHlpPor := {}
aAdd( aHlpPor, 'FILIAL DO SISTEMA' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'SUCURSAL DEL SISTEMA' )

PutHelp( "PGUH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Centro de custo.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Centro de costo.' )

PutHelp( "PGUH_CCUSTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUH_CCUSTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Centro de Custo.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del centro de costo.' )

PutHelp( "PGUH_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUH_DESC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Centro de Custo' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del centro de costo' )

PutHelp( "PGUH_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUH_SIT   " + CRLF

//
// Helps Tabela GUI
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de Inicio de Validade da' )
aAdd( aHlpPor, 'faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter beginning date of range maturity.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha inicial de Validez del' )
aAdd( aHlpSpa, 'rango.' )

PutHelp( "PGUI_INIVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_INIVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia.' )

PutHelp( "PGUI_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a Base de Cálculo Inicial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter initial calculation base.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la Base de Calculo Inicial.' )

PutHelp( "PGUI_BAIRIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_BAIRIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a Base de Cálculo Final.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter final calculation base.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la Base de Calculo Final.' )

PutHelp( "PGUI_BAIRFN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_BAIRFN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor de dedução do IR.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter IR deduction value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de deduccion del IR.' )

PutHelp( "PGUI_VLDEDZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_VLDEDZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a Aliquota do Imposto.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter tax rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la Alicuota del Impuesto.' )

PutHelp( "PGUI_PCALIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUI_PCALIR" + CRLF

//
// Helps Tabela GUJ
//
aHlpPor := {}
aAdd( aHlpPor, 'filial do sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema.' )

PutHelp( "PGUJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da tabela do dicionário' )
aAdd( aHlpPor, 'de dados da qual será informado o campo' )
aAdd( aHlpPor, 'que servirá de critério para o filtro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the name of data dictionary table' )
aAdd( aHlpEng, 'whose field to be informed will be the' )
aAdd( aHlpEng, 'base for the filter criterion.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre de la tabla del' )
aAdd( aHlpSpa, 'diccionario de datos desde donde se' )
aAdd( aHlpSpa, 'extraera el campo que servira de' )
aAdd( aHlpSpa, 'criterio para el filtro.' )

PutHelp( "PGUJ_TABELA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUJ_TABELA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo que será filtrado' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo que se filtrara.' )

PutHelp( "PGUJ_CAMPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUJ_CAMPO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'valor do campo a ser filtrado' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del campo que se filtrara.' )

PutHelp( "PGUJ_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUJ_VALOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Ação a ser tomada' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Accion que se tomara.' )

PutHelp( "PGUJ_ACAO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUJ_ACAO  " + CRLF

//
// Helps Tabela GUK
//
aHlpPor := {}
aAdd( aHlpPor, 'FILIAL DO SISTEMA' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'SUCURSAL DEL SISTEMA.' )

PutHelp( "PGUK_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUK_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'ITEM DO EMBARCADOR' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'ITEM DEL EMBARCADOR.' )

PutHelp( "PGUK_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUK_ITEM  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Item Description' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del item' )

PutHelp( "PGUK_DSITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUK_DSITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'classificação de frete' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion de flete.' )

PutHelp( "PGUK_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUK_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'tipo tributação item' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo tributacion item.' )

PutHelp( "PGUK_TPITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUK_TPITEM" + CRLF

//
// Helps Tabela GUL
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a região no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies region in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la region en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGUL_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUL_NRREG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código de CEP que inicia a faixa de CEPs' )
aAdd( aHlpPor, 'válidos para a região.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of postal code that starts the' )
aAdd( aHlpEng, 'range of valid postal codes for the' )
aAdd( aHlpEng, 'region.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de CP que inicia el rango de CP' )
aAdd( aHlpSpa, 'validos para la region.' )

PutHelp( "PGUL_CEPINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUL_CEPINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código de CEP que finaliza a faixa de' )
aAdd( aHlpPor, 'CEPs válidos para a região.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of postal code that ends the range' )
aAdd( aHlpEng, 'of valid postal codes for the region.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de CP que finaliza el rango de CP' )
aAdd( aHlpSpa, 'validos para la region.' )

PutHelp( "PGUL_CEPFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUL_CEPFIM" + CRLF

//
// Helps Tabela GUM
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PGUM_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUM_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Centro de custo' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Centro de costo' )

PutHelp( "PGUM_CCUSTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUM_CCUSTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable' )

PutHelp( "PGUM_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUM_CTACTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'GUM_DSCTCB' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'GUM_DSCTCB' )

PutHelp( "PGUM_DSCTCB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUM_DSCTCB" + CRLF

//
// Helps Tabela GUP
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição da tabela de IR.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of IR table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion de la tabla de' )
aAdd( aHlpSpa, 'IR.' )

PutHelp( "PGUP_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUP_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de inicio de validade da' )
aAdd( aHlpPor, 'tabela de IR.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter initial due date of IR table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha inicial de validez de' )
aAdd( aHlpSpa, 'la tabla de IR.' )

PutHelp( "PGUP_INIVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUP_INIVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data final de validade da' )
aAdd( aHlpPor, 'tabela de IR.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter final due date of IR table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha final de validez de la' )
aAdd( aHlpSpa, 'tabla de IR.' )

PutHelp( "PGUP_FINVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUP_FINVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor de dedução por' )
aAdd( aHlpPor, 'dependente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter deduction value per dependant.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de deduccion por' )
aAdd( aHlpSpa, 'dependiente.' )

PutHelp( "PGUP_VLDEP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUP_VLDEP " + CRLF

//
// Helps Tabela GUQ
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de item' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the code of item type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de item.' )

PutHelp( "PGUQ_TPITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUQ_TPITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar uma descriçao para o tipo de' )
aAdd( aHlpPor, 'item' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform a description for the item type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar una descripcion para el tipo de' )
aAdd( aHlpSpa, 'item.' )

PutHelp( "PGUQ_DSTPIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUQ_DSTPIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situaçao do tipo de item no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the status of item type in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del tipo de item' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGUQ_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUQ_SIT   " + CRLF

//
// Helps Tabela GUR
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Unidade de' )
aAdd( aHlpPor, 'Federação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of federation unit' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGUR_UF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_UF    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a prioridade de utilização da' )
aAdd( aHlpPor, 'Exceção, em relação às outras Exceções' )
aAdd( aHlpPor, 'Tributárias da UF. A menor prioridade' )
aAdd( aHlpPor, 'prevalece sobre as maiores.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the Exemption use priority, in' )
aAdd( aHlpEng, 'relation to the other State Tax' )
aAdd( aHlpEng, 'Exemptions.The lower the number, the' )
aAdd( aHlpEng, 'higher the priority.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la prioridad de utilizacion de' )
aAdd( aHlpSpa, 'la Excepcion, en relacion con las otras' )
aAdd( aHlpSpa, 'Excepciones Tributarias del Est/Munic.' )
aAdd( aHlpSpa, 'La prioridad menor prevalece sobre las' )
aAdd( aHlpSpa, 'mayores.' )

PutHelp( "PGUR_PRIOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_PRIOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a Unidade de Federaçao de' )
aAdd( aHlpPor, 'Origem ou * para quaisquer Unidade de' )
aAdd( aHlpPor, 'Federaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform origin state of * for any state.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Estado/Provincia/Region de' )
aAdd( aHlpSpa, 'Origen o * para cualquier' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGUR_UFORIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_UFORIG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a Unidade de Federaçao de' )
aAdd( aHlpPor, 'Destino ou * para quaisquer Unidade de' )
aAdd( aHlpPor, 'Federaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter federation unit of destination or' )
aAdd( aHlpEng, '* for any Federation Unit' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la Unidad de Federacion de' )
aAdd( aHlpSpa, 'Destino o * para cualquier' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGUR_UFDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_UFDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do Item.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of item.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo del Item.' )

PutHelp( "PGUR_TPITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TPITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o código do Tipo de Operação da' )
aAdd( aHlpPor, 'exceção de tributação ou * (asterisco)' )
aAdd( aHlpPor, 'para que a exceção seja considerada para' )
aAdd( aHlpPor, 'quaisquer Tipos de Operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the Operation Code of the tax' )
aAdd( aHlpEng, 'exception or * (asterisk) for the' )
aAdd( aHlpEng, 'exception to be considered for every' )
aAdd( aHlpEng, 'Operation Type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el codigo del Tipo de Operacion' )
aAdd( aHlpSpa, 'excepcion de tributacion o * (asterisco)' )
aAdd( aHlpSpa, 'para que la excepcion sea considerada' )
aAdd( aHlpSpa, 'para cualquier Tipo de Operacion.' )

PutHelp( "PGUR_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de classificaçao de' )
aAdd( aHlpPor, 'frete da exceçao ou "*" para todas' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the freight classification type' )
aAdd( aHlpEng, 'of exception or "*" for all.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de clasificacion de' )
aAdd( aHlpSpa, 'flete de la excepcion o "*" para todas.' )

PutHelp( "PGUR_TPCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TPCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o transportador é' )
aAdd( aHlpPor, 'contribuinte de ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate whether the carrier is an ICMS' )
aAdd( aHlpEng, 'taxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el transportador es' )
aAdd( aHlpSpa, 'contribuyente de ICMS.' )

PutHelp( "PGUR_TRIBT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRIBT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o regime tributário do' )
aAdd( aHlpPor, 'Transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter tax system of the Carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el regimen tributario del' )
aAdd( aHlpSpa, 'Transportador.' )

PutHelp( "PGUR_TRTRAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRTRAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o remetente é contribuinte' )
aAdd( aHlpPor, 'de ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the sender is ICMS taxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el remitente es' )
aAdd( aHlpSpa, 'contribuyente de ICMS.' )

PutHelp( "PGUR_TRIBR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRIBR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o regime tributário do' )
aAdd( aHlpPor, 'Remetente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter tax regime of Sender.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el regimen tributario del' )
aAdd( aHlpSpa, 'Remitente.' )

PutHelp( "PGUR_TRREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o destinatário é' )
aAdd( aHlpPor, 'contribuinte de ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the recipient is ICMS' )
aAdd( aHlpEng, 'taxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el destinatario es' )
aAdd( aHlpSpa, 'contribuyente de ICMS.' )

PutHelp( "PGUR_TRIBD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRIBD " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Regime tributário do' )
aAdd( aHlpPor, 'Destinatário.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter tax regime of Recipient.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Regimen tributario del' )
aAdd( aHlpSpa, 'Destinatario.' )

PutHelp( "PGUR_TRDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TRDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indicar qual o tipo do Uso da excessão' )
aAdd( aHlpPor, 'de tributação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate type of use of taxation' )
aAdd( aHlpEng, 'exception.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indicar el tipo de Uso de la excepcion' )
aAdd( aHlpSpa, 'de tributacion.' )

PutHelp( "PGUR_USO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_USO   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar de deverá ser considerado o' )
aAdd( aHlpPor, 'ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if ICMS must be configured.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si debe considerarse el ICMS.' )

PutHelp( "PGUR_CICMS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_CICMS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo de tributaçao deve' )
aAdd( aHlpPor, 'ser atribuído nesta exceçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the taxation type to be' )
aAdd( aHlpEng, 'attributed to this exception.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de tributacion que debe' )
aAdd( aHlpSpa, 'atribuirse en esta excepcion.' )

PutHelp( "PGUR_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a alíquota de ICMS atribuída' )
aAdd( aHlpPor, 'pos esta exceção' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform ICMS rate attributed to this' )
aAdd( aHlpEng, 'exception.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la alicuota de ICMS atribuida' )
aAdd( aHlpSpa, 'por esta excepcion.' )

PutHelp( "PGUR_PCICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_PCICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de Redução da base de cálculo' )
aAdd( aHlpPor, 'de ICMS.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de Reduccion de base de' )
aAdd( aHlpSpa, 'calculos de ICMS.' )

PutHelp( "PGUR_PCREIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUR_PCREIC" + CRLF

//
// Helps Tabela GUS
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da filial cujas contas associadas' )
aAdd( aHlpPor, 'serão consideradas na contabilização do' )
aAdd( aHlpPor, 'frete (provisao e realizacao).' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of branch whose associated accounts' )
aAdd( aHlpEng, 'will be considered in freight accounting' )
aAdd( aHlpEng, '(provision and accomplishment).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la sucursall cuyas cuentas' )
aAdd( aHlpSpa, 'vinculadas se consideraran en la' )
aAdd( aHlpSpa, 'contabilidad del flete (provision y' )
aAdd( aHlpSpa, 'realizacion).' )

PutHelp( "PGUS_FILCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_FILCTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil transitória de ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS suspense ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable transitoria de ICMS.' )

PutHelp( "PGUS_CTTRIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTTRIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTTI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTTI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil transitória de PIS.' )
aHlpEng := {}
aAdd( aHlpEng, 'PIS suspense ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable transitoria de PIS.' )

PutHelp( "PGUS_CTTRPI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTTRPI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTTP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTTP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil transitória de COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'COFINS suspense ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable transitoria de COFINS.' )

PutHelp( "PGUS_CTTRCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTTRCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTTC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTTC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para débito de ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for ICMS debit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para debito de ICMS.' )

PutHelp( "PGUS_CTICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o centro de custo' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el centro de costo' )

PutHelp( "PGUS_CCICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CCICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do centro de custo' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del centro de costo' )

PutHelp( "PGUS_DSCCIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCCIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para débito de PIS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for PIS debit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para debito de PIS.' )

PutHelp( "PGUS_CTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTPI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTPI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para débito de COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for COFINS debit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para debito de COFINS.' )

PutHelp( "PGUS_CTCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de provisão' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for credit of freight' )
aAdd( aHlpEng, 'provision.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de' )
aAdd( aHlpSpa, 'provision de flete.' )

PutHelp( "PGUS_CTPROV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTPROV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de frete a' )
aAdd( aHlpPor, 'pagar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for credit of freight' )
aAdd( aHlpEng, 'payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de flete' )
aAdd( aHlpSpa, 'por pagar.' )

PutHelp( "PGUS_CTFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de ISS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for ISS debit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de ISS.' )

PutHelp( "PGUS_CTISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de INSS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for INSS credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de INSS.' )

PutHelp( "PGUS_CTINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTINSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de' )
aAdd( aHlpPor, 'SEST/SENAT.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for SEST/SENAT credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de' )
aAdd( aHlpSpa, 'SEST/SENAT.' )

PutHelp( "PGUS_CTSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTSE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTSE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para crédito de IRRF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account for IRRF credit.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para credito de IRRF.' )

PutHelp( "PGUS_CTIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil transitória de INSS.' )
aHlpEng := {}
aAdd( aHlpEng, 'INSS suspense ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable transitoria de INSS.' )

PutHelp( "PGUS_CTTRIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_CTTRIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGUS_DSCTRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUS_DSCTRI" + CRLF

//
// Helps Tabela GUT
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da UF.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter state code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del' )
aAdd( aHlpSpa, 'Estado/Provincia/Region.' )

PutHelp( "PGUT_UF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_UF    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo de tributação Estadual' )
aAdd( aHlpPor, 'do Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Select type of State taxation of' )
aAdd( aHlpEng, 'Taxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccionar el tipo de tributacion' )
aAdd( aHlpSpa, 'Estatal del Contribuyente.' )

PutHelp( "PGUT_TREC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_TREC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo de tributação Estadual' )
aAdd( aHlpPor, 'do Não-contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Select type of State taxation of' )
aAdd( aHlpEng, 'Nontaxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccionar el tipo de tributacion' )
aAdd( aHlpSpa, 'Estatal del No contribuyente.' )

PutHelp( "PGUT_TRENC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_TRENC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo de tributação' )
aAdd( aHlpPor, 'Interestadual do Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Select type of Interstate taxation of' )
aAdd( aHlpEng, 'Taxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccionar el tipo de tributacion' )
aAdd( aHlpSpa, 'Interestatal del Contribuyente.' )

PutHelp( "PGUT_TRIC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_TRIC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo de tributação' )
aAdd( aHlpPor, 'Interestadual do Não-contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Select type of Interstate taxation of' )
aAdd( aHlpEng, 'Nontaxpayer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Selecionar el tipo de tributacion' )
aAdd( aHlpSpa, 'Interestatal del No contribuyente.' )

PutHelp( "PGUT_TRINC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_TRINC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o percentual da aliquota' )
aAdd( aHlpPor, 'Estadual do Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter percentage of Taxpayer state rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el porcentaje de la alicuota' )
aAdd( aHlpSpa, 'Estatal del Contribuyente.' )

PutHelp( "PGUT_PCEC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_PCEC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o percentual da aliquota' )
aAdd( aHlpPor, 'Estadual do Não-Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter percentage of Nontaxpayer state' )
aAdd( aHlpEng, 'rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el porcentaje de la alicuota' )
aAdd( aHlpSpa, 'Estatal del No Contribuyente.' )

PutHelp( "PGUT_PCENC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_PCENC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o percentual da aliquota' )
aAdd( aHlpPor, 'Interestadual do Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter percentage of Taxpayer interstate' )
aAdd( aHlpEng, 'rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el porcentaje de la alicuota' )
aAdd( aHlpSpa, 'Interestatal del Contribuyente.' )

PutHelp( "PGUT_PCIC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_PCIC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o percentual da aliquota' )
aAdd( aHlpPor, 'Interestadual do Não-Contribuinte.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter percentage of Nontaxpayer' )
aAdd( aHlpEng, 'interstate rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el porcentaje de la alicuota' )
aAdd( aHlpSpa, 'Interestatal del No Contribuyente.' )

PutHelp( "PGUT_PCINC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_PCINC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar alíquota de crédito quando o' )
aAdd( aHlpPor, 'ICMS for presumido' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter credit rate when ICMS is estimated' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar alicuota de credito cuando el' )
aAdd( aHlpSpa, 'ICMS sea presumido.' )

PutHelp( "PGUT_ICMPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUT_ICMPRE" + CRLF

//
// Helps Tabela GUU
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o identificador único do' )
aAdd( aHlpPor, 'sistema para o motorista ou ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter sole identifier of system for' )
aAdd( aHlpEng, 'driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el identificador unico del' )
aAdd( aHlpSpa, 'sistema para el conductor o ayudante.' )

PutHelp( "PGUU_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_CDMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome completo do motorista ou' )
aAdd( aHlpPor, 'ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter complete name of driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre completo del' )
aAdd( aHlpSpa, 'conductor o ayudante.' )

PutHelp( "PGUU_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_NMMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o pseudônimo ou apelido pelo' )
aAdd( aHlpPor, 'qual o motorista ou ajudante respondem' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter pseudonym or nickname to which the' )
aAdd( aHlpEng, 'driver or helper answers' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el seudonimo o apodo por el' )
aAdd( aHlpSpa, 'cual el conductor o ayudante son' )
aAdd( aHlpSpa, 'identificados.' )

PutHelp( "PGUU_PSEUD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_PSEUD " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o cadastro refere-se a um' )
aAdd( aHlpPor, 'motorista ou um ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if registration regards a driver' )
aAdd( aHlpEng, 'or a helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el archivo se refiere a un' )
aAdd( aHlpSpa, 'conductor o un ayudante.' )

PutHelp( "PGUU_TPMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_TPMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CPF do motorista ou ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter CPF of driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CPF del conductor o' )
aAdd( aHlpSpa, 'ayudante.' )

PutHelp( "PGUU_IDFED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_IDFED " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do RG do motorista ou' )
aAdd( aHlpPor, 'ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter RG No. of driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del DI del conductor' )
aAdd( aHlpSpa, 'o ayudante.' )

PutHelp( "PGUU_RG    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_RG    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a siga do Órgão Expedidor do RG' )
aAdd( aHlpPor, 'do motorista ou ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter acronym of Issuing Agency of RG of' )
aAdd( aHlpEng, 'driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la sigla del Organismo Emisor' )
aAdd( aHlpSpa, 'del DI del conductor o ayudante.' )

PutHelp( "PGUU_ORGEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_ORGEXP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da transportadora ou' )
aAdd( aHlpPor, 'proprietário autônomo com o qual o' )
aAdd( aHlpPor, 'motorista ou ajudante tem relação' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of carrier or autonomous' )
aAdd( aHlpEng, 'owner with whom driver or helper has a' )
aAdd( aHlpEng, 'relation' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la transportadora' )
aAdd( aHlpSpa, 'o propietario autonomo con el cual el' )
aAdd( aHlpSpa, 'conductor o ayudante tiene relacion.' )

PutHelp( "PGUU_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da transportadora ou proprietário' )
aAdd( aHlpPor, 'autônomo relacionado ao motorista ou' )
aAdd( aHlpPor, 'ajudante' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of carrier or autonomous owner' )
aAdd( aHlpEng, 'related to driver or helper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la transportadora o' )
aAdd( aHlpSpa, 'propietario autonomo relacionado con el' )
aAdd( aHlpSpa, 'conductor o ayudante.' )

PutHelp( "PGUU_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_NMTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situaçao do motorista ou' )
aAdd( aHlpPor, 'ajudante no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of driver or helper in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del conductor o' )
aAdd( aHlpSpa, 'ayudante en el sistema.' )

PutHelp( "PGUU_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a situação atual do' )
aAdd( aHlpPor, 'motorista ou ajudante foi atribuída' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when current status of driver or' )
aAdd( aHlpEng, 'helper was attributed' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se atribuyo la situacion' )
aAdd( aHlpSpa, 'actual del conductor o ayudante.' )

PutHelp( "PGUU_DTSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_DTSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o motivo que justifica a' )
aAdd( aHlpPor, 'situaçao do motorista ou ajudante no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter reason justifying status of driver' )
aAdd( aHlpEng, 'or helper in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el motivo que justifica la' )
aAdd( aHlpSpa, 'situacion del conductor o ayudante en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGUU_DSSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_DSSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registrar quaisquer informaçoes sobre o' )
aAdd( aHlpPor, 'motorista ou ajudante que possam ser' )
aAdd( aHlpPor, 'relevantes' )
aHlpEng := {}
aAdd( aHlpEng, 'Register any information on driver or' )
aAdd( aHlpEng, 'helper that can be relevant' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Registrar cualquier informacion sobre el' )
aAdd( aHlpSpa, 'conductor o ayudante que pueda ser' )
aAdd( aHlpSpa, 'relevante.' )

PutHelp( "PGUU_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUU_OBS   " + CRLF

//
// Helps Tabela GUV
//
aHlpPor := {}
aAdd( aHlpPor, 'Unidade de medida na qual está expresso' )
aAdd( aHlpPor, 'o valor a converter.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unit of measurement in which value to be' )
aAdd( aHlpEng, 'converted is expressed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Unidad de medida en la que se expresa el' )
aAdd( aHlpSpa, 'valor por convertir.' )

PutHelp( "PGUV_UNIDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_UNIDE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da unidade de medida (Unid.' )
aAdd( aHlpPor, 'De).' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of measurement unit (Unit' )
aAdd( aHlpEng, 'From)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la unidad de medida' )
aAdd( aHlpSpa, '(Unid. De).' )

PutHelp( "PGUV_DESUDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_DESUDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade de medida na qual estará' )
aAdd( aHlpPor, 'expresso o valor convertido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unit of measurement in which converted' )
aAdd( aHlpEng, 'value is expressed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Unidad de medida en la cual se expresa' )
aAdd( aHlpSpa, 'el valor convertido.' )

PutHelp( "PGUV_UNIPAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_UNIPAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da unidade de medida (Unid.' )
aAdd( aHlpPor, 'Para).' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of measurement unit (Unit' )
aAdd( aHlpEng, 'To)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la unidad de medida' )
aAdd( aHlpSpa, '(Unid. Para).' )

PutHelp( "PGUV_DESUPA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_DESUPA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de referência, expressa na' )
aAdd( aHlpPor, 'unidade de medida origem (Unid. De.),' )
aAdd( aHlpPor, 'para conversão.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reference amount, expressed in unit of' )
aAdd( aHlpEng, 'origin measurement (Unit From) for' )
aAdd( aHlpEng, 'conversion.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de referencia, que se expresa' )
aAdd( aHlpSpa, 'en la unidad de medida origen (De' )
aAdd( aHlpSpa, 'Unid.), para conversion.' )

PutHelp( "PGUV_QTDDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_QTDDE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de referência após conversão' )
aAdd( aHlpPor, 'de unidades, expressa na unidade de' )
aAdd( aHlpPor, 'medida de destino (Unid. Para).' )
aHlpEng := {}
aAdd( aHlpEng, 'Reference amount, expressed in unit of' )
aAdd( aHlpEng, 'destination measurement (Unit To) after' )
aAdd( aHlpEng, 'conversion.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de referencia despues de la' )
aAdd( aHlpSpa, 'conversion de unidades, que se expresa' )
aAdd( aHlpSpa, 'en la unidad de medida de destino (A' )
aAdd( aHlpSpa, 'Unid.).' )

PutHelp( "PGUV_QTDPAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUV_QTDPAR" + CRLF

//
// Helps Tabela GUW
//
aHlpPor := {}
aAdd( aHlpPor, 'Data no calendário de fretes' )
aHlpEng := {}
aAdd( aHlpEng, 'Date in freight calendar' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en el calendario de fletes.' )

PutHelp( "PGUW_DATA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUW_DATA  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o dia é útil ou não-útil' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform whether work day or not' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el dia es o no habil.' )

PutHelp( "PGUW_TPDIA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUW_TPDIA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a descriçao ou' )
aAdd( aHlpPor, 'justificativa do dia quando for não-útil' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform what description or justification' )
aAdd( aHlpEng, 'of day when it is not work day' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion o justificacion' )
aAdd( aHlpSpa, 'del cia cuando no sea dia no habil.' )

PutHelp( "PGUW_DSDNU ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUW_DSDNU " + CRLF

//
// Helps Tabela GUX
//
aHlpPor := {}
aAdd( aHlpPor, 'Código usuários aprovadores tabela de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of users approving freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo usuarios aprobadores tabla de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGUX_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUX_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome Completo do usuário aprovador de' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Complete name of user approving freight' )
aAdd( aHlpEng, 'table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre Completo del usuario aprobador de' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUX_NOMUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUX_NOMUSR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'E-mail Usuário Aprovador da tabela de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'E-mail User Approving freight table' )
aHlpSpa := {}
aAdd( aHlpSpa, 'E-mail Usuario Aprobador de la tabla de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGUX_EMAUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUX_EMAUSR" + CRLF

//
// Helps Tabela GUY
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUY_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGUY_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGUY_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight table' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGUY_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUY_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o componente de' )
aAdd( aHlpPor, 'frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying component of freight in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el componente de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGUY_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente será considerado' )
aAdd( aHlpPor, 'no total do frete, para esta negociação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the component is' )
aAdd( aHlpEng, 'considered in freight total, for this' )
aAdd( aHlpEng, 'negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente se considerara' )
aAdd( aHlpSpa, 'en el total del flete para esta' )
aAdd( aHlpSpa, 'negociacion.' )

PutHelp( "PGUY_TOTFRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_TOTFRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente será considerado' )
aAdd( aHlpPor, 'na base de cálculo do imposto' )
aAdd( aHlpPor, '(ICMS/ISS), para esta negociação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if component is considered' )
aAdd( aHlpEng, 'in the tax (ICMS/ISS) calculation basis,' )
aAdd( aHlpEng, 'for this negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente se considerara' )
aAdd( aHlpSpa, 'en la base de calculo del impuesto' )
aAdd( aHlpSpa, '(ICMS/ISS), para esta negociacion.' )

PutHelp( "PGUY_BASIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_BASIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente será considerado' )
aAdd( aHlpPor, 'na base de cálculo do PIS/COFINS, para' )
aAdd( aHlpPor, 'esta negociação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if component is considered' )
aAdd( aHlpEng, 'in PIS/COFINS calculation basis, for' )
aAdd( aHlpEng, 'this negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente se considerara' )
aAdd( aHlpSpa, 'en la base de calculo del PIS/COFINS,' )
aAdd( aHlpSpa, 'para esta negociacion.' )

PutHelp( "PGUY_BAPICO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_BAPICO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente será considerado' )
aAdd( aHlpPor, 'na formação do valor do frete mínimo,' )
aAdd( aHlpPor, 'para esta negociação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if component is considered' )
aAdd( aHlpEng, 'in the minimum freight value formation,' )
aAdd( aHlpEng, 'for this negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente se considerara' )
aAdd( aHlpSpa, 'en la formacion del valor del flete' )
aAdd( aHlpSpa, 'minimo, para esta negociacion.' )

PutHelp( "PGUY_FREMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUY_FREMIN" + CRLF

//
// Helps Tabela GUZ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUZ_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGUZ_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGUZ_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Posição em que a faixa se encontra em' )
aAdd( aHlpPor, 'relação as outras faixas.' )
aHlpEng := {}
aAdd( aHlpEng, 'Position in which range is found' )
aAdd( aHlpEng, 'regarding other ranges.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Posicion en la que se encuentra el rango' )
aAdd( aHlpSpa, 'con relacion a otros rangos.' )

PutHelp( "PGUZ_SEQFAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_SEQFAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor final da faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Final range value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor final del rango.' )

PutHelp( "PGUZ_VLFXFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_VLFXFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual sobre o valor do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage over freight value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje sobre el valor del flete.' )

PutHelp( "PGUZ_PCENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_PCENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da taxa de entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of delivery fee' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la tasa de entrega.' )

PutHelp( "PGUZ_VLENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GUZ_VLENTR" + CRLF

//
// Helps Tabela GV0
//
aHlpPor := {}
aAdd( aHlpPor, 'FILIAL DO SISTEMA' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'SUCURSAL DEL SISTEMA' )

PutHelp( "PGV0_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV0_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tabela de referência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Tabla de referencia' )

PutHelp( "PGV0_TABELA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV0_TABELA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da chave da tabela referência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la clave de la tabla referencia' )

PutHelp( "PGV0_CHAVE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV0_CHAVE " + CRLF

//
// Helps Tabela GV1
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV1_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGV1_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGV1_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight table' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGV1_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV1_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia que identifica a faixa ou tipo' )
aAdd( aHlpPor, 'de veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence identifying range or type of' )
aAdd( aHlpEng, 'vehicle.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia que identifica el rango o tipo' )
aAdd( aHlpSpa, 'de vehiculo.' )

PutHelp( "PGV1_CDFXTV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_CDFXTV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a rota na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying route in freight' )
aAdd( aHlpEng, 'negotiation table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ruta en la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGV1_NRROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_NRROTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o componente de' )
aAdd( aHlpPor, 'frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying component of freight in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el componente de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGV1_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor cobrado independente da quantidade' )
aAdd( aHlpPor, 'transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value charged regardless of amount' )
aAdd( aHlpEng, 'carried.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor cobrado independiente de la' )
aAdd( aHlpSpa, 'cantidad transportada.' )

PutHelp( "PGV1_VLFIXN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLFIXN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual a ser aplicado sobre a' )
aAdd( aHlpPor, 'quantidade transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage to be applied over carrier' )
aAdd( aHlpEng, 'amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje que se aplicara sobre la' )
aAdd( aHlpSpa, 'cantidad transportada.' )

PutHelp( "PGV1_PCNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_PCNORM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete que será multiplicado' )
aAdd( aHlpPor, 'pela quantidade transportada ou pela' )
aAdd( aHlpPor, 'quantidade de frações.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight value to be multiplied by' )
aAdd( aHlpEng, 'carrier amount or amount of fractions.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete que se multiplicara por' )
aAdd( aHlpSpa, 'la cantidad transportada o por la' )
aAdd( aHlpSpa, 'cantidad de fracciones.' )

PutHelp( "PGV1_VLUNIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLUNIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que define o tamanho da fração' )
aAdd( aHlpPor, 'pela qual a quantidade total' )
aAdd( aHlpPor, 'transportada será dividida, chegando-se' )
aAdd( aHlpPor, 'a quantidade de frações.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value defining size of fraction by which' )
aAdd( aHlpEng, 'total amount carried is divided,' )
aAdd( aHlpEng, 'reaching amount of fractions.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que define el tamano de la' )
aAdd( aHlpSpa, 'fraccion por la cual la cantidad total' )
aAdd( aHlpSpa, 'transportada se dividira, llegando a la' )
aAdd( aHlpSpa, 'cantidad de fracciones.' )

PutHelp( "PGV1_VLFRAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLFRAC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete mínimo que será cobrado' )
aAdd( aHlpPor, 'que será cobrado para este componente,' )
aAdd( aHlpPor, 'caso a soma do valor fixo com o' )
aAdd( aHlpPor, 'percentual e o valor unitário seja' )
aAdd( aHlpPor, 'menor.' )
aHlpEng := {}
aAdd( aHlpEng, 'Minimum freight value to be charged by' )
aAdd( aHlpEng, 'this component, if the sum of fixed' )
aAdd( aHlpEng, 'value with percentage and unit value is' )
aAdd( aHlpEng, 'lower.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete minimo que se cobrara' )
aAdd( aHlpSpa, 'para este componente, si la suma del' )
aAdd( aHlpSpa, 'valor fijo con el porcentaje y el valor' )
aAdd( aHlpSpa, 'unitario es menor.' )

PutHelp( "PGV1_VLMINN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLMINN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que define a quantidade' )
aAdd( aHlpPor, 'transportada limite até a qual é' )
aAdd( aHlpPor, 'aplicada a tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value defining limit amount carried to' )
aAdd( aHlpEng, 'which regular fee is applied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que define la cantidad' )
aAdd( aHlpSpa, 'transportada limite hasta la cual se' )
aAdd( aHlpSpa, 'aplica la tarifa normal.' )

PutHelp( "PGV1_VLLIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLLIM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor cobrado independente da quantidade' )
aAdd( aHlpPor, 'transportada, quando esta excede o valor' )
aAdd( aHlpPor, 'ou o percentual limites da tarifa' )
aAdd( aHlpPor, 'normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value charged regardless of amount' )
aAdd( aHlpEng, 'carried, when it exceeds limit value or' )
aAdd( aHlpEng, 'percentage of regular fee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor cobrado independiente de la' )
aAdd( aHlpSpa, 'cantidad transportada, cuando esta' )
aAdd( aHlpSpa, 'excede el valor o el porcentaje limite' )
aAdd( aHlpSpa, 'de la tarifa normal.' )

PutHelp( "PGV1_VLFIXE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLFIXE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual a ser aplicado sobre a' )
aAdd( aHlpPor, 'quantidade transportada, quando esta' )
aAdd( aHlpPor, 'excede os limites para a tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage to be applied over carried' )
aAdd( aHlpEng, 'amount, when it exceeds limits for' )
aAdd( aHlpEng, 'regular fee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje que se aplicara sobre la' )
aAdd( aHlpSpa, 'cantidad transportada, cuando esta' )
aAdd( aHlpSpa, 'excede los limites para la tarifa' )
aAdd( aHlpSpa, 'normal.' )

PutHelp( "PGV1_PCEXTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_PCEXTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete que será multiplicado' )
aAdd( aHlpPor, 'pela quantidade transportada ou pela' )
aAdd( aHlpPor, 'quantidade de frações, quando se excede' )
aAdd( aHlpPor, 'os limites da tarifa normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight value to be multiplied by' )
aAdd( aHlpEng, 'carried amount or fraction amount when' )
aAdd( aHlpEng, 'regular fee limits are exceeded.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete que se multiplicara por' )
aAdd( aHlpSpa, 'la cantidad transportada o por la' )
aAdd( aHlpSpa, 'cantidad de fracciones, cuando excede' )
aAdd( aHlpSpa, 'los limites de la tarifa normal.' )

PutHelp( "PGV1_VLUNIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_VLUNIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica de que forma será calculado o' )
aAdd( aHlpPor, 'frete sobre a quantidade transportada' )
aAdd( aHlpPor, 'que excede os valores limites da tarifa' )
aAdd( aHlpPor, 'normal.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates the way that freight is' )
aAdd( aHlpEng, 'calculated on the carried amount' )
aAdd( aHlpEng, 'exceeding regular fee limits.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica de que forma se calculara el' )
aAdd( aHlpSpa, 'flete sobre la cantidad transportada que' )
aAdd( aHlpSpa, 'excede los valores limites de la tarifa' )
aAdd( aHlpSpa, 'normal.' )

PutHelp( "PGV1_CALCEX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV1_CALCEX" + CRLF

//
// Helps Tabela GV2
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o componente de' )
aAdd( aHlpPor, 'frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying component of freight in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el componente de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGV2_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do componente de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del componente de flete.' )

PutHelp( "PGV2_DSCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_DSCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor sobre o qual será calculado o' )
aAdd( aHlpPor, 'valor do componente. Ex: peso da' )
aAdd( aHlpPor, 'mercadoria, valor da mercadoria, etc.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value on which component value is' )
aAdd( aHlpEng, 'calculated. Ex: weight of good, value of' )
aAdd( aHlpEng, 'good, etc.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor sobre el cual se calculara el' )
aAdd( aHlpSpa, 'valor del componente. Ej: peso de la' )
aAdd( aHlpSpa, 'mercaderia, valor de la mercaderia, etc.' )

PutHelp( "PGV2_ATRCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_ATRCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cálculo deste componente' )
aAdd( aHlpPor, 'utilizará tabela SUFRAMA cadastrada no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the calculation of this' )
aAdd( aHlpEng, 'component uses table SUFRAMA registered' )
aAdd( aHlpEng, 'in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el calculo de este componente' )
aAdd( aHlpSpa, 'utilizara la tabla SUFRAMA registrada en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGV2_TABSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_TABSUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica em qual categoria o valor do' )
aAdd( aHlpPor, 'componente se enquadra, para fins de' )
aAdd( aHlpPor, 'conferencia entre os valores calculado e' )
aAdd( aHlpPor, 'os valores do documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates in what category component' )
aAdd( aHlpEng, 'value fits for conference purposes' )
aAdd( aHlpEng, 'between values calculated and values of' )
aAdd( aHlpEng, 'freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica en que categoria se encuadra el' )
aAdd( aHlpSpa, 'valor del componente, para fines de' )
aAdd( aHlpSpa, 'verificacion entre los valores' )
aAdd( aHlpSpa, 'calculados y los valores del documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGV2_CATVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_CATVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente será considerado' )
aAdd( aHlpPor, 'para cálculo de serviço.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if component is considered' )
aAdd( aHlpEng, 'for service calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente se considerara' )
aAdd( aHlpSpa, 'para el calculo de servicio.' )

PutHelp( "PGV2_SERVI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_SERVI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor do componente será' )
aAdd( aHlpPor, 'aplicado por romaneio de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates whether component value is' )
aAdd( aHlpEng, 'applied through load packing list.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor del componente se' )
aAdd( aHlpSpa, 'aplicara por lista de embarque de carga.' )

PutHelp( "PGV2_IDVLRC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_IDVLRC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o componente irá gerar um' )
aAdd( aHlpPor, 'cálculo do valor diário para autônomo.' )
aAdd( aHlpPor, 'Esse cálculo será gerado para o primeiro' )
aAdd( aHlpPor, 'embarque do dia.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if component generates a' )
aAdd( aHlpEng, 'calculation of daily value for' )
aAdd( aHlpEng, 'autonomous. This calculation is' )
aAdd( aHlpEng, 'generated for the first shipping of the' )
aAdd( aHlpEng, 'day.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el componente generara un' )
aAdd( aHlpSpa, 'calculo del valor diario para autonomo.' )
aAdd( aHlpSpa, 'Este calculo se generara para el primer' )
aAdd( aHlpSpa, 'embarque del dia.' )

PutHelp( "PGV2_VLDIAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV2_VLDIAR" + CRLF

//
// Helps Tabela GV3
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar um identificar único para o' )
aAdd( aHlpPor, 'tipo de veículo no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform sole identifier for vehicle type' )
aAdd( aHlpEng, 'in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un identificador unico para el' )
aAdd( aHlpSpa, 'tipo de vehiculo en el sistema.' )

PutHelp( "PGV3_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do tipo de veículo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of vehicle type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del tipo de' )
aAdd( aHlpSpa, 'vehiculo.' )

PutHelp( "PGV3_DSTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_DSTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de eixos do tipo de' )
aAdd( aHlpPor, 'veículo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of axles of vehicle type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de ejes del tipo de' )
aAdd( aHlpSpa, 'vehiculo.' )

PutHelp( "PGV3_EIXOS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_EIXOS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Carga útil do tipo de veículo em' )
aAdd( aHlpPor, 'quilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Useful load of vehicle type in kilograms' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Carga habil del tipo de vehiculo en' )
aAdd( aHlpSpa, 'kilogramos.' )

PutHelp( "PGV3_CARGUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_CARGUT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Volume útil do tipo de veículo em metros' )
aAdd( aHlpPor, 'cúbicos' )
aHlpEng := {}
aAdd( aHlpEng, 'Useful volume of vehicle type in cubic' )
aAdd( aHlpEng, 'meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Volumen habil del tipo de vehiculo en' )
aAdd( aHlpSpa, 'metros cubicos.' )

PutHelp( "PGV3_VOLUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_VOLUT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a altura do tipo de veículo em' )
aAdd( aHlpPor, 'metros' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter height of vehicle type in meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la altura del tipo de vehiculo' )
aAdd( aHlpSpa, 'en metros.' )

PutHelp( "PGV3_ALTURA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_ALTURA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o comprimento do tipo de' )
aAdd( aHlpPor, 'veículo em metros' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter length of vehicle type in meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la longitud del tipo de' )
aAdd( aHlpSpa, 'vehiculo en metros.' )

PutHelp( "PGV3_COMPRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_COMPRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a largura do tipo de veículo em' )
aAdd( aHlpPor, 'metros' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter width of vehicle type in meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el ancho del tipo de vehiculo' )
aAdd( aHlpSpa, 'en metros.' )

PutHelp( "PGV3_LARGUR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_LARGUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual posiçao o tipo de veículo' )
aAdd( aHlpPor, 'ocupa numa composição para transporte' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter what position vehicle type' )
aAdd( aHlpEng, 'occupies in a transportation composition' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar que posicion ocupa el tipo de' )
aAdd( aHlpSpa, 'vehiculo en una composicion para' )
aAdd( aHlpSpa, 'transporte.' )

PutHelp( "PGV3_POSCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_POSCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao do tipo de veículo no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of vehicle type in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del tipo de vehiculo en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGV3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV3_SIT   " + CRLF

//
// Helps Tabela GV4
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar um identificador único para o' )
aAdd( aHlpPor, 'tipo de operação' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter sole identifier for operation type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un identificador unico para el' )
aAdd( aHlpSpa, 'tipo de operacion.' )

PutHelp( "PGV4_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV4_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descriçao do tipo de operação' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of operation type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del tipo de' )
aAdd( aHlpSpa, 'operacion.' )

PutHelp( "PGV4_DSTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV4_DSTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a qual sentido de transporte o' )
aAdd( aHlpPor, 'tipo de operaçao se aplica' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform to which way of transportation' )
aAdd( aHlpEng, 'operation type is applied to' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar a que sentido de transporte se' )
aAdd( aHlpSpa, 'aplica el tipo de operacion.' )

PutHelp( "PGV4_SENTID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV4_SENTID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situaçao do tipo de operaçao' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform status of operation type in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del tipo de' )
aAdd( aHlpSpa, 'operacion en el sistema.' )

PutHelp( "PGV4_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV4_SIT   " + CRLF

//
// Helps Tabela GV5
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar um código para identificação' )
aAdd( aHlpPor, 'única do tipo de documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code for sole identification of' )
aAdd( aHlpEng, 'type of document of load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un codigo para identificacion' )
aAdd( aHlpSpa, 'unica del tipo de documento de carga.' )

PutHelp( "PGV5_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do tipo de' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of type of load' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del tipo de' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGV5_DSTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_DSTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de transporte comumente' )
aAdd( aHlpPor, 'realizado para os documento de frete' )
aAdd( aHlpPor, 'deste tipo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of transportation commonly' )
aAdd( aHlpEng, 'used for this type of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de transporte' )
aAdd( aHlpSpa, 'comunmente realizado para los documentos' )
aAdd( aHlpSpa, 'de flete de este tipo.' )

PutHelp( "PGV5_TPTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_TPTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o sentido de movimento da carga' )
aAdd( aHlpPor, 'em relação à filial do documento de' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter way load movement regarding load' )
aAdd( aHlpEng, 'document branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el sentido de movimiento de la' )
aAdd( aHlpSpa, 'carga con relacion a la sucursal del' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGV5_SENTID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_SENTID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de contabilização do' )
aAdd( aHlpPor, 'frete deste tipo de documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of accounting of this type of' )
aAdd( aHlpEng, 'load document freight' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de contabilidad del' )
aAdd( aHlpSpa, 'flete de este tipo de documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGV5_FRCTB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_FRCTB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o tipo de Documento de Carga' )
aAdd( aHlpPor, 'pode será considerado no envio por EDI.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if type of Load Document can be' )
aAdd( aHlpEng, 'considered when sending EDI.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el tipo de Documento de' )
aAdd( aHlpSpa, 'Carga puede considerarse en el envio por' )
aAdd( aHlpSpa, 'EDI.' )

PutHelp( "PGV5_EDI   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_EDI   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situação do tipo de documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion del tipo de' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGV5_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV5_SIT   " + CRLF

//
// Helps Tabela GV6
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV6_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGV6_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGV6_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight table' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGV6_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV6_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia que identifica a faixa ou tipo' )
aAdd( aHlpPor, 'de veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence identifying range or type of' )
aAdd( aHlpEng, 'vehicle.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia que identifica el rango o tipo' )
aAdd( aHlpSpa, 'de vehiculo.' )

PutHelp( "PGV6_CDFXTV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_CDFXTV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta as informações da Faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying range information.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la informacion del Rango.' )

PutHelp( "PGV6_INFFXA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_INFFXA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a rota na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying route in freight' )
aAdd( aHlpEng, 'negotiation table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ruta en la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGV6_NRROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_NRROTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta as informações da rota da' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying information of freight table' )
aAdd( aHlpEng, 'route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la informacion de la ruta de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV6_INFROT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_INFROT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade mínima para cálculo do valor' )
aAdd( aHlpPor, 'do frete. Esta quantidade está' )
aAdd( aHlpPor, 'relacionada a unidade de medida para' )
aAdd( aHlpPor, 'cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Minimum amount to calculate freight' )
aAdd( aHlpEng, 'value. This amount regards measurement' )
aAdd( aHlpEng, 'unit for calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad minima para el calculo del' )
aAdd( aHlpSpa, 'valor del flete. Esta cantidad esta' )
aAdd( aHlpSpa, 'vinculada a la unidad de medida para' )
aAdd( aHlpSpa, 'calculo.' )

PutHelp( "PGV6_QTMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_QTMIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete mínimo a ser cobrado' )
aAdd( aHlpPor, 'nesta rota e faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Minimum freight value to be charged in' )
aAdd( aHlpEng, 'this routine and range.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete minimo que se cobrara en' )
aAdd( aHlpSpa, 'esta ruta y rango.' )

PutHelp( "PGV6_FRMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_FRMIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Componente que será considerado para o' )
aAdd( aHlpPor, 'cálculo do frete garantia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Component considered for calculation of' )
aAdd( aHlpEng, 'guarantee freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Componente que se considerara para el' )
aAdd( aHlpSpa, 'calculo del flete garantia.' )

PutHelp( "PGV6_COMFRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_COMFRG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o prazo de entrega informado' )
aAdd( aHlpPor, 'na tabela de frete será considerado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the delivery term' )
aAdd( aHlpEng, 'entered in freight table is considered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se considerara el plazo de' )
aAdd( aHlpSpa, 'entrega informado en la tabla de flete.' )

PutHelp( "PGV6_CONSPZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_CONSPZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o prazo será informado em' )
aAdd( aHlpPor, 'horas ou em dias.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the term is entered in' )
aAdd( aHlpEng, 'hours or days.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el plazo se informara en horas' )
aAdd( aHlpSpa, 'o en dias.' )

PutHelp( "PGV6_TPPRAZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_TPPRAZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de dias ou de horas' )
aAdd( aHlpPor, 'necessárias para entrega da' )
aHlpEng := {}
aAdd( aHlpEng, 'Amount of days or hours necessary for' )
aAdd( aHlpEng, 'delivery of' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de dias o de horas necesarias' )
aAdd( aHlpSpa, 'para entrega de la' )

PutHelp( "PGV6_QTPRAZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_QTPRAZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quando prazo for em dias, a contagem' )
aAdd( aHlpPor, 'será pelos dias úteis ou pelos dias' )
aAdd( aHlpPor, 'corridos?' )
aHlpEng := {}
aAdd( aHlpEng, 'When term is in days, is the counting by' )
aAdd( aHlpEng, 'work days or consecutive days?' )
aHlpSpa := {}
aAdd( aHlpSpa, '¿Si el plazo fuera en dias, la cuenta se' )
aAdd( aHlpSpa, 'realizara por los dias habiles o por los' )
aAdd( aHlpSpa, 'dias corridos?' )

PutHelp( "PGV6_CONTPZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_CONTPZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o valor de frete foi' )
aAdd( aHlpPor, 'alterado pela última vez.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight value was last' )
aAdd( aHlpEng, 'modified' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual se modifico el valor' )
aAdd( aHlpSpa, 'del flete por ultima vez.' )

PutHelp( "PGV6_DTATU ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_DTATU " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o valor de frete foi' )
aAdd( aHlpPor, 'alterado pela última vez.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight value was last' )
aAdd( aHlpEng, 'modified' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual el valor del flete se' )
aAdd( aHlpSpa, 'modifico por ultima vez.' )

PutHelp( "PGV6_HRATU ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_HRATU " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que efetuou a' )
aAdd( aHlpPor, 'atualização do valor da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who updated value of' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que realizo la' )
aAdd( aHlpSpa, 'actualizacion del valor de la tabla de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGV6_USUATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV6_USUATU" + CRLF

//
// Helps Tabela GV7
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV7_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGV7_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGV7_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Freight Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGV7_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV7_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia que identifica a faixa ou tipo' )
aAdd( aHlpPor, 'de veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence identifying range or type of' )
aAdd( aHlpEng, 'vehicle.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia que identifica el rango o tipo' )
aAdd( aHlpSpa, 'de vehiculo.' )

PutHelp( "PGV7_CDFXTV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_CDFXTV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo de veículo relacionado a' )
aAdd( aHlpPor, 'tabela.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of vehicle type regarding table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de vehiculo vinculado a' )
aAdd( aHlpSpa, 'la tabla.' )

PutHelp( "PGV7_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição do tipo do' )
aAdd( aHlpPor, 'veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying description of vehicle type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion del tipo de' )
aAdd( aHlpSpa, 'vehiculo.' )

PutHelp( "PGV7_DSTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_DSTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade limite da faixa, expressa na' )
aAdd( aHlpPor, 'unidade de medida informada na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Limit range amount, expressed in' )
aAdd( aHlpEng, 'measurement unit entered in freight' )
aAdd( aHlpEng, 'table negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad limite del rango, que se' )
aAdd( aHlpSpa, 'expresa en la unidad de medida informada' )
aAdd( aHlpSpa, 'en la negociacion de la tabla de flete.' )

PutHelp( "PGV7_QTFXFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_QTFXFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade de medida usada para cálculo dos' )
aAdd( aHlpPor, 'valores nesta faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unit of measurement used for calculation' )
aAdd( aHlpEng, 'of values in this range.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Unidad de medida utilizada para el' )
aAdd( aHlpSpa, 'calculo de los valores en este rango.' )

PutHelp( "PGV7_UNICAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_UNICAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da faixa da tabela de frete com a' )
aAdd( aHlpPor, 'qual a faixa corrente soma os valores.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of range of freight table with' )
aAdd( aHlpEng, 'which current range adds up values.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del rango de la tabla de flete' )
aAdd( aHlpSpa, 'con la cual el rango actual suma los' )
aAdd( aHlpSpa, 'valores.' )

PutHelp( "PGV7_FXSOMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV7_FXSOMA" + CRLF

//
// Helps Tabela GV8
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV8_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGV8_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGV8_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight table' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGV8_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV8_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a rota na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying route in freight' )
aAdd( aHlpEng, 'negotiation table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ruta en la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGV8_NRROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRROTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a prioridade que a rota terá em' )
aAdd( aHlpPor, 'relação à outras rotas quando houver' )
aAdd( aHlpPor, 'mais de uma rota para atender um frete.' )
aAdd( aHlpPor, 'Quanto menor o valor, maior a' )
aAdd( aHlpPor, 'prioridade.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates priority that route has' )
aAdd( aHlpEng, 'regarding other routes when there is' )
aAdd( aHlpEng, 'more than one route to meet a freight.' )
aAdd( aHlpEng, 'The shorter the time, the higher the' )
aAdd( aHlpEng, 'priority.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la prioridad que la ruta temdra' )
aAdd( aHlpSpa, 'con relacion a otras rutas cuando haya' )
aAdd( aHlpSpa, 'mas de una ruta para atender un flete.' )
aAdd( aHlpSpa, 'Cuanto menor el valor, mayor la' )
aAdd( aHlpSpa, 'prioridad.' )

PutHelp( "PGV8_PRIROT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_PRIROT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of origin of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de origen de la ruta.' )

PutHelp( "PGV8_TPORIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_TPORIG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da cidade de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of city of origin of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la ciudad de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_NRCIOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRCIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da cidade de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route departure city description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la ciudad de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_DSCIOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSCIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quando origem da rota é distância, é o' )
aAdd( aHlpPor, 'valor final da faixa de distância' )
aAdd( aHlpPor, 'coberta pela rota, em KM.' )
aHlpEng := {}
aAdd( aHlpEng, 'When origin of route is distant, the' )
aAdd( aHlpEng, 'final value of distance range if covered' )
aAdd( aHlpEng, 'by route in kilometers.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Si el origen de la ruta fuera distancia,' )
aAdd( aHlpSpa, 'el valor final del rango de distancia' )
aAdd( aHlpSpa, 'cubierta por la ruta, será en' )
aAdd( aHlpSpa, 'kilometros.' )

PutHelp( "PGV8_DSTORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSTORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quando origem da rota é distância, é o' )
aAdd( aHlpPor, 'valor final da faixa de distância' )
aAdd( aHlpPor, 'coberta pela rota, em KM.' )
aHlpEng := {}
aAdd( aHlpEng, 'When origin of route is distant, the' )
aAdd( aHlpEng, 'final value of distance range if covered' )
aAdd( aHlpEng, 'by route in kilometers.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Si el origen de la ruta fuera distancia,' )
aAdd( aHlpSpa, 'el valor final del rango de distancia' )
aAdd( aHlpSpa, 'cubierta por la ruta, será en' )
aAdd( aHlpSpa, 'kilometros.' )

PutHelp( "PGV8_DSTORF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSTORF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da região de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of region of origin of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la region de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_NRREOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRREOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da região de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route departure region description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la region de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_DSREOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSREOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o país de origem' )
aAdd( aHlpPor, 'da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying country of origin of' )
aAdd( aHlpEng, 'route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el pais de origen' )
aAdd( aHlpSpa, 'de la ruta.' )

PutHelp( "PGV8_CDPAOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDPAOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do pais de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route departure country description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del pais de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_DSPAOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSPAOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do estado de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of state of origin of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del estado de origen de la ruta.' )

PutHelp( "PGV8_CDUFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDUFOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da filial de origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of branch of origin of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la sucursal de origen de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_CDFIOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDFIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of destination of' )
aAdd( aHlpEng, 'route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de destino de la ruta.' )

PutHelp( "PGV8_TPDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_TPDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da cidade de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of city of destination of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la ciudad de destino de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_NRCIDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRCIDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da cidade de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route destination city description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la ciudad de destino de' )
aAdd( aHlpSpa, 'la ruta.' )

PutHelp( "PGV8_DSCIDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSCIDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quando destino da rota é distância, é o' )
aAdd( aHlpPor, 'valor inicial da faixa de distância' )
aAdd( aHlpPor, 'coberta pela rota, em KM.' )
aHlpEng := {}
aAdd( aHlpEng, 'When destination of route is distant,' )
aAdd( aHlpEng, 'the initial value of distance range if' )
aAdd( aHlpEng, 'covered by route in kilometers.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Si el destino de la ruta fuera' )
aAdd( aHlpSpa, 'distancia, el valor final del rango de' )
aAdd( aHlpSpa, 'distancia cubierta por la ruta, será en' )
aAdd( aHlpSpa, 'kilometros.' )

PutHelp( "PGV8_DSTDEI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSTDEI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quando destino da rota é distância, é o' )
aAdd( aHlpPor, 'valor final da faixa de distância' )
aAdd( aHlpPor, 'coberta pela rota, em KM.' )
aHlpEng := {}
aAdd( aHlpEng, 'When destination of route is distant,' )
aAdd( aHlpEng, 'the final value of distance range if' )
aAdd( aHlpEng, 'covered by route in kilometers.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Si el destino de la ruta fuera' )
aAdd( aHlpSpa, 'distancia, el valor final del rango de' )
aAdd( aHlpSpa, 'distancia cubierta por la ruta, será en' )
aAdd( aHlpSpa, 'kilometros.' )

PutHelp( "PGV8_DSTDEF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSTDEF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da região de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of region of destination of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la region de destino de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_NRREDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NRREDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da região de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route destination region description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la region de destino de' )
aAdd( aHlpSpa, 'la ruta.' )

PutHelp( "PGV8_DSREDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSREDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o país de destino' )
aAdd( aHlpPor, 'da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying country of destination' )
aAdd( aHlpEng, 'of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el pais de destino' )
aAdd( aHlpSpa, 'de la ruta.' )

PutHelp( "PGV8_CDPADS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDPADS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do pais de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Route destination country description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del pais de destino de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_DSPADS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DSPADS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do estado de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of state of destination of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del estado de destino de la ruta.' )

PutHelp( "PGV8_CDUFDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDUFDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da filial de destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of branch of destination of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la sucursal de destino de la' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_CDFIDS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDFIDS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a rota será utilizada apenas' )
aAdd( aHlpPor, 'em um sentido ou se será utilizada para' )
aAdd( aHlpPor, 'retornos também (ida e volta), sem que' )
aAdd( aHlpPor, 'seja necessário cadastrar uma rota em' )
aAdd( aHlpPor, 'sentido contrário.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if route is used only in' )
aAdd( aHlpEng, 'one way or if it is used for returns as' )
aAdd( aHlpEng, 'well (round trip), without having to' )
aAdd( aHlpEng, 'register a route in the opposite way.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la ruta solo se utilizara en' )
aAdd( aHlpSpa, 'un sentido o si tambien se utilizara' )
aAdd( aHlpSpa, 'para retornos (ida y vuelta), sin que' )
aAdd( aHlpSpa, 'sea necesario registrar una ruta en' )
aAdd( aHlpSpa, 'sentido contrario.' )

PutHelp( "PGV8_DUPSEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_DUPSEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de devolução válido para esta' )
aAdd( aHlpPor, 'rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Valid devolution percentage for this' )
aAdd( aHlpEng, 'route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de devolucion valido para' )
aAdd( aHlpSpa, 'esta ruta.' )

PutHelp( "PGV8_PCDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_PCDEV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de reentrega válido para esta' )
aAdd( aHlpPor, 'rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Valid redelivery percentage for this' )
aAdd( aHlpEng, 'route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de reentrega valido para esta' )
aAdd( aHlpSpa, 'ruta.' )

PutHelp( "PGV8_PCREEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_PCREEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor máximo de reentrega que pode ser' )
aAdd( aHlpPor, 'cobrado pela transportadora na rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Maximum redelivery value to be charged' )
aAdd( aHlpEng, 'by carrier in route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor maximo de reentrega que la' )
aAdd( aHlpSpa, 'transportadora puede cobrar en la ruta.' )

PutHelp( "PGV8_VLMXRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_VLMXRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Remetente que será considerado' )
aAdd( aHlpPor, 'como origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of sender considered as route' )
aAdd( aHlpEng, 'origin.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor que se considerara' )
aAdd( aHlpSpa, 'como origen de la ruta.' )

PutHelp( "PGV8_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente que será considerado' )
aAdd( aHlpPor, 'como origem da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of sender considered as route' )
aAdd( aHlpEng, 'origin.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor que se considerara' )
aAdd( aHlpSpa, 'como origen de la ruta.' )

PutHelp( "PGV8_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NMREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Destinatário que será' )
aAdd( aHlpPor, 'considerado como destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of recipient considered as route' )
aAdd( aHlpEng, 'destination.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Destinatario que se' )
aAdd( aHlpSpa, 'considerara como destino de la ruta.' )

PutHelp( "PGV8_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Destinatário que será' )
aAdd( aHlpPor, 'considerado como destino da rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of recipient considered as route' )
aAdd( aHlpEng, 'destination.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Destinatario que se' )
aAdd( aHlpSpa, 'considerara como destino de la ruta.' )

PutHelp( "PGV8_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV8_NMDEST" + CRLF

//
// Helps Tabela GV9
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV9_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGV9_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGV9_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Freight Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Tabla de Flete.' )

PutHelp( "PGV9_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica a negociação dentro da tabela' )
aAdd( aHlpPor, 'de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies the negotiation within the' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica la negociacion dentro de la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGV9_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar um código para identificação' )
aAdd( aHlpPor, 'única da classificação de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code for sole identification of' )
aAdd( aHlpEng, 'freight classification' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un codigo para identificacion' )
aAdd( aHlpSpa, 'unica de la clasificacion de Flete.' )

PutHelp( "PGV9_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Classificação de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight classification' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la Clasificacion de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGV9_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica o tipo de operação da' )
aAdd( aHlpPor, 'negociação da tabela' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies type of operation of table' )
aAdd( aHlpEng, 'negotiation' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica el tipo de operacion de la' )
aAdd( aHlpSpa, 'negociacion de la tabla.' )

PutHelp( "PGV9_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Type of Operation' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Tipo de Operacion.' )

PutHelp( "PGV9_DSTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data a partir da qual a negociação passa' )
aAdd( aHlpPor, 'a vigorar, desde que a situação da mesma' )
aAdd( aHlpPor, 'esteja como Liberada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date as from negotiation is in force, as' )
aAdd( aHlpEng, 'long as its status is Released.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha a partir de la cual la negociacion' )
aAdd( aHlpSpa, 'entra en virgor, siempre y cuando la' )
aAdd( aHlpSpa, 'situacion de esta se encuentre como' )
aAdd( aHlpSpa, 'Liberada.' )

PutHelp( "PGV9_DTVALI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DTVALI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data até a qual a negociação é válida,' )
aAdd( aHlpPor, 'desde que a situação da mesma seja' )
aAdd( aHlpPor, 'Liberada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date until negotiation is valid, as long' )
aAdd( aHlpEng, 'as its status us Released.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha hasta la cual la negociacion tiene' )
aAdd( aHlpSpa, 'validez, siempre y cuando la situacion' )
aAdd( aHlpSpa, 'de esta se encuentre Liberada.' )

PutHelp( "PGV9_DTVALF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DTVALF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação em que se encontra a' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates a situation where freight' )
aAdd( aHlpEng, 'table negotiation is found.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion en que se encuentra' )
aAdd( aHlpSpa, 'la negociacion de la tabla de flete.' )

PutHelp( "PGV9_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de lotação empregado nesta' )
aAdd( aHlpPor, 'negociação. O tipo de lotação define se' )
aAdd( aHlpPor, 'a negociação é por tipo de veículo' )
aAdd( aHlpPor, '(fechado) ou por faixa (fracionado).' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of allotment used in' )
aAdd( aHlpEng, 'this negotiation. Type of allotment' )
aAdd( aHlpEng, 'defines if negotiation is per type of' )
aAdd( aHlpEng, 'vehicle (closed) or per range' )
aAdd( aHlpEng, '(fractioned).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de flete contratado en' )
aAdd( aHlpSpa, 'esta negociacion. El tipo de flete' )
aAdd( aHlpSpa, 'define si la negociacion es por tipo de' )
aAdd( aHlpSpa, 'vehiculo (cerrado) o por partes' )
aAdd( aHlpSpa, '(fraccionado).' )

PutHelp( "PGV9_TPLOTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_TPLOTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o fator de cubagem (em Kg/M3)' )
aAdd( aHlpPor, 'que será utilizado para determinar o' )
aAdd( aHlpPor, 'peso cubado no cálculo do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter factor of cubage (in kg/m3) that' )
aAdd( aHlpEng, 'is used to establish cubed weight in' )
aAdd( aHlpEng, 'freight calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el factor de cubicacion (en' )
aAdd( aHlpSpa, 'Kg/M3) que se utilizara para determinar' )
aAdd( aHlpSpa, 'el peso cubicado en el calculo del' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGV9_QTKGM3", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_QTKGM3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade de medida na qual estão' )
aAdd( aHlpPor, 'expressos os valores das faixas da' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unit of measurement in which values of' )
aAdd( aHlpEng, 'freight table range are expressed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Unidad de medida en la cual se expresan' )
aAdd( aHlpSpa, 'los  valores de los rangos de la tabla' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGV9_UNIFAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_UNIFAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do atributo sobre o qual é' )
aAdd( aHlpPor, 'definida a faixa de valores (peso,' )
aAdd( aHlpPor, 'quantidade, valor, etc.)' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of attribute on which range of' )
aAdd( aHlpEng, 'values (weight, amount, value, etc.) is' )
aAdd( aHlpEng, 'defined' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del atributo sobre el cual se' )
aAdd( aHlpSpa, 'define el rango de valores (peso,' )
aAdd( aHlpSpa, 'cantidad, valor, etc.)' )

PutHelp( "PGV9_ATRFAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_ATRFAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o ISS será adicionado ao valor' )
aAdd( aHlpPor, 'do frete ou se será apenas destacado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if ISS is added to the' )
aAdd( aHlpEng, 'freight value or if it is only' )
aAdd( aHlpEng, 'highlighted.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el ISS se agregara al valor' )
aAdd( aHlpSpa, 'del flete o si solo se destacara.' )

PutHelp( "PGV9_ADISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_ADISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o ICMS será adicionado ao' )
aAdd( aHlpPor, 'valor do frete ou se será apenas' )
aAdd( aHlpPor, 'destacado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if ICMS is added to the' )
aAdd( aHlpEng, 'freight value or if it is only' )
aAdd( aHlpEng, 'highlighted.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el ICMS se agregara al valor' )
aAdd( aHlpSpa, 'del flete o si solo se destacara.' )

PutHelp( "PGV9_ADICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_ADICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o imposto calculado será' )
aAdd( aHlpPor, 'rateado entre os componentes de frete ou' )
aAdd( aHlpPor, 'se será gravado em um componente' )
aAdd( aHlpPor, 'específico.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if tax calculated is' )
aAdd( aHlpEng, 'apportioned among freight components or' )
aAdd( aHlpEng, 'if it is saved in a specific component.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el impuesto calculado se' )
aAdd( aHlpSpa, 'prorrateara entre los componentes de' )
aAdd( aHlpSpa, 'flete o si se grabara en un componente' )
aAdd( aHlpSpa, 'específico.' )

PutHelp( "PGV9_RATIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_RATIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Componente que receberá o valor de' )
aAdd( aHlpPor, 'impostos, caso não seja rateado' )
aHlpEng := {}
aAdd( aHlpEng, 'Component receiving tax values, whether' )
aAdd( aHlpEng, 'not apportioned' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Componente que recibira el valor de' )
aAdd( aHlpSpa, 'impuestos, si no se prorratea.' )

PutHelp( "PGV9_COMIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_COMIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Componente de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Componente de Flete.' )

PutHelp( "PGV9_DSCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Componente que receberá o valor de frete' )
aAdd( aHlpPor, 'mínimo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Component receiving minimum freight' )
aAdd( aHlpEng, 'value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Componente que recibira el valor de' )
aAdd( aHlpSpa, 'flete minimo.' )

PutHelp( "PGV9_COMMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_COMMIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Componente de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Componente de Flete.' )

PutHelp( "PGV9_DSCOMN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSCOMN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a forma de gravação do frete' )
aAdd( aHlpPor, 'mínimo' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates saving form of minimum' )
aAdd( aHlpEng, 'freight' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la forma de grabacion del flete' )
aAdd( aHlpSpa, 'minimo.' )

PutHelp( "PGV9_DIFMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DIFMIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o frete mínimo será calculado' )
aAdd( aHlpPor, 'considerando todo o romaneio ou se será' )
aAdd( aHlpPor, 'calculado por entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if minimum freight is' )
aAdd( aHlpEng, 'calculated considering all manifest or' )
aAdd( aHlpEng, 'if it is calculated per delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el flete minimo se calculara' )
aAdd( aHlpSpa, 'considerando toda la lista de embarque o' )
aAdd( aHlpSpa, 'si se calculara por entrega.' )

PutHelp( "PGV9_FREROM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_FREROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor do pedágio será' )
aAdd( aHlpPor, 'aplicado a cada entrega do romaneio ou' )
aAdd( aHlpPor, 'ao todo, desconsiderando as entregas.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the toll value is' )
aAdd( aHlpEng, 'applied to each manifest or to all,' )
aAdd( aHlpEng, 'discarding deliveries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor del peaje se aplicara' )
aAdd( aHlpSpa, 'en cada entrega de la lista de embarque' )
aAdd( aHlpSpa, 'o en su totalidad, desconsiderando las' )
aAdd( aHlpSpa, 'entregas.' )

PutHelp( "PGV9_PEDROM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_PEDROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o peso para o cálculo do' )
aAdd( aHlpPor, 'pedágio se será por "Negociação" ou por' )
aAdd( aHlpPor, '"Entrega"' )
aHlpEng := {}
aAdd( aHlpEng, 'Select weight for toll calculation' )
aAdd( aHlpEng, 'whether by Negotiation or Delivery' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccionar el peso para el calculo del' )
aAdd( aHlpSpa, 'peaje si sera por "Negociacion" o por' )
aAdd( aHlpSpa, '"Entrega".' )

PutHelp( "PGV9_PESPED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_PESPED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do componente que será usado para' )
aAdd( aHlpPor, 'gravar o valor calculado da taxa de' )
aAdd( aHlpPor, 'entrega por faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of component being used to save' )
aAdd( aHlpEng, 'calculated value of delivery range per' )
aAdd( aHlpEng, 'range.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del componente que se utilizara' )
aAdd( aHlpSpa, 'para grabar el valor calculado de la' )
aAdd( aHlpSpa, 'tasa de entrega por rango.' )

PutHelp( "PGV9_COMFXE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_COMFXE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do componente' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del componente.' )

PutHelp( "PGV9_DSCOFX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DSCOFX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor do frete será' )
aAdd( aHlpPor, 'calculado baseando-se na distância' )
aAdd( aHlpPor, 'percorrida, de forma que as entregas' )
aAdd( aHlpPor, 'serão consideradas apenas para cálculo' )
aAdd( aHlpPor, 'de valores adicionais.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the freight value is' )
aAdd( aHlpEng, 'calculated based on the distance' )
aAdd( aHlpEng, 'covered, for deliveries to be considered' )
aAdd( aHlpEng, 'only for calculation of additional' )
aAdd( aHlpEng, 'values.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor del flete se' )
aAdd( aHlpSpa, 'calculara basandose en la distancia' )
aAdd( aHlpSpa, 'recorrida, de tal manera que las' )
aAdd( aHlpSpa, 'entregas solo se consideraran para el' )
aAdd( aHlpSpa, 'calculo de valores adicionales.' )

PutHelp( "PGV9_FREVIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_FREVIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de valor que será' )
aAdd( aHlpPor, 'utilizado no frete viagem: maior cálculo' )
aAdd( aHlpPor, 'de frete ou maior tarifa de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of value to be used in' )
aAdd( aHlpEng, 'trip value: higher freight calculation' )
aAdd( aHlpEng, 'or higher freight fee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de valor que se utilizara' )
aAdd( aHlpSpa, 'en el flete viaje: mayor calculo de' )
aAdd( aHlpSpa, 'flete o mayor tarifa de flete.' )

PutHelp( "PGV9_TIPVAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_TIPVAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a forma de quantificação dos' )
aAdd( aHlpPor, 'cálculos de frete para o frete viagem:' )
aAdd( aHlpPor, 'um por romaneio ou um por entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates form of quantification of' )
aAdd( aHlpEng, 'freight calculation for trip freight:' )
aAdd( aHlpEng, 'one per manifest or one per delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la forma de cuantificacion de los' )
aAdd( aHlpSpa, 'calculos de flete para el flete viaje:' )
aAdd( aHlpSpa, 'uno por lista de embarque o uno por' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGV9_QTDCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_QTDCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a negociação foi registrada' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when negotiation was registered in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la negociacion se registro' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGV9_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a negociação foi registrada' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when negotiation was registered in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la que se registro la' )
aAdd( aHlpSpa, 'negociacion en el sistema.' )

PutHelp( "PGV9_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que registrou a negociação no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who registered negotiation in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que registro la negociacion en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGV9_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a negociação foi enviada para' )
aAdd( aHlpPor, 'aprovação ou não.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if the negotiation was sent' )
aAdd( aHlpEng, 'for approval or not.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se envio la negociacion para' )
aAdd( aHlpSpa, 'aprobacion o no.' )

PutHelp( "PGV9_ENVAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_ENVAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a negociação da tabela de' )
aAdd( aHlpPor, 'frete foi aprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when table negotiation of freight' )
aAdd( aHlpEng, 'table was approved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se aprobo la negociacion' )
aAdd( aHlpSpa, 'de la tabla de flete.' )

PutHelp( "PGV9_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_DTAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a negociação da tabela de' )
aAdd( aHlpPor, 'frete foi aprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when table negotiation of freight' )
aAdd( aHlpEng, 'table was approved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que se aprobo la negociacion de' )
aAdd( aHlpSpa, 'la tabla de flete.' )

PutHelp( "PGV9_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_HRAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que efetuou a aprovação' )
aAdd( aHlpPor, 'da negociação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who approved negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que realizo la' )
aAdd( aHlpSpa, 'aprobacion de la negociacion.' )

PutHelp( "PGV9_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo Reprovação Tabela de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Disapproval Reason Fright Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo Reprovacion Tabla de Flete.' )

PutHelp( "PGV9_MTVRPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GV9_MTVRPR" + CRLF

//
// Helps Tabela GVA
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionada a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual está vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGVA_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emitente da Tabela de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Table Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor de la Tabla de Flete.' )

PutHelp( "PGVA_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGVA_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Freight Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la tabla de flete.' )

PutHelp( "PGVA_DSTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_DSTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a tabela de frete é normal ou' )
aAdd( aHlpPor, 'de vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if freight table if regular' )
aAdd( aHlpEng, 'or link.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la tabla de flete es normal o' )
aAdd( aHlpSpa, 'de vinculo.' )

PutHelp( "PGVA_TPTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_TPTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a tabela de frete foi' )
aAdd( aHlpPor, 'negociada com o transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight table was negotiated' )
aAdd( aHlpEng, 'with carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la tabla de flete se' )
aAdd( aHlpSpa, 'negocio con el transportador.' )

PutHelp( "PGVA_DTNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_DTNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do contato na transportadora,' )
aAdd( aHlpPor, 'responsável pela tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of carrier contact, person in' )
aAdd( aHlpEng, 'charge of freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del contacto en la' )
aAdd( aHlpSpa, 'transportadora, responsable por la tabla' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGVA_NMCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_NMCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do profissional na empresa' )
aAdd( aHlpPor, 'responsável pela tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of professional in company in' )
aAdd( aHlpEng, 'charge of freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del profesional en la empresa' )
aAdd( aHlpSpa, 'responsable por la tabla de flete.' )

PutHelp( "PGVA_NMPROF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_NMPROF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de tratamento que será dados às' )
aAdd( aHlpPor, 'casas decimais dos valores de frete, à' )
aAdd( aHlpPor, 'partir da 3a casa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of treatment given to decimal' )
aAdd( aHlpEng, 'places of freight values from third' )
aAdd( aHlpEng, 'place.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de tratamiento que se aplicara a' )
aAdd( aHlpSpa, 'los  decimales de los valores de flete,' )
aAdd( aHlpSpa, 'a partir del tercer decimal.' )

PutHelp( "PGVA_TPARRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_TPARRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a tabela de frete foi' )
aAdd( aHlpPor, 'criada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight table was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se creo la tabla de flete.' )

PutHelp( "PGVA_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a tabela de frete foi' )
aAdd( aHlpPor, 'criada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight table was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que se creo la tabla de flete.' )

PutHelp( "PGVA_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que registrou a tabela' )
aAdd( aHlpPor, 'de frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who registered freight' )
aAdd( aHlpEng, 'table in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que registro la tabla' )
aAdd( aHlpSpa, 'de flete en el sistema.' )

PutHelp( "PGVA_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a tabela de frete foi' )
aAdd( aHlpPor, 'modificada pela última vez.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight table was last' )
aAdd( aHlpEng, 'modified.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la tabla de flete se' )
aAdd( aHlpSpa, 'modifico por ultima vez.' )

PutHelp( "PGVA_DTATU ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_DTATU " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a tabela de frete foi' )
aAdd( aHlpPor, 'modificada pela última vez.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight table was last' )
aAdd( aHlpEng, 'modified.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que la tabla de flete se' )
aAdd( aHlpSpa, 'modifico por ultima vez.' )

PutHelp( "PGVA_HRATU ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_HRATU " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que efetuou a' )
aAdd( aHlpPor, 'atualização da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who updated freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que realizo la' )
aAdd( aHlpSpa, 'actualizacion de la tabla de flete.' )

PutHelp( "PGVA_USUATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_USUATU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a tabela de frete foi enviada' )
aAdd( aHlpPor, 'para aprovação ou não.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if freight table was sent' )
aAdd( aHlpEng, 'for approval or not.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la tabla de flete se envio' )
aAdd( aHlpSpa, 'para aprobacion.' )

PutHelp( "PGVA_ENVAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_ENVAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a tabela de frete foi' )
aAdd( aHlpPor, 'aprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight table was approved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se aprobo la tabla de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGVA_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_DTAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a tabela de frete foi' )
aAdd( aHlpPor, 'aprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight table was approved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que se aprobo la tabla de flete.' )

PutHelp( "PGVA_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_HRAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que efetuou a aprovação' )
aAdd( aHlpPor, 'da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who approved freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que realizo la' )
aAdd( aHlpSpa, 'aprobacion de la tabla de flete.' )

PutHelp( "PGVA_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emitente da tabela de frete que será a' )
aAdd( aHlpPor, 'base para o vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer of freight table to be basis for' )
aAdd( aHlpEng, 'link.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor de la tabla de flete que sera la' )
aAdd( aHlpSpa, 'base para el vinculo.' )

PutHelp( "PGVA_EMIVIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_EMIVIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente da tabela base para' )
aAdd( aHlpPor, 'vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of issuer of table basis for link.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor de la tabla base para' )
aAdd( aHlpSpa, 'vinculo.' )

PutHelp( "PGVA_NMEMIV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_NMEMIV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da tabela de frete que será' )
aAdd( aHlpPor, 'utilizada como base para vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight table to be used as' )
aAdd( aHlpEng, 'basis for link.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la tabla de flete que se' )
aAdd( aHlpSpa, 'utilizara como base para vinculo.' )

PutHelp( "PGVA_TABVIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_TABVIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação da tabela de frete' )
aAdd( aHlpPor, 'quando esta for de vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates status of freight table it' )
aAdd( aHlpEng, 'is link.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion de la tabla de flete' )
aAdd( aHlpSpa, 'cuando esta fuera de vinculo.' )

PutHelp( "PGVA_SITVIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_SITVIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor padrão a ser multiplicado pelos' )
aAdd( aHlpPor, 'componentes da tabela de frete quando' )
aAdd( aHlpPor, 'tabela de vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Standard value to be multiplied by' )
aAdd( aHlpEng, 'components of freight table when it is' )
aAdd( aHlpEng, 'link table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor estandar que se multiplicara por' )
aAdd( aHlpSpa, 'los componentes de la tabla de flete' )
aAdd( aHlpSpa, 'cuando es tabla de vinculo.' )

PutHelp( "PGVA_VLMULT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_VLMULT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor padrão a ser adicionado nos' )
aAdd( aHlpPor, 'componentes da tabela de frete quando' )
aAdd( aHlpPor, 'tabela de vinculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Standard value to be added in components' )
aAdd( aHlpEng, 'of freight table when it is link table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor estandar que se agregara en los' )
aAdd( aHlpSpa, 'componentes de la tabla de flete cuando' )
aAdd( aHlpSpa, 'tabla de vinculo.' )

PutHelp( "PGVA_VLADIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_VLADIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com qualquer informação que' )
aAdd( aHlpPor, 'seja relevante em relação à tabela de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Fill out with any information relevant' )
aAdd( aHlpEng, 'regarding freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Rellenar con cualquier informacion que' )
aAdd( aHlpSpa, 'sea relevante con relacion a la tabla de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGVA_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo Reprovação Tabela de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Disapproval Reason Fright Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo Reprobacion Tabla de Flete.' )

PutHelp( "PGVA_MTVRPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVA_MTVRPR" + CRLF

//
// Helps Tabela GVB
//
aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGVB_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGVB_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o componente de' )
aAdd( aHlpPor, 'frete no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying component of freight in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el componente de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGVB_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do Componente' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Componente.' )

PutHelp( "PGVB_DSCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_DSCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor padrão a ser multiplicado pelo' )
aAdd( aHlpPor, 'componente equivalente da tabela de' )
aAdd( aHlpPor, 'frete base do vínculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Standard value to be multiplied by' )
aAdd( aHlpEng, 'component equivalent to table of freight' )
aAdd( aHlpEng, 'basis of bond.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor estandar que se multiplicara por' )
aAdd( aHlpSpa, 'el componente equivalente de la tabla de' )
aAdd( aHlpSpa, 'flete base del vinculo.' )

PutHelp( "PGVB_VLMULT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_VLMULT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor padrão a ser adicionado no' )
aAdd( aHlpPor, 'componente equivalente da tabela de' )
aAdd( aHlpPor, 'frete base do vinculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Standard value to be added in component' )
aAdd( aHlpEng, 'equivalent to table of freight basis of' )
aAdd( aHlpEng, 'bond.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor estandar que se agregara en el' )
aAdd( aHlpSpa, 'componente equivalente de la tabla de' )
aAdd( aHlpSpa, 'flete base del vinculo.' )

PutHelp( "PGVB_VLADIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVB_VLADIC" + CRLF

//
// Helps Tabela GVC
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVC_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o código da operação do' )
aAdd( aHlpPor, 'módulo de pátios e portarias.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el codigo de la' )
aAdd( aHlpSpa, 'operacion del modulo de patios y' )
aAdd( aHlpSpa, 'porterias.' )

PutHelp( "PGVC_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar a descrição da operação' )
aAdd( aHlpPor, 'do módulo de Pátios e Portárias.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la descripcion de la' )
aAdd( aHlpSpa, 'operacion del modulo de Patios y' )
aAdd( aHlpSpa, 'Porterias.' )

PutHelp( "PGVC_DSOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_DSOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o sentido da operação,' )
aAdd( aHlpPor, 'entrada ou saída.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el sentido de la' )
aAdd( aHlpSpa, 'operacion, entrada o salida.' )

PutHelp( "PGVC_SENTID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_SENTID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se é possivel vincular' )
aAdd( aHlpPor, 'Pontos de Controle a operação.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si es posible vincular' )
aAdd( aHlpSpa, 'Puntos de Control a la operacion.' )

PutHelp( "PGVC_VINCPC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_VINCPC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Obervações.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Obervaciones.' )

PutHelp( "PGVC_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVC_OBS   " + CRLF

//
// Helps Tabela GVD
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVD_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o código do Endereço de' )
aAdd( aHlpPor, 'Mercadoria.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el codigo de la' )
aAdd( aHlpSpa, 'Direccion de Mercaderia.' )

PutHelp( "PGVD_CDENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_CDENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do endereço da' )
aAdd( aHlpPor, 'mercadoria.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion de la direccion' )
aAdd( aHlpSpa, 'de la mercaderia.' )

PutHelp( "PGVD_DSENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_DSENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar a situação do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs address status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la situacion de la' )
aAdd( aHlpSpa, 'direccion.' )

PutHelp( "PGVD_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da ultima alteração da Situação.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la ultima modificacion de la' )
aAdd( aHlpSpa, 'Situacion.' )

PutHelp( "PGVD_DTSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_DTSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora da ultima alteração da Situação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of last modification of Situation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la ultima modificacion de la' )
aAdd( aHlpSpa, 'Situacion.' )

PutHelp( "PGVD_HRSIT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_HRSIT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Endereço está ocupado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if address is taken.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la Direccion esta ocupada.' )

PutHelp( "PGVD_IDOCUP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_IDOCUP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar a quantidade maxima de' )
aAdd( aHlpPor, 'posições em espera na fila do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs the maximum amount of' )
aAdd( aHlpEng, 'positions queued in the address line.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la cantidad maxima de' )
aAdd( aHlpSpa, 'posiciones a la espera en la cola de la' )
aAdd( aHlpSpa, 'direccion.' )

PutHelp( "PGVD_QTPOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_QTPOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o sentido do endereço.' )
aAdd( aHlpPor, 'Entrada, Saída ou Ambos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs way of address. Entry, Exit' )
aAdd( aHlpEng, 'or Both.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el sentido de la' )
aAdd( aHlpSpa, 'direccion. Entrada, Salida o Ambos.' )

PutHelp( "PGVD_SENTID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVD_SENTID" + CRLF

//
// Helps Tabela GVE
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVE_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o código do visitante a' )
aAdd( aHlpPor, 'ser cadastrado no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'It enables information code of visitor' )
aAdd( aHlpEng, 'to be registered in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el codigo del visitante' )
aAdd( aHlpSpa, 'que se registrara en el sistema.' )

PutHelp( "PGVE_CDVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_CDVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o nome do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "It enables information of visitor's" )
aAdd( aHlpEng, 'name!' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el nombre del' )
aAdd( aHlpSpa, 'visitante.' )

PutHelp( "PGVE_NMVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_NMVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o apelido do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "It enables information of visitor's last" )
aAdd( aHlpEng, 'name.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el apodo del visitante.' )

PutHelp( "PGVE_APVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_APVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a data de Implantação do' )
aAdd( aHlpPor, 'Visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "It displays visitor's date of" )
aAdd( aHlpEng, 'deployment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la fecha de Implantacion del' )
aAdd( aHlpSpa, 'Visitante.' )

PutHelp( "PGVE_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_DTIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o CPF do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "It enables information of visitor's CPF." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el RCPF del visitante.' )

PutHelp( "PGVE_CPF   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_CPF   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o nr do RG do' )
aAdd( aHlpPor, 'visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "It enables information of visitor's ID" )
aAdd( aHlpEng, 'RG card No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el nº de la C.I. del' )
aAdd( aHlpSpa, 'visitante.' )

PutHelp( "PGVE_RG    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_RG    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o Orgão Expedidor do RG.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter RG Issuing Agency.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Organismo Emisor de la C.I.' )

PutHelp( "PGVE_ORGEXP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_ORGEXP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se o Visitante é' )
aAdd( aHlpPor, 'Funcionário da Empresa.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if visitor is employee of the' )
aAdd( aHlpEng, 'company.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si el Visitante es' )
aAdd( aHlpSpa, 'Empleado de la Empresa.' )

PutHelp( "PGVE_IDFUNC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_IDFUNC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter visitor's address." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion del visitante.' )

PutHelp( "PGVE_ENDER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_ENDER " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o bairro do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter visitor's district." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el barrio del visitante.' )

PutHelp( "PGVE_BAIRRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_BAIRRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do Visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter visitor's CPF." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CP del Visitante.' )

PutHelp( "PGVE_CEP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_CEP   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade do' )
aAdd( aHlpPor, 'visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter the visitor city number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la ciudad del' )
aAdd( aHlpSpa, 'visitante.' )

PutHelp( "PGVE_NRCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_NRCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cidade do Visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "Visitor's city." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Ciudad del Visitante.' )

PutHelp( "PGVE_NMCID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_NMCID " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a unidade de federação do' )
aAdd( aHlpPor, 'visitante.' )
aHlpEng := {}
aAdd( aHlpEng, "Enter visitor's federative unit." )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la unidad del' )
aAdd( aHlpSpa, 'Estado/Provincia/Region del visitante.' )

PutHelp( "PGVE_UF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_UF    " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do telefone principal' )
aAdd( aHlpPor, 'para contato com o visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter main phone number to contact' )
aAdd( aHlpEng, 'visitor.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del telefono' )
aAdd( aHlpSpa, 'principal para contacto con el' )
aAdd( aHlpSpa, 'visitante.' )

PutHelp( "PGVE_FONE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_FONE  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observações a respeito do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Notes regarding visitor.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observaciones al respecto del visitante.' )

PutHelp( "PGVE_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVE_OBS   " + CRLF

//
// Helps Tabela GVF
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del punto de control.' )

PutHelp( "PGVF_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do Ponto de' )
aAdd( aHlpPor, 'Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del Punto de' )
aAdd( aHlpSpa, 'Control.' )

PutHelp( "PGVF_DSPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_DSPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indicar se será permitido vincular' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate if Issuer can be linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indicar si se permitira vincular el' )
aAdd( aHlpSpa, 'Emisor.' )

PutHelp( "PGVF_IDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se poderá vincular perguntas ao' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if questions to point of' )
aAdd( aHlpEng, 'control can be linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se podra vincular preguntas al' )
aAdd( aHlpSpa, 'punto de control.' )

PutHelp( "PGVF_IDPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se valida peso mínimo para o' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if minimum weight is' )
aAdd( aHlpEng, 'validated for point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se valida el peso minimo para' )
aAdd( aHlpSpa, 'el punto de control.' )

PutHelp( "PGVF_IDPEMI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDPEMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se valida peso maximo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if maximum weight is' )
aAdd( aHlpEng, 'validated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se valida peso maximo.' )

PutHelp( "PGVF_IDPEMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDPEMA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Variação de peso minimo (%).' )
aHlpEng := {}
aAdd( aHlpEng, 'Variation of Minimum Weight (%)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Variacion de peso minimo (%).' )

PutHelp( "PGVF_PCPEMI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_PCPEMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Variação de peso máximo (%).' )
aHlpEng := {}
aAdd( aHlpEng, 'Variation of Maximum Weight (%)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Variacion de peso maximo (%).' )

PutHelp( "PGVF_PCPEMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_PCPEMA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o valor do peso minimo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the minimum weight value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el valor del peso' )
aAdd( aHlpSpa, 'minimo.' )

PutHelp( "PGVF_VLPEMI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_VLPEMI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar o peso maximo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the maximum weight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el peso maximo.' )

PutHelp( "PGVF_VLPEMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_VLPEMA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será possivel' )
aAdd( aHlpPor, 'vincular endereço de mercadoria neste' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if address of good can be' )
aAdd( aHlpEng, 'linked in this point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si sera posible' )
aAdd( aHlpSpa, 'vincular la direccion de la mercaderia' )
aAdd( aHlpSpa, 'en este punto de control.' )

PutHelp( "PGVF_IDINEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDINEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se registra o atendimento do' )
aAdd( aHlpPor, 'endereço vinculado ao ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if address service linked' )
aAdd( aHlpEng, 'to point of control is registered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se registra la atencion de la' )
aAdd( aHlpSpa, 'direccion vinculada al punto de control.' )

PutHelp( "PGVF_IDATEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDATEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se a situação da' )
aAdd( aHlpPor, 'movimentação é alterada para Endereçado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if transfer status is changed' )
aAdd( aHlpEng, 'for addressed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si la situacion del' )
aAdd( aHlpSpa, 'movimiento se modifica a Dirigido.' )

PutHelp( "PGVF_IDENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a situação da movimentação é' )
aAdd( aHlpPor, 'alterada para Movimentado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if transfer status is' )
aAdd( aHlpEng, 'changed to Transferred.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la situacion del movimientos' )
aAdd( aHlpSpa, 'se modifica a Movido.' )

PutHelp( "PGVF_IDMOVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDMOVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a situação da movimentação é' )
aAdd( aHlpPor, 'alterada para Concluido.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if transfer status is' )
aAdd( aHlpEng, 'changed to Concluded.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la situacion del movimiento se' )
aAdd( aHlpSpa, 'modifica a Concluido.' )

PutHelp( "PGVF_IDCONC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDCONC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a situação da movimentação é' )
aAdd( aHlpPor, 'alterada para Em Fila.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if transfer status is' )
aAdd( aHlpEng, 'changed to In Line.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la situacion del movimiento se' )
aAdd( aHlpSpa, 'modifica a  En Cola.' )

PutHelp( "PGVF_IDFILA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDFILA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a quantidade de documentos de' )
aAdd( aHlpPor, 'carga será validada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if amount of load documents' )
aAdd( aHlpEng, 'is validated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se validara la cantidad de' )
aAdd( aHlpSpa, 'documentos de carga.' )

PutHelp( "PGVF_IDQTDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDQTDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se deve ser vinculado documento' )
aAdd( aHlpPor, 'de carga nesta operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if load document is linked' )
aAdd( aHlpEng, 'in this operation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si debe vincularse el documento' )
aAdd( aHlpSpa, 'de carga en esta operacion.' )

PutHelp( "PGVF_IDVIDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDVIDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se controla chamada para' )
aAdd( aHlpPor, 'comparecer ao endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if call to appear at the' )
aAdd( aHlpEng, 'address is controlled' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se controla la llamada para' )
aAdd( aHlpSpa, 'comparecer a la direccion.' )

PutHelp( "PGVF_IDCHAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDCHAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o ponto de controle está não' )
aAdd( aHlpPor, 'OK.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if point of control is not' )
aAdd( aHlpEng, 'OK.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el punto de control no esta' )
aAdd( aHlpSpa, 'OK.' )

PutHelp( "PGVF_IDIMPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDIMPE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se permite que o ponto de' )
aAdd( aHlpPor, 'controle seja vinculado a uma' )
aAdd( aHlpPor, 'ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if point of control can be' )
aAdd( aHlpEng, 'linked to an occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se permite que el punto de' )
aAdd( aHlpSpa, 'control se vincule a una ocurrencia.' )

PutHelp( "PGVF_IDOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDOCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se é obrigatória a informação do' )
aAdd( aHlpPor, 'hodômetro do veículo neste ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicate vehicle odometer in this' )
aAdd( aHlpEng, 'point of control is a mandatory' )
aAdd( aHlpEng, 'information.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si es obligatoria la informacion' )
aAdd( aHlpSpa, 'del hodometro del vehiculo en este punto' )
aAdd( aHlpSpa, 'de control.' )

PutHelp( "PGVF_IDHODO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVF_IDHODO" + CRLF

//
// Helps Tabela GVG
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVG_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código da pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying question code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la pregunta.' )

PutHelp( "PGVG_CDPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVG_CDPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição da Pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of question.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion de la Pregunta.' )

PutHelp( "PGVG_DSPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVG_DSPERG" + CRLF

//
// Helps Tabela GVH
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies question.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la pregunta.' )

PutHelp( "PGVH_CDPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_CDPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGVH_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Question description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la pregunta.' )

PutHelp( "PGVH_DSPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_DSPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'VIRTUAL - Descrição do ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'VIRTUAL - Description of control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'VIRTUAL - Descripcion del punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGVH_DSPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_DSPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a pergunta é impeditiva para o' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if question is a hindrance for' )
aAdd( aHlpEng, 'control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la pregunta esé impeditiva' )
aAdd( aHlpSpa, 'para el punto de control.' )

PutHelp( "PGVH_IDIMPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVH_IDIMPE" + CRLF

//
// Helps Tabela GVI
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Operação que será' )
aAdd( aHlpPor, 'configurada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of operation to be' )
aAdd( aHlpEng, 'configured.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Operacion que' )
aAdd( aHlpSpa, 'se configurara.' )

PutHelp( "PGVI_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição da Operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying operation description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion de la Operacion.' )

PutHelp( "PGVI_DSOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_DSOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a sequencia do ponto de' )
aAdd( aHlpPor, 'controle vinculado a operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying sequence of point of control' )
aAdd( aHlpEng, 'linked to operation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la secuencia del punto de' )
aAdd( aHlpSpa, 'control vinculado a la operacion.' )

PutHelp( "PGVI_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indicar se é obrigatório o agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicate if scheduling is mandatory.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indicar si es obligatoria la' )
aAdd( aHlpSpa, 'programacion.' )

PutHelp( "PGVI_IDOBAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_IDOBAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se consiste a data e hora do' )
aAdd( aHlpPor, 'agendamento em relação à data e hora da' )
aAdd( aHlpPor, 'movimentação, quando a configuração for' )
aAdd( aHlpPor, 'associada a esta última.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates if schedule date and time' )
aAdd( aHlpEng, 'consists the movement date and time,' )
aAdd( aHlpEng, 'when configuration is associated to the' )
aAdd( aHlpEng, 'latter.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la fecha y hora de la' )
aAdd( aHlpSpa, 'programacion coincide con la fecha y' )
aAdd( aHlpSpa, 'hora del movimiento, cuando la' )
aAdd( aHlpSpa, 'configuracion se vincula a esta ultima.' )

PutHelp( "PGVI_IDCOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_IDCOAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de horas negativas toleradas' )
aAdd( aHlpPor, 'em relação ao agendamento (quando' )
aAdd( aHlpPor, 'movimentação está atrasada em relação ao' )
aAdd( aHlpPor, 'agendamento).' )
aHlpEng := {}
aAdd( aHlpEng, 'Quantity of negative hours tolerated' )
aAdd( aHlpEng, 'based on the schedule (when movement is' )
aAdd( aHlpEng, 'delayed based on the schedule).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de horas negativas toleradas' )
aAdd( aHlpSpa, 'con relacion a la programacion (cuando' )
aAdd( aHlpSpa, 'el movimiento esta atrasado con relacion' )
aAdd( aHlpSpa, 'a la programacion).' )

PutHelp( "PGVI_QTHRNE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_QTHRNE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de horas positivas toleradas' )
aAdd( aHlpPor, 'em relação ao agendamento (quando' )
aAdd( aHlpPor, 'movimentação está adiantada em relação' )
aAdd( aHlpPor, 'ao agendamento).' )
aHlpEng := {}
aAdd( aHlpEng, 'Quantity of positive hours tolerated' )
aAdd( aHlpEng, 'based on the schedule (when movement is' )
aAdd( aHlpEng, 'in advance based on the schedule).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de horas positivas toleradas' )
aAdd( aHlpSpa, 'con relacion a la programacion (cuando' )
aAdd( aHlpSpa, 'el movimiento esta anticipado con' )
aAdd( aHlpSpa, 'relacion a la programacion).' )

PutHelp( "PGVI_QTHRPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_QTHRPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se bloqueia a movimentação por' )
aAdd( aHlpPor, 'divergência na quantidade de documentos' )
aAdd( aHlpPor, 'de carga entre os pontos de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates whether or not to block' )
aAdd( aHlpEng, 'movements based on discrepancies in the' )
aAdd( aHlpEng, 'number of shipping documents between' )
aAdd( aHlpEng, 'control points.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se bloquea el movimiento por' )
aAdd( aHlpSpa, 'divergencia en la cantidad de documentos' )
aAdd( aHlpSpa, 'de carga entre los puntos de control.' )

PutHelp( "PGVI_IDBLQT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVI_IDBLQT" + CRLF

//
// Helps Tabela GVJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies branch of company' )
aAdd( aHlpEng, 'that uses the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código da operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays operation code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la operacion.' )

PutHelp( "PGVJ_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a sequencia do ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying sequence of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la secuencia del punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGVJ_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform code of control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del punto de control.' )

PutHelp( "PGVJ_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Control point description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del punto de control.' )

PutHelp( "PGVJ_DSPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_DSPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica como o ponto de controle será' )
aAdd( aHlpPor, 'acessado de outros pontos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates how point of control is' )
aAdd( aHlpEng, 'accessed from other points.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica como el punto de control se' )
aAdd( aHlpSpa, 'accedera de otros puntos.' )

PutHelp( "PGVJ_IDACES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_IDACES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de passagem ou execução do' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of passage or execution of' )
aAdd( aHlpEng, 'control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de pasaje o ejecucion del' )
aAdd( aHlpSpa, 'punto de control.' )

PutHelp( "PGVJ_ORDEM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_ORDEM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se será obrigatório ter uma' )
aAdd( aHlpPor, 'ocorrencia para o ponto de controle' )
aAdd( aHlpPor, 'impeditivo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if an occurrence for' )
aAdd( aHlpEng, 'hindered point of control is mandatory.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si sera obligatorio tener una' )
aAdd( aHlpSpa, 'ocurrencia para el punto de control' )
aAdd( aHlpSpa, 'impeditivo.' )

PutHelp( "PGVJ_OBOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVJ_OBOCOR" + CRLF

//
// Helps Tabela GVK
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVK_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o endereço da' )
aAdd( aHlpPor, 'mercadoria (doca).' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying address of good (dock).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la direccion de la' )
aAdd( aHlpSpa, 'mercaderia (darsena).' )

PutHelp( "PGVK_CDENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_CDENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial da posição da fila.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential No. of queue position.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de la posicion de la' )
aAdd( aHlpSpa, 'cola.' )

PutHelp( "PGVK_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o numero do movimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying transfer No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el numero del movimiento.' )

PutHelp( "PGVK_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do Ponto de Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo del Punto de Control.' )

PutHelp( "PGVK_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial da posição da fila.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential No. of queue position.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de la posicion de la' )
aAdd( aHlpSpa, 'cola.' )

PutHelp( "PGVK_NRPOS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_NRPOS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do Ponto de Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of Point of Control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del Punto de Control.' )

PutHelp( "PGVK_PTSEQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_PTSEQ " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a posição foi ocupada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when position was occupied' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que se ocupo la posicion.' )

PutHelp( "PGVK_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVK_DTCRIA" + CRLF

//
// Helps Tabela GVL
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emitente para o' )
aAdd( aHlpPor, 'qual será criado o agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of issuer to which scheduling' )
aAdd( aHlpEng, 'is being created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor para el' )
aAdd( aHlpSpa, 'cual se creara la programacion.' )

PutHelp( "PGVL_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nome do emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays name of issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el nombre del emisor.' )

PutHelp( "PGVL_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta se o emitente é um' )
aAdd( aHlpPor, 'transportador, cliente ou autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays if Issuer is Carrier,' )
aAdd( aHlpEng, 'Customer or Autonomous.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra si el emisor es un' )
aAdd( aHlpSpa, 'transportador, cliente o autonomo.' )

PutHelp( "PGVL_TPEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_TPEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da operação para a' )
aAdd( aHlpPor, 'qual será criada o agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of operation to which the' )
aAdd( aHlpEng, 'scheduling is created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la operacion para' )
aAdd( aHlpSpa, 'la cual se creara la programacion.' )

PutHelp( "PGVL_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição da operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying operation description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion de la operacion.' )

PutHelp( "PGVL_DESOPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DESOPE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o periodicidade da recorrencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter periodicity of recurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la periodicidad de la' )
aAdd( aHlpSpa, 'recurrencia.' )

PutHelp( "PGVL_PERIOD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_PERIOD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite Ativar ou Inativar a recorrência' )
aAdd( aHlpPor, 'de agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'It enables the Activation or' )
aAdd( aHlpEng, 'Deactivation of scheduling recurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite Activar o Inactivar la' )
aAdd( aHlpSpa, 'recurrencia de programacion.' )

PutHelp( "PGVL_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o 1º dia para gerar o' )
aAdd( aHlpPor, 'agendamento com data para o dia' )
aAdd( aHlpPor, 'informado para o mês corrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs 1st day to generate' )
aAdd( aHlpEng, 'scheduling with date for day entered for' )
aAdd( aHlpEng, 'current month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el 1º dia para generar' )
aAdd( aHlpSpa, 'la programacion con fecha para el dia' )
aAdd( aHlpSpa, 'informado para el mes corriente.' )

PutHelp( "PGVL_DIA1  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DIA1  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora do 1º dia para' )
aAdd( aHlpPor, 'gerar o agendamento com a hora' )
aAdd( aHlpPor, 'informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time of 1st day to generate' )
aAdd( aHlpEng, 'scheduling with time entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora del 1º dia para' )
aAdd( aHlpSpa, 'generar la programacion con la hora' )
aAdd( aHlpSpa, 'informada.' )

PutHelp( "PGVL_HR1   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HR1   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o 2º dia para gerar o' )
aAdd( aHlpPor, 'agendamento com data para o dia' )
aAdd( aHlpPor, 'informado para o mês corrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs 2nd day to generate' )
aAdd( aHlpEng, 'scheduling with date for day entered for' )
aAdd( aHlpEng, 'current month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el 2º dia para generar' )
aAdd( aHlpSpa, 'la programacion con fecha para el dia' )
aAdd( aHlpSpa, 'informado para el mes corriente.' )

PutHelp( "PGVL_DIA2  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DIA2  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora do 2º dia para' )
aAdd( aHlpPor, 'gerar o agendamento com a hora' )
aAdd( aHlpPor, 'informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time of 2nd day to generate' )
aAdd( aHlpEng, 'scheduling with time entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora del 2º dia para' )
aAdd( aHlpSpa, 'generar la programacion con la hora' )
aAdd( aHlpSpa, 'informada.' )

PutHelp( "PGVL_HR2   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HR2   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o 3º dia para gerar o' )
aAdd( aHlpPor, 'agendamento com data para o dia' )
aAdd( aHlpPor, 'informado para o mês corrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs 3rd day to generate' )
aAdd( aHlpEng, 'scheduling with date for day entered for' )
aAdd( aHlpEng, 'current month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el 3º dia para generar' )
aAdd( aHlpSpa, 'la programacion con fecha para el dia' )
aAdd( aHlpSpa, 'informado para el mes corriente.' )

PutHelp( "PGVL_DIA3  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DIA3  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora do 3º dia para' )
aAdd( aHlpPor, 'gerar o agendamento com a hora' )
aAdd( aHlpPor, 'informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time of 3rd day to generate' )
aAdd( aHlpEng, 'scheduling with time entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora del 3º dia para' )
aAdd( aHlpSpa, 'generar la programacion con la hora' )
aAdd( aHlpSpa, 'informada.' )

PutHelp( "PGVL_HR3   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HR3   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o 4º dia para gerar o' )
aAdd( aHlpPor, 'agendamento com data para o dia' )
aAdd( aHlpPor, 'informado para o mês corrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs 4th day to generate' )
aAdd( aHlpEng, 'scheduling with date for the day entered' )
aAdd( aHlpEng, 'for current month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el 4º dia para generar' )
aAdd( aHlpSpa, 'la programacion con fecha para el dia' )
aAdd( aHlpSpa, 'informado para el mes corriente.' )

PutHelp( "PGVL_DIA4  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DIA4  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora do 4º dia para' )
aAdd( aHlpPor, 'gerar o agendamento com a hora' )
aAdd( aHlpPor, 'informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time of 4th day to generate' )
aAdd( aHlpEng, 'scheduling with time entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora del 4º dia para' )
aAdd( aHlpSpa, 'generar la programacion con la hora' )
aAdd( aHlpSpa, 'informada.' )

PutHelp( "PGVL_HR4   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HR4   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar o 5º dia para gerar o' )
aAdd( aHlpPor, 'agendamento com data para o dia' )
aAdd( aHlpPor, 'informado para o mês corrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs 4th day to generate' )
aAdd( aHlpEng, 'scheduling with date for the day entered' )
aAdd( aHlpEng, 'for current month.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar el 5º dia para generar' )
aAdd( aHlpSpa, 'la programacion con fecha para el dia' )
aAdd( aHlpSpa, 'informado para el mes corriente.' )

PutHelp( "PGVL_DIA5  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_DIA5  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora do 5º dia para' )
aAdd( aHlpPor, 'gerar o agendamento com a hora' )
aAdd( aHlpPor, 'informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time of 5th day to generate' )
aAdd( aHlpEng, 'scheduling with time entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora del 5º dia para' )
aAdd( aHlpSpa, 'generar la programacion con la hora' )
aAdd( aHlpSpa, 'informada.' )

PutHelp( "PGVL_HR5   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HR5   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para a segunda-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if scheduling is generated' )
aAdd( aHlpEng, 'for Monday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara' )
aAdd( aHlpSpa, 'programacion para el lunes.' )

PutHelp( "PGVL_IDSEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDSEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento da segunda-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time when Monday scheduling' )
aAdd( aHlpEng, 'is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del dia lunes.' )

PutHelp( "PGVL_HRSEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRSEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para a segunda-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if scheduling is generated' )
aAdd( aHlpEng, 'for Monday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el dia lunes.' )

PutHelp( "PGVL_IDTER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDTER " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento da segunda-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time when Monday scheduling' )
aAdd( aHlpEng, 'is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del dia lunes.' )

PutHelp( "PGVL_HRTER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRTER " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para a quarta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if the scheduling is' )
aAdd( aHlpEng, 'generated for Wednesday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el miercoles.' )

PutHelp( "PGVL_IDQUA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDQUA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento da quarta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs time that scheduling of' )
aAdd( aHlpEng, 'Wednesday is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora que se generara' )
aAdd( aHlpSpa, 'la programacion del miercoles.' )

PutHelp( "PGVL_HRQUA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRQUA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para a quinta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if the scheduling is' )
aAdd( aHlpEng, 'generated for Thursday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el jueves.' )

PutHelp( "PGVL_IDQUI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDQUI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento da quinta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the time of schedule generation' )
aAdd( aHlpEng, 'for Thursday.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del jueves.' )

PutHelp( "PGVL_HRQUI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRQUI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para a sexta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs if a schedule for Friday is' )
aAdd( aHlpEng, 'generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el viernes.' )

PutHelp( "PGVL_IDSEX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDSEX " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento da sexta-feira.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the time the schedule for' )
aAdd( aHlpEng, 'Fridays is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del viernes.' )

PutHelp( "PGVL_HRSEX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRSEX " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para o sábado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs if a schedule for Saturday is' )
aAdd( aHlpEng, 'generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el sabado.' )

PutHelp( "PGVL_IDSAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDSAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento do sábado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the time the schedule for' )
aAdd( aHlpEng, 'Saturday is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del sabado.' )

PutHelp( "PGVL_HRSAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRSAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se será gerado' )
aAdd( aHlpPor, 'agendamento para o domingo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs if a schedule for Sunday is' )
aAdd( aHlpEng, 'generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se generara la' )
aAdd( aHlpSpa, 'programacion para el domingo.' )

PutHelp( "PGVL_IDDOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_IDDOM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permitie informar a hora que será gerado' )
aAdd( aHlpPor, 'o agendamento do domingo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informs the time a schedule for Sunday' )
aAdd( aHlpEng, 'is generated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar la hora en que se' )
aAdd( aHlpSpa, 'generara la programacion del domingo.' )

PutHelp( "PGVL_HRDOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_HRDOM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o usuário que' )
aAdd( aHlpPor, 'cadastrou/alterou a recorrência de' )
aAdd( aHlpPor, 'agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays user that registered/changed' )
aAdd( aHlpEng, 'the scheduling recurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el usuario que registro/modifico' )
aAdd( aHlpSpa, 'la recurrencia de programacion.' )

PutHelp( "PGVL_USUAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVL_USUAR " + CRLF

//
// Helps Tabela GVM
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVM_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo do restringido:' )
aAdd( aHlpPor, 'Emitente, Motorista/Ajudante ou' )
aAdd( aHlpPor, 'Visitante.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar cual el tipo del restringido:' )
aAdd( aHlpSpa, 'Emitente, Conductor/Ayudante o' )
aAdd( aHlpSpa, 'Visitante.' )

PutHelp( "PGVM_TPEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_TPEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código Emitente,' )
aAdd( aHlpPor, 'Motorista/Ajudante ou Visitante ao qual' )
aAdd( aHlpPor, 'será atribuída a restrição.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo Emitente,' )
aAdd( aHlpSpa, 'Conductor/Ayudante o Visitante al cual' )
aAdd( aHlpSpa, 'se atribuira la restriccion.' )

PutHelp( "PGVM_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição do emitente' )
aAdd( aHlpPor, 'vinculado a restrição.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del emisor' )
aAdd( aHlpSpa, 'vinculado a la restriccion.' )

PutHelp( "PGVM_DSEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_DSEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de inicio da vigência da' )
aAdd( aHlpPor, 'restrição.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha inicial de la vigencia' )
aAdd( aHlpSpa, 'de la restriccion.' )

PutHelp( "PGVM_DTINRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_DTINRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data final da vigência da' )
aAdd( aHlpPor, 'restrição.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha final de la vigencia' )
aAdd( aHlpSpa, 'de la restriccion.' )

PutHelp( "PGVM_DTFIRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_DTFIRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a restrição bloqueia a' )
aAdd( aHlpPor, 'utilização do emitente ou somente' )
aAdd( aHlpPor, 'alerta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates whether restriction blocks the' )
aAdd( aHlpEng, 'use of issuer or user is warned about' )
aAdd( aHlpEng, 'it.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la restriccion bloquea la' )
aAdd( aHlpSpa, 'utilizacion del emisor o solo alerta.' )

PutHelp( "PGVM_IDBLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_IDBLOQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar detalhadamente a restrição.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar detalladamente la restriccion.' )

PutHelp( "PGVM_RESTRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVM_RESTRI" + CRLF

//
// Helps Tabela GVN
//
aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código da filial do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays system branch code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la sucursal del' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGVN_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVN_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da Tabela Suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Suframa Table code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la Tabla Suframa.' )

PutHelp( "PGVN_TABSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVN_TABSUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descrição da tabela Suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter Suframa Table description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion de la tabla' )
aAdd( aHlpSpa, 'Suframa.' )

PutHelp( "PGVN_DESSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVN_DESSUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de inicio da vigência da' )
aAdd( aHlpPor, 'tabela.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter date to start table effectiveness.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de inicio de la' )
aAdd( aHlpSpa, 'vigencia de la tabla.' )

PutHelp( "PGVN_INIVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVN_INIVIG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data final da vigência da' )
aAdd( aHlpPor, 'tabela.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter date to end table effectiveness.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha final de la vigencia' )
aAdd( aHlpSpa, 'de la tabla.' )

PutHelp( "PGVN_FINVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVN_FINVIG" + CRLF

//
// Helps Tabela GVO
//
aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código da filial do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays system branch code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la sucursal del' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGVO_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código da tabela suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays suframa table code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la tabla suframa.' )

PutHelp( "PGVO_TABSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_TABSUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia da Faixa de Valores da Tabela' )
aAdd( aHlpPor, 'Suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of Values Range of Suframa' )
aAdd( aHlpEng, 'Table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia de la Faja de Valores de la' )
aAdd( aHlpSpa, 'Tabla Suframa.' )

PutHelp( "PGVO_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor inicial da mercadoria a' )
aAdd( aHlpPor, 'ser considerado para assumir a taxa' )
aAdd( aHlpPor, 'suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter merchandise initial value to be' )
aAdd( aHlpEng, 'considered to use suframa rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor inicial de la' )
aAdd( aHlpSpa, 'mercaderia que se considerara para' )
aAdd( aHlpSpa, 'asumir la tasa suframa.' )

PutHelp( "PGVO_VALINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_VALINI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor Final da mercadoria a' )
aAdd( aHlpPor, 'ser considerado para assumir a taxa' )
aAdd( aHlpPor, 'suframa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter merchandise final value to be' )
aAdd( aHlpEng, 'considered to use suframa rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor Final de la mercaderia' )
aAdd( aHlpSpa, 'que se considerara para asumir la tasa' )
aAdd( aHlpSpa, 'suframa.' )

PutHelp( "PGVO_VALFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_VALFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor da taxa suframa para a' )
aAdd( aHlpPor, 'faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Entern suframa rate value for the range.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de la tasa suframa' )
aAdd( aHlpSpa, 'para el intervalo.' )

PutHelp( "PGVO_VALTAX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVO_VALTAX" + CRLF

//
// Helps Tabela GVP
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGVP_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVP_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do usuário que possui permissão' )
aAdd( aHlpPor, 'ao ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of user with permission to the' )
aAdd( aHlpEng, 'control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del usuario que posee permiso al' )
aAdd( aHlpSpa, 'punto de control.' )

PutHelp( "PGVP_CDUSUR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVP_CDUSUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que possui permissão ao' )
aAdd( aHlpPor, 'ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user with permission to the' )
aAdd( aHlpEng, 'control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que posee permiso al' )
aAdd( aHlpSpa, 'punto de control.' )

PutHelp( "PGVP_NOMUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVP_NOMUSR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Ponto de Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Punto de Control.' )

PutHelp( "PGVP_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVP_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Ponto de Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Control Point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Punto de Control.' )

PutHelp( "PGVP_DSPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVP_DSPTCT" + CRLF

//
// Helps Tabela GVT
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código ou a sigla que' )
aAdd( aHlpPor, 'representa a espécie de documento de' )
aAdd( aHlpPor, 'frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code or acronym representing type' )
aAdd( aHlpEng, 'of freight document in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo o la sigla que' )
aAdd( aHlpSpa, 'representa la especie de documento de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGVT_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVT_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar uma descriçao para a espécie de' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description for type of freight' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar una descripcion para la especie' )
aAdd( aHlpSpa, 'de documento de flete.' )

PutHelp( "PGVT_DSESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVT_DSESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a situaçao da especie de' )
aAdd( aHlpPor, 'documento de frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter special status of freight document' )
aAdd( aHlpEng, 'in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la situacion de la especie de' )
aAdd( aHlpSpa, 'documento de flete en el sistema.' )

PutHelp( "PGVT_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVT_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo de imposto de' )
aAdd( aHlpPor, 'acordo com us abrangência' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter tax type according to extension' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de impuesto de acuerdo' )
aAdd( aHlpSpa, 'con el alcance.' )

PutHelp( "PGVT_TPIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GVT_TPIMP " + CRLF

//
// Helps Tabela GW0
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PGW0_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW0_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da tabela de referência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la tabla de referencia' )

PutHelp( "PGW0_TABELA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW0_TABELA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valores da chave da tabela' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Valores de la clave de la tabla' )

PutHelp( "PGW0_CHAVE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW0_CHAVE " + CRLF

//
// Helps Tabela GW1
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de documento' )
aAdd( aHlpSpa, 'de carga.' )

PutHelp( "PGW1_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emissor do' )
aAdd( aHlpPor, 'documento de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor del' )
aAdd( aHlpSpa, 'documento de cargas.' )

PutHelp( "PGW1_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emissor do Documento de Cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Issuer of Load Document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor del Documento de' )
aAdd( aHlpSpa, 'Cargas.' )

PutHelp( "PGW1_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data em que o documento foi' )
aAdd( aHlpPor, 'emitido' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter date when document was issued' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha en que se emitio el' )
aAdd( aHlpSpa, 'documento.' )

PutHelp( "PGW1_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de cargas,' )
aAdd( aHlpPor, 'se possuir' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'cargas, si existiera.' )

PutHelp( "PGW1_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW1_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a origem do documento em' )
aAdd( aHlpPor, 'relaçao ao sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter document origin regarding system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el origen del documento con' )
aAdd( aHlpSpa, 'relacion al sistema.' )

PutHelp( "PGW1_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of load document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del documento de cargas en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW1_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica o' )
aAdd( aHlpPor, 'remetente do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code identifying sender of load' )
aAdd( aHlpEng, 'document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo que identifica el' )
aAdd( aHlpSpa, 'remitente del documento de cargas en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW1_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente da Carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Load Sender' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Remitente de la Carga.' )

PutHelp( "PGW1_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica a' )
aAdd( aHlpPor, 'região no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies region in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo que identifica la' )
aAdd( aHlpSpa, 'region en el sistema.' )

PutHelp( "PGW1_NRREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRREG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código que identifica o' )
aAdd( aHlpPor, 'destinatário do documento de cargas no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code identifying recipient of load' )
aAdd( aHlpEng, 'document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo que identifica el' )
aAdd( aHlpSpa, 'destinatario del documento de cargas en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGW1_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do destinatário da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Load Recipient' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del destinatario de la carga.' )

PutHelp( "PGW1_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de frete realizado para' )
aAdd( aHlpPor, 'a carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of freight performed for load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de flete realizado para' )
aAdd( aHlpSpa, 'la carga.' )

PutHelp( "PGW1_TPFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do romaneio de cargas ao qual o' )
aAdd( aHlpPor, 'documento de cargas está vinculado' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of manifest to which load' )
aAdd( aHlpEng, 'document is linked' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la lista de embarque de cargas' )
aAdd( aHlpSpa, 'a la cual esta vinculado el documento de' )
aAdd( aHlpSpa, 'cargas.' )

PutHelp( "PGW1_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_NRROM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da implantaçao do documento de' )
aAdd( aHlpPor, 'cargas no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Implementation date of load document in' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la implantacion del documento' )
aAdd( aHlpSpa, 'de cargas en el sistema.' )

PutHelp( "PGW1_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de implantação do Documento de' )
aAdd( aHlpPor, 'Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of implementation of Load Document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de implantacion del Documento de' )
aAdd( aHlpSpa, 'Carga.' )

PutHelp( "PGW1_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o documento de cargas foi' )
aAdd( aHlpPor, 'enviado para a transportadora via EDI' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if load document was sent to' )
aAdd( aHlpEng, 'carrier via EDI' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el documento de cargas se' )
aAdd( aHlpSpa, 'envio a la transportadora por EDI.' )

PutHelp( "PGW1_ENVEDI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENVEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual a finalidade de uso da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter purpose of load use' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la finalidad de uso de la' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW1_USO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USO   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a espécie da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter load type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la especie de la carga.' )

PutHelp( "PGW1_DSESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DSESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de volumes da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter amount of load volume' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la cantidad de volumenes de la' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW1_QTVOL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_QTVOL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar um número de agrupamento,' )
aAdd( aHlpPor, 'quando houver a consolidaçao de mais de' )
aAdd( aHlpPor, 'um documento de cargas em um único' )
aAdd( aHlpPor, 'carregamento para cálculo do frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of grouping when there is' )
aAdd( aHlpEng, 'consolidation of more than one load' )
aAdd( aHlpEng, 'document in a single loading for freight' )
aAdd( aHlpEng, 'calculation' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar un numero de agrupacion, cuando' )
aAdd( aHlpSpa, 'exista la consolidacion de mas de un' )
aAdd( aHlpSpa, 'documento de cargas en un unico' )
aAdd( aHlpSpa, 'cargamento para calculo del flete.' )

PutHelp( "PGW1_CARREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_CARREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a região comercial a qual o' )
aAdd( aHlpPor, 'documento de cargas está associado, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter business region with which load' )
aAdd( aHlpEng, 'document is associated, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la region comercial a la cual' )
aAdd( aHlpSpa, 'esta vinculada el documento de cargas,' )
aAdd( aHlpSpa, 'si existiera.' )

PutHelp( "PGW1_REGCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REGCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o representante comercial' )
aAdd( aHlpPor, 'responsável pelo documento de cargas, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter business representative in charge' )
aAdd( aHlpEng, 'of load document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el representante comercial' )
aAdd( aHlpSpa, 'responsable por el documento de cargas,' )
aAdd( aHlpSpa, 'si existiera.' )

PutHelp( "PGW1_REPRES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_REPRES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o documento de carga (e' )
aAdd( aHlpPor, 'consequentemente a mercadoria) sofre' )
aAdd( aHlpPor, 'incidencia de ICMS ou não.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform is load document (and' )
aAdd( aHlpEng, 'consequently, the good) suffers ICMS' )
aAdd( aHlpEng, 'incidence or not.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el documento de carga (y' )
aAdd( aHlpSpa, 'consecuentemente la mercaderia) tiene' )
aAdd( aHlpSpa, 'incidencia de ICMS o no.' )

PutHelp( "PGW1_ICMSDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ICMSDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de' )
aAdd( aHlpPor, 'origem, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of origin document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'origen, si existiera.' )

PutHelp( "PGW1_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORINR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de origem,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of origin document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'origen, si existiera.' )

PutHelp( "PGW1_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o endereço de entrega, se' )
aAdd( aHlpPor, 'houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter delivery address, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la direccion de entrega, si' )
aAdd( aHlpSpa, 'existiera.' )

PutHelp( "PGW1_ENTEND", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTEND" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o bairro do endereço de' )
aAdd( aHlpPor, 'entrega, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter delivery district, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el barrio de la direccion de' )
aAdd( aHlpSpa, 'entrega, si existiera.' )

PutHelp( "PGW1_ENTBAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTBAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do endereço de entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter delivery zip code, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CP de la direccion de' )
aAdd( aHlpSpa, 'entrega, si existiera.' )

PutHelp( "PGW1_ENTCEP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade para' )
aAdd( aHlpPor, 'entrega, se o endereço de entrega for' )
aAdd( aHlpPor, 'diferente do endereço do destinatário' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of city for delivery, if' )
aAdd( aHlpEng, 'the delivery address if different than' )
aAdd( aHlpEng, 'recipient address' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la ciudad para' )
aAdd( aHlpSpa, 'entrega, si la direccion de entrega' )
aAdd( aHlpSpa, 'fuera diferente de la direccion del' )
aAdd( aHlpSpa, 'destinatario.' )

PutHelp( "PGW1_ENTNRC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTNRC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da cidade para entrega,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter name of city for delivery, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre de la ciudad para' )
aAdd( aHlpSpa, 'entrega, si existiera.' )

PutHelp( "PGW1_ENTCID", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTCID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a UF de entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays State of delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta el Estado/Provincia/Region de' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGW1_ENTUF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_ENTUF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou a implantaçao do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User performed implementation of load' )
aAdd( aHlpEng, 'document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que realizo la implantacion del' )
aAdd( aHlpSpa, 'documento de cargas en el sistema.' )

PutHelp( "PGW1_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de liberação do documento de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of load document release in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de liberacion del documento de' )
aAdd( aHlpSpa, 'cargas en el sistema.' )

PutHelp( "PGW1_DTLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTLIB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o documento de cargas' )
aAdd( aHlpPor, 'passou à situaçao "Liberado"' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when load document was set as' )
aAdd( aHlpEng, 'Released' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que el documento de cargas' )
aAdd( aHlpSpa, 'paso a la situacion "Liberado".' )

PutHelp( "PGW1_HRLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRLIB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista de saída ou' )
aAdd( aHlpPor, 'entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter inflow or outflow estimated date' )
aAdd( aHlpEng, 'of load document in shipper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha prevista de salida o' )
aAdd( aHlpSpa, 'entrada del documento de cargas en el' )
aAdd( aHlpSpa, 'embarcador.' )

PutHelp( "PGW1_DTPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário previsto para saída' )
aAdd( aHlpPor, 'ou entrada do documento de cargas no' )
aAdd( aHlpPor, 'embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimate time for inflow or' )
aAdd( aHlpEng, 'outflow of load document in shipper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el horario previsto para salida' )
aAdd( aHlpSpa, 'o entrada del documento de cargas en el' )
aAdd( aHlpSpa, 'embarcador.' )

PutHelp( "PGW1_HRPSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de saída ou entrada do' )
aAdd( aHlpPor, 'documento de cargas no embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter inflow or outflow date of load' )
aAdd( aHlpEng, 'document in shipper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de salida o entrada' )
aAdd( aHlpSpa, 'del documento de cargas en el' )
aAdd( aHlpSpa, 'embarcador.' )

PutHelp( "PGW1_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário da saida ou entrada' )
aAdd( aHlpPor, 'do documento de cargas no embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimate time for inflow or' )
aAdd( aHlpEng, 'outflow of load document in shipper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el horario da salida o entrada' )
aAdd( aHlpSpa, 'del documento de cargas en el' )
aAdd( aHlpSpa, 'embarcador.' )

PutHelp( "PGW1_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista para entrega,' )
aAdd( aHlpPor, 'se houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimate date for delivery, if' )
aAdd( aHlpEng, 'any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la fecha prevista para entrega,' )
aAdd( aHlpSpa, 'si la hay.' )

PutHelp( "PGW1_DTPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário previsto da entrega.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el horario previsto de la' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGW1_HRPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o documento de cargas sofreu' )
aAdd( aHlpPor, 'a última alteraçao no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when load document was lat changed' )
aAdd( aHlpEng, 'in the system,' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que el documento de cargas' )
aAdd( aHlpSpa, 'sufrio la ultima modificacion en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW1_DTALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTALT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário da última alteraçao realizada no' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when load document was last changed' )
aAdd( aHlpEng, 'in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la ultima modificacion' )
aAdd( aHlpSpa, 'realizada en el documento de cargas en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGW1_HRALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRALT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou a última alteraçao' )
aAdd( aHlpPor, 'do documento de cargas no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User who last changed load document in' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que realizo la ultima' )
aAdd( aHlpSpa, 'modificacion del documento de cargas en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGW1_USUALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUALT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento do documento de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of cancellation on load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de anulacion del documento de' )
aAdd( aHlpSpa, 'cargas.' )

PutHelp( "PGW1_DTCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_DTCAN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o documento de cargas foi' )
aAdd( aHlpPor, 'cancelado no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when load document was cancelled in' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que se anulo el documento de' )
aAdd( aHlpSpa, 'cargas en el sistema.' )

PutHelp( "PGW1_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_HRCAN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou o cancelamento do' )
aAdd( aHlpPor, 'documento de cargas no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User who cancelled load document in' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que realizo la anulacion del' )
aAdd( aHlpSpa, 'documento de cargas en el sistema.' )

PutHelp( "PGW1_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW1_USUCAN" + CRLF

//
// Helps Tabela GW2
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW2_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do Contrato com o Autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of contract with Autonomous' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del Contrato con el Autonomo.' )

PutHelp( "PGW2_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação do contrato se o mesmo' )
aAdd( aHlpPor, 'esta criado, impresso ou cancelado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter status of contract if it is' )
aAdd( aHlpEng, 'created, printed or cancelled' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion del contrato si esta' )
aAdd( aHlpSpa, 'creado, impreso o anulado.' )

PutHelp( "PGW2_SITCON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_SITCON" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Criação do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of contract creation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Creacion del Contrato.' )

PutHelp( "PGW2_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Vencimento do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Contract Due Date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Vencimiento del Contrato.' )

PutHelp( "PGW2_DTVENC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTVENC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do Proprietário' )
aAdd( aHlpPor, '(Contratado).' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of Owner (Contracted party)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del Propietario' )
aAdd( aHlpSpa, '(Contratado).' )

PutHelp( "PGW2_CDPROP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CDPROP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome abreviado do emitente proprietário.' )
aHlpEng := {}
aAdd( aHlpEng, 'Abbreviated name of issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre abreviado del emisor propietario.' )

PutHelp( "PGW2_NMABRV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_NMABRV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número de Dependentes.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of dependents.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de Dependientes.' )

PutHelp( "PGW2_QTDEIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_QTDEIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do motorista.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter driver code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del conductor.' )

PutHelp( "PGW2_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CDMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Motorista do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Contract Driver' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Conductor del Contrato.' )

PutHelp( "PGW2_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_NMMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Impressao do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of contract printing.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Impresion del Contrato.' )

PutHelp( "PGW2_DTIMPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTIMPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Multa por atraso na descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of fine due to delay in discharge.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la Multa por atraso en la' )
aAdd( aHlpSpa, 'descarga.' )

PutHelp( "PGW2_VLMUDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLMUDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da multa por atraso na entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of fine due to delay in delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la multa por atraso en la' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGW2_VLMUEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLMUEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do Veículo 1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of Vehicle 1' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del Vehiculo 1.' )

PutHelp( "PGW2_CDVEI1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CDVEI1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Placa do Veículo 1.' )
aHlpEng := {}
aAdd( aHlpEng, 'License plate of Vehicle 1' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Matricula del Vehiculo 1.' )

PutHelp( "PGW2_PLACA1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PLACA1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do veículo 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of Vehicle 2' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del vehiculo 2.' )

PutHelp( "PGW2_CDVEI2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CDVEI2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Placa do Veiculo 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'License plate of Vehicle 2' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Matricula del Vehiculo 2.' )

PutHelp( "PGW2_PLACA2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PLACA2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do veículo 3.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of Vehicle 3' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del vehiculo 3.' )

PutHelp( "PGW2_CDVEI3", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CDVEI3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Placa do veículo 3.' )
aHlpEng := {}
aAdd( aHlpEng, 'License plate of Vehicle 3' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Matricula del vehiculo 3.' )

PutHelp( "PGW2_PLACA3", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PLACA3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o local de Carregamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter loading place.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el local de Cargamento.' )

PutHelp( "PGW2_LOCCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_LOCCAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o local de Descarga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter discharge place.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el local de Descarga.' )

PutHelp( "PGW2_LOCDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_LOCDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Responsável pela Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Person in charge for Load.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Responsable por la Carga.' )

PutHelp( "PGW2_RESCAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_RESCAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o responsável pela descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter person in charge for discharge.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el responsable por la descarga.' )

PutHelp( "PGW2_RESDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_RESDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo para carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter due date for load.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo para carga.' )

PutHelp( "PGW2_PZCARG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PZCARG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo para descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter term for discharge.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo para descarga.' )

PutHelp( "PGW2_PZDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PZDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número de Entregas.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of Deliveries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de Entregas.' )

PutHelp( "PGW2_QTENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_QTENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o prazo de Entrega.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter term of delivery.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el plazo de Entrega.' )

PutHelp( "PGW2_PZENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_PZENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso Total.' )
aHlpEng := {}
aAdd( aHlpEng, 'Total Weight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso Total.' )

PutHelp( "PGW2_QTPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_QTPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a distância percorrida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter distance covered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la distancia recorrida.' )

PutHelp( "PGW2_QTDIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_QTDIST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Cidade de Origem.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of origin city' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Ciudad de Origen.' )

PutHelp( "PGW2_CIDORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CIDORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cidade Origem.' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin city' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Ciudad Origen.' )

PutHelp( "PGW2_NMCIDO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_NMCIDO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Cidade de Término.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of end city' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Ciudad de Termino.' )

PutHelp( "PGW2_CIDDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_CIDDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cidade Término.' )
aHlpEng := {}
aAdd( aHlpEng, 'End city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Ciudad Termino.' )

PutHelp( "PGW2_NMCIDT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_NMCIDT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da Testemunha 1.;' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter name of Witness 1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre del Testigo 1.;' )

PutHelp( "PGW2_TEST1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_TEST1 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nome da Testemunha 2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter name of Witness 2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el nombre del Testigo 2.' )

PutHelp( "PGW2_TEST2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_TEST2 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário Criação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Creation user.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario Creacion.' )

PutHelp( "PGW2_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta qual foi a ação tomada na' )
aAdd( aHlpPor, 'integração do Contrato se foi para o' )
aAdd( aHlpPor, 'Financeiro, para o RH ou Ambos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays action taken in integration' )
aAdd( aHlpEng, 'of Contract, whether for Financial or' )
aAdd( aHlpEng, 'for HR or both.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la accion tomada en la' )
aAdd( aHlpSpa, 'integracion del Contrato si es para el' )
aAdd( aHlpSpa, 'Financiero, para el RR.HH. o para Ambos.' )

PutHelp( "PGW2_ACINT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_ACINT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do contrato no financeiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of financial contract.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del contrato en el financiero.' )

PutHelp( "PGW2_SITFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_SITFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o contrato foi enviado ao' )
aAdd( aHlpPor, 'financeiro para pagamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when contract was sent to financial' )
aAdd( aHlpEng, 'for payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que el contrato se envio al' )
aAdd( aHlpSpa, 'financiero para pago.' )

PutHelp( "PGW2_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTFIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o contrato foi enviado ao' )
aAdd( aHlpPor, 'financeiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when contract was sent to payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que el contrato se envio al' )
aAdd( aHlpSpa, 'financiero.' )

PutHelp( "PGW2_HRFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_HRFIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuario que enviou o contrato' )
aAdd( aHlpPor, 'para o financeiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who sent contract to' )
aAdd( aHlpEng, 'financial.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que envio el contrato' )
aAdd( aHlpSpa, 'al financiero.' )

PutHelp( "PGW2_USUFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_USUFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Contrato nos Recursos' )
aAdd( aHlpPor, 'Humanos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of Human Resources contract.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del Contrato en Recursos' )
aAdd( aHlpSpa, 'Humanos.' )

PutHelp( "PGW2_SITRH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_SITRH " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o contrato foi enviado ao RH' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when contract was sent to HR.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que el contrato se envio al' )
aAdd( aHlpSpa, 'RR.HH.' )

PutHelp( "PGW2_DTRH  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTRH  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o contrato foi enviado ao RH' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when contract was sent to HR.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que el contrato se envio al' )
aAdd( aHlpSpa, 'RR.HH.' )

PutHelp( "PGW2_HRRH  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_HRRH  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuario Envio RH' )
aHlpEng := {}
aAdd( aHlpEng, 'User Sending HR' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario Envio RR.HH.' )

PutHelp( "PGW2_USURH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_USURH " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situação do contrato no' )
aAdd( aHlpPor, 'Recebimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays contract status in' )
aAdd( aHlpEng, 'Receiving.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la situacion del contrato en la' )
aAdd( aHlpSpa, 'Recepcion.' )

PutHelp( "PGW2_SITREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_SITREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o contrato foi enviado para' )
aAdd( aHlpPor, 'a Recebedoria para apropriação do valor' )
aAdd( aHlpPor, 'de frete como despesa via integração.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when the contract was sent to the' )
aAdd( aHlpEng, 'Tax Authority to allocate the freight' )
aAdd( aHlpEng, 'value as an expense through integration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha que el contrato se envio a la' )
aAdd( aHlpSpa, 'Cobranza para cobro del valor del flete' )
aAdd( aHlpSpa, 'como gasto via integracion.' )

PutHelp( "PGW2_DTREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTREC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o contrato foi enviado' )
aAdd( aHlpPor, 'para a Recebedoria para apropriação do' )
aAdd( aHlpPor, 'valor de frete como despesa via' )
aAdd( aHlpPor, 'integração.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when the contract was sent to the' )
aAdd( aHlpEng, 'Tax Authority to allocate the freight' )
aAdd( aHlpEng, 'value as an expense through integration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que el contrato se envio a la' )
aAdd( aHlpSpa, 'Cobranza para cobro del valor del flete' )
aAdd( aHlpSpa, 'como gasto via integracion.' )

PutHelp( "PGW2_HRREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_HRREC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'usuário que enviou o contrato para a' )
aAdd( aHlpPor, 'Recebedoria para apropriação do valor de' )
aAdd( aHlpPor, 'frete como despesa via integração.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who sent the contract to the Tax' )
aAdd( aHlpEng, 'Authority to allocate the freight value' )
aAdd( aHlpEng, 'as an expense through integration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'usuario que envio el contrato a la' )
aAdd( aHlpSpa, 'Cobranza para cobro del valor del flete' )
aAdd( aHlpSpa, 'como gasto via integracion.' )

PutHelp( "PGW2_USUREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_USUREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Cancelamento do Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of contract cancellation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Anulacion del Contrato.' )

PutHelp( "PGW2_DTCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DTCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que realizou o cancelamento do' )
aAdd( aHlpPor, 'contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who cancelled contract.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que realizo la anulacion del' )
aAdd( aHlpSpa, 'contrato.' )

PutHelp( "PGW2_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo disponivel para informar as' )
aAdd( aHlpPor, 'observações.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field available to enter notes.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo disponible para informar las' )
aAdd( aHlpSpa, 'observaciones.' )

PutHelp( "PGW2_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do ISS a Recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'ISS payable value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del ISS por Pagar.' )

PutHelp( "PGW2_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da base de cálculo do INSS' )
aAdd( aHlpPor, 'Autônomo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Base value of Autonomous INSS' )
aAdd( aHlpEng, 'calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la base de calculo del INSS' )
aAdd( aHlpSpa, 'Autonomo.' )

PutHelp( "PGW2_VLBAIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLBAIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do INSS que deverá ser recolhido' )
aAdd( aHlpPor, 'pela Empresa.' )
aHlpEng := {}
aAdd( aHlpEng, 'INSS value that must be paid by Company.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del INSS que la Empresa debe' )
aAdd( aHlpSpa, 'pagar.' )

PutHelp( "PGW2_VLINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Somatório do valor dos Descontos do' )
aAdd( aHlpPor, 'Contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sum of Contract Discount values' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Suma del valor de los Descuentos del' )
aAdd( aHlpSpa, 'Contrato.' )

PutHelp( "PGW2_VLDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o Valor Liquido.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays net value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el Valor Neto.' )

PutHelp( "PGW2_VLLIQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLLIQ " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da Base de IR.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of IR Basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la Base de IR.' )

PutHelp( "PGW2_VLBAIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLBAIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de INSS outras empresas.' )
aHlpEng := {}
aAdd( aHlpEng, 'INSS value of other companies.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de INSS otras empresas.' )

PutHelp( "PGW2_VLINOE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLINOE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Frete Contratado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Contracted Freight value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Flete Contratado.' )

PutHelp( "PGW2_VLFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do INSS do Período.' )
aHlpEng := {}
aAdd( aHlpEng, 'INSS value of order.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del INSS del Periodo.' )

PutHelp( "PGW2_INSSPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_INSSPE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do SEST/SENAT.' )
aHlpEng := {}
aAdd( aHlpEng, 'SEST/SENAT value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del SEST/SENAT.' )

PutHelp( "PGW2_VLSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor Retido do INSS Terceiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Third party INSS withheld value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor Retenido del INSS Tercero.' )

PutHelp( "PGW2_VLINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLINSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que será descontado da base de' )
aAdd( aHlpPor, 'impostos considerando o numero de' )
aAdd( aHlpPor, 'dependentes.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value discounted from tax basis' )
aAdd( aHlpEng, 'considering number of dependents.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que se descontara de la base de' )
aAdd( aHlpSpa, 'impuestos considerando el numero de' )
aAdd( aHlpSpa, 'dependientes.' )

PutHelp( "PGW2_VLDEDP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLDEDP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o valor dos impostos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays value of taxes.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el valor de los impuestos.' )

PutHelp( "PGW2_VLIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do IRRF.' )
aHlpEng := {}
aAdd( aHlpEng, 'IRRF value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del IRRF.' )

PutHelp( "PGW2_VLIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Somatório dos valores adicionais do' )
aAdd( aHlpPor, 'contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sum of contract additional values' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Suma de los valores adicionales del' )
aAdd( aHlpSpa, 'contrato.' )

PutHelp( "PGW2_VLADIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLADIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor a deduzir da base de IR' )
aHlpEng := {}
aAdd( aHlpEng, 'Value deducted from IR basis' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor por descontar de la base de IR.' )

PutHelp( "PGW2_VLREIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_VLREIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto INSS Empresa' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Company INSS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto INSS Empresa' )

PutHelp( "PGW2_DSINCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSINCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto INSS Empresa' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of Company INSS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto INSS Empresa' )

PutHelp( "PGW2_DSINCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSINCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto INSS Autônomo' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Freelancer INSS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto INSS Autonomo' )

PutHelp( "PGW2_DSIACD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSIACD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto INSS Autônomo' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of Freelancer INSS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto INSS Autonomo' )

PutHelp( "PGW2_DSIACL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSIACL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto SEST/SENAT' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of SEST/SENAT Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto SEST/SENAT' )

PutHelp( "PGW2_DSSSCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSSSCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto SEST/SENAT' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of SEST/SENAT Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto SEST/SENAT' )

PutHelp( "PGW2_DSSSCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSSSCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto IRRF' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of IRRF Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto IRRF' )

PutHelp( "PGW2_DSIRCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSIRCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto IRRF' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of IRRF Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto IRRF' )

PutHelp( "PGW2_DSIRCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSIRCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto ISS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Withheld ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto ISS Retenido' )

PutHelp( "PGW2_DSISCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSISCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto ISS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of Withheld ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto ISS Retenido' )

PutHelp( "PGW2_DSISCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSISCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'GW2_DSESCO' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'GW2_DSESCO' )

PutHelp( "PGW2_DSESCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_DSESCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Mot. Rejeição Financeiro' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Mot. Rechazo financiero' )

PutHelp( "PGW2_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_MOTFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Motivo Rejeição RH' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Motivo de rechazo RR.HH.' )

PutHelp( "PGW2_MOTRH ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_MOTRH " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Motivo Rejeição Recebimento' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Motivo de rechazo' )
aAdd( aHlpSpa, 'recepcion' )

PutHelp( "PGW2_MOTREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW2_MOTREC" + CRLF

//
// Helps Tabela GW3
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o codigo/sigla que identifica a' )
aAdd( aHlpPor, 'espécie de documento de frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code/acronym representing type of' )
aAdd( aHlpEng, 'freight document in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo/sigla que identifica' )
aAdd( aHlpSpa, 'el tipo de documento de flete en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW3_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emitente' )
aAdd( aHlpPor, 'responsável pela emissão do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of issuer in charge of' )
aAdd( aHlpEng, 'issuing freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor' )
aAdd( aHlpSpa, 'responsable por la emision del documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGW3_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor del documento.' )

PutHelp( "PGW3_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de frete' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of freight document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de flete' )
aAdd( aHlpSpa, 'si existiera.' )

PutHelp( "PGW3_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SERDF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NRDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de emissão do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter date of issuance of freight' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de emision del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGW3_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecionar o tipo do documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Select type of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Seleccionar el tipo de documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_TPDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de recebimento do' )
aAdd( aHlpPor, 'documento de frete no embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter receiving date of freight document' )
aAdd( aHlpEng, 'in shipper' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de recepcion del' )
aAdd( aHlpSpa, 'documento de flete en el embarcador.' )

PutHelp( "PGW3_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTENT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código CFOP do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter CFOP code of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo CFOP del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_CFOP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CFOP  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do documento de frete no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of freight document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del documento de flete en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que criou o documento de' )
aAdd( aHlpPor, 'frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who created freight' )
aAdd( aHlpEng, 'document in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que creo el documento' )
aAdd( aHlpSpa, 'de flete en el sistema.' )

PutHelp( "PGW3_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do remetente do' )
aAdd( aHlpPor, 'documento de frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of sender of freight document' )
aAdd( aHlpEng, 'in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del remitente del' )
aAdd( aHlpSpa, 'documento de flete en el sistema.' )

PutHelp( "PGW3_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Rementente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of sender.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Remitente.' )

PutHelp( "PGW3_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do destinatário do' )
aAdd( aHlpPor, 'documento de frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of recipient of freight' )
aAdd( aHlpEng, 'document in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del destinatario del' )
aAdd( aHlpSpa, 'documento de flete en el sistema.' )

PutHelp( "PGW3_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Destinatário.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of recipient.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Destinatario.' )

PutHelp( "PGW3_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor total do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter total value of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor total del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_VLDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor das taxas do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter value of freight document fees' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de las tasas del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGW3_TAXAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TAXAS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do frete peso' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter weight freight value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de flete peso.' )

PutHelp( "PGW3_FRPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FRPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o frete valor' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter freight value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el flete valor.' )

PutHelp( "PGW3_FRVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FRVAL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor de pedágio do documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter value of freight document toll' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor de peaje del documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGW3_PEDAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PEDAG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedágio está' )
aAdd( aHlpPor, 'incluído no valor do frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if toll value is included in' )
aAdd( aHlpEng, 'freight value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el valor del peaje esta' )
aAdd( aHlpSpa, 'incluido en el valor del flete.' )

PutHelp( "PGW3_PDGFRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PDGFRT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedágio faz parte' )
aAdd( aHlpPor, 'da base de ICMS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if toll value is part of ICMS' )
aAdd( aHlpEng, 'basis' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el valor del peaje forma' )
aAdd( aHlpSpa, 'parte de la base de ICMS.' )

PutHelp( "PGW3_ICMPDG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ICMPDG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o valor do pedágio deve' )
aAdd( aHlpPor, 'compor a base de cálculo de PIS e COFINS' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if the toll value must compose' )
aAdd( aHlpEng, 'PIS and COFINS calculation base.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el valor del peaje debe' )
aAdd( aHlpSpa, 'conformar la base de calculo de PIS y' )
aAdd( aHlpSpa, 'COFINS.' )

PutHelp( "PGW3_PDGPIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PDGPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de documentos de' )
aAdd( aHlpPor, 'carga associados ao documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter amount of load document associated' )
aAdd( aHlpEng, 'with freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la cantidad de documentos de' )
aAdd( aHlpSpa, 'carga vinculados al documento de flete.' )

PutHelp( "PGW3_QTDCS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_QTDCS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de volumes da' )
aAdd( aHlpPor, 'carga do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter amount of volumes of freight' )
aAdd( aHlpEng, 'document load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la cantidad de volumenes de la' )
aAdd( aHlpSpa, 'carga del documento de flete.' )

PutHelp( "PGW3_QTVOL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_QTVOL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o volume da carga do documento' )
aAdd( aHlpPor, 'de frete em metros cúbicos' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter value of freight document load in' )
aAdd( aHlpEng, 'cubic meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el volumen de la carga del' )
aAdd( aHlpSpa, 'documento de flete en metros cubicos.' )

PutHelp( "PGW3_VOLUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VOLUM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso da carga do documento de' )
aAdd( aHlpPor, 'frete em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter weight of freight document load in' )
aAdd( aHlpEng, 'kilograms' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el peso de la carga del' )
aAdd( aHlpSpa, 'documento de flete en kilogramos.' )

PutHelp( "PGW3_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PESOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso cubado da carga do' )
aAdd( aHlpPor, 'documento de frete em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter cubic weight of freight document' )
aAdd( aHlpEng, 'load in kilograms' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el peso cubicado de la carga' )
aAdd( aHlpSpa, 'del documento de flete en kilogramos.' )

PutHelp( "PGW3_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PESOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da carga do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of freight document load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la carga del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_VLCARG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLCARG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do imposto (ICMS ou ISS) da espécie' )
aAdd( aHlpPor, 'de documento de frete informada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of tax (ICMS or ISS) of type of' )
aAdd( aHlpEng, 'freight document entered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de impuesto (ICMS o ISS) del tipo' )
aAdd( aHlpSpa, 'de documento de flete informado.' )

PutHelp( "PGW3_TPIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar qual o tipo de tributaçõo do' )
aAdd( aHlpPor, 'ICMS ou ISS em relaçao ao documento de' )
aAdd( aHlpPor, 'fretes' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of ICMS or ISS taxation' )
aAdd( aHlpEng, 'regarding freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de tributacion del ICMS' )
aAdd( aHlpSpa, 'o ISS con relacion al documento de' )
aAdd( aHlpSpa, 'fletes.' )

PutHelp( "PGW3_TRBIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TRBIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a base de cálculo do ICMS ou' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter ICMS or ISS calculation base' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la base de calculo del ICMS o' )
aAdd( aHlpSpa, 'ISS.' )

PutHelp( "PGW3_BASIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a alíquota do ICMS ou ISS' )
aAdd( aHlpPor, 'conforme o caso' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter ICMS or ISS as the case may be' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la alicuota del ICMS o ISS' )
aAdd( aHlpSpa, 'segun el caso.' )

PutHelp( "PGW3_PCIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PCIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o valor do ICMS ou ISS do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter ICMS or ISS value of freight' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el valor del ICMS o ISS del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGW3_VLIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do imposto a ser retido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Tax value to be withheld' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del impuesto por retenerse.' )

PutHelp( "PGW3_IMPRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_IMPRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de retenção de imposto.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage of tax withholding.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de retencion de impuesto.' )

PutHelp( "PGW3_PCRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PCRET " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar quaisquer informações' )
aAdd( aHlpPor, 'relevantes para o sistema sobre o' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter any relevant information for the' )
aAdd( aHlpEng, 'system regarding freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar cualquier informacion relevante' )
aAdd( aHlpSpa, 'para el sistema, acerca del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o ICMS do Documento de Frete' )
aAdd( aHlpPor, 'gera crédito.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el ICMS del Documento de' )
aAdd( aHlpSpa, 'flete genera crédito.' )

PutHelp( "PGW3_CRDICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CRDICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a chave de validaçao do CT-e na' )
aAdd( aHlpPor, 'SEFAZ' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter validation key of CT-e in SEFAZ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la clave de validacion del e-CT' )
aAdd( aHlpSpa, 'y en la SEFAZ.' )

PutHelp( "PGW3_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CTE   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao das divergências acusadas pela' )
aAdd( aHlpPor, 'conferência efetuada pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of disagreements accused by' )
aAdd( aHlpEng, 'conference performed by system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de las divergencias acusadas' )
aAdd( aHlpSpa, 'por la verificacion realizada por el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGW3_MOTBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTBLQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a data de bloqueio do' )
aAdd( aHlpPor, 'documento de frete, quando houver o' )
aAdd( aHlpPor, 'bloqueio, ou seja quando o mesmo não é' )
aAdd( aHlpPor, 'aprovado automaticamente.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays date of freight document' )
aAdd( aHlpEng, 'blockage, whenever there is a blockage,' )
aAdd( aHlpEng, 'that is, when it is not automatically' )
aAdd( aHlpEng, 'approved.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la fecha de bloqueo del' )
aAdd( aHlpSpa, 'documento de flete, cuando hay bloqueo,' )
aAdd( aHlpSpa, 'es decir, cuando este no se aprueba' )
aAdd( aHlpSpa, 'automaticamente.' )

PutHelp( "PGW3_DTBLQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTBLQ " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que bloqueou o documento' )
aAdd( aHlpPor, 'de frete no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who blocked freight' )
aAdd( aHlpEng, 'document in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que bloqueo el' )
aAdd( aHlpSpa, 'documento de flete en el sistema.' )

PutHelp( "PGW3_USUBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUBLQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo de aprovacao do documento de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason for freight document approval' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo de aprobacion del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_MOTAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da aprovação do documento de frete' )
aAdd( aHlpPor, 'pelo usuário' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of approval of freight document by' )
aAdd( aHlpEng, 'user' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de aprobacion del documento de' )
aAdd( aHlpSpa, 'flete por el usuario.' )

PutHelp( "PGW3_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que aprovou o documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who approved freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que aprobo el' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGW3_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW3_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura de flete.' )

PutHelp( "PGW3_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura de flete.' )

PutHelp( "PGW3_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NRFAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissao da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision de la factura de flete.' )

PutHelp( "PGW3_DTEMFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTEMFA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal de la factura de flete.' )

PutHelp( "PGW3_FILFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_FILFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do consignatário do' )
aAdd( aHlpPor, 'documento de frete no sistema, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of consignee recipient of' )
aAdd( aHlpEng, 'freight document in system, if any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del consignatario del' )
aAdd( aHlpSpa, 'documento de flete en el sistema, si' )
aAdd( aHlpSpa, 'existiera.' )

PutHelp( "PGW3_CDCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CDCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do consignatário do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of consignee of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del consignatario del documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGW3_NMCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NMCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o numero do documento de' )
aAdd( aHlpPor, 'origem, quando houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of origin document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'origen, si lo hay.' )

PutHelp( "PGW3_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORINR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de origem,' )
aAdd( aHlpPor, 'quando houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of origin document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'origen, si la hay.' )

PutHelp( "PGW3_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data de emissao do documento' )
aAdd( aHlpPor, 'de origem, quando houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter date of issuance of origin' )
aAdd( aHlpEng, 'document, if any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha de emision del' )
aAdd( aHlpSpa, 'documento de origen, si lo hay.' )

PutHelp( "PGW3_ORIDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ORIDTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta qual o módulo o documento de' )
aAdd( aHlpPor, 'frete foi integrado se foi com o Fiscal,' )
aAdd( aHlpPor, 'Recebedoria ou Ambos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays what module of freight' )
aAdd( aHlpEng, 'document is Tax, Treasury or Both.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta a que modulo se integro el' )
aAdd( aHlpSpa, 'documento de flete, en el Fiscal,' )
aAdd( aHlpSpa, 'Recepcion o Ambos.' )

PutHelp( "PGW3_ACINT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_ACINT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o tipo da data (entrada,' )
aAdd( aHlpPor, 'financeira ou informada) no módulo OF' )
aAdd( aHlpPor, 'quando integrado com o sistema datasul.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays type of date (entered,' )
aAdd( aHlpEng, 'financial or informed) in OF module when' )
aAdd( aHlpEng, 'integrated to datasul system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta el tipo de fecha (entrada,' )
aAdd( aHlpSpa, 'financiera o informada) en el modulo OF' )
aAdd( aHlpSpa, 'cuando se integra con el sistema' )
aAdd( aHlpSpa, 'datasul.' )

PutHelp( "PGW3_DSOFDT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DSOFDT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a data de integração com o' )
aAdd( aHlpPor, 'Fiscal, caso o documento de frete já' )
aAdd( aHlpPor, 'tenha sido integrado com o módulo' )
aAdd( aHlpPor, 'Fiscal.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays date of integration with' )
aAdd( aHlpEng, 'Tax, if the freight document was already' )
aAdd( aHlpEng, 'integrated with another Tax module.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la fecha de integracion con el' )
aAdd( aHlpSpa, 'Fiscal, si el documento de flete ya se' )
aAdd( aHlpSpa, 'integro con el modulo Fiscal.' )

PutHelp( "PGW3_DTFIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTFIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do item do módulo' )
aAdd( aHlpPor, 'Fiscal quando integrado com o sistema' )
aAdd( aHlpPor, 'datasul.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays code of item of Tax module' )
aAdd( aHlpEng, 'when integrated to datasul system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta el codigo del item del modulo' )
aAdd( aHlpSpa, 'Fiscal cuando se integra con el sistema' )
aAdd( aHlpSpa, 'datasul.' )

PutHelp( "PGW3_DSOFIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DSOFIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do documento de frete no' )
aAdd( aHlpPor, 'sistema em relaçao à integraçao com as' )
aAdd( aHlpPor, 'rotinas fiscais do ERP' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight document status in system' )
aAdd( aHlpEng, 'regarding integration with tax routines' )
aAdd( aHlpEng, 'of ERP' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del documento de flete en el' )
aAdd( aHlpSpa, 'sistema con relacion a la integracion' )
aAdd( aHlpSpa, 'con las rutinas fiscales del ERP.' )

PutHelp( "PGW3_SITFIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SITFIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data que o documento foi enviado para o' )
aAdd( aHlpPor, 'módulo de Recebedoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when document was sent to Treasury.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que el documento se envio al' )
aAdd( aHlpSpa, 'modulo de Recepcion.' )

PutHelp( "PGW3_DTREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_DTREC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situação do documento de' )
aAdd( aHlpPor, 'frete na Recebedoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays the freight document status' )
aAdd( aHlpEng, 'in Treasury Office.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la situacion del documento de' )
aAdd( aHlpSpa, 'flete en la Recepcion.' )

PutHelp( "PGW3_SITREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_SITREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Item Registro de Entrada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inflow Record Item Code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Item Registro de Entrada.' )

PutHelp( "PGW3_PRITDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_PRITDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Base de cálculo de COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'COFINS calculation basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Base de calculo del COFINS' )

PutHelp( "PGW3_BASCOF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASCOF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente ao COFINS do' )
aAdd( aHlpPor, 'Documento de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value related to COFINS Freight' )
aAdd( aHlpEng, 'Document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor correspondiente al COFINS del' )
aAdd( aHlpSpa, 'Documento de Flete.' )

PutHelp( "PGW3_VLCOF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLCOF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Base de cálculo de PIS.' )
aHlpEng := {}
aAdd( aHlpEng, 'PIS calculation basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Base de calculo del PIS' )

PutHelp( "PGW3_BASPIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_BASPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Motivo de Rejeição Fiscal' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Motivo de rechazo fiscal' )

PutHelp( "PGW3_MOTFIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTFIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente ao PIS do Documento' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value related to PIS Freight Document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor correspondiente al PIS del' )
aAdd( aHlpSpa, 'Documento de Flete.' )

PutHelp( "PGW3_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_VLPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o PIS e o COFINS do Documento' )
aAdd( aHlpPor, 'de Frete gera crédito.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el PIS y el COFINS del' )
aAdd( aHlpSpa, 'documento de flete genera crédito.' )

PutHelp( "PGW3_CRDPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_CRDPC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Mot. de Rej. Recebimento' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Mot. de rechazo. Recepcion' )

PutHelp( "PGW3_MOTREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_MOTREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'GW3_NATFRE' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'GW3_NATFRE' )

PutHelp( "PGW3_NATFRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_NATFRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se o valor do documento do frete' )
aAdd( aHlpPor, 'será contabilizado ou será apropriado' )
aAdd( aHlpPor, 'como despesa.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Define si el valor del documento del' )
aAdd( aHlpSpa, 'flete se contabilizará o se apropiara' )
aAdd( aHlpSpa, 'como gasto.' )

PutHelp( "PGW3_TPCTB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW3_TPCTB " + CRLF

//
// Helps Tabela GW4
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emissor do documento de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGW4_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da espécie do documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of freight document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la especie del documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW4_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete.' )

PutHelp( "PGW4_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_SERDF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete.' )

PutHelp( "PGW4_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_NRDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Emissão do documento de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Emision del documento de Flete.' )

PutHelp( "PGW4_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW4_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do Documento de Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo do Documento de Carga.' )

PutHelp( "PGW4_TPDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_TPDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a sére do documento de carga,' )
aAdd( aHlpPor, 'quando houver.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la sere del documento de carga,' )
aAdd( aHlpSpa, 'si lo hay.' )

PutHelp( "PGW4_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Emissor do Documento de Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Emisor del Documento de' )
aAdd( aHlpSpa, 'Carga.' )

PutHelp( "PGW4_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Emissor do Documento de Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Emisor del Documento de' )
aAdd( aHlpSpa, 'Carga.' )

PutHelp( "PGW4_NMEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW4_NMEMIS" + CRLF

//
// Helps Tabela GW5
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW5_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do contrato ao qual o valor está' )
aAdd( aHlpPor, 'relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of contract to which value is' )
aAdd( aHlpEng, 'linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato al cual esta' )
aAdd( aHlpSpa, 'vinculado el valor.' )

PutHelp( "PGW5_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador do valor adicional' )
aAdd( aHlpPor, 'associado ao contrato.' )
aHlpEng := {}
aAdd( aHlpEng, 'Identifier of additional value' )
aAdd( aHlpEng, 'associated with contract.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificador del valor adicional' )
aAdd( aHlpSpa, 'vinculado al contrato.' )

PutHelp( "PGW5_CDVLAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_CDVLAD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor que será adicionado ou descontado' )
aAdd( aHlpPor, 'do total do contrato' )
aHlpEng := {}
aAdd( aHlpEng, 'Value added or discounted from the total' )
aAdd( aHlpEng, 'of contract' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor que se agregara o descontara del' )
aAdd( aHlpSpa, 'total del contrato.' )

PutHelp( "PGW5_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_VALOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor será adicionado ou' )
aAdd( aHlpPor, 'descontado do valor bruto do contrato' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value is added or' )
aAdd( aHlpEng, 'discounted from gross value of contract' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor se agregara o' )
aAdd( aHlpSpa, 'descontara del valor bruto del contrato.' )

PutHelp( "PGW5_OPERAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_OPERAC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor será considerado na' )
aAdd( aHlpPor, 'base de cálculo do IRRF.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value is considered in' )
aAdd( aHlpEng, 'IRRF calculation basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor se considerara en la' )
aAdd( aHlpSpa, 'base de calculo del IRRF.' )

PutHelp( "PGW5_BASIRR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_BASIRR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor será considerado na' )
aAdd( aHlpPor, 'base de cálculo do INSS, tanto na parte' )
aAdd( aHlpPor, 'autônomo com  na parte empresa.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value is considered in' )
aAdd( aHlpEng, 'INSS calculation base in the autonomous' )
aAdd( aHlpEng, 'part and the company part.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor se considerara en la' )
aAdd( aHlpSpa, 'base de calculo del INSS, tanto en la' )
aAdd( aHlpSpa, 'parte autonomo como en la parte empresa.' )

PutHelp( "PGW5_BASINS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_BASINS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor será considerado na' )
aAdd( aHlpPor, 'base de cálculo do ISS.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value is considered in' )
aAdd( aHlpEng, 'ISS calculation basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor se considerara en la' )
aAdd( aHlpSpa, 'base de calculo del ISS.' )

PutHelp( "PGW5_BASISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_BASISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor será considerado na' )
aAdd( aHlpPor, 'base de cálculo do SEST/SENAT.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value is considered in' )
aAdd( aHlpEng, 'SEST/SENAT calculation basis.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor se considerara en la' )
aAdd( aHlpSpa, 'base de calculo del SEST/SENAT.' )

PutHelp( "PGW5_BASEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW5_BASEST" + CRLF

//
// Helps Tabela GW6
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Nome of issuer of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura de flete.' )

PutHelp( "PGW6_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura de flete.' )

PutHelp( "PGW6_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_NRFAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision de la factura de flete.' )

PutHelp( "PGW6_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor bruto da fatura de frete, sem' )
aAdd( aHlpPor, 'descontos ou acréscimos.' )
aHlpEng := {}
aAdd( aHlpEng, 'Gross value of freight, without' )
aAdd( aHlpEng, 'discounts or increases.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor bruto de la factura de flete, sin' )
aAdd( aHlpSpa, 'descuentos o aumentos.' )

PutHelp( "PGW6_VLFATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLFATU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de desconto cedido na fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Discount value assigned in freight' )
aAdd( aHlpEng, 'invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de descuento cedido en la factura' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGW6_VLDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS correspondente aos fretes' )
aAdd( aHlpPor, 'relacionados na fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value corresponding to freights' )
aAdd( aHlpEng, 'listed in invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS correspondiente a los' )
aAdd( aHlpSpa, 'fletes mencionados en la factura.' )

PutHelp( "PGW6_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS que será retido no' )
aAdd( aHlpPor, 'pagamento da fatura. Este valor é' )
aAdd( aHlpPor, 'descontado do valor bruto da fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value withheld in payment of' )
aAdd( aHlpEng, 'invoice. This value is discounted from' )
aAdd( aHlpEng, 'invoice gross value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS que se retendra en el pago' )
aAdd( aHlpSpa, 'de la factura. Este valor se descuenta' )
aAdd( aHlpSpa, 'del valor bruto de la factura.' )

PutHelp( "PGW6_VLICRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLICRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total de ISS dos documentos de' )
aAdd( aHlpPor, 'frete associados a fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Total ISS value of freight documents' )
aAdd( aHlpEng, 'associated with freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor total de ISS de los documentos de' )
aAdd( aHlpSpa, 'flete vinculados a la factura de flete.' )

PutHelp( "PGW6_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ISS retido.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of Withheld ISS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ISS retenido.' )

PutHelp( "PGW6_VLISRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLISRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de juros cobrados na fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of interests charged in freight' )
aAdd( aHlpEng, 'invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de intereses cobrados en la' )
aAdd( aHlpSpa, 'factura de flete.' )

PutHelp( "PGW6_VLJURO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_VLJURO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de criação da fatura de frete no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of freight invoice in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de creacion de la factura de flete' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGW6_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Due date of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de vencimiento de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_DTVENC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTVENC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica de que forma a fatura de frete' )
aAdd( aHlpPor, 'foi registrada no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates how invoice was registered' )
aAdd( aHlpEng, 'in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica de que forma la factura de flete' )
aAdd( aHlpSpa, 'se registro en el sistema.' )

PutHelp( "PGW6_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que ocorreu o bloqueio da' )
aAdd( aHlpPor, 'fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when invoice was blocked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que ocurrio el bloqueo de la' )
aAdd( aHlpSpa, 'factura.' )

PutHelp( "PGW6_DTBLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTBLOQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que ocorreu o bloqueio da' )
aAdd( aHlpPor, 'fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when invoice was blocked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que ocurrio el bloqueo de la' )
aAdd( aHlpSpa, 'factura.' )

PutHelp( "PGW6_HRBLOQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRBLOQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário cuja operação gerou o' )
aAdd( aHlpPor, 'bloqueio da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user whose operation generated' )
aAdd( aHlpEng, 'freight invoice blockage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario cuya operacion genero' )
aAdd( aHlpSpa, 'el bloqueo de la factura de flete.' )

PutHelp( "PGW6_USUBLO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUBLO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo do bloqueio da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason for freight invoice blockage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo del bloqueo de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_MOTBLO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTBLO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação da fatura de frete em' )
aAdd( aHlpPor, 'relação a sua conferência e aprovação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates status of freight invoice' )
aAdd( aHlpEng, 'regarding its verification and approval.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion de la factura de' )
aAdd( aHlpSpa, 'flete con relacion a su verificacion y' )
aAdd( aHlpSpa, 'aprobacion.' )

PutHelp( "PGW6_SITAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SITAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a fatura de frete foi' )
aAdd( aHlpPor, 'aprovada para pagamento, após ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight invoice was approved' )
aAdd( aHlpEng, 'for payment, after verification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la factura de flete se' )
aAdd( aHlpSpa, 'aprobo para pago, despues de' )
aAdd( aHlpSpa, 'verificarse.' )

PutHelp( "PGW6_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a fatura de frete foi' )
aAdd( aHlpPor, 'aprovada para pagamento, após ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight invoice was approved' )
aAdd( aHlpEng, 'for payment, after verification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que la factura de flete se' )
aAdd( aHlpSpa, 'aprobo para pago, despues de' )
aAdd( aHlpSpa, 'verificarse.' )

PutHelp( "PGW6_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário de aprovação da fatura' )
aAdd( aHlpPor, 'de frete para pagamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who approved freight' )
aAdd( aHlpEng, 'invoice for payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario de aprobacion de la' )
aAdd( aHlpSpa, 'factura de flete para pago.' )

PutHelp( "PGW6_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo do desbloqueio da fatura de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason for freight invoice unblockage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo del desbloqueo de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_MOTDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação da fatura em relação' )
aAdd( aHlpPor, 'ao Financeiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates invoice status regarding' )
aAdd( aHlpEng, 'Financial' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion de la factura con' )
aAdd( aHlpSpa, 'relacion al Financiero.' )

PutHelp( "PGW6_SITFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_SITFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a fatura de frete foi' )
aAdd( aHlpPor, 'enviada para o Financeiro para' )
aAdd( aHlpPor, 'pagamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when freight invoice was sent to' )
aAdd( aHlpEng, 'Financial for payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la factura de flete se' )
aAdd( aHlpSpa, 'envio al Financiero para pago.' )

PutHelp( "PGW6_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DTFIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a fatura de frete foi' )
aAdd( aHlpPor, 'enviada para o Financeiro, após ter sido' )
aAdd( aHlpPor, 'conferida.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when freight invoice was sent to' )
aAdd( aHlpEng, 'Financial, after verification.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en que la factura de flete se envio' )
aAdd( aHlpSpa, 'al Financiero, despues de verificarse.' )

PutHelp( "PGW6_HRFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_HRFIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que enviou a fatura de' )
aAdd( aHlpPor, 'frete para o Financeiro.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who sent freight invoice to' )
aAdd( aHlpEng, 'Financial.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que envio la factura' )
aAdd( aHlpSpa, 'de flete al Financiero.' )

PutHelp( "PGW6_USUFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_USUFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observações acerca da fatura de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Note regarding freight invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observaciones acerca de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW6_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto ICMS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Withheld ICMS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto ICMS Retenido' )

PutHelp( "PGW6_DSICCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSICCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto ICMS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of Withheld ICMS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto ICMS Retenido' )

PutHelp( "PGW6_DSICCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSICCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código Imposto ISS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Withheld ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo Impuesto ISS Retenido' )

PutHelp( "PGW6_DSISCD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSISCD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação Imposto ISS Retido' )
aHlpEng := {}
aAdd( aHlpEng, 'Classification of Withheld ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion Impuesto ISS Retenido' )

PutHelp( "PGW6_DSISCL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSISCL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécie de Título Fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice Bill Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especie de Titulo Factura' )

PutHelp( "PGW6_DSESPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_DSESPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Natureza de Título' )
aHlpEng := {}
aAdd( aHlpEng, 'Bill Type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Naturaleza de Titulo' )

PutHelp( "PGW6_PRNAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_PRNAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Motivo Rejeição Financeiro' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Motivo de rechazo' )
aAdd( aHlpSpa, 'financiero' )

PutHelp( "PGW6_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW6_MOTFIN" + CRLF

//
// Helps Tabela GW7
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PGW7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emissor da Fatura' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor de la factura' )

PutHelp( "PGW7_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Serie da fatura.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura.' )

PutHelp( "PGW7_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da fatura.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura.' )

PutHelp( "PGW7_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_NRFAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision' )

PutHelp( "PGW7_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia' )

PutHelp( "PGW7_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a conta contábil' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe la cuenta contable' )

PutHelp( "PGW7_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_CTACTB" + CRLF

//
// Helps Tabela GW8
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGW8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do documento de cargas' )
aAdd( aHlpPor, 'do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar Enter type of item load' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de documento de cargas' )
aAdd( aHlpSpa, 'del item.' )

PutHelp( "PGW8_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor do documento' )
aAdd( aHlpPor, 'de carga do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document of item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de carga' )
aAdd( aHlpSpa, 'del item.' )

PutHelp( "PGW8_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document of item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga del item.' )

PutHelp( "PGW8_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of load document of item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga del item.' )

PutHelp( "PGW8_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial que numera o item no' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential number numbering item in load' )
aAdd( aHlpEng, 'document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial que numera el item en' )
aAdd( aHlpSpa, 'el documento de carga.' )

PutHelp( "PGW8_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código ou a nomenclatura que' )
aAdd( aHlpPor, 'identifica o item do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code or nomenclature identifying' )
aAdd( aHlpEng, 'load document item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo o la nomenclatura que' )
aAdd( aHlpSpa, 'identifica el item del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW8_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_ITEM  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descriçao do item do' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter description of load document item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la descripcion del item del' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGW8_DSITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da classificaçao de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of freight classification' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la clasificacion' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGW8_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao da classificaçao de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight classification' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la clasificacion de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW8_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter item amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la cantidad del item.' )

PutHelp( "PGW8_QTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_QTDE  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do item para cálculo de ad' )
aAdd( aHlpPor, 'valorem, quando houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of item for calculation of ad' )
aAdd( aHlpEng, 'valorem, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del item para calculo de ad' )
aAdd( aHlpSpa, 'valorem, cuando exista.' )

PutHelp( "PGW8_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_VALOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o volume total ocupado pelos' )
aAdd( aHlpPor, 'itens em metros cúbicos' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter total volume occupied by items in' )
aAdd( aHlpEng, 'cubic meters' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el volumen total ocupado por' )
aAdd( aHlpSpa, 'los items en metros cubicos.' )

PutHelp( "PGW8_VOLUME", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_VOLUME" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso real do item da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter real weight of load item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el peso real del item de la' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW8_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_PESOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso cubado do item da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter cubic weight of load item' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el peso cubicado del item de la' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGW8_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_PESOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Grouping data for accounting' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Dato agrupador para contabilidad.' )

PutHelp( "PGW8_INFO1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO1 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Grouping data for accounting' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Dato agrupador para contabilidad.' )

PutHelp( "PGW8_INFO2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO2 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Grouping data for accounting' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Dato agrupador para contabilidad.' )

PutHelp( "PGW8_INFO3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO3 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Grouping data for accounting' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Dato agrupador para contabilidad.' )

PutHelp( "PGW8_INFO4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO4 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabilização' )
aHlpEng := {}
aAdd( aHlpEng, 'Grouping data for accounting' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Dato agrupador para contabilidad.' )

PutHelp( "PGW8_INFO5 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO5 " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o item deve fazer parte do' )
aAdd( aHlpPor, 'rateio contábil do valor de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if item must be part of' )
aAdd( aHlpEng, 'accounting apportionment of freight' )
aAdd( aHlpEng, 'value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el item debe formar parte' )
aAdd( aHlpSpa, 'del prorrateo contable del valor de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGW8_RATEIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_RATEIO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de item quando' )
aAdd( aHlpPor, 'houver tributação específica de ICMS' )
aAdd( aHlpPor, 'para o frete do item' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of item type when there is' )
aAdd( aHlpEng, 'specific ICMS taxation for item freight' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de item' )
aAdd( aHlpSpa, 'cuando haya tributacion especifica de' )
aAdd( aHlpSpa, 'ICMS para el flete del item.' )

PutHelp( "PGW8_TPITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TPITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo do Item.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of item type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Tipo de Item.' )

PutHelp( "PGW8_DSTPIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSTPIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o frete do item é tributado' )
aAdd( aHlpPor, 'de PIS' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter if item freight is taxed from PIS' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el flete del item se tributa' )
aAdd( aHlpSpa, 'de PIS.' )

PutHelp( "PGW8_TRIBP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TRIBP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o frete do item é tributado' )
aAdd( aHlpPor, 'de COFINS' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter if item freight is taxed from' )
aAdd( aHlpEng, 'COFINS' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el flete del item se tributa' )
aAdd( aHlpSpa, 'de COFINS.' )

PutHelp( "PGW8_TRIBC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TRIBC " + CRLF

//
// Helps Tabela GW9
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PGW9_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do contrato' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato' )

PutHelp( "PGW9_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia' )

PutHelp( "PGW9_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_SEQ   " + CRLF

//
// Helps Tabela GWA
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWA_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento associado ao movimento' )
aAdd( aHlpPor, 'contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of document associated with' )
aAdd( aHlpEng, 'accounting transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de documento vinculado al' )
aAdd( aHlpSpa, 'movimiento contable.' )

PutHelp( "PGWA_TPDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_TPDOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especie do documento de frete, quando' )
aAdd( aHlpPor, 'movimento contábil for relacionado a' )
aAdd( aHlpPor, 'este tipo de documento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of freight document, when' )
aAdd( aHlpEng, 'accounting transfer regards this type of' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especie de documento de flete, cuando el' )
aAdd( aHlpSpa, 'movimiento contable se vincule a este' )
aAdd( aHlpSpa, 'tipo de documento.' )

PutHelp( "PGWA_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emissor do documento associado' )
aAdd( aHlpPor, 'ao movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of document associated' )
aAdd( aHlpEng, 'with accounting transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento' )
aAdd( aHlpSpa, 'vinculado al movimiento contable.' )

PutHelp( "PGWA_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor del documento.' )

PutHelp( "PGWA_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento associado ao' )
aAdd( aHlpPor, 'movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of document associated with' )
aAdd( aHlpEng, 'accounting transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento vinculado al' )
aAdd( aHlpSpa, 'movimiento contable.' )

PutHelp( "PGWA_SERIE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SERIE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento associado ao' )
aAdd( aHlpPor, 'movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of document associated with' )
aAdd( aHlpEng, 'accounting transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento vinculado al' )
aAdd( aHlpSpa, 'movimiento contable.' )

PutHelp( "PGWA_NRDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_NRDOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão do documento associado' )
aAdd( aHlpPor, 'ao movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of document associated' )
aAdd( aHlpEng, 'with accounting transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento vinculado' )
aAdd( aHlpSpa, 'al movimiento contable.' )

PutHelp( "PGWA_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador da transação à qual se' )
aAdd( aHlpPor, 'relaciona o movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Identifier of transaction with which' )
aAdd( aHlpEng, 'accounting transfer is associated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificador de la transaccion a la' )
aAdd( aHlpSpa, 'cual se vincula el movimiento contable.' )

PutHelp( "PGWA_CDTRAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDTRAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Seqüência do movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of accounting transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del movimiento contable.' )

PutHelp( "PGWA_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o movimento é relativo à' )
aAdd( aHlpPor, 'provisão ou realização do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if transfer regards the' )
aAdd( aHlpEng, 'freight accomplishment or provision.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el movimiento se refiere a la' )
aAdd( aHlpSpa, 'provision o realizacion del flete.' )

PutHelp( "PGWA_TPMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_TPMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de referência do movimento' )
aAdd( aHlpPor, 'contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of reference of accounting' )
aAdd( aHlpEng, 'transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de referencia del movimiento' )
aAdd( aHlpSpa, 'contable.' )

PutHelp( "PGWA_DTMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DTMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil de crédito do valor do' )
aAdd( aHlpPor, 'movimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Credit checking account of transfer' )
aAdd( aHlpEng, 'value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable de credito del valor del' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGWA_CTACRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CTACRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWA_DSCTCR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSCTCR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil de débito do valor do' )
aAdd( aHlpPor, 'movimento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Debit checking account of transfer value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable de debito del valor del' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGWA_CTADEB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CTADEB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWA_DSCTDB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSCTDB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do movimento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of accounting transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del movimiento contable.' )

PutHelp( "PGWA_VLMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_VLMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição breve do movimento contábil,' )
aAdd( aHlpPor, 'sua finalidade, sua origem, etc.' )
aHlpEng := {}
aAdd( aHlpEng, 'Brief description of accounting' )
aAdd( aHlpEng, 'transfer, purpose, origin, etc.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion breve del movimiento' )
aAdd( aHlpSpa, 'contable, finalidad, origen, etc.' )

PutHelp( "PGWA_DSHIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSHIST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o movimento contábil foi' )
aAdd( aHlpPor, 'listado no demonstrativo contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if accounting transfer was' )
aAdd( aHlpEng, 'listed in accounting statement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el movimiento contable se' )
aAdd( aHlpSpa, 'listo en el estado demostrativo' )
aAdd( aHlpSpa, 'contable.' )

PutHelp( "PGWA_DEMONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DEMONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação de Integração do Movimento' )
aAdd( aHlpPor, 'Contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Integration Status of Accounting' )
aAdd( aHlpEng, 'Transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de Integracion del Movimiento' )
aAdd( aHlpSpa, 'Contable.' )

PutHelp( "PGWA_SITCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SITCTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do Lote de' )
aAdd( aHlpPor, 'Integração.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays code of integration lot.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta el codigo del Lote de' )
aAdd( aHlpSpa, 'Integracion.' )

PutHelp( "PGWA_CODLOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CODLOT" + CRLF

//
// Helps Tabela GWB
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWB_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de documento' )
aAdd( aHlpSpa, 'de carga.' )

PutHelp( "PGWB_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Emissor do Documento de Carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Emisor del Documento de' )
aAdd( aHlpSpa, 'Carga.' )

PutHelp( "PGWB_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWB_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWB_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do unitizador' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter unitizer code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del unitizador.' )

PutHelp( "PGWB_CDUNIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_CDUNIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Unitizador utilizado no' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Unitizer used in load' )
aAdd( aHlpEng, 'freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Unitizador utilizado en' )
aAdd( aHlpSpa, 'el documento de carga.' )

PutHelp( "PGWB_DSUNIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_DSUNIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade de unitizadores' )
aAdd( aHlpPor, 'que compõem a carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter amount of unitizers composing load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la cantidad de unitizadores que' )
aAdd( aHlpSpa, 'conforma la carga.' )

PutHelp( "PGWB_QTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWB_QTDE  " + CRLF

//
// Helps Tabela GWD
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWD_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a ocorrência na' )
aAdd( aHlpPor, 'filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. identifying occurrence in branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ocurrencia en' )
aAdd( aHlpSpa, 'la sucursal.' )

PutHelp( "PGWD_NROCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_NROCO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição breve da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Brief occurrence description .' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion breve de la ocurrencia.' )

PutHelp( "PGWD_DSOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DSOCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Currency Type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de ocurrencia.' )

PutHelp( "PGWD_CDTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_CDTIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Currency Type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del tipo da ocurrencia.' )

PutHelp( "PGWD_DSTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DSTIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do motivo da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of occurrence reason.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del motivo de la ocurrencia.' )

PutHelp( "PGWD_CDMOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_CDMOT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do motivo da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of occurrence reason.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del motivo de la ocurrencia.' )

PutHelp( "PGWD_DSMOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DSMOT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Texto que descreve o fato que gerou a' )
aAdd( aHlpPor, 'ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Text describing fact generating' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Texto que describe el hecho que genero' )
aAdd( aHlpSpa, 'la ocurrencia.' )

PutHelp( "PGWD_DSPROB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DSPROB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Texto que descreve a ação tomada para' )
aAdd( aHlpPor, 'resolução da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Text describing action taken for' )
aAdd( aHlpEng, 'occurrence resolution.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Texto que describre la accion tomada' )
aAdd( aHlpSpa, 'para resolver la ocurrencia.' )

PutHelp( "PGWD_DSSOLU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DSSOLU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a ocorrência aconteceu.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when occurrence happened.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la que sucedio la ocurrencia.' )

PutHelp( "PGWD_DTOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DTOCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a ocorrência aconteceu.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when occurrence happened.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la ocurrencia.' )

PutHelp( "PGWD_HROCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_HROCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a ocorrência foi registrada' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when occurrence was registered in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual se registro la' )
aAdd( aHlpSpa, 'ocurrencia en el sistema.' )

PutHelp( "PGWD_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a ocorrência foi registrada' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when occurrence was registered in' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual se registro la' )
aAdd( aHlpSpa, 'ocurrencia en el sistema.' )

PutHelp( "PGWD_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a ocorrência foi aprovada ou' )
aAdd( aHlpPor, 'reprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when occurrence was approved or' )
aAdd( aHlpEng, 'denied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual la ocurrencia se aprobo' )
aAdd( aHlpSpa, 'o reprobo.' )

PutHelp( "PGWD_DTBAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_DTBAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que a ocorrência foi aprovada ou' )
aAdd( aHlpPor, 'reprovada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when occurrence was approved or' )
aAdd( aHlpEng, 'denied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual se aprobo o reprobo la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGWD_HRBAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_HRBAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Occurrence status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la ocurrencia.' )

PutHelp( "PGWD_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da pessoa de contato que reportou a' )
aAdd( aHlpPor, 'ocorrência ou que pode ser acionada para' )
aAdd( aHlpPor, 'mais detalhes sobre a mesma.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of contact person who reported' )
aAdd( aHlpEng, 'occurrence or who can be contacted for' )
aAdd( aHlpEng, 'more details.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la persona de contacto que' )
aAdd( aHlpSpa, 'reporto la ocurrencia o que puede' )
aAdd( aHlpSpa, 'activarse para mas detalles sobre esta.' )

PutHelp( "PGWD_NMCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_NMCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do cliente relacionado à' )
aAdd( aHlpPor, 'ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of customer regarding occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del cliente relacionado con la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGWD_NMCLI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_NMCLI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que registrou a' )
aAdd( aHlpPor, 'ocorrência no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who registered occurrence' )
aAdd( aHlpEng, 'in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que registro la' )
aAdd( aHlpSpa, 'ocurrencia en el sistema.' )

PutHelp( "PGWD_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que efetuou a aprovação' )
aAdd( aHlpPor, 'ou reprovação da ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who approved or denied' )
aAdd( aHlpEng, 'occurrence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que realizo la' )
aAdd( aHlpSpa, 'aprobacion o reprobacion de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGWD_USUBAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_USUBAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de pernoites a serem pagas' )
aAdd( aHlpPor, 'nesta ocorrência. Este valor será' )
aAdd( aHlpPor, 'multiplicado pelo valor de pernoite' )
aAdd( aHlpPor, 'informado na tabela de frete' )
aAdd( aHlpPor, 'correspondente ao documento de carga' )
aAdd( aHlpPor, 'relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Amount of overnights stays to be paid in' )
aAdd( aHlpEng, 'this occurrence. This value is' )
aAdd( aHlpEng, 'multiplied but the amount overnight' )
aAdd( aHlpEng, 'stays entered in freight table' )
aAdd( aHlpEng, 'corresponding to the load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de pernoctadas que se pagaran' )
aAdd( aHlpSpa, 'en esta ocurrencia. Este valor se' )
aAdd( aHlpSpa, 'multiplicara por el valor de pernoctadas' )
aAdd( aHlpSpa, 'informado en la tabla de flete' )
aAdd( aHlpSpa, 'correspondiente al documento de carga' )
aAdd( aHlpSpa, 'relacionado.' )

PutHelp( "PGWD_QTPERN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_QTPERN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da movimentação de pátio' )
aAdd( aHlpPor, 'relacionada à ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Yard movement number related to the' )
aAdd( aHlpEng, 'event.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del movimiento de patio vinculado' )
aAdd( aHlpSpa, 'a la ocurrencia.' )

PutHelp( "PGWD_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do ponto de controle vinculado à' )
aAdd( aHlpPor, 'ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of the control point bind to the' )
aAdd( aHlpEng, 'event.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del punto de control vinculado a' )
aAdd( aHlpSpa, 'la ocurrencia.' )

PutHelp( "PGWD_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWD_CDPTCT" + CRLF

//
// Helps Tabela GWF
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica o cálculo de frete' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight calculation' )
aAdd( aHlpEng, 'in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWF_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente cliente que está' )
aAdd( aHlpPor, 'enviando a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, customer, being sent to' )
aAdd( aHlpEng, 'good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor cliente que esta' )
aAdd( aHlpSpa, 'enviando la mercaderia.' )

PutHelp( "PGWF_EMIREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Sender' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Remitente.' )

PutHelp( "PGWF_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente cliente que receberá' )
aAdd( aHlpPor, 'a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, customer, receiving' )
aAdd( aHlpEng, 'good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor cliente que recibira' )
aAdd( aHlpSpa, 'la mercaderia.' )

PutHelp( "PGWF_EMIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Destinatario.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Recipient.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Destinatario.' )

PutHelp( "PGWF_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente de Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of redispatch issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor de Redespacho.' )

PutHelp( "PGWF_EMIRED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIRED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Redespachante do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Redispatcher' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Redespachante del Flete.' )

PutHelp( "PGWF_NMRED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMRED " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente que será o' )
aAdd( aHlpPor, 'responsável pelo pagamento do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer in charge of freight' )
aAdd( aHlpEng, 'payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor que sera el' )
aAdd( aHlpSpa, 'responsable por el pago del flete.' )

PutHelp( "PGWF_EMIPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Pagador do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Payer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Pagador del Flete.' )

PutHelp( "PGWF_NMPAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMPAG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente transportador ou' )
aAdd( aHlpPor, 'autônomo responsável por este frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous in' )
aAdd( aHlpEng, 'charge of this freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor transportador o' )
aAdd( aHlpSpa, 'autonomo responsablel por este flete.' )

PutHelp( "PGWF_TRANSP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Carrier name.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador.' )

PutHelp( "PGWF_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a origem dos valores do cálculo' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates origin of freight' )
aAdd( aHlpEng, 'calculation values' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el origen de los valores de' )
aAdd( aHlpSpa, 'calculo de flete.' )

PutHelp( "PGWF_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de cálculo do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates freight calculation type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de calculo del flete.' )

PutHelp( "PGWF_TPCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de frete ao qual o cálculo' )
aAdd( aHlpPor, 'corresponde.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of freight to which' )
aAdd( aHlpEng, 'calculation corresponds.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de flete al cual' )
aAdd( aHlpSpa, 'corresponde el calculo.' )

PutHelp( "PGWF_TPFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a que documento de frete o' )
aAdd( aHlpPor, 'cálculo se relacionará.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates to which calculation' )
aAdd( aHlpEng, 'freight document relates.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica a que documento de flete se' )
aAdd( aHlpSpa, 'vinculara el calculo.' )

PutHelp( "PGWF_FINCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FINCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de origem, a partir da' )
aAdd( aHlpPor, 'qual é calculado o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of origin city, as from which' )
aAdd( aHlpEng, 'freight is calculated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de origen, a partir' )
aAdd( aHlpSpa, 'de la cual se calcula el flete.' )

PutHelp( "PGWF_CIDORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Origem do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Origin City' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Origen del Flete.' )

PutHelp( "PGWF_NMCIOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMCIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de destino, até onde é' )
aAdd( aHlpPor, 'calculado o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of destination city until where' )
aAdd( aHlpEng, 'freight is calculated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de destino hasta' )
aAdd( aHlpSpa, 'donde se calcula el el flete.' )

PutHelp( "PGWF_CIDDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Destino do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Destination City' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Destino del' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGWF_NMCIDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMCIDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endereço de entrega da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Delivery address of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Direccion de entrega de la mercaderia.' )

PutHelp( "PGWF_ENDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ENDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do bairro de entrega da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of district of delivery of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del barrio de entrega de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWF_BAIENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BAIENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de entrega da' )
aAdd( aHlpPor, 'mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of city of delivery of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de entrega de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWF_CIDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o cálculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual se creo el calculo.' )

PutHelp( "PGWF_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o cálculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual se creo el calculo.' )

PutHelp( "PGWF_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que criou o cálculo de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who created freight' )
aAdd( aHlpEng, 'calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que creo el calculo' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGWF_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data prevista de entrega da mercadoria,' )
aAdd( aHlpPor, 'calculada com base no prazo informado na' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Estimate delivery date of good,' )
aAdd( aHlpEng, 'calculated based on dead line informed' )
aAdd( aHlpEng, 'in freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha prevista de entrega de la' )
aAdd( aHlpSpa, 'mercaderia, calculada con base en el' )
aAdd( aHlpSpa, 'plazo informado en la tabla de flete.' )

PutHelp( "PGWF_DTPREN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_DTPREN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora prevista de entrega da mercadoria,' )
aAdd( aHlpPor, 'calculada com base no prazo informado na' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Estimate time date of good, calculated' )
aAdd( aHlpEng, 'based on dead line informed in freight' )
aAdd( aHlpEng, 'table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora prevista de entrega de la' )
aAdd( aHlpSpa, 'mercaderia, calculada con base en el' )
aAdd( aHlpSpa, 'plazo informado en la tabla de flete.' )

PutHelp( "PGWF_HRPREN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_HRPREN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador de carregamento. Pode ser' )
aAdd( aHlpPor, 'o número do romaneio de carga ou um' )
aAdd( aHlpPor, 'código de rastreamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Loading identifier. It can be load' )
aAdd( aHlpEng, 'shipping list number or a tracking code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificador de carga. Puede ser el' )
aAdd( aHlpSpa, 'numero de la lista de embarque de carga' )
aAdd( aHlpSpa, 'o un codigo de rastreo.' )

PutHelp( "PGWF_CARREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CARREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do romaneio de carga ao qual o' )
aAdd( aHlpPor, 'cálculo de frete está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load shipping list to which' )
aAdd( aHlpEng, 'freight calculation is linked' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la lista de embarque de carga' )
aAdd( aHlpSpa, 'a la cual esta vinculado el calculo de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRROM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ajuste do cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Adjustment calculation value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ajuste del calculo.' )

PutHelp( "PGWF_VLAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de tributação do frete' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of freight taxation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de tributacion del flete.' )

PutHelp( "PGWF_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado como base de calculo do' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used as ISS calculation base' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado como base de calculo del' )
aAdd( aHlpSpa, 'ISS.' )

PutHelp( "PGWF_BASISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BASISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente a aliquota de ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Value corresponding to ISS rate' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor correspondiente a la alicuota de' )
aAdd( aHlpSpa, 'ISS.' )

PutHelp( "PGWF_PCISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ISS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'ISS value corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ISS correspondiente al flete.' )

PutHelp( "PGWF_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado com base de cálculo para' )
aAdd( aHlpPor, 'o ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used based on the calculation base' )
aAdd( aHlpEng, 'for ICMS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo para' )
aAdd( aHlpSpa, 'el ICMS.' )

PutHelp( "PGWF_BASICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BASICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de ICMS efetivamente aplicado' )
aAdd( aHlpPor, 'sobre a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS percentage applied on good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de ICMS efectivamente' )
aAdd( aHlpSpa, 'aplicado sobre la mercaderia.' )

PutHelp( "PGWF_PCICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de redução da aliquota de' )
aAdd( aHlpPor, 'ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage of reduction of ICMS rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de reduccion de la alicuota' )
aAdd( aHlpSpa, 'de ICMS.' )

PutHelp( "PGWF_PCREIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCREIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS correspondiente al flete.' )

PutHelp( "PGWF_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS a ser retido pelo' )
aAdd( aHlpPor, 'embarcador.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value to be withheld by shipper.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS que el embarcador debe' )
aAdd( aHlpSpa, 'retener.' )

PutHelp( "PGWF_ICMRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ICMRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado com base de cálculo para' )
aAdd( aHlpPor, 'o PIS/COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used with base of calculation for' )
aAdd( aHlpEng, 'PIS/COFINS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo para' )
aAdd( aHlpSpa, 'el PIS/COFINS.' )

PutHelp( "PGWF_BAPICO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BAPICO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de PIS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'PIS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de PIS correspondiente al flete.' )

PutHelp( "PGWF_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de COFINS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'COFINS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de COFINS correspondiente al' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_VLCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial emissora da pre-fatura ao qual o' )
aAdd( aHlpPor, 'calculo está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuing branch to which calculation is' )
aAdd( aHlpEng, 'linked to.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal emisora de la factura previa a' )
aAdd( aHlpSpa, 'la cual  esta vinculada el calculo.' )

PutHelp( "PGWF_FILPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da pré-fatura ao qual o cálculo' )
aAdd( aHlpPor, 'está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Pre-invoice number to which calculation' )
aAdd( aHlpEng, 'is linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura al cual esta' )
aAdd( aHlpSpa, 'vinculado el calculo.' )

PutHelp( "PGWF_NRPREF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRPREF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do contrato com autonomo ao qual' )
aAdd( aHlpPor, 'o calculo de frete está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of contract with autonomous to' )
aAdd( aHlpEng, 'which calculation is linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato con autonomo al cual' )
aAdd( aHlpSpa, 'esta vinculado el calculo de flete.' )

PutHelp( "PGWF_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cálculo é correspondente a' )
aAdd( aHlpPor, 'um frete único que acoberta várias' )
aAdd( aHlpPor, 'entregas.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if calculation corresponds' )
aAdd( aHlpEng, 'to a single freight covering several' )
aAdd( aHlpEng, 'deliveries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el calculo corresponde a un' )
aAdd( aHlpSpa, 'flete unico que cubre varias entregas.' )

PutHelp( "PGWF_IDFRVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_IDFRVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cálculo é proveniente de um' )
aAdd( aHlpPor, 'agrupamento de outros calculos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if calculation comes from a' )
aAdd( aHlpEng, 'group of other calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el calculo proviene de una' )
aAdd( aHlpSpa, 'agrupacion de otros calculos.' )

PutHelp( "PGWF_AGRUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_AGRUP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do trecho no itinerario do' )
aAdd( aHlpPor, 'documento de carga com o qual o calculo' )
aAdd( aHlpPor, 'esta relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of spaces in itinerary of load' )
aAdd( aHlpEng, 'document to which calculation is' )
aAdd( aHlpEng, 'related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del tramo en el trayecto del' )
aAdd( aHlpSpa, 'documento de carga con el cual esta' )
aAdd( aHlpSpa, 'vinculado el calculo.' )

PutHelp( "PGWF_SEQTRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_SEQTRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observação sobre o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Note on freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observacion sobre el flete.' )

PutHelp( "PGWF_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Imposto ICMS/ISS.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS/ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Impuesto ICMS/ISS.' )

PutHelp( "PGWF_IMPOST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_IMPOST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o ICMS previsto no Cálculo de' )
aAdd( aHlpPor, 'Frete irá gerar crédito pelo Documento' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el ICMS previsto en el' )
aAdd( aHlpSpa, 'Cálculo de Flete generara credito por el' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGWF_CRDICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o PIS e o COFINS previstos no' )
aAdd( aHlpPor, 'Cálculo de Frete irão gerar crédito pelo' )
aAdd( aHlpPor, 'Documento de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el PIS  y  el COFINS' )
aAdd( aHlpSpa, 'previstos en el Cálculo de Flete' )
aAdd( aHlpSpa, 'generara credito por el documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_CRDPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDPC " + CRLF

//
// Helps Tabela GWG
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica o cálculo de frete' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying calculation of' )
aAdd( aHlpEng, 'freight in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWG_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_NRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação de frete vinculada à' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight classification linked to' )
aAdd( aHlpEng, 'negotiation of freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion de flete vinculada a la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGWG_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica o tipo de operação da' )
aAdd( aHlpPor, 'negociação da tabela.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies type of operation of table' )
aAdd( aHlpEng, 'negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica el tipo de operacion de la' )
aAdd( aHlpSpa, 'negociacion de la tabla.' )

PutHelp( "PGWG_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de início da vigência da negociação' )
aAdd( aHlpPor, 'da tabela de frete, usada no cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Beginning date of effectiveness of' )
aAdd( aHlpEng, 'freight table used in calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha inicial de la vigencia de la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete,' )
aAdd( aHlpSpa, 'utilizada en el calculo.' )

PutHelp( "PGWG_DTVALI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_DTVALI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, transportador ou' )
aAdd( aHlpPor, 'autônomo, ao qual está relacionado a' )
aAdd( aHlpPor, 'tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous,' )
aAdd( aHlpEng, 'to which freight table is related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, transportador o' )
aAdd( aHlpSpa, 'autonomo, al cual esta vinculada la' )
aAdd( aHlpSpa, 'tabla de flete.' )

PutHelp( "PGWG_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la tabla de flete.' )

PutHelp( "PGWG_NRTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_NRTAB " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da negociação da tabela de frete' )
aAdd( aHlpPor, 'usada no cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Negotiation number of freight table used' )
aAdd( aHlpEng, 'in calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la negociacion de la tabla de' )
aAdd( aHlpSpa, 'flete utilizada en el calculo.' )

PutHelp( "PGWG_NRNEG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_NRNEG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia que identifica a faixa ou tipo' )
aAdd( aHlpPor, 'de veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence identifying range or type of' )
aAdd( aHlpEng, 'vehicle.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia que identifica el rango o tipo' )
aAdd( aHlpSpa, 'de vehiculo.' )

PutHelp( "PGWG_CDFXTV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_CDFXTV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta informações da faixa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying range information.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra informacion del Rango.' )

PutHelp( "PGWG_INFFXA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_INFFXA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de veículo vinculado à negociação' )
aAdd( aHlpPor, 'da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of vehicle linked to negotiation of' )
aAdd( aHlpEng, 'freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de vehiculo vinculado a la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGWG_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a rota na' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying route in freight' )
aAdd( aHlpEng, 'negotiation table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ruta en la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGWG_NRROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_NRROTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta Informações da Rota.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying information of route.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra informacion de la Ruta.' )

PutHelp( "PGWG_INFROT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_INFROT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Volume, em metros cubicos, que a' )
aAdd( aHlpPor, 'mercadoria ocupa.' )
aHlpEng := {}
aAdd( aHlpEng, 'Volume, in cubic meters, that good' )
aAdd( aHlpEng, 'occupies.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Volumen que ocupa la mercaderia en metro' )
aAdd( aHlpSpa, 'cubicos.' )

PutHelp( "PGWG_QTM3  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_QTM3  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Weight of good' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso de la mercaderia.' )

PutHelp( "PGWG_QTPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_QTPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso cubado da mercadoria, calculado em' )
aAdd( aHlpPor, 'função do volume ocupado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Cubed weight of good calculated in' )
aAdd( aHlpEng, 'function of volume occupied.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso cubicado de la mercaderia,' )
aAdd( aHlpSpa, 'calculado en funcion del volumen' )
aAdd( aHlpSpa, 'ocupado.' )

PutHelp( "PGWG_PESCUB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_PESCUB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de itens transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Amount of items carried.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de items transportada.' )

PutHelp( "PGWG_QTITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_QTITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da mercadoria transportada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of good carried.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la mercaderia transportada.' )

PutHelp( "PGWG_VLMERC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWG_VLMERC" + CRLF

//
// Helps Tabela GWH
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga.' )

PutHelp( "PGWH_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo del documento de carga.' )

PutHelp( "PGWH_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emissor do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor del documento de carga.' )

PutHelp( "PGWH_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga.' )

PutHelp( "PGWH_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica o cálculo de frete' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying calculation of' )
aAdd( aHlpEng, 'freight in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWH_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWH_NRCALC" + CRLF

//
// Helps Tabela GWI
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica o cálculo de frete' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying calculation of' )
aAdd( aHlpEng, 'freight in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWI_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_NRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classificação de frete vinculada à' )
aAdd( aHlpPor, 'negociação da tabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight classification linked to' )
aAdd( aHlpEng, 'negotiation of freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clasificacion de flete vinculada a la' )
aAdd( aHlpSpa, 'negociacion de la tabla de flete.' )

PutHelp( "PGWI_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identifica o tipo de operação da' )
aAdd( aHlpPor, 'negociação da tabela.' )
aHlpEng := {}
aAdd( aHlpEng, 'It identifies type of operation of table' )
aAdd( aHlpEng, 'negotiation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identifica el tipo de operacion de la' )
aAdd( aHlpSpa, 'negociacion de la tabla.' )

PutHelp( "PGWI_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do componente de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of freight component' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del componente de flete.' )

PutHelp( "PGWI_CDCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_CDCOMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de frete calculado para o' )
aAdd( aHlpPor, 'componente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight value calculated for component.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de flete calculado para el' )
aAdd( aHlpSpa, 'componente.' )

PutHelp( "PGWI_VLFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_VLFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade usada para cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Amount used for calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad utilizada para calculo.' )

PutHelp( "PGWI_QTCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_QTCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se no calculo do componente foi' )
aAdd( aHlpPor, 'usado valor de frete mínimo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if minimum freight value' )
aAdd( aHlpEng, 'was used in calculation of component.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si en el calculo del componente' )
aAdd( aHlpSpa, 'se utiliza el valor de flete minimo.' )

PutHelp( "PGWI_IDMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_IDMIN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor do componente em' )
aAdd( aHlpPor, 'questão será somado no valor total do' )
aAdd( aHlpPor, 'frete do cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if value of component at' )
aAdd( aHlpEng, 'hand is added in the total freight value' )
aAdd( aHlpEng, 'of calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el valor del componente en' )
aAdd( aHlpSpa, 'cuestion se sumara al valor total del' )
aAdd( aHlpSpa, 'flete de calculo.' )

PutHelp( "PGWI_TOTFRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWI_TOTFRE" + CRLF

//
// Helps Tabela GWJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de identificação única' )
aAdd( aHlpPor, 'da pré-fatura na filial' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter pre-invoice sole identification' )
aAdd( aHlpEng, 'number at branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de identificacion' )
aAdd( aHlpSpa, 'unica de la factura previa en la' )
aAdd( aHlpSpa, 'sucursal.' )

PutHelp( "PGWJ_NRPF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRPF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da transportador da' )
aAdd( aHlpPor, 'pré-fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter ore-invoice carrier code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del transportador de' )
aAdd( aHlpSpa, 'la factura previa.' )

PutHelp( "PGWJ_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportadora da pré-fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of pre-invoice carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador de la factura' )
aAdd( aHlpSpa, 'previa.' )

PutHelp( "PGWJ_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NMTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao da pré-fatura no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of pre-invoice in system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la factura previa en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGWJ_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento previsto para a' )
aAdd( aHlpPor, 'pré-fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of expiration provided for' )
aAdd( aHlpEng, 'pre-invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de vencimiento previsto para la' )
aAdd( aHlpSpa, 'factura.previa' )

PutHelp( "PGWJ_DTVCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTVCTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a pré-fatura foi gerada no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when pre-invoice was generated in' )
aAdd( aHlpEng, 'the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se genero la factura previa' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGWJ_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que foi gerada a pré-fatura' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when pre-invoice was generated in' )
aAdd( aHlpEng, 'the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que se genero la factura' )
aAdd( aHlpSpa, 'previa en el sistema' )

PutHelp( "PGWJ_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que gerou a pré-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User who generated pre-invoice in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que genero la factura previa en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGWJ_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Aprovação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of approval.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Aprobacion.' )

PutHelp( "PGWJ_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécie de Provisão, usado na' )
aAdd( aHlpPor, 'integração.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de provisión, utilizado en la' )
aAdd( aHlpSpa, 'integracion.' )

PutHelp( "PGWJ_DSEPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécie de Previsão, usado na' )
aAdd( aHlpPor, 'integração.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de previsión, utilizado en la' )
aAdd( aHlpSpa, 'integracion.' )

PutHelp( "PGWJ_DSEPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Aprovação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of approval.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de Aprobacion.' )

PutHelp( "PGWJ_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRAPR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário Aprovador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Approving user.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario Aprobador.' )

PutHelp( "PGWJ_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Envio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sending date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Envio.' )

PutHelp( "PGWJ_DTENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTENV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que a pré-fatura foi enviada' )
aAdd( aHlpPor, 'para o transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when pre-invoice was sent to' )
aAdd( aHlpEng, 'carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que la factura previa se' )
aAdd( aHlpSpa, 'envio al transportador.' )

PutHelp( "PGWJ_HRENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRENV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que enviou a pré-fatura ao' )
aAdd( aHlpPor, 'transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'User who sent pre-invoice to carrier' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que envio la factura previa al' )
aAdd( aHlpSpa, 'transportador.' )

PutHelp( "PGWJ_USUENV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento da pré-fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Pre-invoice cancellation date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de anulacion de la factura previa.' )

PutHelp( "PGWJ_DTCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que a pré-fatura foi' )
aAdd( aHlpPor, 'cancelada' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when pre-invoice was cancelled.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que se anulo la factura' )
aAdd( aHlpSpa, 'previa.' )

PutHelp( "PGWJ_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRCAN " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que cancelou a pré-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User who cancelled pre-invoice in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que anulo la factura previa en' )
aAdd( aHlpSpa, 'el sistema.' )

PutHelp( "PGWJ_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo pelo qual a pre-fatura foi' )
aAdd( aHlpPor, 'cancelada.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason for canceling pre-invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo por el cual se anulo la factura' )
aAdd( aHlpSpa, 'previa.' )

PutHelp( "PGWJ_MOTCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor de la factura de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWJ_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Serie da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura de flete.' )

PutHelp( "PGWJ_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da fatura de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura de flete.' )

PutHelp( "PGWJ_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRFAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Emissao da Fatura de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of freight invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Emision de la Factura de Flete.' )

PutHelp( "PGWJ_DTEMFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTEMFA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da filial que emitiu a fatura.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of branch issuing invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la sucursal que emitio la' )
aAdd( aHlpSpa, 'factura.' )

PutHelp( "PGWJ_FILFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo rejeição ERP' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo de rechazo ERP' )

PutHelp( "PGWJ_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Data Envio Financeiro' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Integracion - Fecha de envio financiero' )

PutHelp( "PGWJ_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTFIN " + CRLF

//
// Helps Tabela GWK
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PGWK_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da pré-fatura.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura previa.' )

PutHelp( "PGWK_NRPF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_NRPF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequência' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia' )

PutHelp( "PGWK_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contábil' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable' )

PutHelp( "PGWK_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_CTACTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Movimento' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del movimiento' )

PutHelp( "PGWK_VLMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_VLMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do lançamento' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de asiento.' )

PutHelp( "PGWK_LANCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_LANCTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo da transação' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe el tipo de transaccion' )

PutHelp( "PGWK_TRANS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_TRANS " + CRLF

//
// Helps Tabela GWL
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica a ocorrência na' )
aAdd( aHlpPor, 'filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. identifying occurrence in branch.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica la ocurrencia en' )
aAdd( aHlpSpa, 'la sucursal.' )

PutHelp( "PGWL_NROCO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_NROCO " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga.' )

PutHelp( "PGWL_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del documento de carga.' )

PutHelp( "PGWL_FILDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_FILDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emitente do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor del documento de carga.' )

PutHelp( "PGWL_EMITDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_EMITDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga.' )

PutHelp( "PGWL_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de documento de carga.' )

PutHelp( "PGWL_TPDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWL_TPDC  " + CRLF

//
// Helps Tabela GWM
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWM_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de frete associado ao' )
aAdd( aHlpPor, 'rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of freight document associated with' )
aAdd( aHlpEng, 'apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de documento de flete vinculado al' )
aAdd( aHlpSpa, 'prorrateo.' )

PutHelp( "PGWM_TPDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_TPDOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da especie do documento de frete' )
aAdd( aHlpPor, 'relacionado ao movimento de rateio' )
aAdd( aHlpPor, 'contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of type of freight document' )
aAdd( aHlpEng, 'regarding transfer of accounting' )
aAdd( aHlpEng, 'apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento de flete' )
aAdd( aHlpSpa, 'vinculado al movimiento de prorrateo' )
aAdd( aHlpSpa, 'contable.' )

PutHelp( "PGWM_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do transportador emissor do' )
aAdd( aHlpPor, 'documento de frete associado ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of carrier issuing freight document' )
aAdd( aHlpEng, 'associated with apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del transportador emisor del' )
aAdd( aHlpSpa, 'documento de flete vinculado al' )
aAdd( aHlpSpa, 'prorrateo.' )

PutHelp( "PGWM_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador.' )
aHlpEng := {}
aAdd( aHlpEng, 'Carrier name.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador.' )

PutHelp( "PGWM_DSTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de frete ao qual está' )
aAdd( aHlpPor, 'associado o rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document with which' )
aAdd( aHlpEng, 'apportionment is associated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete al cual' )
aAdd( aHlpSpa, 'esta vinculado el prorrateo.' )

PutHelp( "PGWM_SERDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_SERDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de frete associado' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document associated' )
aAdd( aHlpEng, 'with apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete vinculado' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_NRDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NRDOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão do documento de frete' )
aAdd( aHlpPor, 'associado ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of issuance of freight document' )
aAdd( aHlpEng, 'associated with apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento de flete' )
aAdd( aHlpSpa, 'vinculado al prorrateo.' )

PutHelp( "PGWM_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de documento de carga.' )

PutHelp( "PGWM_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do tipo de documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del tipo de documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWM_DSTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emissor do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWM_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'name of issuer of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWM_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga ao qual está' )
aAdd( aHlpPor, 'associado o rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document with which' )
aAdd( aHlpEng, 'apportionment is associated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga al cual' )
aAdd( aHlpSpa, 'esta vinculado el prorrateo.' )

PutHelp( "PGWM_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga associado' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of load document associated with' )
aAdd( aHlpEng, 'apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga vinculado' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo com a concatenação dos campos' )
aAdd( aHlpPor, 'Grupo 1 a Grupo 7.' )
aHlpEng := {}
aAdd( aHlpEng, 'Field connecting fields Group 1 to Group' )
aAdd( aHlpEng, '7.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Campo con la concatenacion de los campos' )
aAdd( aHlpSpa, 'Grupo 1 a Grupo 7.' )

PutHelp( "PGWM_GRPCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRPCTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP1.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP1.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP1.' )

PutHelp( "PGWM_GRP1  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP1  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP2.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group is type entered in parameter' )
aAdd( aHlpEng, 'MV_TPGRP2.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP2.' )

PutHelp( "PGWM_GRP2  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP2  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP3.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group is type entered in parameter' )
aAdd( aHlpEng, 'MV_TPGRP3.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP3.' )

PutHelp( "PGWM_GRP3  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP3  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP4.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP4.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP4.' )

PutHelp( "PGWM_GRP4  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP4  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP5.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP5.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP5.' )

PutHelp( "PGWM_GRP5  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP5  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP6.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP6.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP6.' )

PutHelp( "PGWM_GRP6  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP6  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (código, chave,' )
aAdd( aHlpPor, 'número) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contábil. Este grupo é do tipo informado' )
aAdd( aHlpPor, 'no parâmetro MV_TPGRP7.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform an identifier (code, key, number)' )
aAdd( aHlpEng, 'that is related to the accounting group.' )
aAdd( aHlpEng, 'This group of type informed in parameter' )
aAdd( aHlpEng, 'MV_TPGRP7.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe un identificador (codigo, clave,' )
aAdd( aHlpSpa, 'numero) que este vinculado al grupo' )
aAdd( aHlpSpa, 'contable. Este grupo es del tipo' )
aAdd( aHlpSpa, 'informado en el parametro MV_TPGRP7.' )

PutHelp( "PGWM_GRP7  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP7  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de INSS Autônomo a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of INSS' )
aAdd( aHlpEng, 'Autonomous value payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de INSS Autonomo por pagar.' )

PutHelp( "PGWM_CTINAU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTINAU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de INSS empresa a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of INSS' )
aAdd( aHlpEng, 'Company value payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de INSS empresa por pagar.' )

PutHelp( "PGWM_CTINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de IRRF a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of IRRF value' )
aAdd( aHlpEng, 'payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de IRRF por pagar.' )

PutHelp( "PGWM_CTIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de SEST/SENAT a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of SEST/SENAT' )
aAdd( aHlpEng, 'value payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de SEST/SENAT por pagar.' )

PutHelp( "PGWM_CTSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTSE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTSE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de ISS a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of ISS value' )
aAdd( aHlpEng, 'payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de ISS por pagar.' )

PutHelp( "PGWM_CTISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de ICMS a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of ICMS value' )
aAdd( aHlpEng, 'payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de ICMS por pagar.' )

PutHelp( "PGWM_CTICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de PIS a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of PIS value' )
aAdd( aHlpEng, 'payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de PIS por pagar.' )

PutHelp( "PGWM_CTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTPI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTPI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de COFINS a recolher.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of COFINS' )
aAdd( aHlpEng, 'value payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de COFINS por pagar.' )

PutHelp( "PGWM_CTCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil para lançamento do valor' )
aAdd( aHlpPor, 'de frete a pagar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Checking account for entry of freight' )
aAdd( aHlpEng, 'value payable.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable para registro del valor' )
aAdd( aHlpSpa, 'de flete por pagar.' )

PutHelp( "PGWM_CTFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la cuenta contable.' )

PutHelp( "PGWM_DSCTFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de INSS Autônomo' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of INSS Autonomous value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de INSS Autonomo' )
aAdd( aHlpSpa, 'correspondiente al prorrateo.' )

PutHelp( "PGWM_VLINAU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLINAU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de INSS Empresa' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of INSS Company value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de INSS Empresa' )
aAdd( aHlpSpa, 'correspondiente al prorrateo.' )

PutHelp( "PGWM_VLINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de IRRF correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of IRRF  value corresponding' )
aAdd( aHlpEng, 'to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de IRRF correspondiente' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_VLIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de SEST/SENAT' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of SEST/SENAT  value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de SEST/SENAT' )
aAdd( aHlpSpa, 'correspondiente al prorrateo.' )

PutHelp( "PGWM_VLSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de ISS correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of ISS  value corresponding' )
aAdd( aHlpEng, 'to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de ISS correspondiente' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLISS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de ICMS correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of ICMS  value corresponding' )
aAdd( aHlpEng, 'to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de ICMS correspondiente' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de COFINS' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of COFINS  value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de COFINS' )
aAdd( aHlpSpa, 'correspondiente al prorrateo.' )

PutHelp( "PGWM_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLPIS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de COFINS' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of COFINS  value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de COFINS' )
aAdd( aHlpSpa, 'correspondiente al prorrateo.' )

PutHelp( "PGWM_VLCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de frete correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Installment of freight  value' )
aAdd( aHlpEng, 'corresponding to apportionment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuota del valor de flete correspondiente' )
aAdd( aHlpSpa, 'al prorrateo.' )

PutHelp( "PGWM_VLFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de rateio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Apportionment percentage.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de prorrateo.' )

PutHelp( "PGWM_PCRAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_PCRAT " + CRLF

//
// Helps Tabela GWN
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWN_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o identificador único do' )
aAdd( aHlpPor, 'romaneio de cargas no sistema em cada' )
aAdd( aHlpPor, 'filial' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter sole identifier of load manifest' )
aAdd( aHlpEng, 'in the system in each branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el identificador unico de lista' )
aAdd( aHlpSpa, 'de embarque de cargas en el sistema en' )
aAdd( aHlpSpa, 'cada sucursal.' )

PutHelp( "PGWN_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NRROM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de operaçao do romaneio' )
aAdd( aHlpPor, 'de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of operation of load manifest' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de operacion de lista' )
aAdd( aHlpSpa, 'de embarque de cargas.' )

PutHelp( "PGWN_CDTPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTPOP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da classificaçao de' )
aAdd( aHlpPor, 'frete, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of freight classification, if' )
aAdd( aHlpEng, 'any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la clasificacion' )
aAdd( aHlpSpa, 'de flete, si existiera.' )

PutHelp( "PGWN_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da classificação de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of freight classification' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la clasificacion de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWN_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a transportadora ou o' )
aAdd( aHlpPor, 'priprietário autônomo do romaneio de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter autonomous owner or carrier of' )
aAdd( aHlpEng, 'manifest load' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la transportadora o el' )
aAdd( aHlpSpa, 'propietario autonomo de la lista de' )
aAdd( aHlpSpa, 'embarque de cargas.' )

PutHelp( "PGWN_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da transportadora ou do' )
aAdd( aHlpPor, 'proprietário autônomo do romaneio de' )
aAdd( aHlpPor, 'cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of autonomous owner or carrier of' )
aAdd( aHlpEng, 'load manifest' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la transportadora o del' )
aAdd( aHlpSpa, 'propietario autonomo de la lista de' )
aAdd( aHlpSpa, 'embarque de cargas.' )

PutHelp( "PGWN_DSTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DSTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do motorista no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter driver code in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del conductor en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGWN_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Motorista' )
aHlpEng := {}
aAdd( aHlpEng, "Driver's name" )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Conductor.' )

PutHelp( "PGWN_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do segundo motorista,' )
aAdd( aHlpPor, 'se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of second driver, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del segundo' )
aAdd( aHlpSpa, 'conductor, si existiera.' )

PutHelp( "PGWN_CDMTR2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDMTR2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Segundo Motorista' )
aHlpEng := {}
aAdd( aHlpEng, "Second driver's name" )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Segundo Conductor.' )

PutHelp( "PGWN_NMMTR2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMMTR2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo de veículo' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform the code of vehicle type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de vehiculo.' )

PutHelp( "PGWN_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veículo dianteiro da' )
aAdd( aHlpPor, 'composiçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter license plate of front vehicle of' )
aAdd( aHlpEng, 'composition' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la matricula del vehiculo al' )
aAdd( aHlpSpa, 'frente de la composicion.' )

PutHelp( "PGWN_PLACAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veículo traseiro da' )
aAdd( aHlpPor, 'composição' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter license plate of back vehicle of' )
aAdd( aHlpEng, 'composition' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la matricula del vehiculo' )
aAdd( aHlpSpa, 'trasero de la composicion.' )

PutHelp( "PGWN_PLACAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a placa do veículo do meio' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter license plate of middle vehicle' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la matricula del vehiculo del' )
aAdd( aHlpSpa, 'medio.' )

PutHelp( "PGWN_PLACAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PLACAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao do romaneio de carga no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of load manifest in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la lista de embarque de' )
aAdd( aHlpSpa, 'carga en el sistema.' )

PutHelp( "PGWN_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o romaneio de carga foi' )
aAdd( aHlpPor, 'criado no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when load manifest was created in' )
aAdd( aHlpEng, 'the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que la lista de embarque de' )
aAdd( aHlpSpa, 'carga se creo en el sistema.' )

PutHelp( "PGWN_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Criação do Romaneio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Hour of creation of shipping list.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de Creacion de la Lista de' )
aAdd( aHlpSpa, 'Embarque.' )

PutHelp( "PGWN_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Romaneio de cargas foi calculado?' )
aHlpEng := {}
aAdd( aHlpEng, 'Was load manifest calculated?' )
aHlpSpa := {}
aAdd( aHlpSpa, '¿Se calculo la Lista de Embarque de' )
aAdd( aHlpSpa, 'cargas?' )

PutHelp( "PGWN_CALC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CALC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data mais recente em que o romaneio foi' )
aAdd( aHlpPor, 'calculado' )
aHlpEng := {}
aAdd( aHlpEng, 'Most recent date when manifest was' )
aAdd( aHlpEng, 'calculated' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha mas reciente en la que se calculo' )
aAdd( aHlpSpa, 'la lista de embarque.' )

PutHelp( "PGWN_DTCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que o cálculo mais recente do' )
aAdd( aHlpPor, 'romaneio de carga foi efetuado' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when most recent manifest' )
aAdd( aHlpEng, 'calculation was performed' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario en que se realizo el calculo mas' )
aAdd( aHlpSpa, 'reciente de la lista de embarque de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWN_HRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que criou o romaneio de cargas' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'User who created load manifest in the' )
aAdd( aHlpEng, 'system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que creo la lista de embarque de' )
aAdd( aHlpSpa, 'cargas en el sistema.' )

PutHelp( "PGWN_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Origem do romaneio de carga no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Origin of load manifest in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Origen de la lista de embarque de carga' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGWN_ORI   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_ORI   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a prioridade do romaneio de' )
aAdd( aHlpPor, 'cargas na expedição/recebimento' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter priority of load manifest in' )
aAdd( aHlpEng, 'issuance/receiving' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la prioridad de la lista de' )
aAdd( aHlpSpa, 'embarque de cargas en la' )
aAdd( aHlpSpa, 'expedicion/recepcion.' )

PutHelp( "PGWN_PRIOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_PRIOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de saida/entrada da carga do' )
aAdd( aHlpPor, 'estabelecimento embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of outflow/inflow of of load of' )
aAdd( aHlpEng, 'shipping establishment' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de salida/entrada de la carga del' )
aAdd( aHlpSpa, 'establecimiento embarcador.' )

PutHelp( "PGWN_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DTSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário da saida/entrada da carga no' )
aAdd( aHlpPor, 'estabelecimento embarcador' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of outflow/inflow of load in' )
aAdd( aHlpEng, 'shipping establishment' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la salida/entrada de la carga' )
aAdd( aHlpSpa, 'en el establecimiento embarcador.' )

PutHelp( "PGWN_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_HRSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a distância (em quilômetros) a' )
aAdd( aHlpPor, 'percorrer ou percorrida' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter distance (in kilometers) covered' )
aAdd( aHlpEng, 'or to be covered' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la distancia (en kilometros)' )
aAdd( aHlpSpa, 'por recorrer o recorrida.' )

PutHelp( "PGWN_DISTAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_DISTAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número da cidade de destino' )
aAdd( aHlpPor, 'quando o romaneio for realizado por' )
aAdd( aHlpPor, 'autônomo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of destination city when' )
aAdd( aHlpEng, 'manifest is performed by autonomous' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero de la ciudad de' )
aAdd( aHlpSpa, 'destino cuando sea un autonomo que' )
aAdd( aHlpSpa, 'realice la lista de embarque.' )

PutHelp( "PGWN_NRCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NRCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade Destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of destination city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad Destino.' )

PutHelp( "PGWN_NMCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_NMCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o CEP do destino quando o' )
aAdd( aHlpPor, 'romaneio for realizado por autônomo' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter destination Zip Code (CEP) when' )
aAdd( aHlpEng, 'manifest is performed by autonomous' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el CP del destino cuando sea un' )
aAdd( aHlpSpa, 'autonomo que realice la lista de' )
aAdd( aHlpSpa, 'embarque.' )

PutHelp( "PGWN_CEPD  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_CEPD  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica que se o romaneio de cargas está' )
aAdd( aHlpPor, 'bloqueado para fazer parte de' )
aAdd( aHlpPor, 'pré-faturas' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if load manifest is blocked' )
aAdd( aHlpEng, 'to be part of pre-invoices' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la lista de embarque de cargas' )
aAdd( aHlpSpa, 'esta bloqueada para formar parte de' )
aAdd( aHlpSpa, 'facturas previas.' )

PutHelp( "PGWN_BLOQPF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_BLOQPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Registrar quaisquer observaçoes' )
aAdd( aHlpPor, 'relevantes sobre o romaneio de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'To register any relevant notes on load' )
aAdd( aHlpEng, 'manifest' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Registrar cualquier observacion' )
aAdd( aHlpSpa, 'relevante sobre la lista de embarque de' )
aAdd( aHlpSpa, 'cargas.' )

PutHelp( "PGWN_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o romaneio teve seus cálculos' )
aAdd( aHlpPor, 'de frete agrupados em um único cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if shipping list had its' )
aAdd( aHlpEng, 'freight calculations grouped in a single' )
aAdd( aHlpEng, 'calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la lista de embarque tuvo sus' )
aAdd( aHlpSpa, 'calculos de flete agrupados en un unico' )
aAdd( aHlpSpa, 'calculo.' )

PutHelp( "PGWN_AGRUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWN_AGRUP " + CRLF

//
// Helps Tabela GWO
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWO_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do Romaneio do Ajuste de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of manifest of freight' )
aAdd( aHlpEng, 'adjustment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la lista de Embarque de Ajuste' )
aAdd( aHlpSpa, 'de Flete.' )

PutHelp( "PGWO_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_NRROM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da criação do Ajuste de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of freight adjustment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la creacion del Ajuste de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGWO_DTAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_DTAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora da criação do Ajuste de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of creation of freight adjustment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la creacion del Ajuste de Flete.' )

PutHelp( "PGWO_HRAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_HRAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário responsábel pela criação do' )
aAdd( aHlpPor, 'ajuste de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'User in charge for creation of freight' )
aAdd( aHlpEng, 'adjustment .' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario responsable por la creacion del' )
aAdd( aHlpSpa, 'ajuste de flete.' )

PutHelp( "PGWO_USRAJU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_USRAJU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight amount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Flete.' )

PutHelp( "PGWO_VLFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_VLFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Ajuste.' )
aHlpEng := {}
aAdd( aHlpEng, 'Adjustment Value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del Ajuste.' )

PutHelp( "PGWO_VLAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_VLAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo da criação do ajuste.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason of adjustment creation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo de la creacion del ajuste.' )

PutHelp( "PGWO_MOTAJU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_MOTAJU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo informado para reprovação do' )
aAdd( aHlpPor, 'Ajuste.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reason informed for Adjustment' )
aAdd( aHlpEng, 'disapproval.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Motivo informado para reprobacion del' )
aAdd( aHlpSpa, 'Ajuste.' )

PutHelp( "PGWO_MOTREP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_MOTREP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação do Ajuste.' )
aHlpEng := {}
aAdd( aHlpEng, 'Adjustment status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del Ajuste.' )

PutHelp( "PGWO_SITAJU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_SITAJU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Aprovação/Reprovação do Ajuste' )
aAdd( aHlpPor, 'de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of approval/disapproval of freight' )
aAdd( aHlpEng, 'adjustment' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Aprobacion/Reprobacion del' )
aAdd( aHlpSpa, 'Ajuste de Flete.' )

PutHelp( "PGWO_DTAPRP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_DTAPRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora da Aprovação/Reprovação do Ajuste' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of approval/disapproval of freight' )
aAdd( aHlpEng, 'adjustment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la Aprobacion/Reprobacion del' )
aAdd( aHlpSpa, 'Ajuste de Flete.' )

PutHelp( "PGWO_HRAPRP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_HRAPRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário Aprovação/Reprovação do Ajuste' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'User approval/disapproval of freight' )
aAdd( aHlpEng, 'adjustment' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario Aprobacion/Reprobacion del' )
aAdd( aHlpSpa, 'Ajuste de Flete.' )

PutHelp( "PGWO_USAPRP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_USAPRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do calculo vinculado ao Ajuste de' )
aAdd( aHlpPor, 'Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of calculation linked to Freight' )
aAdd( aHlpEng, 'Adjustment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del calculo vinculado al Ajuste' )
aAdd( aHlpSpa, 'de Flete.' )

PutHelp( "PGWO_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWO_NRCALC" + CRLF

//
// Helps Tabela GWU
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWU_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de documento de carga.' )

PutHelp( "PGWU_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emitente emissor do' )
aAdd( aHlpPor, 'documento de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor del' )
aAdd( aHlpSpa, 'documento de cargas.' )

PutHelp( "PGWU_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a sequência do trecho em' )
aAdd( aHlpPor, 'relaçao à origem' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter sequence of area regarding origin' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la secuencia del trecho con' )
aAdd( aHlpSpa, 'relacion al origen.' )

PutHelp( "PGWU_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'cargas.' )

PutHelp( "PGWU_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do Documento de Cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del Documento de' )
aAdd( aHlpSpa, 'Cargas.' )

PutHelp( "PGWU_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do transportador do' )
aAdd( aHlpPor, 'trecho (transportadora ou autônomo)' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of carrier or area (carrier' )
aAdd( aHlpEng, 'or autonomous)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del transportador del' )
aAdd( aHlpSpa, 'trecho (transportadora o autonomo).' )

PutHelp( "PGWU_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador do trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of carrier of area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador del trecho.' )

PutHelp( "PGWU_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NMTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of destination city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de destino.' )

PutHelp( "PGWU_NRCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NRCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of destination city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Destino.' )

PutHelp( "PGWU_NMCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NMCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sigla da UF de Destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Acronym of destination state.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sigla del Estado/Provincia/Region de' )
aAdd( aHlpSpa, 'Destino.' )

PutHelp( "PGWU_UFD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_UFD   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do veículo utilizado no' )
aAdd( aHlpPor, 'trecho, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of vehicle used in this area,' )
aAdd( aHlpEng, 'if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo del vehiculo utilizado' )
aAdd( aHlpSpa, 'en el trecho, si existiera.' )

PutHelp( "PGWU_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o trecho é pago pela empresa' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if this area is paid by the' )
aAdd( aHlpEng, 'company' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el trecho lo paga la' )
aAdd( aHlpSpa, 'empresa.' )

PutHelp( "PGWU_PAGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_PAGAR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista para entrega da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimate date for load delivery' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha prevista para entrega' )
aAdd( aHlpSpa, 'de la carga.' )

PutHelp( "PGWU_DTPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_DTPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horário previsto da entrega' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimated time of delivery' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el horario previsto de la' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGWU_HRPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_HRPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da realização da entrega no fim do' )
aAdd( aHlpPor, 'trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of delivery at the end of the area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la realizacion de la entrega al' )
aAdd( aHlpSpa, 'final del trecho.' )

PutHelp( "PGWU_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_DTENT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário da realização da entrega no fim' )
aAdd( aHlpPor, 'do trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of delivery at the end of the area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la realizacion de la entrega' )
aAdd( aHlpSpa, 'al final del trecho.' )

PutHelp( "PGWU_HRENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_HRENT " + CRLF

//
// Helps Tabela GWV
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da Filial do Sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'System Branch Code' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Sucursal del Sistema.' )

PutHelp( "PGWV_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nr do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying scheduling No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el nº de la programacion.' )

PutHelp( "PGWV_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da operação do' )
aAdd( aHlpPor, 'agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of scheduling operation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo de la operacion de la' )
aAdd( aHlpSpa, 'programacion.' )

PutHelp( "PGWV_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição da operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying operation description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion de la operacion.' )

PutHelp( "PGWV_DSOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_DSOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente, motorista/ajudante' )
aAdd( aHlpPor, 'ou visitante, do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, driver/helper or visitor' )
aAdd( aHlpEng, 'of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor, conductor/ayudante o' )
aAdd( aHlpSpa, 'visitante, de la programacion.' )

PutHelp( "PGWV_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente, motorista/ajudante ou' )
aAdd( aHlpPor, 'visitante, do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of issuer, driver/helper or' )
aAdd( aHlpEng, 'visitor, of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor, conductor/ayudante o' )
aAdd( aHlpSpa, 'visitante, de la programacion.' )

PutHelp( "PGWV_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo, emitente, motorista/ajudante ou' )
aAdd( aHlpPor, 'visitante, do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type, issuer, driver/helper or visitor,' )
aAdd( aHlpEng, 'of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo, emisor, conductor/ayudante o' )
aAdd( aHlpSpa, 'visitante, de la programacion.' )

PutHelp( "PGWV_TPEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_TPEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situação do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying scheduling status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la situacion de la programacion.' )

PutHelp( "PGWV_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o tipo do Agendamento,' )
aAdd( aHlpPor, 'Esporádico ou Recorrente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying type of Scheduling, Sporadic' )
aAdd( aHlpEng, 'or Recurrent.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el tipo do Programacion,' )
aAdd( aHlpSpa, 'Esporadico o Recurrente.' )

PutHelp( "PGWV_IDTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_IDTIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data prevista para execução do' )
aAdd( aHlpPor, 'agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date estimated to perform scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha prevista para la ejecucion de la' )
aAdd( aHlpSpa, 'programacion.' )

PutHelp( "PGWV_DTAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_DTAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora prevista para execução do' )
aAdd( aHlpPor, 'agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time estimated to perform scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora prevista para ejecucion de la' )
aAdd( aHlpSpa, 'programacion.' )

PutHelp( "PGWV_HRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_HRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se foi enviado e-mail para o' )
aAdd( aHlpPor, 'Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicating if e-mail was sent to Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si se envio e-mail al Emisor.' )

PutHelp( "PGWV_IDENVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_IDENVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do envio do e-mail para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when e-mail was sent to Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del envio del e-mail al Emisor.' )

PutHelp( "PGWV_DTENVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_DTENVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do envio do e-mail para o Emitente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when e-mail was sent to Issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de envio del e-mail al Emisor.' )

PutHelp( "PGWV_HRENVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_HRENVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Permite informar se o Agendamento foi' )
aAdd( aHlpPor, 'confirmado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It informs if Scheduling was confirmed.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Permite informar si se confirmo la' )
aAdd( aHlpSpa, 'Programacion.' )

PutHelp( "PGWV_IDCONF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_IDCONF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de confirmação do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of confirmation of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de confirmacion de la' )
aAdd( aHlpSpa, 'programacion.' )

PutHelp( "PGWV_DTCONF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_DTCONF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Confirmação do Agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Hour of confirmation of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de Confirmacion de la Programacion.' )

PutHelp( "PGWV_HRCONF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_HRCONF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o usuário de criação do' )
aAdd( aHlpPor, 'Agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays user who created scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el usuario de creacion de la' )
aAdd( aHlpSpa, 'Programacion.' )

PutHelp( "PGWV_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de criação do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de creacion de la programacion.' )

PutHelp( "PGWV_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de criação do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of creation of scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de creacion de la programacion.' )

PutHelp( "PGWV_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o usuário de cancelamento do' )
aAdd( aHlpPor, 'Agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays user who created scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el usuario de anulacion de la' )
aAdd( aHlpSpa, 'Programacion.' )

PutHelp( "PGWV_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o motivo do cancelamento do' )
aAdd( aHlpPor, 'Agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter reason to cancel scheduling.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el motivo de la anulacion de la' )
aAdd( aHlpSpa, 'Programacion.' )

PutHelp( "PGWV_MOTCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_MOTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nr da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Shows movement no.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el Nº del movimiento.' )

PutHelp( "PGWV_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWV_NRMOV " + CRLF

//
// Helps Tabela GWW
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWW_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o número do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying scheduling No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el numero de la programacion.' )

PutHelp( "PGWW_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o nr do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el Nº del documento de carga.' )

PutHelp( "PGWW_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do documento carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGWW_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emissor do' )
aAdd( aHlpPor, 'documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor del' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGWW_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de cargas,' )
aAdd( aHlpPor, 'se possuir.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document, if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'cargas, si la tiene.' )

PutHelp( "PGWW_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWW_SERDC " + CRLF

//
// Helps Tabela GWX
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies branch of company' )
aAdd( aHlpEng, 'that uses the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWX_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o numero do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays scheduling number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el numero de la programacion.' )

PutHelp( "PGWX_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do endereço no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays address code in the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo de la direccion en el' )
aAdd( aHlpSpa, 'sistema.' )

PutHelp( "PGWX_CDENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_CDENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do endereço da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of goods address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la direccion de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWX_DSENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_DSENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a situação do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates the address status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la situacion de la direccion.' )

PutHelp( "PGWX_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Endereço está ocupado.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if address is taken.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si la Direccion esta ocupada.' )

PutHelp( "PGWX_IDOCUP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_IDOCUP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a quantidade maxima de' )
aAdd( aHlpPor, 'posições em espera na fila do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays the maximum amount of positions' )
aAdd( aHlpEng, 'queued in the address line.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la cantidad maxima de posiciones' )
aAdd( aHlpSpa, 'en espera en la fila de direccion.' )

PutHelp( "PGWX_QTPOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWX_QTPOFI" + CRLF

//
// Helps Tabela GWY
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies branch of company' )
aAdd( aHlpEng, 'that uses the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWY_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWY_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nr do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays scheduling number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el Nº de la programacion.' )

PutHelp( "PGWY_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWY_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador único do tipo de vaículo' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Unique identifier of vehicle type in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificador unico del tipo de vehiculo' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGWY_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWY_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Tipo de Veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of Type of Vehicle' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del Tipo de Vehiculo.' )

PutHelp( "PGWY_DSTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWY_DSTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situação do veículo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays vehicle status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la situacion del vehiculo.' )

PutHelp( "PGWY_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWY_SIT   " + CRLF

//
// Helps Tabela GWZ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWZ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nr do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying scheduling No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el Nº de la programacion.' )

PutHelp( "PGWZ_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do visitante a ser cadastrado no' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of visitor to be registered in the' )
aAdd( aHlpEng, 'system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del visitante que se registrara' )
aAdd( aHlpSpa, 'en el sistema.' )

PutHelp( "PGWZ_CDVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_CDVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o Nome do Visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays Visitor Name.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el nombre del visitante.' )

PutHelp( "PGWZ_NMVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_NMVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a informação se o visitante é' )
aAdd( aHlpPor, 'funcionário.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays information if visitor is an' )
aAdd( aHlpEng, 'employee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la informacion sobre si el' )
aAdd( aHlpSpa, 'visitante es empleado.' )

PutHelp( "PGWZ_IDFUNC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_IDFUNC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o CPF do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays Visitor CPF.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el CPF del visitante.' )

PutHelp( "PGWZ_CPF   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWZ_CPF   " + CRLF

//
// Helps Tabela GX1
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies branch of company' )
aAdd( aHlpEng, 'that uses the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX1_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o número do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays scheduling number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el numero de la programacion.' )

PutHelp( "PGX1_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o identificador único do' )
aAdd( aHlpPor, 'sistema para o motorista ou ajudante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform system unique identifier for' )
aAdd( aHlpEng, 'driver or assistant.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el identificador unico del' )
aAdd( aHlpSpa, 'sistema para el conductor o ayudante.' )

PutHelp( "PGX1_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_CDMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome completo do Motorista/Ajudante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Full name of Driver/Assistant.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre completo del Conductor/Ayudante.' )

PutHelp( "PGX1_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_NMMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o tipo do motorista ou' )
aAdd( aHlpPor, 'ajudante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays the driver or assistant type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el tipo de conductor o ayudante.' )

PutHelp( "PGX1_TPMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_TPMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a situação do' )
aAdd( aHlpPor, 'motorista/ajudante.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays driver/assistant status.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la situacion del' )
aAdd( aHlpSpa, 'conductor/ayudante.' )

PutHelp( "PGX1_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX1_SIT   " + CRLF

//
// Helps Tabela GX2
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies branch of company' )
aAdd( aHlpEng, 'that uses the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX2_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX2_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o nr do agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays scheduling number.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el Nº de la programacion.' )

PutHelp( "PGX2_NRAGEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX2_NRAGEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a sequencia da restrição do' )
aAdd( aHlpPor, 'agendamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays sequence of scheduling' )
aAdd( aHlpEng, 'restriction.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la secuencia de la restriccion' )
aAdd( aHlpSpa, 'de la programacion.' )

PutHelp( "PGX2_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX2_SEQ   " + CRLF

//
// Helps Tabela GX3
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el movimiento.' )

PutHelp( "PGX3_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code identifying operation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la operacion.' )

PutHelp( "PGX3_CDOPER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_CDOPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial da configuração da' )
aAdd( aHlpPor, 'operação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential No. of configuration of' )
aAdd( aHlpEng, 'operation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de la configuracion de' )
aAdd( aHlpSpa, 'la operacion.' )

PutHelp( "PGX3_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente (transportador,' )
aAdd( aHlpPor, 'cliente ou fornecedor) relacionado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer (carrier, customer or' )
aAdd( aHlpEng, 'supplier) regarding transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor (transportador,' )
aAdd( aHlpSpa, 'cliente o proveedor) relacionado al' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX3_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emitente vinculado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer name bind to the movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del emisor vinculado al' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX3_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação (status) da movimentação' )
aAdd( aHlpPor, '(1-Aberto, 2-Movimentado, 3-Em Fila,' )
aAdd( aHlpPor, '4-Endereçado, 5-Cancelado, 6-Concluido)' )
aHlpEng := {}
aAdd( aHlpEng, 'Transfer status (1-Open, 2-Transfer,' )
aAdd( aHlpEng, '3-Queued, 4-Addressed, 5-Cancelled,' )
aAdd( aHlpEng, '6-Concluded)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion (estatus) del movimiento' )
aAdd( aHlpSpa, '(1-Abierto, 2-Movimiento, 3-En la Cola,' )
aAdd( aHlpSpa, '4-Dirigido, 5-Anulado, 6-Concluido).' )

PutHelp( "PGX3_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de criação da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of creation of transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de creacion del movimiento.' )

PutHelp( "PGX3_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de criação da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of creation of transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de creacion del movimiento.' )

PutHelp( "PGX3_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário de criação da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'User creating transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario de creacion del movimiento.' )

PutHelp( "PGX3_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX3_USUCRI" + CRLF

//
// Helps Tabela GX4
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el movimiento.' )

PutHelp( "PGX4_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica o ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGX4_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o ponto de controle ainda não' )
aAdd( aHlpPor, 'foi validado (1), foi validado e' )
aAdd( aHlpPor, 'aprovado (2) ou foi validado e reprovado' )
aAdd( aHlpPor, '(3).' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if point of control was not' )
aAdd( aHlpEng, 'validated yet (1), if it was validated' )
aAdd( aHlpEng, 'and approved (2) or if it was validated' )
aAdd( aHlpEng, 'and denied (3).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el punto de control aun no se' )
aAdd( aHlpSpa, 'valido (1), se valido y aprobo (2) o se' )
aAdd( aHlpSpa, 'valido y reprobo (3).' )

PutHelp( "PGX4_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do endereço da mercadoria' )
aAdd( aHlpPor, 'vinculado ao ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of address of good linked to point' )
aAdd( aHlpEng, 'of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la direccion de la mercaderia' )
aAdd( aHlpSpa, 'vinculada al punto de control.' )

PutHelp( "PGX4_CDENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_CDENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Address description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la direccion.' )

PutHelp( "PGX4_DSENDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DSENDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica prioridade para atendimento no' )
aAdd( aHlpPor, 'endereço informado (atendimento' )
aAdd( aHlpPor, 'imediato).' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates priority for service in' )
aAdd( aHlpEng, 'address entered (immediate service).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica prioridad para la atencion en la' )
aAdd( aHlpSpa, 'direccion  informada (atencion' )
aAdd( aHlpSpa, 'inmediata).' )

PutHelp( "PGX4_PRIORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_PRIORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de entrada no ponto de controle da' )
aAdd( aHlpPor, 'movimentação' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of entry in point of control of' )
aAdd( aHlpEng, 'transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de entrada en el punto de control' )
aAdd( aHlpSpa, 'del  movimiento.' )

PutHelp( "PGX4_DTENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de entrada no ponto de controle da' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of entry in point of control of' )
aAdd( aHlpEng, 'transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de entrada en el punto de control' )
aAdd( aHlpSpa, 'del movimiento.' )

PutHelp( "PGX4_HRENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que registrou a entrada no ponto' )
aAdd( aHlpPor, 'de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who registered entry in point of' )
aAdd( aHlpEng, 'control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que registro la entrada en el' )
aAdd( aHlpSpa, 'punto de control.' )

PutHelp( "PGX4_USUENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_USUENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de saida do ponto de controle da' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of exit from point of control of' )
aAdd( aHlpEng, 'transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de salida del punto de control del' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX4_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de saída do ponto de controle da' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of exit from point of control of' )
aAdd( aHlpEng, 'transfer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de salida del punto de control del' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX4_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que registrou a saída do ponto' )
aAdd( aHlpPor, 'de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who registered exit from point of' )
aAdd( aHlpEng, 'control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que registro la salida del punto' )
aAdd( aHlpSpa, 'de control.' )

PutHelp( "PGX4_USUSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_USUSAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso registrado no ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Weight registered in point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso registrado en el punto de control.' )

PutHelp( "PGX4_QTPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_QTPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que registrou o peso no ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'User who registered weight in point of' )
aAdd( aHlpEng, 'control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Usuario que registro el peso en el punto' )
aAdd( aHlpSpa, 'de control.' )

PutHelp( "PGX4_USUPES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_USUPES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica que o peso foi digitado, em vez' )
aAdd( aHlpPor, 'de obtido por balança.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates that weight was entered' )
aAdd( aHlpEng, 'instead of obtained by scale.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica que el peso se digito, en lugar' )
aAdd( aHlpSpa, 'de obtenerse por balanza.' )

PutHelp( "PGX4_IDPEDI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_IDPEDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do hodometro do veículo ao passar' )
aAdd( aHlpPor, 'pelo ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of odometer of vehicle passing by' )
aAdd( aHlpEng, 'point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del odometro del vehiculo al pasar' )
aAdd( aHlpSpa, 'por el punto de control.' )

PutHelp( "PGX4_VLHODO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_VLHODO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data Chegada no Endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Arrival Date at the Address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Llegada en la Direccion.' )

PutHelp( "PGX4_DTCHEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTCHEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Chegada no Endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Arrival Time at the Address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de Llegada en la Direccion.' )

PutHelp( "PGX4_HRCHEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRCHEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de inicio carga/descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Load/unload start date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha inicial carga/descarga.' )

PutHelp( "PGX4_DTINCA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTINCA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de inicio carga/descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Load/unload start time.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora inicial carga/descarga.' )

PutHelp( "PGX4_HRINCA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRINCA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de término carga/descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Load/unload end date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de termino carga/descarga.' )

PutHelp( "PGX4_DTFICA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTFICA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de término carga/descarga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Load/unload end time.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de finalizacion carga/descarga.' )

PutHelp( "PGX4_HRFICA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRFICA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de liberação do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Address clearance date.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de liberacion de la direccion.' )

PutHelp( "PGX4_DTLIEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTLIEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de liberação do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Address clearance time.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de liberacion de la direccion.' )

PutHelp( "PGX4_HRLIEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRLIEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de saída do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Leave Date at the Address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de salida de la direccion.' )

PutHelp( "PGX4_DTSAEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_DTSAEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de saída do endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Leave Time at the Address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de salida de la direccion.' )

PutHelp( "PGX4_HRSAEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_HRSAEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de documentos de carga' )
aAdd( aHlpPor, 'registrados no ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of load documents registered in' )
aAdd( aHlpEng, 'the control point.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de documentos de carga' )
aAdd( aHlpSpa, 'registrados en el punto de control.' )

PutHelp( "PGX4_QTDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_QTDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de pessoas no endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of people at the address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de personas en la direccion.' )

PutHelp( "PGX4_QTPEEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_QTPEEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de veículos no endereço.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of vehicles at the address.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de vehiculos en la direccion.' )

PutHelp( "PGX4_QTVEEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_QTVEEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequência do ponto de controle na' )
aAdd( aHlpPor, 'movimentação. Preenchimento automático' )
aAdd( aHlpPor, 'efetuado pelo sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of the point of control in the' )
aAdd( aHlpEng, 'transaction. It is filled out by the' )
aAdd( aHlpEng, 'system automatically.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del punto de control en el' )
aAdd( aHlpSpa, 'movimiento. Rellenado automatico' )
aAdd( aHlpSpa, 'efectuado por el sistema.' )

PutHelp( "PGX4_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX4_SEQ   " + CRLF

//
// Helps Tabela GX5
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX5_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Transfer No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del movimiento.' )

PutHelp( "PGX5_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a sequencia da pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates question sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica la secuencia de la pregunta.' )

PutHelp( "PGX5_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Point of control code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del punto de control.' )

PutHelp( "PGX5_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Pergunta vinculada ao ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of the question linked to the point' )
aAdd( aHlpEng, 'of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Pregunta vinculada al punto' )
aAdd( aHlpSpa, 'de control.' )

PutHelp( "PGX5_CDPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_CDPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição do ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying description of point of' )
aAdd( aHlpEng, 'control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion del punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGX5_DSPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_DSPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a descrição da pergunta.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying question description.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra la descripcion de la pregunta.' )

PutHelp( "PGX5_DSPERG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_DSPERG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o item de verificação foi' )
aAdd( aHlpPor, 'atendido ou não.' )
aHlpEng := {}
aAdd( aHlpEng, 'Shows whether the checking item is ok or' )
aAdd( aHlpEng, 'not.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el item de verificacion se' )
aAdd( aHlpSpa, 'atendio o no.' )

PutHelp( "PGX5_RESPOS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_RESPOS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Qualquer informação relacionada ao item,' )
aAdd( aHlpPor, 'como medições feitas, quantidades' )
aAdd( aHlpPor, 'contadas, etc.' )
aHlpEng := {}
aAdd( aHlpEng, 'Any information regarding the item, such' )
aAdd( aHlpEng, 'as measurements taken, accounted' )
aAdd( aHlpEng, 'quantities, etc.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cualquier informacion relacionada con el' )
aAdd( aHlpSpa, 'item, como mediciones realizadas,' )
aAdd( aHlpSpa, 'cantidades contadas, etc.' )

PutHelp( "PGX5_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX5_OBS   " + CRLF

//
// Helps Tabela GX6
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Transfer No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del movimiento.' )

PutHelp( "PGX6_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do veículo relacionado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of vehicle regarding transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cod. del vehiculo vinculado al' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX6_CDVEIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_CDVEIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Placa do veículo relacionado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'License plate of vehicle regarding' )
aAdd( aHlpEng, 'transfer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Matricula del vehiculo vinculada al' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX6_PLACA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_PLACA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de entrada do veículo no pátio (1o' )
aAdd( aHlpPor, 'ponto de controle).' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of delivery of vehicle in patio' )
aAdd( aHlpEng, '(1st point of control).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de entrada del vehiculo en el' )
aAdd( aHlpSpa, 'patio (1er. punto de control).' )

PutHelp( "PGX6_DTENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_DTENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de entrada do veículo no pátio (1o' )
aAdd( aHlpPor, 'ponto de controle).' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of delivery of vehicle in patio' )
aAdd( aHlpEng, '(1st point of control).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de entrada del vehiculo en el patio' )
aAdd( aHlpSpa, '(1er. punto de control).' )

PutHelp( "PGX6_HRENTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_HRENTR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de saída do veículo do pátio' )
aAdd( aHlpPor, '(último ponto de controle).' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of exit of vehicle from patio (last' )
aAdd( aHlpEng, 'point of control).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de salida del vehiculo del patio' )
aAdd( aHlpSpa, '(ultimo punto de control).' )

PutHelp( "PGX6_DTSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_DTSAI " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de saída do veículo do pátio' )
aAdd( aHlpPor, '(último ponto de controle).' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of exit of vehicle from patio (last' )
aAdd( aHlpEng, 'point of control).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de salida del vehiculo del patio' )
aAdd( aHlpSpa, '(ultimo punto de control).' )

PutHelp( "PGX6_HRSAI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX6_HRSAI " + CRLF

//
// Helps Tabela GX7
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGX7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX7_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o número da movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays transfer No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el numero del movimiento.' )

PutHelp( "PGX7_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX7_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do visitante.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays visitor code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo del visitante.' )

PutHelp( "PGX7_CDVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX7_CDVISI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do visitante relacionado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Visitor name bind to the movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del visitante relacionado con el' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX7_NMVISI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX7_NMVISI" + CRLF

//
// Helps Tabela GX8
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la empresa usuaria' )
aAdd( aHlpSpa, 'del sistema.' )

PutHelp( "PGX8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX8_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el movimiento.' )

PutHelp( "PGX8_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX8_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o código do' )
aAdd( aHlpPor, 'motorista/ajudante.' )
aHlpEng := {}
aAdd( aHlpEng, 'It displays code of driver/helper.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Muestra el codigo del' )
aAdd( aHlpSpa, 'conductor/ayudante.' )

PutHelp( "PGX8_CDMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX8_CDMTR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do motorista vinculado à' )
aAdd( aHlpPor, 'movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Driver name bind to the movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del conductor vinculado al' )
aAdd( aHlpSpa, 'movimiento.' )

PutHelp( "PGX8_NMMTR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GX8_NMMTR " + CRLF

//
// Helps Tabela GXA
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGXA_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número do documento de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGXA_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a Sequencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displays sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la Secuencia.' )

PutHelp( "PGXA_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del punto de control.' )

PutHelp( "PGXA_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el movimiento.' )

PutHelp( "PGXA_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do tipo do documento' )
aAdd( aHlpPor, 'de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del tipo de documento' )
aAdd( aHlpSpa, 'de carga.' )

PutHelp( "PGXA_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código do emissr do documento' )
aAdd( aHlpPor, 'de carga.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor del' )
aAdd( aHlpSpa, 'documento de carga.' )

PutHelp( "PGXA_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a série do documento de carga,' )
aAdd( aHlpPor, 'se possuir.' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document, if any.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'carga, si la tiene.' )

PutHelp( "PGXA_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXA_SERDC " + CRLF

//
// Helps Tabela GXB
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies a company branch' )
aAdd( aHlpEng, 'using the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGXB_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a movimentação.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code that identifies movement.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica el movimiento.' )

PutHelp( "PGXB_NRMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_NRMOV " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Incluir o código do Ponto de Controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Add code of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Incluir el codigo del Punto de Control.' )

PutHelp( "PGXB_CDPTCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_CDPTCT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta a sequencia do ponto de' )
aAdd( aHlpPor, 'controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Displaying sequence of point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Presenta la secuencia del punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGXB_PTSEQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_PTSEQ " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential No.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial.' )

PutHelp( "PGXB_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do chamdo para o ponto de controle.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of call for point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la llamada para el punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGXB_DTCHAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_DTCHAM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora do chamdo para o ponto de controle' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of call for point of control.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la llamada para el punto de' )
aAdd( aHlpSpa, 'control.' )

PutHelp( "PGXB_HRCHAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXB_HRCHAM" + CRLF

//
// Helps Tabela GXE
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGXE_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do Lote Contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Accounting Lot' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del Lote Contable.' )

PutHelp( "PGXE_CODLOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_CODLOT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Criação do Lote Contabil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of accounting lot creation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de Creacion del Lote Contable.' )

PutHelp( "PGXE_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Filial de Inicio.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Initial Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Sucursal de Inicio.' )

PutHelp( "PGXE_FILDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_FILDE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código final da filial.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Final Branch' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo final de la sucursal.' )

PutHelp( "PGXE_FILATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_FILATE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial do período.' )
aHlpEng := {}
aAdd( aHlpEng, 'Period Initial Date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha inicial del periodo.' )

PutHelp( "PGXE_DTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_DTDE  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data final do período.' )
aHlpEng := {}
aAdd( aHlpEng, 'Period Final Date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha final del periodo.' )

PutHelp( "PGXE_DTATE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_DTATE " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situação da Integração.' )
aHlpEng := {}
aAdd( aHlpEng, 'Situation of integration.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la Integracion.' )

PutHelp( "PGXE_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_SIT   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Resumo por conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Summary by ledger account' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Resumen por cuenta contable.' )

PutHelp( "PGXE_RESUM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_RESUM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de referencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Reference type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de referencia.' )

PutHelp( "PGXE_TPREF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_TPREF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Foram consideradas os movimentos de' )
aAdd( aHlpPor, 'provisões.' )
aHlpEng := {}
aAdd( aHlpEng, 'Tramfers of provisions were considered.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Se consideraron los movimientos de' )
aAdd( aHlpSpa, 'provisiones.' )

PutHelp( "PGXE_PROV  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXE_PROV  " + CRLF

//
// Helps Tabela GXF
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGXF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do lote contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Accounting Lot' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del lote contable.' )

PutHelp( "PGXF_CODLOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_CODLOT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia.' )

PutHelp( "PGXF_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do lançamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Entry date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del asiento.' )

PutHelp( "PGXF_DATA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_DATA  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Ledger account.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Cuenta contable.' )

PutHelp( "PGXF_CONTA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_CONTA " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value of accounting entry' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del asiento contable.' )

PutHelp( "PGXF_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_VALOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'Type of accounting entry' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de asiento contable.' )

PutHelp( "PGXF_TPLANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXF_TPLANC" + CRLF

//
// Helps Tabela GXG
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu o Documento de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch that receivedfreight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio el Documento de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGXG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial de importaçao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema' )

PutHelp( "PGXG_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_NRIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da espécie de documento' )
aAdd( aHlpPor, '(MV_ESPDF1 ou MV_ESPDF2)' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of document series (MV_ESPDF1 or' )
aAdd( aHlpEng, 'MV_ESPDF2).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento (MV_ESPDF1' )
aAdd( aHlpSpa, 'o MV_ESPDF2)' )

PutHelp( "PGXG_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente do' )
aAdd( aHlpPor, 'CNPJ da transportadora emissora do' )
aAdd( aHlpPor, 'documento do arquivo de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'carrier that issued document of import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente del' )
aAdd( aHlpSpa, 'RFC de la transportadora emisora del' )
aAdd( aHlpSpa, 'documento del archivo de importacion' )

PutHelp( "PGXG_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de frete no arquivo' )
aAdd( aHlpPor, 'de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document in import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_SERDF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de frete no arquivo' )
aAdd( aHlpPor, 'de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document in import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_NRDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão do documento de frete no' )
aAdd( aHlpPor, 'arquivo de entrada' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of freight document issue in inflow' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento de flete' )
aAdd( aHlpSpa, 'en el archivo de entrada' )

PutHelp( "PGXG_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do remetente da carga no arquivo de' )
aAdd( aHlpPor, 'importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'load sender in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al RFC' )
aAdd( aHlpSpa, 'del remitente de la carga en el archivo' )
aAdd( aHlpSpa, 'de importacion' )

PutHelp( "PGXG_CDREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDREM " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do destinatário da carga no arquivo' )
aAdd( aHlpPor, 'de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'load recipient in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al RFC' )
aAdd( aHlpSpa, 'del destinatario de la carga en el' )
aAdd( aHlpSpa, 'archivo de importacion' )

PutHelp( "PGXG_CDDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do frete do Documento de Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Freight type of Freight Document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo del flete del Documento de Flete' )

PutHelp( "PGXG_TPDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TPDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de entrada do documento de frete' )
aAdd( aHlpPor, 'via arquivo de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Entry date of freight document via' )
aAdd( aHlpEng, 'import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de entrada del documento de flete' )
aAdd( aHlpSpa, 'via archivo de importacion' )

PutHelp( "PGXG_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTENT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente ao' )
aAdd( aHlpPor, 'consignatário da carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to load' )
aAdd( aHlpEng, 'consignee.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'consignatario de la carga' )

PutHelp( "PGXG_CDCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CDCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Operaçao Fiscal da entrada do' )
aAdd( aHlpPor, 'documento' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of Fiscal Operation of document' )
aAdd( aHlpEng, 'entry.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la Operacion Fiscal de la' )
aAdd( aHlpSpa, 'entrada del documento' )

PutHelp( "PGXG_CFOP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CFOP  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Alíquota do imposto (ICMS ou ISS) do' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Tax rate (ICMS or ISS) of freight' )
aAdd( aHlpEng, 'document in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Alicuota del impuesto (ICMS o ISS) del' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importacion' )

PutHelp( "PGXG_PCIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PCIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de tributaçao do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Taxation type of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de tributacion del documento de' )
aAdd( aHlpSpa, 'flete' )

PutHelp( "PGXG_TRBIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TRBIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso cubado da carga em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Cubic load weight in kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso cubicado de la carga en kilogramos' )

PutHelp( "PGXG_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PESOC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso real da carga em kilogramas' )
aHlpEng := {}
aAdd( aHlpEng, 'Real load weight in kilograms.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Peso real de la carga en kilogramos' )

PutHelp( "PGXG_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PESOR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Frete peso do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Weight freight of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Flete peso del documento de flete' )

PutHelp( "PGXG_FRPESO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FRPESO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Frete valor do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Value freight of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Flete valor del documento de flete.' )

PutHelp( "PGXG_FRVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_FRVAL " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do imposto (ICMS ou ISS) do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Tax value (ICMS or ISS) of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del impuesto (ICMS o ISS) del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_VLIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_VLIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do pedágio do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Toll value of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del peaje del documento de flete.' )

PutHelp( "PGXG_PEDAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_PEDAG " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor das taxas do documento de frete' )
aAdd( aHlpPor, 'somadas' )
aHlpEng := {}
aAdd( aHlpEng, 'Total value of freight document rates.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de las tasas del documento de' )
aAdd( aHlpSpa, 'flete sumadas.' )

PutHelp( "PGXG_TAXAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_TAXAS " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Total value of freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor total del documento de flete.' )

PutHelp( "PGXG_VLDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_VLDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor usado como base de cálculo de' )
aAdd( aHlpPor, 'imposto do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used as tax calculation base of' )
aAdd( aHlpEng, 'freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado como base de calculo de' )
aAdd( aHlpSpa, 'impuesto del documento de flete.' )

PutHelp( "PGXG_BASIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_BASIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de origem do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of origin document of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de origen del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_ORISER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ORISER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de origem do' )
aAdd( aHlpPor, 'documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of origin document of freight' )
aAdd( aHlpEng, 'document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de origen del' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGXG_ORINR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ORINR " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a ação do programa de' )
aAdd( aHlpPor, 'processamento de documentos de frete via' )
aAdd( aHlpPor, 'EDI: incluir ou eliminar.' )
aHlpEng := {}
aAdd( aHlpEng, 'Indicates the action of the freight' )
aAdd( aHlpEng, 'documents processing program via EDI:' )
aAdd( aHlpEng, 'add or eliminate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica cual es la accion del programa de' )
aAdd( aHlpSpa, 'procesamiento de documentos de flete via' )
aAdd( aHlpSpa, 'EDI: incluir o eliminar.' )

PutHelp( "PGXG_ACAO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_ACAO  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao do documento de frete importado' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of freight document imported in' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion del documento de flete' )
aAdd( aHlpSpa, 'importado en el sistema.' )

PutHelp( "PGXG_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento do' )
aAdd( aHlpPor, 'documento de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in freight document' )
aAdd( aHlpEng, 'processing.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'del documento de flete.' )

PutHelp( "PGXG_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da linha correspondente ao' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to freight' )
aAdd( aHlpEng, 'document in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente al' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importación.' )

PutHelp( "PGXG_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conteúdo da linha do arquivo de' )
aAdd( aHlpPor, 'importaçao correspondente ao documento' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of import file row corresponding' )
aAdd( aHlpEng, 'to freight document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea del archivo de' )
aAdd( aHlpSpa, 'importacion correspondiente al documento' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGXG_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion.' )

PutHelp( "PGXG_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que foi importado o arquivo' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when file was imported.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en que se importo el archivo.' )

PutHelp( "PGXG_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_DTIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Chave de validaçao do CT-e na SEFAZ' )
aHlpEng := {}
aAdd( aHlpEng, 'Validation key of CT-e in SEFAZ' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Clave de validacion del e-CT en la' )
aAdd( aHlpSpa, 'SEFAZ.' )

PutHelp( "PGXG_CTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXG_CTE   " + CRLF

//
// Helps Tabela GXH
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu o Documento de Frete' )
aAdd( aHlpPor, '(ao qual o Documento de Carga está' )
aAdd( aHlpPor, 'associado).' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received the Freight' )
aAdd( aHlpEng, 'Document (whose Cargo Document is' )
aAdd( aHlpEng, 'associated to).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio el Documento de' )
aAdd( aHlpSpa, 'Flete (al cual el Documento de Carga' )
aAdd( aHlpSpa, 'esta asociado).' )

PutHelp( "PGXH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial de importaçao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXH_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_NRIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do documento de carga no' )
aAdd( aHlpPor, 'documento de frete no arquivo de' )
aAdd( aHlpPor, 'importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of load document in freight' )
aAdd( aHlpEng, 'document in import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del documento de carga en el' )
aAdd( aHlpSpa, 'documento de flete en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXH_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente do emissor do' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGXH_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga.' )

PutHelp( "PGXH_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga.' )

PutHelp( "PGXH_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do tipo do documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of load document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento de carga.' )

PutHelp( "PGXH_TPDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXH_TPDC  " + CRLF

//
// Helps Tabela GXI
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Fatura de Frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received Freight Invoice.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Factura de' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGXI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial de importaçao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequential import number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXI_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_NRIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente ao' )
aAdd( aHlpPor, 'CNPJ do emissor da fatura de frete do' )
aAdd( aHlpPor, 'arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to CNPJ of' )
aAdd( aHlpEng, 'issuer of freight invoice of the import' )
aAdd( aHlpEng, 'file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'CNPJ del emisor de la factura de flete' )
aAdd( aHlpSpa, 'del archivo de importacion.' )

PutHelp( "PGXI_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice series' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie de la factura.' )

PutHelp( "PGXI_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice number' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura.' )

PutHelp( "PGXI_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_NRFAT " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice issue date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision de la factura.' )

PutHelp( "PGXI_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice Value' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la factura.' )

PutHelp( "PGXI_VLFATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLFATU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do desconto a ser concedido à' )
aAdd( aHlpPor, 'fatura quando pago até a data máxima' )
aAdd( aHlpPor, 'para desconto' )
aHlpEng := {}
aAdd( aHlpEng, 'Discount value to be granted to invoice' )
aAdd( aHlpEng, 'when paid until maximum date for' )
aAdd( aHlpEng, 'discount.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del descuento que se concedera a' )
aAdd( aHlpSpa, 'la factura cuando se pague hasta la' )
aAdd( aHlpSpa, 'fecha maxima para descuento.' )

PutHelp( "PGXI_VLDESC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLDESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do ICMS dos documentos de frete da' )
aAdd( aHlpPor, 'fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value of freight documents of the' )
aAdd( aHlpEng, 'invoice' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor del ICMS de los documentos de' )
aAdd( aHlpSpa, 'flete da factura.' )

PutHelp( "PGXI_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor dos juros de mora quando a fatura' )
aAdd( aHlpPor, 'for paga com atraso' )
aHlpEng := {}
aAdd( aHlpEng, 'Interest on arrears when invoice is paid' )
aAdd( aHlpEng, 'late.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de los intereses de mora cuando la' )
aAdd( aHlpSpa, 'factura se paga atrasada.' )

PutHelp( "PGXI_VLJURO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_VLJURO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do vencimento da fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Invoice due date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha del vencimiento de la factura.' )

PutHelp( "PGXI_DTVENC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTVENC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao da fatura importada do arquivo' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of invoice imported in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la factura importada del' )
aAdd( aHlpSpa, 'archivo en el sistema.' )

PutHelp( "PGXI_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento da' )
aAdd( aHlpPor, 'fatura' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in invoice processing' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'de la factura.' )

PutHelp( "PGXI_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da linha correspondente à fatura' )
aAdd( aHlpPor, 'no arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to invoice' )
aAdd( aHlpEng, 'in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente a la' )
aAdd( aHlpSpa, 'factura en el archivo de importacion.' )

PutHelp( "PGXI_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conteúdo da linha correspondente à' )
aAdd( aHlpPor, 'fatura no arquivo de importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of row corresponding to invoice' )
aAdd( aHlpEng, 'in the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea correspondiente a' )
aAdd( aHlpSpa, 'la factura en el archivo de importacion.' )

PutHelp( "PGXI_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion.' )

PutHelp( "PGXI_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Import date' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la importacion.' )

PutHelp( "PGXI_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXI_DTIMP " + CRLF

//
// Helps Tabela GXJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Fatura de Frete (a' )
aAdd( aHlpPor, 'qual o Documento de Frete está' )
aAdd( aHlpPor, 'associado).' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch which received reight Invoice' )
aAdd( aHlpEng, '(whose Freight Document is linked to).' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Factura de Flete' )
aAdd( aHlpSpa, '(al cual el Documento de Flete esta' )
aAdd( aHlpSpa, 'asociado).' )

PutHelp( "PGXJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial de importaçao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXJ_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_NRIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do documento de frete na' )
aAdd( aHlpPor, 'fatura de frete do arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of freight document in freight' )
aAdd( aHlpEng, 'invoice of the import file.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del documento de flete en la' )
aAdd( aHlpSpa, 'factura de flete del archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXJ_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_SEQ   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de flete.' )

PutHelp( "PGXJ_SERDF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_SERDF " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de flete.' )

PutHelp( "PGXJ_NRDF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_NRDF  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da espécie do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of freight document type.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del tipo de documento de flete.' )

PutHelp( "PGXJ_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_CDESP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emissor do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuer of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Emisor del documento de flete.' )

PutHelp( "PGXJ_EMISDF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_EMISDF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão do documento de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Issue date of freight document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de emision del documento de flete.' )

PutHelp( "PGXJ_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXJ_DTEMIS" + CRLF

//
// Helps Tabela GXL
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial que recebeu a Importação de' )
aAdd( aHlpPor, 'Ocorrência.' )
aHlpEng := {}
aAdd( aHlpEng, 'Branch that received the Event Import.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal que recibio la Importacion de' )
aAdd( aHlpSpa, 'Ocurrencia.' )

PutHelp( "PGXL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial de importaçao gerado' )
aAdd( aHlpPor, 'pelo sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Import sequential number generated by' )
aAdd( aHlpEng, 'the system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero secuencial de importacion' )
aAdd( aHlpSpa, 'generado por el sistema.' )

PutHelp( "PGXL_NRIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_NRIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente correspondente ao' )
aAdd( aHlpPor, 'transportador da ocorrência' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer corresponding to' )
aAdd( aHlpEng, 'occurrence carrier.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor correspondiente al' )
aAdd( aHlpSpa, 'transportador de la ocurrencia.' )

PutHelp( "PGXL_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CDTRP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da ocorrência no arquivo de' )
aAdd( aHlpPor, 'importaçao' )
aHlpEng := {}
aAdd( aHlpEng, 'Occurrence date in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la ocurrencia en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXL_DTOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_DTOCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário da ocorrência no arquivo de' )
aAdd( aHlpPor, 'importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Occurrence time in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la ocurrencia en el archivo' )
aAdd( aHlpSpa, 'de importacion.' )

PutHelp( "PGXL_HROCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_HROCOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor do documento' )
aAdd( aHlpPor, 'de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor del documento de' )
aAdd( aHlpSpa, 'carga.' )

PutHelp( "PGXL_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Série do documento de carga da' )
aAdd( aHlpPor, 'ocorrência' )
aHlpEng := {}
aAdd( aHlpEng, 'Series of occurrence load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Serie del documento de carga de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGXL_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_SERDC " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do documento de carga da' )
aAdd( aHlpPor, 'ocorrência' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of occurrence load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento de carga de la' )
aAdd( aHlpSpa, 'ocurrencia.' )

PutHelp( "PGXL_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_NRDC  " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da ocorrência no arquivo de' )
aAdd( aHlpPor, 'importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of occurrence in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la ocurrencia en el archivo de' )
aAdd( aHlpSpa, 'importacion.' )

PutHelp( "PGXL_CODOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CODOCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observaçoes contantes no arquivo de' )
aAdd( aHlpPor, 'importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Observations in import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observaciones que constan en el archivo' )
aAdd( aHlpSpa, 'de importacion.' )

PutHelp( "PGXL_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_OBS   " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao da ocorrência importada pelo' )
aAdd( aHlpPor, 'arquivo no sistema' )
aHlpEng := {}
aAdd( aHlpEng, 'Status of occurrence imported by the' )
aAdd( aHlpEng, 'file in the system' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Situacion de la ocurrencia importada por' )
aAdd( aHlpSpa, 'el archivo en el sistema.' )

PutHelp( "PGXL_EDISIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDISIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mensagens ocorridas no processamento da' )
aAdd( aHlpPor, 'ocorrência' )
aHlpEng := {}
aAdd( aHlpEng, 'Messages generated in occurrence' )
aAdd( aHlpEng, 'processing' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Mensajes ocurridas en el procesamiento' )
aAdd( aHlpSpa, 'de la ocurrencia.' )

PutHelp( "PGXL_EDIMSG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDIMSG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da linha correspondente à' )
aAdd( aHlpPor, 'ocorrência no arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of row corresponding to' )
aAdd( aHlpEng, 'occurrence in the import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la linea correspondiente a la' )
aAdd( aHlpSpa, 'ocurrencia en el archivo de importacion.' )

PutHelp( "PGXL_EDINRL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDINRL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conteúdo da linha da ocorrência no' )
aAdd( aHlpPor, 'arquivo de importação' )
aHlpEng := {}
aAdd( aHlpEng, 'Content of occurrence row in the import' )
aAdd( aHlpEng, 'file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Contenido de la linea de la ocurrencia' )
aAdd( aHlpSpa, 'en el archivo de importacion.' )

PutHelp( "PGXL_EDILIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDILIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Arquivo de importaçao do EDI' )
aHlpEng := {}
aAdd( aHlpEng, 'EDI import file' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Archivo de importacion del EDI.' )

PutHelp( "PGXL_EDIARQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_EDIARQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da importaçao do arquivo' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of file import' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la importacion del archivo.' )

PutHelp( "PGXL_DTIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_DTIMP " + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da observação da ocorrência' )
aAdd( aHlpPor, 'segundo o layout OCOREN v 3.1 do padrão' )
aAdd( aHlpPor, 'Proceda.' )
aHlpEng := {}
aAdd( aHlpEng, 'Observation code of occurrence according' )
aAdd( aHlpEng, 'to layout  OCOREN v 3.1 from Proceda.' )
aAdd( aHlpEng, 'standard' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la observacion de la' )
aAdd( aHlpSpa, 'ocurrencia segun el layout OCOREN v 3.1' )
aAdd( aHlpSpa, 'del estandar Proceda.' )

PutHelp( "PGXL_CODOBS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GXL_CODOBS" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ESCEMPRESAºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Generica para escolha de Empresa, montado pelo SM0_ º±±
±±º          ³ Retorna vetor contendo as selecoes feitas.                 º±±
±±º          ³ Se nao For marcada nenhuma o vetor volta vazio.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EscEmpresa()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro  nTipo                           ³
//³ 1  - Monta com Todas Empresas/Filiais      ³
//³ 2  - Monta so com Empresas                 ³
//³ 3  - Monta so com Filiais de uma Empresa   ³
//³                                            ³
//³ Parametro  aMarcadas                       ³
//³ Vetor com Empresas/Filiais pre marcadas    ³
//³                                            ³
//³ Parametro  cEmpSel                         ³
//³ Empresa que sera usada para montar selecao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³MARCATODOSºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar para marcar/desmarcar todos os itens do    º±±
±±º          ³ ListBox ativo                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³INVSELECAOºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar para inverter selecao do ListBox Ativo     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³RETSELECAOºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar que monta o retorno com as selecoes        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ MARCAMAS ºAutor  ³ Ernani Forastieri  º Data ³  20/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para marcar/desmarcar usando mascaras               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ VERTODOS ºAutor  ³ Ernani Forastieri  º Data ³  20/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao auxiliar para verificar se estao todos marcardos    º±±
±±º          ³ ou nao                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ MyOpenSM0º Autor ³ TOTVS Protheus     º Data ³  27/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.9.4 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
