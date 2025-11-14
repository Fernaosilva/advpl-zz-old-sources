#Include "Rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"
#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Rcomw05  ³Autor  ³ Sergio Oliveira    ³ Data ³  Dez/2006   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Envio do e-mail com as cotacoes para os fornecedores.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Crown                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³26/11/08³ Acrescimo de parametro de produtos           ³±±
±±³Luiz Cesar     ³14/05/09³ Correcao de renvio                           ³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³14/06/11³ Ajustes para envio de email com copia oculta ³±±
±±³Fernando Avelar³22/01/13³ Exclui fornecedor estrangeiro do WF CH 255489³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³15/07/13³ CHAMADO 273704						    	  ³±±
±±³               ³        ³ Filtra as condicoes de pagamento que estarao ³±±
±±³               ³        ³ disponiveis para selecao no html			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³13/08/13³ CHAMADO 277212						    	  ³±±
±±³               ³        ³ Permite usuario enviar cotacoes geradas por  ³±±
±±³               ³        ³ outros compradores							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³19/04/16³ CHAMADO 344261						    	  ³±±
±±³               ³        ³ restringe o envio da condicao de pagamento   ³±±
±±³               ³        ³ para somente a que constar no cadastro do    ³±±
±±³               ³        ³ fornecedor, caso nao conter, segue regra     ³±±
±±³               ³        ³ padrao.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Rcomw05( aParams, pcChave )

If ValType(aParams) == 'A'
	_lViaMenu := .f.    
    WfPrepEnv( aParams[1], aParams[2] )
	cFilAnt := aParams[2]
	CHKFILE("SC8")
	CHKFILE("SE4")
	CHKFILE("SA2")
	CHKFILE("SB1")
	CHKFILE("SB5")
	OkProc(aParams, pcChave)
Else
	_lViaMenu := .t.
	aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(aParams, pcChave) }, 'Processando Cotacoes...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Sergio Oliveira    º Data ³  Dez/2006   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rcomw05.prw                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³26/11/08³ Acrescimo de parametro de produtos           ³±±
±±³Luiz Cesar     ³14/05/09³ Correcao de renvio                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc(aParams, pcChave)

Local _aCond:={}, aFrete:= {}, aSubst:={}, nTotal := 0, _nStart := 0
Local _cNumero, _cFornece, _cLoja
Local _cMailFor, _cMailBcc, _a
Local _aProc := {}
Local _lProcesso := .f.
Local _lFiltraComp := .T.
Local _aMoeda := { "R=Reais", "D=Dolar" }

// Luiz Cesar - 26/11/2008 - Acrescimo de parametro para verificacao de produtos validos
Local _aTipoProd:=&(GETMV("CE_TPPRO2"))

If Select("TRC8") > 0
	DbSelectArea("TRC8")
	DbcloseArea("TRC8")
EndIf 

//Felipe Geraldo - 13/08/13 - Pergunta se exibe cotacao de todos compradores
If _lViaMenu 
	If MsgNoYes("Cotação de todos os compradores ?" ,"Filtro")
		_lFiltraComp := .F.
	EndIf
EndIf

