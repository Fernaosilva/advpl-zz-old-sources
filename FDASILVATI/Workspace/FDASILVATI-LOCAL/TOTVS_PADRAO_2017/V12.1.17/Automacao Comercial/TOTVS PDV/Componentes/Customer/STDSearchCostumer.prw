#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "STPOS.CH"


Static oModelCli := Nil
Static oStructSA1	:= Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} STDSearchCostumer
Componente responsavel pelo processamento dos dados informados pelo usuario, 
com o objetivo de buscar e selecionar um cliente.
Este componente eh inteiramente processado dentro do Back-Office.
@param   	cKey			- Chave para busca no Back-Office
@param   	nKeyType		- Identifica se a busca sera feita considerando:
@param   	nKeyType[1]	- Nome do cliente
@param   	nKeyType[2]	- Codigo do cliente + codigo da loja do cliente
@param   	nKeyType[3]	- CPF
@param   	nKeyType[4]	- Cartao Private Label (Exclusivo para integracao com SIGACRD)
@author  	Varejo
@version 	P11.8
@since   	26/09/2012
@return		aRet			- Array com os dados do cliente, respeitando a seguinte estrutura:		  
@return  		aRet[x]    	- Numero de clientes encontrados
@return  		aRet[x][1] 	- Codigo do Cliente
@return  		aRet[x][2] 	- Codigo da Loja do Cliente
@return  		aRet[x][3] 	- Nome do cliente
@return	  	aRet[x][4] 	- Recno do Registro do Cliente
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDSearchCostumer( cKey , nKeyType , aCampos , lOffline )

Local aArea	  		:= GetArea()				// Guarda area
Local aRet		  	:= {}						// Array de retorno
Local cChaveSA1 		:= ""						// Chave busca SA1
Local cChaveBusca	:= "" 						// Chave busca
Local cCliente  		:= ""						// Cliente
Local cLojaCli  		:= ""						// Loja do cliente
Local cSA1Temp		:= GetNextAlias()			// Alisas temp
Local cOrderBy		:= ""						// Order para realizar busca
Local cQuery			:= ""						// Query
Local cKey2			:= "%"+AllTrim(cKey)	// Query2
Local nOrdemSA1   	:= 0						// Oredem do SA1
Local nRecnoSA1   	:= 0						// Recno do SA1
Local nY          	:= 0						// Contador
Local nX          	:= 1						// Contador
Local lContinua 		:= .F.						// Controle processo
Local lTabAI0		:= .F.							//Busca campos da tabela AI0
Local aCamposAI0	:= {}							//Campos da Tabela AI0
Local cCampos		:= ""


Default cKey 		:= ""
Default nKeyType 	:= 0
Default lOffline 	:= .F.
Default aCampos  	:= {}

ParamType 0 var  cKey 			As Character	Default ""				
ParamType 1 var  nKeyType		As Numeric		Default 0
ParamType 2 var  aCampos      As Array		Default {}
ParamType 3 var  lOffline		As Logical		Default .F.

If nKeyType <> 1
	For nX := 1 to Len(aCampos)
		If nX <= Len(aCampos) .AND. "AI0_" $ aCampos[nX]
			aAdd(aCamposAI0, aCampos[nX])
			aDel(aCampos, nX)
			aSize(aCampos, len(aCampos)-1)
		EndIf	
	Next	
	lTabAI0 :=  Len(aCamposAI0) > 0
Else
	For nX := 1 to Len(aCampos)
		cCampos += aCampos[nX] + ","
	Next	
	cCampos := Left(cCampos, 1, Left(cCampos)-1)
EndIf

