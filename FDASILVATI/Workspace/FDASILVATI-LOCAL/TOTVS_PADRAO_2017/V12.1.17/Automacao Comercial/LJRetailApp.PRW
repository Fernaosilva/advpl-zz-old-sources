#INCLUDE "PROTHEUS.CH"
#INCLUDE 'parmtype.ch'
#INCLUDE 'LJRETAILAPP.ch'
#DEFINE NLIMITOBJ	10000 // Limite de elementos new() no objeto JSON, de acordo com Carlo/Pablo foi solicitado a alteração para 100
#DEFINE CRLF CHR(13)+CHR(10)

//-----------------------------------------------------------
/*/{Protheus.doc} LJRetailJob
Integracao com o RetailApp
@author Fábio S. dos Santos
@since 29/08/2017
@return 
/*/
//-----------------------------------------------------------
/*Function LJRetailJob(cEmp, cFil)
Local nCount	:= 1
Local cTemp		:= ""
While nCount <= Len( cFil )

	cTemp := ""
	While SubStr( cFilTrab, nCount, 1 ) <> "," .AND. nCount <= Len( cFilTrab )
		cTemp += SubStr( cFilTrab, nCount, 1 )
		nCount++
	End
	AADD( aFiliais, { cTemp } )
	nCount++

End

nCount := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o numero de filiais que esta sendo passado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPCSetType(3)  // Nao utilizar licenca
If Len(aFiliais) > 1
	For nCount:=1 to Len(aFiliais) 
		RPCSetEnv(cEmp,aFiliais[nCont],,,"LOJ")
		LJRetailApp(cEmp, cFil)
	Next nCount
Else
	RPCSetEnv(cEmp,cFil,,,"LOJ")
	LJRetailApp(cEmp, cFil)
Endif 

Return 
*/

//-----------------------------------------------------------
/*/{Protheus.doc} LJRetailApp
Integracao com o RetailApp
@author Leandro Lima
@since 11/05/2017
@return 
/*/
//-----------------------------------------------------------
Function LJRetailApp(cEmp, cFil, lJob, cTipo, aFilsWiz, oSay, cDiasTela)
Local aSales		:= {}
Local cBeginDate	:= ''    // data do processamento
Local cTokenCon		:= ''    // Token de conexao com API REST 
Local aParams		:= {}    // Parametros utilizados
Local aRet			:= {.T.,""}
Local lLjMsgFim		:= .F.
Local cDtInvent		:= ""
Local lInvent		:= .T.
Local nHandle		:= ""
					
Default cEmp		:= '99'
Default cFil 		:= '01'
Default lJob		:= .T.
Default cTipo		:= 'M'
Default aFilsWiz	:= {}
Default oSay		:= Nil
Default cDiasTela	:= ""	//utilizado para processamento em tela, sem alteracao no parametro MV_LJRAPP1

If lJob
	RPCSetType(3)  // Nao utilizar licenca
	RPCSetEnv(cEmp,cFil,,,"LOJ")
	aFilsWiz := LerCSVOrg()//aadd(aFilsWiz,{.T., SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOMECOM, SM0->M0_ESTCOB, SM0->M0_CIDCOB})
Endif	

//verifico se o arquivo existe
If File("\retailapp\retail.ini")
	nHandle := FT_FUSE("\retailapp\retail.ini")
	If nHandle > 0 
		FT_FGoTop()
		While !FT_FEOF()
			cLine  := FT_FReadLn()
			If Substr(cLine,1,At("=",cLine) - 1) == "Inventory"
				cDtInvent	:= Substr(cLine,At("=",cLine) + 1,Len(cLine))
				If DtoS(dDataBase) == cDtInvent
					lInvent := .F.
				EndIf
			EndIf
			FT_FSkip()
		End
	EndIf
	FT_FUSE()
EndIf

// Estrutura do aParams
//aParams[1] - URL de login para recuperacao do token de conexao
//aParams[2] - URL para envio dos dados
//aParams[3] - URL para Calculo dos dados enviados
//aParams[4] - usuario de conexao
//aParams[5] - senha de conexao
//aParams[6] - quantidade de dias que serao enviadas as vendas
//aParams[7] - TES que serao consideradas como venda
If LjValidPar(@aParams, oSay)  // Valida as configuracoes de SSL no INI e os parametros da rotina e carregar o aParams

	//Tratamento para processamento quando origem via Wizard "LjGeraMov()" 
	If !Empty(cDiasTela)
		aParams[6] := cDiasTela
	EndIf 
		
    If cTipo <> 'M'
		cBeginDate := (DTOS(dDataBase - 365))
	Else
		cBeginDate := (DTOS(dDataBase - Val(aParams[6])))
	Endif	
		
	// Envio dos dados das vendas via API REST
	If LjConectWS(@cTokenCon, aParams[4], aParams[5], aParams[1], oSay)  // Busca o token valido para a transmissao dos arquivos de movimento 
		// Orders/Payments
		aRet[1] := LjROrders(@aSales, cBeginDate, cTokenCon, aParams, aFilsWiz, oSay, cTipo)	
		
		If aRet[1] .AND. LjPedVen(.F.)  // Venda Entrega
			// Venda Entrega
			aSales := {}
			aRet[1] := LjREntrega(@aSales, cBeginDate, cTokenCon, aParams[2], aFilsWiz, oSay)			
		EndIf
		
		If aRet[1]
			//Inventory
			If lInvent
				aRet[1] := LjRInvent(DTOS(dDataBase), cTokenCon, aParams[2], oSay, aFilsWiz)
			EndIf
		EndIf
		
		If aRet[1]	
			// Users - Vendedores
			aRet[1] := LjRUsers(cTokenCon, aParams[2], oSay)
		EndIf
		
		If aRet[1]
			//Mensagem final de processamento
			lLjMsgFim := LjRMsgFim(aFilsWiz, cTipo, lJob)
		EndIf	
		/*
		De acordo com a solicitação do Carlos - Retailapp, a função de cálculo deverá ser realizada pela própria Retailapp
		If aRet[1]
			lLjMsgFim := LjRMsgFim(aFilsWiz, cTipo, lJob)
			If lLjMsgFim
				aRet[1] := LjAPICalc(cTokenCon, aParams[3], oSay)
			EndIf
		EndIf	
		*/
		If aRet[1]	
			//Gravo Log de Exportação
			aRet[1] := LjRLogOrd(aFilsWiz, cBeginDate)
		EndIf
		
	Else
		aRet[1] := .F.
	Endif
EndIf

Return aRet

