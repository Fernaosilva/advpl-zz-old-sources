#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "MSMGADD.CH" 
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FISA047.CH"

Static oGets,__cLineOK, oGetDados, nCount, __nOpcx

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FISA047  บAutor  ณ Vitor Felipe       บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Controle de Receita Indicada e Diferimento Contru็ใo Civil.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FISA047()

Local   oBrowse
Private EAI_MESSAGE_MVC := ""
Private aCols := {}
Private aHeader := {}
                      

IF  AliasIndic("CF7") 
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("CF7")
	oBrowse:SetDescription("Calculo de Ajustes e Diferimento")
	oBrowse:Activate()
Else
	Help("",1,"Help","Help",STR0001,1,0) //"Tabela CF7 nใo cadastrada no sistema!"           
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDef       บAutor  ณ Vitor Felipe       บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do MenuDef para o MVC                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  MenuDef()

	Local aRotina := {}
	
	ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.FISA047' OPERATION 2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.FISA047' OPERATION 3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.FISA047' OPERATION 4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FISA047' OPERATION 5 ACCESS 0 //"Excluir"
    ADD OPTION aRotina TITLE STR0006 ACTION 'FS47AJU' OPERATION 3 ACCESS 0 // "Automแtico"
		
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ModelDef      บAutor  ณ Vitor Felipe       บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do ModelDef para o MVC.                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()

	Local oModel
	Local oStructCAB := FWFormStruct( 1 , "CF7" )    
	
	oModel	:=	MPFormModel():New('FISA047MOD', ,{ |oModel| ValidForm(oModel) }  )
	
	oModel:AddFields( 'FISA047MOD' ,, oStructCAB )	
	
	oModel:SetPrimaryKey({"CF7_PROJET" },{ "CF7_PER" }, { "CF7_TPREG" })		
	
	oStructCAB:SetProperty( 'CF7_PER' 	, MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })		
	oStructCAB:SetProperty( 'CF7_PROJET', MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
	oStructCAB:SetProperty( 'CF7_TPREG' , MODEL_FIELD_WHEN	, {|| (oModel:GetOperation()==3) })
	
	oModel:SetDescription(STR0007) // "Ajustes e Diferimento"
	
Return oModel 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ViewDef       บAutor  ณ Vitor Felipe       บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao da Visualizacao para o MVC.                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()

	Local oView      := FWFormView():New()
	Local oModel     := FWLoadModel( "FISA047" )
	Local oStructCAB := FWFormStruct( 2 , "CF7" )	

	oView:SetModel(oModel)

	oView:AddField( "VIEW_CAB" , oStructCAB , 'FISA047MOD')	

	oView:CreateHorizontalBox( "CABEC" , 100 )

	oView:SetOwnerView( "VIEW_CAB" , "CABEC" )	
	
Return oView

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณAjustaSX1 ณ Autor ณ Vitor Felipe 	        ณ Data ณ08/03/2012ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณCria as perguntas necesarias para o programa                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                      ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSX1(cPerg)
Local aHelpPor 	:=	{}
Local aHelpEng 	:=	{}
Local aHelpSpa 	:=	{}

dbSelectArea("SX1")
dbSetOrder(1)

If !MsSeek(cPerg+"01")
	PutSx1(cPerg,"01","Periodo de Apura็ใo","Periodo de Apura็ใo","Periodo de Apura็ใo","mv_ch1",;
    	"C",7,0,0,"C","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

If !MsSeek(cPerg+"02")
	PutSx1(cPerg,"02","Projeto De","Projeto De","Projeto De","mv_ch2",;
    	"C",10,0,0,"C","","AF8 ","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

If !MsSeek(cPerg+"03")    
	PutSx1(cPerg,"03","Projeto Ate","Projeto Ate","Projeto Ate","mv_ch3",;
    	"C",10,0,0,"C","","AF8","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

If !MsSeek(cPerg+"04")    
	PutSx1(cPerg,"04","Contabiliza On-Line","Contabiliza On-Line","Contabiliza On-Line","mv_ch4",;
    	"N",1,0,2,"C","","","","","mv_par04","Sim","Sim","Sim","","Nใo","Nใo","Nใo","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

If !MsSeek(cPerg+"05")    
	PutSx1(cPerg,"05","Mostra Lan็amento","Mostra Lan็amento","Mostra Lan็amento","mv_ch5",;
    	"N",1,0,2,"C","","","","","mv_par05","Sim","Sim","Sim","","Nใo","Nใo","Nใo","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

Return NIL	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS46AJU   บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chamada da Fun็ใo Automatico para rotina de gera็ใo,		  บฑฑ
ฑฑบ			 ณ  automแticas para Receita Indicada e Diferimento.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

Function FS47AJU()

Local lEnd		:=	.F.
Local cPerg	   	:=	PadR("FISA047",Len(SX1->X1_GRUPO))

AjustaSx1(cPerg)

lRet := Pergunte(cPerg,.T.,STR0008) //"Informe o Perํodo dos Ajustes e Diferimento"

If lRet
	Processa({|lEnd| ProcAut(@lEnd)},,,.T.)
EndIF
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAut   บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para Busca de Valores Recebidos e Faturados.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

Static Function ProcAut(lEnd)

Local aAjuste		:= {}
Local cFiltro		:= ""
Local cAliasAF8		:= ""
Local nTipo			:= 0
Local nValLiq		:= 0
Local nDif			:= 0
Local nSaldo		:= 0
Local nDifer		:= 0
Local nTXPIS		:= SuperGetMv("MV_TXPIS",.F.,0)
Local nTXCOF		:= SuperGetMv("MV_TXCOFIN",.F.,0)
Local lRet			:= .F.
Local dDatade		:= STOD("  /  /    ")
Local dDataAte		:= STOD("  /  /    ")
Local cCampos		:= ""
Local lCumulativo	:= .F.
Local lB1AJUDIF		:= SB1->(FieldPos("B1_AJUDIF")) > 0
Local lB1TPREG		:= SB1->(FieldPos("B1_TPREG")) > 0
Local cPorjIni		:= ""
Local cPorjFim		:= ""
Local nRecebe 		:= 0
Local nFatura 		:= 0
Local nPerAnt 		:= 0
Local nRecDif		:= 0 
Local aRet			:= {}
Local cOrgPub		:= ""
Local cMVA1OP		:= SuperGetMv("MV_A1M996",.F.,"")
Local cMVB1OP		:= SuperGetMv("MV_B1M996",.F.,"")
Local cWhere		:= ""

IncProc(STR0009) //"Buscando valores de Projetos..."		

dDataDe	:= CTOD("01/"+SubStr(MV_PAR01,1,2)+"/"+SubStr(MV_PAR01,4,4))
dDataAte:= LastDay(dDatade)

cPorjIni	:= MV_PAR02 //Projeto Inicial
cPorjFim	:= MV_PAR03 //Projeto Final

dbSelectArea("AF8")                                              	
dbSetOrder(1)

dbSelectArea("SFT")
dbSetOrder(1)

dbSelectArea("SC6")
dbSetOrder(8)

dbSelectArea("SE1")
dbSetOrder(2)

#IFDEF TOP
    If (TcSrvType ()<>"AS/400")		    	
		cAliasAF8	:=	GetNextAlias()
		
		cCampos := "%"
		cWhere	 := "%"	
		If SA1->(FieldPos("A1_TPREG")) > 0
			cCampos += ",SA1.A1_TPREG "
		EndIF
		If lB1AJUDIF
			cCampos += ",SB1.B1_AJUDIF "
			cWhere	+= "SB1.B1_AJUDIF <> '2' AND" 
		EndIf
		If !Empty(cMVA1OP)
			cCampos += ", SA1."+cMVA1OP
		EndIf
		
		If !Empty(cMVB1OP)
			cCampos += ", SB1."+cMVB1OP
		EndIF
		
		IF lB1TPREG
			cCampos += ", SB1.B1_TPREG "		
		EndIF
		
		cCampos += "%"
		cWhere	 += "%"
		
    	BeginSql Alias cAliasAF8
	    	
	    	SELECT			    	 
				AF8.AF8_FILIAL, AF8.AF8_PROJET, AF8.AF8_CLIENT, AF8.AF8_LOJA,AF8.AF8_DESCRI, 
				SC6.C6_FILIAL, SC6.C6_PROJPMS, SC6.C6_CLI, SC6.C6_LOJA, SC6.C6_NOTA, SC6.C6_ITEM, SC6.C6_SERIE, SC6.C6_TES, SC6.C6_PRODUTO,
				SFT.FT_FILIAL,SFT.FT_TIPOMOV, SFT.FT_SERIE, SFT.FT_NFISCAL, SFT.FT_CLIEFOR, SFT.FT_LOJA, SFT.FT_ITEM,SFT.FT_VALCONT,SFT.FT_ENTRADA,SFT.FT_BASEPIS,SFT.FT_BASECOF,SFT.FT_CSTPIS,SFT.FT_CSTCOF,SFT.FT_CFOP,
				SE1.E1_FILIAL,SE1.E1_CLIENTE,SE1.E1_LOJA,SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO,SE1.E1_SCORGP,SE1.E1_SALDO,SE1.E1_VALOR,
				SA1.A1_COD,SA1.A1_LOJA,SA1.A1_CGC, SF4.F4_TPREG
				%Exp:cCampos%

			FROM 
				%Table:AF8% AF8														
				LEFT JOIN %Table:SC6% SC6 ON(SC6.C6_FILIAL=%xFilial:SC6%  AND SC6.C6_PROJPMS = AF8.AF8_PROJET AND SC6.C6_CLI = AF8.AF8_CLIENT AND SC6.C6_LOJA = AF8.AF8_LOJA AND SC6.%NotDel%)
				LEFT JOIN %Table:SFT% SFT ON(SFT.FT_FILIAL=%xFilial:SFT%  AND SFT.FT_TIPOMOV = 'S' AND SFT.FT_SERIE = SC6.C6_SERIE AND SFT.FT_NFISCAL = SC6.C6_NOTA AND SFT.FT_CLIEFOR = SC6.C6_CLI AND SFT.FT_LOJA = SC6.C6_LOJA AND SFT.FT_ITEM = SC6.C6_ITEM AND SFT.FT_ENTRADA>=%Exp:DToS(dDataDe)% AND SFT.FT_ENTRADA<=%Exp:DToS(dDataAte)% AND ((SFT.FT_BASEPIS > 0 OR SFT.FT_CSTPIS IN ('07','08','09','49')) OR (SFT.FT_BASECOF > 0 OR SFT.FT_CSTCOF IN ('07','08','09','49'))) AND SFT.%NotDel%)
				LEFT JOIN %Table:SE1% SE1 ON(SE1.E1_FILIAL=%xFilial:SE1%  AND SE1.E1_CLIENTE = SFT.FT_CLIEFOR AND SE1.E1_LOJA = SFT.FT_LOJA AND SE1.E1_PREFIXO = SFT.FT_SERIE AND SE1.E1_NUM = SFT.FT_NFISCAL AND SE1.E1_TIPO = 'NF' AND SE1.%NotDel%)
			    LEFT JOIN %Table:SB1% SB1 ON(SB1.B1_FILIAL=%xFilial:SB1%  AND SB1.B1_COD=SC6.C6_PRODUTO AND SB1.%NotDel%)
				LEFT JOIN %Table:SA1% SA1 ON(SA1.A1_FILIAL=%xFilial:SA1%  AND SA1.A1_COD = SC6.C6_CLI AND SA1.A1_LOJA = SC6.C6_LOJA AND SA1.%NotDel%)
				LEFT JOIN %Table:SF4% SF4 ON(SF4.F4_FILIAL=%xFilial:SF4%  AND SF4.F4_CODIGO=SC6.C6_TES AND SF4.%NotDel%)
			    
			WHERE 
				AF8.AF8_FILIAL=%xFilial:AF8%  AND
				AF8.AF8_FASE IN ('01','02','03') AND			
				AF8.AF8_AJUDIF <> '2' AND												
				(SFT.FT_CSTPIS IN ('01','02','03','05') OR
				SFT.FT_CSTCOF IN ('01','02','03','05')) AND
				(AF8.AF8_PROJET >= %Exp:cPorjIni% AND AF8.AF8_PROJET <= %Exp:cPorjFim% )AND
				%Exp:cWhere% 
				AF8.%NotDel% 				
		EndSql		
	Else	
#ENDIF
	cIndex    := CriaTrab(NIL,.F.)
	cFiltro := "AF8_FILIAL='"+xFilial("AF8")+"'.AND."
	cFiltro += "AF8_FASE $('01/02/03') .AND."
	cFiltro += "AF8_AJUDIF <> '2' .AND."
	cFiltro += "AF8_PROJET >='"+cPorjIni+"' .AND. AF8_PROJET <='"+cPorjFim+"'"

    IndRegua(cAliasAF8,cIndex,AF8->(IndexKey()),,cFiltro)
	nIndex := RetIndex("AF8")
	dbSelectArea("AF8")
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	
    dbSetOrder(nIndex+1)
    dbSelectArea(cAliasAF8)
    ProcRegua(LastRec())
    dbGoTop()
    
#IFDEF TOP
	Endif    
#ENDIF

IncProc(STR0010) //"Processando valores de Projetos..."
While !(cAliasAF8)->(Eof())
	
	lCumulativo	:=TpRegCumul(cAliasAF8)
	
	nValLiq := 0 
	nDif	:= 0
	nSaldo	:= 0
	nDifer	:= 0
	nRecebe := 0
	nFatura := 0
	nPerAnt := 0
	nRecDif	:= 0
	aRet	:= {}
	
	If (cAliasAF8)->E1_SCORGP <> "1"
   		nRecebe := (cAliasAF8)->E1_VALOR
 	Else
		nValLiq := PCValLiq(xFilial("SE1"),(cAliasAF8)->E1_PREFIXO,(cAliasAF8)->E1_NUM,(cAliasAF8)->E1_PARCELA,(cAliasAF8)->E1_CLIENTE,(cAliasAF8)->E1_LOJA,dDataDe,dDataAte)
		nValLiq := (nValLiq * ((cAliasAF8)->FT_VALCONT/(cAliasAF8)->E1_VALOR))
		nDif	:= (nValLiq/(cAliasAF8)->FT_VALCONT)
		nSaldo	:= ((SE1->E1_VALOR - nValLiq) * ((cAliasAF8)->FT_VALCONT/SE1->E1_VALOR))
		nDifer	:= (nSaldo/(cAliasAF8)->FT_VALCONT)
 		nRecebe := nValLiq
	EndIf
	
	nFatura := (cAliasAF8)->FT_VALCONT 
	
	nRecDif	:= nSaldo
	
	If nPerAnt == 0 
		aRet := FISA47PAT((cAliasAF8)->AF8_PROJET, Iif(lCumulativo,"1","2"))
		If Len(aRet) > 0
			nPerAnt := aRet[1,1] 	
		Else
			nPerAnt := 0                                                                    		
		EndIF
	EndIf
	
	If Empty((cAliasAF8)->E1_SCORGP)
		If (cAliasAF8)->(&cMVA1OP) == "1" .And. (cAliasAF8)->(&cMVB1OP) == "1"
			cOrgPub := "1"
		EndIf	
	Else
	 	cOrgPub := (cAliasAF8)->E1_SCORGP
	EndIf
	
	If nRecebe > 0 .Or. nFatura > 0 .Or. nPerAnt > 0 .Or. nRecDif > 0
		nTipo := ASCAN(aAjuste,{|x| x[2]==StrTran(MV_PAR01,"/","") .AND. x[3]==(cAliasAF8)->AF8_PROJET .AND. x[5]==Iif(lCumulativo,"1","2") })
		If nTipo == 0
			aAdd(aAjuste, {})
			nPos	:=	Len (aAjuste)
			aAdd(aAjuste[nPos], xFilial("AF8"))				//01 - Filial.
			aAdd(aAjuste[nPos], StrTran(MV_PAR01,"/",""))	//02 - Perido de Apuracao.
			aAdd(aAjuste[nPos], (cAliasAF8)->AF8_PROJET)	//03 - Projeto.
			aAdd(aAjuste[nPos], (cAliasAF8)->AF8_DESCRI)    //04 - Descri็ใo do Projeto
			aAdd(aAjuste[nPos], Iif(lCumulativo,"1","2"))   //05 - Tipo do Regime      
			aAdd(aAjuste[nPos], (cAliasAF8)->AF8_CLIENT)	//06 - Cliente.	
			aAdd(aAjuste[nPos], (cAliasAF8)->AF8_LOJA)		//07 - Loja.
			aAdd(aAjuste[nPos], (cAliasAF8)->A1_CGC)		//08 - CNPJ Cliente.		
			aAdd(aAjuste[nPos], Iif(cOrgPub <>"1","2","1"))	//09 - Tp Cliente Orgao Publico (1-Sim e 2-Nao).
			aAdd(aAjuste[nPos], 0)							//10 - Receita Indicada.
			aAdd(aAjuste[nPos], nFatura)				    //11 - Receita Faturada.
	 		aAdd(aAjuste[nPos], nRecebe)	 				//12 - Receita Recebida.
			aAdd(aAjuste[nPos], 0)							//13 - Base de Calculo do Ajuste.
			aAdd(aAjuste[nPos], nRecDif)					//14 - Receita Diferida.
			aAdd(aAjuste[nPos], nPerAnt)					//15 - Receita Diferida em Perํodos Anteriores.
			aAdd(aAjuste[nPos], "2")						//16 - Tipo de Ajuste
			aAdd(aAjuste[nPos], "  ")						//17 - Codigo da Contribui็ใo
			aAdd(aAjuste[nPos], "  ")						//18 - Codigo do Ajuste
			aAdd(aAjuste[nPos], IiF(lCumulativo,0.65,1.65))	//19 - Alํquota do PIS
			aAdd(aAjuste[nPos], 0)							//20 - Valor do Ajuste do PIS
			aAdd(aAjuste[nPos], IiF(lCumulativo,3,7.6))		//21 - Alํquota da COFINS
			aAdd(aAjuste[nPos], 0)							//22 - Valor do Ajuste da COFINS
			aAdd(aAjuste[nPos], 0)							//23 - PIS Diferido
			aAdd(aAjuste[nPos], 0)							//24 - COFINS Diferida
			aAdd(aAjuste[nPos], 0)							//25 - PIS Tributado de Perํodos Anteriores
			aAdd(aAjuste[nPos], 0)							//26 - COFINS Tributada de Perํodos Anteriores
			aAdd(aAjuste[nPos], STOD("  /  /    "))			//27 - Data de Pagamento					
		Else
	   		aAjuste[nTipo][11] += nFatura					//11 - Receita Faturada.
	 		aAjuste[nTipo][12] += nRecebe					//12 - Receita Recebida.
	   		aAjuste[nTipo][14] += nRecDif					//14 - Receita Diferida.
	  	EndIf
	 EndIf
	(cAliasAF8)->(dbSkip())
EndDo

If Len(aAjuste) > 0
	Md2047(aAjuste)
Else
	Alert(STR0011) //"Nใo foram encontrados Registros!"
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMd2047    บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Grava็ใo do aCols e aHeader e chamada da Tela.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

Function Md2047(aAjuste)

Local cUsado	:= "€€€€€€€€€€€€€€ "
Local nUsado	:= 0
Local nX		:= 0
Local aSize		:= MsAdvSize()
Local aParam	:= {aSize[7], 0, aSize[6],aSize[5]}
Local nY		:= 0
Local nRecInd	:= 0
Local aGetsD	:= {"CF7_FILIAL","CF7_PER","CF7_PROJET","CF7_DESCPR","CF7_TPREG","CF7_CLIE","CF7_LOJA","CF7_CNPJC","CF7_TPCLIE","CF7_RECIND","CF7_FAT",;
					"CF7_RECEB","CF7_BCAJUS","CF7_BCDIFE","CF7_BCDFAN","CF7_TPAJUS","CF7_CODCON","CF7_CODAJU","CF7_ALQPIS","CF7_AJUPIS",;
					"CF7_ALQCOF","CF7_AJUCOF","CF7_PISDIF","CF7_COFDIF","CF7_DFPISA","CF7_DFCOFA","CF7_DTPAG"}
Local aRet		:= {}
Local cCodCon	:= ""
Local cCodAju	:= ""


nOpcx	:=3

aHeader	:={}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("CF7")
While !EOF() .And. (x3_arquivo == "CF7")   
	AADD(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo,"TMP", x3_context })
	SX3->(dbSkip())
EndDo

//+-----------------------------------------------+
//ฆ Montando aCols para a GetDados                ฆ
//+-----------------------------------------------+

aCols	:={}

For nY := 1 to Len(aAjuste)
	aAdd(aCols, Array(Len(aHeader)+1))
	For nX := 1 to Len(aHeader)
		aCols[nY,nX] := CriaVar(aHeader[nX,2])
	Next nX
	aCols[1,Len(aHeader)+1] := .f.
   
	aCols[nY,1] := aAjuste[nY,1]
	aCols[nY,2] := aAjuste[nY,2]
	aCols[nY,3] := aAjuste[nY,3]
	aCols[nY,4] := aAjuste[nY,4]
	aCols[nY,5] := aAjuste[nY,5]
	aCols[nY,6] := aAjuste[nY,6]
	aCols[nY,7] := aAjuste[nY,7]
	aCols[nY,8] := aAjuste[nY,8]
	aCols[nY,9] := aAjuste[nY,9]
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifico se jแ existe na CF7 valor de Receita jแ gravada para perํodo, projeto e regimeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nRecInd	:=0  
	cCodCon	:= "  "
	cCodAju	:= "  "
	If CF7->(MsSeek (aAjuste[nY,1]+aAjuste[nY,2]+aAjuste[nY,3]+aAjuste[nY,5],.T.))
		nRecInd	:=  CF7->CF7_RECIND
		cCodCon	:=	CF7->CF7_CODCON
		cCodAju	:=	CF7->CF7_CODAJU
	EndIF
	
	aCols[nY,10] := aAjuste[nY,10] + nRecInd	
	aCols[nY,11] := aAjuste[nY,11]
	aCols[nY,12] := aAjuste[nY,12]
	aCols[nY,13] := aAjuste[nY,13]
	aCols[nY,14] := aAjuste[nY,14]
	aCols[nY,15] := aAjuste[nY,15] 	
	aCols[nY,16] := aAjuste[nY,16]
	aCols[nY,17] := cCodCon
	aCols[nY,18] := cCodAju
	aCols[nY,19] := aAjuste[nY,19]
	aCols[nY,20] := aAjuste[nY,20]
	aCols[nY,21] := aAjuste[nY,21]
	aCols[nY,22] := aAjuste[nY,22]
	aCols[nY,23] := aAjuste[nY,23]
	aCols[nY,24] := aAjuste[nY,24]
	aCols[nY,25] := aAjuste[nY,25]
	aCols[nY,26] := aAjuste[nY,26]
	aCols[nY,27] := aAjuste[nY,27]
	
	//Faz cแlculos cajo jแ tenha valor de Receita Indicada
	FISA47VA("",nY)		
			
Next(nY)

 
//+----------------------------------------------+
//ฆ Variaveis do Rodape do Modelo 2
//+----------------------------------------------+
nLinGetD:=0
//+----------------------------------------------+
//ฆ Titulo da Janela                             ฆ
//+----------------------------------------------+
cTitulo:= STR0007 //"Ajustes e Diferimento"

//+----------------------------------------------+
//ฆ Array com descricao dos campos do Cabecalho  ฆ
//+----------------------------------------------+
aC:={}
//+-------------------------------------------------+
//ฆ Array com descricao dos campos do Rodape        ฆ
//+-------------------------------------------------+
aR:={}
AADD(aR,{"nLinGetD" ,{235,10},"Linha:", "@E 999",,,.F.})

aCGD:={44,5,230,315}

cLinhaOk := "ExecBlock('Md2LinOk',.f.,.f.)"
cTudoOk  := "ExecBlock('Md2TudOk',.f.,.f.)"

lRet := FISA47Te(cTitulo,aC,aR,aCGD,/*5*/,/*6*/,/*7*/,aGetsD,/*9*/,"",/*10*/,aParam,.F.,GetmBrowse())

If lRet
	GravaCF7()
EndIf	

aCols := {}
aHeader := {}

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaCF7  บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Grava็ใo de valores na Tabela CF7.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

Function GravaCF7()
	Local Nx := 0

	Begin Transaction
		For nX := 1 to Len(aCols)
			If !CF7->(MsSeek (aCols[nX,1]+aCols[nX,2]+aCols[nX,3]+aCols[nX,5],.T.))
				RecLock ("CF7", .T.)
				CF7->CF7_FILIAL := aCols[nX,1]
				CF7->CF7_PER    := aCols[nX,2]
				CF7->CF7_PROJET := aCols[nX,3]
				CF7->CF7_DESCPR := aCols[nX,4]
				CF7->CF7_TPREG := aCols[nX,5]
				CF7->CF7_CLIE   := aCols[nX,6]
				CF7->CF7_LOJA   := aCols[nX,7]
				CF7->CF7_CNPJC  := aCols[nX,8]
				CF7->CF7_TPCLIE := aCols[nX,9]
				CF7->CF7_RECIND := aCols[nX,10]
				CF7->CF7_FAT    := aCols[nX,11]
				CF7->CF7_RECEB  := aCols[nX,12]
				CF7->CF7_BCAJUS := aCols[nX,13]
				CF7->CF7_BCDIFE := aCols[nX,14]
				CF7->CF7_BCDFAN := aCols[nX,15]
				CF7->CF7_TPAJUS := aCols[nX,16]
				CF7->CF7_CODCON := aCols[nX,17]
				CF7->CF7_CODAJU := aCols[nX,18]
				CF7->CF7_ALQPIS := aCols[nX,19]
				CF7->CF7_AJUPIS := aCols[nX,20]
				CF7->CF7_ALQCOF := aCols[nX,21]
				CF7->CF7_AJUCOF := aCols[nX,22]
				CF7->CF7_PISDIF := aCols[nX,23]
				CF7->CF7_COFDIF := aCols[nX,24]
				CF7->CF7_DFPISA := aCols[nX,25]
				CF7->CF7_DFCOFA := aCols[nX,26]
				CF7->CF7_DTPAG  := aCols[nX,27]
				MsUnLock ()
			Else
				RecLock ("CF7", .F.)
				CF7->CF7_RECIND := aCols[nX,10]
				CF7->CF7_FAT    := aCols[nX,11]
				CF7->CF7_RECEB  := aCols[nX,12]
				CF7->CF7_BCAJUS := aCols[nX,13]
				CF7->CF7_BCDIFE := aCols[nX,14]
				CF7->CF7_BCDFAN := aCols[nX,15]
				CF7->CF7_TPAJUS := aCols[nX,16]
				CF7->CF7_CODCON := aCols[nX,17]
				CF7->CF7_CODAJU := aCols[nX,18]
				CF7->CF7_ALQPIS := aCols[nX,19]
				CF7->CF7_AJUPIS := aCols[nX,20]
				CF7->CF7_ALQCOF := aCols[nX,21]
				CF7->CF7_AJUCOF := aCols[nX,22]
				CF7->CF7_PISDIF := aCols[nX,23]
				CF7->CF7_COFDIF := aCols[nX,24]
				CF7->CF7_DFPISA := aCols[nX,25]
				CF7->CF7_DFCOFA := aCols[nX,26]
				CF7->CF7_DTPAG  := aCols[nX,27]
				MsUnLock ()
			EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณContabiliza็ใo do Ajuste Diferimento. 752 = Inclusใo ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FIS47CTB("752")
		Next(nX)
	End Transaction
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISA47VA  บAutor  ณErick G. Dias       บ Data ณ 15/02/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que irแ fazer os cแlculos de ajustes de redu็ใo,     บฑฑ
ฑฑบ          ณajuste de acr้scimo, diferimento do perํodo, e diferimento  บฑฑ
ฑฑบ          ณde perํodo anterior, considerando Valor de Faturamento que  บฑฑ
ฑฑบ          ณo ERP irแ calcular, Valor de Recebimento que o ERP          บฑฑ
ฑฑบ          ณtamb้m irแ calcular, e valor de Receita Indicada que o      บฑฑ
ฑฑบ          ณusuแrio irแ digitar.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FISA47VA(cCampo,nPosicao)

Local nI := 0

Local nRec := 0 
Local nPos := 0 

Default nPosicao	:= 0 //Este campo serแ maior que zero no caso que a receita indicada jแ foi cadastrada anteriormente, e agora irแ atualiza os cแlculos na hora de mostrar no grid

//Se nPosicao for maior que zero, este cแlculo nใo tem origem do grid, e sim na hora de montar o grid.
If nPosicao > 0
	N:=nPosicao
EndIF

If Len(aCols) > 0
	    
	//Somente irแ processar ReadVar quando for processando digitando no grid, se for processado na hora de montar o grid nใo irแ processar ReadVar.
	If nPosicao == 0
		nRec := &( ReadVar() ) 
		nPos := aScan(aHeader,{|x| Alltrim(x[2]) == Alltrim(cCampo)})
		If nPos > 0
			aCols[N,nPos] := nRec
		EndIf 
	EndIF

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBase do Ajuste serแ igual Receita indicada - Receita Faturadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCols[N,13]	:= aCols[N,10] - aCols[N,11]

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ#################################################ณ
	//ณTratamento dos valores de ajustes da contribui็ใoณ
	//ณ#################################################ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe base de cแlculo maior que zero irแ fazer ajuste de acr้scimoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	IF aCols[N,13] > 0
		aCols[N,16]	:= "1" // Ajuste de acr้scimo	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe base for negativa, entใo deve fazer ajuste de redu็ใo, e alterar valor para positivoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ElseIF aCols[N,13] < 0  
		aCols[N,13]:=	aCols[N,13] * (-1) // Deixa valor positivo
		aCols[N,16]	:= "0" // Ajuste de redu็ใo
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe nใo valor serแ igual a zero, neste caso nใo teremos ajustesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Else
		aCols[N,16]	:= "2" // Sem ajustes
	EndIF 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValor do ajuste da contribui็ใo de PIS, seja de acr้scimo ou redu็ใo     ณ
	//ณBase de ajuste pela alํquota, arredondando para 2 casas decimais. M220   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCols[N,20]	:= Round(aCols[N,19] * (aCols[N,13]/100) ,2)		
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValor do ajuste da contribui็ใo de COFINS, seja de acr้scimo ou redu็ใoณ
	//ณBase de ajuste pela alํquota, arredondando para 2 casas decimais. M620 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCols[N,22]	:= Round(aCols[N,21] * (aCols[N,13]/100),2)		

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe cliente for ๓rgใo p๚blicoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aCols[N,9] == "1"		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ###########################################################ณ
		//ณTratamento dos valores de ajustes do Diferimento do perํodoณ
		//ณ###########################################################ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBase para diferimento do perํodo serแ Recebimento - Receita Indicadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    IF aCols[N,10] > aCols[N,12] //Se Receita indicada for maior que receita recebida
			aCols[N,14]	:= aCols[N,12] - aCols[N,10]  //Recebimento - Receita Indicada
			If aCols[N,14] < 0
				aCols[N,14]:= aCols[N,14] *(-1)
			EndIf
		Else
			aCols[N,14]	:=0	
		EndIF
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณContribui็ใo de PIS que serแ Diferida, Serแ base do Diferimento pela alํquota de PIS, valor serแ gerado em M230ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[N,23]	:= Round(aCols[N,19] * (aCols[N,14]/100),2)		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณContribui็ใo de COFINS que serแ Diferida, Serแ base do Diferimento pela alํquota de COFINS, valor serแ gerado em M630ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[N,24]	:= Round(aCols[N,21] * (aCols[N,14]/100),2)		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ####################################################################ณ
		//ณTratamento dos valores de ajustes do Diferimento de perํodo anteriorณ
		//ณ####################################################################ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	    
	/*
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBase de diferimento de perํodo anterior, serแ a diferen็a da receita indicada pelo Recebimentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IF aCols[N,10] < aCols[N,12] //Se Receita indicada for menor que receita recebida
			aCols[N,15]:= aCols[N,12] - aCols[N,10] //Base de cแlculo serแ a diferen็a do valor recebido com receita indicada		
		Else
			aCols[N,14]:= 0	//Se valor recebido nใo for maior que receita indicada, nใo hแ diferimento de perํodo anterior.
		EndIF
	*/
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValor de PIS referente a diferimento de perํodo anterior, serแ gerado no registro M300ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[N,25]	:= Round(aCols[N,15] * (aCols[N,19]/100),2)		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValor de COFINS referente a diferimento de perํodo anterior, serแ gerado no registro M700ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[N,26]	:= Round(aCols[N,15] * (aCols[N,21]/100),2)			

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe cliente for Privado nใo irแ calcular valores de Diferimento, seja no perํodo ou anteriorณ
	//ณe irแ zerar os valores de diferimento.                                                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Else		
		aCols[N,14]:= 0	 //Base diferimento no perํodo
	 	aCols[N,15]:= 0 //Base diferimento perํodo anterior
		aCols[N,23]:= 0 //Valor do PIS diferido no perํodo
		aCols[N,24]:= 0	 //Valor de COFINS diferido no perํodo	
		aCols[N,25]:= 0 //Valor de PIS diferido de perํodo anterior
		aCols[N,26]:= 0	 //Valor de COFINS diferido de perํodo anterior
	EndIF

//oGetDados:oBrowse:Refresh()

EndIf

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPCValLiq  บAutor  ณ Vitor Felipe       บ Data ณ  18/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento para retornar valor liquido do titulo        บฑฑ
ฑฑบ          ณ realizado na tabela  SE5 (Movimentos Bancarios).           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function PCValLiq(cFili,cPrefixo,cNumero,cParcela,cCliFor,cLoja,dDataDe,dDataAte)

Local cAliasSE5 := "SE5"
Local lQuery	:= .F.
Local cIndex	:= ""
Local cFiltro	:= ""
Local nIndex	:= 0
Local nValLiq	:= 0
Local lConsCmp	:= .F. 
Local nTamTit	:= TamSX3("E1_PREFIXO")[1]+TamSX3("E1_NUM")[1]+TamSX3("E1_PARCELA")[1]+1
Local cBR10925	:= SuperGetMV("MV_BR10925",.F.,"2")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Query SE5    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea(cAliasSE5)
dbSetOrder(1)
#IFDEF TOP
	If TcSrvType()<>"AS/400"

		lQuery 		:= .T.
		cAliasSE5	:= GetNextAlias()   
	
		BeginSql Alias cAliasSE5
			
			COLUMN E5_DATA AS DATE
			
			SELECT 	SE5.E5_FILIAL, SE5.E5_NUMERO, SE5.E5_DATA, SE5.E5_VALOR, SE5.E5_RECPAG, SE5.E5_TIPODOC, SE5.E5_PREFIXO, 
					SE5.E5_PARCELA, SE5.E5_MOTBX, SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_NUMCHEQ, SE5.E5_TIPO, 
					SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ, SE5.E5_DOCUMEN, SE5.E5_NATUREZ,  SE5.E5_VRETCOF, SE5.E5_VRETPIS,
					SE5.E5_VRETCSL, SE5.E5_VRETIRF, SE5.E5_VRETISS, SE5.E5_MOEDA, SE5.E5_VLJUROS, SE5.E5_VLMULTA,SE5.E5_VLDESCO

			FROM 	%table:SE5% SE5
			
			WHERE 	SE5.E5_FILIAL = %Exp:cFili% AND 	
					SE5.E5_DATA >= %Exp:dDataDe% AND 
					SE5.E5_DATA <= %Exp:dDataAte% AND 
					SE5.E5_PREFIXO = %Exp:cPrefixo% AND
					SE5.E5_NUMERO = %Exp:cNumero% AND
					SE5.E5_PARCELA = %Exp:cParcela% AND	
					SE5.E5_CLIFOR = %Exp:cCliFor% AND
					SE5.E5_LOJA = %Exp:cLoja% AND				
               		SE5.E5_TIPODOC IN ('BA','CP','VL','V2','LJ','ES') AND
					SE5.E5_MOTBX <> 'FAT' AND
					SE5.%NotDel%
					
			ORDER BY %Order:SE5%
		EndSql
	
	Else	
#ENDIF
	cIndex    := CriaTrab(NIL,.F.)
	cFiltro := "E5_FILIAL=='"+AllTrim(cFili)+"'.And."
	cFiltro += "Dtos(E5_DATA)>='" + Dtos(dDataDe) + "'.And."
	cFiltro += "Dtos(E5_DATA)<='" + Dtos(dDataAte) + "'.And."
	cFiltro += "E5_TIPODOC $('BA,CP,VL,V2,LJ,ES') .And. "
	cFiltro += "E5_MOTBX != 'FAT' .And."
	cFiltro += "E5_RECPAG=='R' "

    IndRegua(cAliasSE5,cIndex,SE5->(IndexKey()),,cFiltro)
	nIndex := RetIndex("SE5")
	dbSelectArea("SE5")
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	
    dbSetOrder(nIndex+1)
    dbSelectArea(cAliasSE5)
    ProcRegua(LastRec())
    dbGoTop()
    
#IFDEF TOP
	Endif    
#ENDIF

While !(cAliasSE5)->(Eof()) 
	//Verifica se tem baixa cancelada
 	If TemBxCanc((cAliasSE5)->E5_PREFIXO+(cAliasSE5)->E5_NUMERO+(cAliasSE5)->E5_PARCELA+(cAliasSE5)->E5_TIPO+(cAliasSE5)->E5_CLIFOR+(cAliasSE5)->E5_LOJA+(cAliasSE5)->E5_SEQ)
		(cAliasSE5)->(dbskip())
		Loop
	EndIf
	//Compensacao com NCC nao deve ser considerada para calculo do PIS/Cofins
	//MV_CRNEG --> inversao do calculo para titulo a receber
	If ((cAliasSE5)->E5_MOTBX == "CMP" .And. SUBSTR((cAliasSE5)->E5_DOCUMEN,nTamTit,3)$MV_CRNEG).Or.((cAliasSE5)->E5_TIPO$MV_CRNEG) //NCC
		(cAliasSE5)->(dbskip())
		Loop
	Endif  
	//Compensacao com RA deve ser considerada para calculo do PIS/Cofins e Liquidacao
	If (((cAliasSE5)->E5_MOTBX == "CMP" .And. SUBSTR((cAliasSE5)->E5_DOCUMEN,nTamTit,3)$MVRECANT)) .Or. ((cAliasSE5)->E5_MOTBX == "LIQ") //MVRECANT = RA
   		lConsCmp :=.T.
	Endif
	//Desconsidera Baixa por Dacao
	If !(cAliasSE5)->E5_MOTBX == "CEC" // Compensacao entre Carteiras considera na apuracao
		If !lConsCmp .And. !MovBcoBx((cAliasSE5)->E5_MOTBX,.T.)
			(cAliasSE5)->(dbskip())
			Loop
		Endif
	Endif
	//Adiciona o valor baixado + os Abatimentos - Juros e Multa + Desconto.
	If cBR10925 == "2"
		nValLiq += (cAliasSE5)->E5_VALOR + SomaAbat((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,"R",Val((cAliasSE5)->E5_MOEDA),dDataBase,(cAliasSE5)->E5_CLIFOR, (cAliasSE5)->E5_LOJA) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO
	Else
		If SaldoTiT((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_TIPO,"","R",(cAliasSE5)->E5_CLIFOR,Val((cAliasSE5)->E5_MOEDA),,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_LOJA,(cAliasSE5)->E5_FILIAL,,1) > 0
			nValLiq += (cAliasSE5)->E5_VALOR 
		Else
			nValLiq += (cAliasSE5)->E5_VALOR + SumPCC130((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_CLIFOR,(cAliasSE5)->E5_LOJA,Val((cAliasSE5)->E5_MOEDA)) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO + SomaAbat((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,"R",Val((cAliasSE5)->E5_MOEDA),dDataBase,(cAliasSE5)->E5_CLIFOR, (cAliasSE5)->E5_LOJA)
		EndIf
	EndIf
	(cAliasSE5)->(dbSkip())
EndDo          

#IFDEF TOP
	If (TcSrvType ()<>"AS/400")
		DbSelectArea (cAliasSE5)
		(cAliasSE5)->(DbCloseArea())
	Else
#ENDIF
		RetIndex("SE5")
		FErase(cIndex+OrdBagExt())
#IFDEF TOP
	EndIf
#ENDIF

Return(nValLiq)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISA47Te  บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de montagem de Tela de Interface do Usuแrio.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

FUNCTION FISA47Te(cTitulo,aC,aR,aCGD,nOpcx,cLineOk,cAllOk,aGetsGD,bF4,cIniCpos,nMax,aCordW,lDelGetD,lMaximized, aButtons)

Local nOpca:=0, i,lAllOk
Local cCampo, nX, nY, cCaption, cPict, cValid, cF3, cWhen, nLargSay, nLargGet, uConteudo, oSay, oGet
Local cBlkGet,cBlkWhen,cBlkVld, oSaveGetdad := Nil, aSvRot := Nil
Local oTop
Local oBottom
Local aObject := {}
Local aSize := {}
Local nObject
Local nAuxWidth := 0

DEFAULT cLineOk := "AllwaysTrue()"
DEFAULT cAllOk  := "AllwaysTrue()"
DEFAULT nCOunt := 0
DEFAULT nOpcx	:= 3
DEFAULT aCGD	:= {}
DEFAULT lDelGetD := .T.
DEFAULT aButtons := {}

nOpcX := Iif(nOpcX<1,3,nOpcX)
cIniCpos := Iif(cIniCpos==Nil,"",cIniCpos)
nCount++
__cLineOk := cLineOK
__nOpcx	 := nOpcx
If nCount > 1
	oSaveGetdad := oGetDados
	oSaveGetdad:oBrowse:lDisablePaint := .t.
EndIf
oGets := {}
If Type("aRotina") == "A"
	aSvRot := aClone(aRotina)
EndIf
aRotina := {}
For nX := 1 to nOpcX
	AADD(aRotina,{"","",0,nOpcx})
Next

aCGD:=Iif(Len(aCGD)==0,{34,5,128,315},aCGD)

If !Empty(bF4)
	SetKey(VK_F4,bF4)
EndIf
aCordW :=Iif(aCordW==Nil,{125,0,400,635},aCordW)

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cTitulo) FROM aCordW[1],aCordW[2] TO aCordW[3],aCordW[4] PIXEL OF oMainWnd

If ValType(lMaximized) == "L"
	oDlg:lMaximized := lMaximized
EndIf

If Len(aC) > 0

	@00,00 SCROLLBOX oTop
	Aadd(aSize,aCGD[1]+13)
	Aadd(aObject,oTop)
	nObject := 2

	For i:=1 to Len(aC)
		If Len(aC[i])==7 .Or. Len(aC[i])==8
			cCampo:=aC[i,1]
			nX:=aC[i,2,1]-13
			nY:=aC[i,2,2]
			cCaption:=Iif(Empty(aC[i,3])," ",aC[i,3])
			cPict:=Iif(Empty(aC[i,4]),Nil,aC[i,4])
			cValid:=Iif(Empty(aC[i,5]),".t.",aC[i,5])
			cF3:=Iif(Empty(aC[i,6]),NIL,aC[i,6])
			cWhen:=Iif(aC[i,7]==NIL,".t.",Iif(aC[i,7],".t.",".f."))
			cWhen := Iif(!(Str(nOpcx,1,0)$"346"),".f.",cWhen)
			cBlKSay := "{|| OemToAnsi('"+cCaption+"')}"
			oSay := TSay():New( nX+1, nY, &cBlkSay,oTop,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
			nLargSay := GetTextWidth(0,cCaption) / 1.8  // estava 2.2
			cCaption := oSay:cCaption
			
			cBlkGet := "{ | u | If( PCount() == 0, "+cCampo+","+cCampo+":= u ) }"
			cBlKVld := "{|| "+cValid+"}"
			cBlKWhen := "{|| "+cWhen+"}"
			
			If Len(aC[i])==8 .And. ValType(aC[i,8]) == "L" .And. aC[i,8]
				nAuxWidth  := CalcMemoSize(80)
				oGet := TMultiGet():New(nX,nY+nLargSay,&cBlKGet,oTop,nAuxWidth,27,,.F.,,,,.T.,,.F.,&(cBlkWhen),.F.,.F.,.F.,&(cBlkVld),,.F.,.F.,.T.)
			Else
				oGet := TGet():New( nX, nY+nLargSay,&cBlKGet,oTop,,,cPict, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,cF3,(cCampo))
			EndIf
			AADD(oGets,oGet)
		EndIf
	Next
EndIf

oGetDados:=MSGetDados():New(aCGD[1],aCGD[2],aCGD[3],aCGD[4],nOpcX,"Fis47LineOk()","AllwaysTrue()",cIniCpos,lDelGetD,aGetsGD, , ,nMax ,"F47FieldOk()")
Aadd(aObject,oGetDados:oBrowse)
Aadd(aSize,NIL)

If Len(aR) > 0

	@00,00 SCROLLBOX oBottom
	Aadd(aSize,aCordW[3]/2-aCGD[1]-aCGD[3])
	Aadd(aObject,oBottom)
	nObject := 2

	For i:=1 to Len(aR)
		If Len(aR[i])==7 .Or. Len(aR[i])==8
			cCampo:=aR[i,1]
			nX:=aR[i,2,1]-aCGD[3]
			nY:=aR[i,2,2]
			cCaption:=Iif(Empty(aR[i,3])," ",aR[i,3])
			cPict:=Iif(Empty(aR[i,4]),NIL,aR[i,4])
			cValid:=Iif(Empty(aR[i,5]),".t.",aR[i,5])
			cF3:=Iif(Empty(aR[i,6]),NIL,aR[i,6])
			cWhen:=Iif(aR[i,7]==NIL,".t.",Iif(aR[i,7],".t.",".f."))
			cWhen := Iif(!(Str(nOpcx,1,0)$"346"),".f.",cWhen)
			cBlKSay := "{|| OemToAnsi('"+cCaption+"')}"
			oSay := TSay():New( nX+1, nY, &cBlkSay,oBottom,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
			nLargSay := GetTextWidth(0,cCaption) / 1.8
			cCaption := oSay:cCaption
			
			cBlkGet := "{ | u | If( PCount() == 0, "+cCampo+","+cCampo+":= u ) }"
			cBlKVld := "{|| "+cValid+"}"
			cBlKWhen := "{|| "+cWhen+"}"

			If Len(aR[i])==8 .And. ValType(aR[i,8]) == "L" .And. aR[i,8]
				nAuxWidth  := CalcMemoSize(80)
				oGet := TMultiGet():New(nX,nY+nLargSay,&cBlKGet,oBottom,nAuxWidth,27,,.F.,,,,.T.,,.F.,&(cBlkWhen),.F.,.F.,.F.,&(cBlkVld),,.F.,.F.,.T.)
			Else
				oGet := TGet():New( nX, nY+nLargSay,&cBlKGet,oBottom,,,cPict, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,cF3,(cCampo))
			EndIf
			AADD(oGets,oGet)
		EndIf
	Next
EndIf

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nOpca:=1,lAllOk:=F47Mod2OK(cAllOk),Iif(lAllOk,oDlg:End(),nOpca:=0)},{||oDlg:End()},,aButtons),;
AlignObject(oDlg,aObject,1,nObject,aSize),oGetDados:oBrowse:Refresh())

nCount--
If nCount > 0
	oGetDados := oSaveGetDad
	oGetDados:oBrowse:lDisablePaint := .f.
EndIf
If ValType(aSvRot) == "A"
	aRotina := aClone(aSvRot)
EndIf

SetKey(VK_F4,{||Nil})

Return (nOpca==1)

Function Fis47LineOk()
Local lRet:=.t. , ni
If Str(__nOpcx,1,0)$"346"
	lRet := &__cLineOK
	For ni:= 1 to Len(oGets)
		oGets[ni]:Refresh()
	Next
EndIf
Return lRet

Function F47Mod2Ok(cAllOK)
Local lRet
lRet := Fis47LineOk()
If lRet
	lRet := &cAllOk
EndIf
Return lRet

Static Function CallMod2Obj()
Return oGetDados

Function F47FieldOk()
Local ni
For ni:= 1 to Len(oGets)
	oGets[ni]:Refresh()
Next
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpRegCumulบAutor  ณErick G. Dias       บ Data ณ  17/02/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para determinar se opera็ใo possui regime Cumulativo บฑฑ
ฑฑบ          ณou Nใo Cumulativo.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณcAlias  -> Alํas com movimenta็๕es.                         ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TpRegCumul(cAlias)

Local nMVM996TPR	:=	GetNewPar("MV_M996TPR",1)  
Local lCumulativ	:= .F.
Local lB1TPREG		:= SB1->(FieldPos("B1_TPREG")) > 0

Do Case
	//TES(SF4)
	Case nMVM996TPR == 1 		
		IF (cAlias)->F4_TPREG == "2" //Cumulativo 
			lCumulativ := .T.
		ElseIf (cAlias)->F4_TPREG == "3" //Ambos na TES -> PRODUTO			
			IF lB1TPREG .AND. (cAlias)->B1_TPREG == "2" //Cumulativo 
				lCumulativ := .T. 
			EndIF 
		EndIF 
	//PRODUTO(SB1)
	Case nMVM996TPR == 2 		
		IF lB1TPREG .AND. (cAlias)->B1_TPREG == "2" //Cumulativo 
			lCumulativ := .T. 
		EndIF 				
	//CLIENTE(SA1)
	Case nMVM996TPR == 3 								
		IF (cAlias)->A1_TPREG == "2" //Cumulativo 
			lCumulativ := .T. 
		EndIF     
EndCase

Return (lCumulativ)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISA47PAT บAutor  ณVitor Felipe        บ Data ณ 08/03/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Busca de Valores do Recebidos de Periodos        บฑฑ
ฑฑบ			 ณ	Anteriores que foram Diferidos.						      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/

Static Function FISA47PAT(cProjeto, cRegime)

Local cAliasSE5 := "SE5"
Local dDataDe	:= CTOD("01/"+SubStr(MV_PAR01,1,2)+"/"+SubStr(MV_PAR01,4,4))
Local dDataAte	:= LastDay(dDatade)
Local lConsCmp	:= .F.
Local nValPerA	:= 0
Local lTpReg	:= .F.
Local cCampo	:= SuperGetMv("MV_996TPREG",.F.,"") 
Local cCampos	:= ""
Local aRet		:= {}
Local nPos		:= 0
Local cBR10925	:= SuperGetMV("MV_BR10925",.F.,"2")
Local cIndex	:= ""
Local cFiltro	:= ""
Local nIndex	:= 0
Local lB1TPREG 	:= SB1->(FieldPos("B1_TPREG")) > 0

Default cProjeto := ""
Default cRegime := ""

dbSelectArea(cAliasSE5)
dbSetOrder(1)

#IFDEF TOP
	If TcSrvType()<>"AS/400"
        
		cCampos := "%"
		If SA1->(FieldPos("A1_TPREG")) > 0
			cCampos += ",SA1.A1_TPREG "
		EndIF
		
		IF lB1TPREG
			cCampos += ",SB1.B1_TPREG "		
		EndIF
		
		cCampos += "%" 

		cAliasSE5	:= GetNextAlias()   

		BeginSql Alias cAliasSE5
			
			COLUMN E5_DATA AS DATE
			COLUMN E1_EMISSAO AS DATE
			
			SELECT 	SE5.E5_FILIAL, SE5.E5_NUMERO, SE5.E5_DATA, SE5.E5_VALOR, SE5.E5_RECPAG, SE5.E5_TIPODOC, SE5.E5_PREFIXO,	SE5.E5_PARCELA, 
					SE5.E5_MOTBX, SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_NUMCHEQ, SE5.E5_TIPO, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ,
					SE5.E5_DOCUMEN, SE5.E5_NATUREZ, SE5.E5_VLJUROS, SE5.E5_VLMULTA, SE5.E5_VLDESCO,
					SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_EMISSAO, SE1.E1_SCORGP,
					SC6.C6_FILIAL, SC6.C6_NOTA, SC6.C6_SERIE, SC6.C6_CLI, SC6.C6_LOJA, SC6.C6_PROJPMS,SC6.C6_PRODUTO,SF4.F4_TPREG
					%Exp:cCampos%
					
			FROM 	%table:SE5% SE5
					LEFT JOIN %Table:SE1% SE1 ON(SE1.E1_FILIAL=%xFilial:SE1% AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_NUM = SE5.E5_NUMERO AND SE1.E1_TIPO = 'NF' AND SE1.E1_CLIENTE = SE5.E5_CLIFOR AND SE1.E1_LOJA = SE5.E5_LOJA AND SE1.%NotDel%)
					LEFT JOIN %Table:SC6% SC6 ON(SC6.C6_FILIAL=%xFilial:SC6% AND SC6.C6_NOTA = SE5.E5_NUMERO AND SC6.C6_SERIE = SE5.E5_PREFIXO AND SC6.C6_CLI = SE5.E5_CLIFOR AND SC6.C6_LOJA = SE1.E1_LOJA AND SC6.%NotDel%)
				    LEFT JOIN %Table:SB1% SB1 ON(SB1.B1_FILIAL=%xFilial:SB1%  AND SB1.B1_COD=SC6.C6_PRODUTO AND SB1.%NotDel%)
				    LEFT JOIN %Table:SA1% SA1 ON(SA1.A1_FILIAL=%xFilial:SA1%  AND SA1.A1_COD = SC6.C6_CLI AND SA1.A1_LOJA = SC6.C6_LOJA AND SA1.%NotDel%)
				    LEFT JOIN %Table:SF4% SF4 ON(SF4.F4_FILIAL=%xFilial:SF4%  AND SF4.F4_CODIGO=SC6.C6_TES AND SF4.%NotDel%)
							
			WHERE 	SE5.E5_FILIAL = %xFilial:SE5% AND 	
					SE5.E5_DATA >= %Exp:dDataDe% AND 
					SE5.E5_DATA <= %Exp:dDataAte% AND 
				    SE5.E5_TIPODOC IN ('BA','CP','VL','V2','LJ','ES') AND
					SE5.E5_MOTBX <> 'FAT' AND
					SE1.E1_EMISSAO < %Exp:dDataDe% AND
					SE1.E1_SCORGP = '1' AND
					SC6.C6_PROJPMS = %Exp:cProjeto% AND
					SE5.%NotDel%
					
			ORDER BY %Order:SE5%
		EndSql
	
	Else	
#ENDIF
	cIndex    := CriaTrab(NIL,.F.)
	cFiltro := "E5_FILIAL=='"+AllTrim(cFili)+"'.And."
	cFiltro += "Dtos(E5_DATA)>='" + Dtos(dDataDe) + "'.And."
	cFiltro += "Dtos(E5_DATA)<='" + Dtos(dDataAte) + "'.And."
	cFiltro += "E5_TIPODOC $('BA,CP,VL,V2,LJ,ES') .And. "
	cFiltro += "E5_MOTBX != 'FAT' .And."

    IndRegua(cAliasSE5,cIndex,SE5->(IndexKey()),,cFiltro)
	nIndex := RetIndex("SE5")
	dbSelectArea("SE5")
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	
    dbSetOrder(nIndex+1)
    dbSelectArea(cAliasSE5)
    ProcRegua(LastRec())
    dbGoTop()
    
#IFDEF TOP
	Endif    
#ENDIF

While !(cAliasSE5)->(Eof()) 
	//Verifica se tem baixa cancelada
 	If TemBxCanc((cAliasSE5)->E5_PREFIXO+(cAliasSE5)->E5_NUMERO+(cAliasSE5)->E5_PARCELA+(cAliasSE5)->E5_TIPO+(cAliasSE5)->E5_CLIFOR+(cAliasSE5)->E5_LOJA+(cAliasSE5)->E5_SEQ)
		(cAliasSE5)->(dbskip())
		Loop
	EndIf
	//Compensacao com NCC nao deve ser considerada para calculo do PIS/Cofins
	//MV_CRNEG --> inversao do calculo para titulo a receber
	If ((cAliasSE5)->E5_MOTBX == "CMP" .And. SUBSTR((cAliasSE5)->E5_DOCUMEN,nTamTit,3)$MV_CRNEG).Or.((cAliasSE5)->E5_TIPO$MV_CRNEG) //NCC
		(cAliasSE5)->(dbskip())
		Loop
	Endif  
	//Compensacao com RA deve ser considerada para calculo do PIS/Cofins e Liquidacao
	If (((cAliasSE5)->E5_MOTBX == "CMP" .And. SUBSTR((cAliasSE5)->E5_DOCUMEN,nTamTit,3)$MVRECANT)) .Or. ((cAliasSE5)->E5_MOTBX == "LIQ") //MVRECANT = RA
   		lConsCmp :=.T.
	Endif
	//Desconsidera Baixa por Dacao
	If !(cAliasSE5)->E5_MOTBX == "CEC" // Compensacao entre Carteiras considera na apuracao
		If !lConsCmp .And. !MovBcoBx((cAliasSE5)->E5_MOTBX,.T.)
			(cAliasSE5)->(dbskip())
			Loop
		Endif
	Endif
    
    lTpReg :=  TpRegCumul(cAliasSE5)
    If lTpReg .AND. cRegime == "1"
		If cBR10925 == "2"
			nValLiq += (cAliasSE5)->E5_VALOR + SomaAbat((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,"R",Val((cAliasSE5)->E5_MOEDA),dDataBase,(cAliasSE5)->E5_CLIFOR, (cAliasSE5)->E5_LOJA) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO
		Else
			If SaldoTiT((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_TIPO,"","R",(cAliasSE5)->E5_CLIFOR,Val((cAliasSE5)->E5_MOEDA),,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_LOJA,(cAliasSE5)->E5_FILIAL,,1) > 0
				nValLiq += (cAliasSE5)->E5_VALOR
			Else
				nValLiq += (cAliasSE5)->E5_VALOR - SumPCC130((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_CLIFOR,(cAliasSE5)->E5_LOJA,Val((cAliasSE5)->E5_MOEDA)) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO
			EndIf
		EndIf
    ElseIF lTpReg ==.F. .AND. cRegime == "2"
		If cBR10925 == "2"
			nValLiq += (cAliasSE5)->E5_VALOR + SomaAbat((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,"R",Val((cAliasSE5)->E5_MOEDA),dDataBase,(cAliasSE5)->E5_CLIFOR, (cAliasSE5)->E5_LOJA) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO
		Else
			If SaldoTiT((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_TIPO,"","R",(cAliasSE5)->E5_CLIFOR,Val((cAliasSE5)->E5_MOEDA),,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_LOJA,(cAliasSE5)->E5_FILIAL,,1) > 0
				nValLiq += (cAliasSE5)->E5_VALOR
			Else
				nValLiq += (cAliasSE5)->E5_VALOR - SumPCC130((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,(cAliasSE5)->E5_DATA,(cAliasSE5)->E5_CLIFOR,(cAliasSE5)->E5_LOJA,Val((cAliasSE5)->E5_MOEDA)) - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA + (cAliasSE5)->E5_VLDESCO + SomaAbat((cAliasSE5)->E5_PREFIXO,(cAliasSE5)->E5_NUMERO,(cAliasSE5)->E5_PARCELA,"R",Val((cAliasSE5)->E5_MOEDA),dDataBase,(cAliasSE5)->E5_CLIFOR, (cAliasSE5)->E5_LOJA)
			EndIf
		EndIf
	EndIF       		
	(cAliasSE5)->(dbSkip())
	
EndDo 

aAdd(aRet,{nValPerA})

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidForm     บAutor  ณ Erick G Dias       บ Data ณ 03/0102011  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo das informa็๕es digitadas no form.                    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISA047.PRW                                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidForm(oModel)

	Local lRet		:=	.T.
	Local cPer		:=	oModel:GetValue ('FISA047MOD','CF7_PER')
	Local cProj		:=	oModel:GetValue ('FISA047MOD','CF7_PROJET')
	Local cReg		:=	oModel:GetValue ('FISA047MOD','CF7_TPREG')
	Local nOperation :=	oModel:GetOperation()   
	Local cPerg	   	:=	PadR("FISA047", Len(SX1->X1_GRUPO))

	
	If nOperation == 3 //Inclusใo/Alteracao de informa็๕es ou altera็๕es			      
		DbSelectArea("CF7")		
		CF7->(DbSetOrder(1))
		If CF7->(DbSeek(xFilial("CF7")+cPer+cProj+cReg))			
			lRet := .F.			
			Help(STR0012,1,"Help","Help","Projeto, Perํodo e Regime jแ cadastrados",1,0) //"Verifique o Cadastro"
		EndIF
	EndIf		
	
	If nOperation == 5 //Exclusao de informa็๕es ou altera็๕es.
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณContabiliza็ใo do Ajuste Diferimento. 752 = Exclusใo ณ    
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
		//	lRet := Pergunte(cPerg,.F.,STR0008,)  
		MV_PAR04 := 1
		MV_PAR05 := 1
		FIS47CTB("753") 
	EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ SumPCC130 ณ Autor ณ Vitor Felipe			 ณ Dataณ08/03/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Soma os abatimentos do PCC em caso de saldo retroativo	   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ FISA047.PRW                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function SumPCC130(cPrefixo,cNumero,cParcela,dDataRef,cCodCli,cLoja,nMoeda)

Local cAlias	:= Alias()
Local nOrdem	:= indexord()

Local nTotPcc	:= 0

DEFAULT nMoeda	:= 1

#IFDEF TOP

	cQryAlias := GetNextAlias()
	
	cCondSE1 := "% E1_FILIAL = '"+xFilial("SE1")+"' AND "
	cCondSE1 += " E1_PREFIXO = '"+cPrefixo+"' AND "
	cCondSE1 += " E1_NUM = '"+cNumero+"' AND "
	cCondSE1 += " E1_CLIENTE = '"+cCodCli+"' AND "
	cCondSE1 += " E1_LOJA = '"+cLoja+"' AND "
	cCondSE1 += " E1_TIPO IN ('PIS','COF','CSL') AND "
	cCondSE1 += " E1_EMISSAO <= '"+Dtos(dDataRef)+"' %"
	
	BeginSql alias cQryAlias
		SELECT E1_FILIAL, E1_PREFIXO, E1_NUM, E1_TIPO, E1_EMISSAO, E1_VALOR, E1_TXMOEDA, E1_MOEDA, R_E_C_N_O_ RECNO
		FROM %table:SE1% SE1
		WHERE 
		%exp:cCondSE1% AND SE1.%NotDel%
	EndSql
	
	While (cQryAlias)->( !Eof() )
		nTotPcc += xMoeda((cQryAlias)->E1_VALOR,(cQryAlias)->E1_MOEDA,nMoeda,dDataRef,,If(cPaisLoc=="BRA",(cQryAlias)->E1_TXMOEDA,0))
		(cQryAlias)->(dbSkip())		
	EndDo
	
	(cQryAlias)->(dbCloseArea())

#ELSE

	If Select("__SE1") == 0
		ChkFile("SE1",.F.,"__SE1")
	Else
		dbSelectArea("__SE1")
	EndIf
	
	dbSetOrder(1)
	dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela)
	
	While ( !Eof() .and. E1_FILIAL == xFilial("SE1") .and. E1_PREFIXO == cPrefixo .and. E1_NUM == cNumero )
		If ( AllTrim(E1_CLIENTE) == AllTrim(cCodCli) .and. AllTrim(E1_LOJA) == AllTrim(cLoja) )
			If ( E1_TIPO $  "PIS/COF/CSL" .and. E1_EMISSAO <= dDataRef )
				nTotPcc += xMoeda(E1_VALOR,E1_MOEDA,nMoeda,dDataRef,,If(cPaisLoc=="BRA",E1_TXMOEDA,0))
			EndIf
		EndIf
		dbSkip()
	EndDo
	
#ENDIF

DbSelectArea(cAlias)
DbSetOrder(nOrdem)

Return(nTotPcc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ FIS47CTB  ณ Autor ณ Vitor Felipe			 ณData ณ22/03/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Contabiliza os Valores de Diferimento e Ajustes.     	   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ FISA047.PRW                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FIS47CTB(cLanc)                                    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros      ณ
//ณ mv_par04         // Contabiliza on-line   ณ
//ณ mv_par05         // Mostra lcto Contabil  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
Local lCtbOnLine	:= Iif(MV_PAR04 == 1,.T.,.F.)
Local lDigita		:= Iif(MV_PAR05 == 1,.T.,.F.)
Local lLct752		:= lCtbOnLine .And. VerPadrao("752")
Local lLct753		:= lCtbOnLine .And. VerPadrao("753")
Local nTotalCtb		:= 0
Local cLoteCtb		:= ""
Local cArqCtb		:= ""
Local nHdlPrv		:= 0
Local c752			:= ""
Local aCT5			:= {}  
	      
Default cLanc		:= ""    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Prepara a contabilizacao On-Line. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lCtbOnLine  
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o numero do lote contabil.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX5")
	dbSetOrder(1)
	If MsSeek(xFilial()+"09FIS")
		cLoteCtb := AllTrim(X5Descri())
	Else
		cLoteCtb := "FIS "
	EndIf		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Executa um execblock.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If At(UPPER("EXEC"),X5Descri()) > 0
		cLoteCtb := &(X5Descri())
	EndIf				
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Inicializa o arquivo de contabilizacao. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nHdlPrv := HeadProva(cLoteCtb,"FISA047",Subs(cUsuario,7,6),@cArqCtb)
	IF nHdlPrv <= 0
		HELP(" ",1,"SEM_LANC")
		lCtbOnLine := .F.
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Contabilizacao dos Lancamentos de PIS/COFINS.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lLct752 .Or. lLct753 
		nTotalCtb += DetProva(nHdlPrv,cLanc,"FISA047",cLoteCtb,,,,,@c752,@aCT5)
	EndIf

	RodaProva(nHdlPrv,nTotalCtb)
	If nTotalCtb > 0
		cA100Incl(cArqCtb,nHdlPrv,1,cLoteCtb,lDigita,.F.)
	EndIf
EndIf          

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} X047Per
Funcao utilizada para validar conteudos de campos de periodos tipo
MM/AAAA.

@param       cCampo  - Campo a ser validado 
                                        
@return lRet - Estrutura
                    .T. Para validacao OK
                    .F. Para validacao NAO OK

@author Igor Braz
@since 14/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function X047Per()
Local lRet        :=    .T.
Local cCampo            :=    ReadVar()  
Local cMes        := SubStr(&cCampo,1,2)                
Local cAno        := SubStr(&cCampo,3)

If !cCampo == Nil         
      If Val(cMes) > 12 .Or. Val(cMes) == 00 .Or. Val(cAno) < 1500
          lRet          :=    .F.                                                                                   
    EndIf       
EndIf

Return lRet