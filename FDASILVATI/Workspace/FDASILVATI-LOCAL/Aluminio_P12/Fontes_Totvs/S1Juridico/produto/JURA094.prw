#INCLUDE "JURA094.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

#DEFINE CAMPOSCAB 'NSY_CCLIEN|NSY_LCLIEN|NSY_DCLIEN|NSY_NUMCAS|NSY_DCASO|NSY_PATIVO|NSY_PPASSI|NSY_NUMPRO|NSY_DSITUA|NSY_DTDIST|'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA094
Valores em Discussão

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA094( cProcesso )
Local oBrowse
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )

Default cProcesso := ''

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NSY" )
oBrowse:SetLocate()
If !Empty( cProcesso )
	oBrowse:SetFilterDefault( "NSY_CAJURI == '" + cProcesso + "'" )
EndIf	
oBrowse:SetMenuDef( 'JURA094' )
JurSetBSize( oBrowse, '50,50,50' )
JurSetLeg( oBrowse, "NSY" )
oBrowse:Activate()

RestArea( aAreaNSZ )
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"          , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA094"  , 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA094"  , 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA094"  , 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA094"  , 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA094"  , 0, 8, 0, NIL } ) // "Imprimir"     
aAdd( aRotina, { STR0017, "JURCORVLRS('NSY')", 0, 3, 0, NIL } ) // "Correção Valores"
aAdd( aRotina, { "Documentos", "MsDocument", 0, 4, 0, NIL } )

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Valores em Discussão

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA094" )  
Local oStruct    := FWFormStruct( 2, "NSY", { | cCampo | !AllTrim( cCampo ) + '|' $ CAMPOSCAB } )
Local oStruct2   := FWFormStruct( 2, "NSY", { | cCampo |  AllTrim( cCampo ) + '|' $ CAMPOSCAB } )