If nKeyType == 1 // Nome do Cliente
	
	If !lOffline
	
		/*   
			O sinal de porcentagem "%" indica para o banco de dados que somente sera feita pesquisa 
			para os clientes com o nome que comecam com a string digitada. Portanto, ele eh concatenado
			ao cKey
		*/
		
		cKey += "%"
		BeginSql alias cSA1TEMP
			
			SELECT 	cCampos //	TO DO: A1_FILIAL, A1_COD, A1_LOJA, A1_NOME, R_E_C_N_O_
			
			FROM %table:SA1% SA1 
			LEFT JOIN %table:AI0% AI0 ON (SA1.A1_COD = AI0.AI0_CODCLI AND SA1.A1_LOJA = AI0.AI0_LOJA) 
			WHERE  	AI0_FILIAL = %xfilial:AI0% 	AND
					AI0.%notDel%  AND
					A1_FILIAL = %xfilial:SA1% 	AND
					A1_NOME LIKE %exp:cKey% OR A1_NREDUZ LIKE %exp:cKey% AND //OR  
					//TO DO:  A1_NOME LIKE %exp:cKey2% OR A1_NREDUZ LIKE %exp:cKey2%) AND
					SA1.%notDel%            
			ORDER BY %ORDER:SA1,2%
			
		EndSql
		
		DbSelectArea((cSA1TEMP)) 
		(cSA1TEMP)->(DbGoTop())
		
		While (cSA1TEMP)->(!EOF())
			aAdd(aRet,{})
			For nY := 1 To Len(aCampos)
				aAdd(aRet[nX], &((cSA1TEMP)->(aCampos[nY])))
			Next nY
			
			nX++
			//TO DO: Aadd(aRet,{(cSA1TEMP)->A1_COD,(cSA1TEMP)->A1_LOJA,(cSA1TEMP)->A1_NOME,(cSA1TEMP)->R_E_C_N_O_})	
			(cSA1TEMP)->(DbSkip())
		End
	EndIf

ElseIf nKeyType == 2 //TO DO: 	Codigo + loja do cliente
	DbSelectArea( "SA1" )
	nOrdemSA1 := 1
	DbSetOrder( nOrdemSA1 ) //TO DO:  Filial + Codigo Cliente + Loja
	DbGoTop()
	cChaveSA1 	:= "SA1->A1_COD + SA1->A1_LOJA"
	If DbSeek( xFilial("SA1") + cKey )
		lContinua  := .T.
		cChaveBusca:= cKey
	Endif	

ElseIf nKeyType == 3 // CPF

	// Pesquisa o cliente (SA1) direto pelo CPF. Varre todos os registros do SA1 com o   
	// mesmo CPF para garantir que nao ha' 2 ou mais registros com o mesmo CPF o que     
	// poderia ocasionar falha na pesquisa quando se deseja consultar o 2o registro.     
	DbSelectArea( "SA1" )
	nOrdemSA1 := 3
	DbSetOrder( nOrdemSA1 ) // Filial + CGC
	DbGoTop()
	
	cChaveSA1 	:= "SA1->A1_CGC"
	If DbSeek( xFilial("SA1") + cKey )
		If SA1->A1_MSBLQL <> "1" 
			lContinua  := .T.
			cChaveBusca:= cKey
		EndIf 
	Endif
ElseIf nKeyType == 4 .AND. CrdxInt() // Cartao Private Label

// TO DO: Avaliar como este trecho sera implementado.

	
	//Posiciona o cartao no MA6 para depois pesquisar o cliente no SA1 
	DbSelectArea("MA6")
	DbSetOrder( 1 )	//MA6_FILIAL+MA6_NUM+MA6_CODCLI+MA6_LOJA
	If DbSeek( xFilial("MA6") + cKey )
		lContinua := .T.

		//Veriricar se o cartao e' de um DEPENDENTE
		If !Empty(MA6_CODDEP) // significa que e' um cartao de DEPENDENTE
			DbSelectArea("MAC")
			DbSetOrder(1)//MAC_FILIAL+MAC_CODDEP+MAC_CODCLI+MAC_LOJA
			If DbSeek(xFilial("MAC") + MA6->MA6_CODDEP)
				//aRet[5][1] := MAC->MAC_CODDEP TO DO: 
				//aRet[5][2] := MAC->MAC_DEPNOM TO DO: 
			Endif
		Endif
		
		DbSelectArea("SA1")
		nOrdemSA1 := 1
		DbSetOrder( nOrdemSA1 )
		cChaveSA1 	:= "SA1->A1_COD + SA1->A1_LOJA"
		cChaveBusca := MA6->MA6_CODCLI + MA6->MA6_LOJA
		If !DbSeek( xFilial("SA1") + cChaveBusca )
			//TO DO: aRet := { 1, STR0004, STR0007 + cCPF + STR0003, {}, {"",""} } //"O cliente de CPF: "###" nao foi encontrado na base de dados."
			lContinua := .F.
		Endif
	Endif
