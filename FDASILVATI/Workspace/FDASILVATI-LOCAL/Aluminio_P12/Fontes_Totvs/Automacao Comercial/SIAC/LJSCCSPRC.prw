#INCLUDE "TOTVS.CH"
#INCLUDE "LJSCCSPRC.CH"

/* Todas as variaveis estaticas serao resetados quando o
usuario acessar novamente a rotina Atendimento(LOJA701) */

//Para evitar tentativas descenessarias, se o WS SIAC retornar um erro nao voltaremos acessa-lo
Static lRetWS

/* Para melhor performance, carregaremos os parametros do WS no
vetor estatico aParaWS, sendo assim, basta preenche-lo uma vez.
Estrutura aParamWS
[1][1] - empresa Protheus
[1][2] - filial Protheus
[1][3] - codigo da loja SIAC
[1][4] - IP:porta WS SIAC
[2][1] - usuario WS SIAC
[2][2] - senha do usuario WS Siac */
Static aParamWS	:= {}

/* Para melhor performance, cada categoria de cliente e produto retornado,
serao armazenados no vetor aCache, pois em uma nova consulta, primeiro
consultaremos esses dados, antes de acessar o Web Services SIAC.
[1]		- codigo do grupo de cliente
[2][x]	- vetor com produtos e precos promocionais
[2][x][1] - produto
[2][x][2] - preco promocional */
Static aCache := {}


//------------------------------------------------------------
/*/{Protheus.doc} LJSCCSPRC
Atraves do preco promocional que eh retornado pelo SIAC Store,
calcula a porcentagem de desconto que sera aplicado no item. 
@param	cProduto	codigo do produto
@param	cCliente	codigo do cliente
@param	cLoja		codigo da loja
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  nPercDesc	porcentagem de desconto
/*/
//------------------------------------------------------------
Function LjScCsPrc(cProduto, cCliente, cLoja)

Local nPosProd	:= 0	//posicao do produto corrente no array aObjDetPLU
Local nPrcTab	:= 0	//preco do produto, conforme a tabela de preco ativa
Local nPrcPromo	:= 0	//preco promocional retornado pelo SIAC
Local nPercDesc := 0	//percentual de desconto a ser retornado
Local cCodGrupo := 0	//codigo do grupo de cliente (categoria do cliente)
Local lValidado := .T.	//indica se o Cod Loja e CodGrpCli foram obtidos com sucesso
Local nPosCodGrp:= 0	//posicao no array aCache do Grupo de Cliente conforme Cliente e Loja
Local nPosPLU	:= 0	//posicao no array aCache do codigo do produto

Default cProduto:= ""
Default cCliente:= ""
Default cLoja	:= ""

LjSIACWrite(STR0001 + ProcName(0))	//"Executando o método/função: "

BEGIN SEQUENCE

	//se aParamWS estiver vazio E ocorrer um erro em seu preenchimento, abortamos a rotina
	If Empty(aParamWS)
		aParamWS := LjSCGetPWS()
		If Empty(aParamWS)
			LJSIACWrite(STR0006) //"Parâmetros não validados"
			BREAK
		EndIf
	EndIf
    
	cCodGrupo := GetGrpCli(cCliente, cLoja)
	If Empty(cCodGrupo) .OR. Val(cCodGrupo) > 9999	//9999 eh o valor maximo de um codigo de categoria
		LJSIACWrite(STR0016) //"Código do Grupo de Clientes vazio ou maior que 4 caracteres"
		BREAK
	EndIf

	//verificamos se o grupo de cliente existe no aCache
	nPosCodGrp := aScan( aCache, {|x| x[1] == cCodGrupo} )
	If nPosCodGrp == 0
		Aadd( aCache, {cCodGrupo, {}} )//adicionamos o grupo de cliente ao aCache	
		nPosCodGrp := Len(aCache)		//como o cache acabou de ser adicionado, sua posicao eh a ultima
	EndIf

	//se o produto ja existir no aCache, nao eh necessario consultar o SIAC
	nPosPLU := Ascan( aCache[nPosCodGrp][2], {|x| x[1] == cProduto} )

	If nPosPLU > 0
		LJSIACWrite(STR0003)	//"Produto presente na memória temporária, portanto não consultaremos o WS"
		nPrcPromo := aCache[nPosCodGrp][2][nPosPLU][2]
	Else
		//se lRetWS for FALSE, nao consultamos o WS novamente
		If ValType(lRetWS) == "U" .OR. lRetWS
			LJSIACWrite(STR0004)	//"Preparar para consultar Web Service"
			nPrcPromo := ScCsPrcWS(cCodGrupo, cProduto)
		Else		
			LJSIACWrite(STR0005)	//"Não consultaremos o WS, pois ele retornou um erro na última consulta"
			BREAK
		EndIf
	EndIf

RECOVER
	nPrcPromo := 0

END SEQUENCE

LjSIACWrite( STR0019 + cProduto )	//"Produto: "
LJSIACWrite( STR0020 + cValToChar(nPrcPromo) )	//"Preço Promocional = "