// -----------------------------------------------------------
/*/{Protheus.doc} LjROrders
Transmite as vendas
@author Leandro Lima
@since 11/05/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
// -----------------------------------------------------------
Static Function LjROrders(aSales, cBeginDate, cTokenCon, aParams,;
				 aFilsWiz, oSay, cTipo)
Local aOrders	:= {}
Local cAliasTmp	:= GetNextAlias()
Local lIniJSon	:= .F.
Local nCountObj	:= 0
Local cJSonObj	:= ''
Local cQuery	:= ''
Local lRet		:= .T.
Local cUrl		:= aParams[2] 
Local cTes		:= aParams[7]
Local cDia		:= Space(02)
Local cMes		:= Space(02)
Local cAno		:= Space(04)
Local cFiliais	:= ""
Local nCont		:= 0
Local aOrdersLog:= {}
Local cPathLog	:= '\retailapp\'
Local nHandle	:= 0
Local nPos		:= 0
Local cFilOrder	:= ""
Local cDtEmiss	:= ""
Local aLine		:= {}
Local cRetDev	:= ""
Local aCarga	:= {}
Local cLine		:= "" 

For nCont := 1 To Len(aFilsWiz)
	If aFilsWiz[nCont,1]
		If nCont == 1
			cFiliais := "'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		Else
			cFiliais += ",'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		EndIf   
	EndIf	
Next nCont

//retiro "," da primeira posição
If AT(",",cFiliais) == 1
	cFiliais := SubStr(cFiliais,2,Len(cFiliais))	
EndIf

//verifico se possui arquivo no diretório, se sim é pq teve algum processamento que foi interrompido antes de finalizar
If File(cPathLog+"carga_inicial.csv")
	nHandle := FT_FUse(cPathLog+"carga_inicial.csv")

	If nHandle <> -1	
		While !FT_FEOF()   
			cLine	:= FT_FReadLn() 
			aadd(aLine,cLine)
			
			FT_FSKIP()
		End
	Endif
	
	FT_FUSE()
	FERASE(cPathLog+"carga_inicial.csv")
	
EndIf

//Query para realizar a verificação dos valores que serão transmitidos
cQuery := "SELECT D2_FILIAL, D2_EMISSAO, SUM((D2_QUANT - D2_QTDEDEV) * D2_PRCVEN) TOTAL "
cQuery += " FROM " + RetSqlName('SD2') + " SD2 "
cQuery += " INNER JOIN " + RetSqlName('SF2') + " SF2 ON "
cQuery += " SD2.D2_FILIAL = SF2.F2_FILIAL AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE AND SD2.D2_LOJA = SF2.F2_LOJA "
cQuery += " WHERE "

If !Empty(cFiliais)
	cQuery += "SD2.D2_FILIAL IN (" + cFiliais + ") AND "
EndIf

cQuery += " SD2.D2_EMISSAO >= '" + cBeginDate + "' AND "
cQuery += " SD2.D2_TES IN ("+LjQueryIN(cTes)+") AND "
cQuery += " SD2.D2_TIPO = 'N' AND " 
cQuery += " SD2.D_E_L_E_T_ = ' ' AND "
cQuery += " SF2.D_E_L_E_T_ = ' ' " 
cQuery += " GROUP BY D2_FILIAL, D2_EMISSAO "
cQuery += " ORDER BY D2_FILIAL "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.F.,.F.)		   												
                                         
//Posiciona no inicio do arquivo temporario
(cAliasTmp)->(dbGoTop())                                         

While (cAliasTmp)->(!EOF())	
	aAdd(aOrdersLog,Substr((cAliasTmp)->(D2_EMISSAO), 7, 2)+'/'+Substr((cAliasTmp)->(D2_EMISSAO), 5, 2)+'/'+Substr((cAliasTmp)->(D2_EMISSAO), 1, 4) + " - " + AllTrim(Str((cAliasTmp)->TOTAL)))
	(cAliasTmp)->(dbSkip())
End

If !ExistDir(cPathLog)
	MakeDir(cPathLog)
Endif

LJGerCSV("LjROrders.txt","Data - Valor",aOrdersLog,cPathLog)

cQuery := "SELECT SUM(D2_DESCON) D2DESCON, D2_DOC, D2_SERIE, D2_COD, SUM(D2_QUANT) QTDE, SUM(D2_TOTAL) TOTAL, D2_EMISSAO, F2_HORA, D2_FILIAL, F2_VEND1, D2_GRUPO, D2_CLIENTE, D2_LOJA, 'SD2' 'ALIAS'"
cQuery += " FROM " + RetSqlName('SD2') + " SD2"
cQuery += " INNER JOIN " + RetSqlName('SF2') + " SF2 ON "
cQuery += " SD2.D2_FILIAL = SF2.F2_FILIAL AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE AND SD2.D2_LOJA = SF2.F2_LOJA"
cQuery += " WHERE "

If !Empty(cFiliais)
	cQuery += "SD2.D2_FILIAL IN (" + cFiliais + ") AND "
EndIf

If SF2->(ColumnPos("F2_MSEXP")) > 0
	cQuery += "SF2.F2_MSEXP = ' ' AND "	
EndIf

cQuery += " SD2.D2_DOC <> ' ' AND SD2.D2_EMISSAO >= '" + cBeginDate + "' AND SD2.D2_TES IN ("+LjQueryIN(cTes)+")"
cQuery += " AND SD2.D2_TIPO = 'N' AND SD2.D_E_L_E_T_ = ' ' AND SF2.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY D2_DOC, D2_SERIE, D2_COD, D2_EMISSAO, F2_HORA, D2_FILIAL, F2_VEND1, D2_GRUPO, D2_CLIENTE, D2_LOJA "
cQuery += " UNION ALL "
cQuery += " SELECT SUM(D2_DESCON) D2DESCON, D2_DOC, D2_SERIE, D2_COD, SUM(D1_QUANT) QTDE, SUM(D1_TOTAL) TOTAL, D2_EMISSAO, F2_HORA, D2_FILIAL, F2_VEND1, D2_GRUPO, D2_CLIENTE, D2_LOJA, 'SD1' 'ALIAS' "
cQuery += " FROM " + RetSqlName('SD1') + " SD1"
cQuery += " INNER JOIN " + RetSqlName('SD2') + " SD2 ON "
cQuery += " SD1.D1_FILIAL = SD2.D2_FILIAL AND "
cQuery += " SD1.D1_NFORI = SD2.D2_DOC AND "
cQuery += " SD1.D1_SERIORI = SD2.D2_SERIE AND "
cQuery += " SD1.D1_FORNECE = SD2.D2_CLIENTE AND "
cQuery += " SD1.D1_LOJA = SD2.D2_LOJA AND "
cQuery += " SD1.D1_COD  = SD2.D2_COD AND "
cQuery += " SD2.D_E_L_E_T_  = ' ' "
cQuery += " INNER JOIN " + RetSqlName('SF2') + " SF2 ON "
cQuery += " SD2.D2_FILIAL = SF2.F2_FILIAL AND "
cQuery += " SD2.D2_DOC = SF2.F2_DOC AND "
cQuery += " SD2.D2_SERIE = SF2.F2_SERIE AND "
cQuery += " SD2.D2_CLIENTE = SF2.F2_CLIENTE AND "
cQuery += " SD2.D2_LOJA = SF2.F2_LOJA AND "
cQuery += " SF2.D_E_L_E_T_  = ' ' "
cQuery += " WHERE "
cQuery += " SD1.D1_FILIAL IN (" + cFiliais + ") AND "
cQuery += " SD1.D1_DTDIGIT >= '" + cBeginDate + "' AND "
cQuery += " SD1.D1_DOC <> ' ' AND "
cQuery += " SD1.D1_TIPO = 'D' AND "
cQuery += " SD1.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY D2_DOC, D2_SERIE, D2_COD, D2_EMISSAO, F2_HORA, D2_FILIAL, F2_VEND1, D2_GRUPO, D2_CLIENTE, D2_LOJA "
cQuery += " ORDER BY D2_FILIAL, D2_EMISSAO"
cQuery := ChangeQuery(cQuery)

If Select(cAliasTmp) > 0
	(cAliasTmp)->(DbCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.F.,.F.)		   												
                                         
//Posiciona no inicio do arquivo temporario
(cAliasTmp)->(dbGoTop())

While (cAliasTmp)->(!EOF())	
    If !lIniJSon
	   cJSonObj := '{"orders":['
	   lIniJSon := 	.T.
	   cFilOrder := (cAliasTmp)->(D2_FILIAL)
	   cDtEmiss	:= (cAliasTmp)->(D2_EMISSAO)
	Endif
	nPos := aScan(aLine, (cAliasTmp)->(D2_FILIAL))
	If nPos > 0 .And. Val((cAliasTmp)->(D2_EMISSAO)) < Val(aLine[2])
		(cAliasTmp)->(dbSkip())
		Loop	 
	EndIf
	If cDia <> Substr((cAliasTmp)->(D2_EMISSAO), 7, 2)
		
		cDia := Substr((cAliasTmp)->(D2_EMISSAO), 7, 2)
		cMes := Substr((cAliasTmp)->(D2_EMISSAO), 5, 2)
		cAno := Substr((cAliasTmp)->(D2_EMISSAO), 1, 4)
		
		LjRMsg("LjROrders - " + STR0001 + cDia + "/" + cMes + "/" + cAno + " - " + STR0028 + cEmpAnt+"/"+Rtrim((cAliasTmp)->(D2_FILIAL)),,oSay) //"Executando Vendas - Periodo: "#"Empresa/Filial: "
		
	EndIf
	nCountObj++
	
	cRetDev := If(((cAliasTmp)->(ALIAS)) == 'SD1', '"Y"', "")
	cJSonObj += '{"ReceiptNumber":"'+If(!Empty(cRetDev),Alltrim((cAliasTmp)->(D2_DOC))+Alltrim((cAliasTmp)->(D2_SERIE))+'D',Alltrim((cAliasTmp)->(D2_DOC))+Alltrim((cAliasTmp)->(D2_SERIE)))+'",'
	cJSonObj += '"ReceiptDate":"'+Substr((cAliasTmp)->(D2_EMISSAO), 1, 4)+'-'+Substr((cAliasTmp)->(D2_EMISSAO), 5, 2)+'-'+Substr((cAliasTmp)->(D2_EMISSAO),7,2)+'",'
	cJSonObj += '"ReceiptTime":"'+If(!Empty(Alltrim((cAliasTmp)->(F2_HORA))),(cAliasTmp)->(F2_HORA),"06:00")+'",'
	cJSonObj += '"SKU":"'+Alltrim((cAliasTmp)->(D2_COD))+'",'
	cJSonObj += '"StoreID":"'+cEmpAnt+Rtrim((cAliasTmp)->(D2_FILIAL))+'",'
	cJSonObj += '"Category":"'+Alltrim(Posicione('SBM', 1, xFilial('SBM')+(cAliasTmp)->(D2_GRUPO), 'BM_DESC'))+'",'
	cJSonObj += '"Quantity":'+Alltrim(Str((cAliasTmp)->(QTDE)))+',' 
	cJSonObj += '"CurrencyCode":'+'"BRL"'+','
	cJSonObj += '"Price":'+Alltrim(Str(Round(((cAliasTmp)->(TOTAL)/(cAliasTmp)->(QTDE)),2)))+','  
	cJSonObj += '"OnPromotion":'+IIf((cAliasTmp)->(D2DESCON) > 0,'"Y"','"N"')+','
	cJSonObj += '"Return":'+If(!Empty(cRetDev),cRetDev,'"N"') +','  // caso devolucao total seta como Y
	cJSonObj += '"EmployeeID":"'+If(!Empty(Alltrim((cAliasTmp)->(F2_VEND1))),AllTrim((cAliasTmp)->(F2_VEND1)),"000001")+'"}'			
	
	// Carrego o vetor com as vendas para montar na sequencia o array de pagamentos					
	If aScan(aSales, {|x| x[1] == (cAliasTmp)->(D2_FILIAL) .and. x[2] == (cAliasTmp)->(D2_DOC) .and. x[3] == (cAliasTmp)->(D2_SERIE) .and. x[4] == (cAliasTmp)->(D2_CLIENTE) .and. x[5] == (cAliasTmp)->(D2_LOJA)}) == 0
		Aadd(aSales, {(cAliasTmp)->(D2_FILIAL), (cAliasTmp)->(D2_DOC), (cAliasTmp)->(D2_SERIE), (cAliasTmp)->(D2_CLIENTE), (cAliasTmp)->(D2_LOJA)})
	Endif
	
	If nCountObj == NLIMITOBJ
		If !Empty(cJSonObj)
			cJSonObj += ']}'
			
			If LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "orders.json") .AND. Len(aSales) > 0   // Transmissao do Orders
				// Payments	
				lRet := LjRPayments(aSales, cBeginDate, cTokenCon, cUrl, oSay)
			Else 
				lRet := .F.
				//gravo o arquivo log da carga inicial com a filial e a data inicial do pacote json, esse arquivo será usado caso seja executada novamente a carga inicial
				//dessa forma a carga inicial será iniciada do ponto onde parou
				If cTipo == 'I'
					aadd(aCarga,cFilOrder)
					aadd(aCarga,cDtEmiss)
					LJGerCSV("carga_inicial.csv","", aCarga, cPathLog)
				EndIf
					
			EndIf
			
			If !lRet
				Exit
			EndIf
			
			lIniJSon  := .F.
			nCountObj := 0
			aSales    := {}
			cJSonObj  := ''		
		EndIf	
	EndIf
		
	(cAliasTmp)->(dbSkip())
	
	If !(cAliasTmp)->(Eof()) .and. !Empty(cJSonObj)
		cJSonObj += ','
	EndIf
End

If lRet .AND. !Empty(cJSonObj)
	cJSonObj += ']}'
	
	If LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "orders.json") .AND. Len(aSales) > 0   // Transmissao do Orders
		
		// Payments	
		lRet := LjRPayments(aSales, cBeginDate, cTokenCon, cUrl, oSay)
	Else
		lRet := .F.
		//gravo o arquivo log da carga inicial com a filial e a data inicial do pacote json, esse arquivo será usado caso seja executada novamente a carga inicial
		//dessa forma a carga inicial será iniciada do ponto onde parou
		If cTipo == 'I'
			aadd(aCarga,cFilOrder)
			aadd(aCarga,cDtEmiss)
			LJGerCSV("carga_inicial.csv","", aCarga, cPathLog)
		EndIf
	EndIf
EndIf

//Gravo o arquivo de configuração para controle das informações de orders e inventory
LJGerIni() 

//Fecha Alias temporario
If (Select(cAliasTmp) > 0)
	(cAliasTmp)->(dbCloseArea())
EndIf

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjQueryIN
Funcao para poder gerar uma string de um array
@author Mauricio Canalle
@since 15/05/2017
@return string com informações do array recebido
/*/
//-----------------------------------------------------------
Static Function LjQueryIN(cTexto)
Local aText := StrToKArr(cTexto, ',')
Local cRet  := ""
Local nX 	:= 0

