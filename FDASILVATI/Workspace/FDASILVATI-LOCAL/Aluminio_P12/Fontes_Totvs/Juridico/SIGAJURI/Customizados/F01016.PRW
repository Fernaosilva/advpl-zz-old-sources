#Include "Protheus.ch"
#Include "PARMTYPE.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} F010161
Validacao de processamento para o botão "Desdobrar".


@param  oExp1: Modelo de Dados Ativo
@return lRet1: Incidca se continua o processo ou nao	
@author Rodrigo Guerato
@since 08/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010161( oModel )
	Local lRet    := .T.
	Local nValHon := FwFldGet("NU4_VLRHON")
	Local nValDes := FwFldGet("NU4_VLRDES")
	
	//Caso seja nota de despesas não permite processar pelo botao
	//pois os dados serao digitados direto no grid
	If nValDes > 0 .and. nValHon == 0
		 MyJurMsgErro("O desdobramento das notas de despesa deve ser informado diretamente no grid! Verifique.") 
		lRet := .F.	
	Endif      
	
Return lRet      

//-------------------------------------------------------------------
/*/{Protheus.doc} F010162
Validacao When para os campos da NU6DETAIL

@Return lRet1: Permite ou nao a edicao do campo
@author Rodrigo Guerato
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010162( lPeriodo )
	Local lRet       := .F.
	Local nValHon    := Iif( FwFldGet("NU4_VLRHON")==Nil, 0, FwFldGet("NU4_VLRHON") )
	Local nValDes    := Iif( FwFldGet("NU4_VLRDES")==Nil, 0, FwFldGet("NU4_VLRDES") )
	Local lDesdob    := Iif( FwFldGet("NU4_VLRDES")==Nil, .T., FwFldGet("NU4_NOTDES")=="1" ) 
	Default lPeriodo := .F.
	
	If (!lDesdob .and. nValDes > 0 .and. nValHon == 0 ) .or. IsInCallStack("JA132DESD")
		lRet := .T.
	ElseIf lPeriodo
		lRet := .T.
	Endif	

Return lRet  
         
//-------------------------------------------------------------------
/*/{Protheus.doc} F010163
Consulta padrao para exibicao da pasta de clientes

@Return lRet1: retorna se achou ou nao o registro
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010163()
	Local lRet    := .F.
	Local cQuery  := ""
	Local cCodCli := FwFldGet("NU6_CCLIEN")
	Local cLojCli := FwFldGet("NU6_LCLIEN")
	Local nRet    := 0             
	Local aPesq	  := {"NSZ_NUMCAS"}
	
	cQuery := "SELECT NSZ.NSZ_NUMCAS, NSZ.NSZ_COD, CAST(NSZ.NSZ_DTENTR AS DATETIME) AS NSZ_DTENTR, NSZ.R_E_C_N_O_ AS RECNO "
	cQuery += "FROM " + RetSqlName("NSZ") + " NSZ , "
	cQuery += RetSqlName("NUQ") + " NUQ "
	cQuery += "WHERE NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' "
	cQuery += "  AND NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' "
	cQuery += "  AND NSZ.NSZ_COD    = NUQ.NUQ_CAJURI"
	cQuery += "  AND NUQ.NUQ_CCORRE = " + FwFldGet("A2_COD")
	
	If !Empty(cCodCli)
		cQuery += "  AND NSZ.NSZ_CCLIEN = '" + cCodCli + "' "
		cQuery += "  AND NSZ.NSZ_LCLIEN = '" + cLojCli + "' "   
	EndIf
	
	cQuery += "  AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += "  AND NUQ.D_E_L_E_T_ = ' '"

	
	If JurF3Qry( cQuery, "NU6NSZ", "RECNO", @nRet, , aPesq )	
		NSZ->( dbGoTo( nRet ) )
		lRet := .T.
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F010164
Validacao do campo NU6_NUMCAS