EndIf

If Empty(cChaveBusca)
	lContinua := .F.
EndIf

// Quando nKeyType == 1, este bloco nao eh executado, pois aRet ja foi devidamente preenchido.
If lContinua 
	
	If lTabAI0
		AI0->(DbSetOrder(1)) //AI0_FILIAL + AI0_CODCLI + AI0_LOJA
	EndIf
	
	DbSelectArea( "SA1" )
	nRecnoSA1 := SA1->(Recno()) //Guarda o recno do cliente posicionado na SA1
			
	DbSetOrder( nOrdemSA1 )
	
	nX := 1

	//Faz o laco no SA1 para identificar mais de 1 ocorrencia do mesmo registro 
	//como o caso de 2 clientes com o mesmo CPF
	While SA1->( !Eof() ) .AND. ( AllTrim(( xFilial("SA1") + cChaveBusca )) == AllTrim((&( "SA1->A1_FILIAL + " + cChaveSA1 ))))
		
		aAdd( aRet, {} )	
		
		// Os campos pertencentes ao Grid da seleção de clientes sao preenchidos para apresenta-los na tela.
		For nY := 1 To Len(aCampos)
			aAdd( aRet[nX], &("SA1->"+aCampos[nY]) )	
		Next nY 
		
		If lTabAI0 
			If AI0->(DbSeek( xFilial("AI0") + SA1->A1_COD + SA1->A1_LOJA))
				For nY := 1 To Len(aCamposAI0)
					aAdd( aRet[nX], &("AI0->"+aCamposAI0[nY]) )	
				Next nY 
			Else
				For nY := 1 To Len(aCamposAI0)
					aAdd( aRet[nX],CriaVar(aCamposAI0[nY], .F.) )
				Next nY 
			EndIf			
		EndIf
		
		nX++	
			
		SA1->(DbSkip())
	End
	
	SA1->( dbGoTo(nRecnoSA1) ) //Retorna a posicionar no recno do cliente encontrado
EndIf

RestArea(aArea)

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STDCustomerData
Cria estrutura de dados do Model de clientes, sem suas validacoes.
@param  cKey		 	Chave de Pesquisa. Contém Filial, Cliente e Loja.
@param  lOffline	Pesquisa offiline 
@author  Varejo
@version P11.8
@since   19/09/2012
@return  xRet - Retorna estrutura de dados do Model
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDCustomerData( cKey , lOffline )

Local aArea	 	:= GetArea()					// Guarda area
Local oStruct 	:= 	Nil							// Estrutura 
Local xRet 		:= 	IIF(lOffline,Nil,{})		// Se a busca for offline, sera retornado um model. Caso contrario, sera retornado um array
Local aCampos		:= {}							// Array de campos
Local nX			:= 0							// Contador

Default cKey		 	:= ""
Default lOffline		:= .F.		

	
ParamType 0 Var cKey 		AS Character	Default ""
ParamType 1 var lOffline	As Logical		Default 	.F.

/*/
	Monta estrutura de tabela de clientes
/*/
oStruct := NoVldStruct()

aCampos := oStruct:GetFields() 

