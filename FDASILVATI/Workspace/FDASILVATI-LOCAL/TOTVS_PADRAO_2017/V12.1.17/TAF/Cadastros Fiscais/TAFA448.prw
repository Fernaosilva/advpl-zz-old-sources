#INCLUDE 'PROTHEUS.CH'
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA448.CH"
 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA448
Cadastro MVC Cadastro de Recibo/Fatura         

@author Evandro dos S. Oliveira Teixeira
@since 17/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA448()

local cTitulo   := ''
local cMensagem := ''
Local oBrowse 

Private cIndOpe := '' //Varivel utilizada na consulta padrão para o documento fiscal ( TAFA062 )

if !TAFAlsInDic( "LEM",.F. )
	
	cTitulo   := "Dicionário Incompatível"
	cMensagem := "Inconsistência: O Ambiente do TAF está com o dicionário de dados incompatível com a versão dos fontes no repositório de dados. "
	cMensagem += "Para utilizar a rotina verifique os procedimentos necessários para atualização através do link abaixo:" + chr(13) + chr(10)
	cMensagem += "http://tdn.totvs.com/pages/viewpage.action?pageId=248579149"
	
	Aviso( cTitulo, cMensagem, { "Encerrar" }, 3 )
	
else

	oBrowse :=	FWmBrowse():New()

	oBrowse:SetDescription(STR0001) //"Cadastro de Recibo/Fatura"
	oBrowse:SetAlias("LEM")
	oBrowse:SetMenuDef("TAFA448")
	oBrowse:Activate()
endif

	
Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
FuncaoMVC com as opcoes de menu

@author Evandro dos S. Oliveira Teixeira
@since 17/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If (lMenuDif)
	ADD OPTION aRotina Title STR0003 Action 'VIEWDEF.TAFA448' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA448" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Evandro dos S. Oliveira Teixeira
@since 17/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel := Nil
Local oStruLEM := Nil 
Local oStruT5M := Nil 
Local oStruT51 := Nil 
Local oStruT5P := Nil
Local oStruT52 := Nil 
Local oStruT53 := Nil
Local oStruT9E := Nil
Local lReinf := TAFAlsInDic( "T9E",.F. )

oModel := MpFormModel():New("TAFA448",,, { |oModel| SaveModel(oModel) } )

oStruLEM := FWFormStruct(1,"LEM")
oStruT5M := FWFormStruct(1,"T5M")
oStruT51 := FWFormStruct(1,'T51')
oStruT5P := FWFormStruct(1,'T5P')
oStruT52 := FWFormStruct(1,'T52')
oStruT53 := FWFormStruct(1,'T53')

oModel:AddFields("MODEL_LEM", /*cOwner*/, oStruLEM)
oModel:GetModel("MODEL_LEM"):SetPrimaryKey({"LEM_NUMERO","LEM_SERIE","LEM_IDPART","LEM_DTEMIS"}) //,"LEM_IDPCRP","LEM_IDPCRA"

oModel:AddGrid('MODEL_T5M','MODEL_LEM',oStruT5M)
oModel:GetModel('MODEL_T5M'):SetUniqueLine({'T5M_IDTSER'})
oModel:SetRelation('MODEL_T5M',{{'T5M_FILIAL','xFilial("T5M")'},{"T5M_ID","LEM_ID"},{"T5M_IDPART","LEM_IDPART"},{'T5M_NUMFAT','LEM_NUMERO'}},T5M->(IndexKey(1)))
oModel:GetModel( "MODEL_T5M" ):SetOptional(.T.) 
	
oModel:AddGrid('MODEL_T51','MODEL_T5M',oStruT51)
oModel:GetModel('MODEL_T51'):SetUniqueLine({'T51_NUMPAR'})
oModel:SetRelation('MODEL_T51',{{'T51_FILIAL','xFilial("T51")'},{"T51_ID","LEM_ID"},{"T51_IDPART","LEM_IDPART"}},T51->(IndexKey(1))) 
oModel:GetModel( "MODEL_T51" ):SetOptional(.T.)
	
oModel:AddGrid('MODEL_T5P','MODEL_T51',oStruT5P)
oModel:GetModel('MODEL_T5P'):SetUniqueLine({'T5P_DTPGTO'})
oModel:SetRelation('MODEL_T5P',{{'T5P_FILIAL','xFilial("T5P")'},{"T5P_ID","LEM_ID"},{"T5P_IDPART","LEM_IDPART"},{"T5P_NUMFAT","LEM_NUMERO"},{"T5P_NUMPAR","T51_NUMPAR"}},T5P->(IndexKey(1))) 
oModel:GetModel( "MODEL_T5P" ):SetOptional(.T.)
	
oModel:AddGrid('MODEL_T52','MODEL_T5P',oStruT52)
oModel:GetModel('MODEL_T52'):SetUniqueLine({"T52_CODTRI","T52_CODPAG"})
oModel:SetRelation('MODEL_T52',{{'T52_FILIAL','xFilial("T52")'},{"T52_ID","LEM_ID"},{"T52_IDPART","LEM_IDPART"},{"T52_NUMFAT","LEM_NUMERO"},{"T52_NUMPAR","T51_NUMPAR"},{"T52_DTPGTO","T5P_DTPGTO"}},T52->(IndexKey(1))) 
oModel:GetModel( "MODEL_T52" ):SetOptional(.T.)
	
