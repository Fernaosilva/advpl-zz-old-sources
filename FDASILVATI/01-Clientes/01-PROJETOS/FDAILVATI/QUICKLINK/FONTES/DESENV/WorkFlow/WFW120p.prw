#Include "Totvs.ch"
#Include "TopConn.ch"
#Include "TbiConn.ch"

#Define cIPEHTML "http://ktc-br-purchase-approval.kapschtraffic.com:443/"	// IP Externo Pasta WEB p/ Aprovacao
#Define cIPIHTML "http://ktc-br-purchase-approval.kapschtraffic.com:443/"	// IP Interno Pasta WEB p/ Aprovacao   

#Define cIPERetWF "http://ktc-br-purchase-approval.kapschtraffic.com:443/"	// IP Externo Retorno Workflow
#Define cIPIRetWF "http://ktc-br-purchase-approval.kapschtraffic.com:443/"	// IP Interno Retorno Workflow

/*=====================================================================*
|| Funcao:     WFW120p                                                 ||
|| Autor:      Michel Taipina                                          ||
|| Data:       22.03.2018                                              ||
|| Descricao:  Ponto de Entrada na gravacao do Pedido de Compras.      ||
||             --------------------------------------------------------||
||             Apos a gravacao dos itens do pedido de compras, no      ||
||             final da condicao que gera o Bloqueio do PC na tabela   ||
||             SCR, pode ser usado para manipular os dados gravados do ||
||             pedido de compras na tabela SC7, como tambem o seu      ||
||             bloqueio tabela SCR, recebe como parametro a filial e o ||
||             numero do pedido.                                       ||
 *=====================================================================*/
User Function WFW120p()
Local   _aAreaOld := GetArea()
Local   _aAreaSC7 := SC7->(GetArea())
Local   _cUser    := RetCodUsr(Subs(cUsuario,7,15))
Local   _cNumPed  := ""
Local	cPedido  :=  PARAMIXB
Local 	cAprov		:= ""

Private _nSC7Rec  := 0

//SC7->(dbSetOrder(1))	// C7_FILIAL + C7_NUM + C7_ITEM + C7_SEQUEN
//SC7->(dBseek(C7_FILIAL + C7_NUM + C7_ITEM + C7_SEQUEN)
//SC7->(dbSeek(cPedido))

//_cNumPed := SC7->C7_NUM
_nSC7Rec := SC7->(Recno())

//Codigo do usuario
SCR->(dbSetOrder(1)) // CR_FILIAL + CR_TIPO + CR_NUM + CR_NIVELK
SCR->(dbSeek(xFilial("SCR") + SC7->C7_NUM))

cAprov := SCR->CR_APROV

If FunName() = "MATA121" .or. FunName() = "MATA160" 

	If INCLUI .or. ALTERA .or. lCop

		//AtuSC7( xFilial("SC7"), SC7->C7_NUM, "B" )
		
		If SC7->C7_CONAPRO = "B" .And. !Empty(SC7->C7_APROV)
			WfEnvPed(.T.)
		EndIf
	EndIf
EndIf

RestArea( _aAreaSC7 )
RestArea( _aAreaOld )

Return

/*=====================================================================*
|| Funcao:     AtuSC7                                                  ||
|| Autor:      Michel Taipina                                          ||
|| Data:       22.03.2018                                              ||
|| Descricao:  Atualizacao de status do Pedido de Compras.             ||
 *=====================================================================*/
Static Function AtuSC7( _cFilial, _cNumSC7, _cStatus )
Local   _aAreaOld := GetArea()
Local   _cQuery   := ""
Local   _nRet     := 0

_cQuery := " UPDATE " + RetSqlName("SC7") + CRLF
_cQuery += "    SET C7_CONAPRO = '" + _cStatus + "'" + CRLF
_cQuery += "  WHERE C7_FILIAL = '" + _cFilial + "'" + CRLF
_cQuery += "    AND C7_NUM    = '" + _cNumSC7 + "'" + CRLF
_cQuery += "    AND " + RetSqlName("SC7") + ".D_E_L_E_T_ = ' '"

Begin Transaction
	_nRet := TcSQLExec( _cQuery )

	If _nRet < 0
		ConOut(TcSqlError())
	EndIf
End Transaction

RestArea( _aAreaOld )

Return (_nRet >= 0)

/*=====================================================================*
|| Funcao:     WfEnvPed                                                ||
|| Autor:      Michel Taipina                                          ||
|| Data:       22.03.2018                                              ||
|| Descricao:  Envio do Workflow do Pedido de Compras.                 ||
 *=====================================================================*/
Static Function WfEnvPed( _lFlag, oObjeto )
Local   _aAreaOld := GetArea()
Local   _aAreaSA2 := SA2->(GetArea())
Local   _aAreaSC1 := SC1->(GetArea())
Local   _aAreaSE4 := SE4->(GetArea())
Local   _aAreaSC7 := SC7->(GetArea())
Local   _aAreaSB1 := SB1->(GetArea())
Local   _aAreaCTH := CTH->(GetArea())
Local   _aAreaSCR := SCR->(GetArea())
Local   _aAnexo   := {}
Local   _lExt     := SuperGetMv("IT_WFAPEXT",.f.,.f.)
Local   _cLogo    := SuperGetMv("IT_LOGO",.f.,"https://static.wixstatic.com/media/88714a_2e98b47fbd8a452889d960772868f98a~mv2.png/v1/fill/w_309,h_68,al_c,q_80,usm_0.66_1.00_0.01/88714a_2e98b47fbd8a452889d960772868f98a~mv2.webp")
Local   _cAssunto := ""
Local   _cFrom    := Alltrim(SuperGetMv("MV_RELFROM",.F.,"jeulalio@itup.com.br"))
Local   _cTo      := ""
Local   _cAnexo   := ""
Local   _cDestino := SuperGetMv("IT_WFAPDES",.f.,"\workflow\web\")
Local   _cArquivo := ""
Local   _cRetorno := ""
Local   _cHtmlTxt := ""
Local   _cNumPed  := ""
Local   _cEmpresa := ""
Local   _cFornece := ""
Local   _cSolicit := ""
Local   _cCusto   := ""
Local   _cComprad := ""
Local   _cCondPag := ""
Local   _cGrpApv  := ""
Local   _cCotacao := ""
Local   _cProduto := ""
Local   _cClVl    := ""
Local   _cAprov   := ""
Local   _cSituaca := ""
Local   _cTag     := ""
Local   _dEmissao := StoD("")
Local   _nDesc    := 0
Local   _nFrete   := 0
Local   _nTotTmp  := 0
Local   _nTotal   := 0
Local   _nTotLiq  := 0
Local   _nX

Private _cArqHtml := ""
Private _cLink    := ""
Private _cBody    := ""
Private oProcess
Private oHtml

Default _lFlag    := .t.

If Pcount() > 1
	oProcess := oObjeto
EndIf

/*---------------------------------------------*
 | Instanciamento de variaveis.                |
 *---------------------------------------------*/
_cNumPed  := SC7->C7_NUM
_cEmpresa := Alltrim(SM0->M0_FILIAL)

dbSelectArea("SA2")
SA2->(dbSetOrder(1))	// A2_FILIAL + A2_COD + A2_LOJA 
If SA2->(dbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA))
	_cFornece := Alltrim(SA2->A2_NOME)
