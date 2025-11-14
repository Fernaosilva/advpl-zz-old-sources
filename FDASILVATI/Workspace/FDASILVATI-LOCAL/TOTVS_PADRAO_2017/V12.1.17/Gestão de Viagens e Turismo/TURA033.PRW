#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TURA033.CH"

Static cOpcAcordo	:= ""	
Static aTree        := {}
Static oTree        := Nil
Static aTotais      := {0,0,0,Nil,Nil,Nil}
Static cRevisao  	:= ""
Static cAcordoCod 	:= ""
Static lTemReg      := .F.
Static lRevisao 	:= .F.
Static aNivelCli	:= {}
static lChecaRev	:= .F.

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA033

Cadastro de Acordos de Clientes 
@author Serviços
@since 01/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA033()

Local oBrowse := Nil

// Popula tabela G8B - Classificação de Acordo
TURXCLASSI()
T33NivBCli()

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("G5V")
oBrowse:SetMenudef('TURA033')
oBrowse:SetDescription( OEmToAnsi( STR0001 ) ) //'Cadastro de Acordo de Clientes' 

oBrowse:AddLegend('G5V_MSBLQL == "1"',"RED"	,STR0031) //'Acordo Bloqueado'
oBrowse:AddLegend('G5V_MSBLQL <> "1"',"GREEN"	,STR0032) //'Acordo Ativo'

oBrowse:Activate()

Return(Nil)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef

@sample 	Menudef() 
@param		Nenhum
@return	aMenu, Array, Opção para seleção no Menu
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function Menudef()

Local aRotina := {}

AAdd(aRotina,{ STR0002 , 'PesqBrw'      , 0 , 1, 			0, .T. } )// "Pesquisar"
AAdd(aRotina,{ STR0003 , 'Tura33Vis'	, 0 , 2, 			0, .T. } )// "Visualizar"
AAdd(aRotina,{ STR0004 , 'Tura33TpAco'  , 0 , 3, 			0, .T. } )// "Incluir"
AAdd(aRotina,{ STR0005 , 'Tura33Rev'	, 0 , OP_COPIA, 	0, .T. } )// "Alterar"
AAdd(aRotina,{ STR0006 , 'Tura33Exc'	, 0 , 5, 			0, .T. } )// "Excluir"

Return (aRotina)


//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Criacao do ModelDef

@sample 	ModelDef() 
@param		Nenhum
@return	oModel
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel    := Nil
Local oStrG5V   := FWFormStruct(1,'G5V')
Local oStrG5X   := FWFormStruct(1,'G5X')
Local oStrG5Y   := FWFormStruct(1,'G5Y')
Local oStrG5Z   := FWFormStruct(1,'G5Z')
Local oStrG60   := FWFormStruct(1,'G60')
Local oStrG61   := FWFormStruct(1,'G61')
Local bPreG5Z   := {|oMdl,nLine,cAcao,cCampo| TURA33PreVl(oMdl, nLine, cAcao, cCampo) }

If IsInCallStak("Tura33Rev") .or. IsInCallStak("Tura33Vis") .or. IsInCallStak("Tura33Exc") 
	ALTERA		:= !lRevisao
	cRevisao  	:= G5V->G5V_CODREV
	cAcordoCod	:= G5V->G5V_CODACO
	cOpcAcordo	:= G5V->G5V_TPFEE
Endif
	
If cOpcAcordo == "C07" 
	oStrG5V:SetProperty('G5V_ACOORI'	,MODEL_FIELD_OBRIGAT,.T.)
EndIf

oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_OBRIGAT, .T.)

xAux := FwStruTrigger( 'G5V_TPFEE', 'G5V_NIVEL', 'Tura33Trigger("G5V_NIVEL")', .F. )
oStrG5V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5V_TPVAL', 'G5V_BASCAL', 'Tura33Trigger("G5V_BASCAL")', .F. )
oStrG5V:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5X_TPVAL', 'G5X_BASCAL', '""', .F. )
oStrG5X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5X_TPVAL', 'G5X_VALOR', '0', .F. )
oStrG5X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5X_TPVAL', 'G5X_REEMBO', '0', .F. )
oStrG5X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5X_TPVAL', 'G5X_REMARC', '0', .F. )
oStrG5X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'G5X_TPVAL', 'G5X_CANCEL', '0', .F. )
oStrG5X:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

//Cria o modelo

oModel := MPFormModel():New('TURA033',/* bPreValidacao*/ ,{ |oModel| Tur33TdOk(oModel)  }/*bPosValidacao*/, {|oModel| Tur33Cmt(oModel,@aTree) }/*bCommit*/, /*bCancel*/)

oModel:SetDescription( STR0007 ) //'Acordo de Clientes'
oModel:AddFields('G5V_FIELDS',,oStrG5V)

If cOpcAcordo == "C01" //Transaction
	//Grid Acordos de Cli entes Transation FEE  - C01
	oModel:AddGrid("G5X_ITENS","G5V_FIELDS",oStrG5X,/*bLinePre*/,{|oModelGrid,nLinhaAtual| LinhaOk(oModelGrid,nLinhaAtual,"G5X")   },/*bPreVal*/,/*bPosVal*/,)
	oModel:SetRelation("G5X_ITENS",{{"G5X_FILIAL","xFilial('G5X')"},{"G5X_CODACO" ,"G5V_CODACO"},{"G5X_CODREV" ,"G5V_CODREV"}},G5X->(IndexKey(1)))
	oModel:GetModel("G5X_ITENS"):SetUniqueLine({"G5X_DESTIN","G5X_GRPROD","G5X_ASSIST"})
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_INIT, {|| "2"})	
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5X:SetProperty('G5X_BASCAL', MODEL_FIELD_WHEN, {|x| FwFldGet("G5X_TPVAL") == '1'})

ElseIf cOpcAcordo == "C02"	//Flat
	//Grid Acordos de Clientes Flat FEE - C02
	oModel:AddGrid("G5Y_ITENS","G5V_FIELDS",oStrG5Y,/*bLinePre*/,{|oModelGrid,nLinhaAtual| LinhaOk(oModelGrid,nLinhaAtual,"G5Y")   },/*bPreVal*/,/*bPosVal*/,)
	oModel:SetRelation("G5Y_ITENS",{{"G5Y_FILIAL","xFilial('G5Y')"},{"G5Y_CODACO" ,"G5V_CODACO"},{"G5Y_CODREV" ,"G5V_CODREV"}},G5Y->(IndexKey(1)))
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN   , {|x| .F.})
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_BASAPU', MODEL_FIELD_OBRIGAT, .T.)
	
ElseIf cOpcAcordo == "C03"	//Management	
	//Grid Acordos de Clientes Management FEE - C03
	oModel:AddGrid("G5Z_ITENS","G5V_FIELDS",oStrG5Z,bPreG5Z,{|oModelGrid,nLinhaAtual| LinhaOk(oModelGrid,nLinhaAtual,"G5Z")	},/*bPreVal*/,/*bPosVal*/,)
	oModel:SetRelation("G5Z_ITENS",{{"G5Z_FILIAL","xFilial('G5Z')"},{"G5Z_CODACO" ,"G5V_CODACO"},{"G5Z_CODREV" ,"G5V_CODREV"}},G5Z->(IndexKey(1)))
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_INIT   , {|| "2" })
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_WHEN   , {|x| .F.})	 
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN   , {|x| .F.})	
	oStrG5V:SetProperty('G5V_BASAPU', MODEL_FIELD_VALID  , {|| TotalizaManagement(2)})
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_VALID  , {|| TotalizaManagement(2)})
	oStrG5V:SetProperty('G5V_VALOR'	, MODEL_FIELD_VALID  , {|| TotalizaManagement(2)})
	oStrG5V:SetProperty('G5V_BASAPU', MODEL_FIELD_OBRIGAT, .T.)
	
