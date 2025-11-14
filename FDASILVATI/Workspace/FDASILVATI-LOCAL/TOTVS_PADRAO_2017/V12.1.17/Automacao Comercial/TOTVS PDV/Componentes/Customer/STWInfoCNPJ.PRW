#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"  
#INCLUDE "STWInfoCNPJ.CH"
#INCLUDE "POSCSS.CH"

Static lInfCPF	   := .F. // Indica se a tela de CPF ja foi apresentada ao cliente.


//-------------------------------------------------------------------
/*/{Protheus.doc}STWInfoCNPJ 
Informar CNPJ do Cliente 
@param1   	ExpC1 - Codigo Cliente
@param2		ExpC2 - Loja do Cliente
@param3		ExpC3 - Nome do Cliente
@param4		ExpC4 - Endereco do Cliente
@param5		ExpL1 - Informa dados
@param6		ExpL2 - Informa Endereco
@author  	Varejo 
@version 	P11.8
@since   	13/06/2012
@return  	Nil
@obs     
@sample
/*/
//------------------------------------------------------------------- 
Function STWInfoCNPJ(lInfoCnpj,lTelaFimVnd,lObrigaLJ950)
Local lRet			:= .F.
Local cParCgc		:= SPACE(TamSX3("A1_CGC")[1])		// Variavel criada para enviar cgc 
Local oCliModel 	:= STDGCliModel()					// Model do Cliente	
Local lPrintCNPJ	:= .T.								// Indica se o CNPJ sera impresso na nota
Local cCliente  	:= oCliModel:GetValue("SA1MASTER","A1_COD")
Local cLojaCli  	:= oCliModel:GetValue("SA1MASTER","A1_LOJA")
Local cEndCli   	:= ""
Local cNomeCli  	:= ""
Local cDocCliSL1	:= ""
Local lInfoEnd		:= .T.
Local lCliPad		:= .F.

Default lInfoCnpj	:= .F. //Opção do menu "Informar CNPJ/CPF"
Default lTelaFimVnd	:= .F.
Default lObrigaLJ950:= .F.

/* Caso a venda tenha sido recuperada, significa que o CPF/CNPJ ja foi fornecido anteriormente. */
If STBIsRecovered()
	lInfCPF := .T.
ElseIf lInfoCnpj
	lInfCPF := !STWValInfCPF()
EndIf

If !lInfCPF .Or. IsInCallStack('STWNxtTelaIt') 
	If  !STBIsPaf()
		lPrintCNPJ	:= LJAnalisaLeg(30)[1] .Or. lObrigaLJ950	//Verificar se é São Paulo?		
		lInfoEnd	:= LJAnalisaLeg(58)[1]	//RS Informa o Endereço?
	Else
		lPrintCNPJ := .T.
		lInfoEnd := .T.
	EndIf
	
	If lPrintCNPJ
		lRet := .T.
		
		lCliPad := (Alltrim(cCliente) == Alltrim(SuperGetMV("MV_CLIPAD"))) .AND. (Alltrim(cLojaCli) == Alltrim(SuperGetMV("MV_LOJAPAD")))
		
		If lCliPad		
			//Executa a tela para perguntar o CGC
			cNomeCli := SPACE(TamSX3("A1_NOME")[1])
			cEndCli  := SPACE(TamSX3("A1_END")[1])
		Else
			//Executa a tela para perguntar o CGC
			If lInfoEnd
				cNomeCli 	:= IF(Empty(oCliModel:GetValue("SA1MASTER","A1_NOME"))  	,SPACE(TamSX3("A1_NOME")[1])   	,;
									AllTrim(oCliModel:GetValue("SA1MASTER","A1_NOME")))
				cEndCli  	:= IF(Empty(oCliModel:GetValue("SA1MASTER","A1_END"))		,SPACE(TamSX3("A1_END")[1]) 	,;
									AllTrim(oCliModel:GetValue("SA1MASTER","A1_END")))
			EndIf
		EndIf
	 
		//Caso jah tenha digitado ou cliente cadastrado, mostro o mesmo CPF para não ter que digitar novamente
		cDocCliSL1 := STDGPBasket("SL1","L1_CGCCLI")
		If !Empty(AllTrim(cDocCliSL1))
			cParCgc		:= cDocCliSL1
		Else
			If lCliPad
				cParCgc		:= Nil
			Else
				cParCgc		:= IF(Empty(oCliModel:GetValue("SA1MASTER","A1_CGC"))	,SPACE(TamSX3("A1_CGC")[1])    ,;
								oCliModel:GetValue("SA1MASTER","A1_CGC") )
			EndIf
		EndIf

		STIInfoCNPJ(cParCgc,cNomeCli, cEndCli, lInfoEnd,lTelaFimVnd)
	Else
		//Configura a variável do CNPJ
		STI7InfCPF(.T.)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} STI7InfCPF
Controla o valor da variavel static lInfCPF, que indica se a tela de CPF ja foi solicitada.

@param1   	lSet			.T. 
@author  	Vendas & CRM
@version 	P12
@since   	30/03/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STI7InfCPF(lSet)
DEFAULT lSet := .F.

lInfCPF := lSet

If !lSet					//Na reinicialização, eu deixo em branco o CPF,nome,endereço digitado
	STD7CPFOverReceipt("","","")
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} STIGInfCPF
Retorna o valor da variavel static lInfCPF, que indica se a tela de CPF ja foi solicitada.

@author  	Vendas & CRM
@version 	P12
@since   	30/03/2012
@return  	lInfCPF - Indica se a tela de CPF ja foi solicitada
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIGInfCPF()
Return lInfCPF

//-------------------------------------------------------------------
/*{Protheus.doc} STWValInfCPF
Verifica se a venda foi inicada e o cupom ja foi aberto, pois 
não poderá ser informado CPF com cupom em andamento.

@author  	Vendas & CRM
@version 	P11
@since   	06/07/2015
@return  	lRet - Indica se poderá (.T.) ser informado o CPF.
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWValInfCPF()
Local lRet		:= .T.			//Retorno da função
Local oTotal	:= STFGetTot()	//Total da venda
Local lEmitNFCe	:= STBGetNFCE() //Valida se é NFC-e
Local nLjInfDocCli:= IIF(ExistFunc("LjInfDocCli"), LjInfDocCli(), 1)

If nLjInfDocCli <= 1 .And. !lEmitNFCe .And. oTotal:GetValue( "L1_VLRTOT" ) > 0
	STFMessage(ProcName(), "STOP", STR0012) //"Não é possível informar o CPF, pois o cupom fiscal já foi aberto."
	STFShowMessage( ProcName() )
	lRet := .F.
EndIf

Return lRet