@Return lRet1: Confirmacao da Validacao
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010164()
	Local lRet     := .T.
	Local aAreaNSZ := NSZ->( GetArea() ) 

	//+----------------------------------------+
	//| Valida somente se for digitado na tela |
	//+----------------------------------------+	
	If !IsInCallStack("JA132DESD")                        
		lRet := ExistCpo("NSZ", M->NU6_NUMCAS, 4 )
	
		If lRet
			//Verifica se a Pasta pertence ao cliente
			NSZ->( dbSetOrder(2) ) //_FILIAL + _CCLIEN + _LCLIEN + _NUMCAS
			If NSZ->( !dbSeek( xFilial("NSZ")+FwFldGet("NU6_CCLIEN")+FwFldGet("NU6_LCLIEN")+M->NU6_NUMCAS ) )
				MyJurMsgErro("Pasta não pertence ao Cliente informado !!")
				lRet := .F.
			Endif
		Endif
	Endif
	
	NSZ->( RestArea( aAreaNSZ ) )
Return lRet
               
//-------------------------------------------------------------------
/*/{Protheus.doc} F010165
Consulta padrao para exibicao Dos Contratos

@Return lRet1: retorna se achou ou nao o registro
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010165()
	Local cCaJuri  := FwFldGet("NU6_CAJURI")
	Local cCodFor  := FwFldGet("A2_COD")
	Local cLojFor  := FwFldGet("A2_LOJA")
	Local aPesq    := {"NSU_COD"}
	Local cHoje    := dToS( Date() )
	Local cQuery   := ""
	Local cNulo	   := ''
	Local lRet     := .F. 
	Local nRet	   := 0
	
   //Monta a Query conforme condicao do fonte JURA101
   cQuery := "SELECT NSU.NSU_COD, NSQ.NSQ_DESC, NSU.NSU_INIVGN, NSU.NSU_FIMVGN, NSU.R_E_C_N_O_ AS RECNO "
	cQuery += "FROM " + RetSqlName("NSU") + " NSU "
	cQuery += "JOIN " + RetSqlName("NSQ") + " NSQ ON (NSU.NSU_CTCONT = NSQ.NSQ_COD) "
	cQuery += "WHERE NSU.NSU_FILIAL = '"  + xFilial("NSU") + "' "
	cQuery += "  AND NSQ.NSQ_FILIAL = '"  + xFilial("NSQ") + "' "
	cQuery += "  AND NSU.NSU_CFORNE = '"  + cCodFor + "' "
	cQuery += "  AND NSU.NSU_LFORNE = '"  + cLojFor + "' "
	cQuery += "  AND NSU.NSU_CAJURI = '"  + cCaJuri + "' "
	cQuery += "  AND (NSU.NSU_FIMVGN > '" + cHoje + "'  OR NSU.NSU_FIMVGN = '" + cNulo + "' OR NSU.NSU_DCAREN > '" + cHoje + "') "
	cQuery += "  AND NSU.NSU_DESAUT = '1' "
	cQuery += "  AND NSU.D_E_L_E_T_ <> '*' "
	cQuery += "  AND NSQ.D_E_L_E_T_ <> '*' "
	
	//Executa a funcao do Juridico
	If JurF3Qry( cQuery, "NU6NSU", "RECNO", @nRet, , aPesq )	
		NSU->( dbGoTo( nRet ) )
		lRet := .T.
	Endif

Return lRet      

//-------------------------------------------------------------------
/*/{Protheus.doc} F010166
Validacao do campo NU6_CCONTR

