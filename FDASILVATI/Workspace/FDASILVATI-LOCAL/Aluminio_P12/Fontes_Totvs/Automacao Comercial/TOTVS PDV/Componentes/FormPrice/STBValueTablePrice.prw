#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//--------------------------------------------------------
/*/{Protheus.doc} ValueTablePrice
Retorna o preco do item conforme esta na tabela, considerando quando retornar
o maior ou menor preco conforme o parametro MV_LJRETVL
@param cItemCode	Codigo do item
@param cCustomer	cliente
@param cFil			Filial
@param cStore		Loja
@param nMoeda		Moeda
@author  	Varejo
@version 	P11.8
@since   	30/03/2012
@return  	nReturnPrice   Preco
@obs     
@sample
/*/
//--------------------------------------------------------
Function STBValTbPr( cItemCode, cCustomer, cFil, cStore	,nMoeda , nQtde)

Local nX 				:= 0										//Variavel para o laco For
Local nRet			:= 	0										//Verifica se foi retornado o valor do item
Local aValues			:= {}										//Armazena temporariamente os valores do item
Local aArea			:= GetArea()								//Salva a area
Local oModel			:= STDGetData()					//Retorna o model
Local oRecords		:= oModel:GetModel("GridStr")			//Retorna os registros do grid
Local nReturnPrice	:= 0										//Retorna o resultado da funcao
Local cTabPad			:= Pad(SuperGetMv("MV_TABPAD"),TamSx3("DA0_CODTAB")[1])			// Parametro da tabela de preco padrao	
Local lCenVen			:= SuperGetMv("MV_LJCNVDA")				//Cenario de vendas
Local aTabsPrecos		:= {}
Local nPos		:=0
Local cParam := STBParam()[1] //Retorna o valor dos parametros para preco e se Retorna preco maior ou menor

Default cItemCode	:= ""
Default cCustomer	:= ""
Default cFil			:= ""
Default cStore		:= ""
Default nMoeda		:= 0
Default nQtde			:= 1


ParamType 0 Var 	cItemCode 	As Character	Default 	""
ParamType 1 Var 	cCustomer 	As Character	Default 	""
ParamType 2 Var 	cFil 		As Character	Default 	""
ParamType 3 Var 	cStore 	As Character	Default 	""
ParamType 4 Var 	nMoeda 	As Numeric		Default 	0
ParamType 5 Var	nQtde		As Numeric		Default	1

If lCenVen .And. FindFunction("STDTabsPre")
	
	aTabsPrecos := STDTabsPre(cItemCode) 
	
	For nX := 1 To Len(aTabsPrecos)
		
		//cTabPad := Pad(/*cTabPad  ,TamSx3("DA0_CODTAB")[1])
		nRet := MaTabPrVen(/*cTabPada */aTabsPrecos[nX]		,		cItemCode	,	nQtde				,	cCustomer		,; 
								cStore			,  		nMoeda		, 	/*dDataVld*/	,	/*nTipo*/		,;
								/*lExec*/		)

		If nRet > 0
			aAdd( aValues,{aTabsPrecos[nX] ,nRet} )
		EndIf
	Next nX
	CoNout('Cenario de vendas ativo, tabela de preco: ' + AllTrim(cTabPad))
Else
	//Apos verificar a variavel estatica, analisa se existe mais de 
	//uma tabela de preco ativa. Agora, verifica no MaTabPrVen      
	//se existe preco para esse produto 					              
	For nX := 1 To oRecords:LenGth()
		oRecords:GoLine(nX)
		nRet := MaTabPrVen(	oRecords:GetValue("DA0_CODTAB")	,		cItemCode	,	nQtde			,	cCustomer		,; 
								cStore								,  		nMoeda		, 	/*dDataVld*/	,	/*nTipo*/		,;
								/*lExec*/							)
		
		//Armazena no array aValores os possiveis valores para ser 
		//praticado para um produto. Esse array sera utilizado para
		//avaliar, caso o produto pertenca a mais de uma tabela de 
		//preco, para saber qual sera praticada.                   
		If nRet > 0
			aAdd( aValues,{ oRecords:GetValue("DA0_CODTAB")	,nRet} )
		EndIf
	Next nX
EndIf

//Sendo o aValores maior que um, significa que existe mais de 
//um preco possivel para um unico produto na venda           

If Len(aValues) > 0
	
	//Retornando os valores, ordena do menor para o maior para 
	//ser tomada a decisao posteriormente                     
	
	ASort(aValues,,,{|x,y| x[2]< y[2]})
	//Verifica o parametro MV_LJRETVL 
  	If cParam == "1" //utilizara o menor preco encontrado
  		nReturnPrice := aValues[1][2]
  	ElseIf cParam == "2" //utilizara o maior valor encontrado
		nReturnPrice := aValues[Len(aValues)][2]	
	elseIf cParam == "3" //utilizará a tbl de preço infoRmada no parÂmetro "MV_TABPAD"
		nPos := Ascan(aValues,{|x| x[1]== cTabPad})
		If ( nPos <> 0 )
			nReturnPrice := aValues[nPos,2]	
		EndIf	  		
  	EndIf  		 
EndIf			
	
RestArea(aArea)
	
Return nReturnPrice


//--------------------------------------------------------
/*/{Protheus.doc} STBParam
Retorna o valor dos parametros para preco do SB0 e se Retorna preco maior ou menor

@param   	Nil
@author  	Varejo
@version 	P11.8
@since   	30/03/2012
@return  	cMvLjRetVl -  Informa se retorna o maior ou menor preco 
@return  	lLjCnVB0 - Retorna preço da SB0 na ausencia do preço do Produto
@obs     
@sample
/*/
//--------------------------------------------------------

Function STBParam()

Local cMvLjRetVl 	:= SuperGetMv("MV_LJRETVL",,"1")											//Parametro que verifica se deve retornar o maior ou menor preco
Local lLjCnVB0	:= SuperGetMv("MV_LJCNVB0",,.F.)											//Retorna preço da SB0 na ausência do preço do Produto na DA0 e DA1

Return ({cMvLjRetVl, lLjCnVB0})