ElseIf cOpcAcordo == "C04"	//Success
	//Grid Acordos de Clientes Success FEE - C04
	oModel:AddGrid("G60_ITENS","G5V_FIELDS",oStrG60,/*bLinePre*/,{|oModelGrid,nLinhaAtual| LinhaOk(oModelGrid,nLinhaAtual,"G60")	},/*bPreVal*/,/*bPosVal*/,)
	oModel:SetRelation("G60_ITENS",{{"G60_FILIAL","xFilial('G60')"},{"G60_CODACO" ,"G5V_CODACO"},{"G60_CODREV" ,"G5V_CODREV"}},G60->(IndexKey(1)))
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_INIT, {|| "2" })	
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN, {|x| .F.})
	
ElseIf cOpcAcordo == "C05"	//Combo	
	//Grid Acordos de Clientes Combo Transaction FEE - C05
	oModel:AddGrid("G61_ITENS","G5V_FIELDS",oStrG61,/*bLinePre*/,{|oModelGrid,nLinhaAtual| LinhaOk(oModelGrid,nLinhaAtual,"G61")	},/*bPreVal*/,/*bPosVal*/,)
	oModel:SetRelation("G61_ITENS",{{"G61_FILIAL","xFilial('G61')"},{"G61_CODACO" ,"G5V_CODACO"},{"G61_CODREV" ,"G5V_CODREV"}},G61->(IndexKey(1)))
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_INIT, {|| "2" })
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_FORAPL', MODEL_FIELD_WHEN, {|x| .F.})	 
	
ElseIf cOpcAcordo $ "C06|C10|C12"	// Taxa Agencia ou Taxa Reembolso ou Crédito Não Tributável
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN, {|x| .T. })
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .T. })	
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| FwFldGet("G5V_TPVAL") == '1'})
	
ElseIf cOpcAcordo == "C07" //Repasse
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_INIT, {|| "2" })	
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_INIT, {|| "1" })
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| .F.})
	oStrG5V:SetProperty('G5V_ESTREE', MODEL_FIELD_WHEN, {|x| .F.})
	
ElseIf cOpcAcordo == "C08" //Desconto
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT, {|| "1" })
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN, {|x| .T.})
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .T.})
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| FwFldGet("G5V_TPVAL") == '1'})
	
ElseIf	cOpcAcordo $ "C09|C11"	//Markup/Taxa DU	 
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_INIT, {|| "1" })
	oStrG5V:SetProperty('G5V_FTSERV', MODEL_FIELD_WHEN, {|x| .F.})	 
	oStrG5V:SetProperty('G5V_VALOR' , MODEL_FIELD_WHEN, {|x| .T.})
	oStrG5V:SetProperty('G5V_TPVAL'	, MODEL_FIELD_WHEN, {|x| .T.})
	oStrG5V:SetProperty('G5V_BASCAL', MODEL_FIELD_WHEN, {|x| FwFldGet("G5V_TPVAL") == '1'})
	
EndIf

oModel:SetActivate({|oModel| InitDados ( oModel, @aTree ) })

oModel:SetVldActivate({|oModel| Tur33PreOk(oModel) })

Return(oModel)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Criacao do ViewDef

@sample 	ViewDef() 
@param		Nenhum
@return	oView
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView   := Nil
Local oModel  := FwLoadModel("TURA033")
Local oStrG5V := Nil 
Local oStrG5X := FWFormStruct(2,'G5X')
Local oStrG5Y := FWFormStruct(2,'G5Y')
Local oStrG5Z := FWFormStruct(2,'G5Z')
Local oStrG60 := FWFormStruct(2,'G60')
Local oStrG61 := FWFormStruct(2,'G61')

lTemReg := .F.

If Empty(cOpcAcordo)
	cOpcAcordo := G5V->G5V_TPFEE
EndIf

//Filtro dos campos conforme tipo do acordo
If cOpcAcordo == "C01" //Transaction FEE
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
	
	oStrG5V:SetProperty('G5V_VIGFIM'		,MVC_VIEW_CANCHANGE	,.T. )
	oStrG5V:SetProperty('G5V_VIGINI'		,MVC_VIEW_CANCHANGE	,INCLUI )
	
ElseIf cOpcAcordo == "C02" //Flat FEE
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_BASAPU|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
	oModel:GetModel('G5Y_ITENS'):SetOptional(.F.)	
	oStrG5V:SetProperty('G5V_BASAPU',MVC_VIEW_COMBOBOX,{'1='+STR0048,'2='+STR0049,'3='+STR0050}) //Volume  //Quantidade  //Custo

ElseIf cOpcAcordo == "C03" //Management FEE
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_BASAPU|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
	oModel:GetModel('G5Z_ITENS'):SetOptional(.F.)	
	oStrG5V:SetProperty('G5V_TPVAL'	,MVC_VIEW_COMBOBOX,{'1='+STR0051}) //Porcentagem
	oStrG5V:SetProperty('G5V_TPVAL'	,MODEL_FIELD_INIT	,{|| "1" })

ElseIf cOpcAcordo == "C04" //Success FEE
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })	
	oModel:GetModel('G60_ITENS'):SetOptional(.F.)

ElseIf cOpcAcordo == "C05" //Combo Transaction FEE
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_BASAPU|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_PASSAG|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
	oModel:GetModel('G61_ITENS'):SetOptional(.F.)		

ElseIf cOpcAcordo == "C07" //Repasse
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_ACOORI|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
	oStrG5V:SetProperty( 'G5V_ACOORI'	, MVC_VIEW_LOOKUP, 'G4WAC2' )	

ElseIf cOpcAcordo == "C08" //Desconto
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })

ElseIf cOpcAcordo $ "C06|C10|C12" //Taxa Agência ou Taxa Reembolso ou Crédito Não Tributável
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })

ElseIf cOpcAcordo $ "C09|C11" //Markup ou Taxa DU
	oStrG5V := FWFormStruct(2,'G5V',{|cCpo| Alltrim(cCpo) $ 'G5V_NIVEL|G5V_TPFEE|G5V_DTPFEE|G5V_CODACO|G5V_CODREV|G5V_DESCRI|G5V_TPACO|G5V_FORAPL|G5V_TPVAL|G5V_BASCAL|G5V_NBASEC|G5V_VALOR|G5V_FTSERV|G5V_VIGINI|G5V_VIGFIM|G5V_OBSERV|G5V_MSBLQL|G5V_CORP|G5V_EVENTO|G5V_LAZER|G5V_ESTREE' .OR. LEFT(cCpo,5) == 'G5V_X' })
EndIf

oStrG5V:AddGroup('GRP1',''	   ,'',1)
oStrG5V:AddGroup('GRP2',STR0024,'',2) //'Segmento de Negocio'

oStrG5V:SetProperty('*'         , MVC_VIEW_GROUP_NUMBER,'GRP1')
oStrG5V:SetProperty('G5V_CORP'  , MVC_VIEW_GROUP_NUMBER,'GRP2')
oStrG5V:SetProperty('G5V_EVENTO', MVC_VIEW_GROUP_NUMBER,'GRP2')
oStrG5V:SetProperty('G5V_LAZER' , MVC_VIEW_GROUP_NUMBER,'GRP2')