@Return lRet1: Confirmacao da Validacao
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010166()
	Local lRet := .T.
	Local aAreaNSZ := NSZ->( GetArea() )
	Local aAreaNSU := NSU->( GetArea() )
	Local cCaJuri  := FwFldGet("NU6_CAJURI")
	Local cCodFor  := FwFldGet("A2_COD")
	Local cLojFor	:= FwFldGet("A2_LOJA") 
	
	//+----------------------------------------+
	//| Valida somente se for digitado na tela |
	//+----------------------------------------+	
	If !IsInCallStack("JA132DESD")                        
		//Valida campo de contrato
		NSU->( dbOrderNickName("IND01") ) // _FILIAL + _CAJURI + _CFORNE + _LFORNE + _COD
		If NSU->( !dbSeek( xFilial("NSU")+cCaJuri+cCodFor+cLojFor+M->NU6_CCONTR ) )
			MyJurMsgErro("Contrato nao pertence a pasta/Fornecedor informados!! Verifique.") 
			lRet := .F.
		Endif
	Endif
	
 	NSZ->( RestArea( aAreaNSZ ) )
 	NSU->( RestArea( aAreaNSU ) )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F010167
Validacao de linha para o modelo NU6DETAIL (LinhaOK)

@Param  aExp1: Array com os parametros do PARAMIXB
@Return lRet1: Confirmacao da Validacao
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010167( aParam )
	Local aAreaNSZ	:= NSZ->( GetArea() )
	Local aAreaNSU	:= NSU->( GetArea() )   
	Local oModel	  	:= aParam[1]
	Local nLinha		:= aParam[4]
	Local cCodFor  	:= FwFldGet("A2_COD")
	Local cLojFor		:= FwFldGet("A2_LOJA")         
	Local nValHon 	:= FwFldGet("NU4_VLRHON")
	Local nValDes 	:= FwFldGet("NU4_VLRDES")
	Local aObrig		:= {"NU6_CCLIEN", "NU6_LCLIEN", "NU6_NUMCAS", "NU6_XPERIO", "NU6_VALOR", "NU6_CCONTR" }
	Local lRet     	:= .T.  
	Local nX			:= 0    
	
	
	//Realiza As validacoes somente para notas de Despesas
	If (nValDes > 0) .and. (nValHon == 0)
		If !IsInCallStack("JA132DESD")
			//Valida os campos Obrigatorios
			For nX := 1 to Len(aObrig)
				If Empty( oModel:GetValue(aObrig[nX], nLinha) )
					MyJurMsgErro("O campo " + AllTrim( GetX3Titulo(aObrig[nX]) ) + " deve ser informado!! Verifique.") 
					lRet := .F.
					Exit
				Endif
			Next nX    
		
			If lRet
				//Valida o Numero da pasta
				NSZ->( dbSetOrder(2) ) //_FILIAL + _CCLIEN + _LCLIEN + _NUMCAS
				If NSZ->( !dbSeek( xFilial("NSZ")+oModel:GetValue("NU6_CCLIEN", nLinha)+oModel:GetValue("NU6_LCLIEN", nLinha)+oModel:GetValue("NU6_NUMCAS", nLinha) ) )
					MyJurMsgErro("Pasta não pertence ao Cliente informado !!") 
					lRet := .F.
				Endif
			Endif
		
			If lRet 
				//Valida o Contrato
				NSU->( dbOrderNickName("IND01") ) // _FILIAL + _CAJURI + _CFORNE + _LFORNE + _COD
				If NSU->( !dbSeek( xFilial("NSU")+oModel:GetValue("NU6_CAJURI", nLinha)+cCodFor+cLojFor+oModel:GetValue("NU6_CCONTR", nLinha) ) )
					MyJurMsgErro("Contrato nao pertence a pasta/Fornecedor informados!! Verifique.") 
					lRet := .F.
				Endif
				
			Endif
		Endif	
	Endif
		
	NSZ->( RestArea( aAreaNSZ ) )
	NSU->( RestArea( aAreaNSU ) )       
Return lRet    


