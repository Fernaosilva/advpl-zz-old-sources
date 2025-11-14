#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM1A260   บAutor  ณRafael Almeida    บ Data ณ  07/08/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณCadastro de Tipo de Servi็o                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ First                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM1A260()
/**************
*
*
***/
Local aAreaOld		:= GetArea()

Private cRotina		:= "Tipos de Servi็o"
Private aRotina 	:= menudef()

dbSelectArea("AA5")
dbSetOrder(1)

mBrowse("AA5",cRotina,aRotina,,,,,/*Legenda*/) 

RestArea(aAreaOld)

Return Nil

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ "Pesquisar" ,		"AxPesqui",1})  
Aadd(aRotina,{ "Visualizar",		"M1A260Dlg(2)",2})  
Aadd(aRotina,{ "Incluir",		"M1A260Dlg(3)",3})  
Aadd(aRotina,{ "Alterar",		"M1A260Dlg(4)",4})  
Aadd(aRotina,{ "Excluir",		"M1A260Dlg(5)",5})  
						
return aRotina
						
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A260Dlg บAutor  ณRafael Almeida    บ Data ณ  18/03/10     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Fun็ใo para manuten็ใo do cadastro de tipo de servi็o.     บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = indica o tipo de manuten็ใo - 2 = Visualiza็ใo   บฑฑ
ฑฑณ                                                    3 = Inclusใo       ณฑฑ
ฑฑณ                                                    4 = Altera็ใo      ณฑฑ
ฑฑณ                                                    5 = Exclusใo       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM1A260                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M1A260Dlg(nOpc)

Local 	aAreaOld	:= GetArea()  
Local 	aCols		:= {}
Local	aHeader		:= {}
Local	aInfo		:= {}
Local	aNotUse		:= {"AA6_FILIAL","AA6_CODSER"}
Local	aObjects	:= {}   
Local	aPosObj		:= {}
Local 	lOk			:= .F. 
Local	nXi			:= 1
Local	nXj			:= 1
Local 	oWnd		:= GetMainWnd()      

Private aSize		:= {}  
Private oGetDados	
Private	oMsmget

Default nOpc := 2                

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz o calculo automatico de dimensoes de objetos     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize := MsAdvSize(,.F.,460)
aObjects := {}
AAdd( aObjects, { 100 , 60 ,.T. ,.F. } )
AAdd( aObjects, { 100 , 340 ,.T. ,.T. } )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj	:= MsObjSize( aInfo, aObjects )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela para manuten็ใo nos tipos de servi็oณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Define MsDialog oDlg Title "Tipos de Servi็o" From aSize[7],0 to aSize[6],aSize[5] of oWnd Pixel
	
	oDlg:lMaximized := .F.
	
	oMsmget 	:= Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"AA5",nOpc,{})

	oGetDados	:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4]+3,"AA6",nOpc ,,aNotUse,,,"+AA6_ITEM",,,,,,,,)	   
	aCols		:= oGetDados:aCols
	aHeader 	:= oGetDados:aHeader

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Preenchimento do acols para ser mostrado na tela	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOpc <> 3
		FLoadTpSrv(M->AA5_CODSER,aHeader,@aCols)
        If Empty(aCols)
			oGetDados:AddLine(.T.)
			oGetDados:SetArray()   
			nAt := oGetDados:nAt
		Else
			oGetDados:NAt := Len(aCols)
		EndIf

		oGetDados:Refresh()
	EndIf
	
Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| If(oMsmGet:ChkRequired().And.oGetDados:TudoOk().And.FVldDlg(nOpc) ,(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,),oMsmGet:oBox:Align := CONTROL_ALIGN_TOP,)

If lOk           
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava็ใo da inclusใo ou altera็ใo.                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOpc == 3 .Or. nOpc == 4
		FAtuTpServ(aHeader,aCols)		
	EndIf                   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava็ใo da exclusใo.                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If nOpc == 5
		FDelTpSrv()
	EndIf
	
EndIf

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuTpServบAutor  ณRafael Almeida    บ Data ณ  18/03/10     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Atualiza o tipo de servi็o.                                บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpA1 = Array de cabe็alho dos itens do tipo de servi็o. ณฑฑ
ฑฑณ              ExpA2 = Array de itens do tipo de servi็o.               ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM1A260                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAtuTpServ(aHeader,aCols)

Local 	aAreaOld	:= GetArea()                           
Local	nPosItem	:= aScan(aHeader,{|n|n[2]=="AA6_ITEM"})
Local	nPosCodPrd	:= aScan(aHeader,{|n|n[2]=="AA6_CODPRO"})
Local	nXi			:= 1
Local 	nXj			:= 1	            

Default aCols		:= {}
Default aHeader		:= {}

dbSelectArea("AA6")
dbSetOrder(1)

dbSelectArea("AA5")
dbSetOrder(1)
dbSeek(xFilial("AA5")+M->AA5_CODSER)
RecLock("AA5",Eof())
AA5->AA5_FILIAL	:= xFilial("AA5")
AA5->AA5_CODSER	:= M->AA5_CODSER	
AA5->AA5_DESCRI	:= M->AA5_DESCRI
AA5->AA5_TES	:= M->AA5_TES
AA5->AA5_PRCCLI	:= M->AA5_PRCCLI
AA5->AA5_PRCFAB	:= M->AA5_PRCFAB
AA5->AA5_CODCAT	:= M->AA5_CODCAT
AA5->AA5_HORPRE	:= M->AA5_HORPRE	
AA5->(MsUnlock())       

