#Include 'RwMake.Ch'
#Include 'Ap5Mail.Ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATA6 ³ Autor ³ Felipe Geraldo          ³ Data ³ 14/11/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia tabela de precos por email - Rotina Reescrita            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Sigafat - Faturamento - Depto.Comercial - Chamado: 306119      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista   ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³27/05/15³322845 ³ NAO TRAZ REGISTRO NAO ATIVO NA TABELA PC8   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³29/01/16³ 303631³ PROJETO A002/14 - UC DE CADASTRO            ³±±
±±³Geraldo     ³        ³       ³ Utiliza somente o SA1010 e sem filial		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFATA6()

//VARIAVEIS LOCAIS
Local _cContAuth := ALLTRIM(PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 )) 	// Conta Autenticacao
Local _cPswAuth  := ALLTRIM(PadR(Trim( GetMV( 'MV_RELAPSW',, '' ) ), 50 )) 	// Senha Autenticacao
Local _lAuth     := GetMV( 'MV_RELAUTH',, .F. )        						// Tem Autenticacao ?
Local _lRet2     := .T.                                           				// Controle da autenticacao
Local _cServer   := Alltrim(PadR(Trim( GetMV( 'MV_RELSERV',, '' ) ), 50 )) 	// mail.crowncork.com.br
Local _cSUBJECT  :=  ""
Local _cPassword := PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ) 	// crw587
Local _cEnvia    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) 	// informatica@crowncork.com.br
Local _cEnvia    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) 	// informatica@crowncork.com.br
Local _lConectou := .T.                                           	// Informa se conectou servidor SMTP
Local _lEnviado  := .f.
Local _cFiles    := ""
Local _nY := 1
Local _cRecebe   := Space(200)

//VARIAVEIS PRIVADAS
Private _lRet := .f.
Private _cEol := CHR(13)+CHR(10)  
Private _cMensagem := ""
Private _dDataRef  := StoD("")
Private _dDataFre  := StoD("")

@ 200,1 TO 380,380 DIALOG oACDlg TITLE OemToAnsi("Price List - Envio por E-mail")
@ 02,10 TO 085,180
@ 10,018 Say "Dt Ref Tabela:"
@ 10,058 Get _dDataRef  Size 50,50
@ 25,018 Say "Dt Ref Fretes:"
@ 25,058 Get _dDataFre  Size 50,50  
@ 40,018 Say "Destinatario:"
@ 40,058 Get _cRecebe Picture "@S200" Size 100,50
@ 60,130 BMPBUTTON TYPE 01 ACTION Close(oACDlg)
Activate Dialog oACDlg Centered          

_cRecebe   := ALLTRIM(_cRecebe)
_cPassword := ALLTRIM(_cPassword)
_cEnvia    := ALLTRIM(_cEnvia)
_cPassword := Alltrim(PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ))
_cEnvia    := Alltrim(PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ))
	
If Empty(_cRecebe) .OR. Empty(_cEnvia) .or. _dDataRef == ctod("00/00/00")
   MsgAlert("Nem todos os campos foram preenchidos. E-mail não será enviado.")
   Return
Endif

