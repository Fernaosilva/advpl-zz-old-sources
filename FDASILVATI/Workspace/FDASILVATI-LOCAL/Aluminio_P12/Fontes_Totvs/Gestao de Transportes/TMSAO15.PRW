#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSAO15.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TMSAO15    º Autor º  Caio Murakami     º Data º 08.05.12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Programa  º Cadastro de referencia por municipio                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º TMSAO15()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º Nil                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º SIGATMS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAO15(aRotAuto,nOpcAuto)  
Local oBrowse

Private aRotina   := MenuDef()
Private cCadastro := STR0001 //-- "Cadastro de referencia" 
Private lAuto		:= .F.

If aRotAuto == NIL
	oBrowse := FWmBrowse():New()	
	oBrowse:SetAlias( 'DAR' )   		 
	oBrowse:SetDescription( cCadastro ) 
	oBrowse:Activate()	
Else  
	lAuto := .T.
	FwMVCRotAuto(ModelDef(), "DAR", nOpcAuto, {{"MdFieldDAR",aRotAuto}},.T.,.T.) // Chamada da rotina automatica atraves do MVC
EndIf


Return NIL


//-------------------------------------------------------------------
/*MenuDef


@author  Caio Murakami
@since   08/05/2012
@version 1.0      
*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE OemToAnsi(STR0002) ACTION "PesqBrw"         OPERATION 1 ACCESS 0 // "Pesquisar"
ADD OPTION aRotina TITLE OemToAnsi(STR0003) ACTION "VIEWDEF.TMSAO15" OPERATION 2 ACCESS 0 // "Visualizar"
ADD OPTION aRotina TITLE OemToAnsi(STR0004) ACTION "VIEWDEF.TMSAO15" OPERATION 3 ACCESS 0 // "Incluir"
ADD OPTION aRotina TITLE OemToAnsi(STR0005) ACTION "VIEWDEF.TMSAO15" OPERATION 4 ACCESS 0 // "Alterar"
ADD OPTION aRotina TITLE OemToAnsi(STR0006) ACTION "VIEWDEF.TMSAO15" OPERATION 5 ACCESS 0 // "Excluir" 

Return aRotina  

//-------------------------------------------------------------------
/*ModelDef

Cadastro de referencia por municipios

@author  Caio Murakami
@since   09/04/2012
@version 1.0      
*/
//-------------------------------------------------------------------
  
Static Function ModelDef()
Local oModel     := Nil
Local oStructDAR := Nil  

oStructDAR := FwFormStruct(1,"DAR",,) 

oStructDAR:SetProperty( 'DAR_ENTIDA' , MODEL_FIELD_INIT  , {||'CC2'})  
oStructDAR:SetProperty( 'DAR_FILENT' , MODEL_FIELD_INIT  , {||xFilial('CC2')}) 
oStructDAR:SetProperty( 'DAR_ENTIDA' , MODEL_FIELD_VALID , FWBuildFeature(STRUCT_FEATURE_VALID,"TMSAO15Vld()") ) 
oStructDAR:SetProperty( 'DAR_LATITU' , MODEL_FIELD_VALID , FWBuildFeature(STRUCT_FEATURE_VALID,"TMSAO15Vld()") ) 
oStructDAR:SetProperty( 'DAR_LONGIT' , MODEL_FIELD_VALID , FWBuildFeature(STRUCT_FEATURE_VALID,"TMSAO15Vld()") ) 

oStructDAR:AddTrigger(  'DAR_ENTIDA' , 'DAR_FILENT', {||.T.},{|oModel,cField,cValue,nLine|AO15Trigg(oModel,cField,cValue,nLine,'DAR_FILENT')})
oStructDAR:AddTrigger(  'DAR_ENTIDA' , 'DAR_CODENT', {||.T.},{|oModel,cField,cValue,nLine|AO15Trigg(oModel,cField,cValue,nLine,'DAR_CODENT')})

oModel:= MpFormModel():New("TMSAO15",,{|oModel|PosVldMdl(oModel)},,/*Cancel*/)  
oModel:AddFields("MdFieldDAR",,oStructDAR,,,/*Carga*/)
oModel:SetDescription(STR0001) 								
oModel:GetModel("MdFieldDAR"):SetDescription(STR0001) 
oModel:SetPrimaryKey({"DAR_FILIAL","DAR_FILENT","DAR_ENTIDA","DAR_CODENT","DAR_LATITU","DAR_LONGIT"})

Return ( oModel )

//-------------------------------------------------------------------
/*ViewDef

Cadastro de referencia por municipios

@author  Caio Murakami
@since   09/04/2012
@version 1.0      
*/
//-------------------------------------------------------------------
      
Static Function ViewDef()
Local oView      
Local oModel     := FwLoadModel("TMSAO15")
Local oStructDAR := FwFormStruct(2,"DAR")  

//-- A mesma picture deve ser utilizada no cadastro de posicionamento
Local cPicture:= PesqPict('DAV','DAV_LATITU')

oStructDAR:SetProperty( 'DAR_LATITU' , MVC_VIEW_PICT  ,cPicture )
oStructDAR:SetProperty( 'DAR_LONGIT' , MVC_VIEW_PICT  ,cPicture )

oView := FwFormView():New()
oView:SetModel(oModel)
oView:AddField('VwFieldDAR', oStructDAR , 'MdFieldDAR') 
oView:CreateHorizontalBox('TELA',100)
oView:EnableTitleView('VwFieldDAR',cCadastro)
oView:SetOwnerView('VwFieldDAR','TELA')