oModel:AddGrid('MODEL_T53','MODEL_LEM',oStruT53)
oModel:GetModel('MODEL_T53'):SetUniqueLine({"T53_REFREN","T53_TPINSC","T53_NRINSC"})
oModel:SetRelation('MODEL_T53',{{'T53_FILIAL','xFilial("T53")'},{"T53_ID","LEM_ID"},{"T53_IDPART","LEM_IDPART"},{"T53_NUMFAT","LEM_NUMERO"}},T53->(IndexKey(1))) 
oModel:GetModel( "MODEL_T53" ):SetOptional(.T.)

if lReinf
	oStruT9E := FWFormStruct(1,'T9E')
	oModel:AddGrid('MODEL_T9E','MODEL_LEM',oStruT9E)
	oModel:GetModel('MODEL_T9E'):SetUniqueLine({"T9E_NUMPRO", "T9E_IDSUSP", "T9E_CODTRI", "T9E_TPPROC"})
	oModel:SetRelation('MODEL_T9E',{{'T9E_FILIAL','xFilial("T9E")'},{"T9E_ID","LEM_ID"},{"T9E_IDPART","LEM_IDPART"},{"T9E_NUMFAT","LEM_NUMERO"}},T9E->(IndexKey(1)))
	oModel:GetModel( "MODEL_T9E" ):SetOptional(.T.)
endif

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Evandro dos S. Oliveira Teixeira
@since 17/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel 	:= Nil
Local oStruLEM 	:= Nil 
Local oStruT51 	:= Nil
Local oStruT52 	:= Nil
Local oStruT53	:= Nil 
Local oStruT5M	:= Nil
Local oStruT5P	:= Nil
Local oStruT9E	:= Nil 
Local oView 	:= Nil
Local cExclCmp	:= ""
Local cUsoCmp	:= ""
Local cCmpsView	:= ""
Local aCmpLEM	:= {}
Local nI		:= 0
Local lReinf 	:= TAFAlsInDic( "T9E",.F. )

oModel 	:= 	FWLoadModel('TAFA448')
oView 	:= 	FWFormView():New()
cExclCmp := ""
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )
oView:SetModel( oModel )

cExclCmp := "LEM_FILIAL|LEM_ID|LEM_STATUS|"
aCmpLEM := xFunGetSX3("LEM",cExclCmp,.T.)

For nI := 1 To Len(aCmpLEM)
	cCmpsView += AllTrim(aCmpLEM[nI][2]) + "|"
Next nI

oStruLEM := FWFormStruct(2,"LEM",{|x|AllTrim(x)$ cCmpsView } ) 
oView:AddField("VIEW_LEM",oStruLEM,"MODEL_LEM")
oView:CreateHorizontalBox("BOXH_LEM",030)
oView:SetOwnerView("VIEW_LEM","BOXH_LEM")

oStruLEM:AddGroup ("GRP_DOCUMENTO"			,STR0004	, '' , 1 )	//"Informações da Fatura/Recibo"	
oStruLEM:AddGroup ("GRP_RRA"				,STR0005	, '' , 1 )	//"Rendimentos Recebidos Acumuladamente"
oStruLEM:AddGroup ("GRP_DEMAIS_RENDIMENTOS"	,STR0006	, '' , 1 )	//"Demais Rendimentos Decorrentes de Decusão Judicial"

For nI := 1 To Len(aCmpLEM)
	If AllTrim(aCmpLEM[nI][2]) # "LEM_DPCRRA|LEM_DPRODM|" //LEM_IDPRRA|LEM_NATRRA|LEM_QTDRRA|LEM_IDPCDM|LEM_IORIRE|LEM_CNPJDM|
		oStruLEM:SetProperty(AllTrim(aCmpLEM[nI][2]),MVC_VIEW_GROUP_NUMBER ,"GRP_DOCUMENTO")
	EndIf
Next nI

//oStruLEM:SetProperty("LEM_IDPRRA" ,MVC_VIEW_GROUP_NUMBER ,"GRP_RRA")
//oStruLEM:SetProperty("LEM_DPCRRA" ,MVC_VIEW_GROUP_NUMBER ,"GRP_RRA")
//oStruLEM:SetProperty("LEM_NATRRA" ,MVC_VIEW_GROUP_NUMBER ,"GRP_RRA")
//oStruLEM:SetProperty("LEM_QTDRRA" ,MVC_VIEW_GROUP_NUMBER ,"GRP_RRA")