EndIf

_dEmissao := SC7->C7_EMISSAO

dbSelectArea("SC1")
SC1->(dbSetOrder(1))	// C1_FILIAL + C1_NUM + C1_ITEM + C1_ITEMGRD
If SC1->(dbSeek(xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC))
	_cSolicit := SC1->C1_SOLICIT
EndIf

_cComprad := Alltrim(UsrFullName(SC7->C7_USER))

dbSelectArea("SE4")
SE4->(dbSetOrder(1))	// E4_FILIAL + E4_CODIGO
If SE4->(dbSeek(xFilial("SE4") + SC7->C7_COND))
	_cCondPag := Alltrim(SE4->E4_DESCRI)
EndIf

_cGrpApv  := SC7->C7_APROV
_cCotacao := SC7->C7_NUMCOT
_cCusto   := Alltrim(SC7->C7_CC)

dbSelectArea("CTT")
CTT->(dbSetOrder(1))	// CTT_FILIAL + CTT_CUSTO
If CTT->(dbSeek( xFilial("CTT") + _cCusto ))
	_cCusto += " - " + Alltrim(CTT->CTT_DESC01)
EndIf

_cAssunto := "Aprovacao - Pedido de Compras n� " + _cNumPed

_cArqHtml := SuperGetMv("IT_WFAPCOM",.f.,"\Workflow\WfCompras.html")

//If _lFlag
	/*---------------------------------------------*
	 | Inicializacao da classe de processo.        |
	 *---------------------------------------------*/
	ConOut("Criando Novo Processo")
	oProcess := TWfProcess():New( "PEDCOM", _cAssunto )
//Else
//	ConOut("Criando Nova Tarefa")
//EndIf

/*---------------------------------------------*
 | Criacao de tarefa informando o template html|
 *---------------------------------------------*/
oProcess:NewTask( "Aprovacao de Pedido de Compras", _cArqHtml )

/*---------------------------------------------*
 | Define funcao que sera executada no retorno.|
 *---------------------------------------------*/
oProcess:bReturn := "U_WfRetPed"

oProcess:cSubject := _cAssunto
oProcess:fDesc    := _cAssunto

oProcess:UserSiga := WFCodUser( "APROVADOR" )