If MsgYesNo("Sera enviado para " + _cRecebe)

	//Titulo do e-mail
	_cSUBJECT := "Price List - " + Alltrim(CMonth(_dDataRef)) + "/" + Str(Year(_dDataRef),4)

	//Monta o cabecalho  
	FATA6CAB()

	//Monta o corpo da mensagem com as tabelas de preco
	Processa (  { || FATA6TAB() } )
	
	//Monta o corpo da mensagem com as tabelas de frete
	If !Empty(_dDataFre)
		Processa (  { || FATA6FRE() } )	
	EndIf

	//Monta o rodape
	FATA6FIM()

	//Conecta no servidor de email
	CONNECT SMTP SERVER _cServer ACCOUNT _cEnvia PASSWORD _cPassword Result _lConectou    
   
	//Se conseguiu conectar
	If !_lConectou
		MsgAlert("Problemas na conexao com o servidor de E-Mail - " + _cServer)
		Return
	Endif

	//Autenticacao
	If _lAuth
		If ! ( _lRet2 := MailAuth( _cContAuth, _cPswAuth )	 ) //Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
			If !_lRet2
				nA := At( '@', _cContAuth )
				_cContAuth := If( nA > 0, SubStr( _cContAuth, 1, nA - 1 ), _cContAuth )
				If !( _lRet2  := MailAuth( _cContAuth, _cPswAuth ) ) //Se nao conseguiu fazer a Autenticacao usando o E-mail completo,tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
					ApMsgAlert( 'Não conseguiu autenticar conta ( ' + _cContAuth + ' ) ')
					DISCONNECT SMTP SERVER
					Return  .F.
				EndIf			
			EndIf
		EndIf
	EndIf

	//Confirmacao de leitura
	ConfirmMailRead( .F. )
   
	//Envia o email
	If _lRet
    	SEND MAIL FROM _cEnvia;
        TO _cRecebe;
        SUBJECT _cSUBJECT ;
        BODY _cMensagem ;
        ATTACHMENT _cFiles;
  	    RESULT _lEnviado  
		If _lEnviado
			MsgAlert("E-Mail enviado com sucesso.")
		Else
			_cMensagem := ""
			GET MAIL ERROR _cMensagem 
			Alert(_cMensagem)
		Endif
	Else   
		MsgAlert("Nao existem lista de precos para enviar o E-Mail.")
	Endif

	//Desconecta do servidor de email
	DISCONNECT SMTP SERVER Result _lDisConectou

	If !_lDisConectou
		MsgAlert("Falha na desconexao com servidor de E-Mail - " + _cServer)
	Endif

Endif   

Return()
                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FATA6CAB ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta Cabecalho                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FATA6CAB()

_cMensagem += '<html xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns="http://www.w3.org/TR/REC-html40"> '
_cMensagem += '<head> '
_cMensagem += '<meta http-equiv="Content-Language" content="pt-br"> '
_cMensagem += '</head> '
_cMensagem += '<body> '

//Logotipo
_cMensagem += '<img src="http://www.crownembalagens.com.br/imagens/logo.png"> '

//Cabecalho
_cMensagem += '<p align="center"><b>&nbsp;REPORT OF COMPETITIVE ACTIVITY AND REQUEST FOR CUSTOMERS PRICING APPROVAL</b></p> '
_cMensagem += '<p align="center"><b>' + Alltrim(CMonth(_dDataRef)) + '/' + Str(Year(_dDataRef),4) + '</b></p> '

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FATA6TAB ³AUTOR: ³Jose Francisco         ³DATA: ³ 21/11/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta Tabelas de acordo com as centralizadas				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FATA6TAB()

Local _cQuery    := ""
Local _cCodTab   := ""
Local _nQtdRegua := 0

//Verifica se o alias esta em uso
If Select("TRBPC9") > 0
	TRBPC9->(dbCloseArea())
EndIf
	
//Filtra os registros
_cQuery := " SELECT PC9_CODTAB " + _cEol
_cQuery += " FROM " + RetSqlName("PC9") + " PC9 " + _cEol
_cQuery += " WHERE PC9_FILIAL = '" + xFilial("PC9") + "'" + _cEol
_cQuery += " AND SUBSTR(PC9_DATADE,1,6) = '" + Str(Year(_dDataRef),4) + Strzero(Month(_dDataRef),2) + "'" + _cEol
_cQuery += " AND PC9_APROVA = 'S' "
_cQuery += " AND PC9.D_E_L_E_T_ = ' ' "
_cQuery += " GROUP BY PC9_CODTAB "
_cQuery += " ORDER BY PC9_CODTAB "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFATA6_1.SQL",_cQuery)
dbUseArea( .T. , "TopConn" , TCGenQry(,,_cQuery), "TRBPC9" , .F. , .F. )

dbSelectArea("TRBPC9")
TRBPC9->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
TRBPC9->(dbGoTop())
ProcRegua(_nQtdRegua)
While TRBPC9->(!Eof())

	//Incrementa a regua de processamento
	IncProc("Verificando Tabela de Preço: " + Alltrim(TRBPC9->PC9_CODTAB) )
	
	If TRBPC9->PC9_CODTAB <> _cCodTab
	
		_lRet := .T.
		_cCodTab := TRBPC9->PC9_CODTAB
		_cMensagem += '<table border="2" width="850" id="table1" height="106"> '
		_cMensagem += '<!-- MSTableType="layout" --> '
		_cMensagem += '<tr> '
		_cMensagem += '<td colspan="2" valign="top"> '
		_cMensagem += '<p align="center"><b>CEMA/ARUMÃ</b></td> '
		_cMensagem += '<td colspan="50" valign="top" height="23"> '
		_cMensagem += '<p align="center"><b>Net Price US$</b></td> '
	    _cMensagem += '</tr> '
		_cMensagem += '<tr> '
		_cMensagem += '<td colspan="2" valign="top"> '
		_cMensagem += '<p align="center"><b>Customer Group</b></td> '  
	
		FATA6PRO(_cCodTab)
		
		_cMensagem += '</table> '
		_cMensagem += '<p>&nbsp;</p> '

	EndIf

	dbSelectArea("TRBPC9")
	TRBPC9->(dbSkip())

