#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "MATA996A.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MATA996A บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Controle de diferimento de PIS e COFINS.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATA996A()

	Local   oBrowse
	Private EAI_MESSAGE_MVC := ""
	
	IF  AliasIndic("CCX") 
	
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias( "CCX" )
		oBrowse:SetDescription(STR0001)//
		oBrowse:Activate()
	Else
		Help("",1,"Help",STR0002,STR0003,1,0)		
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDef       บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do MenuDef para o MVC                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                    	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณArray                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

	Local aRotina := {}
	
	
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.MATA996A' OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.MATA996A' OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.MATA996A' OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.MATA996A' OPERATION 5 ACCESS 0 //'Excluir'
	ADD OPTION aRotina TITLE STR0008 ACTION 'SLDCCXINI' 	   OPERATION 3 ACCESS 0 // Saldo inicial"
		
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ModelDef      บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao do ModelDef para o MVC                         	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()

	Local oModel
	Local oStructCAB := FWFormStruct( 1 , "CCX" )    
	
	oModel	:=	MPFormModel():New('MATA996AMOD', ,{ |oModel| ValidForm(oModel) }  )
	
	oModel:AddFields( 'MATA996AMOD' ,, oStructCAB )	
	
	oModel:SetPrimaryKey({"CCX_DOC" },{ "CCX_SERIE" },{ "CCX_CLIENT" },{ "CCX_LOJA" },{ "CCX_ITEM" })		
	
	oModel:SetDescription( STR0009 )
	
Return oModel 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ViewDef       บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicao da Visualizacao para o MVC                    	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()

	Local oView      := FWFormView():New()
	Local oModel     := FWLoadModel( "MATA996A" )
	Local oStructCAB := FWFormStruct( 2 , "CCX" )	

	oView:SetModel(oModel)

	oView:AddField( "VIEW_CAB" , oStructCAB , 'MATA996AMOD')	

	oView:CreateHorizontalBox( "CABEC" , 100 )

	oView:SetOwnerView( "VIEW_CAB" , "CABEC" )	
	
Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SLDCCXINI     บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para o botใo Saldos iniciais.                    	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function SLDCCXINI()

Local lEnd		:=	.F.
Local cPerg	   	:=	PadR("MATA996A",Len(SX1->X1_GRUPO))

dbSelectArea("SX1")
dbSetOrder(1)
If !MsSeek(cPerg+"03")
	AjustaSx1(cPerg)
EndIf

lRet := Pergunte(cPerg,.T.,STR0010) 

If lRet
	Processa({|lEnd| ProcSldCCX(@lEnd)},,,.T.)
EndIF


Return


Static Function AjustaSX1(cPerg)
Local aHelpPor 	:=	{}
Local aHelpEng 	:=	{}
Local aHelpSpa 	:=	{}