oView := FWFormView():New()
oView:SetModel(oModel)
	
//Cabecalho
oView:AddField('VIEW_G5V' ,oStrG5V,'G5V_FIELDS' )

oView:CreateHorizontalBox( 'CABEC', 40)
oView:SetOwnerView('VIEW_G5V','CABEC')

//Pastas Inferiores
oView:CreateHorizontalBox('ITENS',60)

//Desenha o rodape conforme tipo de acordo
If cOpcAcordo == "C01" //Transaction FEE
	oView:AddGrid("G5X_ITENS" 	,oStrG5X,"G5X_ITENS")
	oView:AddIncrementField("G5X_ITENS","G5X_ITEM")
	
	// Cria Pasta Transaction
	oView:CreateFolder('PASTAS','ITENS')
	oView:AddSheet('PASTAS','PASTA1',STR0013)  //'Transaction FEE'
	oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
	
	// Cria Pasta de Regra de Aplicação
	oView:AddSheet('PASTAS','PASTA2',STR0014)  //'Regras de Aplicacao'
	oView:CreateHorizontalBox('ID_PASTA2',100,,,'PASTAS', 'PASTA2' )
	
	// Adiciona Objeto
	oView:SetOwnerView("G5X_ITENS"	,"ID_PASTA1")
	oView:AddOtherObject("TREE_G5X", {|oPanel| Tur20RegApl(oPanel,@aTree,@oTree,'G5V_FIELDS')} )
	oView:SetOwnerView("TREE_G5X"	,"ID_PASTA2")
	
	// Remove Campos de relacionamento
	oStrG5X:RemoveField("G5X_CODACO")
	oStrG5X:RemoveField("G5X_CODREV")
	
	lTemReg := .T.
	
		
ElseIf cOpcAcordo == "C02" //Flat FEE
	oView:AddGrid("G5Y_ITENS" 	,oStrG5Y,"G5Y_ITENS")
	oView:AddIncrementField("G5Y_ITENS","G5Y_ITEM")
	
	// Cria Pasta Flat Fee
	oView:CreateFolder('PASTAS','ITENS')
	oView:AddSheet('PASTAS','PASTA1',STR0015)  //'Flat FEE'
	oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
	
	// Adiciona Objeto
	oView:SetOwnerView("G5Y_ITENS"	,"ID_PASTA1")
	
	// Remove Campos de relacionamento
	oStrG5Y:RemoveField("G5Y_CODACO")
	oStrG5Y:RemoveField("G5Y_CODREV")
	
ElseIf cOpcAcordo == "C03" //Management FEE
	oView:AddGrid("G5Z_ITENS" 	,oStrG5Z,"G5Z_ITENS")
	oView:AddIncrementField("G5Z_ITENS","G5Z_ITEM")

	oView:CreateFolder('PASTAS','ITENS')
	oView:AddSheet('PASTAS','PASTA1',STR0016)  //'Management FEE'
	oView:CreateHorizontalBox('ID_PASTA1',65,,,'PASTAS', 'PASTA1' )
	oView:CreateHorizontalBox('ID_PASTA2',35,,,'PASTAS', 'PASTA1' )
	
	oView:SetOwnerView("G5Z_ITENS"	,"ID_PASTA1")
	
	oView:AddOtherObject("TOTAIS", {|oPanel| TotalizaManagement(1,oPanel) } )
	oView:SetOwnerView("TOTAIS"	,"ID_PASTA2")
	
	oStrG5Z:RemoveField("G5Z_CODACO")
	oStrG5Z:RemoveField("G5Z_CODREV")
	
	lTemReg := .T.
	
ElseIf cOpcAcordo == "C04" //Success FEE
	oView:AddGrid("G60_ITENS" 	,oStrG60,"G60_ITENS")
	oView:AddIncrementField("G60_ITENS","G60_ITEM")

	oView:CreateFolder('PASTAS','ITENS')
	
	oView:AddSheet('PASTAS','PASTA1',STR0017)  //'Success FEE
	oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
	
	oView:AddSheet('PASTAS','PASTA2',STR0014)  //'Regras de Aplicacao'
	oView:CreateHorizontalBox('ID_PASTA2',100,,,'PASTAS', 'PASTA2' )
	
	oView:SetOwnerView("G60_ITENS"	,"ID_PASTA1")
	oView:AddOtherObject("TREE_G5X" , {|oPanel| Tur20RegApl(oPanel,@aTree,@oTree,'G5V_FIELDS')} )
	oView:SetOwnerView("TREE_G5X"	,"ID_PASTA2")
	
	oStrG60:RemoveField("G60_CODACO")
	oStrG60:RemoveField("G60_CODREV")
	
	lTemReg := .T.	
	
ElseIf cOpcAcordo == "C05" //Combo Transaction FEE
	oView:AddGrid("G61_ITENS" 	,oStrG61,"G61_ITENS")
	oView:AddIncrementField("G61_ITENS","G61_ITEM")
	
	oView:CreateFolder('PASTAS','ITENS')
	oView:AddSheet('PASTAS','PASTA1',STR0018)  //'Combo Transaction FEE'
	oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
	oView:AddSheet('PASTAS','PASTA2',STR0014)  //'Regras de Aplicacao'
	
	oView:CreateHorizontalBox('ID_PASTA2',100,,,'PASTAS', 'PASTA2' )
	oView:SetOwnerView("G61_ITENS"	,"ID_PASTA1")
	oView:AddOtherObject("TREE_G5X" , {|oPanel| Tur20RegApl(oPanel,@aTree,@oTree)} )
	oView:SetOwnerView("TREE_G5X"	,"ID_PASTA2")
	
	oStrG61:RemoveField("G61_CODACO")
	oStrG61:RemoveField("G61_CODREV")	
	
ElseIf cOpcAcordo $ "C06|C07|C08|C09|C10|C11|C12"  //Repasse ou Desconto ou Taxa Agência ou Markup ou Taxa Reembolso ou Taxa DU ou Crédito Não Tributável
	oView:CreateFolder('PASTAS','ITENS')
	oView:AddSheet('PASTAS','PASTA1',STR0014)  //'Regras de Aplicacao'
	oView:CreateHorizontalBox('ID_PASTA1',100,,,'PASTAS', 'PASTA1' )
	oView:AddOtherObject("TREE_G5X" , {|oPanel| Tur20RegApl(oPanel,@aTree,@oTree,'G5V_FIELDS')} )
	oView:SetOwnerView("TREE_G5X"	,"ID_PASTA1")
	
	lTemReg := .T.
EndIf

//Acesso a rotina de REGRA DE APLICACAO PADRAO
If lTemReg
	oView:AddUserButton( STR0038, 'CLIPS', {|oView| Tur20RegPad()} ) //"Regra de Aplicação Padrão"
EndIf

Return(oView)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33TpAco
	Funcao de escolha do tipo de acordo para carregar a VIEW especifica

@sample 	Tura33TpAco() 
@param		Nenhum
@return	cOpcAcordo
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Function Tura33TpAco()

Local oDlg      	:= Nil
Local oCmb      	:= Nil
Local lOpc			:= .F.
Local aOpcoes   	:= {}
Local nOpcDlg   	:= 1
Local cTipo		    := "C%"
Local cAliasTRB    	:= GetNextAlias() 
Local cQuery    	:= ""
Local aArea     	:= GetArea()
Local cOpAco		:= ""

