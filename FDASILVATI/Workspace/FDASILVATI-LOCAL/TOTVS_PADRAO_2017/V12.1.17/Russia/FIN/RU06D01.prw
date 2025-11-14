#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RU06D01.CH'

/*/{Protheus.doc} RU06D01


@author Andrews Egas
@since 22/12/2016
@version P10
/*/
Function RU06D01()
Local oBrowse

If pergunte('RU06D01',.T.)
	If MV_PAR01 == 1
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('FIZ')
		oBrowse:SetDescription(STR0001) // FI SIGNERS
		oBrowse:Activate()
	Else
		RU06D01a() //Call Function Report x Signers	
	EndIf

EndIf

Return NIL

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0003	 		ACTION 'VIEWDEF.RU06D01' OPERATION 2 ACCESS 0 // View
ADD OPTION aRotina TITLE STR0002    		ACTION 'VIEWDEF.RU06D01' OPERATION 3 ACCESS 0 // Add
ADD OPTION aRotina TITLE STR0004    		ACTION 'VIEWDEF.RU06D01' OPERATION 4 ACCESS 0 // Edit
ADD OPTION aRotina TITLE STR0005    		ACTION 'VIEWDEF.RU06D01' OPERATION 5 ACCESS 0 // Delete

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruFIZ := FWFormStruct( 1, 'FIZ', /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruF42 := FWFormStruct( 1, 'F42')
Local oModel
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('RU06D01', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )


oModel:AddFields( 'FIZMASTER', /*cOwner*/, oStruFIZ, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 	'F42DETAIL', 'FIZMASTER', oStruF42, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetPrimaryKey( { "FIZ_FILIAL", "FIZ_COD"} )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'F42DETAIL', {{ 'F42_FILIAL', 'xFilial( "F42" )' },  { 'F42_EMPL', 'FIZ_COD'  },  { 'F42_NAME', 'FIZ_NOME'  } }, F42->( IndexKey( 1 ) ) )

oModel:GetModel( 'F42DETAIL' ):SetUniqueLine( { 'F42_REPORT','F42_ITEM' } )


// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( 'FI SIGNERS' )

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'FIZMASTER' ):SetDescription( 'FI SIGNERS' )
oModel:GetModel( 'F42DETAIL' ):SetDescription( 'REPORTS DETAIL'  )
// Liga a validasso da ativacao do Modelo de Dados
Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'RU06D01' )
// Cria a estrutura a ser usada na View
Local oStruFIZ 	:= FWFormStruct( 2, 'FIZ' )
Local oStruF42 := FWFormStruct( 2, 'F42',{|cCampo| !(AllTRim(cCampo) $  "F42_EMPL|F42_NAME")})
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados sers utilizado
oView:SetModel( oModel )


//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 	'FIELD_FIZ', oStruFIZ, 'FIZMASTER' )
oView:AddGrid( 	'GRID_F42', oStruF42, 'F42DETAIL')

oView:AddIncrementField('GRID_F42','F42_ITEM')

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'TELA' , 30 )
oView:CreateHorizontalBox( 'TELA2' , 70 )


// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'FIELD_FIZ', 'TELA' )
oView:SetOwnerView( 'GRID_F42', 'TELA2' )


Return oView

Function R0601aVld()
Local lRet
Local oModelDT := FwModelActive()
Local oDetail := oModelDT:GetModel('F42DETAIL')
Local cReadVar := ReadVar()
Local cCampo := If("DFROM" $ cReadVar, "F42_DATETO", "F42_DFROM")

lRet	:= Vazio() .Or. oDetail:GetValue("F42_DFROM") <= oDetail:GetValue("F42_DATETO") .Or. Empty(oDetail:GetValue(cCampo))

Return lRet

/*/{Protheus.doc} ChkSigAcc
ChkSigAcc must check if chief acc. can sign this report or not.
@author felipe.morais
@since 28/09/2017
@version undefined

@type function
/*/

Function ChkSigAcc()
Local lRet as Logical
Local aArea as Array
Local aAreaF42 as Array

lRet := .F.
aArea := GetArea()
aAreaF42 := F42->(GetArea())

If (xFilial("F42") == F42->F42_FILIAL)
	If (AllTrim(F42->F42_ROLE) == "CHFACC")
		If (AllTrim(F42->F42_REPORT) $ "TORG12|ALL|")
			If ((dDataBase >= F42->F42_DFROM) .And. (dDataBase <= F42->F42_DATETO))
				lRet := .T.
			Endif
		Endif
	Endif
Endif

RestArea(aAreaF42)
RestArea(aArea)
Return(lRet)

/*/{Protheus.doc} ChkSigDir
ChkSigDir must check if chief dir. can sign this report or not.
@author felipe.morais
@since 28/09/2017
@version undefined

@type function
/*/

Function ChkSigDir()
Local lRet as Logical
Local aArea as Array
Local aAreaF42 as Array

lRet := .F.
aArea := GetArea()
aAreaF42 := F42->(GetArea())

If (xFilial("F42") == F42->F42_FILIAL)
	If (AllTrim(F42->F42_ROLE) == "CHFDIR")
		If (AllTrim(F42->F42_REPORT) $ "TORG12|ALL|")
			If ((dDataBase >= F42->F42_DFROM) .And. (dDataBase <= F42->F42_DATETO))
				lRet := .T.
			Endif
		Endif
	Endif
Endif

RestArea(aAreaF42)
RestArea(aArea)
Return(lRet)

/*/{Protheus.doc} ChkSigStc
ChkSigStc must check if stockman can sign this report or not.
@author felipe.morais
@since 28/09/2017
@version undefined

@type function
/*/

Function ChkSigStc()
Local lRet as Logical
Local aArea as Array
Local aAreaF42 as Array

lRet := .F.
aArea := GetArea()
aAreaF42 := F42->(GetArea())

If (xFilial("F42") == F42->F42_FILIAL)
	If (AllTrim(F42->F42_ROLE) == "STCMAN")
		If (FwIsInCallStack("RU02R01") .Or. FwIsInCallStack("MATA101N"))
			If (AllTrim(F42->F42_REPORT) $ "M4|ALL|")
				If ((dDataBase >= F42->F42_DFROM) .And. (dDataBase <= F42->F42_DATETO))
					lRet := .T.
				Endif
			Endif
		Else
			If (AllTrim(F42->F42_REPORT) $ "TORG12|ALL|")
				If ((dDataBase >= F42->F42_DFROM) .And. (dDataBase <= F42->F42_DATETO))
					lRet := .T.
				Endif
			Endif
		Endif
	Endif
Endif

RestArea(aAreaF42)
RestArea(aArea)
Return(lRet)

//merge branch 12.1.19