#Include 'RwMake.Ch'
#Include 'Ap5Mail.Ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT74  ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Envio de email com as tabelas de preco aprovadas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Sigafat - Faturamento - Depto.Comercial                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±³J.Francisco    ³31/01/11³Correcao na rotina Chamado : 208014           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³03/04/13³Ajuste para envio de e-mails com autenticacao ³±±
±±³               ³        ³chamado: 267017                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³20/05/14³Chamado: 296970 - Alteracao do nome do presi- ³±±
±±³               ³        ³dente da companhia                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³03/12/14³Chamado: 303960 - Gera apenas para clientes EX³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT74()

// Fernando Avelar - 03/04/2013 - envio de e-mails com autenticacao - Chamado 267017
Local _cContAuth := ALLTRIM(PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 )) 	// Conta Autenticacao
Local _cPswAuth  := ALLTRIM(PadR(Trim( GetMV( 'MV_RELAPSW',, '' ) ), 50 )) 	// Senha Autenticacao
Local _lAuth     :=            GetMV( 'MV_RELAUTH',, .F. )        	// Tem Autenticacao ?
Local _lRet2     := .T.                                           	// Controle da autenticacao
Local _cServer   := Alltrim(PadR(Trim( GetMV( 'MV_RELSERV',, '' ) ), 50 )) //"mail.crowncork.com.br"
Local _cSUBJECT  :=  ""
Local _cPassword := PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ) 	// crw587
Local _cEnvia    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) 	// informatica@crowncork.com.br
Local _cEnvia    := PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ) 	// informatica@crowncork.com.br
Local _lConectou := .T.                                           	// Informa se conectou servidor SMTP
Local _lEnviado  := .f.
Local _cFiles    := ""
Local _nY := 1
Local _cRecebe   := Space(200)

PRIVATE _lRet := .f.
PRIVATE _cMensagem := ""
PRIVATE _dDataRef  := Ctod("00/00/00")
PRIVATE _aEmpFilial := {}
PRIVATE _cEol := CHR(13)+CHR(10)  

@ 200,1 TO 380,380 DIALOG oACDlg TITLE OemToAnsi("Price List - Envio por E-mail")
@ 02,10 TO 085,180
@ 10,018 Say "Dt Referencia:"
@ 10,058 Get _dDataRef  Size 50,50  
@ 25,018 Say "Destinatario:"
@ 25,058 Get _cRecebe Picture "@S200" Size 100,50
@ 55,130 BMPBUTTON TYPE 01 ACTION Close(oACDlg)
Activate Dialog oACDlg Centered          

_cRecebe   := ALLTRIM(_cRecebe)
_cPassword := ALLTRIM(_cPassword)
_cEnvia    := ALLTRIM(_cEnvia)
_cPassword := Alltrim(PadR(Trim( GetMV( 'MV_RELPSW',, '' ) ),  50 ))
_cEnvia    := Alltrim(PadR(Trim( GetMV( 'MV_RELACNT',, '' ) ), 50 ))
	
If Empty(_cRecebe) .OR. Empty(_cEnvia) .or. _dDataRef == ctod("00/00/00")
   MsgAlert("Nem todos os campos foram preenchidos. E-mail nao sera enviado.")
   Return
Endif

If File("EMPJOBFINCOM.PAR")   
   FT_FUSE("EMPJOBFINCOM.PAR")                          	//Abrir Arquivo pasta system conteudo igual a emp+fil
   FT_FGOTOP()                                          	//Ponto no Topo
   While !FT_FEOF()
          _cEmpFil := FT_FREADLN()                      	//FACA ENQUANTO NAO FOR FIM DE ARQUIVO
		   FOR _nW := 1 to ( Len(_cEmpFil) / 4)
	           AAdd(_aEmpFilial, Substr(_cEmpFil,_nY,4)) 	//LENDO LINHA
		       _nY := _nY + 4
	       Next _nW
	      FT_FSKIP()                  						//proximo registro no arquivo txt
   EndDo
   FT_FUSE()                          						//fecha o arquivo txt