nOpcDlg := 0

cQuery := " SELECT G8B_CODIGO, G8B_DESCRI, G8B_TIPO "
cQuery += " FROM "+ RetSqlName("G8B") + " G8B "         // Tabela - Cadastro de Clientes Complemento     
cQuery += " WHERE G8B_FILIAL = '" +xFilial("G8B")+"'"   
cQuery += " AND G8B_CODIGO LIKE ('" + cTipo + "')"
cQuery += " AND D_E_L_E_T_ = ' '"
cQuery += " ORDER BY G8B_CODIGO"   

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cAliasTRB, .F., .T. )

//Monta array da consulta
IF !Empty(cQuery)
	WHILE (cAliasTRB)->(!Eof())
    	Aadd(aOpcoes,(cAliasTRB)->G8B_CODIGO+" - "+(cAliasTRB)->G8B_DESCRI)
        (cAliasTRB)->(dbSkip())
  	ENDDO
(cAliasTRB)->(DBCloseArea())
ENDIF

Define MsDialog oDlg TITLE STR0009 FROM 000, 000 To 130, 300 Pixel //'Opcoes de Acordos'	
	@ 015,003 SAY STR0010 OF oDlg PIXEL SIZE 120,9 //'Selecioe o tipo de acordo:'
	@ 030,003 MSCOMBOBOX oCmb VAR cOpAco ITEMS aOpcoes OF oDlg SIZE oDlg:nClientWidth/2-5,10 PIXEL 