If File(_cArqHtml)
	/*---------------------------------------------*
	 | Cria Html com base no template.             |
	 *---------------------------------------------*/
	oHtml := oProcess:oHTML

	oHtml:ValByName( "Pedido"		, _cNumPed			)
	oHtml:ValByName( "Empresa"		, _cEmpresa			)

	oHtml:ValByName( "Fornecedor"	, _cFornece			)
	oHtml:ValByName( "Emissao"		, DtoC(_dEmissao)	)
	oHtml:ValByName( "Solicitante"	, _cSolicit  		)
	oHtml:ValByName( "Custo"		, _cCusto	  		)
	oHtml:ValByName( "Comprador"	, _cComprad			)
	oHtml:ValByName( "CondPg"		, _cCondPag			)
	oHtml:ValByName( "Grupo"		, _cGrpApv			)
	oHtml:ValByName( "Cotacao" 		, _cCotacao 		)

	SC7->(dbSetOrder(1))	// C7_FILIAL + C7_NUM + C7_ITEM + C7_SEQUEN
	SC7->(dbSeek(xFilial("SC7") + _cNumPed))

	While SC7->(!Eof()) .and. (SC7->C7_NUM == _cNumPed)
		
		dbSelectArea("SB1")
		SB1->(dbSetOrder(1))	// CTH_FILIAL + CTH_CLVL
		If SB1->(dbSeek(xFilial("SB1") + SC7->C7_PRODUTO))
			_cProduto := AllTrim(SB1->B1_DESC)
			
			If !Empty(SC7->C7_OBS)
				_cProduto += " (" + AllTrim(SC7->C7_OBS) + ")"
			EndIf
		Else
			_cProduto := ""
		EndIf
		
		dbSelectArea("CTH")
		CTH->(dbSetOrder(1))	// CTH_FILIAL + CTH_CLVL
		If CTH->(dbSeek(xFilial("CTH") + SC7->C7_CLVL))
			_cClVl := Alltrim(CTH->CTH_DESC01)
		Else
			_cClVl := ""
		EndIf
		
		_nTotTmp := SC7->C7_VALIPI + SC7->C7_TOTAL - SC7->C7_VLDESC + Iif(SC7->C7_TPFRETE=="C",SC7->C7_VALFRE,0)
		
		aAdd((oHtml:ValByName("t1.1"))		, SC7->C7_ITEM																	)
		aAdd((oHtml:ValByName("t1.2"))		, Alltrim(SC7->C7_PRODUTO)														)
		aAdd((oHtml:ValByName("t1.3"))		, _cProduto																		)
		aAdd((oHtml:ValByName("t1.4"))		, SB1->B1_UM																	)
		aAdd((oHtml:ValByName("t1.5"))		, AllTrim(Transform(SC7->C7_QUANT,SC7->(GetSx3Cache("C7_QUANT","X3_PICTURE"))))	)
		aAdd((oHtml:ValByName("t1.6"))		, AllTrim(Transform(SC7->C7_PRECO,SC7->(GetSx3Cache("C7_PRECO","X3_PICTURE"))))	)
		aAdd((oHtml:ValByName("t1.7"))		, AllTrim(Transform(SC7->C7_IPI  ,SC7->(GetSx3Cache("C7_IPI"  ,"X3_PICTURE"))))	)
		aAdd((oHtml:ValByName("t1.8"))		, AllTrim(Transform(_nTotTmp     ,SC7->(GetSx3Cache("C7_TOTAL","X3_PICTURE"))))	)
		aAdd((oHtml:ValByName("t1.9"))		, DtoC(SC7->C7_DATPRF)															)
		aAdd((oHtml:ValByName("t1.0"))		, _cClVl																		)

		_nTotal	 += SC7->C7_TOTAL
		_nDesc	 += SC7->C7_VLDESC
		_nFrete	 += SC7->C7_VALFRE
		_nTotLiq += _nTotTmp
		
		dbSelectArea("AC9")
		AC9->(dbSetOrder(2))	// AC9_FILIAL + AC9_ENTIDA + AC9_FILENT + AC9_CODENT + AC9_CODOBJ
		If AC9->(dbSeek(xFilial("AC9") + "SC7" + SC7->C7_FILIAL + SC7->C7_FILIAL + SC7->C7_NUM + SC7->C7_ITEM))
			While AC9->(!Eof()) .and.;
			     (xFilial("AC9") + "SC7" + SC7->C7_FILIAL + SC7->C7_FILIAL + SC7->C7_NUM + SC7->C7_ITEM) ==;
			     AC9->(AC9_FILIAL + AC9_ENTIDA + AC9_FILENT + AC9_CODENT + AC9_CODOBJ)

				dbSelectArea("ACB")
				ACB->(dbSetOrder(1))	// ACB_FILIAL + ACB_CODOBJ
				If ACB->(dbSeek(xFilial("ACB") + AC9->AC9_CODOBJ))
					aAdd( _aAnexo, "\dirdoc\co" + cEmpAnt + "\shared\" + Alltrim(ACB->ACB_OBJETO) )
				
					If !Empty(_cAnexo)
						_cAnexo += ","
					EndIf
					
					_cAnexo += "\dirdoc\co" + cEmpAnt + "\shared\" + Alltrim(ACB->ACB_OBJETO)
				EndIf
				
				AC9->(dbSkip())
			EndDo
		EndIf

		SC7->(dbSkip())
	EndDo
	
	SCR->(dbSetOrder(1))
	If SCR->(dbSeek(xFilial("SCR") + "PC" + _cNumPed))
	
		// Preencho a tabela de processos de aprovacao do pedido do html chamada "t2." com seus respectivos campos.
		While SCR->(!Eof()) .and. (Alltrim(SCR->CR_NUM) == Alltrim(_cNumPed) .and. (SCR->CR_TIPO == "PC"))
			_cSituaca := ""
			
			Do Case
			Case SCR->CR_STATUS == "01"
				_cSituaca := "Aguardando Aprova&ccedil;&atilde;o"
				_cTag 	 := "tag1"
			Case SCR->CR_STATUS == "02"
				_cSituaca := "Em Aprova&ccedil;&atilde;o"
				_cTag 	 := "tag2"
			Case SCR->CR_STATUS == "03"
				_cSituaca := "Aprovado"
				_cTag 	 := "tag3"
			Case SCR->CR_STATUS == "04"
				_cSituaca := "Bloqueado"
				_cTag 	 := "tag4"
			Case SCR->CR_STATUS == "05"
				_cSituaca := "Liberado"
				_cTag 	 := "tag5"
			EndCase             
	
			aAdd((oHtml:ValByName("t2.1"))	,SCR->CR_NIVEL)
			aAdd((oHtml:ValByName("t2.2"))	,UsrFullName(SCR->CR_USER))
			aAdd((oHtml:ValByName("t2.3"))	,_cSituaca)
			aAdd((oHtml:ValByName("t2.4"))	,Iif(Empty(UsrRetName(SCR->CR_USERLIB)),"", UsrRetName(SCR->CR_USERLIB)))
			aAdd((oHtml:ValByName("t2.5"))	,DtoC(SCR->CR_DATALIB))
			aAdd((oHtml:ValByName("t2.6"))	,Iif(Empty(SCR->CR_OBS),"", SCR->CR_OBS))
			aAdd((oHtml:ValByName("t2.7"))	,_cTag)        
	
			SCR->(dbSkip())
		Enddo
	Else
		aAdd((oHtml:ValByName("t2.1"))	,"")
		aAdd((oHtml:ValByName("t2.2"))	,"")
		aAdd((oHtml:ValByName("t2.3"))	,"")
		aAdd((oHtml:ValByName("t2.4"))	,"")
		aAdd((oHtml:ValByName("t2.5"))	,"")
		aAdd((oHtml:ValByName("t2.6"))	,"")
		aAdd((oHtml:ValByName("t2.7"))	,"")
	EndIf
	
	_cRetorno := oProcess:fProcessID + oProcess:fTaskID

	_cAprov	:= ProxAprov( _cNumPed )

	SC7->(dbGoTo( _nSC7Rec ))

	oHtml:ValByName("Aprovador"	, Alltrim(UsrFullName(_cAprov))	)
	oHtml:ValByName("Aprov"		, _cAprov						)
	oHtml:ValByName("Compr"		, SC7->C7_USER					)

	oHtml:ValByName("VlrTotal"	, AllTrim(Transform(_nTotal  ,SC7->(GetSx3Cache("C7_TOTAL" ,"X3_PICTURE")))))
	oHtml:ValByName("Desconto"	, AllTrim(Transform(_nDesc   ,SC7->(GetSx3Cache("C7_VLDESC","X3_PICTURE")))))
	oHtml:ValByName("Frete"		, AllTrim(Transform(_nFrete  ,SC7->(GetSx3Cache("C7_VALFRE","X3_PICTURE")))))
	oHtml:ValByName("VlrLiq"	, AllTrim(Transform(_nTotLiq ,SC7->(GetSx3Cache("C7_TOTAL" ,"X3_PICTURE")))))

	SCR->(dbSetOrder(1))
	If SCR->(dbSeek(xFilial("SCR") + "PC" + _cNumPed))

		While SCR->(!Eof()) .and. (SCR->CR_NUM == _cNumPed .and. (SCR->CR_TIPO == "PC"))
			_cSituaca := "" 
			
			Do Case
			Case SCR->CR_STATUS == "01"
				_cSituaca := 'Aguardando Aprova&ccedil;&atilde;o' 
				_cTag 	 := "tag1"
			Case SCR->CR_STATUS == "02"
				_cSituaca := 'Em Aprova&ccedil;&atilde;o'
				_cTag 	 := "tag2"
			Case SCR->CR_STATUS == "03"
				_cSituaca := 'Aprovado'
				_cTag 	 := "tag3"
			Case SCR->CR_STATUS == "04"
				_cSituaca := 'Bloqueado'
				_cTag 	 := "tag4"
			Case SCR->CR_STATUS == "05"
				_cSituaca := 'Liberado'
				_cTag 	 := "tag5"
			EndCase

			aAdd((oHtml:ValByName("t2.1")) , SCR->CR_NIVEL							)
			aAdd((oHtml:ValByName("t2.2")) , Alltrim(UsrFullName(SCR->CR_USER))	)
			aAdd((oHtml:ValByName("t2.3")) , _cSituaca								)
			aAdd((oHtml:ValByName("t2.4")) , Alltrim(UsrRetName(SCR->CR_USERLIB))	)
			aAdd((oHtml:ValByName("t2.5")) , DtoC(SCR->CR_DATALIB)					)
			aAdd((oHtml:ValByName("t2.6")) , Alltrim(SCR->CR_OBS)					)
			aAdd((oHtml:ValByName("t2.7")) , _cTag									)

			SCR->(dbSkip())
		EndDo
	Else
		aAdd((oHtml:ValByName("t2.1"))	,"")
		aAdd((oHtml:ValByName("t2.2"))	,"")
		aAdd((oHtml:ValByName("t2.3"))	,"")
		aAdd((oHtml:ValByName("t2.4"))	,"")
		aAdd((oHtml:ValByName("t2.5"))	,"")
		aAdd((oHtml:ValByName("t2.6"))	,"")
		aAdd((oHtml:ValByName("t2.7"))	,"")
	EndIf

	_cTo := UsrRetMail(_cAprov)
	_cTo := 'jeulalio@itup.com.br'

	_cArquivo := "pedido_" + _cNumPed + "_" + _cRetorno + ".htm"
	
	If _lExt	// Utiliza Link Externo
		_cLink := cIPEHTML
	Else
		_cLink := cIPIHTML
	EndIf
	
	oHtml:ValByName("WFUrl"      , _cLink + "WFHTTPRET.APL")

	_cLink += _cArquivo

	/*---------------------------------------------*
	 | Monta e-mail para enviar ao aprovador.      |
	 *---------------------------------------------*/
	_cBody := " <!DOCTYPE html>" + CRLF
	_cBody += " <html>" + CRLF

	_cBody += "  <head>" + CRLF
	_cBody += "  <meta charset='UTF-8'>" + CRLF
	_cBody += "  <style>" + CRLF
	_cBody += "  footer{" + CRLF
	_cBody += "  border:2px solid #FFC100;" + CRLF
	_cBody += "  border-radius:25px;" + CRLF
	_cBody += "  outline-width:thin;" + CRLF
	_cBody += "  text-indent:10px;" + CRLF
	_cBody += "  font-style:bold;" + CRLF
	_cBody += "  font-size:12px;" + CRLF
	_cBody += "  width:450px;" + CRLF
	_cBody += "  }" + CRLF
	_cBody += "  @media print{" + CRLF
	_cBody += "  header {display: none;}" + CRLF
	_cBody += "  footer {display: none;}" + CRLF
	_cBody += "  }" + CRLF
	_cBody += "  </style>" + CRLF
	_cBody += "  <title>" + _cAssunto + "</title>" + CRLF
	_cBody += "  </head>" + CRLF

	_cBody += " <body>" + CRLF
	_cBody += " <form name='" + _cRetorno + "'>" + CRLF

	_cBody += " <article>" + CRLF
	_cBody += " <header>" + CRLF
	_cBody += " <table border='0' width='100%' bordercolor='#FFC100' bordercolorlight='#FFC100' bordercolordark='#000000' cellspacing='1' cellpadding='0'>" + CRLF
	_cBody += "   <tr>" + CRLF
	_cBody += "       <td height='13' width='41%'>" + CRLF
	_cBody += "           <p align='left'><font size='3'><figure><img src='" + _cLogo + "' width='400' height='65'></figure></font></p>" + CRLF
	_cBody += "       </td>" + CRLF
	_cBody += "       <td height='13' width='59%'>" + CRLF
	_cBody += "         <p align='left'><b><font face='Arial' size='6''>" + _cAssunto + "</font></b>" + CRLF
	_cBody += "       </td>" + CRLF
	_cBody += "   </tr>" + CRLF
	_cBody += " </table>" + CRLF
	_cBody += " </header>" + CRLF
	_cBody += " <hr color='#FFC100'>" + CRLF
	_cBody += " </article>" + CRLF
	_cBody += " <br><br>" + CRLF

	_cBody += " <font face='Calibri,Verdana,Tahoma,Times New Roman' size=2>" + CRLF
	_cBody += "Prezado Aprovador(a),<br><br>" + CRLF
	_cBody += "<a href=" + _cLink + " style='color:#90ACD4; text-decoration:none; font-weight:bold;'>Clique aqui</a> para aprovar/reprovar o Pedido de Compras n� " + Alltrim(_cNumPed) + ".<br><br>" + CRLF
	_cBody += " </font>" + CRLF

	_cBody += " <br><br>" + CRLF
	_cBody += " <center>" + CRLF
	_cBody += " <footer>" + CRLF
	_cBody += " <font face='Verdana, Arial, Helvetica, sans-serif' size='1'><b>Mensagem gerada automaticamente. Por favor, nao responder.</b></font>" + CRLF
	_cBody += " </footer>" + CRLF
	_cBody += " </center>" + CRLF
	_cBody += " </form>" + CRLF
	_cBody += " </body>" + CRLF
	_cBody += " </html>"
	
	_cBody := HtmlAcento( _cBody )

	oProcess:cTo 	:= Nil		// _cTo
	oProcess:cBody	:= _cBody

	For _nX := 1 to Len(_aAnexo)
		oProcess:AttachFile( _aAnexo[_nX] )
	Next
	
	_cHtmlTxt := oProcess:Start() + ".htm"
	
	If Len(oProcess:aAttFiles) == 0
		oHtml:SaveFile("\workflow\emp" + cEmpAnt + "\temp\" + _cHtmlTxt)
		aAdd(oProcess:aAttFiles, "\workflow\emp" + cEmpAnt + "\temp\" + _cHtmlTxt )
	EndIf
	
	_cHtmlTxt	:= WFLoadFile(oProcess:aAttFiles[Len(oProcess:aAttFiles)])
	
	If _lExt	// Externo
		_cHtmlTxt := StrTran( _cHtmlTxt, "<URLRETORNO>", cIPEHTML + "WFHTTPRET.APL" )
	Else
		_cHtmlTxt := StrTran( _cHtmlTxt, "<URLRETORNO>", cIPIHTML + "WFHTTPRET.APL" )	
	EndIf

	WFSaveFile(_cDestino + _cArquivo, _cHtmlTxt)

	/*---------------------------------------------*
	 | Envia e-mail.                               |
	 *---------------------------------------------*/
	If !Empty(_cRetorno)
		If u_SendMail( _cFrom, _cTo, "", "", _cAssunto, _cBody, _cAnexo )
			ConOut(FunName() + " - E-mail de envio de aprovacao de pedido de compras (" + _cNumPed + ") enviado com sucesso para " + _cTo + "!")
		EndIf
	EndIf

	fErase(oProcess:aAttFiles[Len(oProcess:aAttFiles)])
Else
	If IsBlind()
		ConOut("Arquivo " + _cArqHtml + " nao encontrado!")
	EndIf
EndIf

SCR->(RestArea( _aAreaSCR ))
CTH->(RestArea( _aAreaCTH ))
SB1->(RestArea( _aAreaSB1 ))
SC7->(RestArea( _aAreaSC7 ))
SE4->(RestArea( _aAreaSE4 ))
SC1->(RestArea( _aAreaSC1 ))
SA2->(RestArea( _aAreaSA2 ))
RestArea( _aAreaOld )

Return Nil

/*=====================================================================*
|| Funcao:     WfRetPed                                                ||
|| Autor:      Michel Taipina                                          ||
|| Data:       22.03.2018                                              ||
|| Descricao:  Retorno do Workflow do Pedido de Compras.               ||
 *=====================================================================*/
User Function WfRetPed( oProcess )
Local   _aAreaOld := GetArea()
Local   _aAreaSCR := SCR->(GetArea())
Local   _aSaldo   := {}
Local   _lAprovou := .f.
Local   _cNumPed  := ""
Local   _cGrpApr  := ""
Local   _cAprov   := ""
Local   _cObs     := ""
Local   _cAprSAL  := ""
Local   _nTotal   := 0
Local   _nSalDif  := 0

Private _nSC7Rec  := 0

_cNumPed := oProcess:oHtml:RetByName("Pedido"	)
_cGrpApr := oProcess:oHtml:RetByName("Grupo"	)
_cAprov  := oProcess:oHtml:RetByName("Aprov"	)
_cObs    := Alltrim(oProcess:oHtml:RetByName("OBS"))

dbSelectArea("SC7")
SC7->(dbSetOrder(1))
SC7->(dbSeek(xFilial("SC7") + _cNumPed))

SCR->(dbSetOrder(2))
SCR->(dbSeek(xFilial("SCR") + "PC" + PadR(_cNumPed,Len(SCR->CR_NUM)) + _cAprov))

dbSelectArea("SAL")
SAL->(dbSetOrder(3))

If Upper(oProcess:oHtml:RetByName("opc")) == "S"	// Aprovado
	If SAL->(dbSeek(xFilial("SAL") + SC7->C7_APROV + SCR->CR_APROV))
		
		Do Case
		Case SAL->AL_LIBAPR == "A" .and. xAlcLim(SCR->CR_APROV,SCR->CR_TOTAL,SCR->CR_MOEDA,SCR->CR_TXMOEDA)
			_aSaldo  := MaSalAlc(SCR->CR_APROV, dDataBase)
			_nTotal  := xMoeda(SCR->CR_TOTAL, SCR->CR_MOEDA, _aSaldo[2], SCR->CR_EMISSAO,, SCR->CR_TXMOEDA)
			_nSalDif := _aSaldo[01] - _nTotal
			
			If _nSalDif < 0
				ConOut(FunName() + " - Bloqueio por Insuficiencia de Saldo - Pedido: " + _cNumPed)

				If RecLock("SCR",.f.)
					SCR->CR_DATALIB	:= dDataBase
					SCR->CR_OBS		:= _cObs
					SCR->CR_STATUS	:= "03"
					
					SCR->(MsUnLock())
				EndIf
				
				oProcess:Finish()
				
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + _cNumPed))
				/*---------------------------------------------*
				 | Envia para o proximo nivel de aprovacao.    |
				 *---------------------------------------------*/
				WfEnvPed(.F., oProcess)	
			Else
				If RecLock("SCR",.f.)
					SCR->CR_DATALIB	:= dDataBase
					SCR->CR_OBS		:= _cObs
					SCR->CR_STATUS	:= "03"
					
					SCR->(MsUnLock())
				EndIf
				
				SAL->(dbSetOrder(1))
     			If SAL->(dbSeek(xFilial("SAL") + _cGrpApr))
					While ! SAL->(EOF()) .and. xFilial("SAL") == SAL->AL_FILIAL .and. SAL->AL_COD == _cGrpApr
           				If (_cAprov == SAL->AL_USER)
               				_cAprSAL := SAL->AL_APROV
                   		EndIf
                     	SAL->(dbSkip())
					EndDo
               	EndIf
				
				dbSelectArea("SCS")
				SCS->(dbSetOrder(2))
				If SCS->(dbSeek(xFilial("SCS") + _cAprSAL + DtoS(dDataBase)))
					If Reclock("SCS",.F.)
						SCS->CS_SALDO := CS_SALDO - _nTotal
						
						SCS->(MsUnlock())
					EndIf
				EndIf
				
				dbselectarea("SC7")
				SC7->(dbSetOrder(1))
				If SC7->(dbSeek( xFilial("SC7") + _cNumPed ))
					While SC7->(!Eof()) .and. SC7->( C7_FILIAL + C7_NUM ) == xFilial("SC7") + _cNumPed
						If RecLock("SC7",.f.)
							SC7->C7_CONAPRO := "L"

							SC7->(MsUnLock())
						EndIf
						
						SC7->(dbSkip())
					EndDo
				EndIf
				
				WfEmlRet( oProcess, _cNumPed, .t. )
				
				oProcess:Finish()

				If LibProxNvl( _cNumPed, Soma1(SCR->CR_NIVEL) )
					dbSelectArea("SC7")
					SC7->(dbSetOrder(1))
					SC7->(dbSeek(xFilial("SC7") + _cNumPed))
					_nSC7Rec := SC7->(Recno())
					/*---------------------------------------------*
					 | Envia para o proximo nivel de aprovacao.    |
					 *---------------------------------------------*/
					WfEnvPed(.F., oProcess)
				EndIf				
			EndIf		
		
		Case SAL->AL_LIBAPR == "V"		// Apenas Visto
			If RecLock("SCR",.f.)
				SCR->CR_DATALIB	:= dDataBase
				SCR->CR_OBS		:= _cObs
				SCR->CR_STATUS	:= "03"
				
				SCR->(MsUnLock())
			EndIf
			
			WfEmlRet( oProcess, _cNumPed, .t. )
			
			oProcess:Finish()
			
			_lAprovou := .T.
			If SCR->(dbSeek(xFilial("SCR") + "PC" + _cNumPed, .T.) )
				While SCR->(!Eof()) .and. (SCR->CR_NUM == _cNumPed .and. (SCR->CR_TIPO == "PC"))
					If SCR->CR_STATUS != "03"
						_lAprovou := .F.
						Exit
					EndIf

					SCR->( dbSkip() )
				EndDo
			EndIf
			
			If _lAprovou
				dbselectarea("SC7")
				SC7->(dbSetOrder(1))
				If SC7->(dbSeek( xFilial("SC7") + _cNumPed ))
					While SC7->(!Eof()) .and. SC7->( C7_FILIAL + C7_NUM ) == xFilial("SC7") + _cNumPed
						If RecLock("SC7",.f.)
							SC7->C7_CONAPRO := "L"
							
							SC7->(MsUnlock())
						EndIf
						
						SC7->(dbSkip())
					EndDo
				EndIf
			Else
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + _cNumPed))
				/*---------------------------------------------*
				 | Envia para o proximo nivel de aprovacao.    |
				 *---------------------------------------------*/
				WfEnvPed(.F., oProcess)			
			EndIf

			If LibProxNvl( _cNumPed, Soma1(SCR->CR_NIVEL) )
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + _cNumPed))
				_nSC7Rec := SC7->(Recno())
				/*---------------------------------------------*
				 | Envia para o proximo nivel de aprovacao.    |
				 *---------------------------------------------*/
				WfEnvPed(.F., oProcess)	
			EndIf
		OtherWise
			If RecLock("SCR",.f.)
				SCR->CR_DATALIB	:= dDataBase
				SCR->CR_OBS		:= _cObs
				SCR->CR_STATUS	:= "03"
				
				SCR->(MsUnLock())
			EndIf
			
			oProcess:Finish()

			If LibProxNvl( _cNumPed, Soma1(SCR->CR_NIVEL) )
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + _cNumPed))
				_nSC7Rec := SC7->(Recno())
				/*---------------------------------------------*
				 | Envia para o proximo nivel de aprovacao.    |
				 *---------------------------------------------*/
				WfEnvPed(.F., oProcess)
			EndIf
		EndCase
	Else
		If RecLock("SCR",.f.)
			SCR->CR_DATALIB	:= dDataBase
			SCR->CR_OBS		:= _cObs
			SCR->CR_STATUS	:= "03"
			
			SCR->(MsUnLock())
		EndIf
		
		oProcess:Finish()

		If LibProxNvl( _cNumPed, Soma1(SCR->CR_NIVEL) )
			dbSelectArea("SC7")
			SC7->(dbSetOrder(1))
			SC7->(dbSeek(xFilial("SC7") + _cNumPed))
			_nSC7Rec := SC7->(Recno())
			/*---------------------------------------------*
			 | Envia para o proximo nivel de aprovacao.    |
			 *---------------------------------------------*/
			WfEnvPed(.F., oProcess)
		EndIf
	EndIf