If 'RCOMA01' $ FunName() // Query para REnvio:
	
    //Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)
	_cQ8 := " SELECT '  ' AS TROK, SC8.R_E_C_N_O_ NREC, C8_NUM, C8_NUMSC, C8_FORNECE, C8_ITEM, C8_FILIAL, "+Chr(13)+Chr(10)
	_cQ8 += " C8_LOJA, C8_PRODUTO, C8_QUANT, C8_UM, C8_VALIDA, C8_CONTATO, C8_FILENT, "+Chr(13)+Chr(10)
	_cQ8 += " C8_NUMSC, C8_ITEMSC, C8_DATPRF, C1_USER, C1_CODCOMP, C8_USER, C1_DESCRI, A2_NOME, C8_NUMPRO , C8_USER , '" + SPACE(25) + "' AS COMPRADOR " +Chr(13)+Chr(10)
	_cQ8 += " FROM "+RetSqlName("SC8")+" SC8, "+RetSqlName("SC1")+" SC1, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
	_cQ8 += " WHERE SC8.C8_NUMPED = '      ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC8.C8_X_ENVFR IN('E','R','C') "+Chr(13)+Chr(10)
	//Felipe Geraldo - 13/08/13 - Filtra apenas cotacoes do comprador corrente
	_cQ8 += " AND   SC8.C8_FILIAL = '" + xFilial('SC8') + "' " + Chr(13)+Chr(10)
	If _lFiltraComp
		_cQ8 += " AND   C8_USER        = '"+__cUserId+"' "+Chr(13)+Chr(10)
	EndIf
	_cQ8 += " AND   SC8.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_FILIAL  = SC8.C8_FILIAL "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_NUM     = SC8.C8_NUMSC "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_ITEM    = SC8.C8_ITEMSC "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   A2_EST <> 'EX' "+Chr(13)+Chr(10)
	_cQ8 += " AND   A2_FILIAL = '"+xFilial('SA2')+"' "
	_cQ8 += " AND   A2_COD    = C8_FORNECE "
	_cQ8 += " AND   A2_LOJA   = C8_LOJA "

	_nPrimeiro:=1
	For _ii:=1 to Len(_aTipoProd)
	    _cQ8 += IF(_nPrimeiro=1," and("," or ")+" Substr(SC8.C8_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoProd[_II])),2,0)+")= '"+ALLTRIM(_aTipoProd[_II])+"' "+Chr(13)+Chr(10)
	    _nPrimeiro:=_nPrimeiro+1
	Next		                            
	
	// Luiz Cesar - 14/05/2009 - Correcao de Reenvio de cotacao	
	_cQ8 += " ) AND   SA2.D_E_L_E_T_ <> '*' "
	_cQ8 += " ORDER BY C8_FILIAL, C8_NUM, C8_FORNECE, C8_LOJA, C8_ITEM "

Else //'RCOMW05' $ FunName() // Query para Envio:
	
	_cQ8 := " SELECT '  ' AS TROK, SC8.R_E_C_N_O_ NREC, C8_NUM, C8_NUMSC, C8_FORNECE, C8_ITEM, C8_FILIAL, "+Chr(13)+Chr(10)
	_cQ8 += " C8_LOJA, C8_PRODUTO, C8_QUANT, C8_UM, C8_VALIDA, C8_CONTATO, C8_FILENT, "+Chr(13)+Chr(10)
	_cQ8 += " C8_NUMSC, C8_ITEMSC, C8_DATPRF, C1_USER, C1_CODCOMP, C8_USER, C1_DESCRI, A2_NOME, C8_NUMPRO, '" + SPACE(25) + "' AS COMPRADOR " +Chr(13)+Chr(10)
	_cQ8 += " FROM "+RetSqlName("SC8")+" SC8, "+RetSqlName("SC1")+" SC1, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
	_cQ8 += " WHERE SC8.C8_NUMPED = '      ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC8.C8_X_ENVFR NOT IN('E','X','R','C') "+Chr(13)+Chr(10)
	//Felipe Geraldo - 13/08/13 - Filtra apenas cotacoes do comprador corrente
	If _lViaMenu 
		_cQ8 += " AND   SC8.C8_FILIAL = '" + xFilial('SC8') + "' " + Chr(13)+Chr(10)
		If _lFiltraComp
	    	_cQ8 += " AND   C8_USER        = '"+__cUserId+"' "+Chr(13)+Chr(10)
		EndIf
	Endif    
	_cQ8 += " AND   C8_NUMPRO = '01' "   +Chr(13)+Chr(10) // Eenvio sempre proposta 1
	_cQ8 += " AND   SC8.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_FILIAL  = SC8.C8_FILIAL "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_NUM     = SC8.C8_NUMSC "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.C1_ITEM    = SC8.C8_ITEMSC "+Chr(13)+Chr(10)
	_cQ8 += " AND   SC1.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
	_cQ8 += " AND   A2_FILIAL = '"+xFilial('SA2')+"' "
	_cQ8 += " AND   A2_EST <> 'EX' "+Chr(13)+Chr(10)
	_cQ8 += " AND   A2_COD    = C8_FORNECE "
	_cQ8 += " AND   A2_LOJA   = C8_LOJA "

	// Luiz Cesar - 26/11/2008 - Verificacao de produtos validos
	_nPrimeiro:=1
	For _ii:=1 to Len(_aTipoProd)
	    _cQ8 += IF(_nPrimeiro=1," and("," or ")+" Substr(SC8.C8_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoProd[_II])),2,0)+")= '"+ALLTRIM(_aTipoProd[_II])+"' "+Chr(13)+Chr(10)
	    _nPrimeiro:=_nPrimeiro+1
	Next	
	_cQ8 += " ) AND   SA2.D_E_L_E_T_ <> '*' "
	_cQ8 += " ORDER BY C8_FILIAL, C8_NUM, C8_FORNECE, C8_LOJA, C8_ITEM "	

