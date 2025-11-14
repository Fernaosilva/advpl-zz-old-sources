#include "Protheus.ch"       
#include "FIN.ch"   
#INCLUDE "SET.CH"

// Define tamanho de 8 posicoes para os campos de Lote Financeiro
#DEFINE N_TAM_LOTE		8
#define FIN_LAST_UPDATED 		 "14/06/2017"
#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ "   
#DEFINE X3_USADONAOOBRIG 		"‚À"   
#DEFINE X3_NAOOBRIGAT 			"Á€" 
#DEFINE X3_USADO_ALT_USO			"†A" 
#DEFINE X3_RESER 				    "þÀ"  
#DEFINE X3_RESEROBRIG 			"…€"  
#DEFINE X3_RESER_NUMERICO 		"øÇ" 
#DEFINE X3_RES					"€€"
#DEFINE X3_RES_NUM_TAMANHO		"š€"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDFIN2   º Autor ³ TOTVS Protheus     º Data ³ 10/07/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDFIN2     - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDFIN2()

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "Atualização de Dicionários de Dados"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários de Dados do Sistema     "
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros        "
Local   cDesc3    := "  usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
Local   cDesc4    := "  BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização.                   "
Local   cDesc5    := "** Atualização " + FIN_LAST_UPDATED
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.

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
aAdd( aSay, "     ")
aAdd( aSay, cDesc5 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lOk
				Final( "Atualização Concluída." )
			Else
				Final( "Atualização não Realizada." )
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "UPDFIN2" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDFIN2" )

	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSTProc  º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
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

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZACAO DOS DICIONÁRIOS" + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += " Dados Ambiente" + CRLF
			cAux += " --------------------"  + CRLF
			cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
			cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
			cAux += " Data / Hora Inicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += " Versao.............: " + GetVersao(.T.)  + CRLF
			cAux += " Usuario TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
			cAux += " Computer Name......: " + GetComputerName() + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += " Dados Thread" + CRLF
				cAux += " --------------------"  + CRLF
				cAux += " Usuario da Rede....: " + aInfo[nPos][1] + CRLF
				cAux += " Estacao............: " + aInfo[nPos][2] + CRLF
				cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
				cAux += " Conexao............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
			EndIf

			FinGrvTxt( cAux + CRLF + CRLF)
			FinGrvTxt( Replicate( "-", 128 ) + CRLF )
			FinGrvTxt( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF)
			
			oProcess:SetRegua1( 8 )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de arquivos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX3         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FinAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de índices - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSIX()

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
					FinGrvTxt( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de parâmetros - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de gatilhos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX7()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de pastas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSXA()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de consultas padrão - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX5         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de tabelas sistema - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX5()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de relacionamentos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX9()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de perguntas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Helps de Campo - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FinAtuHlp()
			FinAtuHlpX1()
			
			//Atualizar Indices existentes.
			FinAtuInd()

			RpcClearEnv()
		Next nI

		If MyOpenSm0(.T.)
		
			FinGrvTxt( Replicate( "-", 128 ) + CRLF )
			FinGrvTxt( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF)
			FinGrvTxt( Replicate( "-", 128 ) + CRLF)
			
			cTexto := "Ver log em: " + cLogFile
			
			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualizacao concluida." From 3, 0 to 340, 417 Pixel

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			//Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
			//MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

			Activate MsDialog oDlg Center

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FintuSX2 º Autor ³ Jose.Gavetti       º Data ³  10/07/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX2   -                                              ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cSA2Emp   := "E"
Local cSA2Uni   := "E"
Local cSA2Fil   := "C"

FinGrvTxt( "Inicio da Atualizacao" + " SX2" + CRLF + CRLF)

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
If SX2->(DBSeek("SA2"))
	cSA2Emp   := SX2->X2_MODOEMP
	cSA2Uni   := SX2->X2_MODOUN
	cSA2Fil   := SX2->X2_MODO
EndIf

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP
aadd(aSX2, {"FJU","","FJU990","Grava Titulos Excluidos","Escribe Título Excluidos","Writes Title Excluded",0,"E","N"," ","S","FJU_FILIAL+FJU_CART+STR(FJU_RECORI)+STR(FJU_RECPAI)","E","E"})
#ENDIF

//
// Tabela FR4
//
aAdd( aSX2, {'FR4',cPath,'FR4'+cEmpr,'Apuracao IRPJ/CSLL Lucro Real','Calculo IRPJ/CSLLGanancia Real','Calc IRPJ/CSLL Accompl Profit',0,'E','','','S','FR4_FILIAL+FR4_CODAPU','E','E',6} )
//
// Tabela FR5
//
aAdd( aSX2, {'FR5',cPath,'FR5'+cEmpr,'Componente Apuracao IRPJ/CSLL','Componente Calculo IRPJ/CSLL','Calc Component IRPJ/CSLL',0,'E','','','S','FR5_FILIAL+FR5_CODAPU+FR5_TIPO+FR5_ITEM+FR5_ENTID','E','E',6} )
//
// Tabela FR6
//
aAdd( aSX2, {'FR6',cPath,'FR6'+cEmpr,'Titulos da Apuração','Titulos de Calculo','Calculation Documents',0,'E','','','S','FR6_FILIAL+FR6_CODAPU+FR6_ITEM','E','E',6} )
//
// Tabela FR6
//
aAdd( aSX2, {'FR7',cPath,'FR7'+cEmpr,'Filiais da Apuração','Filiais da Apuração','Filiais da Apuração',0,'E','','','S','FR7_FILIAL+FR7_CODAPU+FR7_ITEM','E','E',6} )


If cPaisLoc == "BRA"
//Processamento Minha casa Minha Vida FINA915
	aAdd(aSX2,{"FJP","\DADOSADV\","FJP990","Processamento MCMV","Proceso MCMV","Process MCMV",0,"E","","","S","FJP_FILIAL+FJP_IDPROC","E","E"})	
//Cadastro CODIGO RET X VENCIMENTO	
	aadd( aSX2, {"FJQ",cPath,"FJQ"+cEmpr,"CADASTRO CODIGO RET X VENCIMENTO","","",0,"E","N","","S","FJQ_FILIAL+FJQ_CODRET+FJQ_PERIOD","E","E",6})

	aAdd( aSX2, { 'FJW',cPath, 'FJW'+cEmpr		, 'Cabeçalho de Previas de INSS' 	 , 'Encabezado de previas de INSS'  , 'INSS Previous Header' , 0,;
		 'E'	, ''	, ''	, 'S'	, 'FJW_FILIAL+FJW_FORNEC+FJW_LOJA'			, 'E'	, 'E'		} )

	aAdd( aSX2, { 'FLX', cPath, 'FLX'+cEmpr		, 'Itens de Previas de INSS' , 	'Items de previas de INSS', 'Items of INSS preview'	,0, ;
		'E'	, 	''	, ''	, 'S'	, 'FLX_FILIAL+FLX_FORNEC+FLX_LOJA+FLX_ITEM'	, 'E'	, 'E'		} ) 

	//tabela de dedução IR mensal por dependente
	aAdd(aSX2,{"FKI",cPath,'FKI'+cEmpr,"DEDUCAO IR MENSAL POR DEP.","","",0,"C","","","S","FKI_FILIAL+FKI_MES+FKI_ANO","C","C"})

	//tabela de rateio de CPF do IR Progressivo
	aAdd(aSX2,{"FKJ",cPath,'FKJ'+cEmpr,"CADASTRO DE CPF IR PROGRESSIVO","","",0,cSA2Fil,"","","S","FKJ_FILIAL+FKJ_COD+FKJ_LOJA+FKJ_CPF",cSA2Emp,cSA2Uni,6})

	//CADASTROS SOCIOS SCP          
	aAdd(aSX2,{"FOD",cPath,'FOD'+cEmpr,"CADASTROS SOCIOS SCP","","",0,"C","","","S","FOD_FILIAL+FOD_FILCEN+FOD_FILSCP+FOD_FILSOC","C","C",6})

	//LUCROS/DIVIDENDOS DO SOCIO SCP
	aAdd(aSX2,{"FOE",cPath,'FOE'+cEmpr,"LUCROS/DIVIDENDOS DO SOCIO SCP","","",0,"C","","","S","FOE_FILIAL+FOE_FILCEN+FOE_FILSCP+FOE_FILSOC+FOE_MES+FOE_ANO","C","C",6})
Endif

oProcess:SetRegua2( Len( aSX2 ) )

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP
FINUpdField("SX2", 1, "FJU", "X2_UNICO", "FJU_FILIAL+FJU_CART+STR(FJU_RECORI)+STR(FJU_RECPAI)")
#ENDIF

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			FinGrvTxt( "Foi incluída a tabela " + aSX2[nI][1] + CRLF )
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
				FinGrvTxt( "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF )
			Else
				FinGrvTxt( "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF )
			EndIf

			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			SX2->(MsUnLock())
			
		EndIf

	EndIf

Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF )

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FintuSX3 º Autor ³ Jose.Gavetti       º Data ³  10/07/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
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
Local nSeqAtu   := 0
Local aPHelpPor := {}
Local aPHelpEng := {}
Local aPHelpSpa := {} 
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local nTamFor 	:= FinTamSXG("001",TAMSX3("E2_FORNECE")[1])[1]
Local nTamLj  	:= FinTamSXG("002",TAMSX3("E2_LOJA")[1])[1]
Local nTamFil 	:= FinTamSXG("033",TAMSX3("E2_FILIAL")[1])[1]
Local nTamParc	:= FinTamSXG("011",TAMSX3("E2_PARCELA")[1])[1]
Local nTamTit 	:= FinTamSXG("018",TAMSX3("E2_NUM")[1])[1]
Local nTamPref 	:= TAMSX3("E2_PREFIXO")[1]
Local nTamEmis 	:= TAMSX3("E2_EMISSAO")[1]
Local nTamVal	   	:= TAMSX3("E2_VALOR")[1]
Local nTamTipo	:= TAMSX3("E2_TIPO")[1]
Local nTamVRea	:= TAMSX3("E2_VENCREA")[1]
Local nTamLA		:= TAMSX3("E2_LA")[1]
Local nTamMoed	:= TAMSX3("E2_MOEDA")[1]
Local nTamHist	:= TAMSX3("E2_HIST")[1]
Local nTamTitPai 	:= TAMSX3("E2_TITPAI")[1]
Local nTamConta 	:= CtbTamSXG("003",20)  //grupo ; tamanho padrao
Local nTamBco	:= FinTamSXG("007",TAMSX3("A6_COD")[1])[1]
Local nTamAge	:= FinTamSXG("008",TAMSX3("A6_AGENCIA")[1])[1]
Local nTamCont	:= FinTamSXG("009",TAMSX3("E1_CONTA")[1])[1]

FinGrvTxt( "Inicio da Atualizacao" + " SX3" + CRLF + CRLF )

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP
// Tabela FJU
Aadd(aSX3,{"FJU" ,"01" ,"FJU_FILIAL"	,"C" , nTamFil ,         0, "Filial"		    ,"Sucursal" 	    	, "branch"           , "Filial do sistema "  , "Sucursal de Sistema "        , "Branch of System      " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"033","","S"})
Aadd(aSX3,{"FJU" ,"02" ,"FJU_PREFIX"	,"C" , nTamPref ,        0, "Prefixo"		    ,"Prefijo" 	    	, "Prefix"           , "Prefixo do titulo "  , "Prefijo del Titulo "        , "Bill Prefix       " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"","","S"})
Aadd(aSX3,{"FJU" ,"03" ,"FJU_NUM"		,"C" , nTamTit ,         0, "Numero"		    ,"Num. Titulo" 	    , "Number"           , "Numero do titulo "  , "Numero del Titulo    "        , "Bill Number      " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"018","","S"})
Aadd(aSX3,{"FJU" ,"04" ,"FJU_PARCEL"	,"C" , nTamParc ,        0, "Parcela"		    ,"Cuota" 	    		, "Installment"           , "Parcela do titulo "  , "Cuota del Titulo "        , "Bill Installment        " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"011","","S"})
Aadd(aSX3,{"FJU" ,"05" ,"FJU_CLIFOR"	,"C" , nTamFor ,         0,"Cli/For"			,"Clien/Provee"		,"Cust./Sup."				,"Codigo Cliente/Fornecedor"	,"Codigo Cliente/Proveedor "	,"Cust./Supplier Code"		,"@!                  ","fA100CliFor()"			,X3_USADO_EMUSO,"","",1,X3_USADONAOOBRIG,"",""," ","N","A","R"," ","","","","","","","","001","","S"}) 
Aadd(aSX3,{"FJU" ,"06" ,"FJU_LOJA"	    ,"C" , nTamLj ,          0, "Loja"		       ,"Tienda" 	        	, "Unit"           		, "Loja do Cli/For "  , "Tienda del Proveedor/Clie"        		, "Supplier/Customer´s" , "@!"  				, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"002","","S"})
Aadd(aSX3,{"FJU" ,"07" ,"FJU_CART"	    ,"C" , 02 ,              0, "Carteira"		,"Titulo" 	    		, "Title"           		, "Carteira do titulo "  , "Titulo para reposicion"        	, "Bill for replacement" , "@!"  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"08" ,"FJU_EMIS"	    ,"D" , nTamEmis ,        0, "Emissão"		    ,"Fch Emision" 	    , "issue Date"           		, " Data de emissão do tit"  , "Fecha de Emision del Tit. "        	, "Bill Issue Date" , ""  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"09" ,"FJU_DTEXCL"	 ,"D" , nTamEmis ,       0, "Exclusão"		,"Exclusión" 	        , "Deleting"           		, " Data da exclusão do tit"  , "Fecha de borrar del tit. "        	, "Date of deleting the tit" , ""  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"10" ,"FJU_VALOR"	 	,"N" , nTamVal ,         2, "Valor"		    ,"Valor Titulo" 	    , "Bill Value"           		, " Valor do Titulo "  , "Valor del Titulo"        	, "Bill Value" , "@!"  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"11" ,"FJU_TIPO"		 ,"C" , nTamTipo ,       0,  "Tipo"		    ,"Tipo" 	    		, "Type"           				, "Tipo do Titulo "  , "Clase del Titulo "        , "Type of Bill" , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"12" ,"FJU_VENREA"	 ,"D" , nTamVRea ,       0, "Vencto.Real"	,"Vencto. Real" 	 	, "Real Matur. "           		, " Vencimento real do Tit."  , "Vencimiento Real del Tit. "        	, "Real Maturity of Bill" , ""  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"13" ,"FJU_LA"		 ,"C" , nTamLa  ,        0,  "Ident. Lanc."	,"Ident.Reg.  " 	    , "Entry Ident."           			, "Identificador de LA "  , "Identificador de Registro "        , "Identifier of Entries       " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"14" ,"FJU_VLCRUZ"	 ,"N" , nTamVal ,        2, "Vlr R$"		    ,"Val. R$" 	        , "Vl R$      "           		, "Valor na moeda nacional"  , "Valor en moneda nacional"        	, "Value in local currency  " , "@!"  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"15" ,"FJU_EMIS1"		 ,"D" , nTamEmis ,       0, "DT Contab."		 ,"Fch Contab." 	    , "Accoun. Date"           		, "Data de Contabilizacao"  , "Fecha de Contabilizacion"        	, "Accounting Date "         , ""  					, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"16" ,"FJU_MOEDA "	 ,"N",  2,				 0, "Moeda"		     ,"Moneda"		    ,"Currency"		              ,"Codigo da Moeda"			,"Codigo de la Moneda"		,"Currency Code"		,"                    ","                                            ","€€€€€€€€€€€€€€ ","","SM2",1,"‡À","",""," ","N","A","R"," ",""," "," "," ","","","","   ","","S"}) 
Aadd(aSX3,{"FJU" ,"17" ,"FJU_HIST"		 ,"C" , nTamHist ,       0, "Historico"		 ,"Historial" 	   , "History"                 , "Historico do Titulo"  , "Historial del Titulo "                    , "Bill History   " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"18" ,"FJU_TITPAI"	 ,"C" , nTamTitPai,      0, "Tit. Pai"		 ,"Tit. Padre" 	   	, "Tit. Father"                 , "Titulo Pai dos impostos"  , "Título impuestos Padre"    , "Title Father taxes" , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"19" ,"FJU_RECORI"	 ,"N" , 10 		,        0, "Rec.Orig    "		 ,"Rec.Orig    " 	   	, "Rec.Orig    "            , "Recno Origem  "  , "Recno Origem "    , "Recno Origem " , "9999999999"  										, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
//criação de campos para gravar o titulo original na geracao da fatura ou liquidacao
Aadd(aSX3,{"FJU" ,"20" ,"FJU_FILPAI"	,"C" , nTamFil ,         0, "Fil. Tit Pai"		    ,"Sucursal" 	    	, "branch"           , "Filial do título Pai "  , "Sucursal de Sistema "        , "Branch of System      " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"033","","S"})
Aadd(aSX3,{"FJU" ,"21" ,"FJU_PREPAI"	,"C" , nTamPref ,        0, "Pref. Tit Pai"		    ,"Prefijo" 	    	, "Prefix"           , "Prefixo do título Pai "  , "Prefijo del Titulo "        , "Bill Prefix       " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"","","S"})
Aadd(aSX3,{"FJU" ,"22" ,"FJU_NUMPAI"	,"C" , nTamTit ,         0, "Num.Tit Pai"		    ,"Num. Titulo" 	    , "Number"           , "Número do título Pai"  , "Numero del Titulo    "        , "Bill Number      " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"018","","S"})
Aadd(aSX3,{"FJU" ,"23" ,"FJU_PARPAI"	,"C" , nTamParc ,        0, "Par.Tit Pai"		    ,"Cuota" 	    		, "Installment"           , "Parcela do título Pai"  , "Cuota del Titulo "        , "Bill Installment        " , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"011","","S"})
Aadd(aSX3,{"FJU" ,"24" ,"FJU_TIPPAI"	,"C" , nTamTipo ,        0, "Tipo Tit Pai"		    ,"Tipo" 	    		, "Type"           				, "Tipo do título Pai"  , "Clase del Titulo "        , "Type of Bill" , "@!"  						, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
Aadd(aSX3,{"FJU" ,"25" ,"FJU_FORPAI"	,"C" , nTamFor ,         0, "Cli/For Pai"			,"Clien/Provee"		,"Cust./Sup."				,"Código Cli/For Tit. Pai"	,"Codigo Cliente/Proveedor "	,"Cust./Supplier Code"		,"@!                  ","fA100CliFor()"			,X3_USADO_EMUSO,"","",1,X3_USADONAOOBRIG,"",""," ","N","A","R"," ","","","","","","","","001","","S"}) 
Aadd(aSX3,{"FJU" ,"26" ,"FJU_LOJPAI"	,"C" , nTamLj ,          0, "Loja Tit Pai"		   ,"Tienda" 	        	, "Unit"           		, "Loja do Cli/For do Tit. Pai"  , "Tienda del Proveedor/Clie"        		, "Supplier/Customer´s" , "@!"  				, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,"002","","S"})
Aadd(aSX3,{"FJU" ,"27" ,"FJU_RECPAI"    ,"N" , 10 		,        0, "Rec.Tit Pai"		 ,"Rec.Orig    " 	   	, "Rec.Orig    "            , "Recno do título Pai  "  , "Recno Tit Pai"    , "Recno Tit Pai" , "9999999999"  										, ""  , X3_USADO_EMUSO      ,   "" ,    "", 1 , "š€","" ,"" ,"S" ,"N" ,""  ,""  ,"" ,"" ,"","","","","" ,"" ,""  ,"","S"})
#ENDIF

// Tabela FR4
aAdd( aSX3, {'FR4','01','FR4_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'FR4','02','FR4_CODAPU','C',6,0,'Codigo','Codigo','Code','Codigo da Apuração','Codigo de Calculo','Calculation Code','@!',"ExistChav('FR4')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),'','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','03','FR4_DESC','C',40,0,'Descricao','Descripcion','Description','Descricao da apuração','Descripcion de calculo','Calculation Description','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','04','FR4_TIPAPU','C',1,0,'Tipo','Tipo','Type','Tipo de apuração','Tipo de calculo','Calculation Type','@!',"Pertence('12')",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),"'1'",'',1,	Chr(133) + Chr(128),'','','','S','A','R','','','1=IRPJ;2=CSLL','1=IRPJ;2=CSLL','','','','','','1','S'} )
aAdd( aSX3, {'FR4','05','FR4_DTINI','D',8,0,'Data Inicial','Fch Inicial','Start Date','Data Inicial da apuração','Fecha Inicial de calculo','Calculation Start Date','','F960VlData()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','06','FR4_DTFIM','D',8,0,'Data Final','Fecha Final','End Date','Data Final','Fecha Final','End Date','','F960VlData()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','07','FR4_QTMES','N',3,0,'Meses Ap','Meses Cal','Months Ap','Quantidade de Meses','Cantidad de Meses','Number of Months','@E 999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','08','FR4_TPVAL','C',1,0,'Tipo Valor','Tipo Valor','Value Type','Tipo Valor','Tipo Valor','Type Value','','Pertence(" 12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'1'",'',1,	Chr(133) + Chr(128),'','','','N','A','R','','','1=Movimento do Período;2=Saldo Acumulado','1=Movimiento del Periodo;2=Saldo Acumulado','','','','','','1','S'} )
aAdd( aSX3, {'FR4','09','FR4_LIVRES','C',3,0,'L Res CTB','L Res CTB','Acct Res B','Livro Resultado Contábil','Libro Resultado Contable','Account Result Book','@!','F960ValLiv(.T.)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTN',1,	Chr(133) + Chr(128),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','10','FR4_LIVADI','C',3,0,'L Adição','L Inclusion',' Addition B','Livro Adição','Libro Inclusion','Add Book','@!','F960ValLiv()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTN',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','11','FR4_LIVEXC','C',3,0,'L Exclusão','L Borrado','Deletion B','Livro Exclusão','Libro Borrado','Deletion Book','@!','F960ValLiv()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTN',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','12','FR4_LIVCOM','C',3,0,'L Compensa','L Compensa','Compensat B','Livro Compensação','Libro Compensacion','Compensation Book','@!','F960ValLiv()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTN',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','13','FR4_LIVDED','C',3,0,'L Dedução','L Deduccion','Deduction B','Livro de Dedução','Libro de Deduccion','Deduction Book','@!','F960ValLiv()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','CTN',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','1','S'} )
aAdd( aSX3, {'FR4','14','FR4_RESCTB','N',16,2,'Res CTB','Res CTB','CTB Res','Resultado Contábil','Resultado Contable','Accounting Result','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','15','FR4_ADICAO','N',16,2,'Adição','Inclusion','Addition','Total da aba Adição','Total de solapa Inclusion','Add tab Total','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','16','FR4_EXCLUS','N',16,2,'Exclusao','Borrado','Deletion','Total de Exclusão','Total de Borrado','Total Deletion','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','17','FR4_BACOMP','N',16,2,'Base Ant Com','Base Ant Com','Base Bef Com','Base antes compensação','Base antes compensacion','Base before compensation','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','18','FR4_COMP','N',16,2,'Compensação','Compensacion','Compensation','Total das Compensações','Total de Compensaciones','Total Compensation','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','19','FR4_RECTRI','N',16,2,'Res Tribut','Res Tribut','Tax Res','Resultado Tributavel','Resultado Tributable','Taxable Result','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','20','FR4_DEDUC','N',16,2,'Deduções','Deducciones','Deductions','Total das deduções','Total de deducciones','Total Deductions','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','2','S'} )
aAdd( aSX3, {'FR4','21','FR4_IRNORM','N',16,2,'IRPJ Normal','IRPJ Normal','IRPJ Normal','IRPJ Normal','IRPJ Normal','Normal IRPJ','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','22','FR4_ALINOR','N',6,2,'Aliq IR Norm','Alic IR Norm','IR Norm Rate','Aliquota IRPJ Normal','Alicuota IRPJ Normal','IRPJ Nomal Rage','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','23','FR4_PISENT','N',16,2,'Parc Isenta','Cuot Exenta','Excempt Inst','Parcela Isenta','Cuota Exenta','','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','24','FR4_ALIADI','N',6,2,'Aliq Adic','Alic  Adic','Addit Rate','Aliquota IRPJ Adicional','Alicuota IRPJ Adicional','Excempt Installment','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','25','FR4_BASADI','N',16,2,'Base IR Adic','Base IR Adic','Add IR Base','Base IR Adicional','Base IR Adicional','Additional IR Base','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','26','FR4_IRADIC','N',16,2,'IR Adicional','IR Adicional','IR Additiona','IR Adicional','IR Adicional','Additional IR','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','27','FR4_IRTOT','N',16,2,'IRPJ Total','IRPJ Total','IRPJ Total','IRPJ Total','IRPJ Total','Total IRPJ','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','28','FR4_IRPAG','N',16,2,'IRPJ Pagar','IRPJ Pagar','IRPJ Payable','IRPJ a pagar','IRPJ por pagar','Payable IRPJ','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','3','S'} )
aAdd( aSX3, {'FR4','29','FR4_ALICSL','N',6,2,'Aliq CSLL','Alic CSLL','CSLL Rate','Aliquota CSLL','Alicuota CSLL','CSLL Rate','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'FR4','30','FR4_CSLL','N',16,2,'CSLL Total','CSLL Total','CSLL Total','CSLL Total','CSLL Total','CSLL Total','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'FR4','31','FR4_CSLP','N',16,2,'CSLL Pagar','CSLL Pagar','CSLL Pay','CSLL a pagar','CSLL por pagar','CSL Pay ','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','4','S'} )
aAdd( aSX3, {'FR4','32','FR4_PREFIX','C',3,0,'Prefixo','Prefijo','Prefix','Prefixo','Prefijo','Prefix','@!','F960ValTit()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','5','S'} )
aAdd( aSX3, {'FR4','33','FR4_NUM','C',9,0,'Numero','Numero','Number','Numero do Titulo','Numero del Titulo','Document Number','@!','F960ValTit()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','018','5','S'} )
aAdd( aSX3, {'FR4','34','FR4_COND','C',3,0,'Cond Pag','Cond Pag','Pay Cond.','Condição de Pagamento','Condicion de Pago','Payment Condition','@!','ExistCPO("SE4", M->FR4_COND)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SE4',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','5','S'} )
aAdd( aSX3, {'FR4','35','FR4_CODRET','C',4,0,'Cod Ret','Cod Ret','Withh Code','Codigo de Retenção','Codigo de Retencion','Withholding Code','@!','ExistCPO("SX5", "37" + M->FR4_CODRET)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','37',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','5','S'} )
aAdd( aSX3, {'FR4','36','FR4_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','1=Aberto;2=Apurado;3=Título Gerado;4=Contabilizado','1=Pendiente;2=Calculado;3=Titulo Generado;4=Contabilizado','','','','','','1','S'} )
aAdd( aSX3, {'FR4','37','FR4_EMISSA','D',8,0,'Dt Emissao','Fc Emision','Issue Date','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','5','S'} )
aAdd( aSX3, {'FR4','38','FR4_LA','C',1,0,'Ident. Lanc.','Ident.Reg.','Entry Ident.','Identificador de LA.','Identificador de Registro','Identifier of Entries','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(130) + Chr(65),'','','','N','V','R','','','','','','','','','','1','S'} )

// Tabela FR5
aAdd( aSX3, {'FR5','01','FR5_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'FR5','02','FR5_CODAPU','C',6,0,'Codigo','Codigo','Code','Codigo Apuracao','Codigo Calculo','Calculation Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','03','FR5_TIPO','C',1,0,'Tipo','Tipo','Type','Tipo de Componente','Tipo de Componente','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','1=Resultado CTB;2=Adição;3=Exclusao;4=Compensação;5=Dedução','1=Resultado CTB;2=Inclusion;3=Borrado;4=Compensacion;5=Deduccion','','','','','','','S'} )
aAdd( aSX3, {'FR5','04','FR5_ITEM','C',4,0,'Item','Item','Item','Item Componente','Item Componente','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','05','FR5_ENTID','C',20,0,'Entid Gerenc','Entid Gestio','Manag Entit ','Entidade Gerencial','Entidad de Gestion','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','003','','S'} )
aAdd( aSX3, {'FR5','06','FR5_DESC','C',40,0,'Descrição','Descripcion','Description ','Descrição da Entidade','Descripcion de Entidad','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','07','FR5_VALOR','N',16,2,'Valor','Valor','Value','Valor Entidade','Valor Ente','','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','08','FR5_DC','C',1,0,'Deb/Cred','Deb/Cred','Deb/Cred','Tipo do valor','Tipo de valor','','@!','Pertence(" 12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'1'",'',1,	Chr(132) + Chr(128),'','','','N','A','R','','','1=Devedor;2=Credor','1=Deudor;2=Acreedor','','','','','','','S'} )
aAdd( aSX3, {'FR5','09','FR5_TPREG','C',1,0,'Tipo Reg','Tipo Reg','Type Reg','Tipo do Registro','Tipo de Registro','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),"'2'",'',1,	Chr(132) + Chr(128),'','','','N','V','R','','','1=Sistema;2=Usuário','1=Sistema;2=Usuario','','','','','','','S'} )
aAdd( aSX3, {'FR5','10','FR5_TOTVIS','C',1,0,'Total Vis','Total Vis','Total View','Total da Visão','Total de Vision','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','1=Sim;2=Não','1=Si;2=No','','','','','','','S'} )
aAdd( aSX3, {'FR5','11','FR5_USER','C',6,0,'Cod Usuario','Cod Usuario','User Code','Codigo do Usuário','Codigo de Usuario','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','12','FR5_NOMEUS','C',40,0,'Nome Usuario','Nombre Usuar','User Name','Nome do Usuário','Nombre de Usuario','User Name','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','13','FR5_DTALT','D',8,0,'Data Alt','Fecha Mod','Change Date','Data alteração','Fecha modificacion','Change Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR5','14','FR5_LA','C',1,0,'Ident. Lanc.','Ident.Reg.','Entry Ident.','Identificador de LA.','Identificador de Registro','Identifier of Entries','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(130) + Chr(65),'','','','N','V','R','','','','','','','','','','1','S'} )

// Tabela FR6
aAdd( aSX3, {'FR6','01','FR6_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'FR6','02','FR6_CODAPU','C',6,0,'Codigo','Codigo','Code','Codigo da Apuração','Codigo de Calculo','Calculation Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','03','FR6_ITEM','C',4,0,'Item','Item','Item','Item','Item','Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','04','FR6_FILTIT','C',nTamFil,0,'Fil Titulo','Suc Titulo','Branch Doc','Filial do Título','Sucursal del Titulo','Branch Document','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'FR6','05','FR6_PREFIX','C',3,0,'Prefixo','Prefijo','Prefix','Prefixo','Prefijo','Prefix','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','06','FR6_NUM','C',9,0,'Num Titulo','Num Titulo','Doc Numb','Numero do Título','Numero del Titulo','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','018','','S'} )
aAdd( aSX3, {'FR6','07','FR6_PARC','C',1,0,'Parcela','Cuota','Installment','Parcela do Título','Cuota del Titulo','Document Installment','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','011','','S'} )
aAdd( aSX3, {'FR6','08','FR6_TIPO','C',3,0,'Tipo','Tipo','Type','Tipo do Título','Tipo del Titulo','Document Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','09','FR6_FORNEC','C',6,0,'Forncedor','Proveedor','Supplier','Codigo do Fornecedor','Codigo del Proveedor','Supplier Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','001','','S'} )
aAdd( aSX3, {'FR6','10','FR6_LOJA','C',2,0,'Loja','Tienda','Store','Loja do Fornecedor','Tienda del Proveedor','Supplier Store','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','002','','S'} )
aAdd( aSX3, {'FR6','11','FR6_EMISSA','D',8,0,'DT Emissao','FC Emision','Issue Date','Data de Emissao do Titulo','Fecha Emision de Titulo','Document Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','12','FR6_VENCTO','D',8,0,'Vencimento','Vencimiento','Due Date','Vencimento do Titulo','Vencimiento del Titulo','Document Due Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR6','13','FR6_VALOR','N',16,2,'Vlr.Titulo','Vlr.Titulo','Vl Doc','Valor do Titulo','Valor del Titulo','Document Value','@E 9,999,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )

// Tabela FR7
aAdd( aSX3, {'FR7','01','FR7_FILIAL','C',nTamFil,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'FR7','02','FR7_CODAPU','C',6,0,'Codigo','Codigo','Code','Codigo da Apuração','Codigo de Calculo','Calculation Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','03','FR7_ITEM','C',4,0,'Item','Item','Item','Item','Item','Item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','04','FR7_GRUEMP','C',2,0,'Grp/Empresa','Grp/Empresa','Grp/Empresa','Código do Grupo / Empresa','Código do Grupo / Empresa','Código do Grupo / Empresa','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','05','FR7_GRUDES','C',15,0,'Desc Emp','Desc Emp','Desc Emp','Descrição do Grupo / Emp ','Descrição do Grupo / Emp ','Descrição do Grupo / Emp ','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','06','FR7_FILTIT','C',nTamFil,0,'Cod Fil','Cod Fil','Cod Fil','Código da Entidade','Código da Entidade','Código da Entidade','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','07','FR7_FILDES','C',15,0,'Desc Filial','Desc Filial','Desc Filial','Descrição da Filial','Descrição da Filial','Descrição da Filial','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'FR7','08','FR7_CNPJ','C',14,0,'CNPJ','CNPJ','CNPJ','CNPJ da Filial','CNPJ da Filial','CNPJ da Filial','@R 99.999.999/9999-99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )

// Tabela SEU
Aadd( aSX3,{"SEU","72","EU_BANCO ","C",  nTamBco,0,"Banco"	,"Banco","Bank","Codigo do Banco","Codigo del Banco"	,"Bank Code","@!                  ","ExistChav('SA6')                            ",X3_USADO_NAOUSADO,"","SA6",1,X3_USADONAOOBRIG,"",""," ","N","A","R"," ","","                                                    ","                                                     ","                                      ","","","","007","","S"}) 
Aadd( aSX3,{"SEU","73","EU_AGENCI","C",  nTamAge,0,"Agencia","Agencia","Bank Branch","Cod. Agencia Bancaria","Cod. Agencia Bancaria","Bank Branch Code","@!                  ","                                            ",X3_USADO_NAOUSADO,"","   ",1,X3_USADONAOOBRIG,"",""," ","N","A","R"," ","","                                                    ","                                                     ","                                      ","","","","008","","S"}) 
Aadd( aSX3,{"SEU","74","EU_CONTARE ","C",nTamCont,0,"Conta"	,"Cuenta","Account","Nro. Conta Bancaria"	,"Nro. Cuenta Bancaria","Bank Account No.","@!                  ","                                            ",X3_USADO_NAOUSADO,"","   ",1,X3_USADONAOOBRIG,"",""," ","N","A","R"," ","","                                                    ","                                                     ","                                      ","","","","009","","S"}) 

	aPHelpPor :={}
	aAdd(aPHelpPor,"Banco utilizado na Reposição")
	PutHelp("PEU_BANCO",aPHelpPor,,,.T.) 
	FinGrvTxt("Atualizado o Help do campo " + "EU_BANCO" + CRLF) 
	
	aPHelpPor :={}
	aAdd(aPHelpPor,"Agencia utilizada na Reposição")
	PutHelp("PEU_AGENCI",aPHelpPor,,,.T.) 
	FinGrvTxt("Atualizado o Help do campo " + "EU_AGENCI" + CRLF)

	aPHelpPor :={}
	aAdd(aPHelpPor,"Conta utilizado na Reposição")
	PutHelp("PEU_CONTARE",aPHelpPor,,,.T.) 
	FinGrvTxt("Atualizado o Help do campo " + "EU_CONTARE" + CRLF)

If cPaisLoc == "BRA"
	// TABELA TESTE FJQ
	aAdd( aSX3, {'FJQ','01','FJQ_FILIAL','C',nTamFil,0,'Filial'		,'Sucursal'		,'Branch'		,'Filial do Sistema'	,'Sucursal del Sistema'	,'System Branch'	,'@!'		,''						,X3_USADO_NAOUSADO	,''		,''		,1,X3_RES			,'','',''	,'N','A','R','','',''													,'','','','','','033'	,'','S'} )
	aAdd( aSX3, {'FJQ','02','FJQ_CODRET','C',4		,0,'Cd.Retenção','Cd.Retencion'	,'WithholdCode'	,'Codigo de Retenção'	,'Codigo de retencion'	,'Withholding Code'	,'9999'	,'EXISTCPO("SX5","37")'	,X3_USADO_OBRIGATO	,''		,'37'	,1,X3_RESEROBRIG	,'','',''	,'S','A','R','','',''													,'','','','','',''		,'','S'} )
	aAdd( aSX3, {'FJQ','03','FJQ_PERIOD','C',1		,0,'Período'	,''				,''				,'Período'				,''						,''					,'@!'	,''						,X3_USADO_EMUSO		,'"2"'	,''		,1,X3_RESEROBRIG	,'','',''	,'S','A','R','','','1=Diário;2=Semanal;3=Decendial;4=Quinzenal;5=Mensal'	,'','','','','',''		,'','S'} )
	
	aPHelpPor :={}
	aAdd(aPHelpPor,"Filial do sistema")
	PutHelp("PFJQ_FILIAL",aPHelpPor,,,.T.) 
	FinGrvTxt("Atualizado o Help do campo " + "FJQ_FILIAL" + CRLF)
	
	aPHelpPor :={}
	aAdd(aPHelpPor,"Código de retenção")
	PutHelp("PFJQ_CODRET",aPHelpPor,,,.T.)
	FinGrvTxt("Atualizado o Help do campo " + "FJQ_CODRET" + CRLF)
	
	aPHelpPor :={}
	aAdd(aPHelpPor,"Perído de vencimento")
	PutHelp("PFJQ_PERIOD",aPHelpPor,,,.T.)
	FinGrvTxt("Atualizado o Help do campo " + "FJQ_PERIOD" + CRLF)
	
	
	
	Aadd(aSX3,{"SA2","ZZ","A2_MINPUB"		 ,"C",1			,		 0,"Vl Mín.Pub"			,"Vl Mín.Pub"			,"Vl Mín.Pub"			,"Valor Mín.PCC e IR EmpPub","Valor Mín.PCC e IR EmpPub","Valor Mín.PCC e IR EmpPub","@!"			,'Pertence("12")', X3_USADO_EMUSO,			'"2"',		"", 1 , "š€","" ,"" ,"S" ,"N" ,"A","R","" ,"" ,"1=Sim;2=Não","1=Sim;2=Não","","","" ,"" ,""  ,"3","S"})
	
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Considera ou não o parâmetro MV_VLMPUB ")
	aAdd(aPHelpPor,"que limita um valor mínimo de retenção ")
	aAdd(aPHelpPor,"de PCC e IRRF.  Se definido como 1 =Sim")
	aAdd(aPHelpPor,", o sistema não considera o parâmetro. ")
	aAdd(aPHelpPor,"Se definido como 2=Não, o sistema ")
	aAdd(aPHelpPor,"considera esse parâmetro, permanecendo ")
	aAdd(aPHelpPor,"o valor mínimo nele definido. ")
	PutHelp("PA2_MINPUB",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
			
	
	//Digitos verificadores
	Aadd(aSX3,{"SA2","ZZ","A2_DVAGE" ,"C",1, 0,"DV Ag Cnab","DV Ag Cnab"	,"DV Ag Cnab"	,"Digito Verific. Agencia","Digito verific. agencia","Branch Verifier Digit","@!" ,'', X3_USADO_EMUSO,'',	"", 1 , X3_USADONAOOBRIG,"" ,"" ,"S" ,"N" ,"A","R","" ,"" ,"","","","","" ,"" ,""  ,"2","N"})
	
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Informe o Digito Verificador da agência")
	aAdd(aPHelpPor,"Bancária do Fornecedor.")
	PutHelp("PA2_DVAGE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  

	Aadd(aSX3,{"SA2","ZZ","A2_DVCTA" ,"C",2, 0,"DV Cta Cnab","DV Cta Cnab"	,"DV Cta Cnab"	,"Digito Verific. Conta","Digito verificador Cuenta","Account Verifier Digit","@!" ,'', X3_USADO_EMUSO,'',	"", 1 , X3_USADONAOOBRIG,"" ,"" ,"S" ,"N" ,"A","R","" ,"" ,"","","","","" ,"" ,""  ,"2","N"})
	
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}

	aAdd(aPHelpPor,"Informe o Digito Verificador da Conta")
	aAdd(aPHelpPor,"Bancária do Fornecedor.")
	PutHelp("PA2_DVCTA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  


	Aadd(aSX3,{"SA3","93","A3_BASEIR","C", 1,0,"Base c/Irf","Base c/Irf","Base c/Irf","Base com Irrf","Base com Irrf","Base com Irrf","@!","Pertence('12')",X3_USADO_EMUSO,"'1'","",1,"‚A","",""," ","N","A","R"," "," ","1=Nao;2=Sim","1=Nao;2=Sim","1=Nao;2=Sim","","",""," ","1","S"}) 
	
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Para que os valores de Irrf não sejam")
	aAdd(aPHelpPor," considerados na base da comissão, ")
	aAdd(aPHelpPor,"estes parâmetros devem ser preenchidos")
	aAdd(aPHelpPor," com Não. ")
	aAdd(aPHelpPor,"Para que os valores de Irrf sejam ")
	aAdd(aPHelpPor,"considerados na base da comissão na")
	aAdd(aPHelpPor,"base da comissão, estes parâmetros devem")
	aAdd(aPHelpPor," ser preenchidos com Sim. ")
	PutHelp("PA3_BASEIR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
	FinGrvTxt("Atualizado o Help do campo " + "A3_BASEIR" + CRLF)
	
		
	aAdd( aSX3, { 'FJW', 	'01', 	'FJW_FILIAL'	, 	'C'	, 	8	, 	0	, 	'Filial'		, 	'Sucursal'		, 	'Branch'		, 	'Filial do sistema', 	'Sucursal del sistema'	, 	'System Branch'	, 	''	, 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, 	''	, 	''	, 	1	, 	Chr(128) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'V'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} ) 
	aAdd( aSX3, { 'FJW', 	'02', 	'FJW_FORNEC'	, 	'C'	, 	6	, 	0	, 	'Fornecedor'	, 	'Proveedor'		, 	'Supplier'		, 	'Codigo do Fornecedor'	, 	'Codigo del proveedor', 	'Supplier Code'	, 	'@!', 	'ExistCpo("SA2",M->FJW_FORNEC,,,,.F.)'			, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	'FOR', 	1	, 	Chr(133) + Chr(192), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'001', 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FJW', 	'03', 	'FJW_LOJA'		, 	'C'	, 	2	, 	0	, 	'Loja'			, 	'Tienda'		, 	'Store'			, 	'Loja do Fornecedor'	, 	'Tienda del proveedor', 	'Supplier Store', 	'@!', 	'ExistCpo("SA2",M->FJW_FORNEC+M->FJW_LOJA)'		, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(133) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'002', 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FJW', 	'04', 	'FJW_NOME'		, 	'C'	, 	40	, 	0	, 	'Nome'			, 	'Nombre'		, 	'Name'			, 	'Nome do Fornecedor'	, 	'Nombre del proveedor', 	'Supplier Name'	, 	''	, 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	"IIF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+FJW->(FJW_FORNEC+FJW_LOJA),'A2_NOME'),'')", 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'V'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} ) 
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Filial do sistema' )
	PutHelp( "PFJW_FILIAL", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FJW_FILIAL" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Codigo do Fornecedor' )
	PutHelp( "PFJW_FORNEC", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FJW_FORNEC" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Campo que identifica cada uma das lojas' )
	PutHelp( "PFJW_LOJA  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FJW_LOJA" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Nome do Fornecedor' )
	PutHelp( "PFJW_NOME  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FJW_NOME" + CRLF)
	
	
	aAdd( aSX3, { 'FLX', 	'01', 	'FLX_FILIAL'	, 	'C'	, 	8	, 	0	, 	'Filial'		, 	'Sucursal'		, 	'Branch'		, 	'Filial do Sistema'		, 	'Sucursal del sistema'	, 	'System Branch'		, 	''	, 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, 	''	, 	''	, 	1	, 	Chr(128) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'V'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'02', 	'FLX_FORNEC'	, 	'C'	, 	6	, 	0	, 	'Fornecedor'	, 	'Proveedor'		, 	'Supplier'		, 	'Codigo do Fornecedor'	, 	'Codigo del proveedor'	, 	'Supplier Code'		, 	'@!', 	'ExistCpo("SA2",M->FLX_FORNEC,,,,.F.)'	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'001', 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'03', 	'FLX_LOJA'		, 	'C'	, 	2	, 	0	, 	'Loja'			, 	'Tienda'		, 	'Store'			, 	'Loja do Fornecedor'	, 	'Tienda del proveedor'	, 	'Supplier Store'	, 	'@!', 	'ExistCpo("SA2",M->FLX_FORNEC+M->FLX_LOJA)', 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'002', 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'04', 	'FLX_NOME'		, 	'C'	, 	40	, 	0	, 	'Nome'			, 	'Nombre'		, 	'Name'			, 	'Nome Fornecedor'		, 	'Nombre proveedor'		, 	'Supplier Name'		, 	'@!', 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	'IF(!INCLUI,POSICIONE("SA2",1,XFILIAL("SA2") + FLX->FLX_FORNEC + FLX->FLX_LOJA,"A2_NOME")," ")', 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'05', 	'FLX_ITEM'		, 	'C'	, 	6	, 	0	, 	'Item'			, 	'Item'			, 	'Item'			, 	'Item'	, 	'Item'	, 	'Item', 	'@!', 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(133) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'06', 	'FLX_DTINI'		, 	'D'	, 	8	, 	0	, 	'Dt Inicial'	, 	'Fch.Inicial'	, 	'Start Dt'		, 	'Data Inicial'			, 	'Fecha inicial'			, 	'Start Date'		, 	''	, 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(133) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'07', 	'FLX_DTFIM'		, 	'D'	, 	8	, 	0	, 	'Dt Final'		, 	'Fch.Final'		, 	'End Dt'		, 	'Data Final'			, 	'Fecha final'			, 	'End Date'			, 	''	, 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(133) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'08', 	'FLX_ENTIDA'	, 	'C'	, 	20	, 	0	, 	'Entidade'		, 	'Entidad'		, 	'Entity'		, 	'Entidade Tomadora'		, 	'Entidad tomadora'		, 	'Contractor Entity'	, 	'@!', 	''	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'09', 	'FLX_TIPO'		, 	'C'	, 	1	, 	0	, 	'TP Pessoa'		, 	'TP Persona'	, 	'Entity Type'	, 	'Tipo de Pessoa'		, 	'Tipo de persona'		, 	'Entity Type'		, 	'@!', 	"Pertence('12')", 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	,'1=Fisica;2=Juridica',	'1=Fisica;2=Juridica','1=Individual;2=Legal', 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} )  
	aAdd( aSX3, { 'FLX', 	'10', 	'FLX_CNPJ'		, 	'C'	, 	14	, 	0	, 	'CNPJ/CPF'		, 	'CNPJ/CPF'		, 	'CNPJ/CPF'		, 	'CNPJ/CPF', 	'CNPJ/CPF', 	'CNPJ/CPF'			, 	'@!', 	'F027VldCgc()'	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} ) 
	aAdd( aSX3, { 'FLX', 	'11', 	'FLX_BASE'		, 	'N'	, 	16	, 	2	, 	'Valor Base'	, 	'Valor Base'	, 	'Base Value'	, 	'Base de Retençao'		, 	'Base de retencion'		, 	'Withholding Base'	, 	'@E 9,999,999,999,999.99'	, 	'positivo()'	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(132) + Chr(128), 	''	, 	''	, 	''	, 	'N'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} ) 
	aAdd( aSX3, { 'FLX', 	'12', 	'FLX_INSS'		, 	'N'	, 	16	, 	2	, 	'INSS'			, 	'INSS'			, 	'INSS'			, 	'Valor do INSS'			, 	'Valor del INSS'		, 	'INSS Value'		, 	'@E 9,999,999,999,999.99'	, 	'positivo()'	, 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, 	''	, 	''	, 	1	, 	Chr(133) + Chr(128), 	''	, 	''	, 	''	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'S'	} ) 
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Filial do sistema' )
	PutHelp( "PFLX_FILIAL", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_FILIAL" + CRLF)
		
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Codigo do Fornecedor' )
	PutHelp( "PFLX_FORNEC", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_FORNEC" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Campo que identifica cada uma das' )
	aAdd( aPHelpPor, 'lojas dos fornecedores.' )
	PutHelp( "PFLX_LOJA  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_LOJA" + CRLF)
		
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Item da Previa de retenção de INSS' )
	PutHelp( "PFLX_ITEM  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_ITEM" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Data inicial da vigencia para' )
	aAdd( aPHelpPor, 'Cumulatividade do INSS' )
	PutHelp( "PFLX_DTINI ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_DTINI" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Data final de vigencia para' )
	aAdd( aPHelpPor, 'cumulatividade do INSS' )
	PutHelp( "PFLX_DTFIM ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_DTFIM" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Entidade tomadora de serviço' )
	PutHelp( "PFLX_ENTIDA", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_ENTIDA" + CRLF)	

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Classificação da entidade tomadora de serviço' )
	PutHelp( "PFLX_TIPO  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_TIPO" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Empresa tomadora de serviço' )
	PutHelp( "PFLX_CNPJ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_CNPJ" + CRLF	)	
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Valor base da retencao do INSS' )
	PutHelp( "PFLX_BASE  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_BASE" + CRLF	)	
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Valor de retencao do INSS' )
	PutHelp( "PFLX_INSS  ", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FLX_INSS" + CRLF	)	
		
	
	//FKI-DEDUCAO IR MENSAL POR DEP.
	aAdd( aSX3, {'FKI','01','FKI_FILIAL','C',nTamFil , 0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )  
	aAdd( aSX3, {'FKI','02','FKI_MES'	 ,'C', 2	   	, 0,'Mes'	, 	''		, 	''		, 	'Mes de Referencia'	, 	''	, 	''		, 	'@! 99',	'PERTENCE("01,02,03,04,05,06,07,08,09,10,11,12") .and. ExistChav("FKI",M->FKI_MES+M->FKI_ANO,,"EXISTFKI")', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'INCLUI'	, 	''	, 	'', 	''	, 	'S'	} )  
	aAdd( aSX3, {'FKI','03','FKI_ANO'	 ,'C', 4	   	, 0,'Ano'	, 	''		, 	''		, 	'Ano de Referencia'	, 	''	, 	''		, 	'@! 9999','F992ValAno() .and. ExistChav("FKI",M->FKI_MES+M->FKI_ANO,,"EXISTFKI")', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'INCLUI'	, 	''	, 	'', 	''	, 	'S'	} )    		
	aAdd( aSX3, {'FKI','04','FKI_VALOR' ,'N', 8	   	, 2,'Valor Dep.'	, 	''		, 	''		, 	'Valor por Dependente'	, 	''	, 	''		, 	'@E 99,999.99','Vazio() .or. Positivo()', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o mes (formato MM) referente ao ')
	aAdd( aPHelpPor, 'valor da dedução de IR para dependentes.' )
	PutHelp( "PFKI_MES", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKI_MES" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o ano (formato AAAA) referente')
	aAdd( aPHelpPor, ' ao valor da dedução de IR para ' )
	aAdd( aPHelpPor, 'dependentes. ' )
	PutHelp( "PFKI_ANO", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKI_ANO" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o valor de dedução do imposto')
	aAdd( aPHelpPor, 'de renda por dependente vigente no' )
	aAdd( aPHelpPor, 'mês/ano de referência.' )
	PutHelp( "PFKI_VALOR", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKI_VALOR" + CRLF	)
	
	aPHelpPor := {}	
	aAdd( aPHelpPor, 'Já existe um registro com este ')
	aAdd( aPHelpPor, 'mês/ano. ')
	PutHelp( "PEXISTFKI", aPHelpPor, {}, {}, .T. )

	aPHelpPor := {}	
	aAdd( aPHelpPor, 'Informe um mês/ano que não ')
	aAdd( aPHelpPor, 'esteja ainda cadastrado. ')
	PutHelp( "SEXISTFKI", aPHelpPor, {}, {}, .T. )

	//FKJ-CADASTRO DE CPF IR PROGRESSIVO	
	aAdd( aSX3, {'FKJ','01','FKJ_FILIAL','C',nTamFil , 0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
	aAdd( aSX3, {'FKJ','02','FKJ_COD'	 ,'C',nTamFor	, 0,'Codigo', 'Codigo' ,'Supplier','Codigo do Fornecedor','Codigo del Proveedor'	,'Supplier´s Code', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	'SA2'	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'001', 	''	, 	'S'	} )	  
	aAdd( aSX3, {'FKJ','03','FKJ_LOJA'	 ,'C',nTamLj	, 0,'Loja', 'Tienda' ,'Unit	','Loja do Fornecedor','Tienda del Proveedor'	,'Supplier Unit', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'002', 	''	, 	'S'	} )
	aAdd( aSX3, {'FKJ','04','FKJ_CPF'	 ,'C',11	, 0,'CPF', 'CPF' ,'CPF Nr.','Numero CPF','Numero CPF'	,'CPF Number', '@R 999.999.999-99','Cgc(M->FKJ_CPF)', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )	
	aAdd( aSX3, {'FKJ','05','FKJ_PERCEN','N',6	, 2,'Percentual', 'Percentual' ,'Percentual','Percentual  de rateio IR','Percentual  de rateio IR'	,'Percentual  de rateio IR', '@E 999.99','', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	aAdd( aSX3, {'FKJ','06','FKJ_NOME'	 ,'C',30	, 0,'Nome', 'Nombre' ,'Name','Nome do portador do CPF', 'Nome do portador do CPF' ,'Nome do portador do CPF', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Filial do sistema' )
	PutHelp( "PFKJ_FILIAL", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_FILIAL" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o codigo do fornecedor.')
	PutHelp( "PFKJ_COD", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_COD" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a loja do fornecedor.')
	PutHelp( "PFKJ_LOJA", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_LOJA" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o numero de CPF para ')
	aAdd( aPHelpPor, 'rateio do IR Progressivo a ser ')
	aAdd( aPHelpPor, ' enviado para a DIRF.')
	PutHelp( "PFKJ_CPF", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_CPF" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o percentual de rateio do IR')
	aAdd( aPHelpPor, ' Progressivo para este CPF a ser ')
	aAdd( aPHelpPor, ' enviado para a DIRF.')
	PutHelp( "PFKJ_PERCEN", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_PERCEN" + CRLF	)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o nome do portador deste ')
	aAdd( aPHelpPor, 'CPF para ser enviado para a DIRF.')
	PutHelp( "PFKJ_NOME", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FKJ_NOME" + CRLF	)


	//FOD-CADASTRO DE SOCIO SCP PARA DIRF	
	aAdd( aSX3, {'FOD','01','FOD_FILIAL','C',nTamFil , 0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
	aAdd( aSX3, {'FOD','02','FOD_FILCEN','C',nTamFil	, 0,'FIL CENTR.', 'FIL CENTR.' ,'FIL CENTR.','FILIAL CENTRALIZADORA SCP','FILIAL CENTRALIZADORA SCP'	,'FILIAL CENTRALIZADORA SCP', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	'SM0'	, 	1	, 	X3_RESEROBRIG , 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOD','03','FOD_FILSCP','C',nTamFil	, 0,'FILIAL SCP', 'FILIAL SCP' ,'FILIAL SCP','FILIAL PRINCIPAL SCP','FILIAL PRINCIPAL SCP'	,'FILIAL PRINCIPAL SCP', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	'SM0'	, 	1	, 	X3_RESEROBRIG , 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'INCLUI'	, 	''	, 	'033', 	''	, 	'S'	} )	  
	aAdd( aSX3, {'FOD','04','FOD_FILSOC','C',nTamFil	, 0,'FILIAL SOCIO', 'FILIAL SOCIO' ,'FILIAL SOCIO	','FILIAL SOCIO DA SCP','FILIAL SOCIO DA SCP'	,'FILIAL SOCIO DA SCP', '@!','', 	X3_USADO_OBRIGATO, 	''	, 	'SM0'	, 	1	, 	X3_RESEROBRIG , 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'INCLUI'	, 	''	, 	'033', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOD','05','FOD_NOME'  ,'C',60		, 0,'Nome', 'Nombre' ,'Name','Nome do socio(a)','Nome do socio(a)'	,'Nome do socio(a)', '@!','', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'N'	} )	
	aAdd( aSX3, {'FOD','06','FOD_CGCCPF','C',14		, 0,'CPF ou CNPJ', 'CPF ou CNPJ' ,'CPF ou CNPJ','Numero do CPF ou CNPJ','Numero do CPF ou CNPJ'	,'Numero do CPF ou CNPJ', '@!','Cgc(M->FOD_CGCCPF)', 	X3_USADO_OBRIGATO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG , 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOD','07','FOD_PERCEN','N',5		, 2,'% Particip. ', '% Particip.' ,'% Particip.','Percentual participacao', 'Percentual participacao' ,'Percentual participacao', '@E 999.99','Vazio() .or. Positivo()', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'N'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOD','08','FOD_TIPOPE','C',1		, 0,'Tipo Pessoa', 'Tipo Pessoa' ,'Tipo Pessoa','Tipo Pessoa física ou jur.', 'Tipo Pessoa física ou jur.' ,'Tipo Pessoa física ou jur.', '@!','PERTENCE("F|J")', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RES, 	''	, 	''	, 	'S'	, 	'N'	, 	'V'	, 	'R'	, 	'N'	, 	''	, 	'F=Pessoa Fisica;J=Pessoa Juridica'	, 	'F=Pessoa Fisica;J=Pessoa Juridica'	, 	'F=Pessoa Fisica;J=Pessoa Juridica'	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Filial do sistema' )
	PutHelp( "PFOD_FILIAL", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_FILIAL" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial centralizadora da ' )
	aAdd( aPHelpPor, 'Sociedade em conta de Participação - ' )
	aAdd( aPHelpPor, 'Filial do(a) socio(a) ostensivo(a). Deve ' )
	aAdd( aPHelpPor, ' estar cadastrado no sigamat como sendo ' )
	aAdd( aPHelpPor, 'filial. ' )              
	PutHelp( "PFOD_FILCEN", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_FILCEN" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial principal da Sociedade ' )
	aAdd( aPHelpPor, 'em conta de Participação - SCP. A filial' )
	aAdd( aPHelpPor, ' deve estar cadastrado no sigamat como ' )
	aAdd( aPHelpPor, 'sendo filial. ' )              
	PutHelp( "PFOD_FILSCP", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_FILSCP" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial sócia (beneficiária) da ')
	aAdd( aPHelpPor, ' Sociedade em conta de Participação - SCP. ')
	aAdd( aPHelpPor, 'O sócio(a) deve estar cadastrado no sigamat ')
	aAdd( aPHelpPor, ' como sendo uma filial. ')                           
	PutHelp( "PFOD_FILSOC", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_FILSOC" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Nome do socio(a) da Sociedade em Conta ')
	aAdd( aPHelpPor, 'de Participação - SCP, podendo ser uma ')
	aAdd( aPHelpPor, 'pessoa física ou jurídica.')                  
	PutHelp( "PFOD_NOME", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_NOME" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Numero do CPF para sócio pessoa física ')
	aAdd( aPHelpPor, 'ou CNPJ para sócio pessoa jurídica. ')
	PutHelp( "PFOD_CGCCPF", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_CGCCPF" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Percentual de participação na SCP.')
	PutHelp( "PFOD_PERCEN", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_PERCEN" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'F-Para pessoa fisica ou ')
	aAdd( aPHelpPor, 'J-Para pessoa juridica.')
	PutHelp( "PFOD_TIPOPE", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOD_TIPOPE" + CRLF)

	//FOE-LUCROS/DIVIDENDOS DO SOCIO SCP	
	aAdd( aSX3, {'FOE','01','FOE_FILIAL','C',nTamFil , 0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
	aAdd( aSX3, {'FOE','02','FOE_FILCEN','C',nTamFil	, 0,'FIL CENTR.', 'FIL CENTR.' ,'FIL CENTR.','FILIAL CENTRALIZADORA SCP','FILIAL CENTRALIZADORA SCP'	,'FILIAL CENTRALIZADORA SCP', '@!','', 	X3_USADO_NAOUSADO, 	''	, 	''	, 	1	, 	"„€", 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOE','03','FOE_FILSCP','C',nTamFil	, 0,'FILIAL SCP', 'FILIAL SCP' ,'FILIAL SCP','FILIAL PRINCIPAL SCP','FILIAL PRINCIPAL SCP'	,'FILIAL PRINCIPAL SCP', '@!','', 	X3_USADO_NAOUSADO, 	''	, 	''	, 	1	, 	"„€", 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} )	  
	aAdd( aSX3, {'FOE','04','FOE_FILSOC','C',nTamFil	, 0,'FILIAL SOCIO', 'FILIAL SOCIO' ,'FILIAL SOCIO	','FILIAL SOCIO DA SCP','FILIAL SOCIO DA SCP'	,'FILIAL SOCIO DA SCP', '@!','', 	X3_USADO_NAOUSADO, 	''	, 	''	, 	1	, 	"„€", 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'033', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOE','05','FOE_MES'   ,'C',2		, 0,'Mes', 'Mes' ,'Mes','Mes de Referencia','Mes de Referencia'	,'Mes de Referencia', '@! 99','F994ValMes()', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )	
	aAdd( aSX3, {'FOE','06','FOE_ANO'   ,'C',4		, 0,'Ano', 'Ano' ,'Ano','Ano de Referencia','Ano de Referencia'	,'Ano de Referencia', '@! 9999','F994ValAno()', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESEROBRIG, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	'S'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	aAdd( aSX3, {'FOE','07','FOE_VALOR' ,'N',16		, 2,'Valor', 'Valor' ,'Valor','Valor do lucro/dividendo ', 'Valor do lucro/dividendo ' ,'Valor do lucro/dividendo', '@E 9,999,999,999,999.99','Vazio() .or. Positivo()', 	X3_USADO_EMUSO, 	''	, 	''	, 	1	, 	X3_RESER, 	''	, 	''	, 	'S'	, 	'S'	, 	'A'	, 	'R'	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	''	, 	'', 	''	, 	'S'	} )
	

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Filial do sistema' )
	PutHelp( "FOE_FILIAL", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_FILIAL" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial centralizadora da ' )
	aAdd( aPHelpPor, 'Sociedade em conta de Participação - ' )
	aAdd( aPHelpPor, 'Filial do(a) socio(a) ostensivo(a). Deve ' )
	aAdd( aPHelpPor, ' estar cadastrado no sigamat como sendo ' )
	aAdd( aPHelpPor, 'filial. ' )              
	PutHelp( "PFOE_FILCEN", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_FILCEN" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial principal da Sociedade ' )
	aAdd( aPHelpPor, 'em conta de Participação - SCP. A filial' )
	aAdd( aPHelpPor, ' deve estar cadastrado no sigamat como ' )
	aAdd( aPHelpPor, 'sendo filial. ' )              
	PutHelp( "PFOE_FILSCP", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_FILSCP" + CRLF)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe a filial sócia (beneficiária) da ')
	aAdd( aPHelpPor, ' Sociedade em conta de Participação - SCP. ')
	aAdd( aPHelpPor, 'O sócio(a) deve estar cadastrado no sigamat ')
	aAdd( aPHelpPor, ' como sendo uma filial. ')                           
	PutHelp( "PFOE_FILSOC", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_FILSOC" + CRLF)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o mes (formato MM) referente ao ')
	aAdd( aPHelpPor, 'valor do lucro/dividendo do socio.' )
	PutHelp( "PFOE_MES", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_MES" + CRLF	)

	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o ano (formato AAAA) referente')
	aAdd( aPHelpPor, ' ao valor do lucro/dividendo do socio. ' )
	PutHelp( "PFOE_ANO", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_ANO" + CRLF	)
	
	aPHelpPor := {}
	aAdd( aPHelpPor, 'Informe o valor do lucro/dividendo do ')
	aAdd( aPHelpPor, 'socio neste mes/ano de referencia.' )
	PutHelp( "PFOE_VALOR", aPHelpPor, {}, {}, .T. )
	FinGrvTxt("Atualizado o Help do campo " + "FOE_VALOR" + CRLF	)
		
EndIf

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Data de vencimento real do titulo")
aAdd(aPHelpPor,"para efeito de fluxo de caixa")
aAdd(aPHelpPor,"Considera fins de semana e a")
aAdd(aPHelpPor,"e a retenção bancária.")
PutHelp("PFJU_VENREA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Tipo de Titulo. Relacionado a tabela")
aAdd(aPHelpPor,"deparametrização, faz parte da chave")
aAdd(aPHelpPor,"de acesso")
PutHelp("PFJU_TIPO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Identificadores de Lançamentos. O")
aAdd(aPHelpPor,"sistema identifica se já foi efetuada a")
aAdd(aPHelpPor,"rotina de lançamento automático para o")
aAdd(aPHelpPor,"título")
PutHelp("PFJU_LA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Valor do título expresso em moeda")
aAdd(aPHelpPor,"corrente EX: Reais(R$)")
PutHelp("PFJU_VLCRUZ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Data de contabilização do título.")
PutHelp("PFJU_EMIS1",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Identifica qual a moeda que está sendo")
aAdd(aPHelpPor,"digitada no título. Poderá ser aceita")
aAdd(aPHelpPor,"umas das 5 Moedas válidas no sistema.")
PutHelp("PFJU_MOEDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Campo utilizado para informar um")
aAdd(aPHelpPor,"breve comentário sobre o título.")
PutHelp("PFJU_HIST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Identificação do titulo pai quando")
aAdd(aPHelpPor,"utilizada natureza que calcula impostos.")
PutHelp("PFJU_TITPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Identificação do titulo quando")
aAdd(aPHelpPor,"é gerado o relatório de Contas a Pagar")
aAdd(aPHelpPor,"e Contas a Receber")
PutHelp("PFJU_RECORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Código Filial do título que originou ")
aAdd(aPHelpPor,"a fatura ou liquidação")
PutHelp("PFJU_FILPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Prefixo do título que originou ")
aAdd(aPHelpPor,"a fatura ou liquidação")
PutHelp("PFJU_PREPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Número do título que originou ")
aAdd(aPHelpPor,"a fatura ou liquidação")
PutHelp("PFJU_NUMPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Parcela do título que originou")
aAdd(aPHelpPor,"a fatura ou liquidação")
PutHelp("PFJU_PARPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Tipo do título que originou")
aAdd(aPHelpPor,"a fatura ou liquidação")
PutHelp("PFJU_TIPPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Fornecedor/Cliente do título que ")
aAdd(aPHelpPor,"originou a fatura ou liquidação")
PutHelp("PFJU_FORPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Loja do fornecedor/cliente do título ")
aAdd(aPHelpPor,"que originou a fatura ou liquidação")
PutHelp("PFJU_LOJPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"RECNO do título que ")
aAdd(aPHelpPor,"originou a fatura ou liquidação")
PutHelp("PFJU_RECPAI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
#ENDIF

// Tabela SED - Naturezas
aAdd(aSX3, {"SED", "zz", "ED_RECIRRF", "C", 01, 0, "Recolhe IRRF", "Paga IRRF", "Pay IRRF",;
			 "Cliente recolhera IRRF", "Cliente paga IRRF", "Customer will pay IRRF", "@!", "Pertence('123')", "€€€€€€€€€€€€€€ ", "'3'", "", 1,;
			 "†A", "", "", "", "S", "A", "R", "", "",;
			 "1=Sim;2=Nao;3=Cad.Cliente", "1=Si;2=No;3=Reg. Cliente", "1=Yes;2=No;3=Customer", "", "", "", "", "2","S"} )
aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Indica se o recolhimento do IRRF será")
aAdd(aPHelpPor," feito pelo:")
aAdd(aPHelpPor,"1-Cliente (Sim)")
aAdd(aPHelpPor,"2-Emitente do Documento (Não)")
aAdd(aPHelpPor,"3-Conforme Cad.Cliente (Cad.Cliente)")
PutHelp("PED_RECIRRF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
			 
// Tabela SED - Naturezas
aAdd(aSX3, {"SED", "zz", "ED_RECFUN", "C", 01, 0, "Rec.Funrural", "Pag.Funrural", "Pay Funrural",;
			 "Cliente recolhe Funrural", "Cliente paga Funrural", "Funrural collecting custo", "@!", "Pertence('12')", "€€€€€€€€€€€€€€ ", "", "", 1,;
			 "†A", "", "", "", "S", "A", "R", "", "",;
			 "1=Sim;2=Nao", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "2","S"} )
aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Indica se o recolhimento do Funrural será")
aAdd(aPHelpPor," feito pelo cliente:")
aAdd(aPHelpPor,"1-Sim")
aAdd(aPHelpPor,"2-Não")
PutHelp("PED_RECFUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

If cPaisLoc == "BRA"
	aAdd(aSX3, {"SED", "zz", "ED_ALUGUEL", "C", 01, 0, "Multa/Juros", "", "",;
				 "Considera Multa/Juros?", "", "", "@!", "Pertence('12')", "€€€€€€€€€€€€€€ ", "'2'", "", 1,;
				 "†A", "", "", "", "S", "A", "R", "", "",;
				 "1=Sim;2=Nao", "", "", "", "", "", "", "2","S"} )
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Indica se será considerado Multa, ")	
	aAdd(aPHelpPor,"Juros, Acréscimo e Decréscimo no ")
	aAdd(aPHelpPor,"valor do rend. tributável do forn. ")
	aAdd(aPHelpPor,"quando pago por Pessoa Jurídica a outra")
	aAdd(aPHelpPor,"Pessoa Física em títulos referentes ")
	aAdd(aPHelpPor,"a aluguéis, para a retenção de IR.")
	PutHelp("PED_ALUGUEL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 

	aAdd(aSX3, {"SED", "zz", "ED_CODRET", "C", 4, 0, "Cd. Retencao", "", "",;
				 "Codigo de Retencao", "", "", "9999", 'ExistCPO("SX5", "37" + M->ED_CODRET)', "€€€€€€€€€€€€€€ ", "", "37", 1,;
				 "þA", "", "", "", "N", "A", "R", "", "",;
				 "", "", "", "", 'M->ED_RECIRRF $ "2|3"', "", "", "2","S"} )
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Codigo de retenção para geração ")	
	aAdd(aPHelpPor,"da DIRF ")

	PutHelp("PED_CODRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.) 
	
	aAdd(aSX3, {"SED", "zz", "ED_F100", "C", 01, 0, "Gera F100", "", "",;
			 "Gera arquivo F100", "", "", "@!", "Pertence('12')", "€€€€€€€€€€€€€€ ", "'1'", "", 1,;
			 "†A", "", "", "", "S", "A", "R", "", "",;
			 "1=Sim;2=Nao", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "3","S"} )
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Indica se será gerado o bloco F100 e")
	aAdd(aPHelpPor,"o bloco 0111 (Sim), ou somente o ")
	aAdd(aPHelpPor,"bloco F100 (Não)")
	PutHelp("PED_F100",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
Endif

// Tabela SC5 - Pedido de Vendas			 
aAdd(aSX3, {"SC5", "zz", "C5_NATUREZ", "C", 10, 0, "Natureza", "Naturaleza", "Nature",;
			 "Codigo da Nat Financeira", "Codigo de Nat Financeiro", "Financial Code of Nat", "@!", 'MafisGet("NF_NATUREZA")', X3_USADO_EMUSO, "", "SED", 1,;
			 X3_USADO_ALT_USO, "", "", "", "N", "A", "R", "", "",;
			 "", "", "", "", "", "", "", ""} )						  
aPHelpPor :={}
aPHelpEng :={} 	   
aPHelpSpa :={}
aAdd(aPHelpPor,"Campo utilizado para informar a natureza ")
aAdd(aPHelpPor,"do título, quando gerado para o módulo ")
aAdd(aPHelpPor,"financeiro. ")
PutHelp("PC5_NATUREZ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  


If cPaisLoc == "BRA" //INSS Baixa para Contas a Pagar			                  		
	//Campos para controle de cumulatividade de INSS na Baixa
	Aadd(aSX3,{"SE5" ,"ZZ" ,"E5_VRETINS" ,"N" ,14     ,2 ,"Vlr Ret INSS","Vlr Ret INSS","Amt With.INS","Valor Retido - INSS      ","Valor Retenido - INSS    ","Amount Withheld - INSS   ","@E 99,999,999,999.99","","€€€€€€€€€€€€€€€","","",1 ,"åÇ","" ,"" ,"" ,"" ,"V" ,"" ,"" ,"" ,"","","","","" ,"" ,"" ,"","S"})
	Aadd(aSX3,{"SE5" ,"ZZ" ,"E5_PRETINS" ,"C" ,1      ,0 ,"Pend.Rt.INSS","Pend.Rt.INSS","INSS Wt.Open","Pendente Retenção - INSS ","Pendiente Retencion-INSS ","INSS - Withhoil Open     ","","","€€€€€€€€€€€€€€€","","",1 ,"åÇ","" ,"" ,"" ,"" ,"V" ,"" ,"" ,"" ,"","","","","" ,"" ,"" ,"","S"})
	
	aPHelpSpa := {"Valor Retenido  INSS "}
	aPHelpEng := {"Amount Withheld  INSS"}
	aPHelpPor := {"Valor retido de INSS  "  , " em contas a pagar." }	
	                                                         
	PutHelp("PE5_VRETINS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)   
 	
 	aPHelpSpa := {"Pendiente Retencion INSS "}
	aPHelpEng := {"INSS - Withhoil Open     "}
	aPHelpPor := {"Pendente de retencao INSS " }	
	                                                         
	PutHelp("PE5_PRETINS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
		  
Endif

//-- Criação do campo de controle de cancelamento de baixa que não gerou movimento bancário, pois a mesma não é estornada, apenas recebe uma flag de cancelada
Aadd(aSX3,{"SE5" ,"ZZ" ,"E5_DTCANBX" ,"D" ,8 ,0 ,"Dt cancel bx","Dt cancel bx","Dt cancel bx","Data cancelamento baixa","Data cancelamento baixa","Data cancelamento baixa","","","€€€€€€€€€€€€€€€","","",1 ,X3_NAOOBRIGAT,"" ,"" ,"" ,"" ,"R" ,"" ,"" ,"" ,"","","","","" ,"" ,"" ,"","S"})

// Conta contabil do rateio multiplas naturezas x centro de custo
aAdd(aSX3, {"SEZ" ,"","EZ_CONTA", "C", nTamConta, 0, "Conta Contab","Cuenta cont.", "account acc.", "Codigo da conta contabil", "Codigo de cuenta contable", "Account number accountant", "@!", "Ctb105Cta()", "€€€€€€€€€€€€€€ ", "", "CT1", 1, "" ,"" ,"" ,"" ,"N" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"003","" ,"S"})

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento da baixa,' )
aAdd( aHlpPor, 'preenchida quando a baixa não gerou' )
aAdd( aHlpPor, 'movimento bancário.' )
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PE5_DTCANBX", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "E5_DTCANBX" + CRLF)
//-- Criação do campo de controle de cancelamento de baixa que não gerou movimento bancário, pois a mesma não é estornada, apenas recebe uma flag de cancelada

// Tabela SEE - Comunicação Remota
If cPaisLoc == "BRA"
	aAdd(aSX3,{"SEE" ,"ZZ" ,"EE_TAMOCOR" ,"N" ,3 ,0 ,"Tam. Ocorre" ,"Tam. Ocorre" ,"Tam. Ocorre" ,"Tamanho da Ocorrencia" ,"Tamanho da Ocorrencia" ,"Tamanho da Ocorrencia" ,"999","",X3_USADO_EMUSO,"2","",1,X3_USADONAOOBRIG,"" ,"" ,"" ,"" ,"R" ,"" ,"" ,"" ,"","","","","" ,"" ,"" ,"1","S"})
	aHlpPor := {}
	aAdd( aHlpPor, 'Tamanho da Ocorrencia         ' )
	aAdd( aHlpPor, 'retornada pelo banco.              ' )
	aAdd( aHlpPor, '(EB_REFBAN)        ' )
	aHlpEng := {}
	aHlpSpa := {}
	PutHelp( "PEE_TAMOCOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
	FinGrvTxt( "Atualizado o Help do campo " + "EE_TAMOCOR" + CRLF) 
EndIf
//
// Helps Tabela FR4
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_FILIAL" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Código da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_CODAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_CODAPU" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_DESC" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o imposto a ser apurado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_TIPAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_TIPAPU" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial da Apuração. Essa data será' )
aAdd( aHlpPor, 'utilizada para o processamento das' )
aAdd( aHlpPor, 'visões gerenciais.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_DTINI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_DTINI" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Data Final da Apuração. Essa data será' )
aAdd( aHlpPor, 'utilizada para o processamento das' )
aAdd( aHlpPor, 'visões gerenciais.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_DTFIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_DTFIM" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de meses da apuração, esse' )
aAdd( aHlpPor, 'valor será calculo pela diferença do' )
aAdd( aHlpPor, 'mês/ano da data inicial e da data final' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_QTMES ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_QTMES" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Identifique qual o tipo de Valor que' )
aAdd( aHlpPor, 'será processado das visões gerenciais:' )
aAdd( aHlpPor, '- Movimento do Período -> os valores da' )
aAdd( aHlpPor, 'visão gerencial serão os movimentos do' )
aAdd( aHlpPor, 'período entre as datas inicial e final,' )
aAdd( aHlpPor, 'definidas no cadastro de apuração.' )
aAdd( aHlpPor, '- Saldo Acumulado -> os valores da visão' )
aAdd( aHlpPor, 'gerencial serão os saldos acumulados da' )
aAdd( aHlpPor, 'entidade na data final, definidas no' )
aAdd( aHlpPor, 'cadastro de apuração.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_TPVAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_TPVAL" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse livro irá preencher o componente de' )
aAdd( aHlpPor, 'Resultado Contabil.' )
aAdd( aHlpPor, 'A entidade gerencial do resultado' )
aAdd( aHlpPor, 'contábil deverá ser marcada como' )
aAdd( aHlpPor, 'resultado da visão (CTS_TOTVIS = SIM)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_LIVRES", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_LIVRES" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse livro irá preencher o componente de' )
aAdd( aHlpPor, 'Adição.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_LIVADI", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_LIVADI" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse livro irá preencher o componente de' )
aAdd( aHlpPor, 'Exclusão' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_LIVEXC", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_LIVEXC" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse livro irá preencher o componente de' )
aAdd( aHlpPor, 'Compensação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_LIVCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_LIVCOM" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse livro irá preencher o componente de' )
aAdd( aHlpPor, 'Dedução' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_LIVDED", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_LIVDED" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Esse componente é a soma de todas as' )
aAdd( aHlpPor, 'receitas menos as despesas apuradas na' )
aAdd( aHlpPor, 'contabilidade no período do cálculo.' )
aAdd( aHlpPor, 'Resultado Contábil = Total de Receita –' )
aAdd( aHlpPor, 'Total das despesas.' )
aAdd( aHlpPor, 'Se o resultado dessa equação for' )
aAdd( aHlpPor, 'positivo, significa que a empresa apurou' )
aAdd( aHlpPor, 'Lucro Contábil.' )
aAdd( aHlpPor, 'negativo, significa que a empresa apurou' )
aAdd( aHlpPor, 'Prejuízo Contábil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_RESCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_RESCTB" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores da aba Adição. Esse' )
aAdd( aHlpPor, 'valor irá somar ao resultado contábil' )
aAdd( aHlpPor, 'para formar o lucro tributável.' )
aAdd( aHlpPor, 'Adições = Soma dos Créditos - Soma dos' )
aAdd( aHlpPor, 'Debitos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_ADICAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_ADICAO" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores da aba exclusão.O valor' )
aAdd( aHlpPor, 'irá subtrair do resultado contábil para' )
aAdd( aHlpPor, 'formar o lucro tributável.' )
aAdd( aHlpPor, 'Deduções = Soma dos Debitos - Soma dos' )
aAdd( aHlpPor, 'Créditos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_EXCLUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_EXCLUS" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Base de calculo de imposto antes das' )
aAdd( aHlpPor, 'compensações.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_BACOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_BACOMP" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores da aba Compensação.Esse' )
aAdd( aHlpPor, 'Valor irá subtrair do resultado contábil' )
aAdd( aHlpPor, 'para formar o lucro tributável.' )
aAdd( aHlpPor, 'Compensações = Soma dos Debitos - Soma' )
aAdd( aHlpPor, 'dos Créditos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_COMP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_COMP" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'O resultado tributável é o valor que' )
aAdd( aHlpPor, 'será utilizado como lucro real para' )
aAdd( aHlpPor, 'apuração do imposto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_RECTRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_RECTRI" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Soma dos valores da aba Dedução. Esse' )
aAdd( aHlpPor, 'valor irá subtrair do valor do total de' )
aAdd( aHlpPor, 'imposto a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_DEDUC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_DEDUC" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'IRPJ normal, calculado com base no' )
aAdd( aHlpPor, 'resultado tributável multiplicado pela' )
aAdd( aHlpPor, 'aliquota' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_IRNORM", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_IRNORM" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Aliquota utilizada para o calculo do' )
aAdd( aHlpPor, 'IRPJ Normal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_ALINOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_ALINOR" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Valor da parcela isenta. Esse valor é' )
aAdd( aHlpPor, 'calculado pela quantidade de meses' )
aAdd( aHlpPor, 'multiplicado pela parcela isenta.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_PISENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_PISENT" + CRLF) 

aHlpPor := {}
aAdd( aHlpPor, 'Aliquota do IRPJ adicional' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_ALIADI", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_ALIADI" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Base de calculo do IRPJ adicional.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_BASADI", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_BASADI" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do IRPJ adicional' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_IRADIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_IRADIC" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'IRPJ Total. É composto pela soma do IR' )
aAdd( aHlpPor, 'Normal e IR Adicional' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_IRTOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_IRTOT" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'IRPJ a pagar. Esse campo será utilizado' )
aAdd( aHlpPor, 'para gerar o título a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_IRPAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_IRPAG" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Aliquota CSLL' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_ALICSL", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_ALICSL" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do CSLL Total' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_CSLL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_CSLL" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'CSLL a pagar. Esse campo será utilizado' )
aAdd( aHlpPor, 'para gerar o título a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_CSLP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_CSLP" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo do titulo de imposto a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_PREFIX" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Número do titulo de imposto a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_NUM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_NUM" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Condição de pagamento do titulo de' )
aAdd( aHlpPor, 'imposto a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_COND  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_COND" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Código de retenção do título de imposto' )
aAdd( aHlpPor, 'a pagar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_CODRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_CODRET" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Status da apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR4_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR4_STATUS" + CRLF)

//
// Helps Tabela FR5
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_FILIAL" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Código da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_CODAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_CODAPU" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do componente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_TIPO" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Item do Componente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_ITEM" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Entidade gerencial.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_ENTID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_ENTID" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da entidade gerencial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_DESC" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do saldo da entidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_VALOR" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do valor da entidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_DC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_DC" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do registro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_TPREG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_TPREG" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a entidade é o total do' )
aAdd( aHlpPor, 'componente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_TOTVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_TOTVIS" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Código do ultimo usuário a alterar a' )
aAdd( aHlpPor, 'linha. Utilizado quando o tipo de' )
aAdd( aHlpPor, 'registo é Usuário.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_USER  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_USER" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Nome do ultimo usuário a alterar a' )
aAdd( aHlpPor, 'linha. Utilizado quando o tipo de' )
aAdd( aHlpPor, 'registo é Usuário.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_NOMEUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_NOMEUS" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Data da ultima alteração da linha.' )
aAdd( aHlpPor, 'Utilizado quando o tipo de registo é' )
aAdd( aHlpPor, 'Usuário.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR5_DTALT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR5_DTALT" + CRLF)

//
// Helps Tabela FR6
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_FILIAL" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_CODAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_CODAPU" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Item da linha' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_ITEM" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Filial do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_FILTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_FILTIT" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo do titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_PREFIX" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Numero do titulo gerado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_NUM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_NUM" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do Título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_PARC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_PARC" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_TIPO" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Fornecedor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_FORNEC", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_FORNEC" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Fornecedor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_LOJA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_LOJA" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Data de Emissao do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_EMISSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_EMISSA" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Vencimento do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_VENCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_VENCTO" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + "FR6_VALOR" + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR6_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela FR7
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Apuração' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_CODAPU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Item da linha' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Grupo / Empresa' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_GRUEMP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Grupo / Empresa' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_GRUDES  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código da Entidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_CODFIL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_FILDES  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'CNPJ da Filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFR7_CNPJ  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

//Processamento Minha casa Minha Vida FINA915

If cPaisLoc == "BRA"

	Aadd(aSX3,{"FJP","01","FJP_FILIAL","C",  nTamFil,0,"Filial"			,"Sucursal"	 ,"Branch"				,"Filial do Sistema"			,"Sucursal del Sistema"			,"System Code"				,""  						 ,"",X3_USADO_NAOUSADO,""	,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","033","","S"})
	Aadd(aSX3,{"FJP","02","FJP_IDPROC","C",  36	   ,0,"Id.Processo"	,"Id. Proceso " ,"Process Id. "		,"Identif Proc         "		,"Identif Proc  "					,"Proc Identif         "		,""  						 ,"",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","03","FJP_CONTR" ,"C",  50	   ,0,"Contr Banc  "	,"Contr Banc"	 ,"Bank Ctrl "		,"Contr Bancário"				,"Contr Bancario"					,"Bank Control  "		 		,"@!" 						 ,"",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","S","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","04","FJP_DTIMP" ,"D",  8	   ,0,"Dt IMP   "		,"Fch IMP  "	 ,"IMP Date   "		,"Data IMP    "				,"Fecha IMP     "					,"IMP Date     "		 		,""						  	 ,"",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","S","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","05","FJP_DTPARC" ,"D", 8	   ,0,"Dt PARC  "		,"Fch CUOTA "	 ,"Inst. Date "		,"Data Parcela"				,"Fecha Cuota   "					,"Installment Date"	 		,""							 ,"",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","06","FJP_VALOR" ,"N", 16	   ,2,"Vlr Parcela"	,"Vlr Cuota"	 ,"Installm. Vl"		,"Valor da Parcela"			,"Valor de la Cuota"				,"Installment Value"	 		,"@E 9,999,999,999,999.99","",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","S","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","07","FJP_SITUAC" ,"C", 1	   ,0,"St. Registro"	,"Est. Registr" ,"Record Stat."		,"Status do registro"		,"Estatus del registro"			,"Record Status   "	 		,"@!"						 ,"",X3_USADO_OBRIGATO,"'1'","",1,"€€","",""	," ","N","A","R"," ","","1=Aguardando Processamento;2=Processado;3=Falha de Processamento","1=Esperando Procesamiento;2=Procesado;3=Falla de Procesamiento","1=Waiting Process;2=Processed;3=Process Failure","","","","","","S"})
	Aadd(aSX3,{"FJP","08","FJP_HISTOR" ,"C", 40	   ,0,"Historico   "	,"Historial   " ,"History     "		,"Historico do registro"		,"Historial del registro"		,"Record History  "	 		,"@!"						 ,"",X3_USADO_EMUSO	,""		,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","09","FJP_TITULO" ,"C", 100	   ,0,"Tit Baix    "	,"Tit dad bj  " ,"WrtOff Title"		,"Titulo baixado        	  ","Titulo dado de baja      "		,"Wrote-off Title "	 		,"@!"						 ,"",X3_USADO_EMUSO	,""		,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	Aadd(aSX3,{"FJP","10","FJP_IDARQU" ,"C", 70	   ,0,"Id Arquivo  "	,"Id Arquivo  " ,"File ID     "		,"Identificacao do arquivo ","Identificacao del arquivo "	,"File ID         "	 		,"@!"						 ,"",X3_USADO_OBRIGATO,""	,"",1,"€€","",""	," ","N","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
		
	//SE1
	Aadd(aSX3,{"SE1","ZZ","E1_CTRBCO" ,"C",  50	   ,0,"Contr MCMV  "	,"Contr MCMV  "	 ,"MCMV Contrac"		,"Contrato Minha Casa Minha" ,"Contrato Mi Casa Mia   "	,"Minha Casa Minha Vida Cnt","@!" 						,"",X3_USADO_EMUSO	,""		,"",1,"€€","",""	," ","S","A","R"," ","",""																		  ,""																		 ,""													  ,"","","","","","S"})
	
	aPHelpPor := {"Filial do Sistema"}
	aPHelpSpa := {"Sucursal del sistema"}
	aPHelpEng := {"System Branch"}
	PutHelp("PFJP_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  	
	
	aPHelpPor := {"Identificação do registro importado"}
	aPHelpSpa := {"Identificacion del registro importado   "}
	aPHelpEng := {"Registry identification imported"}
	PutHelp("PFJP_IDPROC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor := {"Contrato bancário"}
	aPHelpSpa := {"Contrato bancario"}
	aPHelpEng := {"banking contract"}
	PutHelp("PFJP_CONTR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    	

	aPHelpPor := {"Data da importação do registro"}
	aPHelpSpa := {"Fecha de la importacion del registro"}
	aPHelpEng := {"Registry import date"}
	PutHelp("PFJP_DTIMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor := {"Data da vencimento da parcela"}
	aPHelpSpa := {"Fecha de vencimiento de la cuota"}
	aPHelpEng := {"Date of maturity of the installment"}
	PutHelp("PFJP_DTPARC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)       		
	
	aPHelpPor := {"Valor da parcela"}
	aPHelpSpa := {"Valor de la Cuota"}
	aPHelpEng := {"Share of value"}
	PutHelp("PFJP_VALOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor := {"Situação do Registro que pode ser:"," 1 – Aguardando Processamento, ","2 – Processado, 3 – Falha de processamento.	"}
	aPHelpSpa := {"Situacion del registro que puede ser:"," 1 – Esperando procesamiento,"," 2 – Procesado, 3 – Falhl de procesamiento."}
	aPHelpEng := {"Registry situation that can be:"," 1 - Awaiting Processing, ","2 - Processed, 3 - processing failure."}
	PutHelp("PFJP_SITUAC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    
	
	aPHelpPor := {"Histórico do registro"}
	aPHelpSpa := {"Historial del registro"}
	aPHelpEng := {"Registry History"}
	PutHelp("PFJP_HISTOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)   
	
	aPHelpPor := {"Chave do titulo baixado"}
	aPHelpSpa := {"Clave del titulo dado de baja"}
	aPHelpEng := {"Title key downloaded"}
	PutHelp("PFJP_TITULO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	aPHelpPor := {"Chave com identificaçao do ","registro no arquivo TXT para verificaçao se ","o mesmo já foi gravado na tabela FJP:"," siglaConstrutora, numeroAPF, idContrato,"," PAR, SEQ, status"}
	aPHelpSpa := {"Clave con identificacion de "," registro en el archivo TXT para verificacion si"," ya fue grabado en la tabla FJP: ","siglaConstrutora, numeroAPF, idContrato, ","PAR, SEC, estatus"}
	aPHelpEng := {"Registry identification key ","with the TXT file to verify if it has already been ","recorded in the table FJP: ","siglaConstrutora, numeroAPF, idContrato, ","PAR, SEQ, status"}
	PutHelp("PFJP_IDARQU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
	
	aPHelpPor := {"Contrato do banco referente a ","financiamentos do projeto MINHA CASA ","MINHA VIDA do governo Federal."}
	aPHelpSpa := {"Contrato do banco referente a ","financiamentos do projeto MINHA CASA ","MINHA VIDA do governo Federal."}
	aPHelpEng := {"Contract bank regarding project ","financing MY HOUSE MY LIFE Federal government."}
	PutHelp("PE1_CTRBCO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)    	
	
	// Tabela SED - Naturezas
	aAdd(aSX3, {"SED", "zz", "ED_JURSPD", "C", 1 , 0, "F100 Juros", "", "","Considera multa, juros, correção monetária", "", "", "@!", "Pertence('12')", X3_USADO_EMUSO, "'2'", "", 1,X3_USADO_ALT_USO, "", "", "", "S", "A", "R", "", "","1=Sim;2=Nao", "1=Si;2=No", "1=Yes;2=No", "", "", "", "", "","S"} )
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Indica se considerará juros, multa e")
	aAdd(aPHelpPor,"correção monetária, no bloco F100 sendo")
	aAdd(aPHelpPor,"sua natureza informada no parâmetro" )
	aAdd(aPHelpPor,"MV_NATRNT")
	PutHelp("PED_JURSPD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

// Tabela SA3 - Vendedores
If cPaisLoc == "BRA"			 
	aAdd(aSX3, {"SA3", "zz", "A3_CODISS", "C", 6, 0, "Cod.Aliq.ISS", "Cod.Aliq.ISS", "Cod.Aliq.ISS","Codigo Aliquota ISS", "Codigo Aliquota ISS", "Codigo Aliquota ISS","@!", "Vazio() .OR. ExistCpo('FIM',M->A3_CODISS)", X3_USADO_EMUSO, "", "FIM", 1,X3_RES, "", "S", "", "N", "","", "", "", "", "", "","", "M->A3_GERASE2=='S'", "", "", "4","S"} )
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Código do Vínculo de ISS. Identifica a ")
	aAdd(aPHelpPor,"alíquota de ISS a ser considerada para ")
	aAdd(aPHelpPor,"o calculo do imposto. ")
	PutHelp("PA3_CODISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)  
EndIf

If cPaisLoc == "BRA"
	Aadd(aSX3,{	"SE2","ZZ","E2_TPDESC","C",01,0,"Desc. F100","","","Desc. F100","Desc. F100","Desconto F100","@!",'Pertence("CI")',X3_USADO_EMUSO,"'C'","",1,X3_RESER,"","","","S","","","","","","","","","","","",""})
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Informe se desconto <C>ondicional ou ")
	aAdd(aPHelpPor,"<I>ncondicional que será enviado ")
	aAdd(aPHelpPor," no bloco F100 do SPED PIS/COFINS.")
	PutHelp("PE2_TPDESC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf

If cPaisLoc == "BRA" // Legislação do PCC individualizado por código de retenção CR
	Aadd(aSX3,{	"SE1","ZZ","E1_CODRET","C",04,0,"Cod. Ret.PCC","","","Codigo Retencao do PCC","Codigo Retencao do PCC","Codigo Retencao do PCC","@!","(Vazio().Or.ExistCpo('SX5','37'+M->E1_CODRET)).and.fa040natur().and.fa040valor()",X3_USADO_EMUSO,"","37",1,X3_RESER,"","","","S","","","","","","","","","","","",""})
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Informe um dos códigos individuais do")
	aAdd(aPHelpPor,"PCC (5979, por exemplo), para cálculo")
	aAdd(aPHelpPor,"de forma individualizada.    ")
	PutHelp("PE1_CODRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	Aadd(aSX3,{	"SED","ZZ","ED_PCCINDV","C",01,0,"PCC Indiv.","","","PCC Individual","PCC Individual","PCC Individual","@!","",X3_USADO_EMUSO,"'2'","",1,X3_RESER,"","","","S","","","","","1=Sim;2=Não","","","","","2","",""})
	aPHelpPor :={}
	aPHelpEng :={} 	   
	aPHelpSpa :={}
	aAdd(aPHelpPor,"Informa se a natureza é para PCC (CR)")
	aAdd(aPHelpPor,"individualizado por código de reten-")
	aAdd(aPHelpPor,"ção.                         ")
	PutHelp("PED_PCCINDV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
EndIf
					
dbSelectArea( "SX3" )
SX3->(DbSetOrder(2))
//Inclui o campo FIF_PARCEL no grupo de campos
If DbSeek("FIF_PARCEL")
	RecLock("SX3")
	Replace X3_GRPSXG  With "011"
	MsUnlock()
EndIf

//Altera o campo E1_TXMDCOR no tamanho do decimal
If DbSeek("E1_TXMDCOR") .And. X3_DECIMAL != 4
	RecLock("SX3")
	Replace X3_DECIMAL With 4
	Replace X3_PICTURE With "@E 999,999,999.9999"                
	MsUnlock()
	aADD(aArqUpd,"SE1")
EndIf
 

//Alterar a consulta do campo FIM_CODFOR, para retornar a loja
If DbSeek("FIM_CODFOR") 
	RecLock("SX3")
	Replace X3_F3 With "SA2A"             
	MsUnlock()
	aADD(aArqUpd,"FIM")
EndIf	

//Alterar o campo FIM_CDISSM, para ativar trigger
If DbSeek("FIM_CDISSM") .And. X3_TRIGGER != "S"
	RecLock("SX3")
	Replace X3_TRIGGER With "S"             
	MsUnlock()
	aADD(aArqUpd,"FIM")
EndIf	
	
 
//Altera o campo E2_TXMDCOR no tamanho do decimal
If DbSeek("E2_TXMDCOR") .And. X3_DECIMAL != 4
	RecLock("SX3")
	Replace X3_DECIMAL With 4
	Replace X3_PICTURE With "@E 999,999,999.9999"
	MsUnlock()
	aADD(aArqUpd,"SE2")
EndIf

If cPaisLoc  == "BRA"
	If DbSeek("E1_SITUACA") .And. !Empty(Alltrim(X3_CBOX))
		RecLock("SX3")
		Replace X3_VLDUSER 	With 'pertence("01234567FGH")'
		Replace X3_CBOX 		With ""
		Replace X3_CBOXSPA	With ""
		Replace X3_CBOXENG	With ""
		MsUnlock()
		aADD(aArqUpd,"SE1")
	EndIf
EndIf

If DbSeek("E1_ACRESC") 
	RecLock("SX3")
	Replace X3_WHEN With "!(MVRECANT == M->E1_TIPO )"
	MsUnlock()
EndIf

If DbSeek("E1_DECRESC") 
	RecLock("SX3")
	Replace X3_WHEN With "!(MVRECANT == M->E1_TIPO )"
	MsUnlock()
EndIf

If DbSeek("E2_ACRESC") 
	RecLock("SX3")
	Replace X3_WHEN With "IF(FindFunction('WhenACDCPG'),WhenACDCPG(),.T.)"
	MsUnlock()
EndIf

If DbSeek("E2_DECRESC") 
	RecLock("SX3")
	Replace X3_WHEN With "IF(FindFunction('WhenACDCPG'),WhenACDCPG(),.T.)"
	MsUnlock()
EndIf

If DbSeek("C5_NATUREZ")
	RecLock("SX3")
	Replace X3_VALID With 'MafisGet("NF_NATUREZA")'
	Replace X3_RESERV With X3_USADO_ALT_USO
	MsUnlock()
EndIf

If DbSeek("E2_EMISSAO")
	RecLock("SX3")	 		
	Replace X3_VALID With "iif(Empty(m->e2_vencto),.T.,m->e2_emissao <= m->e2_vencto)" 
	MsUnlock()
EndIf

If DbSeek("ED_CALCCSL")
	RecLock("SX3")	 		
	Replace X3_VALID With 'pertence("SN") .AND. Fin010Vldper()' 
	MsUnlock()
EndIf

If DbSeek("ED_CALCCOF")
	RecLock("SX3")	 		
	Replace X3_VALID With 'pertence("SN") .AND. Fin010Vldper()'
	MsUnlock()
EndIf

If DbSeek("ED_CALCPIS")
	RecLock("SX3")	 		
	Replace X3_VALID With 'pertence("SN") .AND. Fin010Vldper()'
	MsUnlock()
EndIf

If DbSeek("E5_CLIFOR ")
	RecLock("SX3")	 		
	Replace X3_RESERV With X3_USADO_ALT_USO
	MsUnlock()
EndIf

If DbSeek("E5_ARQRAT")
	If SX3->X3_TAMANHO < 30
		RecLock("SX3")	 		
		Replace X3_TAMANHO With 30
		MsUnlock()
	EndIf
EndIf

If DbSeek("EU_TIPO")
	RecLock("SX3")	 		
	Replace X3_VALID With 'Len(M->EU_TIPO) > 1 .And. Pertence("00|01")' 
	MsUnlock()
EndIf

If DbSeek("A1_NROPAG")
	If X3_TAMANHO < 6
		RecLock("SX3")	 		
		Replace X3_TAMANHO With 6
		Replace X3_PICTURE With "999999"
		MsUnlock()
		AAdd(aArqUpd,"SA1")
	EndIF
EndIf

If cPaisLoc == "BRA"
	If DbSeek("E2_CIDE")
		RecLock("SX3")	 		
		Replace X3_RESERV With X3_USADO_ALT_USO
		MsUnlock()
	EndIf
	
	If DbSeek("E2_PARCCID")
		RecLock("SX3")	 		
		Replace X3_RESERV With X3_USADO_ALT_USO
		MsUnlock()
	EndIf
	
	If DbSeek("ED_CALCCID")
		RecLock("SX3")	 		
		Replace X3_RESERV With X3_USADO_ALT_USO
		MsUnlock()
	EndIf
	
	If DbSeek("ED_BASECID")
		RecLock("SX3")	 		
		Replace X3_RESERV With X3_USADO_ALT_USO
		MsUnlock()
	EndIf
	
	If DbSeek("ED_PERCCID")
		RecLock("SX3")	 		
		Replace X3_RESERV With X3_USADO_ALT_USO
		MsUnlock()
	EndIf
EndIf




//--------------------------------------------------------------
// Atualizando dicionário
//--------------------------------------------------------------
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
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				FinGrvTxt( "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em [" )
				FinGrvTxt( AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF)
				FinGrvTxt( "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF)
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
		// Busca ultima ocorrencia do alias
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
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		FinGrvTxt( "Criado o campo " + aSX3[nI][nPosCpo] + CRLF)

	Else

		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					FinGrvTxt(  "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em [")
					FinGrvTxt( AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF)
					FinGrvTxt(  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF)
				EndIf
			EndIf
		EndIf

		// Verifica todos os campos
		For nJ := 1 To Len( aSX3[nI] )

			// Se o campo estiver diferente da estrutura
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				(Iif(AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM",.T., Upper( Alltrim(aSX3[nI][nJ]) ) <> "ZZ"))

				cMsg := "O campo " + aSX3[nI][nPosCpo] + " está com o " + SX3->( FieldName( nJ ) ) + ;
				" com o conteúdo" + CRLF + ;
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				"que será substituido pelo NOVO conteúdo" + CRLF + ;
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				"Deseja substituir ? "

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
					EndIf
				EndIf

				If nOpcA == 1
					FinGrvTxt( "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF)
					FinGrvTxt( "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF)
					FinGrvTxt( "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF)

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf
			EndIf
			
			If AllTrim( SX3->( FieldName( nJ ) ))  == "X3_ORDEM" .and. Upper( Alltrim(aSX3[nI][nJ]) ) == "ZZ" .and. Upper(StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ) , " ", "") ) == "ZZ"
				cSeqAtu := RetornaOrdem(aSX3[nI][1])
				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )
				dbCommit()
				MsUnLock()
			
			EndIf
			
			
		Next
	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI


FinGrvTxt( CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)



Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSIX º Autor ³ Jose.Gavetti      º Data ³  10/07/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSIX         ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

FinGrvTxt( "Inicio da Atualizacao" + " SIX" + CRLF + CRLF )

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP
aAdd( aSIX, { ;
	'FJU'																	  	, ; //INDICE
	'1'																		  	, ; //ORDEM
	'FJU_FILIAL+FJU_CART+STR(FJU_RECORI)+STR(FJU_RECPAI)' 				, ; //CHAVE
	'01'																		, ; //DESCRICAO
	'01'																		, ; //DESCSPA
	'01'																		, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

#ENDIF

// Tabela FR4
aAdd( aSIX, {'FR4','1','FR4_FILIAL+FR4_CODAPU','Codigo','Codigo','Code','S','','','S'} )
// Tabela FR5
aAdd( aSIX, {'FR5','1','FR5_FILIAL+FR5_CODAPU+FR5_TIPO+FR5_ITEM+FR5_ENTID','Codigo + Tipo + Item','Codigo + Tipo + Item','Code + Type + Item','S','','','S'} )
// Tabela FR6
aAdd( aSIX, {'FR6','1','FR6_FILIAL+FR6_CODAPU+FR6_ITEM','Codigo + Item','Codigo + Item','Code + Item','S','','','S'} )
// Tabela FR7
aAdd( aSIX, {'FR7','1','FR7_FILIAL+FR7_CODAPU+FR7_ITEM','Codigo + Item','Codigo + Item','Code + Item','S','','','S'} )


//Processamento Minha casa Minha Vida FINA915
If cPaisLoc  == "BRA"
	aAdd( aSIX, { "FJP", "1", "FJP_FILIAL+ FJP_IDPROC"			  		,"FILIAL+IDPROC"					,"FILIAL+IDPROC"					,"FILIAL+IDPROC"			    	,"","S",""})
	aAdd( aSIX, { "FJP", "2", "FJP_FILIAL+ FJP_CONTR + DTOS(FJP_DTPARC)" ,"FILIAL+CONTRATO+DATA PARCELA"					,"FILIAL+CONTRATO+DATA PARCELA"					,"FILIAL+CONTRATO+DATA PARCELA"			    	,"","S",""})
	aAdd( aSIX, { "FJP", "3", "FJP_FILIAL+FJP_IDARQU" ,"FILIAL+ARQUIVO"					,"FILIAL+ARQUIVO"					,"FILIAL+ARQUIVO"			    	,"","S",""})
	aAdd( aSIX, { "FJP", "4", "FJP_FILIAL+FJP_TITULO" ,"FILIAL+TITULO"					,"FILIAL+TITULO"					,"FILIAL+TITULO"			    	,"","S",""})

	aAdd( aSIX, { ;
		'FJQ'																	  	, ; //INDICE
		'1'																		  	, ; //ORDEM
		'FJQ_FILIAL+FJQ_CODRET+FJQ_PERIOD' 											, ; //CHAVE
		'Filial + CodRet + Periodo'													, ; //DESCRICAO
		''																			, ; //DESCSPA
		''																			, ; //DESCENG
		'S'																			, ; //PROPRI
		''																			, ; //F3
		''																			, ; //NICKNAME
		'S'																			} ) //SHOWPESQ
	
	aAdd( aSIX, { 'FJW', '1', 'FJW_FILIAL+FJW_FORNEC+FJW_LOJA'			, 'Fornecedor + Loja', 'Proveedor + Tienda', 'Supplier + Store', 'S', '', '', 'S'} ) 
	aAdd( aSIX, { 'FLX', '1', 'FLX_FILIAL+FLX_FORNEC+FLX_LOJA+FLX_ITEM', 'Fornecedor + Loja + Item', 'Proveedor + Tienda + Item', 'Supplier + Store + Item', 'S', '', '', 'S'} ) 
	
	
	//tabela de dedução IR mensal por dependente
	aAdd( aSIX, { "FKI", "1", "FKI_FILIAL+FKI_MES+FKI_ANO","FILIAL+MES+ANO"					,"FILIAL+MES+ANO"					,"FILIAL+MES+ANO"			    	,"","S",""})
	aAdd( aSIX, { "FKI", "2", "FKI_FILIAL+FKI_ANO+FKI_MES","FILIAL+ANO+MES"					,"FILIAL+ANO+MES"					,"FILIAL+ANO+MES"			    	,"","S",""})
	
	//tabela de cadastro de CPF do IR Progressivo
	aAdd( aSIX, { "FKJ", "1", "FKJ_FILIAL+FKJ_COD+FKJ_LOJA+FKJ_CPF","Codigo+Loja+CPF","Codigo+Tienda+CPF","Supplier+Tienda+CPF","","S",""})
	aAdd( aSIX, { "FKJ", "2", "FKJ_FILIAL+FKJ_CPF"					,"CPF"					,"CPF"			    	,"CPF Nr.","","S",""})
	
	//tabela de cadastro de socios SCP
	aAdd( aSIX, { "FOD", "1", "FOD_FILIAL+FOD_FILCEN+FOD_FILSCP+FOD_FILSOC","FIL CENTR.+ FILIAL SCP+FILIAL SOCIO","FIL CENTR.+FILIAL SCP+FILIAL SOCIO","FIL CENTR.+FILIAL SCP+FILIAL SOCIO","","S",""})
	aAdd( aSIX, { "FOD", "2", "FOD_FILIAL+FOD_FILSOC+FOD_FILSCP+FOD_FILCEN"					,"FILIAL SOCIO+FILIAL SCP+FIL CENTR."					,"FILIAL SOCIO+FILIAL SCP+FIL CENTR."			    	,"FILIAL SOCIO+FILIAL SCP+FIL CENTR.","","S",""})
	aAdd( aSIX, { "FOD", "3", "FOD_FILIAL+FOD_CGCCPF","CPF ou CNPJ","CPF ou CNPJ","CPF ou CNPJ","","S",""})

	//tabela de lucros/dividendos dos socios SCP
	aAdd( aSIX, { "FOE", "1", "FOE_FILIAL+FOE_FILCEN+FOE_FILSCP+FOE_FILSOC+FOE_MES+FOE_ANO"					,"FIL CENTR.+FILIAL SCP+FILIAL SOCIO+MES+ANO"					,"FIL CENTR.+FILIAL SCP+FILIAL SOCIO+MES+ANO"			    	,"FIL CENTR.+FILIAL SCP+FILIAL SOCIO+MES+ANO","","S",""})
	
EndIf

aAdd( aSIX, { "SE2", "H", "E2_FILIAL+E2_TITPAI"			  		,"Filial+Titulo Pai"					,"Sucursal+Titulo Princ"					,"Branch+Main Bill"			    	,"","S",""})

//--------------------------------------------------------------
// Atualizando dicionário
//--------------------------------------------------------------
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		FinGrvTxt( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF)
	Else
		lAlt := .T.
		RecLock( "SIX", .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
			FinGrvTxt( "Índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF)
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

FinGrvTxt( CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local nJ        := 0
Local nI			:= 0	
Local nTamFil   := Len( SX6->X6_FIL )
Local lSX6			:= .F.

FinGrvTxt( "Inicio da Atualizacao" + " SX6" + CRLF + CRLF)

//--------------------------------------------------------------
//Estrutura dos Campos
//--------------------------------------------------------------
aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

If (cPaisLoc == "BRA") //Inss Baixa - Define o momento do tratamento da retenção do imposto INSS e se terá controle de valores minimos e maximo retidos.
	aAdd( aSX6, { SPACE(nTamFil) , "MV_INSBXCP" ,'C','Define momento do tratamento da retencäo do ',' ',' ',;
			'imposto INSS.',' ',' ','1 = Na Baixa ou 2 = Na Emissäo (Default)','','','2','2','2',''} )
			
	aAdd( aSX6, {SPACE(nTamFil),'MV_INSPUB','L','Indica se o inss retido na baixa para ',' ',' ',;
			'contas a pagar é para uma empresa publica.',' ','','Ou seja, sem controle de valores.','','','.F.','.F.','.F.',''} ) 
			
	aAdd( aSX6, {SPACE(nTamFil),'MV_TIPOLOG','N','Informe 1 para gerar o arquivo de log em txt ou ',' ',' ',;
			'2 para gerar o relatório.                         ',' ','','','','','1','1','1',''} )			 			
			
	aAdd( aSX6, { SPACE(nTamFil), 'MV_ALTPRIN', 'C', 'Permite alteração das Prévias de INSS, 1=Sim, 2=Nã', 'Permite modificacion de Previas INSS, 1=Si, 2=', 'Enable change of INSS Previous, 1=Yes, 2=', 'o', 'No', 'No', '', '', '', '2', '', '', 'S', 'S'} ) 		 			
EndIf

If (cPaisLoc == "BRA") //Acumula ou não o IRRF
	aAdd( aSX6, { SPACE(nTamFil) , "MV_ACMIRRF" ,'C','Define se acumula o valor minimo do ',' ',' ',;
				'imposto IRRF.',' ',' ','1 = Acumula (Default) ou 2 = Não Acumula ','','','1','1','1',''} )
Endif

If (cPaisLoc == "BRA") //Acumula ou não o IRRF
	aAdd( aSX6, { SPACE(nTamFil) , "MV_ACMIRCR" ,'C','Define se acumula o valor minimo do ',' ',' ',;
				'imposto IRRF.',' ',' ','1 = Acumula (Default) ou 2 = Não Acumula ','','','1','1','1',''} )
Endif

If (cPaisLoc == "BRA") 
	aAdd( aSX6, { SPACE(nTamFil) , "MV_ENVLIQ" ,'C','Define se envia o titulo para o bloco F500 no ',' ',' ',;
				'momento de uma liquidacao.',' ',' ','1 = Envia ou 2 = Não Envia (Default) ','','','2','2','2  ',''} )
	
	aAdd( aSX6, {SPACE(nTamFil),'MV_VLDARF','L','Parametro que valida se titulo principal com TX ger',' ',' ',;
			'rado na baixa que faca parte de DARF pode ter',' ','','sua baixa cancelada.','','','.F.','.F.','.F.',''} ) 			
				
											
Endif



If cPaisLoc == "BRA"	
	//Chamado TPUNZQ - 18/08/2014
	aAdd( aSX6, { ;
			SPACE(nTamFil)														, ; //X6_FIL
			'MV_BDVCIMP'															, ; //X6_VAR
			'L'																		, ; //X6_TIPO
			'Alterar vencimento dos impostos (IR, PIS,COFINS e   '         , ; //X6_DESCRIC
			'                                                    '			, ; //X6_DSCSPA
			'                                                    '  		, ; //X6_DSCENG
			'CSLL)considerando o vencimento do titulo principal'				, ; //X6_DESC1
			'                                                  '				, ; //X6_DSCSPA1
			'                                                  '				, ; //X6_DSCENG1
			' quando transferido via borderô de impostos.      '				, ; //X6_DESC2
			'                                                  '				, ; //X6_DSCSPA2
			'                                                  '				, ; //X6_DSCENG2
			'F'																		, ; //X6_CONTEUD
			'F'																		, ; //X6_CONTSPA
			'F'																		, ; //X6_CONTENG
			'S'																		, ; //X6_PROPRI
			'S'																		} ) //X6_PYME
			
	//Chamado TPWVRJ - 12/09/2014 
	aAdd( aSX6, { ;
			SPACE(nTamFil)														, ; //X6_FIL
			'MV_DIAUISS'															, ; //X6_VAR
			'N'																		, ; //X6_TIPO
			'Indica a qtde de dias uteis usada para gerar a '              , ; //X6_DESCRIC			
			'                                                  '		    	, ; //X6_DSCSPA
			'                                                  '  		   , ; //X6_DSCENG
			'data do vencimento do titulo do imposto ISS.		  '		    	, ; //X6_DESC1			
			'                                                  '				, ; //X6_DSCSPA1
			'                                                  '				, ; //X6_DSCENG1
			'                                                  '				, ; //X6_DESC2
			'                                                  '				, ; //X6_DSCSPA2
			'                                                  '				, ; //X6_DSCENG2
			' '																		, ; //X6_CONTEUD
			' '																		, ; //X6_CONTSPA
			' '																		, ; //X6_CONTENG
			'S'																		, ; //X6_PROPRI
			'S'																		} ) //X6_PYME

	//Chamado TQIDF7 - 17/12/2014
	aAdd( aSX6, { ;
			SPACE(nTamFil)														, ; //X6_FIL
			'MV_CTBAGP'															, ; //X6_VAR
			'L'																		, ; //X6_TIPO
			'Define se os títulos do PCC são contabilizados    '         , ; //X6_DESCRIC
			'                                                    '			, ; //X6_DSCSPA
			'                                                    '  		, ; //X6_DSCENG
			'pelos seus aglutinados ou não (Default = .F.)	'				, ; //X6_DESC1
			'                                                  '				, ; //X6_DSCSPA1
			'                                                  '				, ; //X6_DSCENG1
			'												      '				, ; //X6_DESC2
			'                                                  '				, ; //X6_DSCSPA2
			'                                                  '				, ; //X6_DSCENG2
			'.F.'																	, ; //X6_CONTEUD
			'.F.'																	, ; //X6_CONTSPA
			'.F.'																	, ; //X6_CONTENG
			'S'																		, ; //X6_PROPRI
			'S'																		} ) //X6_PYME
						
EndIf

aAdd( aSX6, { ;
	SPACE(nTamFil)														, ; //X6_FIL
	'MV_NCCIR'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Cria ou não o título de adiantamento quando o       '         , ; //X6_DESCRIC
	'                                                    '			, ; //X6_DSCSPA
	'                                                    '  		, ; //X6_DSCENG
	'título retentor for menor que o imposto.          '				, ; //X6_DESC1
	'                                                  '				, ; //X6_DSCSPA1
	'                                                  '				, ; //X6_DSCENG1
	'(1=Cria;2=Não Cria)                               '				, ; //X6_DESC2
	'                                                  '				, ; //X6_DSCSPA2
	'                                                  '				, ; //X6_DSCENG2
	'2'																		, ; //X6_CONTEUD
	'2'																		, ; //X6_CONTSPA
	'2'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	Space(nTamFil)														, ; //X6_FIL
	'MV_F330TIT'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Indica se o sistema deve ignorar o registro do '				, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'arquivo de retorno do CNAB quando o IDCNAB está '				, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'vazio.'																, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME
	
aAdd( aSX6, { ;
	Space(nTamFil)														, ; //X6_FIL
	'MV_USAMEP'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Indica se a rotina Conciliador Sitef deve utilizar'				, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'a tabela MEP, para realizar a conciliação dos'				   , ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'arquivos SITEF. '													, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, {SPACE(nTamFil),'MV_FINACS','N','Aliquota CSLL Lucro Real','Alicuota CSLL Ganancia Real','CSLL Rate Real Profit','','','','','','','9','9','9','S','S'} )
aAdd( aSX6, {SPACE(nTamFil),'MV_FINAIRA','N','Aliquota IRPJ Adicional Lucro Real','Alicuota IRPJ Adicional Ganacia Real','IRPJ Rate Add Real Profit','','','','','','','10','10','10','S','S'} )
aAdd( aSX6, {SPACE(nTamFil),'MV_FINAIRN','N','Aliquota IRPJ Normal para o Lucro Real','Alicuota IRPJ Normal para la Ganancia Real','IRPJ Normal Rate for Real Profit','','','','','','','15','15','15','S','S'} )
aAdd( aSX6, {SPACE(nTamFil),'MV_FINNCS','C','Natureza para inclusao do titulo de apuracao','Modalidad para inclusion del titulo de calculo','Class to add calculation document','de CSLL','','from CSLL','','','','','','','',''} )
aAdd( aSX6, {SPACE(nTamFil),'MV_FINNIR','C','Natureza para inclusao do titulo de apuracao','Modalidad para inclusion del titulo de calculo','Class to add calculation document','de IRPJ','','from IRPJ','','','','','','','S','S'} )
aAdd( aSX6, {SPACE(nTamFil),'MV_FINPIR','N','Valor da parcela mensal isenta IRPJ Adicional','Valor de la cuota mensual exenta IRPJ Adicional','Value of monthly installment exempt IRPJ Add','Lucro Real','Ganancia Real','Real Profit','','','','20000','20000','20000','S','S'} )

aAdd( aSX6, {SPACE(nTamFil),'MV_FILINSS','L','Indica se no cálculo do INSS deve-se considerar as','Indica el cálculo de INSS debe considerar las ramas','Indicates the calculation of INSS must consider','filiais do sistema para calcular o valor limite','del sistema para calcular el valor de umbral','the system branches to calculate the threshold','para retenção(MV_LIMINSS)','para la retención','value for retention.','.F.','.F.','.F.','S','S'} )

aAdd( aSX6, { ;
	Space(nTamFil)														, ; //X6_FIL
	'MV_ITLBCPG'														, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Libera campos de juros, multa se possuir'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'integração TIN x PROTHEUS, para contas a pagar'				   , ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

If cPaisLoc == "BRA"
	aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_IMPTRAN'														, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Será gerado os impostos retidos na baixa.'						, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'1 = Filial de Origem (na transferência)'						   , ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'/ 2 = Filial de Destino  (na baixa) '								, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'1'																		, ; //X6_CONTEUD
		'1'																		, ; //X6_CONTSPA
		'1'																		, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME

	aAdd( aSX6, { ;
			Space(nTamFil)														, ; //X6_FIL
			'MV_INSTPAC'														, ; //X6_VAR
			'C'																		, ; //X6_TIPO
			'Define o tipo de cumulatividade '									, ; //X6_DESCRIC
			''																		, ; //X6_DSCSPA
			''																		, ; //X6_DSCENG
			'1 = Mensal ( Padrão ) / 2 = Ultimos 5 anos.'						   , ; //X6_DESC1
			''																		, ; //X6_DSCSPA1
			''																		, ; //X6_DSCENG1
			''																		, ; //X6_DESC2
			''																		, ; //X6_DSCSPA2
			''																		, ; //X6_DSCENG2
			'1'																		, ; //X6_CONTEUD
			'1'																		, ; //X6_CONTSPA
			'1'																		, ; //X6_CONTENG
			'S'																		, ; //X6_PROPRI
			'S'																		} ) //X6_PYME
EndIf

//Valor mínimo para PCC + IRRF para empresa pública
aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_VLMPUB'													    	, ; //X6_VAR
		'N'																	, ; //X6_TIPO
		'Valor mínimo a ser considerado'					 				, ; //X6_DESCRIC
		''																	, ; //X6_DSCSPA
		''																	, ; //X6_DSCENG
		'na soma do PCC e IRRF para dispensa'								, ; //X6_DESC1
		''																	, ; //X6_DSCSPA1
		''																	, ; //X6_DSCENG1
		'de retenção para Empresas Públicas. '								, ; //X6_DESC2
		''																	, ; //X6_DSCSPA2
		''																	, ; //X6_DSCENG2
		'10'																, ; //X6_CONTEUD
		'10'																, ; //X6_CONTSPA
		'10'																, ; //X6_CONTENG
		'S'																	, ; //X6_PROPRI
		'S'																	} ) //X6_PYME

If cPaisLoc == "BRA"
	aAdd( aSX6, { ;
			Space(nTamFil)														, ; //X6_FIL
			'MV_CRTVENC'												    	, ; //X6_VAR
			'C'																	, ; //X6_TIPO
			'Considera cadastro de '							 				, ; //X6_DESCRIC
			''																	, ; //X6_DSCSPA
			''																	, ; //X6_DSCENG
			'Vencimento x Cod. de Recolhimento.'								, ; //X6_DESC1
			''																	, ; //X6_DSCSPA1
			''																	, ; //X6_DSCENG1
			'1- Sim , 2 - Não '													, ; //X6_DESC2
			''																	, ; //X6_DSCSPA2
			''																	, ; //X6_DSCENG2
			'2'																	, ; //X6_CONTEUD
			'2'																	, ; //X6_CONTSPA
			'2'																	, ; //X6_CONTENG
			'S'																	, ; //X6_PROPRI
			'S'																	} ) //X6_PYME
EndIf
		
If cPaisLoc == "BRA"
	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_CNABIMP'															, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Permite a geração dos títulos de Pis,'									, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'Cofins,Csll e IR somente após baixa  '									, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'efetuada por leitura de arquivo CNAB.'									, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME
 
	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_CNBIMPG'															, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Permite a geração dos títulos de Pis,'									, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'Cofins,Csll e IR somente após baixa  '									, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'efetuada por leitura de arquivo CNAB.'									, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME
 
 	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_PAG2TIT'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Permite gerar PA quando no retorno do CNAB for '				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'constatado que o título já estava baixado ante- '				, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'riormente. 1 = Gera PA; 2 = Não gera PA. '						, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'2'																		, ; //X6_CONTEUD
		'2'																		, ; //X6_CONTSPA
		'2'																		, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME
		 
	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_GLOSA'																, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Permite que o pagamento parcial de um título CR'						, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'tenha os impostos PCC e IR gerados com base no'						, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'valor original do título.'												, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME

	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_PROPBX' 															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Ao baixar um título com impostos na emissão,'							, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'permite que o valor proporcial dos impostos seja' 			            , ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'descontado(1) ou descontado na ultima baixa(2)'						, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'2'	    																, ; //X6_CONTEUD
		'2'	    																, ; //X6_CONTSPA
		'2'	    																, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME
		
		aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_VL13137'													    	, ; //X6_VAR
		'N'																		, ; //X6_TIPO
		'Define o valor mínimo para retenção do'			 				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'Pis/Cofins/Csll de acordo com a Lei 13.137'						, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'10'																	, ; //X6_CONTEUD
		'10'																	, ; //X6_CONTSPA
		'10'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME
		
		aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_VCPCCP'													    	, ; //X6_VAR
		'N'																		, ; //X6_TIPO
		'Qual a data que será considerada para '			 				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'a cumulatividade do PCC na Emissão.'								, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'1=Emissao, 2=Venc.Real, 3=Dt Contab.'								, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'1'																		, ; //X6_CONTEUD
		'1'																		, ; //X6_CONTSPA
		'1'																		, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME
		
		aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_VCPCCR'													    	, ; //X6_VAR
		'N'																		, ; //X6_TIPO
		'Qual a data que será considerada para '			 				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'a cumulatividade do PCC na Emissão.'								, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'1=Emissao, 2=Venc.Real, 3=Dt Contab.'								, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'1'																		, ; //X6_CONTEUD
		'1'																		, ; //X6_CONTSPA
		'1'																		, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME
		
		
		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_NATRCM'													    		, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Indica a Natureza a ser considerada nas variações'						, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'cambiais de receitas financeiras da carteira'							, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'à receber no bloco F100.'												, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME

		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_NATDCM'													    		, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Indica a Natureza a ser considerada nas variações'						, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'cambiais de receitas financeiras da carteira'							, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'à pagar no bloco F100.'												, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_JURTIN'													    		, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'parâmetro para verificar se as informações de acré'					, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'scimo e decréscimo serão utilizadas para calcular '					, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'juros e multas                                    '					, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
		
		
		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_ACENTIN'												    		, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'permite que as entidades contabeil sejam descartad'					, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'as durante a integração com RM, se estiverem confi'					, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'iguradas como não aceite no plano de contas       '					, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME

		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_ATBOLCN'												    		, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Permite atualiza‡?o de titulo de integra‡?o classi'					, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		's no momento da remessa CNAB'											, ;	//X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
	
	// Legislação (cód. TTUHPV) - 07/04/16  
		aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_APLIMUNE'		     									    		, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Indica se determinada aplicação está IMUNE de IR e'				, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'IOF. Opção 1 - Não Imune; 2 - IMUNE; 3 - Pergunta '				, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'se aplicação Imune ou não.                        '				, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'1'               													, ; //X6_CONTEUD
		'1' 																	, ; //X6_CONTSPA
		'1' 																	, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
	
	// Legislação 11.033 (cód. do chamado TTXGEO)  
	aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_L11033'															, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Calcula o valor do IRF para operações'									, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'de empréstimo mútuo, tal como nos'									, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'rendimentos de aplicações.'										, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME
 	
EndIf


aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_RESETIMP'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Controla o reset da configuração da impressora'	              		, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'na alteração do formato de impressão do relatório finr480 '			, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'1 Retrato, 2 Paisagem, 3 Não selecionado.'								, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'3'																	  	, ; //X6_CONTEUD
		'3'																	   	, ; //X6_CONTSPA
		'3'																	   	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME
		
aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_SDACRVL'															, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Exibe o valor do saldo do acrescimo somado ao '	              		, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'valor liquido na tela de baixa(valor informativo não alte'			, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'ra calculo).'															, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	  	, ; //X6_CONTEUD
		'.F.'																	   	, ; //X6_CONTSPA
		'.F.'																	   	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
		Space(nTamFil)														, ; //X6_FIL
		'MV_CTBZFIL'															, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Permite a utilizacao do dampo filial origem na'					, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'contabilizacao de tabelas compartilhadas.'						, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																  	, ; //X6_CONTEUD
		'.F.'																   	, ; //X6_CONTSPA
		'.F.'																   	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME

// CNAB Segmento J52 - 09/06/2017
aAdd( aSX6, { ;
		Space(nTamFil)															, ; //X6_FIL
		'MV_PAGJ52'																, ; //X6_VAR
		'N'																		, ; //X6_TIPO
		'Determina valor limite estabelecido pelo Banco '						, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'Central cujo o valor do pagamento seja igual ou '						, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		'superior para geracao do registro detalhe J-52 '						, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'250000'															  	, ; //X6_CONTEUD
		'250000'															   	, ; //X6_CONTSPA
		'250000'															   	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'S'																		} ) //X6_PYME

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For nI:= 1 To Len(aSX6)
	If !Empty(aSX6[nI][2])
		If !dbSeek(aSX6[nI,1]+aSX6[nI,2])
			lSX6	:= .T.
			If !(aSX6[nI,2]$cAlias)
				cAlias += aSX6[nI,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For nJ:=1 To Len(aSX6[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX6[nI,nJ])
				EndIf
			Next nJ
			
			dbCommit()
			MsUnLock()
			IncProc(STR0093) // //"Atualizando Parametros..."
		EndIf
	EndIf
Next nI
//colocado validaao nos parametros MV_ISS,MV_IRF,MV_INSS para que o mesmo retorne caracter na macro execução
If SX6->(dbSeek(SPACE(nTamFil)+"MV_ISS")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'Iif(FindFunction("ValParFin"), ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG), .T.)'
	SX6->(MsUnlock())
Endif

If SX6->(dbSeek(SPACE(nTamFil)+"MV_IRF")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'Iif(FindFunction("ValParFin"), ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG), .T.)'
	SX6->(MsUnlock())
Endif

If SX6->(dbSeek(SPACE(nTamFil)+"MV_INSS")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'Iif(FindFunction("ValParFin"), ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG), .T.)'
	SX6->(MsUnlock())
Endif

If lSX6
	FinGrvTxt( CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF )
EndIf

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

FinGrvTxt( "Inicio da Atualizacao" + " SX7" + CRLF + CRLF)

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

dbSelectArea("SX7")
dbSetOrder(1) 
If cPaisLoc == "BRA"
	If !MsSeek("ED_CGE    001")
		If aScan(aSx7, {|x| AllTrim(x[1]) == "ED_CGE"}) == 0
			Aadd(aSX7,{"ED_CGE ","001","CGE->CGE_COD"  ,"ED_CDRECA","P","N","",0,"","S",""})
		EndIf
	EndIf
	If !MsSeek("ED_CGG    001")
		If aScan(aSx7, {|x| AllTrim(x[1]) == "ED_CGG"}) == 0
			Aadd(aSX7,{"ED_CGG ","001","CGG->CGG_COD"  ,"ED_CDDEDA","P","N","",0,"","S",""})
		EndIf
	EndIf
	 If !MsSeek("FIM_CDISSM001")
		If aScan(aSx7, {|x| AllTrim(x[1]) == "FIM_CDISSM"}) == 0
			Aadd(aSX7,{"FIM_CDISSM","001",'POSICIONE("SX5",1,xFilial("SX5")+"60"+PADR(M->FIM_CDISSM,6),"X5_DESCRI")',"FIM_DESCRI","P","N","",0,"","S",""})
		EndIf
	EndIf
	If !MsSeek("A3_GERASE2004")
		If aScan(aSx7, {|x| AllTrim(x[1]) == "A3_GERASE2"}) == 0
			Aadd(aSX7,{"A3_GERASE2","004","space(Len (SA3->A3_CODISS))","A3_CODISS","P","N","",0,"","S",'M->A3_GERASE2<>"S"'})
		EndIf
	EndIf
	If DbSeek("ED_TABCCZ 001")
		RecLock("SX7",.F.)
		Replace X7_CDOMIN With "ED_CODCCZ"
		MsUnLock()
	EndIf
EndIf

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For nI:= 1 To Len(aSX7)
	If !Empty(aSX7[nI][1])
		If !dbSeek(aSX7[nI,1]+aSX7[nI,2])
			lSX7 := .T.
			If !(aSX7[nI,1]$cAlias)
				cAlias += aSX7[nI,1]+"/"
			EndIf
			RecLock("SX7",.T.)
			
			For nJ:=1 To Len(aSX7[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
				EndIf
			Next nJ
			
			dbCommit()
			MsUnLock()
			IncProc(STR0095) // //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSXA º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

FinGrvTxt( "Inicio da Atualizacao" + " SXA" + CRLF + CRLF)//"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela FR4
//
aAdd( aSXA, {'FR4','1','Configuração','Configuracion','Configuration','S'} )
aAdd( aSXA, {'FR4','2','Base de Cálculo','Base de Calculo','Calculation Base','S'} )
aAdd( aSXA, {'FR4','3','IRPJ','IRPJ','IRPJ','S'} )
aAdd( aSXA, {'FR4','4','CSLL','CSLL','CSLL','S'} )
aAdd( aSXA, {'FR4','5','Informações Financeiras','Informaciones Financieras','Financial Information','S'} )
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

		FinGrvTxt( STR0069 + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF)//"Foi incluída a pasta "

		oProcess:IncRegua2( STR0070 )//"Atualizando Arquivos (SXA)..."

	EndIf

Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSXB º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSXB   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

FinGrvTxt( "Inicio da Atualizacao" + " SXB" + CRLF + CRLF)

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//--------------------------------------------------------------
// Atualizando dicionário
//--------------------------------------------------------------
aAdd( aSXB, {'FR4','1','01','DB','Apuracao IRPJ/CSLL','Apuracao IRPJ/CSLL','Apuracao IRPJ/CSLL','FR4'} )
aAdd( aSXB, {'FR4','2','01','01','Codigo','Codigo','Code',''} )
aAdd( aSXB, {'FR4','4','01','01','Filial','Sucursal','Branch','FR4_FILIAL'} )
aAdd( aSXB, {'FR4','4','01','02','Codigo','Codigo','Code','FR4_CODAPU'} )
aAdd( aSXB, {'FR4','4','01','03','Descricao','Descripcion','Description','FR4_DESC'} )
aAdd( aSXB, {'FR4','4','01','04','Tipo','Tipo','Type','FR4_TIPAPU'} )
aAdd( aSXB, {'FR4','4','01','05','Data Inicial','Fch Inicial','Start Date','FR4_DTINI'} )
aAdd( aSXB, {'FR4','4','01','06','Data Final','Fecha Final','Data Final','FR4_DTFIM'} )
aAdd( aSXB, {'FR4','5','01','','','','','FR4->FR4_CODAPU'} )

oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )



For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				FinGrvTxt( "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF)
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

			// Verifica todos os campos
			For nJ := 1 To Len( aSXB[nI] )

				// Se o campo estiver diferente da estrutura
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
							FinGrvTxt( "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF)
						EndIf
					EndIf
				EndIf
			Next
		EndIf
	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padroes (SXB)..." )

Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSX5 º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX5   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX5( cTexto )
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

FinGrvTxt( "Inicio Atualizacao SX5" + CRLF + CRLF)

//--------------------------------------------------------------
//Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//--------------------------------------------------------------
// Atualizando dicionário
//--------------------------------------------------------------
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( "Atualizando tabelas..." )

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		FinGrvTxt( "Item da tabela criado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF)
		RecLock( "SX5", .T. )
	Else
		FinGrvTxt( "Item da tabela alterado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF)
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

FinGrvTxt( CRLF + "Final da Atualizacao" + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSX5 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSX1 º Autor ³ TOTVS Protheus     º Data ³ 10/07/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX1           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cPerg240	:= PadR("F240BR",Len(SX1->X1_GRUPO))

FinGrvTxt( "Inicio Atualizacao " + cAlias + CRLF + CRLF)

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }


// Perguntas FIN130
aAdd(aSx1, {"FIN130    ","43","Considera Titulos Excluidos?","?Considere Título Excluidos?","Consider Title Excluded?",;
			"MV_CHX","N",1,0,2,"C","",;
			"mv_par43","Sim","Si","Yes","",;
			"","Nao","No","No","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","S","",""})
Aadd( aHelpPor, "Seleciona a opção (Sim) para que" )
Aadd( aHelpPor, "seja considerado na posição financeira os ")
Aadd( aHelpPor, " títulos excluídos conforme DataBase. " )
Aadd( aHelpPor, "Seleciona a opção (Não) será " )
Aadd( aHelpPor, "considerado na posição financeira os ")
Aadd( aHelpPor, "títulos que não foram deletados conforme DataBase. " )
Aadd( aHelpSpa, "Seleccione opción sino ser considerados" )
Aadd( aHelpSpa, "valores excluidos de acuerdo a DataBase" )
Aadd( aHelpEng, "Select option but to be considered  " )
Aadd( aHelpEng, "securities excluded as DateBase .  " )
PutHelp("P.FIN13043.",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Pergunte FINR150
			
aAdd(aSx1, {"FIN150    ","37","Considera Titulos Excluidos?","?Considere Título Excluidos?","Consider Title Excluded?",;
			"MV_CHX","N",1,0,2,"C","",;
			"mv_par37","Sim","Si","Yes","",;
			"","Nao","No","No","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","S","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Seleciona a opção (Sim) para que" )
Aadd( aHelpPor, "seja considerado na posição financeira os títulos")
Aadd( aHelpPor, "excluídos conforme DataBase." )
Aadd( aHelpPor, " Seleciona a opção (Não) será " )
Aadd( aHelpPor, "considerado na posição financeira os ")
Aadd( aHelpPor, "títulos que não foram deletados conforme DataBase. " )
Aadd( aHelpSpa, "Seleccione opción sino ser considerados" )
Aadd( aHelpSpa, "valores excluidos de acuerdo a DataBase" )
Aadd( aHelpEng, "Select option but to be considered  " )
Aadd( aHelpEng, "securities excluded as DateBase .  " )
PutHelp("P.FIN15037.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"FIN150    ", "38", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?",;
			"mv_chW","N",1,0,2,"C","",;
			"mv_par38","Sim","Si ","Yes","",;
			"","Nao","No","No","",;
			"","","","","","","","","","","","","","","",;
			"","","S","",""})
			
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor, "Escolha Sim se deseja selecionar as filiais. " )
Aadd( aHelpPor, "Esta pergunta somente terá efeito em" )
Aadd( aHelpPor, "ambiente TOTVSDBACCESS (TOPCONNECT) / " )
Aadd( aHelpPor, "TReport." )			
Aadd( aHelpEng, "Enter Yes if you want to select the branches." )
Aadd( aHelpEng, "This question affects TOTVSDBACCESS" )
Aadd( aHelpEng, "(TOPCONNECT) / TReport environment only." )
Aadd( aHelpSpa, "La opción Sí, permite seleccionar las sucursales." )
Aadd( aHelpSpa, "Esta pregunta solo tendra efecto en el " )
Aadd( aHelpSpa, "entorno TOTVSDBACCESS (TOPCONNECT) / " )
Aadd( aHelpSpa, "TReport." )
PutSX1Help("P.FIN15038.",aHelpPor,aHelpEng,aHelpSpa,.T.)
			

aAdd(aSx1, {"AFI381","01","Da Data ?","","",;
			"MV_CH1","D",8,0,0,"G","",;
			"mv_par01","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
			
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, " Informe a data inicial do intervalo ")
Aadd( aHelpPor, " de datas a ser considerado processo ")
Aadd( aHelpPor, " de aglutinação de impostos.   " )
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38101.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"AFI381","02","Ate Data ?","","",;
			"MV_CH2","D",8,0,0,"G","",;
			"mv_par02","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, " Informe a data final do intervalo ")
Aadd( aHelpPor, " de datas a ser considerado processo ")
Aadd( aHelpPor, " de aglutinação de impostos.   " )
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38102.",aHelpPor,aHelpEng,aHelpSpa,.T.)

			
aAdd(aSx1, {"AFI381","03","Filial De ?","","",;
			"MV_CH3","C",8,0,0,"G","",;
			"mv_par03","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"XM0","S","033","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe filial inicial do intervalo ")
Aadd( aHelpPor, " de filiais a ser considerado no ")
Aadd( aHelpPor, "processo de aglutinação de impostos.")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38103.",aHelpPor,aHelpEng,aHelpSpa,.T.)


aAdd(aSx1, {"AFI381","04","Filial Ate ?","","",;
			"MV_CH4","C",8,0,0,"G","",;
			"mv_par04","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"XM0","S","033","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe filial inicial do intervalo ")
Aadd( aHelpPor, " de filiais a ser considerado no ")
Aadd( aHelpPor, "processo de aglutinação de impostos.")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38104.",aHelpPor,aHelpEng,aHelpSpa,.T.)


aAdd(aSx1, {"AFI381","05","Modo Retencao ?","","","MV_CH5","C",;
			1,0,1,"C","","mv_par05","Emissão",;
			"","","","","Baixa","","",;
			"","","Vencimento Real","","","","",;
			"","","","","","","",;
			"","","","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Selecione o modo de retenção.  ")
Aadd( aHelpPor, "Emissão - Data de emissão")
Aadd( aHelpPor, "Baixa - Data de baixa")
Aadd( aHelpPor, "Emissão Vcto Real- Data do vencimento")
Aadd( aHelpPor, "real (Emissão)")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38105.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"AFI381","06","Seleciona Filiais ?","","",;
			"MV_CH6","N",1,0,1,"C","",;
			"mv_par06","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Escolha Sim se deseja selecionar as ")
Aadd( aHelpPor, "filiais. Esta pergunta somente terá ")
Aadd( aHelpPor, "efeito em ambiente TOTVSDBACCESS ")
Aadd( aHelpPor, " (TOPCONNECT)   ")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38106.",aHelpPor,aHelpEng,aHelpSpa,.T.)

			
aAdd(aSx1, {"AFI381","07","Mostra Lanc Contab ?","","",;
			"MV_CH7","N",1,0,1,"C","",;
			"mv_par07","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indica se o lançamento contábil ")
Aadd( aHelpPor, "deve ser exibido quando a ")
Aadd( aHelpPor, "contabilização for on-line. ")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38107.",aHelpPor,aHelpEng,aHelpSpa,.T.)

			
aAdd(aSx1, {"AFI381","08","Aglut Lancamentos ?","","",;
			"MV_CH8","N",1,0,1,"C","",;
			"mv_par08","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indica se os lançamentos contábeis")
Aadd( aHelpPor, " devem ser aglutinados em uma linha ")
Aadd( aHelpPor, " caso as contas, centros de custos, ")
Aadd( aHelpPor, " item e classe de valor sejam iguais ")
Aadd( aHelpPor, " nos lançamentos efetuados.")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38108.",aHelpPor,aHelpEng,aHelpSpa,.T.)


aAdd(aSx1, {"AFI381","09","Contabiliza On Line ?","","",;
			"MV_CH9","N",1,0,1,"C","",;
			"mv_par09","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indica se a contabilização será on-line,")
Aadd( aHelpPor, " ou seja no momento da efetivação da ")
Aadd( aHelpPor, "transação, um a um, ou se será contabilizado")
Aadd( aHelpPor, " off-line onde todos os lançamentos não efetuados")
Aadd( aHelpPor, " on-line são contabilizados em um processo em lote. ")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38109.",aHelpPor,aHelpEng,aHelpSpa,.T.)
			
aAdd(aSx1, {"AFI381","10","Gerar Titulos na Filial ?","","",;
			"MV_CHA","C",8,0,1,"G","FA381FIL()",;
			"mv_par10","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"XM0","S","033","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe a filial na qual serão gerados ")
Aadd( aHelpPor, "os titulos de impostos resultantes do")
Aadd( aHelpPor, " processo de aglutinação de impostos.")
Aadd( aHelpPor, " Se o arquivo de C.Pagar (SE2) for compartilhado,")
Aadd( aHelpPor, "deixe vazio este parâmetro.")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38110.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"AFI381","11","Emite relatorio ?","","",;
			"MV_CHB","N",1,0,1,"C","",;
			"mv_par11","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se deixa gerar o relatório")
Aadd( aHelpPor, " no final do processo. ")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.AFI38111.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"FIN355","09","Seleciona Filiais ?","","",;
			"MV_CH9","N",1,0,1,"C","",;
			"mv_par09","Sim","","","",;
			"","Não","","","",;
			"","","","","",;
			"","","","","",;
			"","","","","",;
			"","S","","",""})
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Escolha Sim se deseja selecionar as ")
Aadd( aHelpPor, "filiais. Esta pergunta somente terá ")
Aadd( aHelpPor, "efeito em ambiente TOTVSDBACCESS ")
Aadd( aHelpPor, " (TOPCONNECT)   ")
Aadd( aHelpSpa, " " )
Aadd( aHelpEng, " " )
PutHelp("P.FIN35509.",aHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd(aSx1, {"MTA530","01","gerar pela ?","¿Generar por la ?","Generate by ?",;
			"MV_CH1","N",1,0,1,"C","",;
			"mv_par09","Emissão","Emision","Issuing","",;
			"","Baixa","Baja","Posting","",;
			"","Todos","Todos","All","",;
			"","Manual","Manual","Manual","",;
			"","","","","",;
			"","S","","",""})

//Perguntes FINA240/241
If SX1->(dbSeek(cPerg240+"08"))
	If Alltrim(SX1->X1_PERGUNT) <> Alltrim("Seleciona Filiais?")
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		SX1->(MsUnLock())
		
		If SX1->(dbSeek(cPerg240+"09"))
		   RecLock("SX1",.F.)
		   SX1->(dbDelete())
		   SX1->(MsUnLock())
		EndIf                        
		If SX1->(dbSeek(cPerg240+"10"))
			RecLock("SX1",.F.)
			SX1->(dbDelete())
			SX1->(MsUnLock())
		EndIf    
		If SX1->(dbSeek(cPerg240+"11")) .And. Alltrim(SX1->X1_PERGUNT) == Alltrim("Seleciona Filiais?")
			RecLock("SX1",.F.)
			SX1->(dbDelete())
			SX1->(MsUnLock())
		EndIf
		Aadd(aSx1,{ "F240BR","08","Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","mv_ch8","C",;
		1,0,2,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","",""})
		aHelpPor:={}
		aHelpSpa:={}
		aHelpEng:={}
		Aadd(aHelpPor,"Escolha Sim se deseja selecionar ")
		Aadd(aHelpPor,"as filiais. Esta pergunta somente") 
		Aadd(aHelpPor,"terá efeito em ambiente          ")
		Aadd(aHelpPor," TOPCONNECT / TOTVSDBACCESS.     ")		
		Aadd(aHelpEng,"Enter Yes if you want to select  ")
		Aadd(aHelpEng,"the branches. This question      ")
		Aadd(aHelpEng,"affects TOPCONNECT /TOTVSDBACCESS")
		Aadd(aHelpEng," environment only.")
		Aadd(aHelpSpa,"La opción Sí, permite seleccionar")
		Aadd(aHelpSpa,"las sucursales. Esta pregunta    ")
		Aadd(aHelpSpa,"solo tendra efecto en el entorno ")
		Aadd(aHelpSpa,"TOPCONNECT / TOTVSDBACCESS.")		
		PutSX1Help("P.F240BR08.",aHelpPor,aHelpEng,aHelpSpa)
	EndIf
	
	If SX1->(dbSeek(cPerg240+"09")) .And. Alltrim(SX1->X1_PERGUNT) == Alltrim("Data Agend. Ate")
		RecLock("SX1",.F.)
		SX1->(dbDelete())
		SX1->(MsUnLock())
	EndIf			
	Aadd(aSx1,{ "F240BR",  '09','Considera Agendamento','Considera Agendamiento?','Considerate Schedule?','mv_ch9','C',;
	01 ,0,2,'C','','mv_par09','Sim','Si','Yes','','' ,'Nao','No','No','' ,'','','','','','','','','','','','','',''})
	aHelpPor:={}
	aHelpSpa:={}
	aHelpEng:={}
	Aadd(aHelpPor,'Se considera agendamento, sistema ')
	Aadd(aHelpPor,'exibe os titulos definido no      ')
	Aadd(aHelpPor,'intervalo de agendamento, caso    ')
	Aadd(aHelpPor,'não, considera o intervalo da     ')
	Aadd(aHelpPor,'data de vencimento.               ')
	Aadd(aHelpSpa,'Si considera agendamiento, el     ')
	Aadd(aHelpSpa,'sistema presenta los titulos      ')
	Aadd(aHelpSpa,'solamente del rango de fecha de   ')            
	Aadd(aHelpSpa,'agendamiento, si no, presente del ')
	Aadd(aHelpSpa,' rango de fecha de vencimiento.   ')	
	Aadd(aHelpEng,'If considerate schedule, the system')
	Aadd(aHelpEng,'show recepiet only schedule date  ')
	Aadd(aHelpEng,'range, Ifnot show recepiet        ')
	Aadd(aHelpEng,'only payment date.                ')
	PutSX1Help("P.F240BR09.",aHelpPor, aHelpEng, aHelpSpa)
	
	Aadd(aSx1,{ "F240BR",  '10','Data Agend.De?'	      ,'Fecha Agend. De ?','Schedule Date From?','mv_cha','D',;
	08 ,0,0,'G','','mv_par10','','','','','' ,'','','','01/01/08' ,'','','','','','','','','','','','','',''})
	aHelpPor:={}
	aHelpSpa:={}
	aHelpEng:={}
	Aadd(aHelpPor,'Preencher a data de agendamento     ')
	Aadd(aHelpPor,'inicial se considera agendamento.   ')
	Aadd(aHelpSpa,'Llenar la fecha de agendamiento     ')
	Aadd(aHelpSpa,'inicial si opto por considera       ')
	Aadd(aHelpSpa,'agendamiento.                       ')            
	Aadd(aHelpEng,'Fill the schedule start date if the ')
	Aadd(aHelpEng,'choice equal considerate schedule.  ')
	PutSX1Help("P.F240BR10.",aHelpPor, aHelpEng, aHelpSpa)	
	
	Aadd(aSx1,{ "F240BR",  '11','Data Agend.Ate?' 		  ,'Fecha Agend. Ate?','Schedule Date To?'	,'mv_chb','D',;
	08 ,0,0,'G','','mv_par11','','','','','' ,'','','','30/12/99' ,'','','','','','','','','','','','','',''})	
	aHelpPor:={}
	aHelpSpa:={}
	aHelpEng:={}
	Aadd(aHelpPor,'Preencher a data de agendamento     ')
	Aadd(aHelpPor,'final se considera agendamento.     ')
	Aadd(aHelpSpa,'Llenar la fecha de agendamiento     ')
	Aadd(aHelpSpa,'final si opto por considera         ')
	Aadd(aHelpSpa,'agendamiento                        ')
	Aadd(aHelpEng,'Fill the schedule final date if the ')
	Aadd(aHelpEng,'choice equal considerate schedule.  ')
	PutSX1Help("P.F240BR11.",aHelpPor, aHelpEng, aHelpSpa)			
EndIf
			
//Processamento Minha casa Minha Vida FINA915
If cPaisLoc == "BRA"  
				//"X1_GRUPO"	,"X1_ORDEM" ,"X1_PERGUNT"				,"X1_PERSPA"						,"X1_PERENG" 				,"X1_VARIAVL"	,"X1_TIPO"  ,"X1_TAMANHO"	,"X1_DECIMAL"	,"X1_PRESEL"	,"X1_GSC"	,"X1_VALID"	,"X1_VAR01"	,"X1_DEF01"	   		,"X1_DEFSPA1"			,"X1_DEFENG1"	,"X1_CNT01"	,"X1_VAR02"	,"X1_DEF02"				,"X1_DEFSPA2"					,"X1_DEFENG2"			,"X1_CNT02"  	,"X1_VAR03" ,"X1_DEF03" ,"X1_DEFSPA3"	,"X1_DEFENG3"	,"X1_CNT03"	,"X1_VAR04"	,"X1_DEF04"	,"X1_DEFSPA4"	,"X1_DEFENG4"	,"X1_CNT04"	,"X1_VAR05"	,"X1_DEF05"	,"X1_DEFSPA5"	,"X1_DEFENG5"	,"X1_CNT05"	,"X1_F3","X1_GRPSXG"	,"X1_PYME"	,"X1_HELP" 				,"X1_PICTURE"
	aAdd( aSx1, {'FINA915'	,'01'		  , 'Filial de ?'				,'?De sucursal ?'					,'Branch from ?'			,'MV_CH1'		,'C'		 ,8 				,0				 ,0				,'G'		,""				,	"MV_PAR01"	,	""					,	""					,		""		,	""		 	,	""			,		""					,	""							,	""					,		""		,""			 ,		""		,""				,	""		 	,""				,	""			,	""			,	""			,	""			,	""			,	""			,""				,	""			,	""			,	""			,'SM0_01',	""			,	"033"		,'.FINA91501.'			,''} )
	aAdd( aSx1, {'FINA915','02','Filial até ?'	,'?A sucursal ?'		,'Branch to ?'  	,'MV_CH2','C',8 ,0,0,'G',"","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","",'SM0_01',"","033",'.FINA91502.',''} )
	aAdd( aSx1, {'FINA915','03','Data de ?'		,'?De fecha ?'		,'Date de ?'	  	,'MV_CH3','D',8 ,0,0,'G',"","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","",""		  ,"","",'.FINA91503.',''} )
	aAdd( aSx1, {'FINA915','04','Data até ?'		,'?A fecha ?'			,'Date to ?'	  	,'MV_CH4','D',8 ,0,0,'G',"","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","",""		  ,"","",'.FINA91504.',''} )
	aAdd( aSx1, {'FINA915','05','Tolerancia FIN ?','?Tolerancia FIN ?'	,'Tolerance FIN ?','MV_CH5','N',14,2,0,'G',"","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","",""		  ,"","",'.FINA91505.','@E 99,999,999,999.99'} )
	aAdd( aSx1, {'FINA915','06','Tolerancia dias ?','?Tolerancia dias ?','Tolerance days ?','MV_CH6','N',1,0,0,'G',"","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","",""		  ,"","",'.FINA91506.','9'} )
	aAdd( aSx1, {'FINA915','07','Imprime Relatório ?','?Imprime informe ?','Prints Report ?','MV_CH7','C',1,0,2,'C',"","MV_PAR07","1=Sim","1=Si","1=Yes","1","","2=Não","2=No","2=No","","","","","","","","","","","","","","","","","","","","",'.FINA91507.',''} )
	aAdd( aSx1, {'FINA915','08','Banco ?','?Banco ?','Bank ?','MV_CH8','C',3,0,0,'G',"","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","",'SA6',"","007",'.FINA91508.',''} )
	aAdd( aSx1, {'FINA915','09','Agencia ?','?Agencia ?','Branch ?','MV_CH9','C',5,0,0,'G',"","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","","","008",'.FINA91509.',''} )
	aAdd( aSx1, {'FINA915','10','Conta ?','?Cuenta ?','Account ?','MV_CHA','C',10,0,0,'G',"","MV_PAR10","","","","","","","","","","","","","","","","","","","","","","","","","","","009",'.FINA91510.',''} )
	
	aAdd( aSx1, {'FINR915','01','Filial de ?','?De sucursal ?','Branch from ?','MV_CH1','C',8,0,0,'G',"","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","",'SM0_01',"","033",'.FINR91501.',''} )
	aAdd( aSx1, {'FINR915','02','Filial até ?','?A sucursal ?','Branch to ?','MV_CH2','C',8,0,0,'G',"","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","",'SM0_01',"","033",'.FINR91502.',''} )
	aAdd( aSx1, {'FINR915','03','Data de ?','?De fecha ?','Date de ?','MV_CH3','D',8,0,0,'G',"","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","",'.FINR91503.',''} )
	aAdd( aSx1, {'FINR915','04','Data até ?','?A fecha ?','Date to ?','MV_CH4','D',8,0,0,'G',"","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","",'.FINR91504.',''} )
	aAdd( aSx1, {'FINR915','05','Considera Movimento ?','?Considera Movimiento ?','Considers Transaction ?','MV_CH5','C',1,0,1,'C',"","MV_PAR05",'1=Todos','1=Todos','1=All',"","",'2=Aguard Proc','2=Espera Proc','2=Waiting Pro',"","",'3=Processados','3=Procesados','3=Processed',"","",'4=Falha Proc','4=Falla Proc','4=Failure Pro',"","","","","","","","","",'.FINR91505.',''} )
	
	aHelpPor := {"informe neste campo a filial"," inicial do intervalo de filiais ","a serem consideradas no processamento."}
	aHelpSpa := {"informe en este campo la sucursal "," inicial del intervalo de sucursales ","que se consideraran en el procesamiento."}
	aHelpEng := {"enter in this field the initial ","branch branches interval to be ","considered in processing."}
	PutSX1Help("P.FINA91501.",aHelpPor,aHelpEng,aHelpSpa)	

	aHelpPor := {"informe neste campo a filial final ","do intervalo de filiais a serem consideradas ","no processamento."}
	aHelpSpa := {"informe en este campo la sucursal final ","del intervalo de sucursales que se consideraran ","en el procesamiento."}
	aHelpEng := {"enter in this field the final branch"," branches interval to be considered "," in processing."}
	PutSX1Help("P.FINA91502.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe data inicial do ","intervalo de datas das parcelas a serem"," considerados no processamento."}
	aHelpSpa := {"Informe la fecha inicial"," del intervalo de fechas de las cuotas que ","se consideraran en el procesamiento."}
	aHelpEng := {"Enter start date of the ","installments date range to be considered ","in processing."}
	PutSX1Help("P.FINA91503.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe data final do intervalo ","de datas das parcelas a serem ","considerados no processamento."}
	aHelpSpa := {"Informe la fecha final del intervalo"," de fechas de las cuotas que se consideraran ","en el procesamiento."}
	aHelpEng := {"Enter end date of the"," installments date range to be ","considered in processing."}
	PutSX1Help("P.FINA91504.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Tolerancia em valores para"," comparativo da valor da parcela"," com o valor do titulo."}
	aHelpSpa := {"Tolerancia en valores para ","comparar el valor de la cuota con"," el valor del titulo."}
	aHelpEng := {"Tolerance values in ","comparison to the portion of the value ","with the value of the title."}
	PutSX1Help("P.FINA91505.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Tolerancia em dias para ","comparativo da data da parcela ","com a data de vencimento do titulo."}
	aHelpSpa := {"Tolerancia en dias para ","comparr la fecha de la cuota con la fecha"," de vencimiento del titulo."}
	aHelpEng := {"Tolerance in days for ","comparative date of the parcel with ","the title due date."}
	PutSX1Help("P.FINA91506.",aHelpPor,aHelpEng,aHelpSpa)	

	aHelpPor := {"Imprime o relatório FINR915 "," – Relatório de Processamento sim ou não."}
	aHelpSpa := {"Imprime el informe FINR915 "," – Informe de procesamiento si o no."}
	aHelpEng := {"Prints FINR915 report ","- Processing Report yes or no."}
	PutSX1Help("P.FINA91507.",aHelpPor,aHelpEng,aHelpSpa)	

	aHelpPor := {"Informe o banco para a ","baixa dos títulos."}
	aHelpSpa := {"Informe el banco para dar ","baja a los titulos."}
	aHelpEng := {"Tell the bank to lower ","the securities."}
	PutSX1Help("P.FINA91508.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe o agencia para a ","baixa dos títulos."}
	aHelpSpa := {"Informe la agencia para la ","baja de los titulos."}
	aHelpEng := {"Tell the agency for the low"," of the securities."}
	PutSX1Help("P.FINA91509.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe o conta para ","a baixa dos títulos."}
	aHelpSpa := {"Informe la cuenta para ","la baja de los titulos."}
	aHelpEng := {"Enter the account for the"," fall in securities."}
	PutSX1Help("P.FINA91510.",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor := {"informe neste campo a filial ","inicial do intervalo de filiais a serem ","consideradas na emissão do relatório."}
	aHelpSpa := {"informe en este campo la sucursal ","inicial del intervalo de sucursales que se ","consideraran en la emision del informe."}
	aHelpEng := {"enter in this field the initial ","branch branches interval to be considered in ","the report is issued."}
	PutSX1Help("P.FINR91501.",aHelpPor,aHelpEng,aHelpSpa)	

	aHelpPor := {"informe neste campo a filial ","final do intervalo de filiais a serem consideradas ","na emissão do relatório."}
	aHelpSpa := {"Informe en este campo la sucursal ","final del intervalo de sucursales que se consideraran ","en la emision del informe."}
	aHelpEng := {"report this final branch ","branches field interval to be ","considered in the report issued."}
	PutSX1Help("P.FINR91502.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe data inicial do intervalo"," de datas das parcelas a serem considerados"," na emissão do relatório."}
	aHelpSpa := {"Informe la fecha inicial del intervalo"," de fechas que se consideraran en la ","emision del informe."}
	aHelpEng := {"Enter start date of the date range ","of the installments to be considered ","in the report is issued."}
	PutSX1Help("P.FINR91503.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informe data final do intervalo"," de datas das parcelas a serem considerados"," na emissão do relatório."}
	aHelpSpa := {"Informe la fecha final del intervalo"," de fechas de las cuotas que se consideraran ","en la emision del informe."}
	aHelpEng := {"Enter end date of the date range of ","the installments to be considered in ","the report is issued."}
	PutSX1Help("P.FINR91504.",aHelpPor,aHelpEng,aHelpSpa)	
	
	aHelpPor := {"Informar os movimentos a serem ","considerados: Todos, Aguardando Processamento,"," Processados, Falha de Processamento."}
	aHelpSpa := {"Informe los movimientos que se ","consideraran: Todos, Esperando Procesamiento,"," Procesados, Falla de procesamiento."}
	aHelpEng := {"Report movements to consider: ","Everyone Waiting Processing, ","Processed, Processing failed."}
	PutSX1Help("P.FINR91505.",aHelpPor,aHelpEng,aHelpSpa)	
	

	aAdd( aSX1, {'FINA027','01','Fornecedor ?','¿Proveedor ?','Supplier ?','MV_CH1','C',6,0,0,'G','FA027VLD(1)','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','FOR','','001','.FINA02701.','',''} )
	aAdd( aSX1, {'FINA027','02','Loja ?','¿Tienda ?','Store ?','MV_CH2','C',2,0,0,'G','FA027VLD(2)','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','002','.FINA02702.','',''} )
	aAdd( aSX1, {'FINA027','03','Ano ?','¿Ano ?','Year ?','MV_CH3','N',4,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02703.','@E 9999',''} )
	aAdd( aSX1, {'FINA027','04','Mês Inicial ?','¿Mes inicial ?','Start Month ?','MV_CH4','N',2,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02704.','@E 99',''} )
	aAdd( aSX1, {'FINA027','05','Mês Final ?','¿Mes final ?','End Month ?','MV_CH5','N',2,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02705.','@E 99',''} )
	aAdd( aSX1, {'FINA027','06','Base INSS ?','¿Base INSS ?','INSS Base ?','MV_CH6','N',16,2,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02706.','@E 9,999,999,999,999.99',''} )
	aAdd( aSX1, {'FINA027','07','INSS ?','¿INSS ?','INSS ?','MV_CH7','N',16,2,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02707.','@E 9,999,999,999,999.99',''} )
	aAdd( aSX1, {'FINA027','08','Nome do Tomador ?','¿Nombre del tomador ?','Contractor Name ?','MV_CH8','C',20,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02708.','',''} )
	aAdd( aSX1, {'FINA027','09','Tipo Prestador ?','¿Tipo prestador ?','Provider Type ?','MV_CH9','N',1,0,1,'C','','MV_PAR09',"Fisica","Fisica","Natural Per",'','',"Juridica","Juridica","Legal",'','','','','','','','','','','','','','','','','','','','.FINA02709.','',''} )
	aAdd( aSX1, {'FINA027','10','CNPJ/CPF ?','¿RCPJ/RCPF ?','CNPJ/CPF ?','MV_CHA','C',14,0,0,'G','FA027VLD(10)','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','','','','.FINA02710.','',''} )
		
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o fornecedor para cadastrar' )
	aAdd( aHelpPor, 'uma retenção previa de INSS recorrente' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02701.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe a loja para cadastrar uma' )
	aAdd( aHelpPor, 'retenção previa de INSS recorrente.' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02702.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o ano para o cadastro das' )
	aAdd( aHelpPor, 'retenções previas de INSS' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02703.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o mês inicial para o cadastro' )
	aAdd( aHelpPor, 'das retenções previas de INSS' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02704.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o mês final para o cadastro' )
	aAdd( aHelpPor, 'das retenções previas de INSS' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02705.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe a base das retenções previas' )
	aAdd( aHelpPor, ' de INSS' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02706.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o valor de INSS das retenções' )
	aAdd( aHelpPor, 'previas.' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02707.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o nome do tomador de serviço' )
	aAdd( aHelpPor, 'responsável pela retenção.' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02708.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe se o tomador de serviço' )
	aAdd( aHelpPor, 'é pessoa física ou jurídica.' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02709.", aHelpPor, aHelpEng, aHelpSpa, .T. )
		
	aHelpPor := {}
	aAdd( aHelpPor, 'Informe o CNPJ/CPF do tomador ' )
	aAdd( aHelpPor, 'de serviço.' )
	aHelpEng := {}
	aHelpSpa := {}
	
	PutHelp( "P.FINA02710.", aHelpPor, aHelpEng, aHelpSpa, .T. )
	
Endif
			
//--------------------------------------------------------------
// Atualizando dicionário
//--------------------------------------------------------------
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		FinGrvTxt(  "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF)
		RecLock( "SX1", .T. )
	Else
		FinGrvTxt(  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF)
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSX1 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuSX9 º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX9 - Relacionament ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuSX9   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local aSX9Del	:= {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

FinGrvTxt( "Inicio da Atualizacao" + " SX9" + CRLF + CRLF)

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

aAdd(aSX9, {"SA2"			, "001"		, "FJW"		, "A2_COD+A2_LOJA", "FJW_FORNEC+FJW_LOJA", "S",; 
				 "1"		, "N" 			,""				, "S"		, "S" 				})
 
// Array de exclusao de relacionamentos
aAdd(aSX9Del, {/*1.dominio*/  	 "SA6",;
			   /*2.c. dominio*/  "SEF",;
			   /*3.condicao*/ 	 "AllTrim(X9_EXPDOM)=='A6_COD' .AND. AllTrim(X9_EXPCDOM)=='EF_PORTADO'"} )


//Inclui duas vezes o relacionamento da SF6, pois existem duas linhas na SX9 incorretas, e precisam ser deletadas.
aAdd(aSX9Del, {/*1.dominio*/  	 "SA6",;
			   /*2.c. dominio*/  "SF6",;
			   /*3.condicao*/ 	 "Alltrim(SX9->X9_EXPDOM) <> 'A6_COD+A6_AGENCIA+A6_NUMCON'"} )
			  
aAdd(aSX9Del, {/*1.dominio*/  	 "SA6",;
			   /*2.c. dominio*/  "SF6",;
			   /*3.condicao*/ 	 "Alltrim(SX9->X9_EXPDOM) <> 'A6_COD+A6_AGENCIA+A6_NUMCON'"} )			  
ProcRegua(Len(aSX9))

dbSelectArea("SX9")
dbSetOrder(2) //X9_CDOM+X9_DOM
For nI:= 1 To Len(aSX9)
	If !Empty(aSX9[nI][1])
		If !dbSeek(aSX9[nI,3]+aSX9[nI,1])
			If !(aSX9[nI,1]$cAlias)
				cAlias += aSX9[nI,1]+"/"
			EndIf
			RecLock("SX9",.T.)
			
			For nJ:=1 To Len(aSX9[nI])
				If !Empty(FieldName(FieldPos(aEstrut[nJ])))
					FieldPut(FieldPos(aEstrut[nJ]),aSX9[nI,nJ])
				EndIf
			Next nJ
			
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next nI

ProcRegua(Len(aSX9Del))

For nI:= 1 To Len(aSX9Del)
	If MsSeek(aSX9Del[nI,2]+aSX9Del[nI,1])
		If &(aSx9Del[nI,3])
			RecLock("SX9",.F.)
			dbDelete()
			dbCommit()
			MsUnLock()
		Else
			dbSkip()
			// Procura registro a ser excluido
			While SX9->X9_DOM == aSX9Del[nI,1] .And. SX9->X9_CDOM == aSX9Del[nI,2]
				If &(aSx9Del[nI,3])
					RecLock("SX9",.F.)
					dbDelete()
					dbCommit()
					MsUnLock()
					Exit
				Else
					dbSkip()
				EndIf
			EndDo
		EndIf
	EndIf
Next nI

FinGrvTxt( CRLF + "Final da Atualizacao" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return aClone( aSX9 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FinAtuHlp º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local aSolPor	:= {}
Local aSoluPor, aSoluEng, aSoluSpa := {}

FinGrvTxt( "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF)


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP

// Helps Tabela FJU
aHlpPor := {}
aAdd( aHlpPor, 'Código da filial do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Campo que permite ao usuário indentificar' )
aAdd( aHlpPor, 'um conjunto de titulos que pertence ao mesmo grupo ou filial.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Campo que identifica o numero do titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_NUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Sistema permite o controle de cada' )
aAdd( aHlpPor, 'um dos desdobramentos de um titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_PARCEL   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Cliente/Fornecedor do Titulo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_CLIFOR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Campo que indentifica cada loja' )
aAdd( aHlpPor, 'de um cliente ou fornecedor' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_LOJA   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Campo que identifica a origem' )
aAdd( aHlpPor, 'da carteita do título Pagar/Receber' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_CART   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissão do título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_EMIS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_VALOR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Data da exclusão do título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_DTEXCL   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Vencimento Real do título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_VENREA", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do título' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PFJU_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
FinGrvTxt( "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF)
#ENDIF

aHlpPor := {}
aSolPor	:= {}
aAdd( aHlpPor, 'Não é permitido colocar títulos em ' )
aAdd( aHlpPor, 'borderô que gerem impostos, com o  ' )
aAdd( aHlpPor, 'parâmetro MV_CNABIMP ativado. 	  ' )
aAdd( aSolPor, 'Utilize a rotina de transferência  ' )
aAdd( aSolPor, '(FINA060) ou desative o parâmetro  ' )
aAdd( aSolPor, 'MV_CNABIMP.' )

PutHelp( "PCNABIMP", aHlpPor,,, .T. )
PutHelp( "SCNABIMP", aSolPor,,, .T. )
FinGrvTxt( "Atualizado o Help CNABIMP" + CRLF)

aHlpPor := {}
aSolPor	:= {}
aAdd( aHlpPor, 'Não é permitido colocar títulos em ' )
aAdd( aHlpPor, 'borderô que gerem impostos, com o  ' )
aAdd( aHlpPor, 'parâmetro MV_CNBIMPG ativado. 	  ' )
aAdd( aSolPor, 'Utilize a rotina de borderô de pag.' )
aAdd( aSolPor, '(FINA240) ou desative o parâmetro  ' )
aAdd( aSolPor, 'MV_CNBIMPG.' )
		
PutHelp( "PCNBIMPG", aHlpPor,,, .T. )
PutHelp( "SCNBIMPG", aSolPor,,, .T. )
FinGrvTxt( "Atualizado o Help CNBIMPG" + CRLF)


//Mensagens para cancelamento de Baixas com DARF
//Canc Borderô
aHelpPor := {"Este Borderô não poderá ser excluído    ","pois gerou títulos de impostos que     ","fazem parte de uma DARF.               "}
aHelpEng := aHelpSpa := aHelpPor

      
PutHelp("PSE2DARFC", aHelpPor, aHelpEng, aHelpSpa, .T.)
PutHelp("SSE2DARFC", aSoluPor, aSoluEng, aSoluSpa, .T.)


//Canc Baixa
aHelpPor := {"Esta baixa não poderá ser excluída    ","pois gerou títulos de impostos que     ","fazem parte de uma DARF.               "}
aHelpEng := aHelpSpa := aHelpPor
      
PutHelp("PSE2DARFB", aHelpPor, aHelpEng, aHelpSpa, .T.)
PutHelp("SSE2DARFB", aSoluPor, aSoluEng, aSoluSpa, .T.)

FinGrvTxt( CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlpXº Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Perguntas ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FinAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {} 
Local aSX1      := {}
Local cChave 	:= ""

FinGrvTxt( "Inicio da Atualizacao" + " " + "Helps de Perguntas" + CRLF + CRLF)

oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

FinGrvTxt( "Atualizado o Help de Perguntas" + cChave + CRLF)
FinGrvTxt( CRLF + "Final da Atualizacao" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF)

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
±±º Programa ³ MyOpenSM0º Autor ³ TOTVS Protheus     º Data ³  14/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FinTamSXG ³ Autor ³ Totvs                 ³ Data ³ 28/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o tamanho do grupo de campo 033 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
SXG->( DbSetOrder( 1 ) )
If SXG->( DbSeek( cGrupo ) )
	nTamPad	:= SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FINUpdField
Atualiza pontualmente a propriedade de tabelas do dicionário de dados                                                   

@param cAlias
@param nOrder
@param cIndexKey
@param cField
@param uNewValue
@param uTestValue
@param bBlockValue

@return lRet

@author Marylly A. Silva
@since 16/02/2012
@version P11 
/*/
//-------------------------------------------------------------------
Static Function FINUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

// verificar se o campo existe no alias
nFieldPos := (cAlias)->(FieldPos(cField))

If nFieldPos == 0
	RestArea(aArea)
	Return lRet
EndIf

aStruct := (cAlias)->(dbStruct())
nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
uValueField := (cAlias)->(FieldGet(nFieldPos))
If bBlockValue == Nil
	// teste por valor
	If uTestValue == Nil	
		If nPosFIELD >0
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(uValueField)
				uTestValue  := AllTrim(uNewValue)
			EndIf
		EndIf
		
		// Somente atualiza se o valor gravado no campo (uValueField) for diferente do novo valor (uNewValue)
		lRet := !(uValueField == uTestValue)		
		If lRet
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
		EndIf
		RestArea(aArea)		
	Else		
		If nPosFIELD >0
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf		
		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()			
			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdUnique
Alterar chave unica da tabela, sem precisar dropar.

@param cTable - Tabela em questão.
@param cChave - Nova Chave


@author Protheus
@since 19/12/2014
@version P11 
/*/
//-------------------------------------------------------------------

Function UpdUnique(cTable,cChave)

Local lRet:= .F.

IF Select("__TRB__") > 0
	dbSelectArea("__TRB__")
	dbCloseArea()
Endif

USE &cTable ALIAS "__TRB__" Exclusive New Via 'TOPCONN'

lIntransaction := .f.

IF !NetErr() .and. ( TCUNIQUE(cTable,"") == 0 )
	conout("Sucesso: "+cTable+" - Chave unica deletada" )
else
	conout("Error: "+cTable+"- Ao deletar chave " )
EndIf

IF !NetErr() .and. ( TCUNIQUE(cTable,cChave) == 0 )
	conout("Sucesso: "+cTable+" - Chave unica criada : "+cChave)
	lRet:= .T.
else
	conout("Error: "+cTable+" ao criar chave. ")
EndIf

IF Select("__TRB__") > 0
	dbSelectArea("__TRB__")
	dbCloseArea()
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FinAtuInd
Atualizar Indices de Tabelas Existentes

@author Protheus 
@since 19/12/2014
@version P11 
/*/
//-------------------------------------------------------------------

Function FinAtuInd()

Local nCamp		:= 0
Local cQuery	:= ""
Local lRet		:= .F.
Local lRetDup	:= .F.
Local nQtd		:= 0
Local cQuer2	:= ""
Local nRecOri	:= 0
Local aInd		:= getArea()
Local cArquivo	:= ""

If AliasIndic("FJU")
	
/*###############################################
# Tabela FJU somente para ambientes TOPCONNECT. #
###############################################*/
#IFDEF TOP
	cQuery := " SELECT COUNT(*) AS REG "  
	cQuery += " FROM "  +RetSqlName("FJU")+ " FJU " 
	cQuery += " WHERE FJU_RECORI = 0 AND D_E_L_E_T_ = '' "
	
	If Select("TSQL") > 0
		dbSelectArea("TSQL")
		DbCloseArea()
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
	
	dbSelectArea("TSQL")
	dbGotop()
	Do While TSQL->(!Eof())
		If TSQL->REG > 0
			lRet := MsgYesNo("Foram encontrado(s) "+AllTrim(Str(TSQL->REG))+" registro(s) inconsistêntes na tabela "+RetSqlName("FJU")+"! Deseja continuar o processo de atualização ?")		
		EndIf
		TSQL->(DbSkip())
	EndDo
	
	If lRet
		cQuery += " GROUP BY FJU_FILIAL,FJU_PREFIX,FJU_NUM,FJU_PARCEL,FJU_CLIFOR,FJU_LOJA,FJU_CART, FJU_TIPO "
		cQuery += " HAVING COUNT(*) > 1 " 
		
		If Select("TSQL") > 0
			dbSelectArea("TSQL")
			DbCloseArea()
		EndIf
		
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
		
		dbSelectArea("TSQL")
		dbGotop()
		Do While TSQL->(!Eof())
			If TSQL->REG > 0
				nQtd += TSQL->REG
			EndIf
			
			TSQL->(DbSkip())
		Enddo
		If nQtd > 0 
			lRet := MsgYesNo("Foram encontrado(s) "+AllTrim(Str(nQtd))+" registro(s) na "+RetSqlName("FJU")+" com a chave duplicada, será necessário deletar estes registros! Deseja continuar? ")		
		EndIf
		
		If lRet
			
			If UPPER(TcGetDb()) == "MSSQL"
			
				cQuery := "  UPDATE "+RetSqlName("FJU")+ " SET D_E_L_E_T_ = '*' "
				cQuery += " WHERE FJU_RECORI = 0 AND D_E_L_E_T_ = '' AND  "
				cQuery += "  		FJU_FILIAL+FJU_PREFIX+FJU_NUM+FJU_PARCEL+FJU_CLIFOR+FJU_LOJA+FJU_CART " 
				cQuery += " 		IN ( SELECT FJU_FILIAL+FJU_PREFIX+FJU_NUM+FJU_PARCEL+FJU_CLIFOR+FJU_LOJA+FJU_CART "
				cQuery += " 				FROM	"+RetSqlName("FJU")+ " 
				cQuery += " 				GROUP BY FJU_FILIAL,FJU_PREFIX,FJU_NUM,FJU_PARCEL,FJU_CLIFOR,FJU_LOJA,FJU_CART,FJU_TIPO "
				cQuery += " 				HAVING COUNT(*) > 1 ) " 
			
			Else
				cQuery := "  UPDATE "+RetSqlName("FJU")+ " SET D_E_L_E_T_ = '*' "
				cQuery += " WHERE FJU_RECORI = 0 AND D_E_L_E_T_ = '' AND  "
				cQuery += "  					  FJU_FILIAL||FJU_PREFIX||FJU_NUM||FJU_PARCEL||FJU_CLIFOR||FJU_LOJA||FJU_CART " 
				cQuery += " 		IN ( SELECT FJU_FILIAL||FJU_PREFIX||FJU_NUM||FJU_PARCEL||FJU_CLIFOR||FJU_LOJA||FJU_CART "
				cQuery += " 				FROM	"+RetSqlName("FJU")+ " 
				cQuery += " 				GROUP BY FJU_FILIAL,FJU_PREFIX,FJU_NUM,FJU_PARCEL,FJU_CLIFOR,FJU_LOJA,FJU_CART,FJU_TIPO "
				cQuery += " 				HAVING COUNT(*) > 1 ) "
			EndIf		
			
			TCSqlExec( cQuery  )
			TcRefresh(RetSqlName("FJU"))	
			
			cQuery := " SELECT R_E_C_N_O_ AS REG, FJU_CART, FJU_FILIAL,FJU_PREFIX,FJU_NUM,FJU_PARCEL,FJU_CLIFOR,FJU_LOJA, FJU_TIPO "  
			cQuery += " FROM "  +RetSqlName("FJU")+ " FJU   " 
			cQuery += " WHERE FJU_RECORI = 0 AND D_E_L_E_T_ = '' "
			
			If Select("TSQL") > 0
				dbSelectArea("TSQL")
				DbCloseArea()
			EndIf
		
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
	
			While !TSQL->(EOF())
					
				If Alltrim(TSQL->FJU_CART) == "P" 
					cQuer2 := " SELECT R_E_C_N_O_  AS RECORI "
					cQuer2 += " FROM "+ RetSqlName("SE2")+ " SE2 "
					cQuer2 += " WHERE E2_FILIAL = '" + TSQL->FJU_FILIAL + "'"
					cQuer2 += " AND E2_FORNECE = '" + TSQL->FJU_CLIFOR+ "'"
					cQuer2 += " AND E2_LOJA = '" + TSQL->FJU_LOJA+ "'"
					cQuer2 += " AND E2_PREFIXO = '"+ TSQL->FJU_PREFIX+ "'"
					cQuer2 += " AND E2_NUM = '" + TSQL->FJU_NUM+ "'"
					cQuer2 += " AND E2_PARCELA = '"+ TSQL->FJU_PARCEL+ "'"
					cQuer2 += " AND E2_TIPO = '"+ TSQL->FJU_TIPO+ "' AND D_E_L_E_T_ = '*' "
					cQuer2 += " ORDER BY R_E_C_N_O_ DESC "
				Else
					cQuer2 := " SELECT R_E_C_N_O_  AS RECORI "
					cQuer2 += " FROM "+ RetSqlName("SE1")+ " SE1 "
					cQuer2 += " WHERE E1_FILIAL = '" + TSQL->FJU_FILIAL + "'"
					cQuer2 += " AND E1_CLIENTE = '" + TSQL->FJU_CLIFOR+ "'"
					cQuer2 += " AND E1_LOJA = '" + TSQL->FJU_LOJA+ "'"
					cQuer2 += " AND E1_PREFIXO = '"+ TSQL->FJU_PREFIX+ "'"
					cQuer2 += " AND E1_NUM = '" + TSQL->FJU_NUM+ "'"
					cQuer2 += " AND E1_PARCELA = '"+ TSQL->FJU_PARCEL+ "'"
					cQuer2 += " AND E1_TIPO = '"+ TSQL->FJU_TIPO+ "' AND D_E_L_E_T_ = '*' "
					cQuer2 += " ORDER BY R_E_C_N_O_ DESC "
				EndIf
				
					
				If Select("SQL") > 0
					dbSelectArea("SQL")
					DbCloseArea()
				EndIf
		
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuer2),"SQL",.F.,.T.)
	
				While !SQL->(EOF())
					nRecOri := SQL->RECORI
					If nRecOri > 0
						Exit
					EndIf
				EndDo
					
				cQuery := "  UPDATE "+RetSqlName("FJU")+ " SET FJU_RECORI = "
				cQuery  += STR(nRecOri) + " WHERE R_E_C_N_O_ = "+ STR(TSQL->REG)
				
				TCSqlExec( cQuery  )
				TcRefresh(RetSqlName("FJU"))	
				
				nRecOri:= 0					
				
				TSQL->(DbSkip())
			Enddo	
		EndIf	
	EndIf
	If Select("TSQL") > 0
		dbSelectArea("TSQL")
		DbCloseArea()
	EndIf
	If Select("SQL") > 0
		dbSelectArea("SQL")
		DbCloseArea()
	EndIf
	If lRet
		TCSqlExec( "UPDATE "+RetSqlName("FJU")+ " SET D_E_L_E_T_ = '*' WHERE FJU_RECORI = 0 AND D_E_L_E_T_ = '' "  )
		TcRefresh(RetSqlName("FJU"))	
	EndIf	

	UpdUnique(RetSqlName("FJU"),"FJU_FILIAL+FJU_CART+FJU_RECORI+FJU_RECPAI" )
		TcRefresh(RetSqlName("FJU"))	
	If SX2->( DbSeek( "FJU" ) )
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
				// Abrindo as tabelas em modo Exclusivo
		If Select("FJU") > 0
			FJU->( DbCloseArea() )
		EndIf
		
		dbSelectArea( "SIX" )
		SIX->( dbSetOrder( 1 ) )
		If !SIX->(DbSeek( "FJU1" ))
			ChkFile( "FJU",.T. )
			dbSelectArea("FJU")
			X31IndErase("FJU", cArquivo, __cRdd)
			FJU->( DbCloseArea())
		EndIf
	EndIf
	
#ELSE

	If Select("FJU") > 0
		FJU->( DbCloseArea() )
	EndIf
	
	fErase("FJU")
	
#ENDIF

EndIf

If AliasIndic("FOD")
	
	/*###############################################
	# Tabela FOD somente para ambientes TOPCONNECT. #
	###############################################*/
#IFDEF TOP
	
	If SX2->( DbSeek( "FOD" ) )
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)

		// Abrindo as tabelas em modo Exclusivo
		If Select("FOD") > 0
			FOD->( DbCloseArea() )
		EndIf
		
		ChkFile( "FOD",.T. )
		dbSelectArea("FOD")
		X31IndErase("FOD", cArquivo, __cRdd)
		FOD->( DbCloseArea())

		UpdUnique(RetSqlName("FOD"),"FOD_FILIAL+FOD_FILCEN+FOD_FILSCP+FOD_FILSOC" )
		TcRefresh(RetSqlName("FOD"))


	EndIf

	If SX2->( DbSeek( "FOE" ) )
	
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		
		// Abrindo as tabelas em modo Exclusivo
		If Select("FOE") > 0
			FOE->( DbCloseArea() )
		EndIf
		
		ChkFile( "FOE",.T. )
		dbSelectArea("FOE")
		X31IndErase("FOE", cArquivo, __cRdd)
		FOE->( DbCloseArea())

		UpdUnique(RetSqlName("FOE"),"FOE_FILIAL+FOE_FILCEN+FOE_FILSCP+FOE_FILSOC+FOE_MES+FOE_ANO" )
		TcRefresh(RetSqlName("FOE"))

	EndIf

#ENDIF
EndIF

RestArea(aInd)
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FinExcFJU
Efetua exclusão da tabela FJU do dicionario de dados.

@author Protheus 
@since 24/06/2015
@version P11 
/*/
//-------------------------------------------------------------------

Static Function FinExcFJU()

Local aAreaSIX	:= {}
Local aAreaSX3	:= {}
Local aAreaSX2	:= {}

#IFNDEF TOP

	If AliasInDic("FJU")
		
		aAreaSIX := SIX->(GetArea())
		aAreaSX3 := SX3->(GetArea())
		aAreaSX2 := SX2->(GetArea())
		
		// Deleta indices(SIX) - FJU
		SIX->(DbSetOrder(1))
		SIX->(DbSeek("FJU"))
		While SIX->(!EOF()) .And. SIX->INDICE == "FJU"
			RecLock("SIX",.F.)
			SIX->(DbDelete())
			SIX->(MsUnlock())
			SIX->(DbSkip())
		EndDo
		
		// Deleta campos(SX3) - FJU
		SX3->(DbSetOrder(1))
		SX3->(DbSeek("FJU"))
		While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == "FJU"
			RecLock("SX3",.F.)
			SX3->(DbDelete())
			SX3->(MsUnlock())
			SX3->(DbSkip())
		EndDo
		
		// Deleta tabela(SX2) - FJU
		SX2->(DbSetOrder(1))
		SX2->(DbSeek("FJU"))
		While SX2->(!EOF()) .And. SX2->X2_CHAVE == "FJU"
			RecLock("SX2",.F.)
			SX2->(DbDelete())
			SX2->(MsUnlock())
			SX2->(DbSkip())
		EndDo
		
		SIX->(RestArea(aAreaSIX))
		SX3->(RestArea(aAreaSX3))
		SX2->(RestArea(aAreaSX2))
	
	EndIf

#ENDIF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FinGrvTxt
Efetua a geração do txt de log.

@author Protheus 
@since 28/09/2015
@version P11 
/*/
//-------------------------------------------------------------------

Static Function FinGrvTxt( cTexto )

Static cLogFile := Nil
Static nHandle	:=	-1

If cLogFile == Nil
	cLogFile := CriaTrab( , .F. ) + ".log"
	nHandle	:=	MsFCreate (cLogFile,,.T.)
Endif

If nHandle > 0
	FWrite(nHandle, cTexto, Len (cTexto))
Endif

Return nHandle

/*/{Protheus.doc}RetornaOrdem
Função para verificar a ordem dos campos
@param   cTabela, caracter, nome do alias
 
@return  cProxOrdem, caracter, retorna proxima ordem do campo

@author Karen Honda 
@since  10/02/2017
		 
/*/
Static Function RetornaOrdem(cTabela)
 
Local aAreaSX3 := SX3->(GetArea())
Local cProxOrdem := "01" 
Local nOrdem := 0
Local cOrdem := "00"
Default cTabela := ""

dbSelectArea("SX3")
dbSetOrder(1)
If MsSeek(cTabela)
	While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		If Upper(Alltrim(SX3->X3_ORDEM)) <> "ZZ"  
  			cOrdem := SX3->X3_ORDEM  
  			nOrdem++ 
		EndIf	
		SX3->(dbSkip())
	Enddo
	
	nOrdem := Val( RetAsc( cOrdem, 3, .F. ) )
	If cTabela $ "SED|SE1|SE2|SE5|SEE|SA2|SA3"
		cProxOrdem := RetAsc(Str(nOrdem+1),2,.T.)
	Else
		cProxOrdem := Soma1(cOrdem)
	EndIf	 
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem

