#INCLUDE "PROTHEUS.CH" 

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDPR003
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  17/03/2014
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDPR003( cEmpAmb, cFilAmb )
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
						MsgStop( "Atualização Realizada.", "COMPDIC" )
					Else
						MsgStop( "Atualização não Realizada.", "COMPDIC" )
					EndIf
					dbCloseAll()
				Else
					If lOk
						MSGINFO( "Atualização Concluída." )
					Else
						MSGINFO( "Atualização não Realizada." )
					EndIf
				EndIf
			Else
				MsgStop( "Atualização não Realizada.", "COMPDIC" )
			EndIf
		Else
			MsgStop( "Atualização não Realizada.", "COMPDIC" )
		EndIf
	
	EndIf
Return NIL
//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  13/11/2013
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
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
	Local SM01
	Local SM02
	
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
				
				SM01 := SM0->M0_CODIGO
				SM02 := SM0->M0_CODFIL
	
				RpcSetType( 3 )
				RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
	
				lMsFinalAuto := .F.
				lMsHelpAuto  := .F.
	
				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF
	
				oProcess:SetRegua1( 8 )
		
				//------------------------------------
				// Atualiza o dicionário SX3
				//------------------------------------
				FSAtuSX3( @cTexto )

				AtuReserv()
				
				//------------------------------------
				// Atualiza o dicionário SIX
				//------------------------------------
				oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
				FSAtuSIX( @cTexto )
	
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
				
				//------------------------------------
				// Atualiza o dicionário SX6
				//------------------------------------
				oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
				FSAtuSX6( @cTexto )
				
				AjustaHelp()
				
				RpcClearEnv()
	
			Next nI
	
			If MyOpenSm0(.T.)
	
				cAux += Replicate( "-", 128 ) + CRLF
				cAux += Replicate( " ", 128 ) + CRLF
				cAux += "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" + CRLF
				cAux += Replicate( " ", 128 ) + CRLF
				cAux += Replicate( "-", 128 ) + CRLF
				cAux += CRLF
				cAux += " Dados Ambiente" + CRLF
				cAux += " --------------------"  + CRLF
				cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
				cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
				cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
				cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
				cAux += " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
				cAux += " Environment........: " + GetEnvServer()  + CRLF
				cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
				cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
				cAux += " Versão.............: " + GetVersao(.T.)  + CRLF
				cAux += " Usuário TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
				cAux += " Computer Name......: " + GetComputerName() + CRLF
	
				aInfo   := GetUserInfo()
				If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
					cAux += " "  + CRLF
					cAux += " Dados Thread" + CRLF
					cAux += " --------------------"  + CRLF
					cAux += " Usuário da Rede....: " + aInfo[nPos][1] + CRLF
					cAux += " Estação............: " + aInfo[nPos][2] + CRLF
					cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
					cAux += " Environment........: " + aInfo[nPos][6] + CRLF
					cAux += " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
				EndIf
				cAux += Replicate( "-", 128 ) + CRLF
				cAux += CRLF
	
				cTexto := cAux + cTexto + CRLF
	
				cTexto += Replicate( "-", 128 ) + CRLF
				cTexto += " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF
				cTexto += Replicate( "-", 128 ) + CRLF
	
				cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )
	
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
/*Static Function DesaReserv(uReserv,aParams)

	Local cReserv    := ""  ,;
	      cReservAx1 := ""  ,;
	      cReservAx2 := ""
	Local cChar      := " "

	Local lAltNome  := aParams[1]
	Local lAltTipo  := aParams[2]
	Local lAltTam   := aParams[3]
	Local lAltDec   := aParams[4]
	Local lAltOrdem := aParams[5]
	Local lObrigat  := aParams[6]
	Local lAltUso   := aParams[7]
	    
	cReservAx1 := Left(Bin2Str(uReserv),16)


	cReservAx2 += SubStr(cReservAx1,1,1)
	cReservAx2 += IIF(lAltNome,  cChar, SubStr(cReservAx1,2,1))
	cReservAx2 += IIF(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
	cReservAx2 += IIF(lAltTam,   cChar, SubStr(cReservAx1,4,1))
	cReservAx2 += IIF(lAltDec,   cChar, SubStr(cReservAx1,5,1))
	cReservAx2 += SubStr(cReservAx1,6,1)
	cReservAx2 += IIF(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
	cReservAx2 += IIF(lObrigat,  cChar, SubStr(cReservAx1,8,1))
	cReservAx2 += SubStr(cReservAx1,9,1)
	cReservAx2 += IIF(lAltUso,   cChar, SubStr(cReservAx1,10,1))
	cReservAx2 += SubStr(cReservAx1,11,6)
	   
	cReservAx2 := Left(FirstBitOff(cReservAx2),8)
	cReserv := X3Reserv(cReservAx2)

Return cReserv 
//--------------------------------------------------------------------
Static Function AtivReserv(uReserv,aParams)

	Local cReserv    := ""  ,;
	      cReservAx1 := ""  ,;
	      cReservAx2 := ""
	Local cChar      := "x"

	Local lAltNome  := aParams[1]
	Local lAltTipo  := aParams[2]
	Local lAltTam   := aParams[3]
	Local lAltDec   := aParams[4]
	Local lAltOrdem := aParams[5]
	Local lObrigat  := aParams[6]
	Local lAltUso   := aParams[7]
	    
	cReservAx1 := Left(Bin2Str(uReserv),16)


	cReservAx2 += SubStr(cReservAx1,1,1)
	cReservAx2 += IIF(lAltNome,  cChar, SubStr(cReservAx1,2,1))
	cReservAx2 += IIF(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
	cReservAx2 += IIF(lAltTam,   cChar, SubStr(cReservAx1,4,1))
	cReservAx2 += IIF(lAltDec,   cChar, SubStr(cReservAx1,5,1))
	cReservAx2 += SubStr(cReservAx1,6,1)
	cReservAx2 += IIF(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
	cReservAx2 += IIF(lObrigat,  cChar, SubStr(cReservAx1,8,1))
	cReservAx2 += SubStr(cReservAx1,9,1)
	cReservAx2 += IIF(lAltUso,   cChar, SubStr(cReservAx1,10,1))
	cReservAx2 += SubStr(cReservAx1,11,6)
	   
	cReservAx2 := Left(FirstBitOff(cReservAx2),8)
	cReserv := X3Reserv(cReservAx2)

Return cReserv */
//--------------------------------------------------------------------
Static Function AtuReserv()
	
	Local oAltReserv := AltReserv():New()

	oAltReserv:SetField('DG0_CDACDV'):SetReserv('ORDEM', .T.)
	oAltReserv:SetField('DG0_DSVR'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDRE'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDTBMT'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDPJ'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDATPJ'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDEDT' ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_DSPJ'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_CDUSBG'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG0_DSUSBG'):SetReserv('TAMANHO', .T.)
	
	oAltReserv:SetField('DG1_NRVRAC'):SetReserv('ORDEM', .T.)
	oAltReserv:SetField('DG1_CDRE'  ):SetReserv('TAMANHO', .T.)
	
	oAltReserv:SetField('DG2_CDATAV'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG2_CDFE'  ):SetReserv('TAMANHO', .T.)

	oAltReserv:SetField('DG3_DSUN2' ):SetReserv('ORDEM', .T.)
	oAltReserv:SetField('DG3_TPPNUN'):SetReserv('ORDEM', .T.)
	oAltReserv:SetField('DG3_CDUN'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDUNDE'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDUN2' ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDGE'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDFA'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDFACM'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDUNNG'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_VLULEN'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDGRAC'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG3_CDFATD'):SetReserv('TAMANHO', .T.)
	
	oAltReserv:SetField('DG4_NRVRAC'):SetReserv('TAMANHO', .T.)
	
	oAltReserv:SetField('DG5_CDMY'  ):SetReserv('ORDEM', .T.)
	oAltReserv:SetField('DG5_NRVRAC'):SetReserv('TAMANHO', .T.)

	oAltReserv:SetField('DG7_CDATAV'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG7_CDCETR'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG7_CDMOD' ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG7_CDUNAT'):SetReserv('TAMANHO', .T.)

	oAltReserv:SetField('DG8_CDATAV'):SetReserv('TAMANHO', .T.)

	oAltReserv:SetField('DG9_NRVRAC'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDAT'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDCETR'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDMQ'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDATVF'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDMOD' ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDFOSU'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDUNAT'):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDRE'  ):SetReserv('TAMANHO', .T.)
	oAltReserv:SetField('DG9_CDFE'  ):SetReserv('TAMANHO', .T.)

	oAltReserv:SetField('DGA_NRAS'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGA_NMAS'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	
	oAltReserv:SetField('DGB_DSAB'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGB_DSABDE'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGB_CDTB'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	
	oAltReserv:SetField('DGC_NRBU'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGC_NRSQBU'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGC_NRPD'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGC_NRSQPD'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGC_DSACDV'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)
	oAltReserv:SetField('DGC_LGFTEV'):SetReserv('TAMANHO', .F.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)
	oAltReserv:SetField('DGC_DSNV'  ):SetReserv('TAMANHO', .F.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)
	
	oAltReserv:SetField('DGD_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGD_CDATPV'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGD_CDATNX'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGE_CDJZ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGF_CDJZ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGG_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGG_DSAB'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGG_VLAB1' ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGG_VLAB2' ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .T.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGG_VLABFM'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .T.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGH_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGH_NRORPO'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGI_CDJZ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGI_DTJZ'  ):SetReserv('TAMANHO', .F.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGJ_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGJ_DSVR'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGJ_CDJZ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGK_DSAB'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGK_VLAB1' ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGK_VLAB2' ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .T.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGK_VLABFM'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .T.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGL_NRVRDV'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGL_DSVR'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGL_CDUSST'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGL_DSUSST'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGM_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGM_CDDR'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGM_DSDR'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGM_CDRE'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGN_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGN_CDMQ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)
	oAltReserv:SetField('DGN_CDMD'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGO_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGO_CDMQ'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)
	oAltReserv:SetField('DGO_CDMD'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)	
	oAltReserv:SetField('DGO_CDAB'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)
	oAltReserv:SetField('DGO_VLNV'  ):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .F.)

	oAltReserv:SetField('DGP_NRVRAC'):SetReserv('TAMANHO', .T.):SetReserv('ORDEM', .T.):SetReserv('DECIMAL', .F.):SetReserv('NOME', .T.)

	oAltReserv:Commit()

Return Nil
//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  13/11/2013
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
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
	
	cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF
	
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
	             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
	             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
	             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
	             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
	             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
	             { "X3_AGRUP"  , 0 } }
	
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	
	//
	// --- ATENÇÃO ---
	// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
	// que não serão atualizados quando o campo já existir.
	//
	
	//
	// Campos Tabela DG0
	//
	aAdd( aSX3, { ;
		{ 'QP6'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QP6_SITPRD'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'QP6'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QP6_TMPLIM'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'QQ2'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QQ2_ORIGEM'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'QQH'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QQH_AMOST'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'QQH'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QQH_NIVAMO'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'QQH'																	, .F. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'QQH_NQA'															, .F. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 2																		, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .F. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .F. }, ; //X3_TITSPA
		{ 'Dest Script'															, .F. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .F. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .F. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ ''																	, .F. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(136) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128)			   		, .T. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .F. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ 'S'																	, .F. }, ; //X3_BROWSE
		{ 'V'																	, .F. }, ; //X3_VISUAL
		{ 'R'																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ 'S'																	, .F. }, ; //X3_PYME
		{ '001'																	, .F. }} ) //X3_AGRUP
	
	aAdd( aSX3, { ;
		{ 'DG0'																	, .T. }, ; //X3_ARQUIVO
		{ '19'																	, .T. }, ; //X3_ORDEM
		{ 'DG0_CDRTDE'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .T. }, ; //X3_TIPO
		{ 2																		, .T. }, ; //X3_TAMANHO
		{ 0																		, .T. }, ; //X3_DECIMAL
		{ 'Roteiro Dest'														, .T. }, ; //X3_TITULO
		{ 'Proced. Dest'														, .T. }, ; //X3_TITSPA
		{ 'Dest Script'															, .T. }, ; //X3_TITENG
		{ 'Roteiro Destino'														, .T. }, ; //X3_DESCRIC
		{ 'Procedimiento Destino'			  									, .T. }, ; //X3_DESCSPA
		{ 'Destination Script'													, .T. }, ; //X3_DESCENG
		{ '@!'															   		, .T. }, ; //X3_PICTURE
		{ ''																	, .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .T. }, ; //X3_USADO
		{ ''																	, .T. }, ; //X3_RELACAO
		{ ''																	, .T. }, ; //X3_F3
		{ 1																		, .T. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .T. }, ; //X3_CHECK
		{ ''																	, .T. }, ; //X3_TRIGGER
		{ ''																	, .T. }, ; //X3_PROPRI
		{ 'S'																	, .T. }, ; //X3_BROWSE
		{ 'V'																	, .T. }, ; //X3_VISUAL
		{ 'R'																	, .T. }, ; //X3_CONTEXT
		{ ''																	, .T. }, ; //X3_OBRIGAT
		{ ''																	, .T. }, ; //X3_VLDUSER
		{ ''																	, .T. }, ; //X3_CBOX
		{ ''																	, .T. }, ; //X3_CBOXSPA
		{ ''																	, .T. }, ; //X3_CBOXENG
		{ ''																	, .T. }, ; //X3_PICTVAR
		{ ''																	, .T. }, ; //X3_WHEN
		{ ''																	, .T. }, ; //X3_INIBRW
		{ ''																	, .T. }, ; //X3_GRPSXG
		{ ''																	, .T. }, ; //X3_FOLDER
		{ 'S'																	, .T. }, ; //X3_PYME
		{ '001'																	, .T. }} ) //X3_AGRUP

	aAdd( aSX3, { ;
		{ 'DG0'																	, .T. }, ; //X3_ARQUIVO
		{ '19'																	, .T. }, ; //X3_ORDEM
		{ 'DG0_CDRT'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .T. }, ; //X3_TIPO
		{ 2																		, .T. }, ; //X3_TAMANHO
		{ 0																		, .T. }, ; //X3_DECIMAL
		{ 'Roteiro Prot'														, .T. }, ; //X3_TITULO
		{ ''																	, .T. }, ; //X3_TITSPA
		{ ''																	, .T. }, ; //X3_TITENG
		{ 'Roteiro Protótipo'													, .T. }, ; //X3_DESCRIC
		{ ''			  														, .T. }, ; //X3_DESCSPA
		{ ''																	, .T. }, ; //X3_DESCENG
		{ '@!'															   		, .T. }, ; //X3_PICTURE
		{ ''																	, .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .T. }, ; //X3_USADO
		{ ''																	, .T. }, ; //X3_RELACAO
		{ ''																	, .T. }, ; //X3_F3
		{ 1																		, .T. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .T. }, ; //X3_CHECK
		{ ''																	, .T. }, ; //X3_TRIGGER
		{ ''																	, .T. }, ; //X3_PROPRI
		{ 'S'																	, .T. }, ; //X3_BROWSE
		{ 'V'																	, .T. }, ; //X3_VISUAL
		{ 'R'																	, .T. }, ; //X3_CONTEXT
		{ ''																	, .T. }, ; //X3_OBRIGAT
		{ ''																	, .T. }, ; //X3_VLDUSER
		{ ''																	, .T. }, ; //X3_CBOX
		{ ''																	, .T. }, ; //X3_CBOXSPA
		{ ''																	, .T. }, ; //X3_CBOXENG
		{ ''																	, .T. }, ; //X3_PICTVAR
		{ ''																	, .T. }, ; //X3_WHEN
		{ ''																	, .T. }, ; //X3_INIBRW
		{ ''																	, .T. }, ; //X3_GRPSXG
		{ ''																	, .T. }, ; //X3_FOLDER
		{ 'S'																	, .T. }, ; //X3_PYME
		{ '001'																	, .T. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'DG3'																	, .T. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'DG3_CDACPY'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 15																	, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ ''																	, .F. }, ; //X3_TITULO
		{ ''										 							, .F. }, ; //X3_TITSPA
		{ ''										   							, .F. }, ; //X3_TITENG
		{ ''																	, .F. }, ; //X3_DESCRIC
		{ ''			  										   				, .F. }, ; //X3_DESCSPA
		{ ''												  					, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ 'ExistCpo("CZ3", M->DG3_CDACPY) .And. DPR_CDACPY( M->DG3_CDACPY, M->DG3_CDACDE, M->DG3_CDACDV )', .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .F. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ ''																	, .F. }, ; //X3_BROWSE
		{ ''																	, .F. }, ; //X3_VISUAL
		{ ''																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ ''																	, .F. }, ; //X3_PYME
		{ ''																	, .F. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'DG3'																	, .T. }, ; //X3_ARQUIVO
		{ '70'																	, .T. }, ; //X3_ORDEM
		{ 'DG3_LGACVI'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .T. }, ; //X3_TIPO
		{ 1																		, .T. }, ; //X3_TAMANHO
		{ 0																		, .T. }, ; //X3_DECIMAL
		{ 'Fantasma'															, .T. }, ; //X3_TITULO
		{ 'Fantasma'								 							, .T. }, ; //X3_TITSPA
		{ 'Fantasma'								   							, .T. }, ; //X3_TITENG
		{ 'Fantasma'															, .T. }, ; //X3_DESCRIC
		{ 'Fantasma'	  										   				, .T. }, ; //X3_DESCSPA
		{ 'Fantasma'										  					, .T. }, ; //X3_DESCENG
		{ '9'															   		, .T. }, ; //X3_PICTURE
		{ ''                                                                    , .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .T. }, ; //X3_USADO
		{ '"0"'																	, .T. }, ; //X3_RELACAO
		{ ''																	, .T. }, ; //X3_F3
		{ 1																		, .T. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .T. }, ; //X3_CHECK
		{ ''																	, .T. }, ; //X3_TRIGGER
		{ ''																	, .T. }, ; //X3_PROPRI
		{ 'S'																	, .T. }, ; //X3_BROWSE
		{ 'A'																	, .T. }, ; //X3_VISUAL
		{ 'R'																	, .T. }, ; //X3_CONTEXT
		{ ''																	, .T. }, ; //X3_OBRIGAT
		{ ''																	, .T. }, ; //X3_VLDUSER
		{ '0=Não;1=Sim'															, .T. }, ; //X3_CBOX
		{ '0=No;1=Si'															, .T. }, ; //X3_CBOXSPA
		{ '0=No;1=Yes'															, .T. }, ; //X3_CBOXENG
		{ ''																	, .T. }, ; //X3_PICTVAR
		{ ''																	, .T. }, ; //X3_WHEN
		{ ''																	, .T. }, ; //X3_INIBRW
		{ ''																	, .T. }, ; //X3_GRPSXG
		{ ''																	, .T. }, ; //X3_FOLDER
		{ ''																	, .T. }, ; //X3_PYME
		{ ''																	, .T. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'DG1'																	, .T. }, ; //X3_ARQUIVO
		{ '24'																	, .T. }, ; //X3_ORDEM
		{ 'DG1_LGVI'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .T. }, ; //X3_TIPO
		{ 1																		, .T. }, ; //X3_TAMANHO
		{ 0																		, .T. }, ; //X3_DECIMAL
		{ 'Fantasma'															, .T. }, ; //X3_TITULO
		{ 'Fantasma'								 							, .T. }, ; //X3_TITSPA
		{ 'Ghost'									   							, .T. }, ; //X3_TITENG
		{ 'Fantasma'															, .T. }, ; //X3_DESCRIC
		{ 'Fantasma'	  										   				, .T. }, ; //X3_DESCSPA
		{ 'Ghost'											  					, .T. }, ; //X3_DESCENG
		{ '9'															   		, .T. }, ; //X3_PICTURE
		{ ''                                                                    , .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .T. }, ; //X3_USADO
		{ '"0"'																	, .T. }, ; //X3_RELACAO
		{ ''																	, .T. }, ; //X3_F3
		{ 1																		, .T. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .T. }, ; //X3_CHECK
		{ ''																	, .T. }, ; //X3_TRIGGER
		{ ''																	, .T. }, ; //X3_PROPRI
		{ 'S'																	, .T. }, ; //X3_BROWSE
		{ 'A'																	, .T. }, ; //X3_VISUAL
		{ 'R'																	, .T. }, ; //X3_CONTEXT
		{ ''																	, .T. }, ; //X3_OBRIGAT
		{ ''																	, .T. }, ; //X3_VLDUSER
		{ '0=Não;1=Sim'															, .T. }, ; //X3_CBOX
		{ '0=No;1=Si'															, .T. }, ; //X3_CBOXSPA
		{ '0=No;1=Yes'															, .T. }, ; //X3_CBOXENG
		{ ''																	, .T. }, ; //X3_PICTVAR
		{ ''																	, .T. }, ; //X3_WHEN
		{ ''																	, .T. }, ; //X3_INIBRW
		{ ''																	, .T. }, ; //X3_GRPSXG
		{ ''																	, .T. }, ; //X3_FOLDER
		{ ''																	, .T. }, ; //X3_PYME
		{ ''																	, .T. }} ) //X3_AGRUP
		
	aAdd( aSX3, { ;
		{ 'DG0'																	, .T. }, ; //X3_ARQUIVO
		{ '19'																	, .F. }, ; //X3_ORDEM
		{ 'DG0_CDACPY'															, .T. }, ; //X3_CAMPO
		{ 'C'																	, .F. }, ; //X3_TIPO
		{ 15																	, .F. }, ; //X3_TAMANHO
		{ 0																		, .F. }, ; //X3_DECIMAL
		{ ''																	, .F. }, ; //X3_TITULO
		{ ''										 							, .F. }, ; //X3_TITSPA
		{ ''										   							, .F. }, ; //X3_TITENG
		{ ''																	, .F. }, ; //X3_DESCRIC
		{ ''			  										   				, .F. }, ; //X3_DESCSPA
		{ ''												  					, .F. }, ; //X3_DESCENG
		{ '@!'															   		, .F. }, ; //X3_PICTURE
		{ 'ExistCpo("CZ3", M->DG0_CDACPY) .And. DPR_CDACPY( M->DG0_CDACPY, "", M->DG0_CDACDV )', .T. }, ; //X3_VALID
		{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			   		, .F. }, ; //X3_USADO
		{ ''																	, .F. }, ; //X3_RELACAO
		{ ''																	, .F. }, ; //X3_F3
		{ 1																		, .F. }, ; //X3_NIVEL
		{ Chr(150) + Chr(128)													, .T. }, ; //X3_RESERV
		{ ''																	, .F. }, ; //X3_CHECK
		{ ''																	, .F. }, ; //X3_TRIGGER
		{ ''																	, .F. }, ; //X3_PROPRI
		{ ''																	, .F. }, ; //X3_BROWSE
		{ ''																	, .F. }, ; //X3_VISUAL
		{ ''																	, .F. }, ; //X3_CONTEXT
		{ ''																	, .F. }, ; //X3_OBRIGAT
		{ ''																	, .F. }, ; //X3_VLDUSER
		{ ''																	, .F. }, ; //X3_CBOX
		{ ''																	, .F. }, ; //X3_CBOXSPA
		{ ''																	, .F. }, ; //X3_CBOXENG
		{ ''																	, .F. }, ; //X3_PICTVAR
		{ ''																	, .F. }, ; //X3_WHEN
		{ ''																	, .F. }, ; //X3_INIBRW
		{ ''																	, .F. }, ; //X3_GRPSXG
		{ ''																	, .F. }, ; //X3_FOLDER
		{ ''																	, .F. }, ; //X3_PYME
		{ ''																	, .F. }} ) //X3_AGRUP
	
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
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
	
				ElseIf aEstrut[nJ][2] > 0
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )
	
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
	
				//
				// Se o campo estiver diferente da estrutura
				//
				If aSX3[nI][nJ][2]
					If  aEstrut[nJ][2] > 0 .AND. ;
						PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
						PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
						!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"
	
						cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( aEstrut[nJ][2] ) ) + ;
						" com o conteúdo" + CRLF + ;
						"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
						"que será substituído pelo NOVO conteúdo" + CRLF + ;
						"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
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
							cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
							cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
							cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF
	
							RecLock( "SX3", .F. )
							FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
							dbCommit()
							MsUnLock()
						EndIf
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
@since  13/11/2013
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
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
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" ,;
             "X6_PYME"   , "X6_VALID", "X6_INIT"}

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_DPRQIP'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Indica obrigatoriedade em ter Roteiro para'							, ; //X6_DESCRIC
	'Indica Obligatoriedd en tener Proced. para'							, ; //X6_DSCSPA
	'Indicates the Script is mandatory for'					  				, ; //X6_DSCENG
	'Especificação de Processo'												, ; //X6_DESC1
	'Especificacion de Proceso'												, ; //X6_DSCSPA1
	'Process Specification.'												, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		, ; //X6_VALID
	''																		} ) //X6_INIT

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_PCPATOR'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Indica que as operações serão geradas'									, ; //X6_DESCRIC
	'Indica que las operaciones se generaran'								, ; //X6_DSCSPA
	'Indicates the operations are individually'				  				, ; //X6_DSCENG
	'individualmente na Ordem Produção.'									, ; //X6_DESC1
	'individualmente en el Orden Produccion'								, ; //X6_DSCSPA1
	'generated in the Production Order'										, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		, ; //X6_VALID
	''																		} ) //X6_INIT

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
		If !StrTran( SX6->X6_CONTEUD, " ", "" ) == StrTran( aSX6[nI][13], " ", "" )

			cMsg := "O parâmetro " + aSX6[nI][2] + " está com o conteúdo" + CRLF + ;
			"[" + RTrim( StrTran( SX6->X6_CONTEUD, " ", "" ) ) + "]" + CRLF + ;
			", que é será substituido pelo NOVO conteúdo " + CRLF + ;
			"[" + RTrim( StrTran( aSX6[nI][13]   , " ", "" ) ) + "]" + CRLF + ;
			"Deseja substituir ? "

			If      lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX6" )
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )

				If lTodosSim
					nOpcA := 1
					lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX6 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
				EndIf

				If lTodosNao
					nOpcA := 2
					lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX6 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
				EndIf

			EndIf

			lContinua := ( nOpcA == 1 )

			If lContinua
				cTexto += "Foi alterado o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " de [" + ;
				AllTrim( SX6->X6_CONTEUD ) + "]" + " para [" + AllTrim( aSX6[nI][13] ) + "]" + CRLF
			EndIf

		Else
			lContinua := .F.
		EndIf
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
@since  13/11/2013
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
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
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  13/11/2013
@obs    Gerado por COMPADIC - V.4.12.8.1 EFS / Upd. V.4.17.7 EFS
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
	
	cTexto  += "Ínicio da Atualização" + " SIX" + CRLF + CRLF
	
	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
	             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
	// 
	// Tabela SC2
	//
	aAdd( aSIX, { ;//
		'SC2'																	, ; //INDICE
		'B'																		, ; //ORDEM
		'C2_FILIAL+C2_PRODUTO+C2_ROTEIRO'										, ; //CHAVE
		'Produto + Roteiro'														, ; //DESCRICAO
		''																		, ; //DESCSPA
		''																		, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
		
	aAdd( aSIX, { ;//
		'DG0'																	, ; //INDICE
		'5'																		, ; //ORDEM
		'DG0_FILIAL+DG0_CDACPY'								   					, ; //CHAVE
		'Prod Protótipo'														, ; //DESCRICAO
		''																		, ; //DESCSPA
		''																		, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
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
			cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		Else
			lAlt := .T.
			aAdd( aArqUpd, aSIX[nI][1] )
			If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
			    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
				cTexto += "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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
	cTexto += CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaHelp
Incluir um novo HELP

@author 	Samantha Preima
@since 		21/03/2014
/*/
//-------------------------------------------------------------------
Static Function AjustaHelp()     
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// A690MV1_ATIVO
aHelpPor := {"Parâmetro MV_PCPATOR está ativo, logo o " , "resultado do cálculo do carga máquina é ","considerado equivocado, pois não ","considera as Operações ligadas as ordens"," (SHY)"}
aHelpSpa := {"Parametro MV_PCPATOR esta activo, asi el" , " resultado del calculo del carga ","maquina se considera equivocado, porque ","no considera las Operaciones ","relacionadas a  ordenes (SHY)" }
aHelpEng := {"Parameter MV_PCPATOR is active, so the ", "machine load calculation result is ", "considered to be mistaken, as it does ", "not consider the Operations connected to", " orders (SHY)" }

PutHelp("PA690MV1_ATIVO", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Não utilizar o Cálculo do carga máquina ","e consequentemente o Apontamento Modelo ","1, uma vez que as operações da ordem","(SHY) não são consideradas."}
aHelpSpa := {"No utilice el Calculo del MRP y ", "consecuentemente el Apunte Modelo 1, una", " vez que las operaciones de orden(SHY), ", "no se consideran." }
aHelpEng := {"Do not use MRP Calculation and ", "consequently Annotation Model 1, given ", "that the operations of order (SHY) are ", "not considered." }

PutHelp("SA690MV1_ATIVO", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA300_ROTEST
aHelpPor := {"Estado da versão não permite geração " , "de roteiro."}
aHelpSpa := {"Estado de la version no permite " , "generacion de procedimiento." }
aHelpEng := {"Version status does not allows script ", "generation. " }

PutHelp("PDPRA300_ROTEST", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Versões aprovadas ou liberadas não podem" ," gerar roteiro." }
aHelpSpa := {"Versiones aprobadas o liberadas no " , "pueden generar procedimiento." }
aHelpEng := {"Approved or released versions cannot ", "generate script." }

PutHelp("SDPRA300_ROTEST", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA300_NAOROT
aHelpPor := {"Não existem operações para esta versão." }
aHelpSpa := {"No existen operaciones para esta version." }
aHelpEng := {"There is no operation for this version." }

PutHelp("PDPRA300_NAOROT", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Somente versões que possuem operações " , "podem gerar roteiro. " }
aHelpSpa := {"Solamente versiones que tienen " , "operaciones pueden generar procedimiento. " }
aHelpEng := {"Only versions that have operations can ", "generate script. " }

PutHelp("SDPRA300_NAOROT", aHelpPor, aHelpEng, aHelpSpa, .T.)   

// DPRA300_ESPECI
aHelpPor := {"Existe especificação relacionada à esta", "  Versão" }
aHelpSpa := {"Hay especificacion relacionada a esta ", " Version" }
aHelpEng := {"There is a specification related to " , " this Version" }

PutHelp("PDPRA300_ESPECI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Elimine a especificação antes de " , " eliminar a versão" }
aHelpSpa := {"Elimine la especificacion antes de " , " eliminar la version" }
aHelpEng := {"Delete the specification before " , " deleting the version" }

PutHelp("SDPRA300_ESPECI", aHelpPor, aHelpEng, aHelpSpa, .T.)   

// DPR_UPDATE001
aHelpPor := {"É necessário atualizar o dicionário." }
aHelpSpa := {"Es necesario actualizar el diccionario." }
aHelpEng := {"It is necessary to update the ", "dictionary." }

PutHelp("PDPR_UPDATE001", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Execute o compatibilizador UPDPR001" }
aHelpSpa := {"Ejecute el compatibilizador UPDPR001" }
aHelpEng := {"Execute compatibility program UPDPR001" }

PutHelp("SDPR_UPDATE001", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPR_UPDATE003
aHelpPor := {"É necessário atualizar o dicionário." }
aHelpSpa := {"Es necesario actualizar el diccionario." }
aHelpEng := {"It is necessary to update the ", "dictionary." }

PutHelp("PDPR_UPDATE003", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Execute o compatibilizador UPDPR003" }
aHelpSpa := {"Ejecute el compatibilizador UPDPR003" }
aHelpEng := {"Execute compatibility program UPDPR003" }

PutHelp("SDPR_UPDATE003", aHelpPor, aHelpEng, aHelpSpa, .T.) 

// DPRA300_ROTPRO
aHelpPor := {"Versão não possui Produto Protótipo", " informado" }
aHelpSpa := {"Version no posee producto prototipo", " informado" }
aHelpEng := {"Version does not have prototype product", " entered" }

PutHelp("PDPRA300_ROTPRO", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Somente é possivel gerar roteiro para ", "Versões com Produto Protótipo informado." }
aHelpSpa := {"Solamente se puede generar procedimiento", " para versiones con producto prototipo ", "informado." }
aHelpEng := {"It is only possible to generate script ", "for versions with prototype product ", "entered." }

PutHelp("SDPRA300_ROTPRO", aHelpPor, aHelpEng, aHelpSpa, .T.)     

// DPRA100_REPLI6
aHelpPor := {"Já existe um Produto Desenvolvido ", "utilizando este código como Produto", " Destino." }
aHelpSpa := {"Ya existe un producto desarrollado ", "utilizando este codigo como producto ", "destino." }
aHelpEng := {"There is a developed product using this", " code as target product."   }

PutHelp("PDPRA100_REPLI6", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Informe outro produto Protótipo" }
aHelpSpa := {"Informe otro producto prototipo" }
aHelpEng := {"Enter other prototype product" }

PutHelp("SDPRA100_REPLI6", aHelpPor, aHelpEng, aHelpSpa, .T.)    

// DPRA340_NOACPY
aHelpPor := {"Alguma versão selecionada não possui ","produto protótipo informado no cadastro."}
aHelpSpa := {"Alguna version seleccionada no tiene ", "producto prototipo informado en el ", "archivo."}
aHelpEng := {"Some version selected has no prototype", " product entered in the register."}
PutHelp("PDPRA340_NOACPY", aHelpPor, aHelpEng, aHelpSpa, .T.)

aHelpPor := {"Verifique e informe um produto protótipo"," para todas versões selecionadas."}
aHelpSpa := {"Verifique e informe un producto ", "prototipo para todas las versiones ", "seleccionadas."}
aHelpEng := {"Check and enter a prototype product for", " all selected versions."}
PutHelp("SDPRA340_NOACPY", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA300_DPRQIP
aHelpPor := {"Integração Inspeção de Processos (QIP) x", " DPR (MV_DPRQIP) não está ativa."}
aHelpSpa := {"Integracion inspeccion de procesos (QIP)", " vs. DPR (MV_DPRQIP) no esta activa."}
aHelpEng := {"Integration Inspection of Processes ", "(QIP) x Material (MV_QIPMAT) is not ", "active. "}
PutHelp("PDPRA300_DPRQIP", aHelpPor, aHelpEng, aHelpSpa, .T.)

aHelpPor := {"Não será possível gerar roteiro sem que ", "o parâmetro MV_DPRQIP seja ativado."}
aHelpSpa := {"No se puede generar informe sin que se ", "active el parametro MV_DPRQIP."}
aHelpEng := {"You cannot generate the script without ", "parameter MV_DPRQIP is activated."}
PutHelp("SDPRA300_DPRQIP", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA330_CANCEL
aHelpPor := {"Processo cancelado"}
aHelpSpa := {"Proceso anulado"}
aHelpEng := {"Process canceled"}
PutHelp("PDPRA330_CANCEL", aHelpPor, aHelpEng, aHelpSpa, .T.)

// ISPRODPROT 
aHelpPor := {"Este produto é um protótipo e de uso " , "reservado do módulo Desenvolvedor de ","Produtos (DPR)." } 
aHelpSpa := {"Este producto es un prototipo y de uso " , "reservado del modulo Desarrollador de ","Productos (DPR)." } 
aHelpEng := {"This product is a prototype and is " , "Products Developer module use only." }  

PutHelp("PISPRODPROT", aHelpPor, aHelpEng, aHelpSpa, .T.)   

// PRODPROTOT 
aHelpPor := {"Este produto está sendo usado como ", "protótipo no ambiente Desenvolvedor de ", "Produtos." } 
aHelpSpa := {"Este producto esta usandose como ", "prototipo en el entorno Desarrollador de", " productos." } 
aHelpEng := {"This product is in use as a prototype in", " the Products Development environment." }  

PutHelp("PPRODPROTOT", aHelpPor, aHelpEng, aHelpSpa, .T.)   

aHelpPor := {"Revise o cadastro de Produtos ", "Desenvolvidos no ambiente Desenvolvedor ", "de Produtos."} 
aHelpSpa := {"Revise el archivo de productos ", "desarrollados en el entorno ", "Desarrollador de productos."} 
aHelpEng := {"Revise the register of Products ", "Developed in the Product Development ", "environment."} 

PutHelp("SPRODPROTOT", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA340_ABERTA
             
aHelpPor := {"Existem ordens de produção abertas para " , "o produto desenvolvido ou para os", " componentes do produto selecionado."}
aHelpSpa := {"Existen ordenes de produccion abiertas " , "para producto desarrollado o " , "componentes del producto seleccionado."}
aHelpEng := {"There are pending production orders for " , "select product components."}

PutHelp("PDPRA340_ABERTA", aHelpPor, aHelpEng, aHelpSpa, .T.)

aHelpPor := {"Encerre as ordens abertas do produto ", "desenvolvido ou dos componentes da " , "versão selecionada."}
aHelpSpa := {"Finalice las ordenes abiertas del ", "producto desarrollado o los componentes" , " de la version seleccionada."}
aHelpEng := {"Close the pending orders of the selected ", "version components."}

PutHelp("SDPRA340_ABERTA", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA340_OPABER

aHelpPor := {"Existe uma ordem de produção aberta para", " o produto selecionado." }
aHelpSpa := {"Existe una orden de produccion abierta", " para el producto seleccionado."}
aHelpEng := {"There is a pending production order for", " the selected product." }

PutHelp("PDPRA340_OPABER", aHelpPor, aHelpEng, aHelpSpa, .T.)

aHelpPor := {"Encerre a ordem aberta para o produto", " protótipo da versão selecionada."}
aHelpSpa := {"Finalice la orden abierta para el", " producto prototipo de la version ", "seleccionada."}
aHelpEng := {"Close the pending order for the ", "prototype product of the selected", " version."}

PutHelp("SDPRA340_OPABER", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA340QTD
             
aHelpPor := {"Quantidade informada está inválida."}
aHelpSpa := {"Cantidad informada esta invalida."}
aHelpEng := {"Quantity indicated is not valid."}

PutHelp("PDPRA340QTD", aHelpPor, aHelpEng, aHelpSpa, .T.)
             
aHelpPor := {"Informe uma quantidade maior do que zero."}
aHelpSpa := {"Informe una cantidad mayor que cero."}
aHelpEng := {"Enter a greater amount than zero."}

PutHelp("SDPRA340QTD", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA340_NRTPCP

aHelpPor := {"O roteiro associado a esta versão não", " existe no módulo PCP."}
aHelpSpa := {"El procedimiento asociado a esta version", " no existe en el modulo PCP."}
aHelpEng := {"The script associated to this version ", "does not exist at PCP module."}

PutHelp("PDPRA340_NRTPCP", aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA100_ALTDES

aHelpPor := {"Não é permitido alterar Grupo de estoque", " e família pois existe ficha técnica ", "para este produto."}
aHelpSpa := {}
aHelpEng := {'It is not allowed to edit stock and ", "family Group because there is a ", "technical form for this product.'}

PutHelp('PDPRA100_ALTDES', aHelpPor, aHelpEng, aHelpSpa, .T.)

// DPRA300_ALTOPE

aHelpPor := {"Há ficha técnica ligada àlguma máquina ", "que na alteração das operações invalidou", " os registros"}
aHelpSpa := {}
aHelpEng := {}

PutHelp('PDPRA300_ALTOPE', aHelpPor, aHelpEng, aHelpSpa, .T.)

aHelpPor := {"Verifique as fichas técnicas que possuem", " recursos. Estes recursos devem existir ", "em alguma operação"}
aHelpSpa := {}
aHelpEng := {}

PutHelp('SDPRA300_ALTOPE', aHelpPor, aHelpEng, aHelpSpa, .T.)

Return Nil

/*
	Objeto para auxiliar a alteração do campo reserva da SX3.
	Ex:
		Local oAltReserv := AltReserv():New()
		oAltReserv:SetField('FL1_TESTE'):SetReserv('NOME', .T.):SetReserv('OBRIGATORIO', .F.)
		oAltReserv:SetField('FL2_TESTE'):SetReserv('ORDEM', .T.)
		oAltReserv:SetReserv('USO', .T.) // Irá alterar para o FL2_TESTE
		oAltReserv:Commit() // Efetiva as alterações na sx3
		//---
		oAltReserv:SetField('FL1_TESTE'):SetReserv('NOME', .F.):Commit();
		:SetReserv('OBRIGATORIO', .T.):Commit()//Apenas Nome sera atualizado, apos o Commit, os fields setados são limpos

*/
Class AltReserv
	
	Var aStruct
	Var aFieldList
	Var cCurrField
	Var nCurrPos

	Var cIdName 
	Var cIdType
	Var cIdSize
	Var cIdDec
	Var cIdOrd
	Var cIdReq
	Var cIdUse

	Method New() Constructor
	Method resetStruct()
	Method SetField(xKey)
	Method FindField(cKey)
	Method SetReserv(cReservKey, xVal)
	Method Commit()
	Method BuildReserv(uReserv, aParams)
	Method MapByStruct(aParams)
	Method MngReservVal(cOrigVal, xVal)

EndClass

Method New() Class AltReserv

	::cIdOrd	:= 'ORDEM'
	::cIdDec	:= 'DECIMAL'
	::cIdUse	:= 'USO'
	::cIdReq	:= 'OBRIGATORIO'
	::cIdName	:= 'NOME'
	::cIdType	:= 'TIPO'
	::cIdSize	:= 'TAMANHO'

	::resetStruct()

Return Self

Method resetStruct() Class AltReserv

	Local nIt			:= 0
	Local aReservFields	:= {::cIdName, ::cIdType, ::cIdSize, ::cIdDec, ::cIdOrd, ::cIdReq, ::cIdUse}

	::aStruct		:= {}
	::aFieldList	:= {}

	For nIt := 1 To Len(aReservFields)
		AADD(::aStruct, {aReservFields[nIt], Nil})
	Next

Return Self

/*
	Cria o field e posiciona como corrente 
	no objeto, ou se existir, apenas posiciona.
*/
Method SetField(xKey) Class AltReserv	

	Local aDefStru := {}
	Default xKey := Nil	

	aDefStru := ACLONE(::aStruct)
	
	If(VALTYPE(xKey) == "C" .AND. xKey != "")
		xKey := UPPER(xKey)
		If ::FindField(xKey) == .F.			
			aAdd(::aFieldList, {xKey, aDefStru})
			
			::cCurrField := xKey
			::nCurrPos := Len(::aFieldList)		
		EndIf
	EndIf

Return Self

/*
 	Verifica se o field ja foi usado previamente, e se foi,
	posiciona o field como corrente do objeto.
*/
Method FindField(cKey) Class AltReserv
	
	Local lFound	:=	.F.
	Local nI	:=	nAt	:= 0

	If Len(::aFieldList) > 0
		aEval(::aFieldList, { | aHolder | nI++, If(aHolder[1] == cKey, nAt := nI, Nil) })
		If nAt > 0
			::cCurrField	:= cKey
			::nCurrPos		:= nAt
			lFound			:= .T.
		EndIf
	EndIf

Return lFound

/* Aplica o valor para o field posicionado como corrente.  */
Method SetReserv(cReservKey, xVal) Class AltReserv

	Local cParamType := ""

	Default xVal := Nil
	cParamType := ValType(xVal)

	If ValType(cReservKey) == "C" .AND. (cParamType == "U" .or. cParamType == "L") .AND. Len(::aFieldList) > 0 .AND. ::nCurrPos > 0
		cReservKey := UPPER(cReservKey)
		aEval(::aFieldList[::nCurrPos][2], { | aHolder | If(aHolder[1] == cReservKey, aHolder[2] := xVal, Nil) })
	EndIf

Return Self

/* Metodo que atualiza a SX3, resetando o objeto ao final do processamento. */
Method Commit() Class AltReserv

	Local nI		:= 0
	Local cReserv	:= ""

	If Len(::aFieldList) > 0

		SX3->(dbGoTop())
		SX3->(dbSetOrder( 2 ))

		For nI := 1 To Len(::aFieldList)			
			If SX3->( dbSeek(::aFieldList[nI][1]) )

				cReserv := ::BuildReserv(SX3->X3_RESERV, ::aFieldList[nI][2])
				
				SX3->(RLOCK())
				SX3->X3_RESERV := cReserv

			EndIf
		Next
		
		SX3->(dbUnlock())
		SX3->(dbCommit())
	
	::resetStruct()

	EndIf

Return Self

/*
	Ordem da string do campo reserva:
		1 - Nome
		2 - Tipo
		3 - Tamanho
		4 - Decimal
		5 - Ordem
		6 - Obrigatorio
		7 - Uso
*/
Method BuildReserv(uReserv, aParams) Class AltReserv

	Local aMappedParams := ::MapByStruct(aParams)

	Local cReservAux := cReserv := ""

	cReservAux := Left( Bin2Str(uReserv) , 16 )
	cReserv += SubStr( cReservAux, 1, 1 )

	cReserv += ::MngReservVal( SubStr(cReservAux, 2, 1), aMappedParams[1])
	cReserv += ::MngReservVal( SubStr(cReservAux, 3, 1), aMappedParams[2])
	cReserv += ::MngReservVal( SubStr(cReservAux, 4, 1), aMappedParams[3])
	cReserv += ::MngReservVal( SubStr(cReservAux, 5, 1), aMappedParams[4])

	cReserv += SubStr(cReservAux, 6, 1)

	cReserv += ::MngReservVal( SubStr(cReservAux, 7, 1), aMappedParams[5])
	cReserv	+= ::MngReservVal( SubStr(cReservAux, 8, 1), aMappedParams[6])

	cReserv	+= SubStr(cReservAux, 9 , 1)

	cReserv	+= ::MngReservVal( SubStr(cReservAux, 10, 1), aMappedParams[7])

	cReserv	+= SubStr(cReservAux, 11, 6)

	cReserv	:= Left(FirstBitOff(cReserv) , 8 )

Return X3Reserv(cReserv)

/* Metodo para certificar que os valores estão posicionados de 
	acordo com a estrutura necessario na função BuildReserv.*/
Method MapByStruct(aParams) Class AltReserv

	Local nIt := 0
	Local nStruLen := Len(::aStruct)
	Local aMappedParams := ARRAY(nStruLen)

	For nIt := 1 To nStruLen
		Do Case

			Case aParams[nIt][1] == ::cIdName
				aMappedParams[1] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdType
				aMappedParams[2] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdSize
				aMappedParams[3] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdDec
				aMappedParams[4] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdOrd
				aMappedParams[5] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdReq
				aMappedParams[6] := aParams[nIt][2]

			Case aParams[nIt][1] == ::cIdUse
				aMappedParams[7] := aParams[nIt][2]

		EndCase
	Next

Return aMappedParams

/*	Retorna o valor que sera inserido.
	Valor original(Nill), Ativo(.T.) == "x", Desativo(.F.) == " " */
Method MngReservVal(cOrigVal, xVal) Class AltReserv

	Local cReservVal := cOrigVal

	If VALTYPE(xVal) == "L"
		cReservVal := If(xVal == .T., "x", " ")
	EndIf

Return cReservVal