Else	// Reprovado
	If SCR->(dbSeek(xFilial("SCR") + "PC" + PadR(_cNumPed,Len(SCR->CR_NUM)) + _cAprov))
		If RecLock("SCR",.f.)
			SCR->CR_DATALIB	:= dDataBase
			SCR->CR_OBS		:= _cObs
			SCR->CR_STATUS	:= "04"
			
			SCR->(MsUnLock())
		EndIf
	EndIf
	
	dbSelectArea("SCR")
	SCR->(dbSetOrder(1))
	If SCR->(dbSeek(xFilial("SCR") + "PC" + _cNumPed))
		While !SCR->(Eof()) .And. SCR->(CR_FILIAL + CR_TIPO + CR_NUM) == xFilial("SCR") + "PC" + _cNumPed
			If RecLock("SCR",.F.)
				SCR->CR_DATALIB	:= dDataBase
				SCR->CR_OBS		:= _cObs
				SCR->CR_STATUS	:= "04"
				
				SCR->(MsUnlock())
			EndIf
			
			SCR->(dbSkip())	
		EndDo
	EndIf

	dbselectarea("SC7")
	SC7->(dbSetOrder(1))
	If SC7->(dbSeek( xFilial("SC7") + _cNumPed ))
		While SC7->(!Eof()) .and. SC7->( C7_FILIAL + C7_NUM ) == xFilial("SC7") + _cNumPed
			If RecLock("SC7",.f.)
				SC7->C7_CONAPRO := "R"

				SC7->(MsUnLock())
			EndIf
			
			SC7->(dbSkip())
		EndDo
	EndIf

	WfEmlRet( oProcess, _cNumPed, .f. )
	
	oProcess:Finish()
EndIf

SCR->(RestArea( _aAreaSCR ))
RestArea( _aAreaOld )

Return

/*=====================================================================*
|| Funcao:     WfEmlRet                                                ||
|| Autor:      Michel Taipina                                          ||
|| Data:       23.03.2018                                              ||
|| Descricao:  Envia e-mail de notificacao da resposta da aprovacao.   ||
 *=====================================================================*/
Static Function WfEmlRet( oProcess, _cNumPed, _lAprov )
Local   _lRet     := .f.
Local   _cFrom    := ""
Local   _cTo      := ""
Local   _cAssunto := "Retorno de Aprovacao - Pedido de Compras"
Local   _cBody    := ""
Local   _cLogo    := SuperGetMv("IT_LOGO",.f.,"https://www.kapsch.net/KapschInternet/media/CarrierCom/PressCorner/Kapsch_RGB.png")
Local   _cObs     := ""

Default _cNumPed  := ""
Default _lAprov   := .t.

_cAssunto := "Retorno de Aprovacao - Pedido de Compras n� " + _cNumPed

_cFrom    := Alltrim(UsrRetMail(oProcess:oHtml:RetByName("Aprov")))
_cTo      := Alltrim(UsrRetMail(oProcess:oHtml:RetByName("Compr")))
_cTo := 'jeulalio@itup.com.br'