dbSelectArea("SX1")
dbSetOrder(1)
If !MsSeek(cPerg+"01")
	PutSx1(cPerg,"01","Data de:","Data de:","Data de:","mv_ch1",;
    "D",8,0,0,"C","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

If !MsSeek(cPerg+"02")
	PutSx1(cPerg,"02","Data at้:","Data at้:","Data at้:","mv_ch2",;
	"D",8,0,0,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
EndIF
    
If !MsSeek(cPerg+"03")
	PutSx1(cPerg,"03","Livro:","Livro:","Livro:","mv_ch3",;
    "C",1,0,0,"C","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)    
EndIF

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProcSldCCX    บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa valores de diferimento de perํodos anteriores. 	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                     	   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ProcSldCCX(lEnd)

Local 	cAliasSFT	:= "SFT"
Local 	cAliasSE1	:= "SE1"
Local 	cAliasSA1	:= "SA1"
Local 	cAliasSF4	:= "SF4"
Local 	cAliasSB1	:= "SB1"
Local 	cAliasSD2	:= "SD2"
Local 	cSlctSFT	:= ""
Local 	cSlctSE1	:= ""
Local   cSlctSA1	:= ""
Local   cSlctSF4	:= ""
Local   cSlctSB1	:= ""
Local 	cIndex		:= ""
Local	cFiltro		:= ""
Local 	cNrLivro	:= ""
Local   cChaveSE1	:= ""
Local 	cMv1Dupref  := &(GetMv("MV_1DUPREF"))
Local	dDataDe		:=	CToD ("//")
Local	dDataAte	:=	CToD ("//")
local 	lTop		:= .F.
local 	lAchouSE1	:= .F.
local 	lAchouSD2	:= .F.
local 	lAchouSF4	:= .F.
local 	lAchouSB1	:= .F.
Local  lB1TPREG	:= SB1->(FieldPos("B1_TPREG")) > 0
Local   nTpReg		:= 0
Local	nValLiq 	:= 0
Local	nDif	    := 0
Local	nSaldo	    := 0
Local	nDifer	    := 0
Local	nMVM996TPR	:=	GetNewPar("MV_M996TPR",1)  
Local 	aFieldDt	:= {}
Local	nX			:= 0 	

dDataDe	:=	mv_par01 
dDataAte   :=	mv_par02 
cNrLivro	:=	mv_par03

#IFDEF TOP	
	If TcSrvType() <> "AS/400"
		lTop 	:= .T.		
	Endif
#ENDIF

SE1->(dbSetOrder(2))
CCX->(dbSetOrder(4)) 
SD2->(DbSetOrder(3))
SF4->(dbSetOrder(1))
SB1->(dbSetOrder(1))
SA1->(dbSetOrder(1))

DbSelectArea (cAliasSFT)
(cAliasSFT)->(DbSetOrder (2))
#IFDEF TOP
    If (TcSrvType ()<>"AS/400")    	    	

    	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCAMPOS DA TABELA SFT PARA MONTAR A QUERY.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSlctSFT := "SFT.FT_SERIE,		SFT.FT_NFISCAL,		SFT.FT_CLIEFOR,		SFT.FT_LOJA,		SFT.FT_ITEM		,SFT.FT_ENTRADA,"
		cSlctSFT +=	"SFT.FT_EMISSAO		,SFT.FT_VALCONT,	SFT.FT_VALPIS,		SFT.FT_VALCOF,		SFT.FT_PRODUTO,"

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCampos da tabela SE1ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู               		
		cSlctSE1	:=	"SE1.E1_PREFIXO,    SE1.E1_NUM		,SE1.E1_PARCELA		,SE1.E1_CLIENTE		,SE1.E1_LOJA,    SE1.E1_VALOR, "
		cSlctSE1	+=	"SE1.E1_BAIXA, SE1.E1_SALDO,"    	    	    	

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCampos do clienteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    	If SA1->(FieldPos("A1_TPREG")) > 0
	    	cSlctSA1	:=	"SA1.A1_TPREG,"
	    EndIF
    	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCampos da TESณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
    	cSlctSF4	:=	"SF4.F4_TPREG"

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCampos do cadastro de Produtoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    	IF lB1TPREG
    		cSlctSB1	:=	", SB1.B1_TPREG"
    	EndIF
    	
		cSlctALL := cSlctSFT+cSlctSE1+cSlctSA1+cSlctSF4+cSlctSB1
		cSlctALL := "%" + cSlctALL + "%"
    	    	
    	cAliasSFT	:=	GetNextAlias()    	
	    cFiltro := "%"
		If (cNrLivro<>"*")
  			cFiltro += " SFT.FT_NRLIVRO = '" +%Exp:cNrLivro% +"' AND "
     	EndiF  
		cFiltro += "%"			
		
		aAdd(aFieldDt,"E1_BAIXA")		
		    	
    	BeginSql Alias cAliasSFT
			
			COLUMN FT_EMISSAO AS DATE
	    	COLUMN FT_ENTRADA AS DATE
	    	COLUMN FT_DTCANC AS DATE   
			
			SELECT			    
				%Exp:cSlctALL%
			FROM 
				%Table:SFT% SFT 
				LEFT JOIN %Table:SE1% SE1 ON(SE1.E1_FILIAL=%xFilial:SE1%  AND SE1.E1_CLIENTE = SFT.FT_CLIEFOR AND SE1.E1_LOJA = SFT.FT_LOJA AND (SE1.E1_PREFIXO = SFT.FT_SERIE OR SE1.E1_PREFIXO =  %Exp:cMv1Dupref% ) AND SE1.E1_NUM = SFT.FT_NFISCAL AND SE1.E1_TIPO = 'NF' AND SE1.%NotDel%)				
				LEFT JOIN %Table:SD2% SD2 ON(SD2.D2_FILIAL= %xFilial:SD2% AND SD2.D2_DOC=SFT.FT_NFISCAL AND SD2.D2_SERIE=SFT.FT_SERIE AND SD2.D2_CLIENTE=SFT.FT_CLIEFOR AND SD2.D2_LOJA=SFT.FT_LOJA AND SD2.D2_COD=SFT.FT_PRODUTO AND SD2.D2_ITEM=SFT.FT_ITEM AND SD2.%NotDel%)				
				LEFT JOIN %Table:SF4% SF4 ON(SF4.F4_FILIAL=%xFilial:SF4%  AND SF4.F4_CODIGO=SD2.D2_TES AND SF4.%NotDel%)
				LEFT JOIN %Table:SB1% SB1 ON(SB1.B1_FILIAL=%xFilial:SB1%  AND SB1.B1_COD=SFT.FT_PRODUTO AND SB1.%NotDel%)			
				LEFT JOIN %Table:SA1% SA1 ON(SA1.A1_FILIAL=%xFilial:SA1%  AND SA1.A1_COD=SFT.FT_CLIEFOR AND SA1.A1_LOJA=SFT.FT_LOJA AND SA1.%NotDel%)
			WHERE
				SFT.FT_FILIAL=%xFilial:SFT% 				AND 
				SFT.FT_TIPOMOV  = 'S'   					AND				 
				SFT.FT_ENTRADA>=%Exp:DToS (dDataDe)% AND 
				SFT.FT_ENTRADA<=%Exp:DToS (dDataAte)% AND
				(SFT.FT_BASEPIS > 0  OR  SFT.FT_BASEPS3 > 0 OR SFT.FT_BASECOF > 0  OR  SFT.FT_BASECF3 > 0 ) AND 
				SE1.E1_SALDO > 0 AND SE1.E1_SCORGP = '1' AND
				%Exp:cFiltro%
				SFT.%NotDel%  													
		EndSql
		For nX := 1 To Len(aFieldDt)
			TcSetField(cAliasSFT,aFieldDt[nX],"D",8,0)
		Next nX 
	Else
#ENDIF
	    cIndex	:= CriaTrab(NIL,.F.)
	    cFiltro	:= 'FT_FILIAL=="'+xFilial ("SFT")+'".And.'
	    cFiltro += 'FT_TIPOMOV== "S" .And. '
	    cFiltro += 'DToS (FT_ENTRADA)>="'+DToS (dDataDe)+'".And.DToS (FT_ENTRADA)<="'+DToS (dDataAte)+'" '
		cFiltro += '.And. (FT_BASEPIS > 0  .OR.  FT_BASEPS3 > 0 .OR. FT_BASECOF > 0  .OR.  FT_BASECF3 > 0)'											

	    If (cNrLivro<>"*")
		    cFiltro	+=	'.And.FT_NRLIVRO ="'+cNrLivro+'" '
	   	EndIf

	    IndRegua (cAliasSFT, cIndex, SFT->(IndexKey ()),, cFiltro)
	    nIndex := RetIndex(cAliasSFT)

		#IFNDEF TOP
			DbSetIndex(cIndex+OrdBagExt ())
		#ENDIF
		
		DbSelectArea(cAliasSFT)
	    DbSetOrder(nIndex+1)
	    
		DbSelectArea (cAliasSFT)
		(cAliasSFT)->(DbGoTop ())
#IFDEF TOP
	Endif
#ENDIF		


IF lTop
	cAliasSE1	:= cAliasSFT
	cAliasSA1	:= cAliasSFT
	cAliasSF4	:= cAliasSFT
	cAliasSB1	:= cAliasSFT
	cAliasSD2	:= cAliasSFT
EndiF


While !(cAliasSFT)->(Eof())

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciono na SE1 quando for DBFณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	IF !lTop    
		lAchouSE1	:= .F.			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณProcuro o tํtulo com utilizando a s้rie como prefixoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cChaveSE1  := (cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_NFISCAL+" NF"
		If (cAliasSE1)->(MsSeek(xFilial("SE1")+cChaveSE1))
			lAchouSE1	:= .T.							
		EndIF		

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe nใo encontrar, procuro utilizando o parโmetro MV_1DUPREF como prefixoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		IF ! lAchouSE1 
			cChaveSE1  := (cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+cMv1Dupref+(cAliasSFT)->FT_NFISCAL+" NF"		
			If (cAliasSE1)->(MsSeek(xFilial("SE1")+cChaveSE1))
				lAchouSE1	:= .T.							
			EndIF		
		EndIF

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se o tํtulo ้ referente a ๓rgใo p๚blico, se nใo for, ou se nใo encontrou SE1, pula para pr๓ximo registro da SFTณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IF lAchouSE1		
			If  (cAliasSE1)->E1_SCORGP<>"1"
				(cAliasSFT)->(dbSkip())						
				Loop
			EndIF
		Else
			(cAliasSFT)->(dbSkip())						
			Loop		
		EndIF		
	EndIF		
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe nใo for TOP posiciona as tabelasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lCumulativ := .F.
	If !lTop
		(cAliasSD2)->(msSeek(xFilial("SD2")+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+;
						(cAliasSFT)->FT_PRODUTO+(cAliasSFT)->FT_ITEM))						
		(cAliasSF4)->(msSeek(xFilial("SF4")+(cAliasSD2)->D2_TES))						
		(cAliasSB1)->(msSeek(xFilial("SB1")+(cAliasSFT)->FT_PRODUTO))	
		(cAliasSA1)->(msSeek(xFilial("SA1")+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA))
	EndIF
	
	Do Case
		//TES(SF4)
		Case nMVM996TPR == 1 										
			IF (cAliasSF4)->F4_TPREG == "2" //Cumulativo 
				lCumulativ := .T.
			ElseIf (cAliasSF4)->F4_TPREG == "3" .AND. lB1TPREG .AND. (cAliasSB1)->B1_TPREG == "2" //Ambos na TES -> PRODUTO								
				lCumulativ := .T. 
			EndIF 
		//PRODUTO(SB1)
		Case nMVM996TPR == 2 							
			IF lB1TPREG .AND. (cAliasSB1)->B1_TPREG == "2" //Cumulativo 
				lCumulativ := .T. 
			EndIF 				
		//CLIENTE(SA1)
		Case nMVM996TPR == 3 							
			IF (cAliasSA1)->A1_TPREG == "2" //Cumulativo 
				lCumulativ := .T. 
			EndIF     
	EndCase
	
	nValLiq  := 0
	nDif	 := 0
	nSaldo   := 0
	nDifer   := 0
	
	nValLiq := PCValLiq(xFilial("SE1"),(cAliasSE1)->E1_PREFIXO,(cAliasSE1)->E1_NUM,(cAliasSE1)->E1_PARCELA,(cAliasSE1)->E1_CLIENTE,(cAliasSE1)->E1_LOJA,dDataDe,dDataAte)
	nValLiq := (nValLiq * ((cAliasSFT)->FT_VALCONT/(cAliasSE1)->E1_VALOR))
	nDif	:= (nValLiq/(cAliasSFT)->FT_VALCONT)
	nSaldo	:= (((cAliasSE1)->E1_VALOR - nValLiq) * ((cAliasSFT)->FT_VALCONT/(cAliasSE1)->E1_VALOR))
	nDifer	:= (nSaldo/(cAliasSFT)->FT_VALCONT)			
	nTpReg	  := Iif(lCumulativ,1,0)
   	
   	If CCX->(MsSeek(xFilial("CCX")+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+;
   				(cAliasSFT)->FT_ITEM+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA))
   	   	Reclock("CCX",.F.)
		CCX->CCX_VALFAT	:=	(cAliasSFT)->FT_VALCONT
		CCX->CCX_VALREC	:=	nValLiq
		CCX->CCX_SALDO 	:=	nSaldo
		CCX->CCX_PISPAG	:=	(cAliasSFT)->FT_VALPIS
		CCX->CCX_COFPAG	:=	(cAliasSFT)->FT_VALCOF
		CCX->CCX_PISDIF	:=	(cAliasSFT)->FT_VALPIS*nDifer
		CCX->CCX_COFDIF	:=	(cAliasSFT)->FT_VALCOF*nDifer
		CCX->CCX_PISADI	:=	(cAliasSFT)->FT_VALPIS*nDif
		CCX->CCX_COFADI	:=	(cAliasSFT)->FT_VALCOF*nDif
		CCX->CCX_DTBAIX	:=	(cAliasSE1)->E1_BAIXA
		CCX->CCX_DTAPUR	:=	dDataAte
   	   	MsUnlock()								 
   	Else
	   	Reclock("CCX",.T.)								 
		CCX->CCX_FILIAL	:=	xFilial("CCX")
		CCX->CCX_DOC 	:=	(cAliasSFT)->FT_NFISCAL
		CCX->CCX_SERIE	:=	(cAliasSFT)->FT_SERIE
		CCX->CCX_ITEM	:=	(cAliasSFT)->FT_ITEM
		CCX->CCX_VALFAT	:=	(cAliasSFT)->FT_VALCONT
		CCX->CCX_VALREC	:=	nValLiq
		CCX->CCX_SALDO 	:=	nSaldo
		CCX->CCX_PISPAG	:=	(cAliasSFT)->FT_VALPIS
		CCX->CCX_COFPAG	:=	(cAliasSFT)->FT_VALCOF
		CCX->CCX_PISDIF	:=	(cAliasSFT)->FT_VALPIS*nDifer
		CCX->CCX_COFDIF	:=	(cAliasSFT)->FT_VALCOF*nDifer
		CCX->CCX_PISADI	:=	(cAliasSFT)->FT_VALPIS*nDif
		CCX->CCX_COFADI	:=	(cAliasSFT)->FT_VALCOF*nDif
		CCX->CCX_PISSAD	:=	0
		CCX->CCX_COFSAD	:=	0
		CCX->CCX_CRDPIS	:=	0
		CCX->CCX_CRDCOF	:=	nTpReg
		CCX->CCX_DTBAIX	:=	(cAliasSE1)->E1_BAIXA
		CCX->CCX_DTAPUR	:=	dDataAte
		CCX->CCX_CLIENT	:=	(cAliasSFT)->FT_CLIEFOR
		CCX->CCX_LOJA	:=	(cAliasSFT)->FT_LOJA
		MsUnlock()
	EndIf
	
	(cAliasSFT)->(DBSKIP())
EndDo

#IFDEF TOP
	If (TcSrvType ()<>"AS/400")
		DbSelectArea (cAliasSFT)
		(cAliasSFT)->(DbCloseArea())
	Else
#ENDIF
		RetIndex("SFT")
		FErase(cIndex+OrdBagExt())
#IFDEF TOP
	EndIf
#ENDIF

Return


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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidForm     บAutor  ณ Erick G Dias       บ Data ณ 04/04/2012  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo das informa็๕es digitadas no form.            	       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAFIS                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ																   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Objeto                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidForm(oModel)

	Local lRet		:=	.T.	

Return lRet