DEFINE SBUTTON FROM 50,003 TYPE 1 OF oDlg ENABLE ACTION (lSeek:=.T., oDlg:End())
DEFINE SBUTTON FROM 50,080 TYPE 2 OF oDlg ENABLE ACTION (cOpAco:= "000", oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED
	
If Left(cOpAco,3) == "000"
	RestArea( aArea )
	Return(Nil)
EndIf

cOpcAcordo := Left(cOpAco,3)

FWExecView( STR0004,'VIEWDEF.TURA033',3, /*oDlg*/, {||.T.} /*bCloseOk*/, {||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) //'Incluir'	

RestArea( aArea )

Return(cOpcAcordo)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33TdOk
	Validação no pré commit

@sample 	Tur33TdOk() 
@param		oModel
@return	lRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Function Tur33TdOk(oModel)

Local lRetorno   	:= .T.
Local oModelGrid 	:= Nil
Local oModC05		:= oModel:GetModel('G61_ITENS')
Local oModC04		:= oModel:GetModel('G60_ITENS')
Local oModC01		:= oModel:GetModel('G5X_ITENS')
Local oModC02		:= oModel:GetModel('G5Y_ITENS')
Local nLinhas    	:= 0
Local nUltLinha  	:= 0
Local aDados     	:= {}
Local nX			:= 0
Local nPrinc		:= 0
Local dDtIni	 	:= FWFLDGET("G5V_VIGINI")
Local dDtFim	 	:= FWFLDGET("G5V_VIGFIM")
Local cTpVal	 	:= FWFLDGET("G5V_TPVAL")
Local cBasCal	 	:= FWFLDGET("G5V_BASCAL")
Local cTpFee		:= FWFLDGET("G5V_TPFEE")

Local aAreaBkp      := GetArea()

If oModel:GetOperation() == MODEL_OPERATION_VIEW
	Return(.T.)
EndIf


If oModel:GetOperation() ==  MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
	If !(cOpcAcordo $ "C02/C03/C07") //Verifica se a base de calculo esta preenchida para o "tipo valor" =  porcentagem para todos os acordos, menos repasse.
		If cTpVal = "1" .And. Empty(cBasCal) 
			Help(,,'Tur33BasCalVazio',,STR0047,1,0) //"Para o Tipo de valor = Porcentagem, é obrigatório o preenchimento do campo Base Cálc."
			Return(.F.)		
		EndIf
	Endif
Endif

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	// validando se acordo + revisão está em apuração
	If TURXVLDG6O(cAcordoCod, cRevisao, cTpFee)
		Help( , , 'Tur33TdOk_Apuracao', , STR0059, 1, 0) 	// "Exclusão não permitida porque o acordo está em Apuração."
		Return .F.
	EndIf

	dbSelectArea("G48")
	G48->(dbSetOrder(2))
	If G48->(dbSeek(xFilial("G48")+"1"+FwFldGet("G5V_CODACO")+FwFldGet("G5V_CODREV") ))
		Help(,,'Tur33TdOk_JaUsado',,STR0041,1,0) //"Esse acordo + revisao ja foi utilizado em um ou mais registro de venda. Nao sera possivel excluir"
		Return(.F.)
	EndIf
	
	If FwFldGet("G5V_MSBLQL") == "1"
		Help(,,'Tur33TdOk_NaoAtiva',,STR0042,1,0) //"Essa revisao nao esta ATIVA. Exclua a revisao ativa antes de excluir essa revisao."
		Return(.F.)
	EndIf
EndIf


// Valida se existe pelo menos um segmento selecionado.
If lRetorno .And. !oModel:GetValue("G5V_FIELDS","G5V_CORP") .And. !oModel:GetValue("G5V_FIELDS","G5V_EVENTO") .And. !oModel:GetValue("G5V_FIELDS","G5V_LAZER")
	Help(,,'Tur33TdOk',,STR0021,1,0) //'Indique ao menos um segmento (Corporativo, Eventos ou Lazer)'
	Return(.F.)
EndIf

// Combo Transaction - Verifica se existe mais de um registro definido como principal
If  cOpcAcordo == "C05" //Combo Transaction FEE
	For nX := 1 to oModC05:Length()
		oModC05:GoLine(nX)
		If (AllTrim(oModC05:GetValue("G61_PRINCI"))) == "1" .and. !oModC05:IsDeleted()
			nPrinc:= (nPrinc)+1	
		EndIf    
	Next nX
	If nPrinc >= 2
		Help(,,'Tur33TdOk',,STR0033,1,0) //'É permitido a inclusão apenas de um registro como Principal. '
		lRetorno := .F.
	EndIf
EndIf		
			
// Field - Valida se Data Inicial é menor que a Data Final
If !Empty(dDtIni) .AND. !Empty(dDtFim)
	If dDtIni > dDtFim
		Help(,,'Tur33TdOk',,STR0034,1,0) // "A data do campo 'Vigência De' deve ser menor que a data do campo Vigência Até"
		Return(.F.)
	EndIf
Endif

//Valida a regra de aplicacao PADRAO x regra definida pelo usuario
If oModel:GetValue("G5V_FIELDS","G5V_TPFEE") == "C01" .or. oModel:GetValue("G5V_FIELDS","G5V_TPFEE") == "C04" .or. ;
   oModel:GetValue("G5V_FIELDS","G5V_TPFEE") == "C05" .or. oModel:GetValue("G5V_FIELDS","G5V_TPFEE") == "C07" .or. ;
   oModel:GetValue("G5V_FIELDS","G5V_TPFEE") == "C08" 
	If !Tura20RegPad(aTree)
		Help(,,'Tur33TdOk',,STR0039,1,0) //"Regra de aplicacao nao obedece aos criterios minimos da regra de aplicacao padrao."
		Return(.F.)
	EndIf
Endif

//Obrigatoriedade conforme classificacao
If lRetorno
	If FwFldGet("G5V_TPFEE") == "C01" 
		If (Empty(FwFldGet("G5V_DESCRI")))
			lRetorno := .F.
		Else
			For nLinhas := 1 To oModC01:Length()
				oModC01:GoLine(nLinhas)
				If oModC01:isDeleted()
					Loop
				EndIf
				
				If Empty(FwFldGet("G5X_DESTIN")) .Or. Empty(FwFldGet("G5X_ASSIST")) .Or. Empty(FwFldGet("G5X_TPVAL")) .Or. (Empty(FwFldGet("G5X_BASCAL")) .AND. FwFldGet("G5X_TPVAL")=='1') .Or. FwFldGet("G5X_VALOR") <= 0
					lRetorno := .F.
					Exit
				EndIf 
			Next nLinhas
		EndIf
	EndIf
	
	If !lRetorno
		Help(,,'Tur33TdOk_C01',,STR0043,1,0) //"Para essa classificacao de acordo, alguns campos obrigatorios nao foram informados (Destino, Modalidade, Tipo Valor, Base Calculo e Valor)"
	EndIf
	
EndIf

RestArea(aAreaBkp)
				
Return(lRetorno)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33Cmt
	Validação no pré commit

@sample 	Tur33TdOk() 
@param		oModel,aTreeCont
@return	lRet
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Function Tur33Cmt(oModel,aTreeCont)
Local lRet       := .F.

Begin Transaction

	lRet := FwFormCommit(oModel,,,,, { |oModel| Tur33Commt(oModel, aTreeCont)})

End Transaction

Return lRet

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
	Inicializa Dados

@sample 	InitDados() 
@param		oModel,aTreeCont
@return	
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function InitDados ( oModel, aTreeCont )

Local cTpFee  := ''
Local lApura  := .F.

If IsInCallStak("Tura33Rev") .And. lRevisao
	cAcordoCod	:= G5V->G5V_CODACO
	cRevisao	:= G5V->G5V_CODREV
	cTpFee		:= G5V->G5V_TPFEE
Else
	
	If oModel:GetOperation() == MODEL_OPERATION_INSERT 
		
		If ( IsInCallStak("Tura33Rev") )
		
			cAcordoCod	:= G5V->G5V_CODACO
			cRevisao	:= G5V->G5V_CODREV
			cTpFee		:= G5V->G5V_TPFEE
			
			lApura := TURXVLDG6O(cAcordoCod, cRevisao, cTpFee)
		
		Else	//Se não houver apuração ou revisão, será gerado um novo acordo.
		
			cAcordoCod	:= M->G5V_CODACO
			cRevisao	:= M->G5V_CODREV
			cTpFee		:= M->G5V_TPFEE
			
		Endif
			
	Else
		
		cAcordoCod	:= G5V->G5V_CODACO
		cRevisao	:= G5V->G5V_CODREV
		cTpFee		:= G5V->G5V_TPFEE
		
	EndIf
	
EndIf

Tur20LoadTree(oModel,"G5V_FIELDS",@aTreeCont,'G5V_CODACO','1','G5V_CODREV', @cAcordoCod,@cRevisao)

// Verifica se é uma Alteração / Revisão para inicializar a tela com os dados da revisão
If IsInCallStak("Tura33Rev") .And. (lRevisao .Or. lApura) 
	oModel:GetModel("G5V_FIELDS"):LoadValue("G5V_CODACO",cAcordoCod )
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_CODREV",	Soma1(cRevisao))
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_TPFEE", 	cOpcAcordo)
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_TPACO", 	Posicione("G8B",1,xFilial("G8B")+cOpcAcordo,"G8B_TIPO"))
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_DTALT",	dDataBase)
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_USERAL",	SubStr(cUsuario,7,15))
	RollBackSx8()
EndIf

// Na inclusão de um registro já carrega campos de acordo com o tipo de acordo escolhido	
If oModel:GetOperation() == MODEL_OPERATION_INSERT
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_TPACO", 	Posicione("G8B",1,xFilial("G8B")+cOpcAcordo,"G8B_TIPO"))
	oModel:GetModel("G5V_FIELDS"):SetValue("G5V_TPFEE", 	cOpcAcordo)
EndIf

oModel:GetModel("G5V_FIELDS"):GetStruct():SetProperty('G5V_TPFEE', MODEL_FIELD_WHEN ,{|x| .F. })

Return(Nil)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} LinhaOk
Valida as inclusões de linha no grid dos acordos.

@sample 	LinhaOk() 
@param		oModelGrid,nLinhaAtual,cTabGrid
@return	    lRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function LinhaOk(oModelGrid,nLinhaAtual,cTabGrid)

Local lRetorno := .T.
Local nLinhas  := 0
Local aDadosBkp:= {}
Local cMensagem:= ''
Local nLinhaPos:= 0
Local nX       := 0

// Transaction 
If cTabGrid == "G5X"
	
	//+---------------------------------------------------------------
	// Caso a Modalidade seja "99" (Todos),  Valida se já há um grupo 
	// e destino no Grid- 12/01 -Leandro Heilig
	//+---------------------------------------------------------------
	
	Aadd(aDadosBkp,oModelGrid:GetValue("G5X_DESTIN"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G5X_GRPROD"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G5X_ASSIST"))
	
	If oModelGrid:GetValue('G5X_ASSIST')=='99'
		
		For nLinhas:=1 to oModelGrid:Length()
		
			oModelGrid:GoLine(nLinhas)
			If  oModelGrid:GetValue("G5X_GRPROD") == aDadosBkp[2] .And. !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas
			
				If aDadosBkp[1] == oModelGrid:GetValue("G5X_DESTIN")
			
					Help(,,'LinhaOk',,STR0044,1,0)  //Não é permitido que um item que tenha modalidade igual a todos (G5X_ASSIST=99), tenha um cadastro com modalidade diferente para um mesmo Grupo de Produtos'
					lRetorno := .F.
					Exit
					  
				EndIf					
			
			Endif
			
		Next	
	
	Else
	
		For nLinhas:=1 to oModelGrid:Length()
		
			oModelGrid:GoLine(nLinhas)
			If  oModelGrid:GetValue("G5X_GRPROD") == aDadosBkp[2] .And. oModelGrid:GetValue("G5X_ASSIST") == '99' .And. !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas
			
				If aDadosBkp[1] == oModelGrid:GetValue("G5X_DESTIN")
			
					Help(,,'LinhaOk',,STR0044,1,0)  //Não é permitido que um item que tenha modalidade igual a todos (G5X_ASSIST=99), tenha um cadastro com modalidade diferente para um mesmo Grupo de Produtos'
					lRetorno := .F.
					Exit
					  
				EndIf					
			
			Endif
			
		Next	
	
	//
	
	Endif	
	
	
	If Tur33BasCalc(oModelGrid:GetValue("G5X_TPVAL"),oModelGrid:GetValue("G5X_BASCAL"))

		Aadd(aDadosBkp,oModelGrid:GetValue("G5X_DESTIN"))
		AAdd(aDadosBkp,oModelGrid:GetValue("G5X_GRPROD"))
		AAdd(aDadosBkp,oModelGrid:GetValue("G5X_ASSIST"))
		// Verifica se já existe Destino = todos com o mesmo Grupo de Produto / Modalidade
		If aDadosBkp[1] == "3" 
			For nLinhas := 1 To oModelGrid:Length()
				oModelGrid:GoLine(nLinhas)
				If oModelGrid:GetValue("G5X_GRPROD") == aDadosBkp[2] .And. !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas 
					If aDadosBkp[3] == oModelGrid:GetValue("G5X_ASSIST")
						Help(,,'LinhaOk',,STR0022,1,0)  //'Ja existe um outro item para o mesmo grupo de produto e modalidade marcado como destino TODOS'
						lRetorno := .F.
						Exit  
					EndIf
				EndIf
			Next nLinhas
		Else	
			For nLinhas := 1 To oModelGrid:Length()
			oModelGrid:GoLine(nLinhas)
				If oModelGrid:GetValue("G5X_DESTIN") == "3" .And. oModelGrid:GetValue("G5X_GRPROD") == aDadosBkp[2] .And. !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas 
					If aDadosBkp[3] == oModelGrid:GetValue("G5X_ASSIST")
						Help(,,'LinhaOk',,STR0022,1,0)  //'Ja existe um outro item para o mesmo grupo de produto e modalidade marcado como destino TODOS'
						lRetorno := .F.
						Exit  
					EndIf
				EndIf
			Next nLinhas
		EndIf
	Else 
		lRetorno := .F.	
	EndIf
	
	//+--------------
	// Flat Fee
	//+--------------

ElseIf cTabGrid == "G5Y"

	AAdd(aDadosBKP,oModelGrid:GetValue("G5Y_FXINI"))
	AAdd(aDadosBKP,oModelGrid:GetValue("G5Y_FXFIM"))
	
	If !oModelGrid:IsDeleted() .And. aDadosBkp[1] > aDadosBkp[2] //.And. nLinhaAtual == nLinhas
			
		Help(,,'Tura33LinOk3',,STR0045,1,0)  //'O campo "De" informado para está sequencia é maior que o campo "Até" '
		lRetorno := .F.
		Return lRetorno
							
	Endif	
	
	// Valida se Faixa Inicial é < que Faixa Final
	For nLinhas := 1 To oModelGrid:Length()	
		oModelGrid:GoLine(nLinhas)
		If nLinhas <> nLinhaAtual
		
			If !oModelGrid:IsDeleted() .And. nLinhaAtual == nLinhas + 1 .And. oModelGrid:GetValue("G5Y_FXFIM") >= aDadosBkp[1] //Sequencia imediatamente ANTERIOR a atual
				Help(,,'Tura33LinOk3',,STR0025,1,0)  //'Faixa Inicial difere da faixa final da linha anterior + 1'
				lRetorno := .F.
				Exit  
			EndIf
			
		EndIf
	Next nLinhas
	
//+---------------------------
// Management
//+---------------------------
	
ElseIf cTabGrid == "G5Z"
	// Atualiza Totalizador do Grid
	TotalizaManagement(2)
	
//+------------------
// Success	
//+------------------

ElseIf cTabGrid == "G60"

	Aadd(aDadosBkp,oModelGrid:GetValue("G60_GRPROD"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G60_DESTIN"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G60_ASSIST"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G60_PERCDE"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G60_PERCAT"))
	
	// Valida se Percentual DE é menor que o Percentual ATE
	If aDadosBkp[4] > aDadosBkp[5]
		cMensagem := STR0052 //'O Valor do campo % DE, deve ser menor que o valor do campo % ATÉ.'
		lRetorno  := .F. 
	EndIf
	
	If lRetorno
		For nLinhas := 1 To oModelGrid:Length()
			oModelGrid:GoLine(nLinhas)
			If !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas 
			
				// Não pode haver Grupos de Produto diferentes
				If oModelGrid:GetValue("G60_GRPROD") != aDadosBkp[1] 
					cMensagem := STR0053 //'Não pode haver regras para Grupos de Produtos distintos.'
			 		lRetorno := .F.
			 		Exit
			 	EndIf
			 	
			 	// Validar se há destino 3 - Todos ou iguais / faixas diferentes
			 	If oModelGrid:GetValue("G60_DESTIN") != aDadosBkp[2]
					cMensagem := STR0054 //'Não pode haver regras para Destinos distintos.'
			 		lRetorno := .F.
			 		Exit
		 		EndIf
				
			 	// Validar se há emissao 99 - Todos ou iguais
				If oModelGrid:GetValue("G60_ASSIST") != aDadosBkp[3]     
					cMensagem := STR0055 //'Não pode haver regras para Modalidades distintas.'
		 			lRetorno := .F.
		 			Exit
			 	EndIf

				// validando atributos iguais / faixas diferentes
				If oModelGrid:GetValue("G60_GRPROD") == aDadosBkp[1] .And. ;
				   oModelGrid:GetValue("G60_DESTIN") == aDadosBkp[2] .And. ;
				   oModelGrid:GetValue("G60_ASSIST") == aDadosBkp[3]
					If aDadosBkp[4] >= oModelGrid:GetValue("G60_PERCDE") .And. aDadosBkp[4] <= oModelGrid:GetValue("G60_PERCAT") 
						cMensagem := STR0056 //'Existe um regra que atende a faixa de porcentagem informada.'
				 		lRetorno := .F.
				 		Exit
				 	End
				EndIf 
			EndIf
		Next nLinhas		
	EndIf

	If !lRetorno
		Help( , , 'LinhaOk', , cMensagem, 1, 0)
	EndIf 
	
	
// Combo Transaction	

ElseIf cTabGrid == "G61"

	AAdd(aDadosBkp,oModelGrid:GetValue("G61_DESTIN"))
	Aadd(aDadosBkp,oModelGrid:GetValue("G61_GRPROD"))
	AAdd(aDadosBkp,oModelGrid:GetValue("G61_ASSIST"))
	
	// Valida Duplicidade de Grupo de Produto com Destino = Todos
	
	For nLinhas := 1 To oModelGrid:Length()
		oModelGrid:GoLine(nLinhas)
		If oModelGrid:GetValue("G61_DESTIN")== aDadosBkp[1] .And. oModelGrid:GetValue("G61_GRPROD") == aDadosBkp[2] .And. oModelGrid:GetValue("G61_ASSIST")==aDadosBkp[3] .And. !oModelGrid:IsDeleted() .And. nLinhaAtual <> nLinhas 
			//If aDadosBkp[3] == oModelGrid:GetValue("G61_ASSIST")
				Help(,,'LinhaOk',,STR0022,1,0)  //'Ja existe um outro item para o mesmo grupo de produto e modalidade marcado como destino TODOS'
				lRetorno := .F.
				Exit  
			//EndIf
		EndIf
	Next nLinhas
				
EndIf

oModelGrid:GoLine(nLinhaAtual)

Return(lRetorno)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} TotalizaManagement
Totalizadores da tela de Management