EndIf

MemoWrite('\system\qrycotR.sql',_cQ8)

TCQUERY _cQ8 NEW ALIAS "TRC8"

IF _lViaMenu
	IF !MarcaBRW()
		If Select("TRC8") > 0
			DbSelectArea("TRC8")
			DbcloseArea("TRC8")
		EndIf
		Return
	EndIf
Endif

// Fazer o tratamento para a proposta:
If 'RCOMA02' $ FunName()
	VerProps()
EndIf

DbSelectArea("TRC8")
DbGoTop()
While !Eof()

	_cNumero  := TRC8->C8_NUM
	_cFornece := TRC8->C8_FORNECE
	_cLoja 	  := TRC8->C8_LOJA
	_lEnv     := .f.
	_lProcesso:= .t.
	_lFor     := .f.
	_xUser    := TRC8->C1_USER
	_aCond    := {}
	
	DbSelectArea("TRC8")
	
	While !Eof() .And. TRC8->C8_FORNECE == _cFornece .And. TRC8->C8_NUM == _cNumero .And.;
		TRC8->C8_LOJA    == _cLoja
		
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek( xFilial("SA2") + TRC8->C8_FORNECE + TRC8->C8_LOJA )
		
		_cMailFor := Trim(SA2->A2_EMAIL)
        _cMailBcc := GetMv("CE_WFCBCC")
		
		If Empty(_cMailFor)
			DbSelectArea('TRC8')
			_cNumSC := TRC8->C1_CODCOMP
			While !Eof() .And. TRC8->C8_FORNECE == _cFornece .And. TRC8->C8_NUM == _cNumero .And.;
				TRC8->C8_LOJA    == _cLoja
				
				Aadd(_aProc, {TRC8->NREC, 3})
				DbSkip()
				
			EndDo

			Alert( 'A Cotacao de Compras '+_cNumero+' e fornecedor '+Trim(SA2->A2_NOME)+' / loja '+SA2->A2_LOJA+' NAO POSSUI E-MAIL PREENCHIDO.' )
			
			DbSelectArea('TRC8')
			Exit
		Else
			_xSubj := "Cotacao de Precos " + _cNumero + " - "+SM0->M0_NOMECOM
		EndIf
		
		If !_lFor
			
			_lFor := .t.
			
			oProcess:= TWFProcess():New( "000002", "Cotacao de Precos" )
			oProcess:NewVersion(.T.)
        	oProcess:NewTask( "Cotacao de Precos", "\WORKFLOW\HTML\COTACAO.HTM" )
			oHtml   := oProcess:oHTML
		
			/*** Preenche os dados do cabecalho ***/
			DbSelectArea('SM0')
			DbSetOrder(1)
			DbSeek( SubStr(cNumEmp,1,2) + IIf(Empty(TRC8->C8_FILENT),SM0->M0_CODFIL,TRC8->C8_FILENT ))
		
			_cEndentEMP := IIF( Empty(SM0->M0_ENDENT),"O Mesmo", SM0->M0_ENDENT)
			_cEndcobEMP := SM0->M0_CIDENT+" / CEP: "+SM0->M0_CEPENT
			
			oHtml:ValByName( "CROWN" , SM0->M0_NOMECOM  )
			oHtml:ValByName( "EMPFIL"    , cempant+cfilant  )
            oHtml:ValByName( "it.valipi" , "0" )
			oHtml:ValByName( "it.valor"  , "0" )			
			oHtml:ValByName( "C8_FILIAL" , TRC8->C8_FILIAL  )
			oHtml:ValByName( "C8_NUM"    , TRC8->C8_NUM     )
			oHtml:ValByName( "C8_VALIDA" , DTOC(STOD(TRC8->C8_VALIDA)) )
			oHtml:ValByName( "C8_FORNECE", TRC8->C8_FORNECE )
			oHtml:ValByName( "C8_LOJA"   , TRC8->C8_LOJA    )
			oHtml:ValByName( "CONTATO"   , TRC8->C8_CONTATO   )
			oHtml:ValByName( "COMPRADOR" , UsrFullName(TRC8->C8_USER ) )
			oHtml:ValByName( "EMLCOMP"   , UsrRetMail(TRC8->C8_USER ) ) 
		
			DbSelectArea('SY1')
			DbSetOrder(3)
			DbSeek(xFilial('SY1')+TRC8->C8_USER)
			
			oHtml:ValByName( "TELCOMP"   , SY1->Y1_TEL )
			oHtml:ValByName( "C8_NUMPRO" , TRC8->C8_NUMPRO ) // Tratamento da Proposta

			DbSelectArea("SC1")
			DbSetOrder(1) //xfilial+c1_num+c1_item
			DbSeek( xFilial("SC1") + TRC8->(C8_NUMSC+C8_ITEMSC) )
			
			oHtml:ValByName( "C8_FILENT" , _cEndentEMP )
			oHtml:ValByName( "C8_CIDADE" , _cEndcobEMP )
			oHtml:ValByName( "A2_NOME"   , SA2->A2_NOME  )
			oHtml:ValByName( "A2_END"    , SA2->A2_END   )
			oHtml:ValByName( "A2_MUN"    , SA2->A2_MUN    )
			oHtml:ValByName( "A2_BAIRRO" , SA2->A2_BAIRRO )
			oHtml:ValByName( "A2_TEL"    , SA2->A2_TEL    )
			oHtml:ValByName( "A2_FAX"    , SA2->A2_FAX    )

			// RICARDO LIMA - 19/04/16
			if empty(SA2->A2_COND)			
			 DbSelectArea("SE4")
			 DbSetOrder(1)
			 If DbSeek(xFilial("SE4") + SA2->A2_COND ) .AND. SE4->E4_A_ENVWF == "S" //Felipe - 15/07/13 - Filtra as condicoes de pagamento que estarao disponiveis para selecao no html
				aAdd( _aCond, SE4->E4_CODIGO + " - " + SE4->E4_DESCRI )
			 EndIf
			 SE4->(DbSeek(xFilial("SE4")))
			
			 While !SE4->(Eof()) .and. xFilial("SE4") == SE4->E4_FILIAL
				If SE4->E4_A_ENVWF == "S" //Felipe - 15/07/13 - Filtra as condicoes de pagamento que estarao disponiveis para selecao no html
					aAdd( _aCond, SE4->E4_CODIGO + " - " + SE4->E4_DESCRI )
				EndIf
				SE4->(DbSkip())
			 EndDo
			else
			 DbSelectArea("SE4")
			 DbSetOrder(1)
			 If DbSeek(xFilial("SE4") + SA2->A2_COND )
				aAdd( _aCond, SE4->E4_CODIGO + " - " + SE4->E4_DESCRI )
			 EndIf
			endif
	
  		   oHtml:ValByName( "Frete"     , {"CIF","FOB"}   )
		   oHtml:ValByName( "condpgto"  , _aCond   )		
		   oHtml:ValByName( "valfre"    , TRANSFORM( 0.00 ,'@R 999,999.99' ) )
		   oProcess:cTo      := _cMailFor  
		   oProcess:cBCC := _cMailBcc
		   
		   If pcChave == Nil
			  oProcess:cSubject := _xSubj
		   Else
			  oProcess:cSubject := 'Time-Out da '+_xSubj
		   EndIf

		EndIf

		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek( xFilial("SB1") + TRC8->C8_PRODUTO )

		aAdd( oHtml:ValByName( "it.item" )   , TRC8->C8_ITEM    )
		aAdd( oHtml:ValByName( "it.produto") , TRC8->C8_PRODUTO )
		aAdd( oHtml:ValByName( "it.descri") , TRC8->C1_DESCRI )
		aAdd( oHtml:ValByName( "it.um")     , TRC8->C8_UM )
		aAdd( oHtml:ValByName( "it.clasfis"), SB1->B1_CLASFIS )		
		aAdd( oHtml:ValByName( "it.quant")  , TRANSFORM( TRC8->C8_QUANT,'@R 999999.99' ) )		
		aAdd( oHtml:ValByName( "it.preco")  , "  ")  //TRANSFORM( 0.00,'@R 999999.99' ) )
		aAdd( oHtml:ValByName( "it.moeda")  , _aMoeda )
		aAdd( oHtml:ValByName( "it.ipi" )   , TRANSFORM( 0.00,'@R 999999.99' ) )
		aAdd( oHtml:ValByName( "it.icms" )  , TRANSFORM( 0.00,'@R 999999.99' ) )
		aAdd( oHtml:ValByName( "it.datprf") , DTOC(STOD(TRC8->C8_DATPRF) ))
		aadd(_aProc,{ TRC8->NREC, 1 })     // Para colocar flag no registro (ja enviou)

		DbSelectArea('TRC8')
		DbSkip()
		
	EndDo
	
	_nStart ++
	
	If _lFor
		oProcess:bReturn  := "U_Rcomw07({'"+aParams[1]+"','"+aParams[2]+"'})"
		ConOut('COT :: ENVIANDO COTACAO '+_cNumero+' PARA '+_cMailFor)
		
		If GetNewPar('MV_X_LNKEM','L') == 'L'
		    _cProcesso := "Queira por gentileza clicar no link ao lado para proceder com o preenchimento"
		    _cProcesso  += " da Cotacao."
	
			cOldTo  := oProcess:cTo
			cOldCC  := oProcess:cCC
			cOldBCC := oProcess:cBCC
		
			//Uso um endereco invalido, apenas para criar o processo de workflow, mas sem envia-lo
			oProcess:cTo  := NIL
			oProcess:cCC  := NIL
			oProcess:cBCC := NIL

			oProcess:cSubject:="Cotação de Preços"
			oProcess:cTo:=""
			cMailId := oProcess:Start("\WORKFLOW\CROWN")
			chtmlfile := cMailId + ".htm"	
		
			//A fc abaixo faz a criacao e envio do link para resposta
			U_EnviaLink(chtmlfile , cOldTo , cOldCC , cOldBCC ,oProcess:cSubject , cFilAnt , 'CO' , _cNumero , _cProcesso , SA2->A2_CONTATO )
		Else
		
			oProcess:Start()
		
		EndIf
		
	EndIf
	