//oStruLEM:SetProperty("LEM_IDPCDM" ,MVC_VIEW_GROUP_NUMBER ,"GRP_DEMAIS_RENDIMENTOS")
//oStruLEM:SetProperty("LEM_DPRODM" ,MVC_VIEW_GROUP_NUMBER ,"GRP_DEMAIS_RENDIMENTOS")
//oStruLEM:SetProperty("LEM_IORIRE" ,MVC_VIEW_GROUP_NUMBER ,"GRP_DEMAIS_RENDIMENTOS")
//oStruLEM:SetProperty("LEM_CNPJDM" ,MVC_VIEW_GROUP_NUMBER ,"GRP_DEMAIS_RENDIMENTOS")
oStruLEM:RemoveField("LEM_ID")

oView:CreateHorizontalBox("BOX_CHILDRENS",070)
oView:CreateFolder("FOLDER_CHILDRENS","BOX_CHILDRENS") 

oView:AddSheet("FOLDER_CHILDRENS","ABA01",STR0010) //"Serviços/Parcelas/Pagamentos/Tributos"
oView:CreateHorizontalBox("BOXH_TIPO_SERVICO"	,025,,,"FOLDER_CHILDRENS","ABA01")
oView:CreateHorizontalBox("BOXH_PARCELAS"		,025,,,"FOLDER_CHILDRENS","ABA01")
oView:CreateHorizontalBox("BOXH_PAGAMENTOS"		,025,,,"FOLDER_CHILDRENS","ABA01")
oView:CreateHorizontalBox("BOXH_TRIBUTOS"		,025,,,"FOLDER_CHILDRENS","ABA01")

oStruT5M := FwFormStruct(2,"T5M")
oView:AddGrid("VIEW_T5M",oStruT5M,"MODEL_T5M")
oView:EnableTitleView("VIEW_T5M",STR0011) //"Tipo de Serviço"

oStruT51 := FwFormStruct(2,"T51")
oView:AddGrid("VIEW_T51",oStruT51,"MODEL_T51")
oView:EnableTitleView("VIEW_T51",STR0008) //"Parcelas da Fatura/Recibo"

oStruT5P := FwFormStruct(2,"T5P")
oView:AddGrid("VIEW_T5P",oStruT5P,"MODEL_T5P")
oView:EnableTitleView("VIEW_T5P",STR0012) //"Pagamento das Parcelas Fatura/Recibo"

oStruT52 := FwFormStruct(2,"T52")
oView:AddGrid("VIEW_T52",oStruT52,"MODEL_T52")
oView:EnableTitleView("VIEW_T52",STR0007) //"Tributos da Parcela Fatura/Recibo"

oView:AddSheet("FOLDER_CHILDRENS","ABA02",STR0009) //"Identificação dos Advogados"
oView:CreateHorizontalBox("BOXH_T53",100,,,"FOLDER_CHILDRENS","ABA02")

oStruT53 := FwFormStruct(2,"T53")
oView:AddGrid("VIEW_T53",oStruT53,"MODEL_T53")

if lReinf
	oView:AddSheet("FOLDER_CHILDRENS","ABA03",STR0013) //"Indicativo de Suspensão por processo judicial/administrativo"
	oView:CreateHorizontalBox("BOXH_T9E",100,,,"FOLDER_CHILDRENS","ABA03")
	oStruT9E := FwFormStruct(2,"T9E")
	oView:AddGrid("VIEW_T9E",oStruT9E,"MODEL_T9E")
	oStruT9E:RemoveField("T9E_IDSUSP")
endif

if TAFColumnPos("LEM_IDOBRA")
	oStruLEM:RemoveField("LEM_IDOBRA")
endif

// If TamSX3("LEM_IDCNTA")[1] == 36
// 	oStruLEM:RemoveField( "LEM_IDCNTA")
// 	oStruLEM:SetProperty( "LEM_CTACTB", MVC_VIEW_ORDEM, "31" )
// 	oStruLEM:SetProperty( "LEM_DCNTAA", MVC_VIEW_ORDEM, "32" )
// EndIf
	
If TamSX3("LEM_IDPART")[1] == 36
	oStruLEM:RemoveField( "LEM_IDPART")
	oStruLEM:SetProperty( "LEM_PARTIC", MVC_VIEW_ORDEM, "07" )
EndIf

oView:SetOwnerView("VIEW_T5M","BOXH_TIPO_SERVICO")
oView:SetOwnerView("VIEW_T51","BOXH_PARCELAS")
oView:SetOwnerView("VIEW_T5P","BOXH_PAGAMENTOS")
oView:SetOwnerView("VIEW_T52","BOXH_TRIBUTOS")  
oView:SetOwnerView("VIEW_T53","BOXH_T53")
oView:SetContinuousForm(.T.)
if lReinf
	oView:SetOwnerView("VIEW_T9E","BOXH_T9E")
endif

Return (oView)

Function TAF448Vld(cAlias,nRecno,nOpc,lJob)

local aLogErro := {}

Return aLogErro

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Denis Naves
@since 23/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction
	If nOperation == MODEL_OPERATION_UPDATE
		TAFAltStat( "LEM", " " )
	EndIf
	If FwFormCommit( oModel )
		If FindFunction('TafEndGRV') 
			TafEndGRV( "LEM","LEM_PROCID", '', LEM->(Recno()))
		EndIf
	EndIf
End Transaction

Return .T.