@sample 	TotalizaManagement() 
@param		nAcao,oDialog
@return	
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Static Function TotalizaManagement(nAcao,oDialog)

Local oModel		:= FwModelActive()
Local oModelG5Z 	:= oModel:GetModel("G5Z_ITENS")
Local nCusto 		:= 0
Local nLinhas		:= 0
Local nTotal 		:= 0
Local cTpVal 		:= ""

If nAcao == 1 //Cria os totais
	@ 001,oDialog:nClientWidth/4 SAY STR0027 OF oDialog PIXEL SIZE 120,9 //'SubTotal'
	@ 001,oDialog:nClientWidth/2-75 MSGET aTotais[4] VAR aTotais[1] OF oDialog PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE 070,010	

	@ 012,oDialog:nClientWidth/4 SAY STR0028 OF oDialog PIXEL SIZE 120,9 //'Margem de Lucro'
	@ 012,oDialog:nClientWidth/2-75 MSGET aTotais[5] VAR aTotais[2] OF oDialog PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE 070,010	

	@ 023,oDialog:nClientWidth/4 SAY STR0029 OF oDialog PIXEL SIZE 120,9 //'Cobranca'
	@ 023,oDialog:nClientWidth/2-75 MSGET aTotais[6] VAR aTotais[3] OF oDialog PICTURE "@E 999,999,999.99" WHEN .F. PIXEL SIZE 070,010	