EndDo

If Select("TRC8") > 0
	DbSelectArea("TRC8")
	DbcloseArea("TRC8")
EndIf

For _a := 1 to len(_aProc)
	DbSelectArea("SC8")
	DbSetOrder(1) // soh para garantir
	Dbgoto(_aProc[_a][1])
	
	Reclock("SC8",.F.)
	SC8->C8_X_ENVFR := "E"  // ENVIADO PARA COTACAO
	SC8->C8_X_DTENV := Date()
	Msunlock()
	
Next

If !_lProcesso
	ConOut('Nao Houve Processamento')
Else
	ConOut('E-Mails Enviados: '+Str(_nStart))
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarcaBrw ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar as Cotacoes a serem enviadas.                        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MarcaBrw()

Local _cSelect := "", _cArqDBF := CriaTrab(Nil,.f.) 
Private _lVai := .f.

DbSelectArea('TRC8')
DbGoTop()
If Eof()
	Aviso('Sem Dados','Nao ha Dados a Serem Enviados.',{'Ok'})
	Return(.f.)
EndIf

Copy To &_cArqDBF

Vai(_cArqDbf)
  
Return(_lVai)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Vai      ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe as informacoes para a selecao.                        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Vai( pcDbf )

Local _nQtdReg := 0

aRotina   := { { "Mark/Desmk"   ,'U_MarkDe()' , 0 , 4} }