If lOffline
	/*/
		Instacia Objeto
	/*/
	xRet 	:= 	MPFormModel():New( 'SA1', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	
	xRet:AddFields("SA1MASTER",/*cOwner*/,oStruct)
	xRet:SetDescription("Customers")
	xRet:SetOperation(3)
	xRet:DeActivate()
	xRet:Activate()
EndIf


/* 
	Preenche o Modelo de dados do cliente com as informacoes da tabela SA1
*/

DbSelectArea("SA1")
DbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA	
If 	DbSeek	( cKey )
	For nX := 1 to Len(aCampos)
		If lOffline
			xRet:SetValue('SA1MASTER', aCampos[nX][MODEL_FIELD_IDFIELD], &("SA1->"+aCampos[nX][MODEL_FIELD_IDFIELD]))				
		Else
			AAdd(xRet,{aCampos[nX][MODEL_FIELD_IDFIELD],&("SA1->"+aCampos[nX][MODEL_FIELD_IDFIELD])})
		EndIf	
	Next nX
EndIf

If lOffline
	
	If ValType(oModelCli) == 'O'
		oModelCli:DeActivate()
		oModelCli := Nil
	EndIf
	
	oModelCli := xRet
EndIf

RestArea(aArea)

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} NoVldStruct
Cria estrutura do Model de clientes, sem suas validacoes.
@param   
@author  Varejo
@version P11.8
@since   19/09/2012
@return  oStruct - retorna estrutura do Model 
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function NoVldStruct() 

Local aArea	 	:= Nil
Local cAlias	:= "SA1"							// Alias que criara estrutura													
Local nCount	:= 0
Local cX2Unico  := "A1_FILIAL+A1_COD+A1_LOJA" //X2_UNICO da tabela SA1

If ValType(oStructSA1) = 'O'
	oStructSA1:Deactivate()
	oStructSA1:Activate()
Else

	oStructSA1 	:= FWFormModelStruct():New()	// Estrutura

	aArea := GetArea()	// Guarda area
	//Carrega informacoes da Tabela
	SX2->( DbSetOrder( 1 ) )
	SX2->( DbSeek( cAlias ) )
			
	If ExistFunc('FWX2Unico') 
		cX2Unico := FWX2Unico(cAlias) 
	EndIf

	oStructSA1:AddTable( 							;
				FWX2CHAVE()                			, 	;  	// [01] Alias da tabela
				StrTokArr( cX2Unico, '+' ) 			, 	;  	// [02] Array com os campos que correspondem a primary key
				FWX2Nome(cAlias) 					)		// [03] Descrição da tabela


	//Carrega informacoes de campos
	DbSelectArea("SX3")
	SX3->(DbSetOrder(1))
	SX3->(DbSeek(cAlias))
	
	While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cAlias
	
	  	nCount++
	  	If nCount > 1000
	  		Conout('NoVldStruct - Count>1000',nCount)
	  	EndIf
	
		If Upper(AllTrim(SX3->X3_TIPO)) <> "M" .AND. SX3->X3_CONTEXT <> 'V'
		  	oStructSA1:AddField(                                   		;
	                     AllTrim( X3Titulo()  )        			,	; 	// [01] Titulo do campo
	                     AllTrim( X3Descric() )         			,	; 	// [02] ToolTip do campo
	                     AllTrim( SX3->X3_CAMPO )         		,	; 	// [03] Id do Field
	                     SX3->X3_TIPO                  			,	; 	// [04] Tipo do campo
	                     SX3->X3_TAMANHO               			,	; 	// [05] Tamanho do campo
	                     SX3->X3_DECIMAL                			,	; 	// [06] Decimal do campo
	                     Nil                         				,	; 	// [07] Code-block de validacaoo do campo
	                     Nil                          				,	; 	// [08] Code-block de validacaoo When do campo
	                     StrTokArr( AllTrim( X3CBox() ),';')	, 	; 	// [09] Lista de valores permitido do campo
	                     Nil 										,	; 	// [10] Indica se o campo tem preenchimento obrigatorio
	                     Nil                         				, 	; 	// [11] Code-block de inicializacao do campo
	                     NIL                            			, 	; 	// [12] Indica se trata-se de um campo chave
	                     NIL                            			, 	; 	// [13] Indica se o campo pode receber valor em uma operacao de update.
	                     ( SX3->X3_CONTEXT == 'V' )     			)      	// [14] Indica se o campo e virtual
		EndIf    
		 
		SX3->(DbSkip()) 
	End
	
	RestArea(aArea)
EndIf
	
Return oStructSA1