ElseIf nAcao == 2 //Ajusta os totais
	cBasapu := oModel:GetModel("G5V_FIELDS"):GetValue("G5V_BASAPU")
	cTpVal  := oModel:GetModel("G5V_FIELDS"):GetValue("G5V_TPVAL")
	nCusto  := oModel:GetModel("G5V_FIELDS"):GetValue("G5V_VALOR")
	aTotais[1] := 0
	aTotais[2] := 0
	aTotais[3] := 0
	
	// SubTotal
	For nLinhas := 1 To oModelG5Z:Length()
		oModelG5Z:GoLine(nLinhas)
		If !oModelG5Z:IsDeleted()
			nTotal += oModelG5Z:GetValue("G5Z_TOTAL")
		EndIf
	Next nLinhas
	aTotais[1] := nTotal 

	// Margem de Lucro
	If cBasapu == "3" .And. cTpVal == "1"
		aTotais[2] := (nTotal * nCusto) / 100
	ElseIf  cBasapu == "3" .And. cTpVal == "2"
		aTotais[2] := nCusto
	ElseIf cBasapu $ "1#2#4#5"
		aTotais[2] := 0
	EndIf
	
	// Cobrança
	aTotais[3] := aTotais[1] + aTotais[2]
	
	aTotais[4]:Refresh()
	aTotais[5]:Refresh()
	aTotais[6]:Refresh()
	
	Return(.T.)
	
EndIf

Return(Nil)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33BasApur
Valida a base de apuracao escolhida conforme tipo do acordo

@sample 	Tur33BasApur()
@param		nAcao,oDialog
@return	lRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Function Tur33BasApur()

Local lRetorno := .T.
Local oModel   := FwModelActive()
Local cOpcFlat := "1|2|4|5"
Local cOpcMng  := "1|3|4|5"
Local cOpcCombo := "4|5"

If (oModel:GetModel("G5V_FIELDS"):GetValue("G5V_TPFEE") == "C02" .And. !(M->G5V_BASAPU $ cOpcFlat)) .Or. ;
   (oModel:GetModel("G5V_FIELDS"):GetValue("G5V_TPFEE") == "C05" .And. !(M->G5V_BASAPU $ cOpcCombo)) .Or. ;
   (oModel:GetModel("G5V_FIELDS"):GetValue("G5V_TPFEE") == "C03" .And. !(M->G5V_BASAPU $ cOpcMng))
	
	Help(,,'Tur33BasApur',,STR0030,1,0) //'Opcao de base de apuracao invalida para o tipo desse acordo'
	lRetorno := .F.
EndIf

Return(lRetorno)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33BasCalc
Valida a base de calculo com o tipo de acordo (classificacao)

@sample 	Tur33BasCalc()
@param		
@return		lRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------

Function Tur33BasCalc(cTpVal,cBasCal)
Local lRetorno := .T.
Local nPos			:= 0
Local aArea	   	:= GetArea()
Local cClassi   	:= FWFLDGET("G5V_TPFEE")

Default cTpVal 	:= FWFLDGET("G5V_TPVAL")
Default cBasCal	:= FWFLDGET("G5V_BASCAL")

If cTpVal == "1" .And. !Empty(cBasCal)
	dbSelectArea("G8B")
	G8B->(dbSetOrder(1))
	If G8B->(dbSeek(xFilial("G8B")+cClassi))
		nPos := AScan(aNivelCli,{|x| x[1] == cBasCal})
		If nPos > 0 
			If G8B->G8B_NIVEL <= aNivelCli[nPos][3]
				Help(,,'Tur33BasCalc',,STR0040,1,0) //"Base de calculo invalida para o tipo de acordo (classificacao)"
				Return(.F.)
			EndIf
		Else
			Help(,,'Tur33BasCalc',,STR0040,1,0) //"Base de calculo invalida para o tipo de acordo (classificacao)"
			Return(.F.)
		EndIf
	Else 
		Help(,,'Tur33BasCalc',,STR0040,1,0) //"Base de calculo invalida para o tipo de acordo (classificacao)"
		Return(.F.)  
	EndIf
EndIf

RestArea(aArea)

Return(lRetorno)

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33Rev
Faz cópia da revisão

@sample 	Tura33Rev()
@param		nAcao,oDialog
@return	lRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------
Function Tura33Rev (cTab, nrecno, nOpc)

Local aArea     := GetArea() 
Local cAliasG48 := GetNextAlias()
Local lApura    := TURXVLDG6O(G5V->G5V_CODACO, G5V->G5V_CODREV, G5V->G5V_TPFEE) 

lRevisao  := .F.
lChecaRev := .T.

BeginSql Alias cAliasG48
	SELECT G48_NUMID
	FROM %Table:G48% G48
	WHERE G48_CODACD = %Exp:G5V->G5V_CODACO% AND 
	      G48_CODREC = %Exp:G5V->G5V_CODREV% AND
	      G48_CLIFOR = '1' AND 
	      G48.%NotDel%
EndSql

If (cAliasG48)->(!EOF())
	lRevisao := .T.
EndIf

If (lRevisao .Or. lApura)
	FWExecView(STR0057,"TURA033",OP_COPIA,,{|| .T.}) //"Revisão"
Else
	FWExecView(STR0005,"VIEWDEF.TURA033",4,,{|| .T.}) //"Alterar"
EndIf

(cAliasG48)->(DbCloseArea())
RestArea(aArea)

Return

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33Trigger
Gatilhos do MODEL 

@sample 	Tura33Trigger()
@param		
@return		xRetorno
@since		01/09/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------
Function Tura33Trigger(cCampo)
Local xRetorno := Nil
Local oModel   := FwModelActive()
Local aArea	 := GetArea()

If cCampo == "G5V_NIVEL"
	dbSelectArea("G8B")
	G8B->(dbSetOrder(1))
	If G8B->(dbSeek(xFilial("G8B")+M->G5V_TPFEE))
		xRetorno := G8B->G8B_NIVEL
	EndIf
ElseIf cCampo == "G5V_BASCAL"
	If M->G5V_TPVAL == "2"
		xRetorno := ""
	Else 
	 	xRetorno := M->G5V_BASCAL
	EndIf
EndIf

RestArea(aArea)