_cObs     := Alltrim(oProcess:oHtml:RetByName("OBS"))

If Empty(_cTo)
	ConOut(FunName() + " - E-mail de retorno de aprovacao do Pedido de Compras n� " + _cNumPed + " nao enviado comprador com e-mail invalido!")
	_lRet := .f.
Else
	/*---------------------------------------------*
	 | Monta e-mail para enviar ao comprador.      |
	 *---------------------------------------------*/
	_cBody := " <!DOCTYPE html>" + CRLF
	_cBody += " <html>" + CRLF

	_cBody += "  <head>" + CRLF
	_cBody += "  <meta charset='UTF-8'>" + CRLF
	_cBody += "  <style>" + CRLF
	_cBody += "  footer{" + CRLF
	_cBody += "  border:2px solid #FFC100;" + CRLF
	_cBody += "  border-radius:25px;" + CRLF
	_cBody += "  outline-width:thin;" + CRLF
	_cBody += "  text-indent:10px;" + CRLF
	_cBody += "  font-style:bold;" + CRLF
	_cBody += "  font-size:12px;" + CRLF
	_cBody += "  width:450px;" + CRLF
	_cBody += "  }" + CRLF
	_cBody += "  @media print{" + CRLF
	_cBody += "  header {display: none;}" + CRLF
	_cBody += "  footer {display: none;}" + CRLF
	_cBody += "  }" + CRLF
	_cBody += "  </style>" + CRLF
	_cBody += "  <title>" + _cAssunto + "</title>" + CRLF
	_cBody += "  </head>" + CRLF

	_cBody += " <body>" + CRLF
	_cBody += " <form name='" + FunName() + "'>" + CRLF

	_cBody += " <article>" + CRLF
	_cBody += " <header>" + CRLF
	_cBody += " <table border='0' width='100%' bordercolor='#FFC100' bordercolorlight='#FFC100' bordercolordark='#000000' cellspacing='1' cellpadding='0'>" + CRLF
	_cBody += "   <tr>" + CRLF
	_cBody += "       <td height='13' width='41%'>" + CRLF
	_cBody += "           <p align='left'><font size='3'><figure><img src='" + _cLogo + "' width='400' height='65'></figure></font></p>" + CRLF
	_cBody += "       </td>" + CRLF
	_cBody += "       <td height='13' width='59%'>" + CRLF
	_cBody += "         <p align='left'><b><font face='Arial' size='6''>" + _cAssunto + "</font></b>" + CRLF
	_cBody += "       </td>" + CRLF
	_cBody += "   </tr>" + CRLF
	_cBody += " </table>" + CRLF
	_cBody += " </header>" + CRLF
	_cBody += " <hr color='#FFC100'>" + CRLF
	_cBody += " </article>" + CRLF
	_cBody += " <br><br>" + CRLF

	_cBody += " <font face='Calibri,Verdana,Tahoma,Times New Roman' size=2>" + CRLF
	_cBody += "Prezado Comprador(a),<br><br>" + CRLF
	_cBody += "O Pedido de Compras n� " + Alltrim(_cNumPed) + " foi "
	If _lAprov
		_cBody += "Aprovado."
		
		If !Empty(_cObs)
			_cBody += "<br><br><b>Observacao:</b><br>" + CRLF
			_cBody += _cObs
		EndIf
	Else
		_cBody += "Reprovado." + CRLF
		
		_cBody += "<br><br><b>Motivo:</b><br>" + CRLF
		_cBody += _cObs
	EndIf
	_cBody += "<br><br>" + CRLF
	_cBody += " </font>" + CRLF

	_cBody += " <br><br>" + CRLF
	_cBody += " <center>" + CRLF
	_cBody += " <footer>" + CRLF
	_cBody += " <font face='Verdana, Arial, Helvetica, sans-serif' size='1'><b>Mensagem gerada automaticamente. Por favor, nao responder.</b></font>" + CRLF
	_cBody += " </footer>" + CRLF
	_cBody += " </center>" + CRLF
	_cBody += " </form>" + CRLF
	_cBody += " </body>" + CRLF
	_cBody += " </html>"
	
	_cBody := HtmlAcento( _cBody )

	If u_SendMail( _cFrom, _cTo, "", "", _cAssunto, _cBody, "" )
		ConOut(FunName() + " - E-mail de retorno de aprovacao do Pedido de Compras n� " + _cNumPed + " enviado com sucesso para " + _cTo + "!")
		_lRet := .t.
	Else
		ConOut(FunName() + " - E-mail de retorno de aprovacao do Pedido de Compras n� " + _cNumPed + " nao enviado para " + _cTo + "!")
		_lRet := .f.
	EndIf