Return ( oView ) 



//-------------------------------------------------------------------
/* AO15Trigg
Gatilhos dos campos da tabela DAR

@author  Caio Murakami
@since   22/05/2012
@version 1.0
*/
//-------------------------------------------------------------------

  
Static Function AO15Trigg(oModel,cField,cValue,nLine,cDest)
Local xRet 		:= Nil  

If 'DAR_ENTIDA' $ cField
	
	If 'DAR_FILENT' $ cDest		
	 	xRet := xFilial(AllTrim(cValue))
	ElseIf 'DAR_CODENT' $ cDest
		xRet := ""
	EndIf 
		
EndIf

Return xRet

//-------------------------------------------------------------------
/* PosVldMdl
Valid do Model                   
@author  Caio Murakami
@since   22/05/2012
@version 1.0
*/
//------------------------------------------------------------------- 
Static Function PosVldMdl(oModel)
Local lRet 		:= .T. 

If oModel:GetOperation() == 3
	DEFAULT M->DAR_FILENT := CriaVar('DAR_FILENT', .F.) 
	DEFAULT M->DAR_ENTIDA := CriaVar('DAR_ENTIDA', .F.) 
	DEFAULT M->DAR_CODENT := CriaVar('DAR_CODENT', .F.) 
	DEFAULT M->DAR_LATITU := CriaVar('DAR_LATITU', .F.)  
	DEFAULT M->DAR_LONGIT := CriaVar('DAR_LONGIT', .F.) 
	
	DAR->( dbSetOrder(1) )
	If DAR->( dbSeek(xFilial("DAR") + M->DAR_FILENT + M->DAR_ENTIDA + M->DAR_CODENT + M->DAR_LATITU + M->DAR_LONGIT))
		lRet := .F.
		Help("", 1, "JAGRAVADO")
	EndIf 
EndIf

Return lRet

//-------------------------------------------------------------------
/* TMSAO15Vld
Valid dos campos                
@author  Caio Murakami
@since   22/05/2012
@version 1.0
*/
//------------------------------------------------------------------- 

Function TMSAO15Vld()
Local lRet 		:= .T.    
Local cAlias	:= ""     
Local cLatitu	:= ""
Local cLongit	:= ""
Local oModel	:= FwModelActive()
Local cField	:= ReadVar()   
Local oView    := FwViewActive()

oModel := oModel:GetModel("MdFieldDAR")

If 'DAR_ENTIDA' $ cField 
	//-- Campo DAR_ENTIDA é preenchido com o alias de tabelas, por isso a verificacao AliasInDic
	cAlias := oModel:GetValue('DAR_ENTIDA')
	If !Vazio()
		If !AliasInDic(cAlias)
			lRet := .F.
			Help("",1, "REGNOIS") //Nao existe registro relacionado a este codigo.
		EndIf
   EndIf   
   
ElseIf 'DAR_LATITU' $ cField  

	cLatitu := TMSLatLong(oModel:GetValue("DAR_LATITU"))
		   
	If !(SubStr(cLatitu,1,1) $ "-;0")
	  lRet := .F.
	  Help( ,,'TMSAO1501') 
	EndIf 
	If lRet 
		oModel:SetValue("DAR_LATITU", cLatitu)
		If !lAuto
	   	oView:Refresh()  
	 	EndIf
	EndIf 
	                                                                                             
ElseIf 'DAR_LONGIT' $ cField  
  	
  	cLongit := TMSLatLong(oModel:GetValue("DAR_LONGIT")) 
  	  
	If !(SubStr(cLongit,1,1) $ "-;0")
		lRet := .F.
		Help( ,,'TMSAO1501')		
	EndIf    
	If lRet 
		oModel:SetValue("DAR_LONGIT", cLongit)  
		If !lAuto
	   	oView:Refresh()
	 	EndIf
	EndIf 

EndIf

Return lRet

//-------------------------------------------------------------------
/* TmsAO15CC2
Consulta Especifica CC2DAR
                  
@author  Caio Murakami
@since   15/06/2012
@version 1.0
*/
//------------------------------------------------------------------- 
Function TmsAO15CC2()

Local aAreaAtu    := GetArea()
Local lRet        := .T.
Local nRet        := 0
Local oModel		:= FwModelActive()
Local cEntida 		:= "" 

oModel 	:= oModel:GetModel('MdFieldDAR')
cEntida 	:= oModel:GetValue('DAR_ENTIDA')

If ('CC2' $ cEntida)         

	lRet := ConPad1(,,,"CC2",,,.F.)
	If lRet
		Var_IXB := TMS120CdUf( CC2->CC2_EST , "1") + CC2->CC2_CODMUN
	Else
		//Help(,,"NOSXB")
	EndIf	
Else 
 	lRet := ConPad1(,,,AllTrim(cEntida),,,.F.)
 	If lRet
 		dbSelectArea(cEntida)
 		dbSetOrder(1)
		Var_IXB := Substr(&(IndexKey()),Len(CC2->CC2_FILIAL)+1)
 	Else
 		//Help(,,"NOSXB")
 	EndIf
EndIf

RestArea( aAreaAtu )

Return lRet  


//-------------------------------------------------------------------
/*IntegDef

@author  Caio Murakami
@since   15/06/2012
@version 1.0      
*/
//-------------------------------------------------------------------
   

Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local aRet := {}

aRet := TMSIO15( cXML , nTypeTrans , cTypeMessage )

Return aRet   
   
 