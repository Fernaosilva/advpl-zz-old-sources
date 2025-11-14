#Include 'Protheus.ch'

Function MATA992A()

Private aMemos    := {}
Private cCadastro	:= "Codigo Autotizacao"
Private aRotina	:= {{ "Codigo Autotizacao"  , "GrvDados"  , 0, 1 }} 
				         

dbSelectArea("CG6")
dbSetOrder(1)
dbGoTop()

mBrowse(06,01,22,75,"CG6")

Return Nil

Function GrvDados()

Local cCod:= CG6->CG6_CVPCO
Local dData:= dDataBAse    
LOCAL oDlg
Local cAlias:=Alias()               
Local 	lMa:=.F. 


	DEFINE MSDIALOG oDlg FROM 00,00 TO 120,400 PIXEL TITLE "Codigo Autorizacion"
	@	003,003 	Say "Codigo"  OF oDlg PIXEL 
	@	003,095		get cCod OF oDlg PIXEL	
	
	
	DEFINE SBUTTON FROM 045,100	TYPE 1 ACTION GrvCod(cCod,oDlg) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
Return()

Function GrvCod(cCod,oDlg)

Local aArea:=GetArea()
Local cAlias:=Alias()

Default oDlg		:= Nil



If !Empty(cCod)

	RecLock("CG6")
	CG6_CVPCO:= cCod	
	MsUnlock()

Else

	MSgAlert("Codigo Vacio") 
	
	RecLock("CG6")
	CG6_CVPCO:= cCod	
	MsUnlock()
	

EndIf	                   

RestArea(aArea)

If oDlg <> Nil
	oDlg:End() 
endif
	
Return()