#include "protheus.ch"
#include "apwebsrv.ch"
#include "topconn.ch"

// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : ALUFATC8
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 01/01/18 | Luiz Cesar        | Cliente de Integracao com o Webservice da O2P - Estoque  | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// 22/02/18 | Luiz Cesar        | Mudanca de gravacao de saldos considerando o SB2         | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

User Function ALUFATC8( nOpc , cCodPro , cDocRef , cEndLoca , QtdMov )
					 // ( "S" , WSCB0->CB0_CODPRO , cNota , "" , WSCB0->QTDE )
	Local oWsdl := WSIntegrationEngine():New()
	Local oCadastro
	Local oLista
	Local o2pUsuario   := Alltrim( Upper(GetMv("CE_URSCRWO")) )
	Local o2pSenha     := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
	Local o2pOpc       := "Stock"
	Local o2pEventData := ""
	Local cQuery       := ""
	Local cTpDcRef     := ""
	Local timestamp    := Substr( Alltrim(DTOS(Ddatabase)),1,4) +"-"+ Substr( Alltrim(DTOS(Ddatabase)),5,2 ) +"-"+ Substr(Alltrim(DTOS(Ddatabase)),7,2) +" " + TIME()

	Local aHeadOut 	:= {}
	Local cHeadRet 	:= ""
	Local cPostRet 	:= ""
	Local cMovEst  	:= ""
	Local nContFile	:= 0
	Local cArmz		:= GetMv("CE_O2LOCAL",,"25/40/80")
	Local o2pFull	:= ""
	//Local _cUnico	:= .F.					// Gera arquivo para Unico produto (Selecionado) ou para todos .F.
	//Local _cMsg 	:= " Deseja enviar saldo de estoque apenas do Produto: "	// Mensagem da confirmacao
	//Local _cCaption	:= " Confirma envio Dados O2P - ALUFATC8"	// Texto exibicao na tela de confirmacao
	//Local _cProSele	:= ""	// Codigo do produto Selecionado

	Local _cSeqnome := dtos(ddatabase)+strtran(Time(),":","")

	//#MM20171218.bn - Tratativa para ativar a integracao com o O2P
/*	If !GetMv("CE_O2PERP",,.T.)
		Return
	EndIf	*/
	//#MM20171218.en
	// cCodPro = "'402093098'"	
	/*
	If FUNNAME( 'MATA225' )
	If ApMsgYesNo(_cMsg, _cCaption) 	
		_cUnico		:= .T.
		_cProSele	:= SB2->B2_COD
		_cMsg 		+= ALLTRIM(SB2->B2_COD)
	ENDIF
	ENDIF
	*/
	//Saida tecnica para correcao de inconsistencia nos servidores da processware conversao de nil em decimal
	If QtdMov == nil
		QtdMov := 0
	EndIf

	AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
	AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

	// Conecta no WS
	HTTPSetPass( o2pUsuario, o2pSenha )
	WSDLDbgLevel( 3 )

	if nOpc = "E"
		cTpDcRef := "OP"
	elseif nOpc = "S"
		cTpDcRef := "NF"
	elseif nOpc = "H"
		cMovEst := "H"
		nOpc    := "I"
	endif

	// senha do portal da O2P
	oWsdl:csUserId := o2pUsuario
	oWsdl:csEventId := o2pOpc

	If SELECT("WSSLD") > 0
		WSSLD->(DBCLOSEAREA())
	Endif