Return(xRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA34PreVl
                Realiza pré validações na linha do Grid. 

@sample            TURA34PreVl(oMdl, nLine, cAcao, cCampo)
@param                              [oMdl],objeto,Modelo de Dados a ser utilizado para a gravação dos dados.
@param                              [nLine],numerico,Linha que está sendo editada.
@param                              [cAcao],caractere,Eventos executados: DELETE;UNDELETE;CANSETVALUE,SETVALUE,ETC.
@param                              [cCampo],caractere,Nome do campo sendo editado.
@Return             logico    Resultado da Valição 
@since                 27/10/2015
@version            P12

/*/
//------------------------------------------------------------------------------
Static Function TURA33PreVl(oMdl, nLine, cAcao, cCampo)
Local lRet := .T.

If cAcao == "CANSETVALUE" .AND. ;
	cCampo == 'G5Z_VALOR' .AND. ;
	(oMdl:GetValue("G5Z_TPCALC") $ '2') .AND. ;
	(!Empty(oMdl:GetValue("G5Z_VALOR")))
                lRet := .F.
EndIf

Return( lRet )


//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33Vis
Visualiza o Acordo

@sample 	Tura33Vis()
@param		nAcao,oDialog
@return	lRetorno
@since		05/11/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------
Function Tura33Vis (cTab, nrecno, nOpc)

FWExecView( STR0003,'VIEWDEF.TURA033',1, /*oDlg*/, {||.T.} /*bCloseOk*/, {||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) //'Incluir'	

Return

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33Exc
Exclui o Acordo

@sample 	Tura33Exc()
@param		nAcao,oDialog
@return	lRetorno
@since		05/11/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------------------------
Function Tura33Exc (cTab, nrecno, nOpc)

FWExecView( STR0006,'VIEWDEF.TURA033',5, /*oDlg*/, {||.T.} /*bCloseOk*/, {||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) //'Incluir'	

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33PreOk
	
Validacao de entrada na tela 
@since		01/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur33PreOk(oModel)

Local lRetorno := .T.

If (oModel:GetOperation() <> MODEL_OPERATION_VIEW .And. oModel:GetOperation() <> MODEL_OPERATION_INSERT .And. G5V->G5V_MSBLQL == "1") .Or. lChecaRev
	If !Tura33URev()
		Help(,,'Tur33PreOk',,STR0058,1,0) //'Registro bloqueado para edicao'
		lRetorno := .F.
	EndIf
EndIf
lChecaRev := .F.
Return(lRetorno)
//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura33URev
	
Verifica se possui uma revisão mais recente
 
@since		09/12/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tura33URev()
Local aArea	    := G5V->(GetArea())
Local lRecent		:= .T.
Local cAcordo		:= G5V->G5V_CODACO
Local cRevisao	:= G5V->G5V_CODREV

dbSelectArea("G5V")
G5V->(dbSetOrder(1))
If G5V->(dbSeek(xFilial("G5V")+cAcordo+Soma1(cRevisao) ))
	lRecent := .F.
EndIf

RestArea(aArea)
	
Return	lRecent


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T33NivBCli

Carrega Array com Base de Claculo de Fornecedor e seu Nivel
@author Serviços
@since 01/06/15
@version P12

/*/
//--------------------------------------------------------------------------------------------------------------------

Function T33NivBCli()

Local nX		:= 0
Local aArea	:= GetArea()

If Len(aNivelCli) == 0
	DbSelectArea ("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE
	SX5->(DbSeek(xFilial("SX5")+'X5'))
	While SX5->(!Eof()) .And. SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"X5" 
		aAdd(aNivelCli,{AllTrim(SX5->X5_CHAVE),SX5->X5_DESCRI,""})
 		
 		nX := Len(aNivelCli)
 		
		Do Case
			Case aNivelCli[nX][1] == "01" //Tarifa                                          
				aNivelCli[nX][3] := "00"
			Case aNivelCli[nX][1] == "02" //Taxas                                                  
				aNivelCli[nX][3] := "00"
			Case aNivelCli[nX][1] == "03" //Extras                                                
				aNivelCli[nX][3] := "00"
			Case aNivelCli[nX][1] == "04" //Taxa Agencia   
				aNivelCli[nX][3] := "06"
			Case aNivelCli[nX][1] == "05" //Desconto   
				aNivelCli[nX][3] := "04"
			Case aNivelCli[nX][1] == "06" //Repasse   
				aNivelCli[nX][3] := "04"
			Case aNivelCli[nX][1] == "07" //Markup    
				aNivelCli[nX][3] := "01"
			Case aNivelCli[nX][1] == "08" //Taxa DU     
				aNivelCli[nX][3] := "00"
			Case aNivelCli[nX][1] == "09" //Receita Cliente         
				aNivelCli[nX][3] := "07"
			Case aNivelCli[nX][1] == "10" //Valor Serviço       
				aNivelCli[nX][3] := "03"
			Case aNivelCli[nX][1] == "11" //Tarifa Agencia    
				aNivelCli[nX][3] := "02"
			Case aNivelCli[nX][1] == "12" //Preço Agencia    
				aNivelCli[nX][3] := "05"
			Case aNivelCli[nX][1] == "13" //Valor Cliente 
				aNivelCli[nX][3] := "08"
			Case aNivelCli[nX][1] == "14" //Tarifa Agencia + Taxas                                   
				aNivelCli[nX][3] := "03"
			Case aNivelCli[nX][1] == "15" //Tarifa Agencia - Desconto                        
				aNivelCli[nX][3] := "05"
			Case aNivelCli[nX][1] == "16" //Repasse + Desconto       
				aNivelCli[nX][3] :=	"05"
			Case aNivelCli[nX][1] == "17" //Tarifa Agencia + Taxas - Desconto       
				aNivelCli[nX][3] :=	"05"
		EndCase
		
		SX5->(DbSkip())
	EndDo	
	
	RestArea(aArea)
EndIf 

Return()

Function T33SetTpAC( cAcordo )
	cOpcAcordo := cAcordo
Return

Function T33SetRegA( aReg )
	aTree := aReg
Return

//-----------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tur33Commt
Gravação de dados do Commit

@author paulo.barbosa
@since 12/09/2017
@version 1.0
/*/
//------------------------------------------------------------------------------------------------
Function Tur33Commt(oModel, aTreeCont)

Local lRet      	:= .T.
Local cTabGrid	:= ""
Local cTpFee		:= oModel:GetModel("G5V_FIELDS"):GetValue("G5V_TPFEE")
Local lApura		:= TURXVLDG6O(cAcordoCod, cRevisao, cTpFee)
Local oView 		:= FWViewActive()
Local aAreaG5V	:= G5V->(GetArea())

// Verifica que é uma Alteração/Revisão para bloquear o registro anterior
If IsInCallStak("Tura33Rev") .And. lRet .And. (lRevisao .Or. lApura)
	dbSelectArea("G5V")
	G5V->(dbSetOrder(1))
	If G5V->(dbSeek(xFilial("G5V")+cAcordoCod+cRevisao))
		G5V->(RecLock(("G5V"),.F.))
		G5V->G5V_MSBLQL:= "1"
		G5V->(MsUnlock())
		G5V->(dbSkip())
	EndIf
	
	cRevisao := Soma1(cRevisao)
Endif
	
// Grava as regras de aplicação
If lRet .And. Len(aTreeCont) > 0 .And. oModel:GetOperation() <> MODEL_OPERATION_VIEW
	Tur20GrvReg(oModel,aTreeCont,"G5V_FIELDS","G5V_CODACO","1","G5V_CODREV",@cAcordoCod,@cRevisao,(lRevisao .Or. lApura), oModel:GetOperation() == MODEL_OPERATION_DELETE)
	aTreeCont := {}
EndIf

//Tenta restaurar revisao anterior// Esse trecho tem que ficar por ultimo
If lRet .And. oModel:GetOperation() == MODEL_OPERATION_DELETE
	G5V->(dbSetOrder(1))
	If G5V->(dbSeek(xFilial("G5V")+FwFldGet("G5V_CODACO")+StrZero(Val(FwFldGet("G5V_CODREV"))-1,2) ))
		G5V->(RecLock("G5V",.F.))
			G5V->G5V_MSBLQL := "2"
		G5V->(MsUnLock())
	EndIf
EndIf

lRevisao := .F.
RestArea(aAreaG5V)

Return lRet