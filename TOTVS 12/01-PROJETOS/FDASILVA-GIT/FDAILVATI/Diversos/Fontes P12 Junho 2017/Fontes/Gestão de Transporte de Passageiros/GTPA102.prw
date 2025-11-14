#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'GTPA102.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA102
Browse da Tabela GI8

@sample		GTPA102()

@author		Hilton T. Brandão - Consultir
@since		01/04/2014
@version	P12
/*/
//-------------------------------------------------------------------
Function GTPA102()

Local oBrowse

Private cCadastro	:= STR0001 		//Numeração e Movimento de Bilhetes
Private aRotina	:= MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GI8')
oBrowse:SetDescription(cCadastro)
oBrowse:Activate()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@sample		ModelDef()

@return		oModel 		Objeto do Model

@author		Hilton T. Brandão - Consultir
@since		01/04/2014
@version	P12

/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local aAuxGat 	:= {}
Local oStru	:= FWFormStruct(1,'GI8') 
Local oModel	:= Nil
Local cIni		:= ''

oModel := MPFormModel():New('GTPA102',,{|| fVldMod(oModel)},{|oModel| fGravaArq(oModel)})


aAuxGat := FWStruTrigger("GI8_AGENCI","GI8_NAGENC",'Posicione("GI6",1,xFilial("GI6")+M->GI8_AGENCI,"GI6_DESCRI")',.F.,,,) 
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4]) 	// Gatilho para atualizar a descrição da agencia

aAuxGat := FWStruTrigger("GI8_TPDOC","GI8_DOCUME",'Posicione("GI7",1,xFilial("GI7")+M->GI8_TPDOC,"GI7_DESCRI")',.F.,,,) 
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4]) 	// Gatilho para atualizar a descrição do tipo de documento

aAuxGat := FWStruTrigger("GI8_NUMINI","GI8_QUANT","VAL(M->GI8_NUMFIM)-VAL(M->GI8_NUMINI)+1",.F.,,,) 
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])	// Gatilhos para atualizar a quantidade de bilhetes
aAuxGat := FWStruTrigger("GI8_NUMFIM","GI8_QUANT","VAL(M->GI8_NUMFIM)-VAL(M->GI8_NUMINI)+1",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4]) 

aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_AGENCI","",.F.,,,)  	// Gatilhos para limpar campos ao mudar o tipo da operação
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])
aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_NAGENC","",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])
aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_NUMINI","",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])
aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_NUMFIM","",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])
aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_QUANT","",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])
aAuxGat := FWStruTrigger("GI8_TPMOV","GI8_TOTAL","",.F.,,,)
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])

aAuxGat := FWStruTrigger("GI8_SERIE","GI8_TOTAL","TP102SX7(M->GI8_SERIE,M->GI8_TPMOV)",.F.,,,) 
oStru:AddTrigger(aAuxGat[1],aAuxGat[2],aAuxGat[3],aAuxGat[4])	// Gatilhos para atualizar o Total da Faixa disponivel

oModel:AddFields('GI8MASTER',/*cOwner*/,oStru)
oModel:SetPrimaryKey({"GI8_FILIAL","GI8_DATA"})
oModel:SetDescription(cCadastro) 

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface 

@sample		ViewDef()

@return		oView		Retorna objeto da interface

@author		Hilton T. Brandão - Consultir
@since		01/04/2014
@version	P12

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:= FWLoadModel('GTPA102')
Local oStru	:= FWFormStruct(2,'GI8')
Local oView
Local bSetF4	:= { || fFaixasF4(oModel,oView) }

SetKey( VK_F4 , bSetF4 )

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW',oStru,'GI8MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW','TELA')

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do Menu

@sample		MenuDef()

@return		aRotina   Array contendo as opções do Menu

@author		Hilton T. Brandão - Consultir
@since		01/04/2014
@version	P12

/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.GTPA102' OPERATION 2 ACCESS 0 // #Visualizar
ADD OPTION aRotina TITLE STR0003	ACTION 'VIEWDEF.GTPA102' OPERATION 3 ACCESS 0 // #Incluir
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.GTPA102' OPERATION 5 ACCESS 0 // #Estornar