If 'RCOMW05' $ FunName() // RE-Envio:
   Aadd( aRotina, { "Confirmar", 'U_Confirme()' , 0 , 4} )
ElseIf 'RCOMA01' $ FunName() // RE-Envio:
   Aadd( aRotina, { "Reenvio", 'U_Confirme()' , 0 , 4} )
Else
   Aadd( aRotina, { "Proposta", 'U_Confirme()' , 0 , 4} )
EndIf

_aCampos  := {}
AADD(_aCampos,{"TROK"      ,"","  ",""})
AADD(_aCampos,{"C8_NUM"    ,"","Cotacao",""})
AADD(_aCampos,{"COMPRADOR" ,"","Comprador",""})
AADD(_aCampos,{"C8_NUMPRO" ,"","Proposta",""})
AADD(_aCampos,{"C8_NUMSC"  ,"","Solicitacao",""})
AADD(_aCampos,{"C8_FORNECE","","Fornecedor",""})
AADD(_aCampos,{"C8_LOJA"   ,"","Loja",""})
AADD(_aCampos,{"A2_NOME"   ,"","Nome do Fornecedor",""})
AADD(_aCampos,{"C8_ITEM"   ,"","Item",""})
AADD(_aCampos,{"C8_PRODUTO","","Produto",""})
AADD(_aCampos,{"C1_DESCRI" ,"","Descricao",""})
AADD(_aCampos,{"C8_USER"   ,"","Cod.Comprad.",""})