End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FATA6PRO ³AUTOR: ³Jose Francisco         ³DATA: ³ 21/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Processa dados para envio do email					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FATA6PRO(_cCodTab)

Local _cQuery   := ""
Local _aDados   := {}
Local _aVrlKitT := {}
Local _aVrlKitP := {}
Local _nCntAux  := 0
Local _nValLata := 0
Local _lTemLTra := .F.
Local _lTemTTra := .F.
Local _lTemLPro := .F.
Local _lTemTPro := .F.

//Verifica se o alias esta em uso
If Select("TRBPCA") > 0
	TRBPCA->(dbCloseArea())
EndIf
	
//Filtra os registros
_cQuery := " SELECT * " + _cEol
_cQuery += " FROM " + RetSqlName("PCA") + " PCA " + _cEol
_cQuery += " WHERE PCA_FILIAL = '" + xFilial("PCA") + "'" + _cEol
_cQuery += " AND PCA_CODTAB = '" + _cCodTab + "' " + _cEol
_cQuery += " AND PCA.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY PCA_GRPPRO,PCA_ITEM "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFATA6_2.SQL",_cQuery)
dbUseArea( .T. , "TopConn" , TCGenQry(,,_cQuery), "TRBPCA" , .F. , .F. )

//PRIMEIRO LACO ADICIONA AS COLUNAS
dbSelectArea("TRBPCA")
TRBPCA->(dbGoTop())
While TRBPCA->(!Eof())

	//POSICIONA SBM
	dbSelectArea("SBM")
	dbSetOrder(1)
	dbSeek( xFilial("SBM") + TRBPCA->PCA_GRPPRO )
	
	//POSICIONA PBO
	dbSelectArea("PBO")
	dbSetOrder(1)
	dbSeek( xFilial("PBO") + Alltrim(Str(SBM->BM_A_TAM)) )

	//POSICIONA SX5 - SUB GRUPO	
	dbSelectArea("SX5")
	dbSetOrder(1)
	dbSeek( xFilial("SX5") + "ZO" + SBM->BM_A_STIPO )
	
	//ADICIONA AS PA`S NO HTML
	_cMensagem += '<td valign="top" align="center"><b>' + Alltrim(TRBPCA->PCA_DESCGR) + ' </b></td> '	
    
	//VERIFICA SE TEM KIT TRADIICONAL E PROMOCIONAL
	If SBM->BM_A_TIPO == "L"

		If SBM->BM_A_STIPO == "T"

   			_lTemLTra := .T.
   			If aScan(_aVrlKitT ,{ |x| x[3] == SBM->BM_A_TAM }) = 0
	   			Aadd(_aVrlKitT,{"L",TRBPCA->PCA_VLRPRO,SBM->BM_A_TAM,Alltrim(PBO->PBO_A_DESC) })
	   		EndIf

		ElseIf SBM->BM_A_STIPO == "P"

			_lTemLPro := .T.
   			If aScan(_aVrlKitP ,{ |x| x[3] == SBM->BM_A_TAM }) = 0			
	   			Aadd(_aVrlKitP,{"L",TRBPCA->PCA_VLRPRO,SBM->BM_A_TAM,Alltrim(PBO->PBO_A_DESC) })
	   		EndIf

		EndIf

	ElseIf SBM->BM_A_TIPO == "T"

		If SBM->BM_A_STIPO == "T"

   			_lTemTTra := .T.
   			If aScan(_aVrlKitT ,{ |x| x[3] == SBM->BM_A_TAM }) = 0			
	   			Aadd(_aVrlKitT,{"T",TRBPCA->PCA_VLRPRO,SBM->BM_A_TAM,Alltrim(PBO->PBO_A_DESC) })
	   		EndIf

		ElseIf SBM->BM_A_STIPO == "P"

			_lTemTPro := .T.
   			If aScan(_aVrlKitP ,{ |x| x[3] == SBM->BM_A_TAM }) = 0			
	   			Aadd(_aVrlKitP,{"T",TRBPCA->PCA_VLRPRO,SBM->BM_A_TAM,Alltrim(PBO->PBO_A_DESC) })
	   		EndIf

		EndIf

	EndIf

	//PROXIMO REGISTRO
	dbSelectArea("TRBPCA")
	TRBPCA->(dbSkip())