Return aRotina


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fVldMod(oModel)
Validação do Modelo
      
@sample		fVldMod(oModel)   
      
@param 		oModel  Modelo 

@return		lRet - Lógico para validação do modelo

@author 	Hilton Tessari Brandão - Consultir
@since 		06/03/2014
@version 	P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fVldMod(oModel)

Local lRet 	 	:= .T.
Local aArea		:= GetArea()
Local cMov			:= oModel:GetValue('GI8MASTER','GI8_TPMOV')
Local cCodMtrz 	:= Space(TamSX3("GII_AGENCI")[1])
Local cAgencia		:= oModel:GetValue('GI8MASTER','GI8_AGENCI')
Local cSerie  		:= oModel:GetValue('GI8MASTER','GI8_SERIE')
Local cNumIni 		:= StrZero(Val(oModel:GetValue('GI8MASTER','GI8_NUMINI')),6)
Local cNumFim 		:= StrZero(Val(oModel:GetValue('GI8MASTER','GI8_NUMFIM')),6)
Local dData   		:= oModel:GetValue('GI8MASTER','GI8_DATA')
Local cHora   		:= oModel:GetValue('GI8MASTER','GI8_HORA')
Local cNumMov  	:= oModel:GetValue('GI8MASTER','GI8_NUMMOV')
Local nOperation	:= oModel:GetOperation()

If nOperation == MODEL_OPERATION_INSERT
	
	oModel:SetValue('GI8MASTER','GI8_NUMINI',cNumIni)
	oModel:SetValue('GI8MASTER','GI8_NUMFIM',cNumFim)
	cChave := cSerie+cNumFim+cNumIni
	oModel:SetValue('GI8MASTER','GI8_CHAVE',cChave)
	
	lRet := TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,1)
		
ElseIf nOperation == MODEL_OPERATION_DELETE
	
	lRet := TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,2)
	
EndIf	

RestArea(aArea)

Return lRet


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fGravaArq()
Grava dados na GII após a confirmação do modelo de dados
   
@sample		fGravaArq(oModel)  
  
@param 		oModel  Modelo a ser validado

@return 	lRet	Retorna a validação do Modelo

@author 	Hilton Tessari Brandão - Consultir
@since 		06/03/2014
@version 	P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fGravaArq(oModel)

Local cMov			:= oModel:GetValue('GI8MASTER','GI8_TPMOV')
Local cCodMtrz 	:= Space(TamSX3("GII_AGENCI")[1])
Local cAgencia		:= oModel:GetValue('GI8MASTER','GI8_AGENCI')
Local cSerie  		:= oModel:GetValue('GI8MASTER','GI8_SERIE')
Local cNumIni		:= oModel:GetValue('GI8MASTER','GI8_NUMINI')
Local cNumFim		:= oModel:GetValue('GI8MASTER','GI8_NUMFIM')
Local dData   		:= oModel:GetValue('GI8MASTER','GI8_DATA')
Local cHora   		:= oModel:GetValue('GI8MASTER','GI8_HORA')
Local cNumMov  	:= oModel:GetValue('GI8MASTER','GI8_NUMMOV')
Local nOperation 	:= oModel:GetOperation()
Local lRetOk		:= .T.

If nOperation == MODEL_OPERATION_INSERT

	TPGravaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,1)
	
ElseIf nOperation == MODEL_OPERATION_DELETE

	TPGravaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,2)
	
EndIf

FWFormCommit( oModel ) 

Return lRetOk


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TP102sx7
Função para retornar o saldo da matriz. Utilizada na função e no gatilho

@sample		TP102SX7(cSerie,cTpMov)  
  
@param  	cSerie 		Série de bilhete para consulta de saldo disponivel
			cTpMov		Tipo de Movimentação
      
@return 	nSaldoDisp	Retorna a quantidade disponivel para a série informada

@author		Alessandro Smaha
@since		09/04/2014
@version	P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Function TP102sx7( cSerie, cTpMov )

