#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "MATA114.CH"

Function MATA114() 
Local oBrowse  

	If !ALIASINDIC("DBL")

		Alert('Essa rotina só está disponível para as versões 11.9 e para as versões 12 do Protheus')

	Else

		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias("SAL")                                          
		oBrowse:SetDescription(STR0001)  //"Grupos de aprovação"
		oBrowse:Activate()

	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author guilherme.pimentel

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SAL',{|cCampo| AllTrim(cCampo) $ "AL_COD|AL_DESC"}) 
Local oStr2:= FWFormStruct(1,'SAL',{|cCampo| !AllTrim(cCampo) $ "AL_COD|AL_DESC"}) 
Local oStr3:= FWFormStruct(1,'DBL')
Local aUniqLn

oModel := MPFormModel():New('MATA114')
oModel:SetDescription(STR0002)  //"Grupo de Aprovação"

oModel:addFields('ModelSAL',,oStr1)
oModel:SetPrimaryKey({ 'AL_FILIAL', 'AL_COD', 'AL_ITEM' })

oModel:addGrid('DetailSAL','ModelSAL',oStr2)
oModel:GetModel('DetailSAL'):SetUniqueLine( { 'AL_APROV' } )

oModel:addGrid('DetailDBL','ModelSAL',oStr3,,{ |oModelGrid| MATA114LPOS(oModelGrid)} )

//Criação de UniqueLine para Entidades Contabeis
aUniqLn := { 'DBL_CC', 'DBL_CONTA', 'DBL_ITEMCT', 'DBL_CLVL' } 
aUniqLn := MTGETFEC("DBL","DBL", aUniqLn)
oModel:GetModel('DetailDBL'):SetUniqueLine( aUniqLn )

oModel:SetRelation('DetailDBL', { { 'DBL_FILIAL', 'xFilial("DBL")' }, { 'DBL_GRUPO', 'AL_COD' } }, DBL->(IndexKey(1)) )
oModel:SetRelation('DetailSAL', { { 'AL_FILIAL', 'xFilial("SAL")' }, { 'AL_COD', 'AL_COD' } }, SAL->(IndexKey(1)) )

oModel:getModel('ModelSAL'):SetDescription(STR0006) //"Cabeçalho"
oModel:getModel('DetailSAL'):SetDescription(STR0007) //"Grupos de Aprov."
oModel:getModel('DetailDBL'):SetDescription(STR0008) //"Entidades Cont X Grp Apr"

oModel:getModel('ModelSAL'):SetOnlyQuery(.F.)

oModel:getModel('DetailSAL'):SetOptional(.F.)
oModel:getModel('DetailDBL'):SetOptional(.T.)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author guilherme.pimentel

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef()
Local oStr1:= FWFormStruct(2,'SAL',{|cCampo| AllTrim(cCampo) $ "AL_COD|AL_DESC"}) 
Local oStr2:= FWFormStruct(2,'SAL',{|cCampo| !AllTrim(cCampo) $ "AL_COD|AL_DESC"}) 
Local oStr3:= FWFormStruct(2, 'DBL')

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('Master_SAL' , oStr1,'ModelSAL' )
oView:AddGrid('Detail_SAL' , oStr2,'DetailSAL')
oView:AddGrid('Detail_DBL' , oStr3,'DetailDBL')  

oView:CreateHorizontalBox( 'CAB', 18)
oView:CreateHorizontalBox( 'ITENS', 81)

oView:CreateFolder( 'FOLDER', 'ITENS')
oView:AddSheet('FOLDER','FLD01',STR0003) //"Aprovadores"
oView:AddSheet('FOLDER','FLD02',STR0004) //"Entidades Contábeis"

oView:CreateHorizontalBox( 'Aprov', 100, /*owner*/, /*lUsePixel*/, 'FOLDER', 'FLD01')

oStr3:RemoveField( 'DBL_GRUPO' )
oView:CreateHorizontalBox( 'EntCont', 100, /*owner*/, /*lUsePixel*/, 'FOLDER', 'FLD02')

oView:SetOwnerView('Master_SAL','CAB')
oView:SetOwnerView('Detail_SAL','Aprov')
oView:SetOwnerView('Detail_DBL','EntCont')
oView:EnableTitleView('Master_SAL' , STR0005 ) //"Grupo de aprovadores" 

