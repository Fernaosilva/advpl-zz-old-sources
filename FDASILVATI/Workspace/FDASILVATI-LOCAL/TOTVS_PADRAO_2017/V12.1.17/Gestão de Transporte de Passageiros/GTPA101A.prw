#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE 'GTPA101.CH'

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description
Definição do modelo de Dados
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function ModelDef()

Local oModel   
Local oStrCabec := FWFormStruct(1,'GIB')
Local oStrGrid  := FWFormStruct(1,'GIB')

Local bLinePost	:= {|| GTPA101LOK() } //-- Bloco de Validacao LinhaOK	
Local bCommit 	:= {|| GTPA101GRV() } //-- Bloco de Gravacao GIB / GIC


oStrCabec:SetProperty('GIB_AGENCI'	, MODEL_FIELD_OBRIGAT,.T.)

oStrGrid:SetProperty( 'GIB_NUMINI'	, MODEL_FIELD_VALID, { || GA101VldNum() } )	
oStrGrid:SetProperty( 'GIB_NUMFIM'	, MODEL_FIELD_VALID, { || GA101VldNum() } )	

	
oModel := MPFormModel():New('GTPA101A',/*BPRE*/,/*bPosValid*/,bCommit )
					 
oModel:AddFields('GIBMASTER',/*cOwner*/, oStrCabec)
oModel:AddGrid( 'GIBDETAIL', 'GIBMASTER', oStrGrid,/*bLinePre*/,bLinePost )

oModel:SetRelation( 'GIBDETAIL', {{ 'GIB_FILIAL', 'xFilial( "GIB" )'}, { 'GIB_LOTE', 'GIB_LOTE' }},GIB->( IndexKey(1) ))

oModel:SetDescription(STR0001)//#"Prestação de Contas Manual"

oModel:GetModel('GIBDETAIL'):SetNoDeleteLine( .T. )

oModel:GetModel('GIBDETAIL'):SetOnlyQuery(.T.)

oModel:SetPrimaryKey({"GIB_FILIAL","GIB_LOTE"})

Return oModel

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
Description
Definição da interface
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA101A' )  
Local oView    := FWFormView():New()
Local oStrCabec:= FWFormStruct(2, 'GIB', {|cCampo| ( AllTrim(cCampo) $ "GIB_LOTE+GIB_AGENCI+GIB_DESCRI+GIB_DATA") } )
Local oStrGrid := FWFormStruct(2, 'GIB', {|cCampo| ( AllTrim(cCampo) $ "GIB_SERIE+GIB_NUMINI+GIB_NUMFIM+GIB_BILTOT") } )

oView:SetModel(oModel)

oView:AddField('VIEW_CABEC', oStrCabec,'GIBMASTER')
oView:AddGrid('VIEW_GRID' , oStrGrid,'GIBDETAIL')

oView:CreateHorizontalBox('SUPERIOR', 30)
oView:CreateHorizontalBox('INFERIOR', 70)

oView:SetOwnerView('VIEW_CABEC','SUPERIOR')
oView:SetOwnerView('VIEW_GRID','INFERIOR')

Return oView

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GA101VldNum()
Description
Realiza validação dos bilhetes informados.
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param Params
@return lRet	Retorna o resultado da validação do campo
@sample GA101VldNum()
@project Projects
@menu Menu
@version P12
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------

Function GA101VldNum()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oGrid		:= oModel:GetModel('GIBDETAIL')

Local cCampo 		:= ""
Local cSerie 		:= oGrid:GetValue("GIB_SERIE")
Local nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
Local nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")
Local nBilTot		:= 0
Local lRet 		:= .T.


cCampo 	:= ReadVar()

If Alltrim(cCampo) == "M->GIB_NUMINI"
		
	If !Empty(nNumIni)
		oGrid:LoadValue("GIB_NUMINI", StrZero(Val(nNumIni),TamSx3("GIB_NUMINI")[1]) )
		nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
		
		If !RetBilheAg(FwFldGet("GIB_AGENCI"),cSerie,nNumIni )
			Help(,,"Help", "GTPA101", STR0025 , 1,0  )	//#"Não existe faixas de bilhetes para o valor informado!"
			oGrid:SetValue("GIB_BILTOT",0)
			lRet := .F.	
		Else
			If nNumFim >= nNumIni 
				nBilTot := Val(nNumFim) - Val(nNumIni) + 1
				oGrid:SetValue("GIB_BILTOT", nBilTot )
			Else
				oGrid:SetValue("GIB_BILTOT",0) 
			EndIf	
		EndIf
	Else
		oGrid:SetValue("GIB_BILTOT",0)
	EndIf
	