U_UsarDbf( pcDbf+GetDbExtension(), "TRC8" )

_xArqInd := Left(pcDbf, 7) + 'A'

IndRegua("TRC8",_xArqInd,"C8_NUM",,,"Indexando...")

//Posiciona no primeiro registro
TRC8->(dbGoTop())

//Conta quantidade de registros
dbEval( {|| _nQtdReg++ })

//Tamanho da regua
ProcRegua(_nQtdReg)

//Posiciona no primeiro registro
TRC8->(dbGoTop())

//Felipe Geraldo - 13/08/13 - Grava o nome do comprador que gerou a cotacao
While TRC8->(!Eof()) 

	//Incrementa a regua
	IncProc("Aguarde a Geração da Planilha...")

	//Grava o nome do comprador
	TRC8->(Reclock("TRC8",.F.))
	TRC8->COMPRADOR := UsrRetName(TRC8->C8_USER)
	TRC8->(MsUnlock())
	
	//Proximo registro
	TRC8->(dbSkip())

End

//Posiciona no primeiro registro
TRC8->(dbGoTop())

lInvert   := .f.
cCadastro := "Selecao das Cotacoes a Serem Enviadas aos Fornecedores"
_cMarca   := GetMark()
MarkBrow("TRC8","TROK",,_aCampos,.F.,_cMarca)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Confirme  ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Enviar os dados Selecionados.                               ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Confirme(pcId)

