#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPSFC005.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#DEFINE ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPSFC005 บ Autor ณ TOTVS Protheus     บ Data ณ  21/02/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPSFC005   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPSFC005( cEmpAmb, cFilAmb )
Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 // "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002 // "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := STR0004 // "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := STR0005 // "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := STR0006 // "ocorra eventuais falhas, esse backup seja ser restaurado."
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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo ) // "Confirma a atualiza็ใo dos dicionแrios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) // "Atualizando" ## "Aguarde, atualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0010, "UPSFC005" ) // "Atualiza็ใo Realizada."
					dbCloseAll()
				Else
					MsgStop( STR0011, "UPSFC005" ) // "Atualiza็ใo nใo Realizada."
					dbCloseAll()
				EndIf
			Else
				If lOk
					MSGINFO( STR0012 ) // "Atualiza็ใo Concluํda."
				Else
					MSGINFO( STR0011 ) // "Atualiza็ใo nใo Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "UPSFC005" ) // "Atualiza็ใo nใo Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPSFC005" ) // "Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  13/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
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
Local   cMask     := STR0013 + "(*.TXT)|*.txt|" // "Arquivos Texto"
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
Local SM01
Local SM02

Private lAtuCYB := .F.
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
				MsgStop( STR0014 + aRecnoSM0[nI][2] + STR0015 ) // "Atualiza็ใo da empresa " ## " nใo efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
			
			SM01 := SM0->M0_CODIGO
			SM02 := SM0->M0_CODFIL

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0016 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF // "Empresa : "

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Dicionแrio de ํndices"
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Dicionแrio de dados"
			oProcess:IncRegua2( STR0019 ) // "Atualizando campos/ํndices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) // "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : " ## ". Verifique a integridade do dicionแrio e da tabela." ## "ATENวรO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF // "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Dicionแrio de gatilhos"
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Dicionแrio de consultas padrใo"
			FSAtuSXB( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX9         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) // "Dicionแrio de relacionamentos"
			FSAtuSX9( @cTexto ) 
			
			// Atualiza็ใo de menu
			ATTMenu( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0027 + CRLF // "LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += SPACE(1) + STR0028 + CRLF // "Dados Ambiente"
			cAux += SPACE(1) + "--------------------"  + CRLF
			cAux += SPACE(1) + STR0029 + "...: " + cEmpAnt + "/" + cFilAnt  + CRLF // "Empresa / Filial"
			cAux += SPACE(1) + STR0030 + ".......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF // "Nome Empresa"
			cAux += SPACE(1) + STR0031 + "........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF // "Nome Filial"
			cAux += SPACE(1) + STR0032 + "..........: " + DtoC( dDataBase )  + CRLF // "Data Base"
			cAux += SPACE(1) + STR0033 + ".: " + DtoC( Date() )  + " / " + Time()  + CRLF // "Data / Hora Inํcio"
			cAux += SPACE(1) + STR0034 + "...........: " + GetEnvServer()  + CRLF // "Ambiente"
			cAux += SPACE(1) + "StartPath" + "..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += SPACE(1) + "RootPath" + "...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += SPACE(1) + STR0035 + ".............: " + GetVersao(.T.)  + CRLF // "Versใo"
			cAux += SPACE(1) + STR0036 + "......: " + __cUserId + " " +  cUserName + CRLF // "Usuแrio TOTVS"
			cAux += SPACE(1) + STR0037 + "....: " + GetComputerName() + CRLF // "Nome Computador"

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += SPACE(1) + STR0038 + CRLF // "Dados Thread"
				cAux += SPACE(1) + "--------------------"  + CRLF
				cAux += SPACE(1) + STR0039 + "....: " + aInfo[nPos][1] + CRLF // "Usuแrio da Rede"
				cAux += SPACE(1) + STR0040 + "............: " + aInfo[nPos][2] + CRLF // "Esta็ใo"
				cAux += SPACE(1) + STR0041 + "...: " + aInfo[nPos][5] + CRLF // "Programa Inicial"
				cAux += SPACE(1) + STR0034 + "...........: " + aInfo[nPos][6] + CRLF // "Ambiente"
				cAux += SPACE(1) + STR0042 + "............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF // "Conexใo"
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += SPACE(1) + STR0043 + ".: " + DtoC( Date() ) + " / " + Time()  + CRLF // "Data / Hora Final"
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0044 From 3, 0 to 340, 417 Pixel // "Atualizacao concluํda."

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

Static Function ATTMenu(cTexto)
Local hFile
Local lRet      := .T.
Local cBuffer   := ''
Local cBase     := ''
Local cMenu     := ''
Local cFuncao   := "SFCA316"
Local cDesGrupo := ""
Local cDesItem1 := 'Apont Produc Mod.2'
Local cType     := '1'
Local aTabelas  := {"CYV"}
Local aOpcoes   := {"SFCA310"}
Local nI        := 0
Local nSize     := 0
Local nPos      := 0
Local nPosDesc  := 0
Local nAtu      := 0
Local nPos1     := 0
Local nPos2     := 0
Local cFuncaoMenu := ''

hFile := fOpen('sigasfc.xnu',FO_READWRITE+FO_EXCLUSIVE)

IF fError() <> 0
	cTexto += STR0045 + CRLF // "Nใo foi possํvel abrir o arquivo de menu."
	lRet := .F.
	Break
Endif

//Verifica o Tamaqnho total do arquivo
nSize := fSeek(hFile,0,2)
   
//Posiciona no Inicio do Arquivo
FSeek(hFile,0)      
   
cBuffer  := Space(nSize) // Aloca buffer
FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
//Fecha arquivo
FClose(hFile)

For nI := 1 To Len(aOpcoes)
	If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
		Loop
	Else    
		cBase := aOpcoes[nI]
		Exit
	EndIf
Next

//Verifica se a fun็ใo que serแ incluํda nใo existe no menu.
nPos := At(AllTrim(cFuncao),Upper(cBuffer))
nPosDesc := At(Upper(AllTrim(cDesItem1)),Upper(cBuffer))
   
If nPos == 0 .and. nPosDesc == 0
	nAtu := 1
   
	nPos1 := At(Alltrim(cBase),Upper(cBuffer))
	If !Empty(cDesGrupo) 
		nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
	Else   
		nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
	EndIf
	nPos := nPos1 + nPos2

	If !Empty(cDesGrupo)
		cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
	Else
		cMenu += ENTER + Space(18)            
	EndIf
	
	cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(24)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(24)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(24)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
	cMenu +=  Space(24)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(24)+"<Module>79</Module>"                    +ENTER +;
                Space(18)+"</MenuItem>"                                                      +ENTER    
   
	If !Empty(cDesGrupo)
		cMenu += Space(14)+"</Menu>"                                                        +ENTER + Space(14)
	Else
		cMenu += Space(14)
	EndIf
   
ElseIf nPosDesc <> 0
   
	nAtu := 2
	nPos1 := At(Upper("<Function>") ,Substr(Upper(cBuffer),nPosDesc,nSize)) + Len("<Function>") - 2
	nPos2 := At(Upper("</Function>"),Substr(Upper(cBuffer),nPosDesc,nSize)) -1
	cMenu := cFuncao

	cFuncaoMenu := Substr(cBuffer, nPosDesc+nPos1+1, At(Upper("</Function>"),Substr(Upper(cBuffer),nPosDesc+nPos1,nSize))-2 )
      
	If cFuncaoMenu == cFuncao
		nAtu := 0
	EndIf
Else
	nAtu := 0
EndIf

If nAtu <> 0
	hFile2 := FCreate('sigasfc.xnu',0)
	
	//Renomeia o menu antigo
	FRename('sigasfc.xnu',"sigasfc_OLD.XNU")
	
	If nAtu == 1
		cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)
		Fwrite(hFile2,cBuffer,Len(cBuffer))  
	ElseIf nAtu == 2
		cBuffer := Substr(cBuffer,1,nPosDesc+nPos1) + cMenu + Substr(cBuffer,nPosDesc+nPos2,nSize)
		Fwrite(hFile2,cBuffer,Len(cBuffer))  
	EndIf
  
	fClose(hFile2)
	cTexto += STR0046 + CRLF // "O menu do m๓dulo SigaSFC foi atualizado."