Local nSaldoDisp := 0
Local cAliasGII  := GetNextAlias()

Default cTpMov 	:= '0'
Default cSerie		:= ' '

If cTpMov == '0' .OR. cTpMov == '2'

	BeginSql Alias cAliasGII
			
		SELECT GII_SERIE, CAST(GII_NUMFIM AS INT)-CAST(GII_NUMINI AS INT)+1 SALDO_DISPONIVEL   
		FROM %Table:GII% GII
		WHERE 
			GII.GII_FILIAL = %xFilial:GII% 
			AND GII_AGENCI = ' '
			AND GII_SERIE = %Exp:cSerie%
			AND GII.%NotDel%
		ORDER BY GII_SERIE,GII_NUMINI,GII_NUMFIM
		
	EndSql
	
	DbSelectArea(cAliasGII)
	(cAliasGII)->(DbGoTop())
	
	If !(cAliasGII)->(Eof()) // Retorna somente o saldo do primeiro registro encontrado
	
		nSaldoDisp := (cAliasGII)->SALDO_DISPONIVEL 
		
	EndIf
Endif
		
Return nSaldoDisp


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fFaixasF4()
Função para buscar apenas a faixa principal para a agencia

@sample		fFaixasF4(oModel,oView)
  
@param		oModel  	Objeto do Modelo de dados
			oView   	Objeto da interface

@return		lLogico 	Retorna um valor lógico

@author		Alessandro Smaha
@since		16/04/2014
@version	P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fFaixasF4( oModel, oView )

Local aTitulo		:= {}
Local aCabec		:= {}
Local aDados		:= {}
Local aItens    	:= {}
Local nX			:= 0	
Local nRet			:= 0
Local lOk			:= .T.
Local lCancel   	:= .T.
Local lOkBusca  	:= .T.
Local cDescri 		:= "" 
Local cCodAgen  	:= Space(TamSX3("GII_AGENCI")[1])
Local cAliasSXB 	:= GetNextAlias()
Local nOperation	:= oModel:GetOperation()

