#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "tbiconn.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CWKFA005  ºAutor  ³ Microsiga          º Data ³ 25/11/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envio de Pedido de Compras para o fornecedor                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11 - PROJETO CNI                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CWKFA005(_cNumPC,_lEnvMail)
Local _cWfDir
Local _nSubTot  := 0
Local _nFrete   := 0
Local _nTotal   := 0
Local oHTML   
Local cQry	    := "" 
Local cUrlFo
Local cxLogin   := ""
Local cxSenha   := ""    
Local cxDataHr  := ""
Local cDescProd := ""
Local lPrjCni    := FindFunction("PRJCNI") .Or. GetRpoRelease("R6")

If lPrjCni
	_cWfDir   := Alltrim(GetNewPar("MV_WFDIRWF","\workflow") )
	cUrlFo    := GETMV("MV_XURLFO") //Parametro que guarda a URL do fornecedor  
	
	SC7->(dbSetOrder(1))
	SC7->(dbSeek(XFilial("SCR")+_cNumPC))

	//Abre o HTML
	oProcess := TWFProcess():New( "PEDIDO", "Pedido de Compras" )
	oProcess:NewTask( "000001", _cWfDir+"\Pedido.htm" )
	oProcess:cSubject := "Pedido de Compra Nr. " +SC7->C7_NUM
	oProcess:UserSiga := SC7->C7_USER
	oProcess:NewVersion(.T.)
	oHTML   := oProcess:oHTML

	SA2->(dbSetOrder(1))
	SA2->(dbSeek(XFilial("SA2")+SC7->(C7_FORNECE_C7_LOJA)))

	SE4->(dbSetOrder(1))
	SE4->(dbSeek(XFilial("SE4")+SC7->C7_COND))

	oHtml:ValByName( "NUMPC"      , SC7->C7_NUM )
	oHtml:ValByName( "c7_emissao" , Dtoc(SC7->C7_EMISSAO) )
	oHtml:ValByName( "a2_nome"    , SA2->A2_NOME )
	oHtml:ValByName( "a2_end"     , SA2->A2_END	)
	oHtml:ValByName( "a2_bairro"  , SA2->A2_BAIRRO )
	oHtml:ValByName( "a2_mun"     , SA2->A2_MUN )
	oHtml:ValByName( "a2_est"     , SA2->A2_EST )
	oHtml:ValByName( "c7_user"    , UsrRetname(SC7->C7_USER) )
	oHtml:ValByName( "e4_descri"  , SE4->E4_DESCRI )  

	cQry := " SELECT AI3_LOGIN, AI3_PSW "
	cQry += " FROM " + RetSqlName('AI5') + " AI5, " + RetSqlName('AI3') + " AI3 "
	cQry += " WHERE AI5_CODFOR = '" + SC7->C7_FORNECE + "' "  
	cQry += " AND AI5_LOJFOR = '" +SC7->C7_LOJA+ "' "
	cQry += " AND AI5.D_E_L_E_T_ = ' ' "
	cQry += " AND AI3_FILIAL = AI5_FILIAL "
	cQry += " AND AI3_CODUSU = AI5_CODUSU "
	cQry += " AND AI3.D_E_L_E_T_ = ' ' " 

	ChangeQuery(cQry)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQry),"QRY", .F., .T.)   

	dbSelectArea("QRY") 

	If QRY->(!EOF())
		cxLogin := QRY->AI3_LOGIN  //Login do fornecedor
		cxSenha := QRY->AI3_PSW    //Senha do fornecedor		
	EndIf

	While SC7->(!Eof()) .and. SC7->C7_FILIAL == XFilial("SC7") .and. SC7->C7_NUM == _cNumPC
		
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(XFilial("SB1")+SC7->C7_PRODUTO))
		
		cDescProd  := Posicione("SB5",1,xFilial("SB5")+SB1->B1_COD,"B5_CEME")
		DbSelectArea("SB1")
				
		AAdd( (oHtml:ValByName( "prod.cItem"    )),SC7->C7_ITEM )
		AAdd( (oHtml:ValByName( "prod.cCod"     )),SC7->C7_PRODUTO )
		//AAdd( (oHtml:ValByName( "prod.cDesc"    )),SB1->B1_DESC )
		AAdd( (oHtml:ValByName( "prod.cDesc"    )),Iif(Empty(cDescProd),SB1->B1_DESC,cDescProd) ) //pesquisar sempre pelo SB5 e depois no SB1 - em 29set11 Kley
		AAdd( (oHtml:ValByName( "prod.cUM"      )),SC7->C7_UM )
		AAdd( (oHtml:ValByName( "prod.nQuant"   )),TRANSFORM( SC7->C7_QUANT,'@E 999,999,999.99' ) )
		AAdd( (oHtml:ValByName( "prod.nVrUnit"  )),TRANSFORM( SC7->C7_PRECO,'@E 999,999,999.99' ) )
		AAdd( (oHtml:ValByName( "prod.nVrTotal" )),TRANSFORM( SC7->C7_TOTAL,'@E 999,999,999.99' ) )
		AAdd( (oHtml:ValByName( "prod.dEntrega" )),Dtoc(SC7->C7_DATPRF) )
		AAdd( (oHtml:ValByName( "prod.cObs" )),SC7->C7_OBS )
		WFSalvaID('SC7','SC7->C7_WFE_FOR', .T.)
		
		WFSalvaID('SC7','SC7->C7_XSTATUS', '')//Status = Emitido
		WFSalvaID('SC7','SC7->C7_DTRECPT', '')
		WFSalvaID('SC7','SC7->C7_DTCONPT', '')  
	   
		cxDataHr := DTOC(dDatabase)+" - "+Time()
	   
		WFSalvaID('SC7','SC7->C7_DTEMIPT', cxDataHr)//Grava data e hora da emissão
		
		_nSubTot += SC7->C7_TOTAL
		_nFrete  += SC7->C7_VALFRE
		_nTotal  += SC7->(C7_TOTAL+C7_VALFRE)
		
		SC7->(dbSkip())
	Enddo

	oHtml:ValByName( "vlrtotal" , TRANSFORM( _nSubTot,'@E 999,999,999.99' ) )
	oHtml:ValByName( "vlrfrete" , TRANSFORM( _nFrete ,'@E 999,999,999.99' ) )
	oHtml:ValByName( "totgeral" , TRANSFORM( _nTotal ,'@E 999,999,999.99' ) )  
		  
	If QRY->(!EOF())
		//Informações do endereço de URL e login e senha
		oHtml:ValByName( "URL"   , cUrlFo)
		oHtml:ValByName( "Login" , cxLogin)
		oHtml:ValByName( "Senha" , cxSenha)
	EndIf   

	QRY->(dbCloseArea())

	IF _lEnvMail // e-mail para fornecedor
		If !Empty(SA2->A2_EMAIL)
			oProcess:cTo := Alltrim(SA2->A2_EMAIL)
			oProcess:Start()
		Endif
	ELSE
		cAttach  := GetTempPath()+"pedido_"+Alltrim(_cNumPC)+".htm"
		oHtml:SaveFile( cAttach )   // Salva Arquivo Html
		IF File("C:\Program Files\Internet Explorer\iexplore.exe")
			WinExec("C:\Program Files\Internet Explorer\iexplore.exe "+cAttach)
		Else
			WinExec("C:\Arquivos de programas\Internet Explorer\iexplore.exe "+cAttach)
		Endif
	ENDIF

	SC7->(dbCloseArea())  
EndIf

Return()