End

//SE TEM KIT TRADICIONAL
If _lTemLTra .AND. _lTemTTra
	//ADICIONA KITS TRADICIONAL NO HTML
	For _ni:=1 To Len(_aVrlKitT)
		If _aVrlKitT[_ni,1] == "L"
			For _nj:=1 To Len(_aVrlKitT)
				If _aVrlKitT[_nj,1] == "T"
					_cMensagem += '<td valign="top" align="center"><b>' + "KIT TRADICIONAL " + Alltrim(_aVrlKitT[_ni,4]) + " " + Alltrim(_aVrlKitT[_nj,4]) + '</b></td> '	
				End
			Next _nj
		EndIf
	Next _ni
EndIf

//SE TEM KIT PROMOCIONAL
If _lTemLPro .AND. _lTemTPro
	//ADICIONA KITS PROMOCIONAL NO HTML
	For _ni:=1 To Len(_aVrlKitP)
		If _aVrlKitP[_ni,1] == "L"
			For _nj:=1 To Len(_aVrlKitP)
				If _aVrlKitP[_nj,1] == "T"
					_cMensagem += '<td valign="top" align="center"><b>' + "KIT PROMOCIONAL " + Alltrim(_aVrlKitP[_ni,4]) + " " + Alltrim(_aVrlKitP[_nj,4]) + '</b></td> '	
				End
			Next _nj
		EndIf
	Next _ni
EndIf

//ADICIONA PTAX NO HTML
_cMensagem += '<td valign="top" align="center"><b>'+"PTAX"+'</b></td> '
_cMensagem += '</tr> '
_nCntAux := 1

//SEGUNDO LACO ADICIONA OS DADOS
dbSelectArea("TRBPCA")
TRBPCA->(dbGoTop())
While TRBPCA->(!Eof())

	//POSICIONA PC9
	dbSelectArea("PC9")
	dbSetOrder(1)
	dbSeek( xFilial("PC9") + _cCodTab )

	If _nCntAux = 1
		//ADICIONA DADOS NO HTML
		_cMensagem += '<td width="250" valign="top">' + Alltrim(PC9->PC9_DESCRI) + '</td> '
		_cMensagem += '<td width="250" valign="top">' + Alltrim(PC9->PC9_GRPCLI) + '</td> '
	EndIf
	_cMensagem += '<td width="130" valign="top" align="right">' + Alltrim(Transform(TRBPCA->PCA_VLRPRO,"@E 9,999.9999")) + '</td> '

	//PROXIMO REGISTRO
	_nCntAux++
	dbSelectArea("TRBPCA")
	TRBPCA->(dbSkip())

End

//ADICIONA VALORES DOS KITS NO HTML
If _lTemLTra .AND. _lTemTTra
	For _nk:=1 To Len(_aVrlKitT)
		If _aVrlKitT[_nk,1] == "L"
			_nValLata := _aVrlKitT[_nk,2]
			For _nl:=1 To Len(_aVrlKitT)
				If _aVrlKitT[_nl,1] == "T"
					_cMensagem += '<td width="130" valign="top" align="right">' + Alltrim(Transform(_nValLata + _aVrlKitT[_nl,2],"@E 9,999.9999")) + '</td> '
				EndIf
			Next _nl
		EndIf
	Next _nk
EndIf

//ADICIONA VALORES DOS KITS NO HTML
If _lTemLPro .AND. _lTemTPro
	For _nk:=1 To Len(_aVrlKitP)
		If _aVrlKitP[_nk,1] == "L"
			_nValLata := _aVrlKitP[_nk,2]
			For _nl:=1 To Len(_aVrlKitP)
				If _aVrlKitP[_nl,1] == "T"
					_cMensagem += '<td width="130" valign="top" align="right">' + Alltrim(Transform(_nValLata + _aVrlKitP[_nl,2],"@E 9,999.9999")) + '</td> '
				EndIf
			Next _nl
		EndIf
	Next _nk