Endif

If MsgYesNo("Sera enviado para " + _cRecebe)
   _cSUBJECT := "Price List - " + Alltrim(CMonth(_dDataRef)) + "/" + Str(Year(_dDataRef),4)
   MontaCab()
   Processa (  { || MontaEMP() } )
   MontaFIM()

   CONNECT SMTP SERVER _cServer ACCOUNT _cEnvia PASSWORD _cPassword Result _lConectou    
   
   If !_lConectou
      MsgAlert("Problemas na conexao com o servidor de E-Mail - " + _cServer)
      Return
   Endif

// Fernando Avelar - 03/04/2013 - envio de e-mails com autenticacao - Chamado 267017
If _lAuth
	// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	If ! ( _lRet2 := MailAuth( _cContAuth, _cPswAuth )	 )
		// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
		// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
		If !_lRet2
			nA := At( '@', _cContAuth )
			_cContAuth := If( nA > 0, SubStr( _cContAuth, 1, nA - 1 ), _cContAuth )
			If !( _lRet2  := MailAuth( _cContAuth, _cPswAuth ) )
				ApMsgAlert( 'Não conseguiu autenticar conta ( ' + _cContAuth + ' ) ')
				DISCONNECT SMTP SERVER
				Return  .F.
			EndIf			
		EndIf
	EndIf
EndIf
//----------------------------------------------------------
   
         ConfirmMailRead( .T. )
   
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
   DISCONNECT SMTP SERVER Result _lDisConectou
   If !_lDisConectou
      MsgAlert("Falha na desconexao com servidor de E-Mail - " + _cServer)
   Endif
Endif   

Return()
                         
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MontaCab  ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta Cabecalho                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MontaCab

//Local _dDataRef  := Ctod("00/00/00")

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MontaEMP  ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta Tabelas de varias empresas de acordo com empresas    ³±±
±±³          ³ Ativa no arquivo \system\EMPJOBFINCOM.PAR                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MontaEMP

Local _cEmpAtu := ''
Local _cFilAtu := '' 
Local _cQuery  := ''
Local _cQueryw := ''
Local _cQueryw1:= ''
Local _cTipoEmp := 'L'

ProcRegua(Len(_aEmpFilial)+2)