For nX := 1 to Len(aText) 
	cRet += "'"+aText[nX]+"'"
	If Len(aText) > nX
		cRet +=","
	EndIf
Next nX

Return cRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjRPayments
Transmite os pagamentos da venda, separando valores de entrada e parcelas
@author Mauricio Canalle
@since 15/05/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
//-----------------------------------------------------------
Static Function LjRPayments(aSales, cBeginDate, cTokenCon, cUrl, oSay)
Local aPayments := {}
Local nI        := 0
Local nJ        := 0
Local nK        := 0
Local aMesParc  := {}
Local cMesParc  := ''
Local cAnoParc  := ''
Local nTotal    := 0
Local nValEnt   := 0
Local aParc     := {0,0,0,0,0,0,0,0,0,0,0,0}
Local cJSonObj  := ''   //  JSON de envio de dados 
Local lRet		:= .T.

nI := 1

SE1->(DbSetOrder(2))  //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

For nI := 1 To Len(aSales)
	If SE1->(DbSeek(aSales[nI, 1] + aSales[nI, 4] + aSales[nI, 5] + aSales[nI, 3] + aSales[nI, 2]))
		cMesParc  := Substr(DtoS(SE1->E1_EMISSAO), 5, 2) 
		cAnoParc  := Substr(DtoS(SE1->E1_EMISSAO), 1, 4)

		// Monto um array com 12 meses consecutivos, partindo do mes e ano da venda
		aMesParc := {}
		For nK := 1 to 12
			Aadd(aMesParc, cAnoParc+cMesParc)
			
			If cMesParc < '12'
				cMesParc := Strzero(val(cMesParc)+1, 2)
			Else
				cMesParc := '01'
				cAnoParc := Str(val(cAnoParc)+1, 4)
			Endif      
		Next

		Aadd(aPayments, Substr(DtoS(SE1->E1_EMISSAO), 1, 4)+'-'+Substr(DtoS(SE1->E1_EMISSAO), 5, 2)+'-'+Substr(DtoS(SE1->E1_EMISSAO),7,2)+','+; //ReceiptDate   
		cEmpAnt+Rtrim(SE1->E1_FILIAL)+','+; //StoreID  
		Alltrim(SE1->E1_NUM)+Alltrim(SE1->E1_PREFIXO)+','+; //ReceiptNumber  
		'%T%'+','+;   //ReceiptTotal    
		'BRL'+','+; //CurrencyCode    
		'%E%'+','+;   //Downpayment     
		'%P01%'+','+;   //Installment_01  
		'%P02%'+','+;   //Installment_02  
		'%P03%'+','+;   //Installment_03  
		'%P04%'+','+;   //Installment_04  
		'%P05%'+','+;   //Installment_05  
		'%P06%'+','+;   //Installment_06  
		'%P07%'+','+;   //Installment_07  
		'%P08%'+','+;   //Installment_08  
		'%P09%'+','+;   //Installment_09  
		'%P10%'+','+;   //Installment_10  
		'%P11%'+','+;   //Installment_11  
		'%P12%')        //Installment_12  
   	  
		nTotal  := 0
		nValEnt := 0
		aParc   := {0,0,0,0,0,0,0,0,0,0,0,0}
   	  
		// Distribuir os pagamentos da venda nos meses 
		While SE1->E1_FILIAL == aSales[nI, 1] .and. SE1->E1_CLIENTE == aSales[nI, 4] .and. SE1->E1_LOJA == aSales[nI, 5] .and. SE1->E1_PREFIXO == aSales[nI, 3] .and. SE1->E1_NUM == aSales[nI, 2] .and. !SE1->(Eof())
		  
			nTotal += SE1->E1_VALOR
		  	 
			If IsMoney(Alltrim(SE1->E1_TIPO)) .OR. Alltrim(SE1->E1_TIPO) == 'CD'  // Entrada
				nValEnt += SE1->E1_VALOR
			Else  // Parcelas
				nPosParc := aScan(aMesParc, Substr(DTOS(SE1->E1_VENCREA), 1, 4)+Substr(DTOS(SE1->E1_VENCREA), 5, 2))         
				If nPosParc > 0
					aParc[nPosParc] += SE1->E1_VALOR 
				Endif
			Endif
			     
			SE1->(DbSkip())         
		End     
      
		aPayments[Len(aPayments)] := StrTran(aPayments[Len(aPayments)], '%T%', Alltrim(Str(nTotal, TamSX3('E1_VALOR')[1], TamSX3('E1_VALOR')[2]))) 
		      	 
		aPayments[Len(aPayments)] := StrTran(aPayments[Len(aPayments)], '%E%', Alltrim(Str(nValEnt, TamSX3('E1_VALOR')[1], TamSX3('E1_VALOR')[2])))
		
		For nJ := 1 to Len(aParc)
			aPayments[Len(aPayments)] := StrTran(aPayments[Len(aPayments)], ('%P'+StrZero(nJ,2)+'%'), Alltrim(Str(aParc[nJ], TamSX3('E1_VALOR')[1], TamSX3('E1_VALOR')[2])))
		Next
	Endif 