//-------------------------------------------------------------------
/*/{Protheus.doc} GetX3Titulo
Retorna o titulo do campo conforme o SX3

@Param  cExp1: Campo a ser pesquisado
@Return cRet1: Titulo do campo 
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetX3Titulo( cCampo )
	Local aAreaSX3 := SX3->( GetArea() )
	Local nTam		:= Len(SX3->X3_CAMPO)
	Local cTitulo  := ""  
	
	SX3->( dbSetOrder(2) ) //X3_CAMPO
	
	If SX3->( dbSeek( PadR(cCampo, nTam) ) )
		cTitulo := SX3->( X3Titulo() )
	EndIf
	
	SX3->( RestArea( aAreaSX3 ) )
Return cTitulo

//-------------------------------------------------------------------
/*/{Protheus.doc} F010168
Validacao total do model, para bater os valores de desdobramento
com as notas

@Param  aExp1: Array com os parametros do PARAMIXB
@Return lRet1: Confirmacao da Validacao
@author Rodrigo Guerato
@since 22/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010168( aParam )
	Local aArea   := GetArea()  
//	Local aLines  := FwSaveRows()
	Local oMdlNU4 := aParam[1]:GetModel("NU4DETAIL")
	Local oMdlNU6 := aParam[1]:GetModel("NU6DETAIL")
	Local lRet    := .T.    
	Local nX      := 0
	Local nY      := 0
	Local nValor  := 0
	Local lcNU6   := EMPTY(oMdlNU6:GetValue('NU6_COD'))  
	
	//+----------------------------------------------------------+	
	//| Percorre todo o model para verificar as notas de Despesa |
	//+----------------------------------------------------------+
	For nX := 1 To oMdlNU4:GetQtdLine() 
		oMdlNU4:GoLine( nX )
		//Verifica se e uma nota de despesa
		If  !( lcNU6 ) .And. !( oMdlNU4:IsDeleted(nX) ) .And. (oMdlNU4:GetValue("NU4_VLRDES", nX) > 0) .And. (oMdlNU4:GetValue("NU4_NOTDES", nX) == "2")
			nValor := 0
			For nY := 1 To oMdlNU6:GetQtdLine()
				nValor += oMdlNU6:GetValue("NU6_VALOR", nY )
			Next nY
			
			If nValor > oMdlNU4:GetValue("NU4_VLRDES", nX)   
				MyJurMsgErro("O valor total dos desdobramentos informado supera o valor da nota. Corrigir!" + CRLF + ;
				"Nota: " + oMdlNU4:GetValue("NU4_NUMNOT", nX)) 
				lRet := .F.			
				Exit
			Endif

			If nValor < oMdlNU4:GetValue("NU4_VLRDES", nX)
				MyJurMsgErro("O valor total dos desdobramentos informado e inferior ao valor da nota. Corrigir!" + CRLF + ;
				           "Nota: " + oMdlNU4:GetValue("NU4_NUMNOT", nX) )
				lRet := .F.			
				Exit
			Endif
			
			If lRet
				//Troca a nota para desdob = Sim
				oMdlNU4:SetValue("NU4_NOTDES", "1" ) //Neste caso nao passa a linha
			Endif
		Endif
	Next nX	

//	FwRestRows( aLines )
	RestArea( aArea )
Return lRet	