For _nXXX := 1 To Len(_aEmpFilial)
	_cEmpAtu := Substr(_aEmpFilial[_nXXX],1,2)
	_cFilAtu := Substr(_aEmpFilial[_nXXX],3,2)
	_cTipoEmp := ''
	
	IncProc("Aguarde! Gerando tabelas auxiliares...") //
	
	_cQuery := "SELECT * FROM PBP"+_cEmpAtu + "0 PBP " + _cEol
	_cQuery += " WHERE PBP_FILIAL = '" + _cFilAtu +"' AND "+ _cEol
	_cQuery += " PBP_A_EMP = '" + _cEmpAtu +"' AND "+ _cEol
	_cQuery += " PBP_A_FIL = '" + _cFilAtu +"' AND "+ _cEol
	_cQuery += " PBP.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery  := ChangeQuery(_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB", .F., .F. )
	DBSelectArea("TRB")
	DBGotop()
	Do While !Eof()
		_cTipoEmp := PBP_A_TIPO
		DbSkip()
	Enddo
	DbSelectArea("TRB")
	DbCloseArea()
	if _cTipoEmp == ''
		Loop
	Endif
		
	_cQuery := "SELECT (BM_A_TIPO||BM_A_STIPO||BM_A_TAM) AS TIPO, (ZR_CLIENTE||ZR_LOJACLI||ZR_CODTAB||PBU_A_COD) AS TIPOTAB,BM_A_STIPO,X5_DESCRI,BM_A_TIPO,BM_A_TAM,PBO_A_DESC,PBU_A_DESE,ZR_FILIAL,ZR_DESCRI,ZR_DATADE,ZR_PTAX,ZR_CLIENTE,ZR_LOJACLI,ZR_CODTAB,PBS_A_CODG,PBS_A_DESG,PBS_A_PVUS,PBS_A_PVRL,PBS_A_PRUS,PBS_A_PRRL,PBU_A_COD,PBU_A_DESP,PBU_A_DESS " + _cEol
	_cQuery += "  FROM SZR" + _cEmpAtu + "0 SZR " + _cEol
	
	//Felipe - 03/12/14 - Gera apenas para clientes EX
	_cQuery += " INNER JOIN SA1" + _cEmpAtu + "0 SA1 ON " + _cEol
	_cQuery += " A1_COD = ZR_CLIENTE  AND " + _cEol
	_cQuery += " A1_LOJA = ZR_LOJACLI AND " + _cEol
	_cQuery += " A1_EST = 'EX' AND " + _cEol	
	If _cEmpAtu == "01"
		_cQuery += " A1_FILIAL = '" + _cFilAtu + "' AND " + _cEol
	EndIf
	_cQuery += " SA1.D_E_L_E_T_ = ' ' "     + _cEol

	_cQuery += " INNER JOIN PBS"+_cEmpAtu + "0 PBS ON "+ _cEol
	_cQuery += " PBS_FILIAL = ZR_FILIAL AND "+ _cEol
	_cQuery += " PBS_A_CODT = ZR_CODTAB AND "+ _cEol
	_cQuery += " PBS_A_TIPG = 'PA' AND "+ _cEol
	_cQuery += " PBS.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery += " INNER JOIN SBM"+_cEmpAtu + "0 SBM ON "+ _cEol
	_cQuery += " BM_FILIAL = PBS_FILIAL AND "+ _cEol
	_cQuery += " BM_GRUPO  = PBS_A_CODG AND "+ _cEol
	_cQuery += " BM_A_TIPO IN ('T','L') AND "+ _cEol
	_cQuery += " SBM.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery += " INNER JOIN PBU"+_cEmpAtu + "0 PBU ON "+ _cEol
	_cQuery += " PBU_FILIAL = BM_FILIAL AND "+ _cEol
	_cQuery += " PBU_A_COD  = BM_A_SUBG AND "+ _cEol
	_cQuery += " PBU.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery += " INNER JOIN PBO"+_cEmpAtu + "0 PBO ON "+ _cEol
	_cQuery += " PBO_FILIAL = BM_FILIAL AND "+ _cEol
	_cQuery += " PBO_A_TAM  = BM_A_TAM AND "+ _cEol
	_cQuery += " PBO.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery += " INNER JOIN SX5"+_cEmpAtu + "0 SX5 ON "+ _cEol
	_cQuery += " X5_FILIAL  = BM_FILIAL  AND "+ _cEol
	_cQuery += " X5_TABELA  = 'ZO'       AND "+ _cEol
	_cQuery += " X5_CHAVE   = BM_A_STIPO AND "+ _cEol
	_cQuery += " SX5.D_E_L_E_T_ = ' ' "+ _cEol
	_cQuery += " WHERE ZR_FILIAL = '" + _cFilAtu +"' AND "+ _cEol
	_cQuery += " SubStr(ZR_DATADE,1,6) = '" + Str(Year(_dDataRef),4)+Strzero(Month(_dDataRef),2) + "' AND "+ _cEol
	_cQuery += " ZR_STATUS = 'A' AND "+ _cEol
	_cQuery += " SZR.D_E_L_E_T_ = ' ' "+ _cEol
	_cQueryw  := _cQuery +  " ORDER BY ZR_CODTAB,TIPO "+ _cEol
	_cQueryw1 := _cQuery +  " ORDER BY BM_A_TIPO,TIPOTAB"+ _cEol
	_cQuery += " ORDER BY TIPO "+ _cEol
	_cQuery  := ChangeQuery(_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB", .F., .F. )
	
	_aTipo := {}
	_aKit  := {}
	_cTipAux := ''
	_nSeq    := 0
	DBSelectArea("TRB")
	DBGotop()
	if TRB->(Eof())
		DbSelectArea("TRB")
		DbCloseArea()
		Loop
	Endif
	
	_cMensagem += '<table border="2" width="850" id="table1" height="106"> '
	_cMensagem += '<!-- MSTableType="layout" --> '
	_cMensagem += '<tr> '
	_cMensagem += '<td colspan="2" valign="top"> '
	_cMensagem += '<p align="center"><b>'+Alltrim(Posicione("SM0",1,_cEmpAtu+_cFilAtu, "M0_FILIAL"))+'</b></td> '
	_cMensagem += '<td colspan="10" valign="top" height="23"> '
	_cMensagem += '<p align="center"><b>Net Price US$</b></td> '
	_cMensagem += '</tr> '
	_cMensagem += '<tr> '
	_cMensagem += '<td colspan="2" valign="top"> '
	_cMensagem += '<p align="center"><b>Customer</b></td> '
	
	Do While !Eof()
		If _cTipAux <> TIPO
			_cMensagem += '<td valign="top" align="center"><b>'+Alltrim(PBO_A_DESC)+'</b></td> '
			_cTipAux := TIPO
			Aadd(_aTipo,TIPO)
			if BM_A_TIPO == 'L'
				Aadd(_aKit, { TIPO,"KIT " + Alltrim(PBO_A_DESC) + " " + Alltrim(X5_DESCRI)})
			Endif
		Endif
		DbSkip()
		_nSeq++
	Enddo
	For _nX := 1 To Len(_aKit)
		_cMensagem += '<td valign="top" align="center"><b>'+_aKit[_nX][2]+'</b></td> '
	Next _nX
	
	_cMensagem += '</tr> '
	
	DbSelectArea("TRB")
	DbCloseArea()
	
	_aTabtipo := ARRAY(_nSeq,Len(_aTipo)+2+Len(_aKit)+Len(_aKit))
	
	For _nX := 1 to _nSeq
		_aTabtipo[_nX][1] := ''
		_aTabtipo[_nX][2] := ''
		For _nW := 3 to Len(_aTipo)+2+Len(_aKit)+Len(_aKit)
			if _nW > Len(_aTipo)+2+Len(_aKit)
				_aTabtipo[_nX][_nW] := 'N'
			Else
				_aTabtipo[_nX][_nW] := 0
			Endif
		Next _nW
	Next _nX
	
	_cQueryw1  := ChangeQuery(_cQueryw1)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryw1), "TRB", .F., .F. )

	//J.Francisco 31/01/11 Correcao na rotina chamado 	208014
	DBSelectArea("TRB")
	DBGotop()
	_cCodtab := ''
	_cTipAux := ''
	_nSeq    := 0
	Do While !Eof()
		_nX := ASCAN( _aTipo, { |x|  x == TIPO } )
		if ASCAN(_aTabtipo, { |x|  x[1] == TIPOTAB } ) == 0
			_nSeq++
			_aTabtipo[_nSeq][1] := TIPOTAB
			_aTabtipo[_nSeq][2] := BM_A_TIPO+BM_A_STIPO
		Endif
		_nW := ASCAN(_aTabtipo, { |x|  x[1] == TIPOTAB } )
		_aTabtipo[_nW][_nX+2] := PBS_A_PVUS
		For _nY := 1 To Len(_aTabtipo)
			if _aTabtipo[_nY][1] <> ''
				If _aTabtipo[_nY][1] == TIPOTAB 
					if SubStr(_aTabtipo[_nY][1],1,08) == Substr(TIPOTAB,1,08)
						_aTabtipo[_nY][_nX+2] := PBS_A_PVUS
						_nT := ASCAN(_aKit, { |x|  x[1] == TIPO  } )
						if _nT <> 0 .And. _aTabtipo[_nY][Len(_aTipo)+2+_nT+Len(_aKit)] $ 'N'
							_aTabtipo[_nY][Len(_aTipo)+2+_nT+Len(_aKit)] := 'S'
							_aTabtipo[_nY][Len(_aTipo)+2+_nT] :=  _aTabtipo[_nY][Len(_aTipo)+2+_nT] + PBS_A_PVUS
						Endif
					Endif
				Endif
			Endif
		Next  _nY
		DbSelectArea("TRB")
		DbSkip()
	Enddo
	
	DbSelectArea("TRB")
	DbCloseArea()

	_cQueryw1  := ChangeQuery(_cQueryw1)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryw1), "TRB", .F., .F. )
	
	Do While !Eof()
		IF BM_A_TIPO <> 'T'
			DbSkip()
			Loop
		Endif
		_nX := ASCAN( _aTipo, { |x|  x == TIPO } )
		For _nY := 1 To Len(_aTabtipo)
			if _aTabtipo[_nY][1] <> ''
				if SubStr(_aTabtipo[_nY][1],1,08) == Substr(TIPOTAB,1,08)
					_aTabtipo[_nY][_nX+2] := PBS_A_PVUS
				    For _nB := 1 To Len(_aKit)
					    if (Substr(_aKit[_nB][1],2,1) == Substr(TIPO,2,1) .Or. _aKit[_nB][1] == TIPO) .And. _aTabtipo[_nY][Len(_aTipo)+2+_nB+Len(_aKit)] $ 'N/S' .And. BM_A_TIPO = 'T'
						   _aTabtipo[_nY][Len(_aTipo)+2+_nB+Len(_aKit)] := 'T' 
						   _aTabtipo[_nY][Len(_aTipo)+2+_nB] :=  _aTabtipo[_nY][Len(_aTipo)+2+_nB] + PBS_A_PVUS
					    Endif
				    Next _nB
				Endif
				
			Endif
		Next _nY
		DbSelectArea("TRB")
		DbSkip()
	Enddo

	DbSelectArea("TRB")
	DbCloseArea()

	_cQueryw  := ChangeQuery(_cQueryw)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryw), "TRB", .F., .F. )
		
	DBSelectArea("TRB")
	DBGotop()
	_cCodtab := ''
	_cTipAux := ''
		
	Do While !Eof()
		IF _cTipoEmp <> BM_A_TIPO
			DbSkip()
			Loop
		Endif
		
		if TIPOTAB <> _cCodtab
			_cCodtab := TIPOTAB
			_cMensagem += '<tr> '
			_cMensagem += '<td width="250" valign="top">' + ALLtrim(ZR_DESCRI) + '</td> '
			_cMensagem += '<td width="130" valign="top" align="center">'+Alltrim(PBU_A_DESE)+'</td> '
		Else
			DbSkip()
			Loop
		Endif
		_nW := ASCAN(_aTabtipo, { |x|  x[1] == TIPOTAB } )
		For _nY := 3 to Len(_aTipo)+2+Len(_aKit)
			_cMensagem += '<td width="130" valign="top" align="right">' + Transform(_aTabtipo[_nW][_nY],"@E 9,999.9999") + '</td> '
		Next _nY
		DbSelectArea("TRB")
		DbSkip()
	Enddo
		
	DbSelectArea("TRB")
	DbCloseArea()
	
	_cMensagem += '</table> '
	_cMensagem += '<p>&nbsp;</p> '
	IncProc("Aguarde! Finalizando Empresa...") //
	_lRet := .T.
	
Next _nXXX

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MontaFim  ³AUTOR: ³Jose Francisco         ³DATA: ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Monta fim do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MontaFim

_cMensagem += '<p><b>Approvals:</b></p> '
_cMensagem += '<p><u>Commercial Manager:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Roberto dos Santos Jr.</u></p> '
_cMensagem += '<p><u>CFO:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Wilmar Arinelli</u></p> '
_cMensagem += '<p><u>Commercial Operations Director:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Altair Frulane</u></p> '
_cMensagem += '<p><u>President:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; '
_cMensagem += 'Djalma Novaes</u></p> ' //Felipe - 20/05/14 - Chamado 296970
_cMensagem += '<p>&nbsp;</p> '
_cMensagem += '</body> '

Return()