DbSelectArea('TRC8')
DbGoTop()
ProcRegua(RecCount())

While !Eof()
	
	IncProc()
	If Empty(TRC8->TROK)
		DbSelectArea('TRC8')
		RecLock('TRC8',.f.)
		DbDelete()
		MsUnLock()
	Else
		_lVai := .t.
	EndIf
	
	DbSkip()
	
EndDo

If _lVai == .f.
	Aviso('Nao Houve Processamento','Selecione pelo menos um Item. Acesse novamente esta rotina.',{'Ok'})
EndIf

oMBrow:=GetMBrowse()
//oMBrow:End()

Return

User Function MarkDe()

aOp  := {"Todos","Atual","Cancelar"}
cTit := "Marcacao x Remarcacao"
cMsg := 'Escolha uma das Opcoes abaixo:'
nOp  := Aviso(cTit,cMsg,aOp)

DbSelectArea('TRC8')
Procregua(1)
IncProc('Estabelecendo Selecao...')
If nOp == 1      // Marcar/Desmarcar todos
	DbGoTop()
	While !Eof()
		RecLock('TRC8',.f.)
		If !Empty(TRC8->TROK)  // Esta Marcado. Desmarcar.
			Field->TROK := '  '
		Else                  // Nao esta Marcado. Marcar.
			Field->TROK := _cMarca
		EndIf
		MsUnLock()
		DbSkip()
	EndDo
ElseIf nOp == 2  // Marcar/Desmarcar somente o Atual
	RecLock('TRC8',.f.)
	If !Empty(TRC8->TROK)  // Esta Marcado. Desmarcar.
		Field->TROK := '  '
	Else                  // Nao esta Marcado. Marcar.
		Field->TROK := _cMarca
	EndIf
	MsUnLock()
Else             // Cancelar
	Return
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerProps ³ Autor ³ Sergio Oliveira       ³ Data ³Fev/2007  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Criar uma nova proposta para ser enviada.                   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VerProps()


Local aStruC8  := SC8->(DbStruct())
Local _j, cPrxProp := '01'
Local cCloneC8 := GetNextAlias()
Local aCots    := {}

ChkFile('SC8',.f.,cCloneC8)

TRC8->( DbGoTop() )
While !TRC8->( Eof() )

     SC8->( DbGoTo( TRC8->NREC ) )
     
     If Ascan( aCots, SC8->C8_NUM ) == 0
     
        Aadd( aCots, SC8->C8_NUM )
        cPrxProp := Soma1(MaxProp('SC8'))
     
     EndIf
     
     DbSelectArea(cCloneC8)
     RecLock(cCloneC8,.t.)  
     For _j := 1 To Len( aStruC8 )
	     (cCloneC8)->&( aStruC8[_j][1] ) := SC8->&(aStruC8[_j][1]) 
     Next
     (cCloneC8)->C8_NUMPRO := cPrxProp
     MsUnLock()
     
     DbSelectArea('TRC8')
     RecLock('TRC8',.f.)
     C8_NUMPRO := cPrxProp
     MsUnLock()
     
     TRC8->( DbSkip() )

EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaxProp  ³ Autor ³ Sergio Oliveira       ³ Data ³Fev/2007  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verificar a ultima proposta ja gravada para a cotacao.      ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MaxProp(pcAliasC8)

Local aArea   := GetArea()
Local cSelect

cSelect := " SELECT MAX(C8_NUMPRO) C8_NUMPRO "
cSelect += " FROM "+RetSqlName('SC8')
cSelect += " WHERE C8_FILIAL = '"+(pcAliasC8)->C8_FILIAL+"' "
cSelect += " AND   C8_NUM    = '"+(pcAliasC8)->C8_NUM+"' "
cSelect += " AND   D_E_L_E_T_ = ' ' " 

U_MontaView( cSelect, 'UltProp' )

ULTPROP->( DbGoTop() )

RestArea( aArea )

Return( ULTPROP->C8_NUMPRO )