Next

If Len(aPayments) > 0
	cJSonObj := '{"installments": ['
	
	For nI := 1 to Len(aPayments)   
		aParc := StrToKArr(aPayments[nI], ',')

		cJSonObj += "{"
		cJSonObj += '"storeID":"'+aParc[02]+'",'
		cJSonObj += '"receiptNumber":"'+aParc[03]+'",'
		cJSonObj += '"receiptDate":"'+aParc[01]+'",'
		cJSonObj += '"receiptTotal":'+aParc[04]+','
		cJSonObj += '"currencyCode":"'+aParc[05]+'",'
		cJSonObj += '"downpayment":'+aParc[06]+','
		cJSonObj += '"installment_01":'+aParc[07]+','
		cJSonObj += '"installment_02":'+aParc[08]+','
		cJSonObj += '"installment_03":'+aParc[09]+','
		cJSonObj += '"installment_04":'+aParc[10]+','
		cJSonObj += '"installment_05":'+aParc[11]+','
		cJSonObj += '"installment_06":'+aParc[12]+','
		cJSonObj += '"installment_07":'+aParc[13]+','
		cJSonObj += '"installment_08":'+aParc[14]+','
		cJSonObj += '"installment_09":'+aParc[15]+','
		cJSonObj += '"installment_10":'+aParc[16]+','
		cJSonObj += '"installment_11":'+aParc[17]+','
		cJSonObj += '"installment_12":'+aParc[18]+'}'

		If nI < Len(aPayments) .AND. !Empty(cJSonObj)
		   cJSonObj += ','
		Endif
	      
	Next

	If !Empty(cJSonObj)
		cJSonObj += ']}'
		LjRMsg("LjRPayments - Executando pagamentos ",,oSay) //"Executando Vendas - Periodo: "#"Empresa/Filial: "
		lRet := LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "payments.json")	// Transmissao do Payments
	Endif
Endif		

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjRInvent
Transmite o estoque atual
@author Leandro Lima
@since 15/05/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
//-----------------------------------------------------------
Static Function LjRInvent(cDtInvent, cTokenCon, cUrl, oSay, aFilsWiz)
Local cQuery	:= ""
Local cTempDb	:= GetNextAlias() 
Local lIniJSon	:= .F.
Local nCountObj	:= 0
Local cJSonObj	:= ''          //  JSON de envio de dados 
Local lRet		:= .T.
Local cModoSb1	:= ""
Local cModoSb2	:= ""
Local cFiliais	:= ""
Local nCont		:= 0

Default cDtInvent	:= "" 
Default cTokenCon	:= "" 
Default cUrl		:= ""
Default oSay		:= Nil
Default aFilsWiz	:= {}

cDtInvent := Substr(cDtInvent,1,4)+'-'+Substr(cDtInvent,5,2)+'-'+Substr(cDtInvent,7,2)   //YYYY-MM-DD

For nCont := 1 To Len(aFilsWiz)
	If aFilsWiz[nCont,1]
		If nCont == 1
			cFiliais := "'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		Else
			cFiliais += ",'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		EndIf   
	EndIf	
Next nCont

//retiro "," da primeira posição
If AT(",",cFiliais) == 1
	cFiliais := SubStr(cFiliais,2,Len(cFiliais))	
EndIf

If SX2->(DbSeek( "SB1" ))
   cModoSb1 := SX2->X2_MODO
EndIf

If SX2->(DbSeek( "SB2" ))
   cModoSb2 := SX2->X2_MODO
EndIf

cQuery := "SELECT DISTINCT B2_FILIAL ,B2_COD, BM_DESC, SUM(B2_QATU) B2_QATU "
cQuery += "FROM "+ RetSQLName("SB2")+ " SB2 ,"+ RetSQLName("SB1")+" SB1 "
cQuery += "LEFT JOIN "+ RetSQLName("SBM")+" SBM ON SBM.BM_GRUPO = SB1.B1_GRUPO AND SBM.D_E_L_E_T_ = ' ' "
cQuery += "WHERE "
If cModoSb1 == "C"
	cQuery += "SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "  
Else
	cQuery += " SB1.B1_FILIAL IN (" + cFiliais + ") AND "