EndIf

//ADICIONA PTAX NO HTML
_cMensagem += '<td width="130" valign="top" align="right">' + Alltrim(Transform(PC9->PC9_PTAX,"@E 9,999.9999")) + '</td> '

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FATA6FRE ³AUTOR: ³Jose Francisco         ³DATA: ³ 25/11/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta Tabelas de frete 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FATA6FRE()

Local _cQuery    := ""
Local _cQuery1   := ""
Local _cCodTab   := ""
Local _cEmpFil   := ""
Local _cEmpAtu   := ""
Local _cFilAtu   := ""
Local _aEmpFil   := {}
Local _nY := 1
Local _nQtdRegua := 0

//ARQUIVO DE FILIAIS QUE UTILIZAM O PROCESSO
If File("EMPJOBFINCOM.PAR")   

   FT_FUSE("EMPJOBFINCOM.PAR")                          	//ABRE ARQUIVO
   FT_FGOTOP()                                          	//INICIO DO ARQUIVO
   While !FT_FEOF()
          _cEmpFil := FT_FREADLN()                      	//FACA ENQUANTO NAO FOR FIM DE ARQUIVO
		   FOR _nW := 1 to ( Len(_cEmpFil) / 4)
	           AAdd(_aEmpFil, Substr(_cEmpFil,_nY,4)) 		//LENDO LINHA
		       _nY := _nY + 4
	       Next _nW
	      FT_FSKIP()                  						//PROXIMO REGISTRO NO TXT
   EndDo
   FT_FUSE()                          						//FECHA O ARQUIVO TXT

Endif

//TAMANHO DA REGUA
ProcRegua(Len(_aEmpFil))