/*
	cQuery := " SELECT CODPRO, PLANTA, ARMZ, ENDERECO, SUM(QTDE) AS QTDE "+chr(13)
	cQuery += " FROM ( "+chr(13)
	//SALDOS ATIVOS NO SBF
	cQuery += "   SELECT BF_PRODUTO CODPRO, BF_FILIAL PLANTA, BF_LOCAL ARMZ, BF_LOCALIZ ENDERECO, BF_QUANT QTDE "+chr(13)
	cQuery += "   FROM "+RetSqlName("SBF")+" SBF "+chr(13)
	cQuery += "   INNER JOIN "+RetSqlName("SB1")+" SB1 ON (B1_COD = BF_PRODUTO AND B1_TIPO = 'PA' AND B1_LOCALIZ = 'S' AND SB1.D_E_L_E_T_ = ' ' AND B1_FILIAL = BF_FILIAL) "+chr(13)
	cQuery += "   WHERE SBF.D_E_L_E_T_ = ' ' "+chr(13)
	if alltrim(cCodPro)<>""
	   cQuery += "   AND BF_PRODUTO = '"+cCodPro+"'" 
	Endif   
	
	
	cQuery += "   AND BF_LOCAL NOT IN "+FormatIn(cArmz,'/')+" "+chr(13)

	//Regras e filtros para tipos de operacoes necessarias
	If nOpc = "E" .Or. nOpc = "S" .Or. cMovEst = 'H' //H-Inventario
		cQuery += " AND BF_PRODUTO = '"+ cCodPro +"' "
		If nOpc = "E" .Or. nOpc = "S" // Entrada ou Saida
			cQuery += "AND BF_FILIAL = '"+xFilial("SBF")+"' "
		EndIf
	Endif
	If !Empty(cEndLoca)
		cQuery += " AND BF_LOCALIZ = '"+ cEndLoca +"' "
	EndIf

	cQuery += "   UNION ALL "+chr(13)
	//REGISTROS DELETADOS NO SBF
	cQuery += "   SELECT BF_PRODUTO CODPRO, BF_FILIAL PLANTA, BF_LOCAL ARMZ, BF_LOCALIZ ENDERECO, BF_QUANT QTDE "+chr(13)
	cQuery += "   FROM "+RetSqlName("SBF")+" SBF "+chr(13)
	cQuery += "   INNER JOIN "+RetSqlName("SB1")+" SB1 ON (B1_COD = BF_PRODUTO AND B1_TIPO = 'PA' AND B1_LOCALIZ = 'S' AND SB1.D_E_L_E_T_ = ' ' AND B1_FILIAL = BF_FILIAL) "+chr(13)
	cQuery += "   WHERE SBF.D_E_L_E_T_ = '*' "+chr(13) //Precisa enviar o deletado devido a transferencias que zeram a origem, nao mudar
	if alltrim(cCodPro)<>""
	   cQuery += "   AND BF_PRODUTO = '"+cCodPro+"'"
	endif   
	
	cQuery += "   AND BF_LOCAL NOT IN "+FormatIn(cArmz,'/')+" "+chr(13)
	cQuery += "   AND BF_QUANT = 0 "+chr(13)

	//Regras e filtros para tipos de operacoes necessarias
	If nOpc = "E" .Or. nOpc = "S" .Or. cMovEst = 'H' //H-Inventario
		cQuery += " AND BF_PRODUTO = '"+ cCodPro +"' "
		If nOpc = "E" .Or. nOpc = "S"
			cQuery += "AND BF_FILIAL = '"+xFilial("SBF")+"' "
		EndIf
	Endif
	If !Empty(cEndLoca)
		cQuery += " AND BF_LOCALIZ = '"+ cEndLoca +"' "
	EndIf

	cQuery += "   UNION ALL "+chr(13)
	//SALDO A CLASSIFICAR NO SB2
	cQuery += "   SELECT B2_COD CODPRO, B2_FILIAL PLANTA, B2_LOCAL ARMZ, 'ENDERECAR' ENDERECO, B2_QACLASS QTDE "+chr(13)
	cQuery += "   FROM "+RetSqlName("SB2")+" SB2 "+chr(13)
	cQuery += "   INNER JOIN "+RetSqlName("SB1")+" SB1 ON (B1_COD = B2_COD AND B1_TIPO = 'PA' AND B1_LOCALIZ = 'S' AND SB1.D_E_L_E_T_ = ' ' AND B1_FILIAL = B2_FILIAL) "+chr(13)
	cQuery += "   WHERE SB2.D_E_L_E_T_ = ' ' "+chr(13)
	if alltrim(cCodPro)<>""
 	   cQuery += "   AND B2_COD = '"+cCodPro+"' "	
 	endif   
	
	cQuery += "   AND B2_LOCAL NOT IN "+FormatIn(cArmz,'/')+" "+chr(13)

	//Regras e filtros para tipos de operacoes necessarias
	If nOpc = "E" .Or. nOpc = "S" .Or. cMovEst = 'H' //H-Inventario
		cQuery += " AND B2_COD = '"+ cCodPro +"' "
		If nOpc = "E" .Or. nOpc = "S"
			cQuery += "AND B2_FILIAL = '"+xFilial("SB2")+"' "
		EndIf
	Endif

	cQuery += " ) A "+chr(13)
	cQuery += " GROUP BY CODPRO, PLANTA, ARMZ, ENDERECO "+chr(13)
	cQuery += " ORDER BY CODPRO, PLANTA, ARMZ, ENDERECO "+chr(13)
  
 */                        
                                                                                         
    // Luiz Cesar - 369903 - 22/02/2018 - Mudanca no método de gravação de saldos considerando apenas o SB2
 
	cQuery += "   SELECT B2_COD CODPRO, B2_FILIAL PLANTA, B2_LOCAL ARMZ, B2_LOCAL ENDERECO, B2_QATU QTDE "+chr(13)
	cQuery += "   FROM "+RetSqlName("SB2")+" SB2 "+chr(13)
	cQuery += "   INNER JOIN "+RetSqlName("SB1")+" SB1 ON (B1_COD = B2_COD AND B1_TIPO = 'PA' AND B1_LOCALIZ = 'S' AND SB1.D_E_L_E_T_ = ' ' AND B1_FILIAL = B2_FILIAL) "+chr(13)
	cQuery += "   WHERE SB2.D_E_L_E_T_ = ' ' "+chr(13)
	if alltrim(cCodPro)<>""
 	   cQuery += "   AND B2_COD = '"+cCodPro+"' "	
 	endif   
	
	cQuery += "   AND B2_LOCAL NOT IN "+FormatIn(cArmz,'/')+" "+chr(13)

	//Regras e filtros para tipos de operacoes necessarias
	If nOpc = "E" .Or. nOpc = "S" .Or. cMovEst = 'H' //H-Inventario
		cQuery += " AND B2_COD = '"+ cCodPro +"' "
		If nOpc = "E" .Or. nOpc = "S"
			cQuery += "AND B2_FILIAL = '"+xFilial("SB2")+"' "  +chr(13)
		EndIf
	Endif

	cQuery += " ORDER BY B2_COD, B2_FILIAL, B2_LOCAL "+chr(13)

	TcQuery cQuery New Alias "WSSLD"

	MemoWrite("\System\Query\ALUFATC8.SQL", cQuery )

	While !WSSLD->(EOF())

		_cProd := WSSLD->CODPRO

		While !WSSLD->(EOF()) .And. _cProd == WSSLD->CODPRO

			If alltrim(nOpc)=""
				nOpc:="I"
			EndIf
			If nOpc = "I" //Quando for I-Inventario a quantidade do movimento deve ser igual a qtde total
				QtdMov := WSSLD->QTDE
			EndIf
                                           
            if Alltrim(WSSLD->ARMZ)=""
               WSSLD->(dbskip())
               LOOP
            endif

			o2pEventData := '{' + ;
				'"ChangeDate":"'+ timestamp +'",' + ;           // <timestamp>
				'"matCode":"'+ Alltrim(WSSLD->CODPRO) +'",' + ;  // <string18>
				'"plant":"'+ Alltrim(WSSLD->PLANTA) +'",' + ;    // <string04>
				'"warehouse":"'+ Alltrim(WSSLD->ARMZ) +'",' + ;// <string10>
				'"StorageLocation": "'+ IIf(Alltrim(WSSLD->ARMZ) == '90','HFI','') +'",' + ;
				'"position":"'+ IIf(Alltrim(WSSLD->ARMZ) == '90','HFI',WSSLD->ENDERECO) +'",' + ; // <string10>
				'"quantity":"'+ Alltrim( Transform( WSSLD->QTDE, "99999999.999" )) +'",' + ;          // <integer>
				'"uom":"MI",'+ ;  // <string03>
				'"batch": "'+ Alltrim(WSSLD->CODPRO) +'",' + ;
				'"moviment":{'+ ;
					'"type":"'+ Alltrim(nOpc) +'",' + ;  // <string01> E-Entrada / S-Saída / I-Inventário
					'"docRefType":"'+ Alltrim(cTpDcRef) +'",' + ;  // <string02> OP ou NF
					'"docRef":"'+ Alltrim(cDocRef) +'",' + ;  // cDocRef <string12>
					'"Quantity":"'+ Alltrim( Transform( QtdMov , "99999999.999" )) +'"' + ;  // QtdMov <string12>
					'}' + ;
			'}'