//-------------------------------------------------------------------
/*/{Protheus.doc} F010169
Verifica se a pasta informada tem somente um contrato
e gatilha a informacao

@Return cRet1: Numero do Contrato caso tenha somente um
@author Rodrigo Guerato
@since 26/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F010169()
	Local aArea	   := GetArea()
	Local cCaJuri  := FwFldGet("NU6_CAJURI")
	Local cCodFor  := FwFldGet("A2_COD")
	Local cLojFor  := FwFldGet("A2_LOJA")
	Local cHoje    := dToS( Date() )  
	Local cAlias   := GetNextAlias()
	Local nCount	:= 0
	Local cQuery   := ""
	Local cNulo	   := ''
	Local cContr   := ""
	
   //Monta a Query conforme condicao do fonte JURA101
   cQuery := "SELECT NSU.NSU_COD, NSQ.NSQ_DESC, NSU.NSU_INIVGN, NSU.NSU_FIMVGN, NSU.R_E_C_N_O_ AS RECNO "
	cQuery += "FROM " + RetSqlName("NSU") + " NSU "
	cQuery += "JOIN " + RetSqlName("NSQ") + " NSQ ON (NSU.NSU_CTCONT = NSQ.NSQ_COD) "
	cQuery += "WHERE NSU.NSU_FILIAL = '"  + xFilial("NSU") + "' "
	cQuery += "  AND NSQ.NSQ_FILIAL = '"  + xFilial("NSQ") + "' "
	cQuery += "  AND NSU.NSU_CFORNE = '"  + cCodFor + "' "
	cQuery += "  AND NSU.NSU_LFORNE = '"  + cLojFor + "' "
	cQuery += "  AND NSU.NSU_CAJURI = '"  + cCaJuri + "' "
	cQuery += "  AND (NSU.NSU_FIMVGN > '" + cHoje + "'  OR NSU.NSU_FIMVGN = '" + cNulo + "' OR NSU.NSU_DCAREN > '" + cHoje + "') "
	cQuery += "  AND NSU.NSU_DESAUT = '1' "
	cQuery += "  AND NSU.D_E_L_E_T_ <> '*' "
	cQuery += "  AND NSQ.D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry( ,, cQuery ),cAlias,.F.,.T.)
	
	//Verifica se trouxe somente uma informacao
	(cAlias)->( dbEval( {|| nCount++ } ) )
	
	If nCount == 1
		(cAlias)->( dbGoTop() )
		cContr := (cAlias)->NSU_COD
	Endif
	
	//Fecha o temp
	dbSelectArea( cAlias )
	dbCloseArea( cAlias )
	RestArea( aArea )	
Return cContr

//-------------------------------------------------------------------
/*/{Protheus.doc} F0101610
Rotina de Gravacao dos dados no SIGAGAV

@param  cExp1: Lote a ser gravado
        cExp2: Aprovador