//EXECUTA PARA TODAS AS FILIAIS
For _nZ := 1 To Len(_aEmpFil)

	_cEmpAtu := Substr(_aEmpFil[_nZ],1,2)
	_cFilAtu := Substr(_aEmpFil[_nZ],3,2)
	
	//Incrementa a regua de processamento
	IncProc("Lendo Tabela de Fretes da filial: " + _cEmpAtu + "/" + _cFilAtu )

	//Verifica se o alias esta em uso
	If Select("TRBPC8") > 0
		TRBPC8->(dbCloseArea())
	EndIf
		
	//Filtra os registros
	_cQuery := " SELECT * " + _cEol
	_cQuery += " FROM PC8" + _cEmpAtu + "0 PC8 " + _cEol
	_cQuery += " WHERE PC8_FILIAL = '" + _cFilAtu + "'" + _cEol
	_cQuery += " AND PC8_DATADE <= '" + DtoS(_dDataFre) + "'" + _cEol
	_cQuery += " AND PC8_DATATE >= '" + DtoS(_dDataFre) + "'" + _cEol
	_cQuery += " AND PC8_APROVA = 'S' "
	_cQuery += " AND PC8_ATIVA = 'S' "  // RICARDO LIMA - 27/05/15
	_cQuery += " AND PC8.D_E_L_E_T_ = ' ' "
	_cQuery += " ORDER BY PC8_CODTAB , PC8_ITEM "
	_cQuery := ChangeQuery(_cQuery)
	MemoWrite("\SYSTEM\QUERY\ALUFATA6_3.SQL",_cQuery)
	dbUseArea( .T. , "TopConn" , TCGenQry(,,_cQuery), "TRBPC8" , .F. , .F. )
	
	dbSelectArea("TRBPC8")
	TRBPC8->(dbGoTop())
	If TRBPC8->(!Eof())
	
		_cCodTab := TRBPC8->PC8_CODTAB
		_cMensagem += '<table border="2" width="850" id="table1" height="106"> '
		_cMensagem += '<!-- MSTableType="layout" --> '
		_cMensagem += '<tr> '
		_cMensagem += '<td colspan="2" valign="top"> '
		If _cEmpAtu + _cFilAtu == "0101"
			_cMensagem += '<p align="center"><b>CEMA MANAUS</b></td> '
		ElseIf _cEmpAtu + _cFilAtu == "0102"
			_cMensagem += '<p align="center"><b>CEMA CABREÚVA</b></td> '
		ElseIf _cEmpAtu + _cFilAtu == "0104"	
			_cMensagem += '<p align="center"><b>CEMA PONTA GROSSA</b></td> '
		ElseIf _cEmpAtu + _cFilAtu == "0301"		
			_cMensagem += '<p align="center"><b>ARUMÃ ESTÂNCIA</b></td> '
		ElseIf _cEmpAtu + _cFilAtu == "0303"			
			_cMensagem += '<p align="center"><b>ARUMÃ TERESINA</b></td> '
		Else
			_cMensagem += '<p align="center"><b>CEMA/ARUMÃ</b></td> '
		EndIf
		_cMensagem += '<td colspan="2" valign="top" height="23"> '
		_cMensagem += '<p align="center"><b>FRETE</b></td> '
		_cMensagem += '</tr> '
		_cMensagem += '<tr> '
		_cMensagem += '<td colspan="2" valign="top"> '
		_cMensagem += '<p align="center"><b>CUSTOMER</b></td> '  
		_cMensagem += '<td valign="top" align="center"><b>TIPO</b></td> '
		_cMensagem += '<td valign="top" align="center"><b>VALOR R$</b></td> '			
		_cMensagem += '</tr> '
	
		While TRBPC8->(!Eof())
		
			If TRBPC8->PC8_CODTAB = _cCodTab
			
				//Verifica se o alias esta em uso
				If Select("TRBSA1") > 0
					TRBSA1->(dbCloseArea())
				EndIf
				
				//BUSCA DADOS DO CLIENTE
				//Felipe - 29/01/16 - 303631 - Utiliza somente o SA1010 e sem filial
				_cQuery1 := " SELECT * " + _cEol
				_cQuery1 += " FROM SA1010 SA1 " + _cEol
				_cQuery1 += " WHERE SA1.D_E_L_E_T_ = ' ' " + _cEol
				_cQuery1 += " AND A1_FILIAL = ' '" + _cEol
				_cQuery1 += " AND A1_COD = '" + TRBPC8->PC8_CODCLI + "'"  + _cEol
				_cQuery1 += " AND A1_LOJA = '" + TRBPC8->PC8_LOJA + "'" + _cEol
				_cQuery1 := ChangeQuery(_cQuery1)
				dbUseArea( .T. , "TopConn" , TCGenQry(,,_cQuery1), "TRBSA1" , .F. , .F. )
				
				dbSelectArea("TRBSA1")
				TRBSA1->(dbGoTop())
			
				//ADICIONA LINHAS NO HTML DE FRETE
				_cMensagem += '<tr> '
				_cMensagem += '<td width="250" valign="top">' + TRBPC8->PC8_CODCLI + "/" + TRBPC8->PC8_LOJA + " " + Alltrim(TRBSA1->A1_NREDUZ) + '</td> '
				_cMensagem += '<td width="250" valign="top">' + Alltrim(TRBPC8->PC8_DESCRI) + '</td> '
				_cMensagem += '<td valign="top" align="center">' + Iif(TRBPC8->PC8_TIPO=='R', 'RODOVIÁRIO ', Iif(TRBPC8->PC8_TIPO=='A','AÉREO ','MARÍTIMO')) + '</td> '	
				_cMensagem += '<td width="130" valign="top" align="right">' + Alltrim(Transform(TRBPC8->PC8_VALOR,"@E 9,999.9999")) + '</td> '
				_cMensagem += '</tr> '
			
			EndIf
		
			dbSelectArea("TRBPC8")
			TRBPC8->(dbSkip())
		
		End
	
		_cMensagem += '</table> '
		_cMensagem += '<p>&nbsp;</p> '
	
	EndIf


Next _nZ

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ FATA6FIM ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta fim do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FATA6FIM()

_cMensagem += '<p><b>Approvals:</b></p> '
_cMensagem += '<p><u>Commercial Manager:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Roberto dos Santos Jr.</u></p> '
// RICARDO LIMA - 27/05/15
//_cMensagem += '<p><u>CFO:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
//_cMensagem += 'Wilmar Arinelli</u></p> '
_cMensagem += '<p><u>Commercial Operations Director:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Altair Frulane</u></p> '
_cMensagem += '<p><u>President:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Wilmar Arinelli</u></p> '  // RICARDO LIMA - 27/05/15
_cMensagem += '<p>&nbsp;</p> '
_cMensagem += '</body> '

Return()