oView:AddIncrementField('Detail_SAL' , 'AL_ITEM' ) 
oView:AddIncrementField('Detail_DBL' , 'DBL_ITEM' ) 

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF()
Função para criar do menu 

@author guilherme.pimentel
@since 29/08/2013
@version 1.0
@return aRotina 
/*/
//-------------------------------------------------------------------

Static Function MenuDef()  
Local aRotina := {} //Array utilizado para controlar opcao selecionada

ADD OPTION aRotina TITLE STR0009  		 ACTION "VIEWDEF.MATA114"	OPERATION 2	    ACCESS 0  //"Visualizar"
ADD OPTION aRotina TITLE STR0010 		 ACTION "VIEWDEF.MATA114"	OPERATION 3  	ACCESS 0      //"Incluir"     
ADD OPTION aRotina TITLE STR0011			 ACTION "VIEWDEF.MATA114"	OPERATION 4 	ACCESS 0      //"Alterar"     
ADD OPTION aRotina TITLE STR0012   		 ACTION "VIEWDEF.MATA114"	OPERATION 5  	ACCESS 3 	   //"Excluir"	 
ADD OPTION aRotina TITLE STR0013 	     ACTION "VIEWDEF.MATA114" 	OPERATION 8 	ACCESS 0 	   //"Imprimir"	

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} A114Aprov()
Validação de existencia do aprovador 

@author guilherme.pimentel
@since 29/08/2013
@version 1.0
@return lRet 
/*/
//-------------------------------------------------------------------

Function A114Aprov()
Local oModel := FWModelActive()
Local oSAL_DETAIL := oModel:GetModel('DetailSAL')
Local cVarAprov := FwFldGet("AL_APROV")
Local nX        := 0
Local lRet      := .T.

cVarAprov := If(Empty(cVarAprov),"",cVarAprov)

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+cVarAprov))

For nX := 1 to oSAL_Detail:Length()
	oSAL_Detail:GoLine(nX)
	
	If (SAK->AK_USER == oSAL_DETAIL:GetValue("AL_USER") .And. oSAL_Detail:IsDeleted() )
		Help(" ",1,"JAGRAVADO")
		lRet := .F.
		Exit
	EndIf
	
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA114LPOS(oModel)
Função para validação da linha do modelo.

@author guilherme.pimentel
@since 29/08/2013
@version 1.0
@param oModel Modelo atual.
@return lRet 
/*/
//-------------------------------------------------------------------

Function MATA114LPOS(oModel)
Local nTotalAL := 0
Local nX
Local lRet     := .T.
Local cFiltOpc := '%%'
Local cGrupo  := oModel:GetValue('DBL_GRUPO')
Local cCC     := oModel:GetValue('DBL_CC')
Local cConta  := oModel:GetValue('DBL_CONTA')
Local cItemCT := oModel:GetValue('DBL_ITEMCT')
Local cClvl   := oModel:GetValue('DBL_CLVL')
Local cEntX   := ''
Local aEntCont := { 'DBL_CC', 'DBL_CONTA', 'DBL_ITEMCT', 'DBL_CLVL' } 

aEntCont := MTGETFEC("DBL","DBL", aEntCont)

If Len(aEntCont) > 4
	cFiltOpc := "%"
	For nX := 5 to Len(aEntCont)
		cEntX := oModel:GetValue(aEntCont[nX])
		cFiltOpc += " AND " +aEntCont[nX]+ "= '" +cEntX+ "'"
	Next nX
	cFiltOpc += "%" 
EndIf

BeginSQL Alias "QTDENTCO"
			
	SELECT Count(0) nQuant
			
	FROM %table:DBL% DBL
			
	WHERE DBL.DBL_FILIAL = %xfilial:DBL%
		AND DBL.DBL_GRUPO <> %exp:cGrupo%
		AND DBL.DBL_CC = %exp:cCC%
		AND DBL.DBL_CONTA = %exp:cConta%
		AND DBL.DBL_ITEMCT = %exp:cItemCT%
		AND DBL.DBL_CLVL = %exp:cClvl%
		AND DBL.%NotDel%
		%Exp:cFiltOpc%
					
	EndSql

	nTotalAL := QTDENTCO->nQuant
	
	QTDENTCO->(DbCloseArea())
	
	if nTotalAL > 0
		lRet := .F.
		Help(' ', 1,'MAT114lDUP')
	EndIf

Return lRet