@return lRet1: Incidca se continua o processo ou nao	
@author Rodrigo Guerato
@since 08/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
User Function F0101610( cLote, cAprova )  
	Local cQuery  := ""
	Local cAlias  := GetNextAlias()          
	Local cLinha  := ""
	Local nTamLin := TamSX3('ZAB_LINHA')[1]    
	Local cTipoD  := ""
	Local cHonCli	:= GetNewPar('MV_ABMHCLI','54391')
	Local cHonPNA	:= GetNewPar('MV_ABMHPNA','52381')
	Local cDesCli	:= GetNewPar('MV_ABMDCLI','54501')
	Local cDesPNA	:= GetNewPar('MV_ABMDPNA','')    
	Local dDataRet := cToD("")

	cQuery := "Select NU6_VALOR, NU6_CCONTR, NSZ_NUMCAS, NSZ_CCLIEN, NSZ_LCLIEN, NVE_TIPDEB, NVE_CPART1, NU6_CAJURI, NU6_XPERIO "
	cQuery += "  From " + RetSqlName('NU6') + " NU6 "
	cQuery += "  Left Outer Join " + RetSqlName('NSZ') + " NSZ "
	cQuery += "    On NSZ_FILIAL = '" + xFilial('NSZ') + "' "
	cQuery += "   And NSZ_COD = NU6_CAJURI "
	cQuery += "   And NSZ.D_E_L_E_T_ = ' ' "
	cQuery += "  Left Outer Join " + RetSqlName('NVE') + " NVE "
	cQuery += "    On NVE_FILIAL = '" + xFilial('NVE') + "' "
	cQuery += "   And NVE_CCLIEN = NSZ_CCLIEN "
	cQuery += "   And NVE_LCLIEN = NSZ_LCLIEN "
	cQuery += "   And NVE_NUMCAS = NSZ_NUMCAS "
	cQuery += "   And NVE.D_E_L_E_T_ = ' ' "
	cQuery += " Where NU6_FILIAL = '" + xFilial('NU6') + "' "
	cQuery += "   And NU6_CNOTA = '" + NU4->NU4_COD + "' "
	cQuery += "   And NU6.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	TcSetField(cAlias,'NU6_VALOR','N',TamSX3('NU6_VALOR')[1],TamSX3('NU6_VALOR')[2])
	cLinha := StrZero(0,nTamLin)
	
	(cAlias)->( dbGoTop() )	
	While (cAlias)->( !Eof() )
		cLinha := Soma1(cLinha,nTamLin)  
		
		If (cAlias)->NVE_TIPDEB == '2' //Tipo debito PNA
			cTipoD := If(Empty(NU4->NU4_VLRHON),cDesPNA,cHonPNA)
		Else //Tipo debito cliente ou conta propria
			cTipoD := If(Empty(NU4->NU4_VLRHON),cDesCli,cHonCli)
		EndIf 
		 
		dDataRet := LastDay( cToD("01/" + SubStr( (cAlias)->NU6_XPERIO,1,2 ) + "/" + SubStr( (cAlias)->NU6_XPERIO,3,4 ) ) )

		ZAB->(RecLock('ZAB',.T.))
		ZAB->ZAB_FILIAL := xFilial('ZAB')
		ZAB->ZAB_LOTE   := cLote
		ZAB->ZAB_LINHA  := cLinha
		ZAB->ZAB_TIPDEB := (cAlias)->NVE_TIPDEB
		ZAB->ZAB_GRUPO  := Left((cAlias)->NSZ_CCLIEN,5) //Right((cAlias)->NSZ_CCLIEN,5)
		ZAB->ZAB_ASSUNT := (cAlias)->NSZ_NUMCAS
		ZAB->ZAB_LOCALI := IF(CFILANT=="01", "SP", IF(CFILANT=="02", "RJ", "BR"))
		ZAB->ZAB_TIPOD  := cTipoD
		ZAB->ZAB_DATDIG := dDataBase
		ZAB->ZAB_DATA   := dDataRet
		ZAB->ZAB_RATEIO := '2'
		ZAB->ZAB_LIBERA := '2'
		ZAB->ZAB_ENVELI := '2'
		ZAB->ZAB_ESTORN := '2'
		ZAB->ZAB_USUINC := NU4->NU4__USUGR
		ZAB->ZAB_LOGINC := Dtoc(dDataBase) + " " + Time()
		ZAB->ZAB_APROVA := cAprova
		ZAB->ZAB_FORNEC := NU4->NU4_CFORNE
		ZAB->ZAB_LOJFOR := NU4->NU4_LFORNE
		ZAB->ZAB_CODCLI := (cAlias)->NSZ_CCLIEN
		ZAB->ZAB_LOJA   := (cAlias)->NSZ_LCLIEN
		ZAB->ZAB_VLRORI := (cAlias)->NU6_VALOR
		ZAB->ZAB_VGROSS := 0
		ZAB->ZAB_VGREAL := 0
		ZAB->ZAB_TIMEK  := (cAlias)->NVE_CPART1
		ZAB->ZAB_CONTRA := PadR( (cAlias)->NU6_CCONTR, TamSX3("ZAB_CONTRA")[1] )
		ZAB->ZAB_HISTOR := ""     
		ZAB->(MsUnlock())
		
		(cAlias)->( dbSkip() )	
	EndDo
	
	(cAlias)->( dbCloseArea() )
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MyJurMsgErro
Funcao para substituir a rotina JurMsgErro, pois a original exibe os
erros do modelo.

@author Rodrigo Guerato
@since 02/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MyJurMsgErro( cMsg, cRotina )
	Local oModel := FWModelActive()
	ParamType 0 Var cMsg       As Character Optional Default "Erro..."
	ParamType 1 Var cRotina    As Character Optional Default ProcName( 1 )

	Help("",1,"HELP",cRotina,cMsg,1) // Alterado pois algumas vezes estava aparecendo a mensagem em branco.
Return .F.