EndIf 
If cModoSb2 == "C"
	cQuery += "SB2.B2_FILIAL = '" + xFilial("SB2") + "' AND "  
Else
	cQuery += " SB2.B2_FILIAL IN (" + cFiliais + ") AND "
EndIf 
cQuery += "SB2.B2_QATU >= 1 AND " 
cQuery += "SB1.D_E_L_E_T_ = ' ' AND "
cQuery += "SB2.D_E_L_E_T_ = ' ' AND "
cQuery += "SB1.B1_COD = SB2.B2_COD "
cQuery += "GROUP BY B2_FILIAL ,B2_COD, BM_DESC "  

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTempDb,.F.,.F.)
(cTempDb)->(DbGoTop())
While (cTempDb)->(!Eof())
    If !lIniJSon
	   cJSonObj := '{"inventory": [' 
	   lIniJSon := 	.T.
	Endif   
		
	nCountObj++

	cJSonObj += "{"
	cJSonObj += '"inventoryDate":"'+cDtInvent+'",'
	cJSonObj += '"storeID":"'+cEmpAnt+Rtrim((cTempDb)->B2_FILIAL)+'",'
	cJSonObj += '"sku":"'+AllTrim((cTempDb)->B2_COD)+'",'
	cJSonObj += '"category":"'+AllTrim((cTempDb)->BM_DESC)+'",'
	cJSonObj += '"balanceOnHand":'+Alltrim(Str((cTempDb)->B2_QATU))+'}'	
	
	If nCountObj == NLIMITOBJ
		If !Empty(cJSonObj)
			cJSonObj += ']}'
			LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "inventory.json")	// Transmissao do inventory
		Endif
		
		lIniJSon  := .F.
		nCountObj := 0
		
		cJSonObj  := ''
	Endif
    				
	(cTempDb)->(DbSkip())

	If !(cTempDb)->(Eof())  .AND. !Empty(cJSonObj)
		cJSonObj += ","
	Endif
End

If !Empty(cJSonObj)
   	cJSonObj += ']}'
   	LjRMsg("LjRInvent - Executando Inventario ",,oSay)
   	lRet := LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "inventory.json")	// Transmissao do inventory
Endif

//Fecha Alias temporario
If (Select(cTempDb) > 0)
	(cTempDb)->(dbCloseArea())
EndIf

Return lRet

// -----------------------------------------------------------
/*/{Protheus.doc}LjRUsers
Transmite os usuarios do sistema
@author Leandro Lima
@since 11/05/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
// -----------------------------------------------------------
Static Function LjRUsers(cTokenCon, cUrl, oSay)
Local lIniJSon	:= .F.
Local cJSonObj	:= ''          // JSON de envio de dados 
Local lRet		:= .T.
Local cQuery	:= ""
Local cTempDb	:= GetNextAlias()
Local cModoX2	:= ""

//identifico o modo de compartilhamento da tabela - será usado para verificar no momento de enviar os dados
If SX2->(DbSeek( "SA3" ))
   cModoX2 := SX2->X2_MODO
EndIf

//posiciono na tabela de empresa/filial para quando a tabela for compartilhada, enviar para todas as filiais
DbSelectArea( "SM0" )
nRegSM0 := SM0->(Recno())
		
cQuery := "SELECT DISTINCT A3_FILIAL ,A3_COD, A3_NOME, A3_NREDUZ, A3_EMAIL "+;
          "FROM "+ RetSQLName("SA3")+ " SA3 "+;
          "WHERE SA3.D_E_L_E_T_ = ' ' "   

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTempDb,.F.,.F.)
(cTempDb)->(DbGoTop())
While (cTempDb)->(!Eof())

	// A RetailApp disse que nao eh o usuario do sistemas são apenas os vendedores
    If !lIniJSon
		cJSonObj := '{"users": [' 
	   	lIniJSon := 	.T.
	EndIf   		
	
	If cModoX2 == "C"
		SM0->(DbGoTop())
		While SM0->(!Eof()) .And. cEmpAnt == SM0->M0_CODIGO
		
			cJSonObj += "{"
			cJSonObj += '"firstName":"'+NoAcento(AnsiToOem(AllTrim((cTempDb)->A3_NREDUZ)))+'",'
			cJSonObj += '"lastName":"'+NoAcento(AnsiToOem(RTrim(StrTran((cTempDb)->A3_NOME,AllTrim((cTempDb)->A3_NREDUZ),""))))+'",'
			cJSonObj += '"email":"'+Iif(Empty((cTempDb)->A3_EMAIL),"teste@teste.com",RTrim((cTempDb)->A3_EMAIL))+'",'
			cJSonObj += '"appUser":"Y",'
			cJSonObj += '"appAdmin":"N",'
			cJSonObj += '"entityName":"'+cEmpAnt+Rtrim(SM0->M0_CODFIL)+'",'
			cJSonObj += '"employeeID":"'+Alltrim((cTempDb)->A3_COD)+'"}'
			
			SM0->(DbSkip())
			
			If SM0->(!Eof()) .And. cEmpAnt == SM0->M0_CODIGO .AND. !Empty(cJSonObj)
				cJSonObj += ","
			EndIf
		End
	Else
		cJSonObj += "{"
		cJSonObj += '"firstName":"'+NoAcento(AnsiToOem(AllTrim((cTempDb)->A3_NREDUZ)))+'",'
		cJSonObj += '"lastName":"'+NoAcento(AnsiToOem(RTrim(StrTran((cTempDb)->A3_NOME,AllTrim((cTempDb)->A3_NREDUZ),""))))+'",'
		cJSonObj += '"email":"'+Iif(Empty((cTempDb)->A3_EMAIL),"teste@teste.com",RTrim((cTempDb)->A3_EMAIL))+'",'
		cJSonObj += '"appUser":"Y",'
		cJSonObj += '"appAdmin":"N",'
		cJSonObj += '"entityName":"'+cEmpAnt+Rtrim((cTempDb)->A3_FILIAL)+'",'
		cJSonObj += '"employeeID":"'+Alltrim((cTempDb)->A3_COD)+'"}'
	EndIf
	(cTempDb)->(DbSkip())
	If (cTempDb)->(!Eof()) .AND. !Empty(cJSonObj)
		cJSonObj += ","
	EndIf
	
End

SM0->(DbGoto(nRegSM0))

If !Empty(cJSonObj)
	cJSonObj += ']}'
	LjRMsg("LjRUsers - Executando Usuarios ",,oSay)
   	lRet := LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay, "users.json")	// Transmissao do users
EndIf

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjConectWS
Busca o TOKEN valido do servico
@author Mauricio Canalle
@since 01/06/2017
@return .T. - caso token valido, .F. - caso nao consiga recuperar o token
/*/
//-----------------------------------------------------------
Static Function LjConectWS(cTokenCon, cUserLog, cPassLog, cUrlLogin, oSay)
Local lRet			:= .T.
Local aHeadStr		:= {}
Local cCmdPost		:= '' 
Local cRetHeadTkn	:= ''
Local aCausa		:= {}
LjRMsg( STR0002,,oSay) //"Validando conexao..."

aadd(aHeadStr,"Content-Type: application/json")
aadd(aHeadStr,"TOKEN_ONLY_RESPONSE: 1")

cCmdPost := '{"email":"'+cUserLog+'","password":"'+cPassLog+'"}'

cTokenCon := HttpPost(cUrlLogin, "", cCmdPost, 3600 , aHeadStr , @cRetHeadTkn)