If nPrcPromo > 0 
 	//o preco promocional deve ser menor que o preco de tabela
	nPrcTab := LjGetB0Prv(cProduto, cTabPad)	//cTabPad eh estatica e eh criada no fonte LOJA701A
	
	LjSIACWrite( STR0023 + cTabPad )	//"Tabela de Preços (MV_TABPAD) = "
	LJSIACWrite( STR0024 + cValToChar(nPrcTab) )	//"Preço de Tabela = "
	
	If nPrcPromo < nPrcTab
		//calculamos a porcentagem de desconto
		nPercDesc := CalcPDesc( nPrcTab, nPrcPromo)

		//se o preco promocional foi retornado pelo WS, adicionamos ele no aCache
		If nPosPlu == 0
			Aadd( aCache[nPosCodGrp][2], {cProduto, nPrcPromo} )
		EndIf
	EndIf
EndIf

LjSIACWrite( STR0002 + ProcName(0) + CHR(10)+CHR(13) )	//"Fim da função: "

Return nPercDesc


//---------------------------------------------------------------------
/*/{Protheus.doc} ScCsPrcWS
Realiza a consulta de preco promocional no SIAC Store via Web Services.
@param	cCodGrupo	codigo do grupo de cliente
@param	cProduto	codigo do produto
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  nPrcPromo	preco promocional retornado pelo Web Services
/*/
//---------------------------------------------------------------------
Static Function ScCsPrcWS(cCodGrupo, cProduto)

Local oWS		:= Nil	//instancia do Web Service
Local oRet		:= Nil	//objeto que armazena o retorno do Web Service
Local nPrcPromo := 0	//preco promocional retornado do WS SIAC
Local nPosProd	:= 0	//posicao do produto corrente no array aObjDetPLU
Local cSvcError	:= ""	//variaveis para tratamento de erro de Web Service
Local cSoapFCode:= ""	//variaveis para tratamento de erro de Web Service
Local cSoapFDesc:= ""	//variaveis para tratamento de erro de Web Service
Local nI		:= 0	//contador
Local nCodigoRet:= 999	//codigo de retorno do WS SIAC
Local lCodRet	:= .F.	//indica se o codigo de retorno retornou algum status de erro

Default cCodGrupo	:= ""
Default cProduto	:= ""


WSDLSaveXML(.T.)  	// Ativa copia dos XMLs de envio e retorno entre os sistemas

//instanciamos o Web Service SIAC
oWS := WSConsultaProdutoServiceService():New()

//preenchemos os parametros
oWS:_URL := "http://" + aParamWS[1][4] + "/SiacStoreEJB/ConsultaProdutoServiceBean"	//IP:Porta Web Services SIAC
oWS:OWSCONSULTAPRODUTOREQUEST_1:CUSUARIO			:= aParamWS[2][1]					//Usuario Web Services SIAC
oWS:OWSCONSULTAPRODUTOREQUEST_1:CSENHA				:= aParamWS[2][2]					//Senha do Usuario Web Services SIAC
oWS:OWSCONSULTAPRODUTOREQUEST_1:NCODIGOLOJA			:= Val( aParamWS[1][3] )			//Codigo da Loja SIAC
oWS:OWSCONSULTAPRODUTOREQUEST_1:NCODIGOCATEGORIA	:= Val( cCodGrupo )					//Categoria do Cliente
Aadd( oWS:OWSCONSULTAPRODUTOREQUEST_1:NLISTACODIGOSPRODUTOS, Val(cProduto) )			//lista com os produtos a serem consultados

//se WS retornar False, o metodo nao sera mais executado nessa venda
MsgRun( STR0021, Nil, {|| lRetWS := oWS:CONSULTAPRODUTO()} )	//"Consultando preço promocional no SIAC" "

If lRetWS
	oRet := oWs:OWSRESULT

	//como consultaremos um produto por vez, os dados do produto sempre estarao na primeira posicao
	nCodigoRet := oRet:OWSLISTAPRODUTOS[1]:NCODIGORETORNO

	Do Case
		Case nCodigoRet == 0
			LJSIACWrite(STR0007)	//"0 - Consulta Realizada com Sucesso"
			lCodRet := .T.
		Case nCodigoRet == 1
			LJSIACWrite(STR0008)	//"1 - Produto não cadastrado"
		Case nCodigoRet == 2
			LJSIACWrite(STR0009)	//"2 - Produto Associado não cadastrado"
		Case nCodigoRet == -1
			LJSIACWrite(STR0010)	//"-1 - Erro SIAC Store"
		Case nCodigoRet == -2
			LJSIACWrite(STR0011)	//"-2 - Usuário ou Senha inválida"
		OtherWise
			LJSIACWrite(STR0012)	//"Erro não identificado pelo SIAC"
	EndCase
	
	If lCodRet
		nPrcPromo := oRet:OWSLISTAPRODUTOS[1]:OWSDETALHESPRODUTO:NPRECOPROMOCIONAL
	Else
		nPrcPromo := 0
	EndIf