EndIf

Return _lRet

/*=====================================================================*
|| Funcao:     ProxAprov                                               ||
|| Autor:      Michel Taipina                                          ||
|| Data:       22.03.2018                                              ||
|| Descricao:  Retorna o proximo aprovador.                            ||
 *=====================================================================*/
Static Function ProxAprov( _cNumPed )
Local   _aAreaOld := GetArea()
Local   _aAreaSCR := SCR->(GetArea())
Local   _cAprov   := ""

dbSelectArea("SCR")
SCR->(dbSetOrder(1))
If SCR->(dbSeek(xFilial("SCR") + "PC" + _cNumPed, .T.))
	While SCR->( !Eof() ) .and. SCR->CR_FILIAL == xFilial("SCR") .and. SCR->CR_TIPO == "PC" .and. Alltrim(SCR->CR_NUM) == Alltrim(_cNumPed) 
		If Empty(SCR->CR_DATALIB)
			If Empty(_cAprov)
				_cAprov := SCR->CR_USER
			
				Exit
			EndIf
		EndIf
		SCR->( dbSkip() )
	EndDo
EndIf

RestArea( _aAreaSCR )
RestArea( _aAreaOld )

Return _cAprov

/*=====================================================================*
|| Funcao:     LibProxNvl                                              ||
|| Autor:      Michel Taipina                                          ||
|| Data:       10.08.2018                                              ||
|| Descricao:  Libera proximo nivel de aprovacao.                      ||
 *=====================================================================*/
Static Function LibProxNvl( _cNumPed, _cNivel )
Local   _aAreaOld := GetArea()
Local   _aAreaSCR := SCR->(GetArea())
Local   _lRet     := .f.
Local   _cQuery   := ""

_cQuery := " SELECT SCR.R_E_C_N_O_ SCRRECNO" + CRLF
_cQuery += "   FROM " + RetSqlName("SCR") + " SCR" + CRLF
_cQuery += "  WHERE CR_FILIAL  = '" + xFilial("SCR") + "'" + CRLF
_cQuery += "    AND CR_NUM     = '" + _cNumPed + "'" + CRLF
_cQuery += "    AND CR_TIPO    = 'PC'" + CRLF
_cQuery += "    AND CR_NIVEL   = '" + _cNivel + "'" + CRLF
_cQuery += "    AND CR_DATALIB = ''" + CRLF
_cQuery += "    AND CR_STATUS  = '01'" + CRLF
_cQuery += "    AND SCR.D_E_L_E_T_ = ''"

If Select("TRBSCR") > 0
	TRBSCR->(dbCloseArea())
EndIf

TcQuery _cQuery New Alias "TRBSCR"

While TRBSCR->(!Eof())
	dbSelectArea("SCR")
	SCR->(dbSetOrder(1))
	SCR->(dbGoTo(TRBSCR->SCRRECNO))
	
	If RecLock("SCR",.f.)
		SCR->CR_STATUS := "02"
	
		SCR->(MsUnlock())
	EndIf
	
	_lRet := .t.

	TRBSCR->(dbSkip())
EndDo

TRBSCR->(dbCloseArea())

RestArea( _aAreaSCR )
RestArea( _aAreaOld )

Return _lRet

/*=====================================================================*
|| Funcao:     xAlcLim                                                 ||
|| Autor:      Michel Taipina                                          ||
|| Data:       23.03.2018                                              ||
|| Descricao:  Verifica os limites minimos e maximos do aprovador.     ||
 *=====================================================================*/
Static Function xAlcLim( _cAprov, _nValor, _nMoeda, _nTaxa )
Local   _aAreaOld := GetArea()
Local   _lRet     := .f.
Local   _nValMin  := 0
Local   _nValMax  := 0

Default _nMoeda := 1
Default _nTaxa  := 0

dbSelectArea("SAK")
SAK->(dbSetOrder(1))
If SAK->(dbSeek(xFilial("SAK") + _cAprov))
	If _nTaxa > 0
		_nValMin := xMoeda(SAK->AK_LIMMIN,SAK->AK_MOEDA,If(_nMoeda > 1,_nMoeda,1),dDataBase,,,_nTaxa)
		_nValMax := xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,If(_nMoeda > 1,_nMoeda,1),dDataBase,,,_nTaxa)
	Else
		_nValMin := xMoeda(SAK->AK_LIMMIN,SAK->AK_MOEDA,1,dDataBase)
		_nValMax := xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,1,dDataBase)
	Endif

	If SAL->AL_AUTOLIM == "S" 
		If  _nValor >= _nValMin .And. _nValor <= _nValMax
			_lRet := .T.
		EndIf
	Else
		If  _nValor <= _nValMax
			_lRet := .T.
		EndIf
	EndIf
EndIf

RestArea( _aAreaOld )

Return _lRet

/*=====================================================================*
|| Funcao:     HTMLAcento                                              ||
|| Autor:      Michel Taipina                                          ||
|| Data:       27.03.2018                                              ||
|| Descricao:  Substitui acentos e caracteres especiais por            ||
||             representacao em formato HTML.                          ||
 *=====================================================================*/
Static Function HtmlAcento( _cTexto )
Local _aAcentos := {}
Local _nx