Else
	cTexto += STR0047 + CRLF // "Nใo foi necessแrio atualizar o menu m๓dulo SigaSFC."
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto )
Local aSX3      := {}
Local aCriaSX3  := {}
Local aEstrut   := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

cTexto  += STR0048 + " SX3" + CRLF + CRLF // "Inicio da Atualiza็ใo"

// Atualiza็๕es da engenharia
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_CONTEXT', 'V' } )
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_VISUAL', 'A' } )
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_F3'     , 'CY9001' } )
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_VALID'  , 'SFCA314VSP(4)' } )
aAdd( aSX3, { 'CYV', 'CYV_IDATQO', 'X3_F3'     , 'CYY002' } )
aAdd( aSX3, { 'CYV', 'CYV_NRORPO', 'X3_F3'     , 'CYQ001' } )
aAdd( aSX3, { 'CYV', 'CYV_NRORPO', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_IDAT'  , 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_CDMQ'  , 'X3_F3'     , 'CYB002' } )
aAdd( aSX3, { 'CYV', 'CYV_DSMQ'  , 'X3_RELACAO', 'IF(!INCLUI,POSICIONE("CYB",1,XFILIAL("CYB")+IF(EMPTY(CYV->CYV_CDMQ),MV_PAR01,CYV->CYV_CDMQ),"CYB_DSMQ"),"")' } )
aAdd( aSX3, { 'CYV', 'CYV_HRTERP', 'X3_TAMANHO', 15 } )
aAdd( aSX3, { 'CYV', 'CYV_HRTERP', 'X3_DECIMAL', 4 } )
aAdd( aSX3, { 'CYV', 'CYV_HRTERP', 'X3_PICTURE', '@E 9,999,999,999.9999' } )
aAdd( aSX3, { 'CYZ', 'CYZ_FILIAL', 'X3_USADO'  , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                                                 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                                                 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) })
aAdd( aSX3, { 'CYZ', 'CYZ_CDCL'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYZ', 'CYZ_DTCL'  , 'X3_RESERV' , Chr(199) + Chr(128) } )
aAdd( aSX3, { 'CYZ', 'CYZ_TPDY'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYZ', 'CYZ_LGMN'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYZ', 'CYZ_TPDY'  , 'X3_ORDEM'  , '15' } )
aAdd( aSX3, { 'CYZ', 'CYZ_LGMN'  , 'X3_ORDEM'  , '20' } )
aAdd( aSX3, { 'CYZ', 'CYZ_DTCL'  , 'X3_TRIGGER', 'S'  } )
aAdd( aSX3, { 'CZW', 'CZW_HRTEGF', 'X3_TAMANHO', 15 } )
aAdd( aSX3, { 'CZW', 'CZW_HRTEGF', 'X3_DECIMAL', 4 } )
aAdd( aSX3, { 'CZW', 'CZW_HRTEGF', 'X3_PICTURE', '@E 9,999,999,999.9999' } )

aAdd( aCriaSX3, { ;
	'CYV'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CYV_DSAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Oper'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Descri็ใo Opera็ใo'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IF(!INCLUI,POSICIONE('CY9',1,XFILIAL('CY9')+CYV->CYV_NRORPO+CYV->CYV_IDAT,'CY9_DSAT'),'')", ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'	   																	, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	"POSICIONE('CY9',1,XFILIAL('CY9')+CYV->CYV_NRORPO+CYV->CYV_IDAT,'CY9_DSAT')", ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
aAdd( aCriaSX3, { ;
	'CYZ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CYZ_NRDYWK'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dia Semana'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Dia da Semana'															, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IF(!INCLUI,ALLTRIM(STR(DOW(CYZ->CYZ_DTCL))),'')"                       , ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																   		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'	   																	, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Domingo;2=Segunda;3=Ter็a;4=Quarta;5=Quinta;6=Sexta;7=Sแbado'		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	"STR(DOW(M->CYZ_DTCL))"													, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

// Corre็๕es de tํtulo
aAdd( aSX3, { 'CYY', 'CYY_QTPASU', 'X3_TITULO' , 'Padrใo Prep' } )
aAdd( aSX3, { 'CYY', 'CYY_QTPASU', 'X3_DESCRIC', 'Tempo Padrใo Prep' } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAAT', 'X3_TITULO' , 'Padrใo Oper' } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAAT', 'X3_DESCRIC', 'Tempo Padrใo Oper' } )
aAdd( aSX3, { 'CYY', 'CYY_QTTESU', 'X3_TITULO' , 'Real Prep' } )
aAdd( aSX3, { 'CYY', 'CYY_QTTESU', 'X3_DESCRIC', 'Tempo Real Prepara็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEAT', 'X3_TITULO' , 'Real Oper' } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEAT', 'X3_DESCRIC', 'Tempo Real Opera็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_DTPLSU', 'X3_TITULO' , 'Dt Ini Pg Pr' } )
aAdd( aSX3, { 'CYY', 'CYY_DTPLSU', 'X3_DESCRIC', 'Dt Inํcio Prog Prepara็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_HRPLSU', 'X3_TITULO' , 'Hr Ini Pg Pr' } )
aAdd( aSX3, { 'CYY', 'CYY_HRPLSU', 'X3_DESCRIC', 'Hr Inํcio Prog Prepara็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_DTBGPL', 'X3_TITULO' , 'Dt Ini P Ope' } )
aAdd( aSX3, { 'CYY', 'CYY_DTBGPL', 'X3_DESCRIC', 'Dt Inํcio Progr Opera็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_HRBGPL', 'X3_TITULO' , 'Hr Ini P Ope' } )
aAdd( aSX3, { 'CYY', 'CYY_HRBGPL', 'X3_DESCRIC', 'Hr Inํcio Progr Opera็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_DTEDPL', 'X3_TITULO' , 'Dt Fim Pg Op' } )
aAdd( aSX3, { 'CYY', 'CYY_DTEDPL', 'X3_DESCRIC', 'Hr Inํcio Progr Opera็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_HREDPL', 'X3_TITULO' , 'Hr Fim Pg Op' } )
aAdd( aSX3, { 'CYY', 'CYY_HREDPL', 'X3_DESCRIC', 'Hora Fim Progr Opera็ใo' } )
aAdd( aSX3, { 'CYY', 'CYY_DTDIPL', 'X3_TITULO' , 'Dt Dispon Pl' } )
aAdd( aSX3, { 'CYY', 'CYY_DTDIPL', 'X3_DESCRIC', 'Data Disponํvel Planejada' } )
aAdd( aSX3, { 'CY9', 'CY9_VLRFAC', 'X3_TITULO' , 'Rel Ref Item' } )

// Permitir alterar tamanho e decimal
aAdd( aSX3, { 'CY0', 'CY0_QTRF'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY0', 'CY0_QTRT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTERC', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTEMQ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTESU', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLPNOV', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTPO'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLRFAC', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLPNRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTVM'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTCG'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTAP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRF'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLATAC', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLMTAC', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOPA', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOMU', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOMI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTAT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYB', 'CYB_QTVMMQ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYB', 'CYB_VLEFMQ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYC', 'CYC_QTCI'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYE', 'CYE_VLVFMI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYE', 'CYE_VLVFMX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYI', 'CYI_NRUNTE', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYI', 'CYI_QTVMCE', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYI', 'CYI_QTCG'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYI', 'CYI_HRUTDY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYP', 'CYP_QTMT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYP', 'CYP_QTRP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTOR'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORMI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORMX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORRP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORAP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORRT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_VLPSLQ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_VLPSBR', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYS', 'CYS_QTPLUN', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYS', 'CYS_QTPLAT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYS', 'CYS_QTTEPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYT', 'CYT_VLRS'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATRP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATRT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATAP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_HRTERP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_HRTEUT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_HRTEEX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATAP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTFE'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTAT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTVMAT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTCG'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_VLPNRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_VLPNRT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOMU', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOEC', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOMI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPSLQ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPSBR', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPPM' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLACRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_QTRPPO', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_QTRP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_QTMT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZW', 'CZW_HRTEGF', 'X3_RESERV' , Chr(134) + Chr(128) } )

aAdd( aSX3, { 'CZ4', 'CZ4_QTRPRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRFPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRFRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPNRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRTPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRTPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRFRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPNRT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRPRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPAI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPL'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPLAI', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPTT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPL'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLAI'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSUPA', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTATPA', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSURY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTATRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEUT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEEX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLQL'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLQLRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRPPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLEF'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMEV', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLDIPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLDIRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLUT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTELZ', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTESP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLOEE' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLTEEP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTME'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTMIX' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRTRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSQ'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEME', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSM', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSS', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSV', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLNEE' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLTK'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVM'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTS' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPLRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPSU', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPEF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTERP', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTESU', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLLZ'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSPEX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSPUT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTAP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRP'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRT'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRF'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLSPUT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLSPEX', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRBGCN', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NREDCN', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLQL'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLQLRY', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLEF'  , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTVMAT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRCNAT', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRPPL', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTDIVM', 'X3_RESERV' , Chr(134) + Chr(128) } )

aAdd( aSX3, { 'CY9', 'CY9_CDRT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYD', 'CYD_CDRT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYD', 'CYD_CDRTPV', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYP', 'CYP_CDRT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_CDRT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )
	SX3->( dbSetOrder( 2 ) )                                                     
                          
	// Valida se a tabela existe
	If !( aSX3[nI][1] $ cAlias )
		cAlias += aSX3[nI][1] + "/"
		aAdd( aArqUpd, aSX3[nI][1] )
	EndIf
    
	If SX3->( dbSeek( PadR( aSX3[nI][2], nTamSeek ) ) )
		
		// Valida se estแ diferente da tabela atualmente
		If PadR( StrTran( AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ), " ", "" ), 250 ) <> ;
		   PadR( StrTran( AllToChar( aSX3[nI][4] )           , " ", "" ), 250 )
            
			cMsg := aSX3[nI][2] + ": " + STR0093 + SX3->( FieldName( FieldPos( aSX3[nI][3] ) ) ) + ; // "O campo estแ com o "
			STR0094 + CRLF + "[" + RTrim( AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ) ) + "]" + CRLF + ; // " com o conte๚do"
			STR0095 + CRLF + "[" + RTrim( AllToChar( aSX3[nI][4] ) ) + "]" + CRLF + ; // "que serแ substituido pelo NOVO conte๚do"
			STR0096 // "Deseja substituir ? "

			If lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				nOpcA := Aviso( STR0001, cMsg, { STR0050, STR0051, STR0052, STR0053 }, 3, STR0054 + " - SX3" ) // "ATUALIZAวรO DE DICIONมRIOS E TABELAS" ## "Sim" ## "Nใo" ## "Sim p/Todos" ## "Nใo p/Todos" ## Diferen็a de conte๚do
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )
				If lTodosSim
					nOpcA := 1
					lTodosSim := MsgNoYes( STR0060 + CRLF + STR0061 ) // "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso." ## "Confirma a a็ใo [Sim p/Todos] ?"
				EndIf

				If lTodosNao
					nOpcA := 2
					lTodosNao := MsgNoYes( STR0062 + CRLF + STR0063 ) // "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." ## "Confirma esta a็ใo [Nใo p/Todos]?"
				EndIf
			EndIf

			If nOpcA == 1
				cTexto += STR0057 + aSX3[nI][2] + CRLF // "Alterado o campo "
				cTexto += "   " + PadR( SX3->( FieldName( FieldPos( aSX3[nI][3] ) ) ), 10 ) + STR0058 + "[" // " de "
				cTexto += AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ) + "]" + CRLF
				cTexto += "            " + STR0059 + " [" + AllToChar( aSX3[nI][4] )          + "]" + CRLF + CRLF // "para"
		
				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aSX3[nI][3] ), aSX3[nI][4] )
				dbCommit()
				MsUnLock()
			EndIf
		EndIf
	Else
		cTexto += STR0055 + aSX3[nI][2] + CRLF // "Campo inexistente: "
	EndIf
	
	oProcess:IncRegua2( STR0056 ) // "Atualizando Campos de Tabelas (SX3)..."

Next nI

For nI := 1 To Len( aCriaSX3 )
	if !SX3->( dbSeek( PadR( aCriaSX3[nI][3], nTamSeek ) ) )
		RecLock( "SX3", .T. )
	Else
		RecLock( "SX3", .F. )
	Endif
	
	For nJ := 1 To Len( aCriaSX3[nI] )
		FieldPut( FieldPos( aEstrut[nJ] ), aCriaSX3[nI][nJ] )			
	Next nJ
	dbCommit()
	MsUnLock()
	cTexto += STR0064 + aCriaSX3[nI][3] + CRLF // "Criado o campo: "
Next nI

cTexto += CRLF + STR0049 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF // "Final da Atualiza็ใo"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += STR0048 + " SIX" + CRLF + CRLF // Inicio da Atualiza็ใo

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
			 
aAdd( aSIX, { ;
	'CY9'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'CY9_FILIAL+CY9_NRORPO+CY9_CDAT'										, ; //CHAVE
	'Ord Prod + Opera็ใo'													, ; //DESCRICAO
	''														   				, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'CYY'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'CYY_FILIAL+CYY_NRORPO+CYY_IDAT+CYY_CDMQ'								, ; //CHAVE
	'Ord Prod + Id Oper SFC + Mแquina'										, ; //DESCRICAO
	''														   				, ; //DESCSPA
	''																		, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
			 
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0065 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF // "อndice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0066 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF // "Chave do ํndice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0067 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF // "อndice alterado "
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

	oProcess:IncRegua2( STR0068 ) // "Atualizando ํndices..."

Next nI

cTexto += CRLF + STR0049 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF // "Final da Atualiza็ใo"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += STR0048 + " SX7" + CRLF + CRLF // Inicio da Atualiza็ใo

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

aAdd( aSX7, { ; 
	'CYV_NRORPO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"POSICIONE('CYQ',1,xFilial('CYQ')+M->CYV_NRORPO,'CYQ_CDAC')"			, ; //X7_REGRA
	'CYV_CDACRP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ; 
	'CYV_CDAT'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"POSICIONE('CY9',5,xFilial('CY9')+M->CYV_NRORPO+M->CYV_CDAT,'CY9_DSAT')", ; //X7_REGRA
	'CYV_DSAT'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC						
	
aAdd( aSX7, { ; 
	'CYV_CDAT'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	"POSICIONE('CY9',5,xFilial('CY9')+M->CYV_NRORPO+M->CYV_CDAT,'CY9_IDAT')", ; //X7_REGRA
	'CYV_IDAT'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	

aAdd( aSX7, { ; 
	'CYV_IDAT'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"POSICIONE('CY9',1,xFilial('CY9')+M->CYV_NRORPO+M->CYV_IDAT,'CY9_CDAT')", ; //X7_REGRA
	'CYV_CDAT'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	

aAdd( aSX7, { ; 
	'CYZ_DTCL'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"ALLTRIM(STR(DOW(M->CYZ_DTCL)))"										, ; //X7_REGRA
	'CYZ_NRDYWK'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	
		
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0069 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF // "Foi incluํdo o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0070 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF // "Foi alterado o gatilho "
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

	oProcess:IncRegua2( STR0071 ) // "Atualizando Arquivos (SX7)..."

Next nI

cTexto += CRLF + STR0049 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF // "Final da Atualiza็ใo"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local aSXBdel   := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
 
cTexto  += STR0048 + " SXB" + CRLF + CRLF // Inicio da Atualiza็ใo

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }
             
aAdd( aSXB, { ;
	'CYB002'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SFCA316FIL()'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Split'																		, ; //XB_DESCRI
	'Split'																		, ; //XB_DESCSPA
	'Split'																		, ; //XB_DESCENG
	'CYY'																		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Mแquina'																		, ; //XB_DESCRI
	'Maquina'																		, ; //XB_DESCSPA
	'Machine'																		, ; //XB_DESCENG
	'MAQUINA'																	} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Split'																		, ; //XB_DESCRI
	'Split'																		, ; //XB_DESCSPA
	'Split'																		, ; //XB_DESCENG
	'CYY_IDATQO'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Mแquina'																, ; //XB_DESCRI
	'Maquina'																, ; //XB_DESCSPA
	'Machine'																, ; //XB_DESCENG
	'CYY_CDMQ'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Qtd Prevista'															, ; //XB_DESCRI
	'Ctd Prevista'															, ; //XB_DESCSPA
	'Estim. Amt.'															, ; //XB_DESCENG
	'CYY_QTAT'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYY->CYY_IDATQO'														} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY002'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYY->CYY_NRORPO == M->CYV_NRORPO .AND. CYY->CYY_IDAT == M->CYV_IDAT .AND. CYY->CYY_TPSTAT != "5"'	} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Opera็ใo'																, ; //XB_DESCRI
	'Opera็ใo'																, ; //XB_DESCSPA
	'Opera็ใo'																, ; //XB_DESCENG
	'CY9'																	} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Ord Prod + Opera็ใo'													, ; //XB_DESCRI
	'Ord Prod + Opera็ใo'													, ; //XB_DESCSPA
	'Ord Prod + Opera็ใo'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Opera็ใo'																, ; //XB_DESCRI
	'Operacion'																, ; //XB_DESCSPA
	'Operation'																, ; //XB_DESCENG
	'CY9_CDAT'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descri็ใo'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CY9_DSAT'																} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CY9->CY9_CDAT'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CY9001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CY9->CY9_NRORPO == M->CYV_NRORPO .AND. CY9->CY9_TPST != "3"'			} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYQ001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYQ->CYQ_TPST != "5"'													} ) //XB_CONTEM
	
aAdd( aSXBdel, { ;
	'CYQ001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM
	
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += STR0072 + aSXB[nI][1] + CRLF // "Foi incluํda a consulta padrใo "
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

					cMsg := aSXB[nI][1] + ": " + STR0097 + SXB->( FieldName( nJ ) ) + ; // "A consulta padrao estแ com o "
					STR0094 + CRLF + ; // " com o conte๚do"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0098 + CRLF + ; // ", e este ้ diferente do conte๚do"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0096 // "Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0050, STR0051, STR0052, STR0053 }, 3, STR0054 + "- SXB" ) // "ATUALIZAวรO DE DICIONมRIOS E TABELAS" ## "Sim" ## "Nใo" ## "Sim p/Todos" ## "Nใo p/Todos" ## Diferen็a de conte๚do
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0073 + CRLF + STR0061 ) // "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SXB e NรO MOSTRAR mais a tela de aviso." ## "Confirma a a็ใo [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0074 + CRLF + STR0063 ) // "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SXB que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." ## "Confirma esta a็ใo [Nใo p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += STR0075 + aSXB[nI][1] + CRLF // "Foi Alterada a consulta padrao "
						EndIf
					EndIf
				EndIf
			Next
		EndIf
	EndIf

	oProcess:IncRegua2( STR0076 ) // "Atualizando Consultas Padroes (SXB)..."
Next nI

For nI := 1 To Len( aSXBdel )
	if SXB->( dbSeek( PadR( aSXBdel[nI][1], Len( SXB->XB_ALIAS ) ) + aSXBdel[nI][2] + aSXBdel[nI][3] + aSXBdel[nI][4] ) )
		DBRLock()
        DBDelete()   
        DBUnlock()
	Endif
Next nI

cTexto += CRLF + STR0049 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF // "Final da Atualiza็ใo"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX9 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX9 - Relacionament ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX9   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX9( cTexto )
/*Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += STR0048 + " SX9" + CRLF + CRLF // Inicio da Atualiza็ใo

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

//
// Atualizando dicionแrio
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

		cTexto += "Foi incluํdo o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )
	EndIf
Next nI

cTexto += CRLF + STR0049 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF // "Final da Atualiza็ใo"
*/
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

oDlg:cToolTip := STR0077 // "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0078 // "Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0079 Size 178, 095 Of oDlg Pixel // "Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0080 Message  Size 40, 007 Pixel Of oDlg; // "Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0081  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Inverter"
Message STR0082 Of oDlg // "Inverter Sele็ใo"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0079 Size  40, 08 Of oDlg Pixel // "Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0083  Of oDlg // "Mแscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0084    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Marcar"
Message STR0085    Of oDlg // "Marcar usando mแscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0086 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; // "&Desmarcar"
Message STR0087 Of oDlg // "Desmarcar usando mแscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0088  Enable Of oDlg // "Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0089 Enable Of oDlg // "Abandona a Sele็ใo"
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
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
	MsgStop( STR0090 + ; // "Nใo foi possํvel a abertura da tabela "
	IIf( lShared, STR0091, STR0092 ), STR0022 ) // "de empresas (SM0)." ## "de empresas (SM0) de forma exclusiva." ## "ATENวรO"
EndIf

Return lOpen