#include "TMKA310B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWBROWSE.CH'  
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------
/*/{Protheus.doc} TMKA130B

Chamada a grid de Membros da Campanha.

@sample		TMKA130B()

@param			Nenhum

@return		Nenhum

@author		Cristiane Nishizaka
@since			08/04/2014
@version		12.0
/*/
//------------------------------------------------------------------------------

Function TMKA130B(cAlias, nRecNo)

Local aArea		:= GetArea()
Local aAreaAOC	:= {}
Local aAreaSUO	:= {}
Local cAOGQry	:= ""
Local cChvCamp	:= ""
Local aDados	:= {}
Local aCampos	:= {}
Local nI		:= 0
Local cTipoCam	:= IIF(cAlias=="SUO","1","2")
Local lRet		:= .F.
Local oColumn	:= Nil
Local aInfo		:= {}
Local nX		:= 0

Default cAlias		:= Alias()
Default nRecNo		:= ( cAlias )->( RecNo() )

aDados	:= Tk310ACpBrw( "AOG" )
aCampos	:= aDados[2] // cCampo, X3Titulo(),SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL,X3CBox()

If cAlias=="SUO"
	aAreaSUO	:= SUO->(GetArea())	
	DbSelectArea("SUO")
	DbSetOrder(1)
	SUO->(DbGoTo(nRecNo))
	
	cChvCamp := xFilial("SUO")+SUO->UO_CODCAMP
	cChvCamp := PadR(cChvCamp,TAMSX3( "AOG_CHVCAM")[1] )
	RestArea( aAreaSUO )
Else
	aAreaAOC	:= AOC->(GetArea())
	DbSelectArea("AOC")
	DbSetOrder(1)
	AOC->(DbGoTo(nRecNo))
	
	cChvCamp := xFilial("AOC")+AOC->AOC_CODIGO
	cChvCamp := PadR(cChvCamp,TAMSX3( "AOG_CHVCAM")[1] )
	RestArea( aAreaAOC )
EndIf

DbSelectArea("AOG")
DbSetOrder(2)

 If AOG->(DbSeek(xFilial("AOG")+cChvCamp+cTipoCam)) 

	While AOG->(!Eof()) .AND. AOG->AOG_FILIAL == xFilial("AOG") .AND. AOG->AOG_CHVCAM == cChvCamp .AND. AOG->AOG_TIPCAM == cTipoCam
		Aadd(aInfo,{AOG->AOG_CODIGO,AOG->AOG_CHAVE,Tk310DsEnt(),AOG->AOG_CHVLST,Posicione("SU4",1,AOG->AOG_CHVLST,"U4_DESC")})		
	AOG->(DbSkip())
	EndDo

EndIf

	DEFINE DIALOG oDlg TITLE STR0001 FROM 0,0 TO 500,800 PIXEL   //"Membros da Campanha"
	
	@00, 00 MsPanel oMainPanel Size 250, 80
	oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	@00, 00 MsPanel oPanelBtn Size 250, 15
	oPanelBtn:Align := CONTROL_ALIGN_BOTTOM
	
	DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aInfo NO CONFIG  NO REPORT;
	DOUBLECLICK { || lRet := .T.,  oDlg:End() } Of oMainPanel
  	
		ADD COLUMN oColumn DATA &("{ || aInfo[oBrowse:At(),1] }") TITLE TxSX3Campo("AOG_CODIGO")[1] SIZE TamSX3("AOG_CODIGO")[1] OF oBrowse
		ADD COLUMN oColumn DATA &("{ || aInfo[oBrowse:At(),2] }") TITLE TxSX3Campo("AOG_CHAVE")[1]  SIZE TamSX3("AOG_CHAVE")[1]  OF oBrowse
		ADD COLUMN oColumn DATA &("{ || aInfo[oBrowse:At(),3] }") TITLE TxSX3Campo("AOG_DESCRI")[1] SIZE TamSX3("AOG_DESCRI")[1] OF oBrowse
		ADD COLUMN oColumn DATA &("{ || aInfo[oBrowse:At(),4] }") TITLE TxSX3Campo("AOG_CHVLST")[1] SIZE TamSX3("AOG_CHVLST")[1] OF oBrowse
		ADD COLUMN oColumn DATA &("{ || aInfo[oBrowse:At(),5] }") TITLE TxSX3Campo("AOG_DESLST")[1] SIZE TamSX3("AOG_DESLST")[1] OF oBrowse
	//&( "{ || aInfo[oBrowse:At(),1] }")
		//oBrowse:SetInsert(.F.)
		ACTIVATE FWBROWSE oBrowse		
		//oBrowse:Refresh()
		
	DEFINE SBUTTON oBtnCan FROM 02, 365 TYPE 1 ENABLE OF oPanelBtn;		// Ok
	Action ( lRet := .F., oDlg:End() ) 
	
	ACTIVATE DIALOG oDlg CENTERED

RestArea( aArea )

Return