_aAcentos := { {"�"+chr(65533),"&Aacute;"},{"á","&aacute;"},{"À","&Agrave;"},{"Â","&Acirc;" },{"à","&agrave;"},;
			   {"Â","&Acirc;" },{"â","&acirc;" },{"Ä","&Auml;"  },{"ä","&auml;"  },{"Ã","&Atilde;"},;
			   {"ã","&atilde;"},{"Å","&Aring;" },{"å","&aring;" },{"Æ","&Aelig;" },{"æ","&aelig;" },;
			   {"Ç","&Ccedil;"},{"ç","&ccedil;"},{"�"+chr(65533),"&Eth;"   },{"ð","&eth;"   },{"É","&Eacute;"},;
			   {"é","&eacute;"},{"È","&Egrave;"},{"è","&egrave;"},{"Ê","&Ecirc;" },{"ê","&ecirc;" },;
			   {"Ë","&Euml;"  },{"ë","&euml;"  },{"�"+chr(65533),"&Iacute;"},{"í","&iacute;"},{"Ì","&Igrave;"},;
			   {"ì","&igrave;"},{"Î","&Icirc;" },{"î","&icirc;" },{"�"+chr(65533),"&Iuml;"  },{"ï","&iuml;"  },;
			   {"Ñ","&Ntilde;"},{"ñ","&ntilde;"},{"Ó","&Oacute;"},{"ó","&oacute;"},{"Ò","&Ograve;"},;
			   {"ò","&ograve;"},{"Ô","&Ocirc;" },{"ô","&ocirc;" },{"Ö","&Ouml;"  },{"ö","&ouml;"  },;
			   {"Õ","&Otilde;"},{"õ","&otilde;"},{"Ø","&Oslash;"},{"ø","&oslash;"},{"ß","&szlig;" },;
			   {"Þ","&Thorn;" },{"þ","&thorn;" },{"Ú","&Uacute;"},{"ú","&uacute;"},{"Ù","&Ugrave;"},;
			   {"ù","&ugrave;"},{"Û","&Ucirc;" },{"û","&ucirc;" },{"Ü","&Uuml;"  },{"ü","&uuml;"  },;
			   {"�"+chr(65533),"&Yacute;"},{"ý","&yacute;"},{"ÿ","&yuml;"  },{"©","&copy;"  },{"®","&reg;"   },;
			   {"™","&trade;" },{"&","&amp;"   },{"€","&euro;"  },;
			   {"¢","&cent;"  },{"£","&pound;" },{"‘","&lsquo;" },{"’","&rsquo;" },{"“","&ldquo;" },;
			   {"�"+chr(65533),"&rdquo;" },{"«","&laquo;" },{"»","&raquo;" },{"—","&mdash;" },{"–","&ndash;" },;
			   {"°","&deg;"   },{"±","&plusmn;"},{"¼","&frac14;"},{"½","&frac12;"},{"¾","&frac34;"},;
			   {"×","&times;" },{"÷","&divide;"},{"ß","&beta;"  }}
						
For _nx:= 1 to len( _aAcentos )
	 _cTexto := StrTran( _cTexto, _aAcentos[_nx,1], _aAcentos[_nx,2] ) 	
Next

Return _cTexto

/*=====================================================================*
|| Funcao:     SendMail                                                ||
|| Autor:      Michel Taipina                                          ||
|| Data:       12.07.2017                                              ||
|| Descricao:  Envia e-mail utilizando SendMail.                       ||
 *=====================================================================*/
User Function SendMail( _cFrom, _cMailTo, _cMailCC, _cMailBcc, _cSubject, _cBody, _cAttach )
Local   _aAreaOld  := GetArea()
Local   _aAreaWF7  := WF7->(GetArea())
Local   _cConta    := Alltrim( GetMv("MV_RELACNT") )
Local   _cServer   := Alltrim( GetMv("MV_RELSERV") )
Local   _cSenha    := Alltrim( GetMv("MV_RELPSW" ) )
Local   _lAut      := GetMv("MV_RELAUTH",.f.)
Local   _lResult   := .f.
Local   _cError	   := ""

Default _cMailTo   := ""
Default _cMailCC   := ""
Default _cMailBCC  := ""
Default _cSubject  := ""
Default _cBody     := ""
Default _cAttach   := "" 
Default _cFrom 	   := ""

If Empty(Alltrim(_cFrom))
	_cFrom 	 := Alltrim(GetMv("MV_RELFROM"))
EndIf

If Empty(Alltrim(_cMailTo)) .and. Empty(Alltrim(_cMailCC)) .and. Empty(Alltrim(_cMailBCC))
	_cMailTo := _cFrom
EndIf

If Empty(Alltrim(_cFrom)) .or. (_lAut .and. (Empty(Alltrim(_cConta)) .or. Empty(Alltrim(_cSenha))))
	dbSelectArea("WF7")
	If WF7->(dbSeek(xFilial("WF7")))
		If !Empty(Alltrim(WF7->WF7_ENDERE))
			_cFrom := Alltrim(WF7->WF7_ENDERE)
		EndIf
		
		If _lAut
			If !Empty(Alltrim(WF7->WF7_AUTUSU))
				_cConta := Alltrim(WF7->WF7_AUTUSU)
			EndIf
			
			If !Empty(Alltrim(WF7->WF7_AUTSEN))
				_cSenha := Alltrim(WF7->WF7_AUTSEN)
			EndIf
		EndIf
	EndIf
EndIf

_cMailBCC := "jose.eulalio@outlook.com"

CONNECT SMTP SERVER _cServer ACCOUNT _cConta PASSWORD _cSenha RESULT _lResult

Sleep(500)
			
If !_lResult
	/*---------------------------------------------*
	 | Erro de conexao com o servidor de e-mail.   |
	 *---------------------------------------------*/
	GET MAIL ERROR _cError
	ConOut(_cError)
	If !IsBlind()
		MsgAlert(_cError,"Erro de conexao com Servidor de e-mail")
	EndIf
	RestArea( _aAreaWF7 )
	RestArea( _aAreaOld )
	Return Nil
EndIf

If _lAut
	_cFrom := Alltrim(GetMv("MV_RELFROM"))
	_lAut  := mailauth( _cConta, _cSenha )
Else
	_lAut  := .t.
EndIf

SEND        MAIL  	;
FROM        _cFrom	;
TO          _cMailTo ;
CC          _cMailCC ;
BCC         _cMailBCC;
SUBJECT     _cSubject;
BODY        _cBody	;
ATTACHMENT  _cAttach ;
format text result _lResult;
RESULT      _lResult
				
If !_lResult
	/*---------------------------------------------*
	 | Erro no envio do e-mail.                    |
	 *---------------------------------------------*/
	GET MAIL ERROR _cError
	ConOut(_cError + CRLF + "Erro ao enviar e-mail para " + Alltrim(_cMailTo))
	If !IsBlind()
		MsgAlert(_cError + CRLF + "Erro ao enviar e-mail para " + Alltrim(_cMailTo) ,"Erro no envio de e-mail")
	EndIf
EndIf

DISCONNECT SMTP SERVER

RestArea( _aAreaWF7 )
RestArea( _aAreaOld )

Return _lResult