If nOperation == MODEL_OPERATION_INSERT
	
	If !Empty(M->GI8_TPMOV) 
	
		If M->GI8_TPMOV == "1" // Entrada
			
			lOkBusca := .F.
			Help( ,, 'Help',"GTPA102",STR0010, 1, 0 ) // #Para a entrada, informar numero inicial e final manualmente !!!
			
		Else // Remessa ou devolução
		
			If Empty(M->GI8_AGENCI)
			
				lOkBusca := .F.
				Help( ,, 'Help',"GTPA102",STR0011, 1, 0 ) // #Informe a agência para realizar a consulta para a remessa/devolução !!!
			
			Else
			
				If Empty(M->GI8_SERIE)
						
					lOkBusca := .F.
					Help( ,, 'Help',"GTPA102",STR0012, 1, 0 ) // #Informe a série para realizar a consulta para a remessa/devolução !!!
				
				EndIf 
				
			EndIf
			
		Endif
					
	Else
	
		lOkBusca := .F.
		Help( ,, 'Help',"GTPA102",STR0013, 1, 0 ) // #Informe o tipo de movimentação para realizar a consulta !!!
	
	EndIf
	
	If lOkBusca	  
		
		cDescri := STR0005// #Faixas de Bilhetes
			
		AAdd( aTitulo, STR0006 ) // #Agência
		AAdd( aTitulo, STR0007 ) // #Série  
		AAdd( aTitulo, STR0008 ) // #Inicial 
		AAdd( aTitulo, STR0009 ) // #Final 
		
		If M->GI8_TPMOV == "2" // Remessa
			
			BeginSql Alias cAliasSXB
					
				SELECT GII_AGENCI AGENCI, GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM   
				FROM %Table:GII% GII
				WHERE  
					GII.GII_FILIAL = %xFilial:GII% 
					AND GII_AGENCI = %Exp:cCodAgen%
					AND GII_SERIE  = %Exp:M->GI8_SERIE%
					AND GII.%NotDel%
				ORDER BY GII_AGENCI,GII_SERIE, GII_NUMINI
				
			EndSql
			
		Else // Devolução
		
			cCodAgen := M->GI8_AGENCI
		
			BeginSql Alias cAliasSXB
				
				SELECT GII_AGENCI AGENCI,GII_SERIE SERIE, GII_NUMINI NUMINI, GII_NUMFIM NUMFIM
				FROM %Table:GII% GII
				WHERE
					GII_FILIAL = %xFilial:GII%
					AND GII_AGENCI = %Exp:cCodAgen%
					AND GII_SERIE  = %Exp:M->GI8_SERIE%
					AND GII.%NotDel%
				ORDER BY GII_AGENCI, GII_SERIE, GII_NUMINI 
								
			EndSql
			
		Endif
		
		DbSelectArea(cAliasSXB)
		(cAliasSXB)->(DbGoTop())
		
		If !(cAliasSXB)->(Eof())
		
			If M->GI8_TPMOV == "3" // Devolução
			
				While !(cAliasSXB)->(Eof())
				
					AAdd(aDados,{ (cAliasSXB)->AGENCI, (cAliasSXB)->SERIE, (cAliasSXB)->NUMINI, (cAliasSXB)->NUMFIM })
					(cAliasSXB)->(DbSkip())
					
				EndDo
			
			Else
			
				AAdd(aDados,{ (cAliasSXB)->AGENCI, (cAliasSXB)->SERIE, (cAliasSXB)->NUMINI, (cAliasSXB)->NUMFIM })
				
			EndIf
			
		Else
		
			If M->GI8_TPMOV == "2" // Remessa
						
				lOkBusca := .F.
				Help( ,, 'Help',"GTPA102",STR0014, 1, 0 ) // #Não foram encontradas as entradas para realizar a remessa !!!
			
			ElseIf M->GI8_TPMOV == "3" // Devolução
					
				lOkBusca := .F.
				Help( ,, 'Help',"GTPA102",STR0015, 1, 0 ) // #Não foram encontradas remessas para realizar devolução !!!
			
			EndIf
			
		EndIf
		
		(cAliasSXB)->(DbCloseArea())
		 		                	
		For nX := 1 To Len(aDados)
			 	  
			AAdd(aItens,aDados[nX])
			 	
		Next nX
			
		If Len(aItens) > 0
					
			aCabec := aClone(aTitulo)
					
			nRet := TmsF3Array( aTitulo, aItens,OemToAnsi(cDescri), lCancel,/*aNewButton*/,aCabec )
				 	
			If !Empty(nRet) 
			
				oModel:SetValue('GI8MASTER','GI8_NUMINI',aItens[nRet][3]) 
				oModel:SetValue('GI8MASTER','GI8_NUMFIM',aItens[nRet][4])
						
				oView:Refresh()
				
			EndIf
			
		Endif
		
	EndIf
	
EndIf

Return lOk


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA102VCD()
Função para validar campos

@sample		GTPA102VCD(cCampo)
  
@param		cCampo		Campo para validação

@return		lLogico 	Retorna um valor lógico

@author		Alessandro Smaha
@since		25/04/2014
@version	P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Function GTPA102VCD(cCampo)

Local lRet := .T.

cCampo := Alltrim(cCampo)

If cCampo == "GI8_NUMINI"

	If ! Empty(M->GI8_NUMFIM)
	
		If Val(M->GI8_NUMINI) > Val(M->GI8_NUMFIM) 
		
			Help( ,, 'Help',"GTPA102",STR0016, 1, 0 ) // #Número Inicial não pode ser Maior que Final !!!
			lRet := .F.
		
		EndIf
		
	EndIf  

ElseIf cCampo == "GI8_NUMFIM"

	If Val(M->GI8_NUMFIM) < Val(M->GI8_NUMINI)
	
		Help( ,, 'Help',"GTPA102",STR0017, 1, 0 ) // #Número Final não pode ser Menor que Inicial !!!
		lRet := .F.
	
	EndIf

EndIf

Return lRet