ElseIf Alltrim(cCampo) == "M->GIB_NUMFIM"
		
	If !Empty(nNumFim)
		oGrid:LoadValue("GIB_NUMFIM", StrZero(Val(nNumFim),TamSx3("GIB_NUMFIM")[1]))
		nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")

		If nNumIni > nNumFim
			Help(,,"Help", "GTPA101", STR0026 , 1,0  )		//#"Número Final não pode ser menor que o Número Inicial."
			oGrid:SetValue("GIB_BILTOT",0) 	
			lRet := .F.	
		EndIf

		If lRet .And. !RetBilheAg(FwFldGet("GIB_AGENCI"),cSerie,nNumFim)
			Help(,,"Help", "GTPA101", STR0025 , 1,0  )		//#"Não existe faixas de bilhetes para o valor informado!"
			oGrid:SetValue("GIB_BILTOT",0) 	
			lRet := .F.	
		EndIf
			
		If lRet .And. !Empty(nNumIni) .AND. nNumFim >= nNumIni
			nBilTot := Val(nNumFim) - Val(nNumIni)  + 1
			oGrid:SetValue("GIB_BILTOT", nBilTot )
		Else
			oGrid:SetValue("GIB_BILTOT",0)   
		EndIf
	Else
		oGrid:SetValue("GIB_BILTOT",0) 
	EndIf
EndIf

Return lRet

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
RetBilheAg()
Description
Verifica se o bilhete esta disponivel.
@owner lucas.brustolin
@author lucas.brustolin
@since 26/09/2014
@param  cAgencia  Código da Agencia
	    cSerie    Série do bilhete
    	cBilhete   Número bilhete para validação
@return lTem = 	Retorna o resultado da Validação do número inicial informado
@sample RetBilheAg(cAgencia,cSerie,cBilhete)
@project Projects
@menu Menu
@version P12
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function RetBilheAg(cAgencia,cSerie,cBilhete)

Local cAliasGII := GetNextAlias()
Local cAliasGIC := GetNextAlias()
Local cVazio	  := Space(TamSx3("GII_CODTER")[1]) 
Local lTem    := .T.

// --------------------------------------------------------------------------+
// Query para verificar se o bilhete informado consta disponivel na Agencia. |
// --------------------------------------------------------------------------+
BeginSql Alias cAliasGII
	
	SELECT 	GII_FILIAL
	FROM 	%Table:GII%
	WHERE 	GII_FILIAL = %xFilial:GII%
			AND GII_AGENCI = %Exp:cAgencia%
			AND GII_SERIE  = %Exp:cSerie%
			AND %Exp:cBilhete% BETWEEN GII_NUMINI AND GII_NUMFIM
			AND GII_CODTER = %Exp:cVazio%
			AND %NotDel%
EndSql

DbSelectArea(cAliasGII)
(cAliasGII)->(DbGoTop())

If (cAliasGII)->(EOF())
	lTem := .F.
EndIf

Return lTem 

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GTPA101LOK
Description
Valida o preenchimento da linha e sopreposição dos intervalos 
(Numerações de bilhetes).
@owner lucas.brustolin
@author lucas.brustolin
@since 25/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GTPA101LOK()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oGrid		:= oModel:GetModel('GIBDETAIL')

Local cSerie 		:= oGrid:GetValue("GIB_SERIE")
Local nNumIni 	:= oGrid:GetValue("GIB_NUMINI")
Local nNumFim 	:= oGrid:GetValue("GIB_NUMFIM")
Local nBilTot		:= 0

Local nLinAtu		:= 1
Local nX 			:= 0
Local lRet 		:= .T.


If Empty(cSerie)
	Help(,,"Help", "GTPA101", STR0009 , 1,0  )//#"A Série deve ser preenchida."
	lRet := .F.
ElseIf Empty(nNumIni)
	Help(,,"Help", "GTPA101", STR0011 , 1,0  )//#"A numeração inicial deve ser preenchida."
	lRet := .F.
ElseIf Empty(nNumFim)
	Help(,,"Help", "GTPA101", STR0013 , 1,0  )//"A numeração final deve ser preenchida."
	lRet := .F.
ElseIf nNumIni > nNumFim
	Help(,,"Help", "GTPA101", STR0015 , 1,0  )//"A numeração inicial não pode ser menor que a numeração final."
	lRet := .F.
