#INCLUDE "MsEDIExport.ch"
#Include "Protheus.ch"
#Define NEW_ITEM		{space(20),space(250),space(250)}
#Define NEW_DET_ITEM 	{space(20),space(1),1,space(1),space(1),space(250),"NOTABLE"}
#Define POS_COL			{STR0001,STR0002} //"1=Direita"###"2=Esquerda"

//Definicoes para o array de ITEM
#Define ITEM_ID 	01
#Define ITEM_WHILE	02
#Define ITEM_NEXT	03

//Definicoes para o array de DETALHES
#Define DET_NAME			01
#Define DET_TIPO			02
#Define DET_TAMANHO			03
#Define DET_ALINHAR			04
#Define DET_COMPLETAR		05
#Define DET_FUNCAO			06
#Define DET_TABLE			07//Tabela

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MsEDIExp  ³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Tela para criacao do arquivo de modelo XML				   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Function MsEDIExport()
	local aDetalhes		:= {{NEW_DET_ITEM}}//Armazena todos os itens de detalhes.
	local oFontTitle	:= TFont():New("Times New Roman",10,15,,.f.)
	local oLblItens		:= nil
	local oBroItens		:= nil
	local oLblDetalhes	:= nil
	local oBroDetalhes	:= nil
	local oDlg			:= nil
	local oBar			:= nil
	local oBtnAbrir		:= nil
	local oBtnSave		:= nil
	local oBtnSair		:= nil
	local oPnlDesk		:= nil
	local oPnlSepar		:= nil

	Define MsDialog oDlg From 102,98  TO 600,790 Title STR0013 Pixel //"Geração do modelo XML"
		oBar 		:=  TBar():New( oDlg,25, 25)
		oBtnSave	:=  TBtnBmp():NewBar("RPMNEW"	,,,,, {|This|newXMLFile(oDlg,aDetalhes)},,oBar,,/*<{WhenFunc}>*/,STR0004) //"Novo"
		oBtnSave	:=  TBtnBmp():NewBar("RPMSAVE"	,,,,, {|This|Processa({||GeraXMLModelo(oDlg,aDetalhes)})},,oBar,,/*<{WhenFunc}>*/,STR0005) //"Gravar"
		oBtnAbrir	:=  TBtnBmp():NewBar("RPMOPEN"	,,,,, {|This|openXMLFile(oDlg,aDetalhes)},,oBar,,/*<{WhenFunc}>*/,STR0006) //"Abrir"
		oBtnSair	:=  TBtnBmp():NewBar("CANCEL"	,,,,, {|This|oDlg:End()},,oBar,,/*<{WhenFunc}>*/,STR0007) //"Sair"

		oPnlDesk	:= TPanel():New(0,0,,oDlg,,,,,,__DlgWidth(oDlg),__DlgHeight(oDlg),.F.,.F.)
		oPnlDesk:Align:= CONTROL_ALIGN_TOP		
		
		//Itens
  		oLblItens 	:=	TSay():New(0,0,{||STR0008},oPnlDesk,,oFontTitle,,,,.t.,,,40,10) //"Itens"
		oLblItens:Align:= CONTROL_ALIGN_TOP 		 
		
        oBroItens 				:= MsBrGetDBase():New(0,0,0,__DlgHeight(oPnlDesk)*.30,,,,oPnlDesk,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oBroItens:Align			:= CONTROL_ALIGN_TOP 		 
		oBroItens:cName			:= "BRO_ITENS"
		oBroItens:Cargo			:= {||broIteEditCel(oBroItens)}
		oBroItens:bLDblClick	:= {||broIteEditCel(oBroItens)}
		oBroItens:bAdd       	:= {||addNewItem(oDlg,oBroItens,aDetalhes)}
		oBroItens:bChange       := {||onB_It_Change(oDlg,oBroItens,aDetalhes)}
		oBroItens:bDelete     	:= {||onB_It_Delete(oDlg,oBroItens,aDetalhes)}
		oBroItens:bDelOk		:= {||.t.} 		
		//Colunas do item  
		oBroItens:SetArray({{"001",NEW_ITEM[ITEM_WHILE],NEW_ITEM[ITEM_NEXT]}})
		oBroItens:AddColumn(TCColumn():New(STR0009	,{||oBroItens:aArray[oBroItens:nAt,ITEM_ID]}	,"999",,,,010,.F.,.F.,,,,,)) //"Item"
		oBroItens:AddColumn(TCColumn():New(STR0010	,{||oBroItens:aArray[oBroItens:nAt,ITEM_WHILE]},replicate("X",len(NEW_ITEM[ITEM_WHILE])),,,,050,.F.,.T.,,,,,)) //"FunÇÃo do laco"
		oBroItens:AddColumn(TCColumn():New(STR0011	,{||oBroItens:aArray[oBroItens:nAt,ITEM_NEXT]}	,replicate("X",len(NEW_ITEM[ITEM_WHILE])),,,,050,.F.,.T.,,,,,)) //"FunÇÃo de salto"

        //Detalhes
  		oLblDetalhes :=	TSay():New(0,0,{||STR0012},oPnlDesk,,oFontTitle,,,,.t.,,,40,10) //"Detalhes"
		oLblDetalhes:Align:= CONTROL_ALIGN_TOP 		   		

        oBroDetalhes 			:= MsBrGetDBase():New(0,0,0,__DlgHeight(oPnlDesk)*.49,,,,oPnlDesk,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oBroDetalhes:cName		:= "BRO_DETALHES"
		oBroDetalhes:Align		:= CONTROL_ALIGN_TOP
		oBroDetalhes:Cargo		:= {||broDetEditCel(oBroDetalhes)}
		oBroDetalhes:bLDblClick := {||broDetEditCel(oBroDetalhes)}
		oBroDetalhes:bAdd       := {||addNewDetalhe(oBroDetalhes)}
		oBroDetalhes:bDelete   	:= {||onB_De_Delete(oBroDetalhes)} 
		oBroDetalhes:bSetGet	:= {||onD_Edit_Cell(oBroDetalhes)} 
		oBroDetalhes:bDelOk		:= {||.t.} 

		//Colunas do detalhe
		oBroDetalhes:SetArray({NEW_DET_ITEM})
		oBroDetalhes:AddColumn(TCColumn():New(STR0013	,{||oBroDetalhes:aArray[oBroDetalhes:nAt,DET_NAME]},replicate("X",len(NEW_DET_ITEM[DET_NAME])),,,,50,.F.,.T.)) //"Nome"
		oBroDetalhes:AddColumn(TCColumn():New(STR0014	,{||oBroDetalhes:aArray[oBroDetalhes:nAt,DET_TIPO]},replicate("!",len(NEW_DET_ITEM[DET_TIPO])),,,,50,.F.,.T.)) //"Tipo"
		oBroDetalhes:AddColumn(TCColumn():New(STR0015	,{||oBroDetalhes:aArray[oBroDetalhes:nAt,DET_TAMANHO]},"999",,,,50,.F.,.T.)) //"Tamanho"
		oBroDetalhes:AddColumn(TCColumn():New(STR0016	,{||rendColPos(oBroDetalhes)},replicate("X",20),,,,50,.F.,.T.)) //"Alinhameto"
		oBroDetalhes:AddColumn(TCColumn():New(STR0017	,{||oBroDetalhes:aArray[oBroDetalhes:nAt,DET_COMPLETAR]},replicate("X",len(NEW_DET_ITEM[DET_COMPLETAR])),,,,50,.F.,.T.)) //"Preenchimento"
		oBroDetalhes:AddColumn(TCColumn():New(STR0018	,{||oBroDetalhes:aArray[oBroDetalhes:nAt,DET_FUNCAO]},replicate("X",len(NEW_DET_ITEM[DET_FUNCAO])),,,,50,.F.,.T.)) //"Funcao"

	Activate MsDialog oDlg Centered on init onDlgInit(oDlg)

return .t. 

/*
Executa na inicializacao da tela
*/
Static Function onDlgInit(oDlg)
	FsUpGetObjByName(oDlg,"BRO_ITENS"):Refresh()
	FsUpGetObjByName(oDlg,"BRO_DETALHES"):Refresh()	
	//Criacao dos diretorios padrao.
	MakeDir("\msstartexp\")
	MakeDir("\msstartexp\log")
	MakeDir("\msstartexp\layout")
	MakeDir("\msstartexp\generated")
return .t.

/*
Render da coluna de posicionamento.
*/
Static Function rendColPos(oBrowse)
	local cPos 	:= oBrowse:aArray[oBrowse:nAt,DET_ALINHAR]	
	local cTexto:= ""
	if empty(cPos)
		cPos	:= "1"
	endif
	cTexto := POS_COL[val(cPos)]
	
return  substr(cTexto,3,len(cTexto)) 

/*
Funcao executada apos a atribuicao de valor para celula.
*/
Static Function onD_Edit_Cell(oBrowse)
	local nColAtual	:=	oBrowse:nColPos
	local nLinAtual	:=	oBrowse:nAT
	local aLinha	:= 	{}
	local lExiteLin	:=	.f.

	if len(oBrowse:aArray) >= nLinAtual
		aLinha		:= 	oBrowse:aArray[nLinAtual]
		lExiteLin	:=	.t.
	endif
	
	if lExiteLin .and. nColAtual == DET_NAME .and. ! empty(aLinha[DET_NAME]) 
		SX3->(dbSetOrder(2))
		if SX3->(dbSeek(aLinha[DET_NAME]))
			aLinha[DET_TIPO] 		:=	SX3->X3_TIPO
			aLinha[DET_TAMANHO] 	:=	SX3->X3_TAMANHO
			aLinha[DET_ALINHAR] 	:=	if(SX3->X3_TIPO=="C","1","2")
			aLinha[DET_COMPLETAR] 	:=	"0"
			aLinha[DET_FUNCAO] 		:=	space(250)
			aLinha[DET_TABLE]		:=	SX3->X3_ARQUIVO+ "->"		
		else
			aLinha[DET_TIPO] 			:= "C"
			aLinha[DET_TABLE]			:= "NOTABLE"
		endif
	endif		

return .t.


/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³broIteEdit³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³funcao para editcao das celulas							   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO2: Browse com os itens.                                  ³±±
±±³          ³ExpA1: Array com os valores                                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Static Function broDetEditCel(oBrowse,aValores)
	local aItens	:=	oBrowse:aArray   
	local nColPos	:=	oBrowse:nColPos
	local cPict		:=	oBrowse:aColumns[nColPos]:cPicture
	local lEdit		:=	oBrowse:aColumns[nColPos]:lEdit
	local aAlin		:=	nil
 	
	if lEdit
		if nColPos == DET_ALINHAR
			aAlin := POS_COL
		endif
		lEditCell(@aItens,oBrowse,cPict,nColPos,/*cF3*/,/*lEnabled*/,/*bValid*/,aAlin)
	endif		
	
return .t.	


/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³broIteEdit³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³funcao para editcao das celulas							   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO2: Browse com os itens.                                  ³±±
±±³          ³ExpA1: Array com os valores                                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Static Function broIteEditCel(oBrowse,aValores)
	local aItens	:=	oBrowse:aArray   
	local nColPos	:=	oBrowse:nColPos
	local cPict		:=	oBrowse:aColumns[nColPos]:cPicture
	local lEdit		:=	oBrowse:aColumns[nColPos]:lEdit
	
	if lEdit
		lEditCell(@aItens,oBrowse,cPict,nColPos,/*cF3*/,/*lEnabled*/,/*bValid*/)
	endif		
	
return .t.	

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³addNewItem³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Adiciona um novo item ao browse de itens.                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela onde estao os objetos                            ³±±
±±³          ³ExpO2: Browse do item.                                       ³±±
±±³          ³ExpA1: Array com os itens do detalhes                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Static Function addNewItem(oDlg,oBrowse,aDetalhes)
	local aNewItem	:= NEW_ITEM
	local nItenPos	:= oBrowse:nLen
	local oBroDet	:= FsUpGetObjByName(oDlg,"BRO_DETALHES")		
	aadd(oBrowse:aArray,aNewItem)

	oBrowse:Refresh()
	nItenPos++
	//Item atual
	aNewItem[ITEM_ID] := strZero(nItenPos,3)
	//
	eval(oBrowse:bGoBottom)

	//Posicionando o Browse de detalhes no item selecionado.
	if len(aDetalhes) < nItenPos
		aadd(aDetalhes,{NEW_DET_ITEM})
		oBroDet:aArray := aTail(aDetalhes)
		eval(oBroDet:bGoTop)		
	endif

return .t.	

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³addNewDeta³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Adiciona um novo item ao browse de detalhes                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Browse de detalhes.                                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function addNewDetalhe(oBrowse)
	local aNewItem 	:= NEW_DET_ITEM
	local aDets		:= oBrowse:aArray

	aadd(aDets,aNewItem)
	
	oBrowse:aArray	:= aDets
	eval(oBrowse:bGoBottom)

return .t.	

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³onB_It_Cha³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao executada na alteracao de um item.                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela onde estao os objetos                            ³±±
±±³          ³ExpO2: Browse do item.                                       ³±±
±±³          ³ExpA1: Array com os itens do detalhes                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function onB_It_Change(oDlg,oBrowse,aDetalhes)
	local oBrowDet	:= FsUpGetObjByName(oDlg,"BRO_DETALHES")
	local nPosItem	:= oBrowse:nAt

	if nPosItem <= len(aDetalhes)
		oBrowDet:aArray :=  aDetalhes[nPosItem]
		oBrowDet:Refresh()			
		eval(oBrowDet:bGoTop)		
	endif   
			
return .t.	

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³onB_It_Del³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exclui uma linha do browse de item    .                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Browse que tera a linha exlcuida.                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function onB_It_Delete(oDlg,oBrowse,aDetalhes)
	local oBroDet	:= FsUpGetObjByName(oDlg,"BRO_DETALHES")	
	local nPosItem	:= oBrowse:nAt
	local aItens	:= oBrowse:aArray
	
	if MsgYesNo(STR0019) //"Confirma a exclusão da linha?"
		//Removendo o item 
		aDel(aItens,nPosItem)
		aSize(aItens,len(aItens)-1)	
		
		//Removendo os detalhes deste item
		oBroDet:aArray := {}
		aDel(aDetalhes,nPosItem)
	    aSize(aDetalhes,len(aDetalhes)-1)
		
		//Deve haver pelo menos um item nas getDados.
		if len(aItens) == 0
			addNewItem(oDlg,oBrowse,aDetalhes)
		else
			oBrowse:nAt := nPosItem-1
			onB_It_Change(oDlg,oBrowse,aDetalhes)
		endif
		
		oBrowse:Refresh()
		oBroDet:Refresh()
    endif
    
return .t.    	

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³onB_De_Del³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exclui uma linha do browse de detalhes.                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Browse que tera a linha exlcuida.                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static function onB_De_Delete(oBrowse)
	local nPosItem	:= oBrowse:nAt
	local aItens	:= oBrowse:aArray
	
	if MsgYesNo(STR0019) //"Confirma a exclusão da linha?"
		//Removendo a linha
		aDel(aItens,nPosItem)
		aSize(aItens,len(aItens)-1)	
		//Deve haver pelo menos um item nas getDados.
		if len(aItens) == 0
			addNewDetalhe(oBrowse)
		else
			oBrowse:aArray	:= aItens
		endif		
		oBrowse:Refresh()		
	endif	

return .t.

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³openXMLFil³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Grava um no aquivo de modelo XML.                            ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela com os objetos                                   ³±±
±±³          ³ExpA1: Itens do detalhes                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function geraXMLModelo(oDlg,aDetalhes)
	local cFileName := cGetFile("XML (*.xml)|*.xml",STR0020,1,"\MsStartExp\Layout",.F.,GETF_ONLYSERVER,.T.) //"Selecione o local para gravação"
	local cXML     	:= ""
	local nItem    	:= 0
	local nDet		:= 0
	local oMSDoc	:= TBIXMLNode():New("MsDoc")
	local oMessage  := oMSDoc:oAddChild(TBIXMLNode():New("Message"))
	local oMsAuto	:= oMessage:oAddChild(TBIXMLNode():New("MS_AUTO"))
	local oDataCol	:= oMsAuto:oAddChild(TBIXMLNode():New("DataCollection"))
	local oBroItens	:= FsUpGetObjByName(oDlg,"BRO_ITENS")
	local oData		:= nil
	local oItens	:= nil
	local aItens	:= oBroItens:aArray
	local aDetAtual	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao do itens do XML.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nItem := 1 to len(aItens)	 
		oItens:= oDataCol:oAddChild(TBIXMLNode():New(STR0009)) //"Item"

		oItens:oAddChild(TBIXMLNode():New("Indentifier"		, aItens[nItem,ITEM_ID]))
		oItens:oAddChild(TBIXMLNode():New("WhileCommand"	, aItens[nItem,ITEM_WHILE]))
		oItens:oAddChild(TBIXMLNode():New("NextCommand"		, aItens[nItem,ITEM_NEXT]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao dos detalhes do XML.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDetAtual := aDetalhes[nItem]
		for nDet := 1 to len(aDetAtual)
			oData:= oItens:oAddChild(TBIXMLNode():New("Data"))
			oData:oAddChild(TBIXMLNode():New("FieldName"		,aDetAtual[nDet,DET_NAME]))
			oData:oAddChild(TBIXMLNode():New("FieldType"		,aDetAtual[nDet,DET_TIPO]))
			oData:oAddChild(TBIXMLNode():New("FieldSize"		,aDetAtual[nDet,DET_TAMANHO]))
			oData:oAddChild(TBIXMLNode():New("FieldAlign"		,aDetAtual[nDet,DET_ALINHAR]))
			oData:oAddChild(TBIXMLNode():New("FieldFill"   		,aDetAtual[nDet,DET_COMPLETAR]))
			oData:oAddChild(TBIXMLNode():New("FieldFunction"	,aDetAtual[nDet,DET_FUNCAO]))
			oData:oAddChild(TBIXMLNode():New("FieldTable"		,aDetAtual[nDet,DET_TABLE]))
		next nDet
	next nItem
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Detalhes do cabecalho do XML. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMSDoc:oAddChild(TBIXMLNode():New("DocVersion"		,"1.0.0"))	
	oMSDoc:oAddChild(TBIXMLNode():New("DocDateTime"		,Dtoc(MsDate())+' '+Time()))	
	oMSDoc:oAddChild(TBIXMLNode():New("DocIdentifier"	,"")) 
	oMSDoc:oAddChild(TBIXMLNode():New("GlobalDocumentFunctionCode","MS_XML_LAYOUT_EXPORT")) 

	cXML := oMSDoc:cXMLString(.t., "ISO-8859-1")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do arquivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFileName := if(empty(cFileName)	,"modelExp"	,cFileName)
	cFileName := if(".xml" $ cFileName	,cFileName	,cFileName+".xml")
	if ! file(cFileName) .or.  MsgYesNo(STR0021)	 //"Já existe um arquivo com este nome. Deseja substituí-lo"
		MemoWrit(cFileName,cXML)
	endif		

Return .T.

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³openXMLFil³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Abre um arquivo de modelo XML.                               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela com os objetos                                   ³±±
±±³          ³ExpA1: Itens do detalhes                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function openXMLFile(oDlg,aDetalhes)    
	local cFileName	:= 	cGetFile("XML (*.xml)|*.xml",STR0022,1,"\MsStartImp\",.T.,GETF_ONLYSERVER,.T.) //"Selecione o arquivo"
	local cErro		:= 	""
	local cAviso	:= 	""
	local oXML 		:= 	XmlParserFile(cFileName,"_",@cErro,@cAviso)
	local oBroItens	:=	FsUpGetObjByName(oDlg,"BRO_ITENS")
	local oBrowDet	:=	FsUpGetObjByName(oDlg,"BRO_DETALHES")
	local aItens	:=	{}
	local aDets		:=	{}	
	local aBItens	:=	{}
	local aTmpArray	:=	{}
	local aTmpDet	:=	{}
	local aDetIte	:=	{}
	local bError	:= 	nil
	local xItens	:=	nil
	local xDetalhes	:=	nil
	local lErrorXML	:=	.f.	
	local nItem		:=	0
	local nDets		:=	0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Identificacao do cabecalho da mensagem XML                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ( Empty(cErro) .And. Empty(cAviso) .And. oXml <> Nil)
		bError := ErrorBlock({|| lErrorXML := .T.})
		Begin Sequence
			if ! (alltrim(oXML:_MSDOC:_GLOBALDOCUMENTFUNCTIONCODE:TEXT) == "MS_XML_LAYOUT_EXPORT")
				lErroXml := .t.
				msgAlert(STR0023) //"Este não é um documento XML de exportação válido."
			else
				xItens := oXML:_MSDOC:_MESSAGE:_MS_AUTO:_DATACOLLECTION:_ITEM			
			endif
		End Sequence
		ErrorBlock(bError)
	else
		lErrorXML := .T.
	endIf
			
    if ! lErrorXML
		if valType(xItens) != "A"
			aadd(aItens,xItens)
		else
			aItens:=xItens
		endif 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processando itens   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDetalhes := {}
		for nItem := 1 to len(aItens)
			aTmpArray 				:=	NEW_ITEM
			aTmpArray[ITEM_ID]   	:=	aItens[nItem]:_INDENTIFIER:TEXT
			aTmpArray[ITEM_NEXT]	:=	aItens[nItem]:_NEXTCOMMAND:TEXT
			aTmpArray[ITEM_WHILE]	:=	aItens[nItem]:_WHILECOMMAND:TEXT
			aadd(aBItens,aTmpArray)			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Processando detalhes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xDetalhes:= aItens[nItem]:_DATA
			if valType(xDetalhes) != "A"
				aadd(aDets,xDetalhes)
			else
				aDets:=xDetalhes
			endif
			aTmpDet	:= {}
			for nDets := 1 to len(aDets)
				aDetIte 				:=	NEW_DET_ITEM
				aDetIte[DET_ALINHAR]	:=	aDets[nDets]:_FIELDALIGN:TEXT
				aDetIte[DET_COMPLETAR]	:=	aDets[nDets]:_FIELDFILL:TEXT			
				aDetIte[DET_FUNCAO]		:= 	aDets[nDets]:_FIELDFUNCTION:TEXT
				aDetIte[DET_NAME]		:= 	aDets[nDets]:_FIELDNAME:TEXT
				aDetIte[DET_TAMANHO]	:= 	val(aDets[nDets]:_FIELDSIZE:TEXT)
				aDetIte[DET_TABLE]  	:= 	aDets[nDets]:_FIELDTABLE:TEXT
				aDetIte[DET_TIPO]		:= 	aDets[nDets]:_FIELDTYPE:TEXT
				aadd(aTmpDet,aDetIte)
			next nDets
			aadd(aDetalhes,aTmpDet)
		next nItem
    	oBroItens:aArray 	:= aBItens
		oBrowDet:aArray		:= aDetalhes[01]
    	oBroItens:Refresh()
		oBrowDet:Refresh()
    endif

return .t.

/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³newXMLFile³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Limpa a tela para geracao de um novo objeto XML.             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela com os objetos                                   ³±±
±±³          ³ExpA1: Itens do detalhes                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function newXMLFile(oDlg,aDetalhes)
	local oBroItens	:=	FsUpGetObjByName(oDlg,"BRO_ITENS")
	local oBrowDet	:=	FsUpGetObjByName(oDlg,"BRO_DETALHES")
	
	if MsgYesNo(STR0024)	 //"As alterações no layout atual serão perdidas. Confirma?"
		aDetalhes		:= {{NEW_DET_ITEM}}
	
		oBroItens:SetArray({NEW_ITEM})	
		oBrowDet:SetArray({NEW_DET_ITEM})
	   	oBroItens:Refresh()
		oBrowDet:Refresh()
	endif
	
return .t.