JurSetAgrp( 'NSY',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA094_VIEW"   , oStruct   , "NSYMASTER"  )
oView:AddField( "JURA094_VIEW2"  , oStruct2  , "NSYMASTER2" )

oView:createHorizontalBox("CABEC"    , 40)
oView:createHorizontalBox("FORMFIELD", 60)

oView:SetOwnerView( "JURA094_VIEW", "FORMFIELD" )
oView:SetOwnerView( "JURA094_VIEW2", "CABEC" )

oView:SetDescription( STR0007 ) // "Valores em Discussão"
oView:EnableControlBar( .T. )
//oView:AddUserButton( STR0010, "CLIPS", {| oView | JURANEXDOC("NSY","NSYMASTER","NSY_CAJURI","NSY_COD") } )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Valores em Discussão

@author Raphael Zei Cartaxo Silva
@since 20/05/09
@version 1.0

@obs NSYMASTER - Dados do Valores em Discussão

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NSY", { | cCampo | !AllTrim( cCampo ) + '|' $ CAMPOSCAB } )
Local oStruct2   := FWFormStruct( 1, "NSY", { | cCampo |  AllTrim( cCampo ) + '|' $ CAMPOSCAB } )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA094",/*Pre-Validacao*/,{|oModel| JURA094TOK(oModel)}/*Pos-Validacao*/,/*Commit*/,/*Cancel*/)
oModel:AddFields( "NSYMASTER", NIL, oStruct,/*Pre-Validacao*/,/*Pos-Validacao*/)        
oModel:AddFields( "NSYMASTER2", "NSYMASTER", oStruct2, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:SetOnlyQuery( "NSYMASTER2", .T. )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Valores em Discussão"
oModel:GetModel( "NSYMASTER" ):SetDescription( STR0009 ) // "Dados de Valores em Discussão"

JurSetRules( oModel, 'NSYMASTER',, 'NSY' )                                                              


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA094TOK
Validação ao salvar

@param  oModel	    Model a ser verificado
@Return lTudoOk	   	Valor lógico de retorno

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA094TOK( oModel )
Local lTudoOk  := .T.
Local aArea    := GetArea()
Local nOpc     := oModel:GetOperation()

If nOpc > 2 .And. lTudoOk
	
	lTudoOk := JURSITPROC(oModel:GetValue("NSYMASTER","NSY_CAJURI"), 'MV_JTVENPD')
	
	If lTudoOk
		
		If nOpc == 3 .Or. nOpc == 4
			
			If (!Empty(FwFldGet('NSY_PEDATA')) .Or. FwFldGet('NSY_PEVLR') <> 0) .And.;
				!(!Empty(FwFldGet('NSY_PEDATA')) .And. FwFldGet('NSY_PEVLR') <> 0)
				
				JurMsgErro(STR0012)
				lTudoOk:= .F.
				
			EndIf

			If lTudoOk
				If (!Empty(FwFldGet('NSY_V1DATA')) .Or. FwFldGet('NSY_V1VLR') <> 0) .And.;
					!(!Empty(FwFldGet('NSY_V1DATA')) .And. FwFldGet('NSY_V1VLR') <> 0)
					
					JurMsgErro(STR0014)
					lTudoOk:= .F.
					
				EndIf
			EndIf
			
			If lTudoOk
				If (!Empty(FwFldGet('NSY_DTCONT')) .Or. FwFldGet('NSY_VLCONT') <> 0) .And.;
					!(!Empty(FwFldGet('NSY_DTCONT')) .And. FwFldGet('NSY_VLCONT') <> 0)
					
					JurMsgErro(STR0013)
					lTudoOk:= .F.
					
				EndIf
			EndIf
						
			If lTudoOk
				If (!Empty(FwFldGet('NSY_V2DATA')) .Or. FwFldGet('NSY_V2VLR') <> 0) .And.;
					!(!Empty(FwFldGet('NSY_V2DATA')) .And. FwFldGet('NSY_V2VLR') <> 0)
					
					JurMsgErro(STR0015)
					lTudoOk:= .F.
					
				EndIf
			EndIf
			
			If lTudoOk
				If (!Empty(FwFldGet('NSY_TRDATA')) .Or. FwFldGet('NSY_TRVLR') <> 0) .And.;
					!(!Empty(FwFldGet('NSY_TRDATA')) .And. FwFldGet('NSY_TRVLR') <> 0)
					
					JurMsgErro(STR0016)
					lTudoOk:= .F.
					
				EndIf
			EndIf
			
			
		ElseIf nOpc == 5
			
		   //	lTudoOk := JurExcAnex ('NSY',oModel:GetValue("NSYMASTER","NSY_COD"))
			
		EndIf
		
		If lTudoOk .And. oModel:lModify .And. nOpc == 4
			MsgAlert('Alteração realizada com sucesso!','Alterar')
		Endif 
		
	EndIf

EndIf

RestArea( aArea )

Return lTudoOk


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94G
Função utilizada para somar os valores no saldo referido ou para inestimar o valor do Assunto Jurídico corrente


@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente
@param 	cTipo           	Tipo de opção para somar o valor
@param 	lInverte           	Inverte o tipo de opção para somar o valor

@Return nRet	         	Valor numérico de retorno

@sample
JUR94G('NSY_PEVLR','NSY',M->NSY_CAJURI,M->NSY_COD,"NSY_PESOMA='1'",M->NSY_PEVLR,M->NSY_PEINVL,.T.)

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94G ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor, cTipo, lInverte )
local nRet   := 0
Local aArea  := GetArea()
local cRestr := ''


ParamType 0 Var cNomeCampo       As Character
ParamType 1 Var cAliasTabela     As Character
ParamType 2 Var cAssuntoJuridico As Character
ParamType 3 Var cCodigo          As Character
ParamType 4 Var cRestricao       As Character Optional Default ''
ParamType 5 Var nValor           As Numeric
ParamType 6 Var cTipo            As Character
ParamType 7 Var lInverte         As Logical Default .F.
Do Case
	Case cRestricao == "A"
		cRestricao:="NSY_PESOMA='1'"
	Case cRestricao =="B"
		cRestricao:="NSY_V1SOMA = '1'"
	Case cRestricao == "C"
		cRestricao:="NSY_V2SOMA = '1'"
	Case cRestricao == "D"
		cRestricao:="NSY_TRSOMA = '1'"
	Case cRestricao =="E"
		cRestricao:="NSY_SOMCON = '1'"
EndCase		

cRestr := "AND "+cRestricao

nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestr, 0 )

if (!lInverte .and. ctipo = '1') .or. (lInverte .and. ctipo = '2')
nRet := nRet + nValor
end if

RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94F3NSP
Customiza a consulta padrão de tipo para verificar o objeto do
assunto jurídico, a partir de parâmetro