//verificando se há sobreposicao de numeração	
Else
	nLinAtu := oGrid:nLine
	For nX := 1 To oGrid:Length()
		oGrid:GoLine( nX )
		If nX <> nLinAtu .AND.  !oGrid:IsDeleted(nX) .AND. oGrid:GetValue('GIB_SERIE') == oGrid:GetValue('GIB_SERIE',nLinAtu) 
		
			If oGrid:GetValue('GIB_NUMINI', nLinAtu) >= oGrid:GetValue('GIB_NUMINI') .AND. ;
			   oGrid:GetValue('GIB_NUMINI', nLinAtu) <= oGrid:GetValue('GIB_NUMFIM') .OR. ;			
				oGrid:GetValue('GIB_NUMFIM', nLinAtu) >= oGrid:GetValue('GIB_NUMINI') .AND. ;
				oGrid:GetValue('GIB_NUMFIM', nLinAtu) <= oGrid:GetValue('GIB_NUMFIM')
				
				Help(,,"Help", "GTPA101", STR0016 , 1,0  )	//"Não pode ocorrer sobreposição dos intervalos de numerações de bilhetes ."
				lRet := .F.
			EndIf		
			
			
			If	lRet .And.	oGrid:GetValue('GIB_NUMINI', nLinAtu) <= oGrid:GetValue('GIB_NUMINI') .And. ;
							oGrid:GetValue('GIB_NUMFIM', nLinAtu) >= oGrid:GetValue('GIB_NUMFIM')
			
				Help(,,"Help", "GTPA101", STR0016 , 1,0  )	//"Não pode ocorrer sobreposição dos intervalos de numerações de bilhetes ."
				lRet := .F.	
			EndIf 
		EndIf
	Next nX
EndIf

Return lRet

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
GTPA101GRV
Description
Gravação da Prestação de Contas Manual
@owner lucas.brustolin
@author lucas.brustolin
@since 24/09/2014
@param Params
@return Returns
@sample Samples
@project Projects
@menu Menu
@version Version
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Function GTPA101GRV()

Local oModel     	:= FWModelActive()
Local nOpcx		:= oModel:GetOperation()
Local oField		:= oModel:GetModel("GIBMASTER") //-- Cabeçalho
Local oGrid		:= oModel:GetModel("GIBDETAIL") //-- Itens

Local cDoc			:= ""
Local cItem 		:= StrZero(0,TamSx3("GIC_ITEM")[1])
Local nTotBil		:= 0
Local nX			:= 0
Local lRet			:= .T.

If nOpcx == MODEL_OPERATION_INSERT 


	If Select("GIC") == 0
		DbSelectArea("GIC")
	EndIf

	Begin Transaction
	
		// Grava itens
		For nX := 1 To oGrid:Length()
			oGrid:GoLine( nX )
			If !oGrid:IsDeleted( nX )
				cDoc 	 := oGrid:GetValue('GIB_NUMINI')
				nTotBil += oGrid:GetValue('GIB_BILTOT')
				
				While cDoc <= oGrid:GetValue('GIB_NUMFIM')
					RecLock("GIC",.T.)											
					GIC->GIC_FILIAL	:= xFilial("GIC")
					GIC->GIC_LOTE 	:= oField:GetValue("GIB_LOTE") 
					GIC->GIC_SERIE 	:= oGrid:GetValue("GIB_SERIE") 
					GIC->GIC_BILHET 	:= cDoc
					GIC->GIC_ITEM 	:= cItem
					GIC->( MsUnlock() )
										
					cDoc  := SOMA1(cDoc)
					cItem := SOMA1(cItem)
				Enddo				
			EndIf		
		Next nX
		
		// Grava outras informações no cabeçalho
		oField:SetValue("GIB_FILIAL"	,	xFilial("GIB") )	
		//oField:SetValue("GIB_SERIE"		,	oGrid:GetValue("GIB_SERIE") )	
		//oField:SetValue("GIB_NUMINI"	,	oGrid:GetValue("GIB_NUMINI") )
		//oField:SetValue("GIB_NUMFIM"	,	oGrid:GetValue("GIB_NUMFIM") )		
		oField:SetValue("GIB_BILTOT"	,	nTotBil )
		
	End Transaction
	
	FWModelActive(oModel)
	lRet	:= FWFormCommit(oModel)					
	
EndIf

Return(lRet)