//				'"position":"'+ Alltrim(WSSLD->ENDERECO) +'",' + ; // <string10>

			_cPlanta	:= WSSLD->PLANTA
			_cArmz		:= WSSLD->ARMZ
			_cEnder		:= WSSLD->ENDERECO

			o2pFull += o2pEventData

			WSSLD->(dbSkip())

			If !WSSLD->(Eof())  .AND. _cProd = WSSLD->CODPRO
				o2pFull += ","
			EndIf

			If WSSLD->(Eof()) .Or. _cProd <> WSSLD->CODPRO

				o2pFull := "<![CDATA[ [ "+ o2pFull +" ] ]]>"
				oWsdl:csEventData := o2pFull

				oWsdl:TriggerEvent() //Para testar apenas com o json gerado

				if !oWsdl:lTriggerEventResult
					If oWsdl:csResultData <> nil
						conout( "Erro no processamento: " + oWsdl:csResultData )
						conout( "Erro no processamento: " + oWsdl:csResultCode )
						conout( "Erro no processamento: " + oWsdl:csResultMessage )
					EndIf
					//U_ALUFATE1("N",Alltrim(nOpc),Alltrim(cTpDcRef),_cProd,Alltrim(cDocRef),o2pFull)//Gravacao da tabela de LOG ZAA
				Else
					conout( "Registro Integrado ao WS O2P, " + _cProd  )
					//U_ALUFATE1("S",Alltrim(nOpc),Alltrim(cTpDcRef),_cProd,Alltrim(cDocRef),o2pFull)//Gravacao da tabela de LOG ZAA
				Endif

				//If !EMPTY(WSSLD->(CODPRO))
				//	_cProd := WSSLD->(CODPRO)               
				//EndIf

				nContFile += 1

				Memowrite("\O2P\"+ alltrim(_cPlanta) +"_" + Alltrim(_cProd) + "_ESTOQUE_"+_cseqnome+AllTrim(STR(nContFile))+".json",o2pFull)

				o2pFull:= "" //n

			EndIf
			
		End

	End

Return