If Inclui
	AA5->(ConfirmSx8())
EndIf         

For nXi := 1 To Len(aCols)
	If aCols[nXi][Len(aHeader)+1]
		dbSelectArea("AA6")
		dbSeek(xFilial("AA6")+M->AA5_CODSER+aCols[nXi][nPosItem])
		If AA6->(!Eof())    
			RecLock("AA6",.F.)
			AA6->(dbDelete())
			AA6->(MsUnlock())
		EndIf
	Else       
		If !Empty(aCols[nXi][nPosCodPrd])
			dbSelectArea("AA6")
			dbSeek(xFilial("AA6")+M->AA5_CODSER+aCols[nXi][nPosItem])
			RecLock("AA6",Eof())
			For nXj := 1 To Len(aHeader)
			    FieldPut(FieldPos(aHeader[nXj][2]),aCols[nXi][nXj])
			Next                                            
			AA6->AA6_FILIAL := xFilial("AA6")
			AA6->AA6_CODSER	:= M->AA5_CODSER
			AA6->(MsUnlock())
		EndIf
		
	EndIf
Next

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFDelTpSrvบAutor  ณRafael Almeida    บ Data ณ  18/03/10      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Carrega o aCols com os itens do tipo de servi็o.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM1A260                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FDelTpSrv()

Local aAreaOld := GetArea()

dbSelectArea("AA6")
dbSetOrder(1)
dbSeek(xFilial("AA6")+M->AA5_CODSER)
While AA6->(!Eof()) .And. AA6->AA6_CODSER == M->AA5_CODSER
	RecLock("AA6",.F.)
	AA6->(dbDelete())
	AA6->(MsUnlock())			
	AA6->(dbSkip())
EndDo

dbSelectArea("AA5")
dbSetOrder(1)
dbSeek(xFilial("AA5")+M->AA5_CODSER)
If AA5->(!Eof())
	RecLock("AA5",.F.)
	AA5->(dbDelete())
	AA5->(MsUnlock())			
EndIf

RestArea(aAreaOld)

Return Nil        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLoadTpSrvบAutor  ณRafael Almeida    บ Data ณ  18/03/10     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Carrega o aCols com os itens do tipo de servi็o.           บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = C๓digo do tipo de servi็o.                       ณฑฑ
ฑฑณ              ExpA1 = Array de cabe็alho dos itens do tipo de servi็o. ณฑฑ
ฑฑณ              ExpA2 = Array de itens do tipo de servi็o.               ณฑฑ
ฑฑณ                      (Passado por refer๊ncia.)                        ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM1A260                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FLoadTpSrv(cCodServ,aHeader,aCols)

Local 	aAreaOld	:= GetArea()
Local 	nXi			:= 1
Local	nPosItem	:= aScan(aHeader,{|n|n[2]=="AA6_CODPRO"})

Default aCols 		:= {}
Default aHeader 	:= {}
Default cCodServ 	:= ""

dbSelectArea("AA6")
dbSetOrder(1)
dbSeek(xFilial("AA6")+cCodServ)
While AA6->(!Eof()) .And. AA6->AA6_CODSER == cCodServ    
	Aadd(aCols,Array(Len(aHeader)+1))       
	For nXi:= 1 To Len(aHeader)             
		If aHeader[nXi][2] == "AA6_DESCRI"
			aCols[Len(aCols)][nXi] := Posicione("SB1",1,&("AA6->"+aHeader[nPosItem][2]),"B1_DESCRI")
		Else
			aCols[Len(aCols)][nXi] := &("AA6->"+aHeader[nXi][2])
		EndIf
	Next                                                           
	aCols[Len(aCols)][Len(aHeader)+1] := .F.	

	AA6->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFVldDlgบAutor  ณRafael Almeida    บ Data ณ  18/03/10        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Valida a confirma็ใo do tipo de servi็o.                   บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = indica o tipo de manuten็ใo - 2 = Visualiza็ใo   บฑฑ
ฑฑณ                                                    3 = Inclusใo       ณฑฑ
ฑฑณ                                                    4 = Altera็ใo      ณฑฑ
ฑฑณ                                                    5 = Exclusใo       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SM1A260                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FVldDlg(nOpc)                                                    

Local	aAreaOld	:=  GetArea()
Default nOpc		:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nใo permite a exclusใo de servi็os que foram usados. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 5
	dbSelectArea("AB8")
	dbSetOrder(4)
	dbSeek(xFilial("AB8")+M->AA5_CODSER)
	If AB8->(!Eof())
		Help(2,	"DELTPSERV","O servi็o "+M->AA5_CODSER+" foi utilizado na O.S. "+AB8->AB8_NUMOS+".",;
				"Para excluir este servi็o ้ necessแrio excluir todas as O.S. vinculadas a ele!") 
		RestArea(aAreaOld)
		Return .F.
	EndIf
EndIf
    If M->AA5_PRCCLI + M->AA5_PRCFAB <> 100
       	Help(2, "DELTPSERV","A soma dos campos %Cliente e %Fabricante difere de 100%." ,;
				"Verifique o preenchimento dos campos.")
    	RestArea(aAreaOld)			
		Return .F.		
   	EndIf
RestArea(aAreaOld)

Return .T. 