Else
	//atribuimos o valor FALSE ao vetor estatico lRetWS
	lRetWS := .F.

	nPrcPromo := 0

	//Tratamento da ocorrencia do Web Services
	cSvcError	:= GetWSCError()	// Resumo do erro
	cSoapFCode 	:= GetWSCError(2)	// Soap Fault Code
	cSoapFDesc	:= GetWSCError(3)	// Soap Fault Description

	If !Empty(cSoapFCode)
		// Se FAULT_CODE preenchido, o problema tem relacao com a chamada do servico
		MsgStop(cSoapFDesc,cSoapFCode)
		LjSIACWrite( cSoapFCode + " - " + cSoapFDesc )
	Else
		// Caso contrario, a falha pode ser local ou interna
		MsgStop(cSvcError)
		LjSIACWrite(cSvcError)
	EndIf
EndIf


Return nPrcPromo


//----------------------------------------------------------
/*/{Protheus.doc} GetGrpCli
Obtem o codigo do Grupo de Cliente cadastrado para o cliente
@param	cCliente	codigo do cliente
@param	cLoja		codigo da loja
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  cCodGrupo	codigo do grupo de cliente
/*/
//----------------------------------------------------------
Static Function GetGrpCli(cCliente, cLoja)

Local cCodGrupo := ""			//Grupo de Cliente a ser retornado
Local aArea		:= GetArea()	//area corrente (Alias, Indice e Recno)

Default cCliente:= ""
Default cLoja	:= ""


DbSelectArea("SA1")
SA1->( DbSetOrder(1) )	//A1_FILIAL + A1_COD + A1_LOJA
If SA1->( MsSeek(xFilial("SA1") + cCliente + cLoja) )
	cCodGrupo := SA1->A1_GRPVEN
Else
	//Registro no log o Alias|IndexOrd|Index Key
	LjSIACWrite(STR0013 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SA1")+cCliente+cLoja) )	//"Chave do Índice: "
	LJSIACWrite(STR0014)	//"Registro Não Localizado"
EndIf	

RestArea(aArea)

LjSIACWrite(STR0018 + cCodGrupo)	//"Código do Grupo de Cliente: "

Return cCodGrupo


//----------------------------------------------------------------------
/*/{Protheus.doc} ScParamWS
Preenche o vetor estatico aParamWS que sera utilizado na execucao da WS
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  lRet	indica se houve algum problema no preenchimento do array
/*/
//----------------------------------------------------------------------
Static Function SCParamWS()

Local aDPLoja	:= {}	//contem as informacoes referente a tabela De/Para EmpFil x Loja
Local lRet		:= .T.
Local cMvUsrWS	:= SuperGetMV("MV_SCUSR",, "admin")
Local cMvPasWS	:= SuperGetMV("MV_SCPAS",, "admin")


//retorna os dados da tabela De/Para do
aDPLoja := LjGetDPLj()

If Empty(aDPLoja)
	LJSIACWrite(STR0015)	//"Há inconsistências na tabela DE/PARA EMPFIL X LOJA(SIAC)"
	lRet := .F.
Else
	//"setamos" o array estatico aParamWS	
	Aadd(aParamWS, aDPLoja)					//dados da tabela De/Para
	Aadd(aParamWS, {cMvUsrWS, cMvPasWS}	)	//dados de usuario e senha para autenticacao do WS SIAC

	LJSIACWrite( STR0017 + aDPLoja[3] )		//"Código da Loja SIAC: "
	LJSIACWrite( STR0022 + aDPLoja[4] )		//"IP:Porta Web Services SIAC: "
EndIf


Return lRet


//----------------------------------------
/*/{Protheus.doc} CalcPDesc
Calculamos o percentual de desconto
@param	 nPrcTab	preco de tabela ativa
@param	 nPrcPromo	preco promocional
@author  Vendas & CRM
@version P11.5
@since   23/03/2013
@return  nPercDesc	percentual de desconto
/*/
//----------------------------------------
Static Function CalcPDesc(nPrcTab, nPrcPromo)

Local nPercDesc	 := 0								//percentual de desconto
Local nTamLRDESC := TamSX3("LR_DESC")[2]			//tamanho de casas decimais do campo LR_DESC
Local cMvArrefat := SuperGetMV("MV_ARREFAT",,"S")	//indica se arredonda(S) ou trunca(N) o valor

Default nPrcTab		:= 0
Default nPrcPromo	:= 0


//obtemos a porcentagem que o preco promocional representa perante o preco tabelado
nPercDesc := (nPrcPromo * 100) / nPrcTab

If cMvArrefat == "S"
	nPercDesc := Round(nPercDesc, nTamLRDESC)
Else
	nPercDesc := NoRound(nPercDesc, nTamLRDESC)
EndIf

//obtemos a porcentagem de desconto que foi aplicada
nPercDesc := 100 - nPercDesc

LjSIACWrite( STR0025 + cValToChar(nPercDesc) )	//"Percentual de Desconto = "

Return nPercDesc