If Empty(cTokenCon) 
   lRet := .F.
   aadd(aCausa,STR0029)
   aadd(aCausa,STR0030)
   aadd(aCausa,STR0031)
   LjRMsg( STR0003 + CHR(10) + CHR(13) + STR0004 + cUrlLogin, cRetHeadTkn + CHR(13) + CHR(10) + STR0005 + CHR(13) + CHR(10),/*oSay*/ ,aCausa) //'Falha de Conexão: '#'Usuário/Senha inválidos : '#"Possíveis Causas:"
   
   LJGerCSV("retail.json",cCmdPost,{})
Endif

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjTransfWS
Transmite os dados das vendas
@author Mauricio Canalle
@since 01/06/2017
@return .T. - caso transmissao OK, .F. - caso nao consiga transmitiro pacote
/*/
//-----------------------------------------------------------
Static Function LjTransfWS(cTokenCon, cJSonObj, cUrlData, oSay, cArq)
Local lRet		:= .T.
Local aHeadStr	:= {}
Local cRetHead	:= ''
Local cRetHttp	:= ''
Local cStatus	:= ''
Local nTent		:= 5
Local nCont		:= 0

LjRMsg( STR0006,,oSay) //"Transmitindo informacoes..."

aadd(aHeadStr,"Content-Type: application/json; charset=UTF-8")
aadd(aHeadStr,"X-ZUMO-AUTH: "+Alltrim(cTokenCon))
aadd(aHeadStr,"Expect: 100-continue")
//Realiza o Encode da String
cJSonObj := EncodeUTF8(cJSonObj)
//Tento 5 vezes a transmissão...essas tentativas são feitas por conta de alguma instabilidade da rede
For nCont := 1 To nTent
	
	cRetHttp := HttpPost(cUrlData, "", cJSonObj, 3600 , aHeadStr , @cRetHead)
	HttpGetStatus( @cStatus ) // Retorna o status da conexão http
	
	If nCont < nTent .And. Alltrim(Upper(cStatus)) <> 'CREATED' 
		LjRMsg( STR0007 + Alltrim(Str(nCont)) + STR0008 + cStatus,,oSay) //"Tentativa: "#" - Erro: "
		Sleep(30000)
		Loop
	ElseIf nCont >= nTent .And. Alltrim(Upper(cStatus)) <> 'CREATED'	
		lRet := .F.
		LjRMsg( STR0009 + cUrlData + CHR(13) + CHR(10) + Iif("Bad Gateway" $ cStatus, STR0010 ,""), cRetHead) //'Falha no Envio: '#"Falha de comunicação com o Retailapp. Não foi possível transmitir as informações. Verifique a conexão da internet. Tente novamente mais tarde!"
		LjGrvLog("RETAILAPP","LJRORDERS",cJSonObj)
		LJGerCSV("retail.json",cJSonObj,{})
	Else
		//LOGS DE ENVIO
		LJGerCSV(cArq,cJSonObj,{},'\retailapp\')
		LjGrvLog("RETAILAPP",cArq,"Transmitiu informações de:" + SubStr(cArq,1,At(".",cArq)-1))
		Exit
		Loop
   Endif
Next nCont
   
Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc}LjAPICalc
Chama a API Calculate
@author Mauricio Canalle
@since 12/06/2017
@return .T. - caso transmissao OK, .F. - caso nao consiga transmitiro pacote
/*/
//-----------------------------------------------------------
Static Function LjAPICalc(cTokenCon, cUrlData, oSay)
Local lRet        := .T.
Local aHeadStr	  := {}
Local cRetHead    := ''
Local cRetHttp    := ''
Local cStatus     := ''

LjRMsg( STR0011, ,oSay) //'Realizando Cálculo...'
aadd(aHeadStr,"X-ZUMO-AUTH: "+Alltrim(cTokenCon))

cRetHttp := HttpsPost(cUrlData, "", "", 3600 , aHeadStr , @cRetHead)
HttpGetStatus( @cStatus ) // Retorna o status da conexão http

If Alltrim(Upper(cStatus)) <> 'ACCEPTED' 
   lRet := .F.
   LjRMsg( STR0012 + cUrlData, cRetHead) //'Falha no Calculo '
Endif

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc} LjRMsg
Exibe as mensagens
@author Mauricio Canalle
@since 14/06/2017
@return
/*/
//-----------------------------------------------------------
Static Function LjRMsg(cMsg, cRetWs, oSay, aCausa)
Local nCont		:= 0
Local cMsgCau	:= ""

Default cMsg	:= ""
Default cRetWs	:= ""
Default oSay	:= Nil 
Default aCausa	:= {}
 
If Len(aCausa) > 1
	For nCont := 1 To Len(aCausa)
		If nCont == 1
			cMsgCau	:= aCausa[nCont] + chr(13) + chr(10) + chr(13) + chr(10)
		Else
			cMsgCau += aCausa[nCont] + chr(13) + chr(10) + chr(13) + chr(10)
		EndIf
	Next nCont
EndIf
Conout("[RETAILAPP] [THREAD " + AllTrim(Str(ThreadId())) + "] [ " + DtoC(Date()) + " " + Time() + " ] - " + cMsg+CHR(13)+CHR(10)+cRetWs+cMsgCau)
If !isBlind()	
	If oSay <> Nil
		oSay:cCaption := cMsg
		ProcessMessages()
	Else 
		Alert(cMsg+CHR(13)+CHR(10)+cRetWs+cMsgCau)
	EndIf
EndIf	
Return NIL

//-----------------------------------------------------------
/*/{Protheus.doc}LjValidPar
Validações dos parametros RetailApp e da seção SSLCONFIGURE do INI
@author Mauricio Canalle
@since 14/06/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
//-----------------------------------------------------------
Static Function LjValidPar(aParams, oSay)
Local lRet     := .T.
Local cParAPP0 := SuperGetMv("MV_LJRAPP0", Nil, "") 
Local cParAPP1 := SuperGetMv("MV_LJRAPP1", Nil, "")
Local aVetTrab := {}  // vetor de trabalho
Local nI       := 0
Local aKeySSL  := {{'TRYPROTOCOLS','1'}, {'HSM','0'}, {'SSL2','0'}, {'SSL3','0'}, {'TLS1','1'}, {'BUGS','1'}, {'CERTIFICATECLIENT',''}, {'KEYCLIENT',''}, {'PASSPHRASE',''}}  // Chaves obrigatorias de configuracao da secao SSL Configure

LjRMsg( STR0013,,oSay) //"Validando parametros..."

// Valida as configuracoes da secao SSL do INI do Server
aVetTrab := GetINISessions('APPSERVER.INI')  // Leitura das secoes do Server.INI
If aScan(aVetTrab, 'SSLCONFIGURE') > 0  //Valido se existe a secao SSLConfigure
	For nI := 1 to Len(aKeySSL)  // 
		If GetPvProfString('SSLCONFIGURE', aKeySSL[nI,1], 'NOFOUND', 'APPSERVER.INI') == 'NOFOUND'  // valido as chaves da secao SSLCONFIGURE
			
			LjRMsg( STR0014 + aKeySSL[nI,1] + STR0015, STR0016) //"Chave "#" não localizada da seção SSLCONFIGURE do arquivo de INI do server"#"Verifique o arquivo de configuração"
			lRet := .F.
		Else
			If nI <= 6 .And. GetPvProfString("SSLCONFIGURE",aKeySSL[nI,1],"",GetAdv97()) != aKeySSL[nI,2]
				lRet := .F.
				
				LjRMsg( STR0017, STR0014 + aKeySSL[nI,1] + STR0018) //"Verifique o arquivo de configuração (appserver.ini) e a documentação: http://tdn.totvs.com.br/pages/releaseview.action?pageId=281982366"#"Chave"#" da seção SSLCONFIGURE configurada diferente do que o padrão estabelecido."	
			EndIf
		Endif
	Next
	
	If aScan(aVetTrab, 'GENERAL') > 0
		If GetPvProfString('GENERAL', 'maxStringSize', 'NOFOUND', 'APPSERVER.INI') == 'NOFOUND'
			WritePProString("GENERAL","maxStringSize","100",GetAdv97())
		Else
			If Val(GetPvProfString("GENERAL","maxStringSize","",GetAdv97())) < 100
				WritePProString("GENERAL","maxStringSize","100",GetAdv97())
			EndIf
		EndIf
	EndIf	
