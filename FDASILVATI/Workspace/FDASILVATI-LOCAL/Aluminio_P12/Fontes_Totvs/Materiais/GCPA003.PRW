#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

Function GCPA003()
Local oBrowse

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza ajuste no Sx3   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx3()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('CO6')
oBrowse:SetDescription('Cadastro de participantes')
oBrowse:AddLegend( "CO6_TIPO=='C'", "YELLOW", "Pré-cliente"      )
oBrowse:AddLegend( "CO6_TIPO=='F'", "GREEN"  , "Pré-fornecedor" )
oBrowse:Activate()



Return NIL

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.GCPA003' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.GCPA003' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.GCPA003' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.GCPA003' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.GCPA003' OPERATION 8 ACCESS 0
ADD OPTION aRotina TITLE 'Copiar'     ACTION 'VIEWDEF.GCPA003' OPERATION 9 ACCESS 0
Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCO6 := FWFormStruct( 1, 'CO6', /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

oModel := MPFormModel():New('GCPA003M', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'CO6MASTER', /*cOwner*/, oStruCO6, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetDescription( 'Cadastro de Participantes' )
oModel:GetModel( 'CO6MASTER' ):SetDescription( 'Cadastro de Participantes' )

//oModel:SetActivate({|oModel|GCPA03Ins(oModel)})

Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'GCPA003' )
Local oStruCO6 := FWFormStruct( 2, 'CO6' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_CO6', oStruCO6, 'CO6MASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_CO6', 'TELA' )

Return oView

Function GCPA03VAL(cCNPJ, cTipo)
Local lRet      := .T.
Local cAlias    := ""
Local cCampo    := ""
Local aArea		:= GetArea() 

If !Empty(cCNPJ) 
	
	BeginSQL Alias "GCPA03VAL"
	
	SELECT CO6.CO6_CNPJ CNPJ
	
	FROM %table:CO6% CO6
	
	WHERE CO6.CO6_CNPJ = %exp:cCnpj % 
		AND CO6.%NotDel%
	ORDER BY CNPJ
	
	EndSQL
	
	//dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqTmp)
	
	//Verifica se existe Pre-Fornecedor que ainda nao e' fornecedor
	If GCPA03VAL->(!Eof())
		Help(" ",1,"GCP03CGC")// "CNPJ já consta no cadastro de participantes"
		lRet := .F.
	Else
		If !Empty(cTipo)
			If cTipo == "C"
				cAlias    := "SA1"
			ElseIf cTipo == "F"
				cAlias   := "SA2"
			EndIf
			DbSelectArea(cAlias)
			DbSetOrder(3)
			If DbSeek(xFilial(cAlias)+cCnpj) .And. !Empty(cCnpj) 
				cCampo := SubStr(cAlias,2,2)+"_COD"
				Help(" ",1,"GCP03EXI")// "Participante já consta no cadastro" 
				lRet := .F.
			EndIf
		EndIf
	EndIf
		
	GCPA03VAL->(DbCloseArea())
EndIf

RestArea(aArea)
Return(lRet)      
     
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Antenor Silva	³ 	    Data ³ 20/03/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSx3( )                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum					       							      	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GCPA003                                                  	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function AjustaSx3()
Local aArea	:= GetArea()

DbSelectArea("SX3")
DbSetOrder(2)

If	MsSeek("CO6_TEL") .AND. X3_PICTURE <> '@R 9999999999'
	RecLock("SX3")
	Replace X3_PICTURE With '@R 9999999999'
	MsUnlock()
EndIf

RestArea(aArea)

Return .T.