@param 	cMaster  	NSYMASTER - Dados de Valores em Discussão
@Return cCampo	    NSY_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94F3NSP(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   
Local cQuery          
Local aPesq    := {"NSP_COD","NSP_DESC"} 

Default cMaster := ''
Default cCampo 	:= ''

	If IsPesquisa()
		cQuery   := JUR94NSP('')
	Else
		oModel   := FWModelActive()
		cQuery   := JUR94NSP(oModel:GetValue(cMaster,cCampo))
	EndIF

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JUR94F3NSP', 'NSPRECNO', @uRetorno,,aPesq)
	NSP->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94NSP
Monta a query de tipo a partir de parâmetro para filtro de
assunto jurídico

@Return cAssJur	    Campo de código de Assunto Jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94NSP(cAssJur)
Local cQuery   := ""

If GetMV('MV_JFLTPED',, '2') == '1' .And. !Empty(cAssJur)

	cQuery += "SELECT NSP_COD, NSP_DESC, NSP.R_E_C_N_O_ NSPRECNO "
	cQuery += " FROM "+RetSqlName("NSP")+" NSP,"+RetSqlName("NQJ")+" NQJ,"+RetSqlName("NSZ")+" NSZ"
	cQuery += " WHERE NSZ_FILIAL   = '"+xFilial("NSZ")+"'"
	cQuery += " AND NQJ_FILIAL     = '"+xFilial("NQJ")+"'"
	cQuery += " AND NSP_FILIAL     = '"+xFilial("NSP")+"'"
	cQuery += " AND NQJ_FILIAL     = NSP_FILIAL"
	cQuery += " AND NSP_FILIAL     = NSZ_FILIAL"
	cQuery += " AND NSZ_COD        = '"+cAssJur+"'"
	cQuery += " AND NSZ_COBJET     = NQJ_COBJET "
	cQuery += " AND NQJ_CPEDID     = NSP_COD "
	cQuery += " AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += " AND NQJ.D_E_L_E_T_ = ' '"
	cQuery += " AND NSP.D_E_L_E_T_ = ' '"
	
Else
	
	cQuery += "SELECT NSP_COD, NSP_DESC, NSP.R_E_C_N_O_ NSPRECNO "
	cQuery += " FROM "+RetSqlName("NSP")+" NSP"
	cQuery += " WHERE NSP_FILIAL = '"+xFilial("NSP")+"'"
	cQuery += " AND NSP.D_E_L_E_T_ = ' '"	
	
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR94NSPV
Verifica se o valor do campo de tipo é valido

@param 	cMaster  	NSYMASTER - Dados de Valores em Discussão
@Return cCampo	    NSY_CAJURI - Campo de código de Assunto Jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR94NSPV(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNSP := NSP->( GetArea() )
Local oModel   := FWModelActive()
Local cAssJur  := oModel:GetValue(cMaster,cCampo)
Local cQuery   := JUR94NSP(cAssJur)
Local cAlias   := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NSP_COD == oModel:GetValue(cMaster,'NSY_CPEVLR')
		lRet := .T.
Exit
	EndIf	
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0011)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aAreaNSP)
RestArea(aArea)

Return lRet               

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100F3NQH
Customiza a consulta padrão de juiz conforme a instância atual

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Clóvis Eduardo Teixeira
@since 27/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA094F3NSY()
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ''
Local oModel

	If isPesquisa()
		cQuery := JA100QYNQH('')     
	Else  
		oModel := FWModelActive() 
		cQuery := JA094QYNQH(oModel:GetValue('NSYMASTER','NSY_CAJURI'))     
	EndIf
	
	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JA094F3NSY', 'NQHRECNO', @uRetorno )
		NQH->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf
	
Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094QYNQH
Monta a query de juizes para trazer conforme a instância atual do
processo

@param  cAssJur	 	Código do assunto jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------  

Static Function JA094QYNQH(cAssJur)
Local cQuery   := ""

If !Empty(cAssJur)
	
	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH, "+RetSqlName("NTD")+" NTD, "+RetSqlName("NUQ")+" NUQ "
	cQuery += " WHERE NUQ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NTD.D_E_L_E_T_ = ' '"
	cQuery += "   AND NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	cQuery += "   AND NTD_FILIAL = '"+xFilial("NTD")+"'"
	cQuery += "   AND NUQ_INSATU = '1'"
	cQuery += "   AND NUQ_CAJURI = '"+cAssJur+"'"
	cQuery += "   AND NQH_COD    = NTD_CODJUI"
	cQuery += "   AND NQH_TIPO   = NUQ_INSTAN"
	cQuery += "   AND NTD_CCOMAR = NUQ_CCOMAR"
	cQuery += "   AND NTD_CFORO  = NUQ_CLOC2N"
	cQuery += "   AND NTD_CVARA  = NUQ_CLOC3N" 
	
Else	

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH "
	cQuery += " WHERE NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	
EndIf

Return cQuery