Else
	
	LjRMsg( STR0019 , STR0016) //"Seção SSLCONFIGURE não localizada do arquivo de INI do server"#"Verifique o arquivo de configuração"
	lRet := .F.
Endif

// Valida os parametros
If !Empty(cParAPP0)
	aVetTrab := StrToKArr(cParAPP0, '|')
	
	If Len(aVetTrab) == 3
	    For nI := 1 to Len(aVetTrab)
    		Aadd(aParams, aVetTrab[nI])
	    Next	
	Else
		
		LjRMsg( STR0020, STR0021) //"Parâmetro MV_LJRAPP0 configurado de forma incorreta"#"Verifique se os parâmetros foram informados ou separador | foi utilizado corretamente"
		lRet := .F.
	Endif
Else
	
	LjRMsg("", STR0022) //"Parâmetro MV_LJRAPP0 não cadastrado"
	lRet := .F.
Endif

If !Empty(cParAPP1)
	aVetTrab := StrToKArr(cParAPP1, '|')
	If Len(aVetTrab) >= 4
		For nI := 1 to Len(aVetTrab)
	    	Aadd(aParams, aVetTrab[nI])
	    Next	
	Else
		
		LjRMsg( STR0023, STR0021) //"Parâmetro MV_LJRAPP1 configurado de forma incorreta"#"Verifique se os parâmetros foram informados ou separador | foi utilizado corretamente"
		lRet := .F.
	EndIf
	
Else
	
	LjRMsg("", STR0024) //"Parâmetro MV_LJRAPP1 não cadastrado"
	lRet := .F.
EndIf

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc}LjREntrega
Transmite as vendas entrega
@author Mauricio Canalle
@since 16/06/2017
@return .T. - caso OK, .F. - caso ocorra erro de validacao
/*/
//-----------------------------------------------------------
Static Function LjREntrega(aSales, cBeginDate, cTokenCon, cUrl, aFilsWiz, oSay)
Local aOrders 	:= {}
Local cAliasTmp	:= GetNextAlias()
Local lIniJSon  := .F.
Local cJSonObj  := '' 
Local cQuery    := ''
Local lQtDeDev  := SL2->(ColumnPos("L2_QTDEDEV")) > 0 
Local cQtdDev	:= ""
Local nQtdDev	:= 0
Local lRet		:= .T.
Local nCountObj	:= 0

If lQtDeDev // Considera devolucoes
	cQtdDev := ", L2_QTDEDEV"
EndIf

cQuery := 'SELECT DISTINCT L2_FILIAL, L2_NUM, L2_EMISSAO, L1_HORA, L2_VEND, L2_QUANT, L2_VLRITEM, L1_CLIENTE, L1_LOJA, L2_PRODUTO, L1_DOCPED, L1_SERPED, B1_GRUPO'+cQtdDev
cQuery += ' FROM '+RetSqlName('SL2')+' SL2'
cQuery += ' INNER JOIN '+RetSqlName('SL1')+' SL1 ON L1_FILIAL = L2_FILIAL AND L2_NUM = L1_NUM AND L2_SERIE = L1_SERIE AND L2_PDV = L1_PDV'
cQuery += ' INNER JOIN '+RetSqlName('SB1')+' SB1 ON B1_COD = L2_PRODUTO'
cQuery += ' WHERE L2_EMISSAO >= ' + "'" + cBeginDate + "' "
cQuery += " AND L2_ENTREGA <> '2' AND L2_ORCRES <> ' ' AND L2_LOJARES <> ' ' AND L2_RESERVA <> ' ' "
cQuery += " AND SL1.L1_DOCPED <> ' '  AND SL1.L1_SERPED <> ' '  AND SL1.L1_HORA <> ' ' "
cQuery += " AND SL2.D_E_L_E_T_ = ' ' AND SL1.D_E_L_E_T_ = ' '  AND SB1.D_E_L_E_T_ = ' ' "
   
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.F.,.F.)		   												
                                         
//Posiciona no inicio do arquivo temporario
(cAliasTmp)->(dbGoTop())

While (cAliasTmp)->(!EOF())	
    If !lIniJSon
	   cJSonObj := '{"orders": ['
	   lIniJSon := 	.T.
	Endif   
	
	If lQtDeDev  // Somente verifica o campo caso ele exista na base 
		nQtdDev := (cAliasTmp)->(L2_QTDEDEV)
	EndIf
	
	LjRMsg("LjREntrega - Executando Vendas Entrega ",,oSay) 
	
	nCountObj++
	cJSonObj += "{"
	cJSonObj += '"ReceiptNumber":"'+Alltrim((cAliasTmp)->(L1_DOCPED))+Alltrim((cAliasTmp)->(L1_SERPED))+'",'
	cJSonObj += '"ReceiptDate":"'+Substr((cAliasTmp)->(L2_EMISSAO), 1, 4)+'-'+Substr((cAliasTmp)->(L2_EMISSAO), 5, 2)+'-'+Substr((cAliasTmp)->(L2_EMISSAO),7,2)+'",'
	cJSonObj += '"ReceiptTime":"'+(cAliasTmp)->(L1_HORA)+'",'
	cJSonObj += '"SKU":"'+alltrim((cAliasTmp)->(L2_PRODUTO))+'",'
	cJSonObj += '"StoreID":"'+cEmpAnt+Rtrim((cAliasTmp)->(L2_FILIAL))+'",'
	cJSonObj += '"Category":"'+Alltrim(Posicione('SBM', 1, xFilial('SBM')+(cAliasTmp)->(B1_GRUPO), 'BM_DESC'))+'",'
	cJSonObj += '"Quantity":'+Alltrim(Str(If(((cAliasTmp)->(L2_QUANT) - nQtdDev )==0, (cAliasTmp)->(L2_QUANT), ((cAliasTmp)->(L2_QUANT) - nQtdDev ))))+',' 
	cJSonObj += '"CurrencyCode":'+'"BRL"'+','
	cJSonObj += '"Price":'+Alltrim(Str((cAliasTmp)->(L2_VLRITEM)))+','  
	cJSonObj += '"OnPromotion":'+'"N"'+','
	cJSonObj += '"Return":'+If(((cAliasTmp)->(L2_QUANT) - nQtdDev)==0, 'Y', 'N')  // caso devolucao total seta como Y
	cJSonObj += '"EmployeeID":"'+Alltrim((cAliasTmp)->(L2_VEND))+'"}'			
	
	// Carrego o vetor com as vendas para montar na sequencia o array de pagamentos					
	If aScan(aSales, {|x| x[1] == (cAliasTmp)->(L2_FILIAL) .and. x[2] == (cAliasTmp)->(L1_DOCPED) .and. x[3] == (cAliasTmp)->(L1_SERPED) .and. x[4] == (cAliasTmp)->(L1_CLIENTE) .and. x[5] == (cAliasTmp)->(L1_LOJA)}) == 0
		Aadd(aSales, {(cAliasTmp)->(L2_FILIAL), (cAliasTmp)->(L1_DOCPED), (cAliasTmp)->(L1_SERPED), (cAliasTmp)->(L1_CLIENTE), (cAliasTmp)->(L1_LOJA)})
	Endif	
	
	If nCountObj == NLIMITOBJ 
		If !Empty(cJSonObj)
			cJSonObj += ']}'
			If LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay) .AND. Len(aSales) > 0   // Transmissao do Orders
				// Payments	
				lRet := LjRPayments(aSales, cBeginDate, cTokenCon, cUrl, oSay)
			Else 
				lRet := .F.
			Endif
			
			lIniJSon  := .F.
			nCountObj := 0
			aSales    := {}
			cJSonObj  := ''			
			
			If !lRet // Se deu problema na integracao retorna .F.
				Exit
			EndIf
		Endif	
	Endif
	
	(cAliasTmp)->(dbSkip())
	If !(cAliasTmp)->(Eof()) .and. !Empty(cJSonObj)
		cJSonObj += ','
	Endif
EndDo

If !Empty(cJSonObj)
	cJSonObj += ']}'
	If LjTransfWS(cTokenCon, cJSonObj, cUrl, oSay) .AND. Len(aSales) > 0   // Transmissao do Orders
		// Payments	
		LjRPayments(aSales, cBeginDate, cTokenCon, cUrl, oSay)
	Else 
		lRet		:= .F.
	Endif
Endif
//Fecha Alias temporario
If (Select(cAliasTmp) > 0)
	(cAliasTmp)->(dbCloseArea())
EndIf

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc}LjRMsgFim
Mensagem no final do processamento para executar a função de cálculo
@author Fábio S. dos Santos
@since 19/07/2017
@return (T) ou (F) 
/*/
//-----------------------------------------------------------
Static Function LjRMsgFim(aFilsWiz,cTipo,lJob)
Local lRet		:= .F.
Local nCont		:= 0
Local cFiliais	:= ""
For nCont := 1 To Len(aFilsWiz)
	If aFilsWiz[nCont,1]
		If nCont == 1
			cFiliais := "'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		Else
			cFiliais += ",'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		EndIf   
	EndIf	
Next nCont
//retiro "," da primeira posição
If AT(",",cFiliais) == 1
	cFiliais := SubStr(cFiliais,2,Len(cFiliais))	
EndIf

If !lJob
	MsgInfo( STR0025 + chr(13) + chr(10) + STR0026 + chr(13) + chr(10) + cFiliais) //"Processamento das filiais concluído com sucesso! "#"Filiais: "
	lRet := .T.	
Else
	lRet := .T.	
EndIf
Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc}LJGerIni
Gera o arquivo ini na pasta informada
@author Fábio S. dos Santos
@since 30/08/2017
@return .t. ou .f.
/*/
//------------------------------------------------------------
Function LJGerIni()
Local nFileIni		:= 0
Local nI			:= 0
Local lRet			:= .T.
Local cDirCsv		:= "\retailapp\"
Local cNomeArq		:= "retail.ini"
Local aValores		:= {}

//adiciono no array as informações que serão gravadas no arquivo
aadd(aValores,{"Inventory",DtoS(dDataBase)})
 
nFileIni := FCreate(cDirCsv+cNomeArq,0,,.F.)
If nFileIni > 0

	For nI := 1 TO Len(aValores)
		FWrite(nFileIni,aValores[nI,1] + "=" + aValores[nI,2]+CRLF)
	Next nI
    FClose(nFileIni)
Else
    lRet := .F.
EndIf

Return lRet

//-----------------------------------------------------------
/*/{Protheus.doc}LjRLogOrd
Grava no campo _MSEXP a data da exportação
@author Fábio S. dos Santos
@since 31/08/2017
@return .t. ou .f.
/*/
//------------------------------------------------------------

Static Function LjRLogOrd(aFilsWiz,cBeginDate)
Local cQuery	:= ""
Local cFiliais	:= ""
Local nStatus	:= 0
Local nCont		:= 0

For nCont := 1 To Len(aFilsWiz)
	If aFilsWiz[nCont,1]
		If nCont == 1
			cFiliais := "'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		Else
			cFiliais += ",'" + AllTrim(aFilsWiz[nCont,3]) + "'"
		EndIf   
	EndIf	
Next nCont

//retiro "," da primeira posição
If AT(",",cFiliais) == 1
	cFiliais := SubStr(cFiliais,2,Len(cFiliais))	
EndIf

//só executo a query, caso o campo esteja habilitado
If SF2->(ColumnPos( 'F2_MSEXP' )) > 0 
	//Atualiza MSEXP da tabela SF2
	cQuery := " UPDATE " + RetSqlName("SF2")  + " SET F2_MSEXP = '" + DtoS(dDataBase) + "' "
	cQuery += " WHERE "
	
	If !Empty(cFiliais)
		cQuery += "F2_FILIAL IN (" + cFiliais + ") AND "
	EndIf 
	
	cQuery += "F2_DOC <> ' ' AND "
	cQuery += "F2_EMISSAO >= '" + cBeginDate + "' AND "
	cQuery += "F2_TIPO = 'N' AND "
	cQuery += "F2_MSEXP = ' ' AND "
	cQuery += "D_E_L_E_T_ = ' ' "
	nStatus := TCSQLEXEC(cQuery)
EndIf

If SE1->(ColumnPos( 'E1_MSEXP' )) > 0 
	//Atualiza MSEXP da tabela SE1
	cQuery := " UPDATE " + RetSqlName("SE1")  + " SET E1_MSEXP = '" + DtoS(dDataBase) + "' "
	cQuery += " WHERE "
	
	If !Empty(cFiliais)
		cQuery += "E1_FILIAL IN (" + cFiliais + ") AND "
	EndIf 
	
	cQuery += "E1_EMISSAO >= '" + cBeginDate + "' AND "
	cQuery += "E1_MSEXP = ' ' AND "
	cQuery += "D_E_L_E_T_ = ' ' "
	nStatus := TCSQLEXEC(cQuery)
EndIf

If SB1->(ColumnPos( 'B1_MSEXP' )) > 0 
	If SX2->(DbSeek( "SB1" ))
	   cModoX2 := SX2->X2_MODO
	EndIf
	
	//Atualiza MSEXP da tabela SB1
	cQuery := " UPDATE " + RetSqlName("SB1")  + " SET B1_MSEXP = '" + DtoS(dDataBase) + "' "
	
	If SB1->(ColumnPos("B1_HREXPO")) > 0
		cQuery += " , B1_HREXPO = '" + Time() + "' "
	EndIf
	
	cQuery += " WHERE "
	
	If cModoX2 == "C"
		cQuery += "B1_FILIAL = '" + xFilial("SB1") + "' AND "  
	Else
		cQuery += " B1_FILIAL IN (" + cFiliais + ") AND "
	EndIf 
	
	cQuery += "B1_MSEXP < '" + DtoS(dDataBase) + "' AND "
	cQuery += "D_E_L_E_T_ = ' ' "
	nStatus := TCSQLEXEC(cQuery)
EndIf

If SA3->(ColumnPos( 'A3_MSEXP' )) > 0 
	If SX2->(DbSeek( "SA3" ))
	   cModoX2 := SX2->X2_MODO
	EndIf
	
	//Atualiza MSEXP da tabela SA3
	cQuery := " UPDATE " + RetSqlName("SA3")  + " SET A3_MSEXP = '" + DtoS(dDataBase) + "' "
	
	If SA3->(ColumnPos("A3_HREXPO")) > 0
		cQuery += " , A3_HREXPO = '" + Time() + "' "
	EndIf
	
	cQuery += " WHERE "
	
	If cModoX2 == "C"
		cQuery += "A3_FILIAL = '" + xFilial("SA3") + "' AND "  
	Else
		cQuery += " A3_FILIAL IN (" + cFiliais + ") AND "
	EndIf 
	
	cQuery += "A3_MSEXP < '" + DtoS(dDataBase) + "' AND "
	cQuery += "D_E_L_E_T_ = ' ' "
	nStatus := TCSQLEXEC(cQuery)
EndIf
Return .T.