//-------------------------------------------------------------------
/*/ {Protheus.doc} STDGCliModel
Funcao que retorna o Model do cliente preenchido.

@author Varejo
@since 16/10/2012
@version 11.8
@return oModelCli - Model do Cliente
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STDGCliModel()
Return oModelCli


//-------------------------------------------------------------------
/*/ {Protheus.doc} STDFilPBCustomerData
Funcao que retorna o Model do cliente preenchido.
@param  cCliente	Cliente
@param  cLoja			Loja 
@author Varejo
@since 16/10/2012
@version 11.8
@return Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDFilPBCustomerData( cCliente , cLoja )

Default cCliente		:= ""
Default cLoja		:= "" 

ParamType 0 Var cCliente 		AS Character	Default ""
ParamType 1 var cLoja			As Character	Default ""

STDSPBasket("SL1","L1_CLIENTE"	,oModelCli:GetValue("SA1MASTER","A1_COD"))
STDSPBasket("SL1","L1_LOJA"		,oModelCli:GetValue("SA1MASTER","A1_LOJA"))
STDSPBasket("SL1","L1_TIPOCLI"	,oModelCli:GetValue("SA1MASTER","A1_TIPO")) 

Return Nil 


//-------------------------------------------------------------------
/*/ {Protheus.doc} STDFilPBCustomerData
Funcao que retorna o Model do cliente preenchido.
@param aDados - array de dados do cliente
@author Varejo
@since 16/10/2012
@version 11.8
@return oModel - Model do cliente
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STDFilCliData( aDados )

Local oStruct 		:= 	Nil			// Estrutura 
Local oModel 			:= 	Nil			// Model do Cliente
Local nX				:= 0			// Contador

Default aDados		 	:= {}	
	
ParamType 0 Var aDados AS Array	Default {}

/*/
	Monta estrutura de tabela de clientes
/*/
oStruct := NoVldStruct()

/*/
	Instacia Objeto
/*/
oModel 	:= 	MPFormModel():New( 'SA1', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

oModel:AddFields("SA1MASTER",/*cOwner*/,oStruct)
oModel:SetDescription("Customers")
oModel:SetOperation(3)
oModel:Activate()

For nX := 1 to Len(aDados)
	oModel:LoadValue('SA1MASTER', aDados[nX][FIELD_NAME], aDados[nX][FIELD_VALUE])		
Next nX 

oModelCli := oModel

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} STDFindCust()
Pesquisa o cliente em especifico

@param
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  aRet
@obs
@sample
/*/
//-------------------------------------------------------------------
Function STDFindCust()

Local aRet 		:= {}
Local cCustomer	:= STDGPBasket("SL1","L1_CLIENTE")
Local cLoja	 	:= STDGPBasket("SL1","L1_LOJA")

SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial('SA1')+cCustomer+cLoja))
If SA1->(!EOF())

	Aadd(aRet,SA1->A1_NOME)
	Aadd(aRet,SA1->A1_CGC)

EndIf 

Return aRet

//-------------------------------------------------------------------
/*{Protheus.doc} STDCliRecCGC()
Retorna o Recno do cliente pela busca por CGC

@param	  cCGC  recebe CPF ou CNPJ
@author  Varejo
@version P11.80
@since   26/01/2015
@return  nRecno Recno da busca
@obs
@sample
*/
//-------------------------------------------------------------------
Function STDCliRecCGC(cCGC)

Local aArea	 := GetArea()// Guarda area
Local nRecno := 0 //Recno

Default cCGC := ""

DbSelectArea("SA1")
SA1->(DbSetOrder(3))	//FILIAL + CGC	
If DbSeek(xFilial("SA1")+AllTrim(cCGC))
	nRecno := SA1->(Recno())
EndIf

RestArea(aArea)
		
Return nRecno

//-------------------------------------------------------------------
/*{Protheus.doc} STDVerfCadCli()
Verificar cadastrdo do cliente 
@param	  cKey  COD + LOJA 
@version P11.80
@since   19/02/2015
@return  lRet 
*/
//-------------------------------------------------------------------
Function STDVerfCadCli(cKey) 

Local aArea	 := GetArea()// Guarda area
Local lRet 	 := .F.

Default cKey 	 := ""

DbSelectArea("SA1")
DbSetOrder(1) //FILIAL + COD + LOJA

If DbSeek( xFilial("SA1") + cKey )
	lRet := .T.
Else
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet
