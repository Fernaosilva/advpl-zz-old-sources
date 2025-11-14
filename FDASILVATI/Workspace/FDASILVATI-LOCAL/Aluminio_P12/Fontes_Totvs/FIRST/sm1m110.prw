#INCLUDE "sm1m110.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

Static lFlag := .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M110  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 06-09-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao Orcamento por Exercicio                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M110()                                                                    
Local bCodeF12 := SetKey( VK_F12 )
Local aPerg := {}
lFlag := .T.

Aadd(aPerg, {"M1M112","01",STR0036,STR0036,STR0036,"mv_ch1","N",1,0,1,"C"," ","mv_par01","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""}) //"Qual moeda       ?"
CreateSX1(aPerg)

Pergunte("M1M112",.F.)
SetKey( VK_F12, { || Pergunte("M1M112",.T.) } )

Private aRotina 	:= menudef() 
					   
Private cMascNat := GetMv("MV_MASCNAT")

FoundOE()
mBrowse("SEB",STR0011,aRotina,,,,,M110Legen()) //"Orcamento por Exercicio"

SetKey( VK_F12, bCodeF12 )

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,		"AxPesqui"	,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,		"M110Dlg"	,2}) //"Visualizar"
Aadd(aRotina,{ STR0004,	"M110Dlg"	,4}) //"Alterar"
Aadd(aRotina,{ STR0005,		"M110Dlg"	,5})
Aadd(aRotina,{ "Importar",		"M110Imp"	,5})
Aadd(aRotina,{ STR0006,		"M110Legen"	,8}) //"Legenda"
Aadd(aRotina,{ STR0044,{||Pergunte("M1M112",.T.) },9}) //"Parâmetros"

return aRotina	
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M110Dlg   ³ Autor ³ Paulo Carnelossi      ³ Data ³ 06/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Incl/Alt/Excl/Vis do Orcto por Exercicio     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M110Dlg(ExpC1,ExpN1,ExpN2)					         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo								      ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM1M110   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M110Dlg(cAlias,nReg,nOpc)

Local aCampos
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSEC	:= {}

Local oDlg
Local oWnd		:= GetMainWnd()

Local nX, nY, nZ
Local cCodExerc,cMoeda
Local aButtons	:= {}

Local lRet      := .T.
Local lOk		:= .F.
Local lContinua	:= .T.
Local l110Visual:= .F.
Local l110Inclui:= .F.
Local l110Altera:= .F.
Local l110Deleta:= .F.
Local aNaoUsado := {}
Local oFont
Local cTitle    := ""

PRIVATE oGetDados
PRIVATE oEnch
PRIVATE oFolder

PRIVATE aHeader    := {}
Private aPosObj	 := {}
Private lExistOrc := .F.
Private oSayInc, oSayAlt, oSayVis, oSayDel
Private nRecSEE	:= 0
Private nOpcAnt   := nOpc

//Verifica qual é o título correto.
cTitle := GetTitle(nOpc)

DEFINE FONT oFont NAME "Arial" SIZE 0, -18 BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2
		l110Visual := .T.
	Case nOpc == 3
		l110Inclui	:= .T.
	Case nOpc == 4
		l110Altera	:= .T.
	Case nOpc == 5
		l110Deleta	:= .T.
		l110Visual	:= .T.
EndCase

dbSelectArea("SEE")
dbSetOrder(1)
lExistOrc := dbSeek(xFilial("SEE")+SEB->EB_CODIGO+Str(mv_par01,1,0))
//nOpc 			:= 3   //mudar para inclusao permitindo troca de exercicio e moeda enchoice

If lContinua .And. (l110Deleta .Or. l110Visual) .And. !lExistOrc
	HELP(2,"NOORCA","O exercicio selecionado não possui valores gravados no orçamento.","Vefirique o exercicio selecionado ou selecione a opção digitar para a digitação dos valores do orçamento.")
	lContinua := .F.
EndIf

If lContinua .And. l110Inclui
	cCodExerc := Space(Len(SEE->EE_CODIGO))
	cMoeda    := Str(mv_par01,1,0)
EndIf   

If lContinua .And. !l110Inclui  //alteracao-exclusao-visualizacao
   If lExistOrc .And. SEE->EE_MOEDA == Str(mv_par01,1,0)
		cCodExerc := SEE->EE_CODIGO
		cMoeda    := SEE->EE_MOEDA
		nRecSEE   := SEE->(Recno())
	Else
	   l110Inclui 	:= .T.
	   l110Altera 	:= .F.
		cCodExerc 	:= SEB->EB_CODIGO
   	cMoeda    	:= Str(mv_par01, 1,0)
   	
   	dbSelectArea("SEE")
	dbSetOrder(1)
	lExistOrc := dbSeek(xFilial("SEE")+cCodExerc+cMoeda)
		
	EndIf	
EndIf

If lContinua

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa os campos Tabela SEE                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCampos	:= {}

	For nX := 1 TO FCount()
	   If FieldName(nX) != "EE_CODCAT"
		   aAdd(aCampos,FieldDic(FieldName(nX),SD_FFIELD,"SEE"))
		Else
		   aAdd(aNaoUsado,FieldDic(FieldName(nX),SD_FFIELD,"SEE"))
		EndIf   
	Next		

	For nx := 1 to Len(aCampos)
		cCpo	:= "M->"+Trim(aCampos[nx])
		If l110Inclui
			RegToMemory("SEE",.T.)
			M->EE_CODIGO := cCodExerc
			M->EE_MOEDA  := cMoeda
		Else
			&cCpo	    := FieldGet(FieldPos(aCampos[nX]))
		EndIf	
	Next nx
	

	DbSelectArea("SEE")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.,400)
	aObjects := {} 
	
	AAdd( aObjects, { 100, 30 , .T., .T. } )
	AAdd( aObjects, { 100, 100 , .T., .T. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlg TITLE cTitle From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //Cadastro de Orcamentos por Exercicio
		oDlg:lMaximized := .T.
		
		oEnch := MsMGet():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3]-10,aPosObj[1,4],"SEE",nOpc,aNaoUsado,aCampos)
		oEnch:oBox:Align := CONTROL_ALIGN_TOP
		oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],{STR0011},{},oDlg,,,, .T., .T.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
		oFolder:aDialogs[1]:oFont := oDlg:oFont
		oFolder:Align := CONTROL_ALIGN_ALLCLIENT

		oSayInc := TSay():New(aPosObj[1,1],aPosObj[1,4]-40,MontaBlock("{||'"+STR0037+"'}"),oDlg,,oFont,,,,.T.,CLR_HBLUE,,,,,,,,) //"Inclusao"
		oSayAlt := TSay():New(aPosObj[1,1],aPosObj[1,4]-40,MontaBlock("{||'"+STR0038+"'}"),oDlg,,oFont,,,,.T.,CLR_HRED,,,,,,,,) //"Alteracao"
		oSayVis := TSay():New(aPosObj[1,1],aPosObj[1,4]-55,MontaBlock("{||'"+STR0039+"'}"),oDlg,,oFont,,,,.T.,CLR_HBLUE,,,,,,,,) //"Visualizacao"
		oSayDel := TSay():New(aPosObj[1,1],aPosObj[1,4]-40,MontaBlock("{||'"+STR0040+"'}"),oDlg,,oFont,,,,.T.,CLR_HRED,,,,,,,,) //"Exclusao"
		oSayInc:Hide()
		oSayAlt:Hide()
		oSayVis:Hide()
		oSayDel:Hide()
		
		M1M110Acols(l110Inclui, aRecSEC, nOpc) //cria getdados e popula acols

	ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oEnch:ChkRequired() .And. oGetDados:TudoOK(),oDlg:End(),lOk := .F.)},{||oDlg:End()},,aButtons),oEnch:oBox:Align := CONTROL_ALIGN_TOP, oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT ,oFolder:Align := CONTROL_ALIGN_ALLCLIENT ,oGetDados:oBrowse:Refresh())

	If lOk .And. (l110Inclui .Or. l110Deleta .Or. l110Altera)
		Begin Transaction
			M1M110Grv( nRecSEE, aRecSEC, l110Deleta, oGetDados:aCols, oGetDados:aHeader)
		End Transaction
	EndIf
	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M1M110Grv ³ Autor ³Paulo Carnelossi       ³ Data ³ 06-09-02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Gravacao do Cadastro de Orcto por Exercicio        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1M110Grv(nRecSEE,aRecSEC,lDeleta,aCols,aHeader)

Local nX, nY, nZ
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSEE!=0)
Local cMoeda

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho - SEE                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEE")
	
	If lAltera
		dbGoto(nRecSEE)
		RecLock("SEE",.F.)
	Else
		RecLock("SEE",.T.)
	EndIf
	For nx := 1 TO FCount()
	   If EVAL(bCampo,nx) != "EE_CODCAT"
			FieldPut(nx,M->&(EVAL(bCampo,nx)))
		EndIf	
		SEE->EE_FILIAL := xFilial("SEE")
	Next nx
	MsUnlock()
	
	For nx := 1 to Len(aCols)
		dbSelectArea("SEF")
		If !aCols[nx][Len(aCols[nx])]
			For ny := 1 TO Len(aRecSEC)
		    	SEC->(dBGoto(aRecSEC[nY]))
			   dBSelectArea("SEF")
				dbSetOrder(1)			   
			   IF dbSeek(xFilial("SEF")+SEC->EC_CODIGO+SEC->EC_ITEM+SEE->EE_MOEDA+Acols[nX][1])
					If Acols[nX][ny+1] > 0   // esta preenchido
			       RecLock("SEF",.F.)
       		       SEF->EF_CODIGO := SEC->EC_CODIGO
       		       SEF->EF_ITEM   := SEC->EC_ITEM
       		       SEF->EF_MOEDA  := SEE->EE_MOEDA
       		       SEF->EF_CODCAT := Acols[nX][1]
       		       SEF->EF_VALOR  := Acols[nX][ny+1]
       		       MsUnlock()
					Else
	    			    RecLock("SEF",.F.,.T.)
					    dbDelete()
					    MsUnlock()
					 EndIf	
            Else
					If Acols[nX][ny+1] > 0   // esta preenchido
					   RecLock("SEF",.T.)
					   SEF->EF_FILIAL := xFilial("SEF")
	       		   SEF->EF_CODIGO := SEC->EC_CODIGO
	       		   SEF->EF_ITEM   := SEC->EC_ITEM
	       		   SEF->EF_MOEDA  := SEE->EE_MOEDA
	       		   SEF->EF_CODCAT := Acols[nX][1]
	       		   SEF->EF_VALOR  := Acols[nX][ny+1]
	       		   MsUnlock()
			        EndIf
			    EndIf
			Next    

		Else
			For ny := 1 TO Len(aRecSEC)
		    	SEC->(dBGoto(aRecSEC[nY]))
			   dBSelectArea("SEF")
				dbSetOrder(1)			   
			   If dbSeek(xFilial("SEF")+SEC->EC_CODIGO+SEC->EC_ITEM+SEE->EE_MOEDA+Acols[nX][1])
    			   RecLock("SEF",.F.,.T.)
				   dbDelete()
				   MsUnlock()
				EndIf	
         Next
		EndIf
	Next
Else
	//exclui cabeca
	dbSelectArea("SEE")
	dbGoto(nRecSEE)
	cMoeda  := SEE->EE_MOEDA
	RecLock("SEE",.F.,.T.)
	dbDelete()
	MsUnlock()
	//exclui itens
	dbSelectArea("SEF")
	dbSetOrder(1)
	For nZ := 1 to Len(aCols)
		For nX := 1 to Len(aRecSEC)
			SEC->(dbGoto(aRecSEC[nX]))
			If dBSeek(xFilial("SEF")+SEC->EC_CODIGO+SEC->EC_ITEM+cMoeda+Acols[nZ][1])
				RecLock("SEF",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf	
		Next nX
	Next nZ
EndIf

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M110TudoO³ Autor ³ Paulo Carnelossi     ³ Data ³06-09-02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1M110TudoOK()

Local lRet  := .T.
Local nX, nZ

Do Case 
	Case Str(nOpcAnt,1,0)$"34"
		lRet  := .F.	
		For nZ := 1 TO Len(oGetDados:Acols)
			//consiste se existe itens
		   If !oGetDados:aCols[nZ][Len(oGetDados:aCols[nZ])] 
			  For nX := 2 TO len(oGetDados:aCols[nZ]) - 2 //ultimo elemento se eh deletado 
			  																//penultimo coluna "fantasma"
			      If oGetDados:aCols[nZ][nX] > 0  // somente valores
			    	 lRet  := .T.
			      EndIf   
			  Next
		   EndIf
		Next
		If !lRet 
	      HELP(2,"NOITENS",STR0012,STR0013)	 //"Não é possível gravar uma Orcamento por Exercicio sem valores."###"Digite pelo menos um valor por periodo."      
		EndIf
Endcase		


Return (lRet)



Function M1M110LinOK()
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M110Legen   ³ Autor ³ Edson Maricate      ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M110Legen(nReg)
Local uRetorno := .T.
Local aLegenda := {}

aLegenda := { {"BR_VERDE"	   , STR0028 },;	  //"Orçamento com valores"
			     {"BR_VERMELHO"	, STR0029}}  //"Orçamento sem valor informado"

SEE->(dbSetOrder(1))			     

If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {||SEE->(dbSeek(xFilial("SEE")+SEB->EB_CODIGO+Str(mv_par01,1,0)))}	, aLegenda[1][1]})
	Aadd(uRetorno, { {||SEE->(!dbSeek(xFilial("SEE")+SEB->EB_CODIGO+Str(mv_par01,1,0)))}	, aLegenda[2][1]})
Else
	BrwLegenda( STR0030,STR0006, aLegenda) //"Orçameto x Exercício"###"Legenda"
Endif

Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M110Ex_Inc  ºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para chamada  cadastro de exercicio  (full)          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M110Exerc()
Local aArea := GetArea()
SM1A090()
RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M110Ex_Inc  ºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para inclusao de cadastro de exercicio               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M110Ex_Inc()
Local aArea := GetArea()
A090Dlg("SEB",0,3) //Incluir Exercicio
RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110Volta ºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para voltar na grade para primeiro periodo editavel  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1M110Volta()
oGetDados:oBrowse:nColPos := 1
oGetDados:oBrowse:nColPos := 2
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110Acols ºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria acols para grade de edicao (getdados)                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110Acols(l110Inclui, aRecSEC, nOpc) 
Local aArea := GetArea()
Local cAlias := Alias()
Local nZ, nY
Local lContinua := .T.

M1M110Header(l110Inclui, aRecSEC,nOpc)

M1M1110CriaGetDados(l110Inclui, aRecSEC, nOpc)

If !l110Inclui
	dbSelectArea("SEE")
	dbSetOrder(1)
	lExistOrc := dbSeek(xFilial("SEE")+M->EE_CODIGO+M->EE_MOEDA)
   
   If Str(nOpcAnt,1,0) $ "25" .And. ! lExistOrc
      lContinua := .F.
      
   Else
	   If lExistOrc
	    	nRecSEE	:= SEE->(Recno())
	    	If Str(nOpcAnt,1,0) == "2"
	    		oSayAlt:Hide()
	      	oSayInc:Hide()
	      	oSayVis:Show()
	      	oSayDel:Hide()

	    	ElseIf Str(nOpcAnt,1,0) == "5"
	    		oSayAlt:Hide()
	      	oSayInc:Hide()
	      	oSayVis:Hide()
	      	oSayDel:Show()

	    	ElseIf Str(nOpcAnt,1,0) $ "34"
	      	oSayAlt:Show()
	      	oSayInc:Hide()
	      	oSayVis:Hide()
	      	oSayDel:Hide()
	      EndIf	
	   Else
		   nRecSEE	:= 0
	    	If Str(nOpcAnt,1,0) $ "34"
		      oSayInc:Show()
		      oSayAlt:Hide()
	      	oSayVis:Hide()
	      	oSayDel:Hide()
		   EndIf   
	   EndIf
   EndIf
EndIf   

oGetDados:aCols := {}

If lContinua
	dbSelectArea("SED")
	dbSetOrder(1)
	dbSeek(xFilial("SED"))
	While SED->(!Eof()) .And. SED->ED_FILIAL == xFilial("SED")
	
		aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
		oGetDados:Acols[Len(oGetDados:ACols)][1]  := SED->ED_CODCAT+" "+SED->ED_DESCRI
		oGetDados:Acols[Len(oGetDados:ACols)][Len(aHeader)]  := ""
		oGetDados:aCols[Len(oGetDados:ACols)][Len(aHeader)+1] := .F.
	
		SED->(dbSkip())
		
	End

	oGetDados:oBrowse:bGotFocus := {||M1M110CabOk() .And. M1M110Acols(.F., aRecSEC,If(Str(nOpcAnt,1,0)$"34",4,2))}

	For nY := 1 TO Len(aRecSEC)
		
	   SEC->(dBGoto(aRecSEC[nY]))
	   dbSelectArea("SEF")
		
	   For nZ := 1 To Len(oGetDados:Acols)
	    	IF dbSeek(xFilial("SEF")+SEC->EC_CODIGO+SEC->EC_ITEM+M->EE_MOEDA+oGetDados:Acols[nZ][1])
				oGetDados:aCols[nZ][nY+1] := SEF->EF_VALOR
			Else
				oGetDados:aCols[nZ][nY+1] := 0 //CriaVar("SEF","EF_VALOR")
			EndIf
		Next nZ	
		
	Next nY	
	
	If oEnch:oBox:lReadOnly
		M1M110AcuAcols()
	EndIf	

   //forca foco para deixar posicionar na getdados
   //se necessario trocar moeda deve utilizar F12 (parametros no mbrowse)
//	oGetDados:oBrowse:SetFocus()

	If oEnch:oBox:lReadOnly    
	   oGetDados:oBrowse:bGotFocus 	:= {||.T.}
	   oGetDados:nMax 					:= Len(oGetDados:Acols)
		oGetDados:oBrowse:Align 		:= CONTROL_ALIGN_ALLCLIENT
		oGetDados:oBrowse:Refresh()
		oGetDados:Refresh()
		M1M110Volta()
		oGetDados:oBrowse:SetFocus()
	EndIf  
   
Else
   oGetDados:oBrowse:bGotFocus 	:= {||.T.}
   oGetDados:nMax 					:= Len(oGetDados:Acols)
	oGetDados:oBrowse:Align 		:= CONTROL_ALIGN_ALLCLIENT
	oGetDados:oBrowse:Refresh()
	oGetDados:Refresh()
	HELP(2,"NOORCA","O exercicio selecionado não possui valores gravados no orçamento.","Vefirique o exercicio selecionado ou selecione a opção digitar para a digitação dos valores do orçamento.")
   oEnch:oBox:lReadOnly := .F.
   oEnch:refresh()
	oEnch:oBox:SetFocus()
	
EndIf

RestArea(aArea)
dbSelectArea(cAlias)
		
Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110HeaderºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria cabecalho para grade (getdados)                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110Header(l110Inclui, aRecSEC,nOpc)
Local nX := 1
Local aArea := GetArea()
Local cAlias := Alias()
Local nMode         := If(nOpc == 3,VM_INSERT,If(nOpc == 4,VM_UPDATE,-1)) // utilizado FieldFunction()

aHeader := {}
aRecSEC := {}

If !l110Inclui .Or. ! Empty(M->EE_CODIGO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader -- SEF -- Base SEC                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEC")
	dbSetOrder(1)
	dbSeek(xFilial("SEC")+M->EE_CODIGO)
EndIf 

AADD(aHeader,{ 	FieldDic("EE_CODCAT",SD_FTITLE,"SEE"),;
					"EE_CODCAT",;
					FieldDic("EE_CODCAT",SD_FPICTURE,"SEE"),;
					40,;
					FieldDic("EE_CODCAT",SD_FDECIMAL,"SEE"),;
                  	FieldFunction(FieldDic("EE_CODCAT",SD_FVALID,"SEE"),nMode),;
					"",;
					FieldDic("EE_CODCAT",SD_FTYPE,"SEE"),;
					FieldDic("EE_CODCAT",SD_FCONPAD,"SEE"),;	
					"",;
					FieldDic("EE_CODCAT",SD_FCOMBOBOX,"SEE"),;	
					FieldDic("EE_CODCAT",SD_FINITPAD,"SEE"),;
		        	FieldDic("EE_CODCAT",SD_FREQUIRED,"SEE"),;
					.T.,;//FieldDic("EE_CODCAT",SD_FVISUAL,"SEE"),;
					FieldFunction(FieldDic("EE_CODCAT",SD_FWHEN,"SEE"),nMode),;
		        	AClone(FieldDic("EE_CODCAT",SD_FTRIGGER,"SEE"));
				} )

If !l110Inclui .Or. ! Empty(M->EE_CODIGO)

	While !EOF() .And. SEC->EC_CODIGO = M->EE_CODIGO  .And. SEC->EC_FILIAL == xFilial("SEC")

		aAdd(aRecSEC,SEC->(Recno()))

		AADD(aHeader,{ 	TRIM(SEC->EC_DESCRI),;
							"EF_VLR"+StrZero(nX,4),;
	                   		FieldDic("EF_VALOR",SD_FPICTURE,"SEF"),;
							FieldDic("EF_VALOR",SD_FSIZE,"SEF"),;
							FieldDic("EF_VALOR",SD_FDECIMAL,"SEF"),;
                        	"SomaCatSup(oGetDados)",;//FieldFunction(FieldDic("EF_VALOR",SD_FVALID,"SEF"),nMode),;
							"",;
							FieldDic("EF_VALOR",SD_FTYPE,"SEF"),;
							FieldDic("EF_VALOR",SD_FCONPAD,"SEF"),;	
							"",;
						    FieldDic("EF_VALOR",SD_FCOMBOBOX,"SEF"),;	
				      	  	FieldDic("EF_VALOR",SD_FINITPAD,"SEF"),;
				        	FieldDic("EF_VALOR",SD_FREQUIRED,"SEF"),;
							FieldDic("EF_VALOR",SD_FVISUAL,"SEF"),;
							"VldCatSint(oGetDados)",;//FieldFunction(FieldDic("EF_VALOR",SD_FWHEN,"SEF"),nMode),;
				        	AClone(FieldDic("EF_VALOR",SD_FTRIGGER,"SEF"));
						} )

		nX++				
		dbSkip()

	End

EndIf

// Campos NULL para melhorar visualizacao da grade
AADD(aHeader,;
				{ 	"",; // FieldDic(aAuxHead[nX],SD_FTITLE,"SG1"),;
					"EF_NULL",; //FieldDic(aAuxHead[nX],SD_FFIELD,"SG1"),;
         	  		"@!",;//FieldDic("B1_UPRC",SD_FPICTURE,"SB1"),;
					1,;//FieldDic(aAuxHead[nX],SD_FSIZE,"SG1"),;
					0,;//FieldDic(aAuxHead[nX],SD_FDECIMAL,"SG1"),;
               		"",; //FieldFunction(FieldDic(aAuxHead[nX],SD_FVALID,"SG1"),nMode),;
					"",;
					"C",;//FieldDic(aAuxHead[nX],SD_FTYPE,"SG1"),;
					"",;//FieldDic(aAuxHead[nX],SD_FCONPAD,"SG1"),;	
					"",;
				   	"",;//FieldDic(aAuxHead[nX],SD_FCOMBOBOX,"SG1"),;	
		      		"",;//FieldDic(aAuxHead[nX],SD_FINITPAD,"SG1"),;
		        	"",;//FieldDic(aAuxHead[nX],SD_FREQUIRED,"SG1"),;
					.F.,; //FieldDic(aAuxHead[nX],SD_FVISUAL,"SG1"),;
					FieldFunction({{nMode, "M1M110Volta()"}},nMode),;
	   	     		"" ; //AClone(FieldDic(aAuxHead[nX],SD_FTRIGGER,"SG1"));
				} ;
	)

RestArea(aArea)
dbSelectArea(cAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma³M1M1110CriaGetDados ºAutor ³Paulo Carnelossi  ºData ³24/09/04 º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³Cria grade de edicao para os periodos apos prenchimento do    º±±
±±º        ³cabecalho                                                     º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M1110CriaGetDados(l110Inclui, aRecSEC,nOpc)

oGetDados	:= MsGetDados():New(10,2,aPosObj[2,3]-aPosObj[2,1]-16,aPosObj[2,4]-6,aHeader,nOpc,,,"M1M110LinOK","M1M110TudoOK",,,,,,,,"M1M110Del",oFolder:aDialogs[1])
oGetDados:nMax := Len(oGetDados:Acols)
oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110CabOk ºAutor  ³Paulo Carnelossi   º Data ³  24/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Checka se cabecalho esta preenchido e caso esteja nao deixa º±±
±±º          ³alterar                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110CabOk()
Local lRet 	  := .T.

If !oEnch:ChkRequired()
	lRet := .F.
	oEnch:oBox:SetFocus()
Else
   oEnch:oBox:lReadOnly := .T.
   oEnch:refresh()
EndIf 

Return lRet

/* // exemplo para colocar botao inclusao/alteracao/visualizacao consulta padrao
[CONPAD2]
NAME=SA1
ALIAS=SA1
FIELD1=A1_IDENT
FIELD2=A1_PESSOA
FIELD3=A1_NOME
RETURN1=A1_PESSOA
INSERT=1
MODIFY=1
INSERTFUNCTION=MSGSTOP("INSERT")
MODIFYFUNCTION=MSGSTOP("MODIFY")
VIEWFUNCTION=MSGSTOP("VIEW")
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110Vld ºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valid do campo EF_VALOR para nao permitir digitacao em      º±±
±±º          ³categorias financeira sintetica e qdo analitica refazer     º±±
±±º          ³acumuladores                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1M110Vld()
Local cCodCat 		:= Alltrim(PadR(oGetDados:Acols[oGetDados:nAt,1],Len(SED->ED_CODCAT)))
Local nColuna  	:= oGetDados:oBrowse:Colpos
Local nOldValor 	:= oGetDados:Acols[oGetDados:nAt, oGetDados:oBrowse:Colpos]
Local nVlrAtual 	:= &(ReadVar())
Local lRet 			:= .T.
Local aCatSint    := {}
Local nX, nZ
Local nLinha := oGetDados:nAt

If !Empty(cMascNat)	.And. Len(cMascNat) > 1
//	If M1M110Analit(cCodCat, aCatSint)
//		//Atualiza Acols das contas sinteticas
//		M1M110At_Acols(nColuna, nLinha, aCatSint, nOldValor, nVlrAtual)
//		lRet := .T.
//	Else
//		Aviso("Atenção - Categoria Sintética","Somente categorias analiticas podem receber valores.",{'Ok'})
//	EndIf

Else
   lRet := .T.	
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110AnalºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se categoria e analitica e se atualiza o array     º±±
±±º          ³aCatSint com as categorias sinteticas (acumuladoras)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110Analit(cCodCat, aCatSint)
Local lRet := .T.

If !Empty(cMascNat) .And. Len(cMascNat) > 1
   aCatSint := {}
//	For nX := 1 To Len(cMascNat)
//   	 nTamMasc += Val(Subs(cMascNat, nX, 1))
//   	 If nX != Len(cMascNat) 
//	   	 aAdd(aCatSint, PadR(Subs(cCodCat, 1, nTamMasc),Len(SED->ED_CODCAT)))
//       EndIf
//	Next
//	If Len(cCodCat) == nTamMasc
//		lRet := .T.
//   EndIf
Else
   lRet := .T.	
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110At_AºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza Acols com os valores digitados (varre do inicio    º±±
±±º          ³do acols ate a linha informada acumulando as cat sinteticas)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110At_Acols(nColuna, nLinha, aCatSint, nOldValor, nVlrAtual)
Local nX, nZ

Return

For nX := 1 TO nLinha //fazer acumulado ate linha atual 
   For nZ := 1 To Len(aCatSint)
   	If PadR(oGetDados:Acols[nX,1],Len(SED->ED_CODCAT)) == aCatSint[nZ]
			oGetDados:Acols[nX,nColuna] -= nOldValor
			oGetDados:Acols[nX,nColuna] += nVlrAtual
   	EndIf
   Next // nZ	
Next // nX

Return   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110Del ºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta ou recupera linha posicionada acumulando / retirando º±±
±±º          ³valores das cat financeiras sinteticas                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static lLinDel
Function M1M110Del()
Local cCodCat 		:= Alltrim(PadR(oGetDados:Acols[oGetDados:nAt,1],Len(SED->ED_CODCAT)))
Local nLinha := oGetDados:nAt
Local aCatSint := {}
Local nZ

If lFlag

	lLinDel := ! oGetDados:Acols[oGetDados:nAt, Len(oGetDados:Acols[oGetDados:nAt])]

Else

	If lLinDel
		If !Empty(cMascNat) 	.And. Len(cMascNat) > 1
			If M1M110Analit(cCodCat, aCatSint)
				For nZ := 2 To Len(oGetDados:Acols[nLinha])-2
					nVlrAtual := oGetDados:Acols[nLinha, nZ]
					M1M110At_Acols(nZ, nLinha, aCatSint, nVlrAtual, 0)
      		Next
			EndIf
		EndIf
	Else
		If !Empty(cMascNat) .And. Len(cMascNat) > 1
			If M1M110Analit(cCodCat, aCatSint)
				For nZ := 2 To Len(oGetDados:Acols[nLinha])-2
					nVlrAtual := oGetDados:Acols[nLinha, nZ]
					M1M110At_Acols(nZ, nLinha, aCatSint, 0, nVlrAtual)
      		Next
			EndIf
		EndIf
	EndIf
	oGetDados:oBrowse:Refresh()
EndIf

lFlag := !lFlag

Return(.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110AcuAºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acumulas as contas sinteticas do acols carregado            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110AcuAcols()
Local nX
For nX := 1 TO Len(oGetDados:Acols)
  M1M110ZeraLinha(nX)
Next
For nX := 1 TO Len(oGetDados:Acols)
	M1M110LinhaAtualiza(nX)
Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110ZeraºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Zera as linhas de contas sinteticas                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110ZeraLinha(nLinha)
Local cCodCat 		:= Alltrim(PadR(oGetDados:Acols[nLinha,1],Len(SED->ED_CODCAT)))
Local aCatSint    := {}
Local nZ

If !Empty(cMascNat) .And. Len(cMascNat) > 1	
	If ! M1M110Analit(cCodCat, aCatSint)
		//Zera Acols das contas sinteticas
		For nZ := 2 To Len(oGetDados:Acols[nLinha])-2
		   If ! oGetDados:Acols[nLinha][Len(oGetDados:Acols[nLinha])]
				oGetDados:Acols[nLinha,nZ] := 0
			EndIf
      Next
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M110LinhºAutor  ³Paulo Carnelossi    º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza linha de contas sinteticas                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M1M110LinhaAtualiza(nLinha)
Local cCodCat 		:= Alltrim(PadR(oGetDados:Acols[nLinha,1],Len(SED->ED_CODCAT)))
Local aCatSint    := {}
Local nZ

If !Empty(cMascNat) .And. Len(cMascNat) > 1	
	If M1M110Analit(cCodCat, aCatSint)
		For nZ := 2 To Len(oGetDados:Acols[nLinha])-2
			nVlrAtual := oGetDados:Acols[nLinha, nZ]
		   If ! oGetDados:Acols[nLinha][Len(oGetDados:Acols[nLinha])]
				M1M110At_Acols(nZ, nLinha, aCatSint, 0, nVlrAtual)
			EndIf	
      Next
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M110Imp   ºAutor  ³ Edson Maricate     º Data ³  04/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de criacao de orcamentos baseados em valores        º±±
±±º          ³ anteriores realizados no sistema.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M110Imp()
Local aParam
Local nValor := 0
Local cIndex
cMoeda := Str(mv_par01,1,0)

If ParamBox(  {	{ 1 ,"Categoria de",SPACE(Len(SED->ED_CODCAT)),"@!" 	 ,""  ,"SED" ,"" ,65 ,.F. }, { 1 ,"Categoria Ate",SPACE(Len(SED->ED_CODCAT)),"@!" 	 ,""  ,"SED" ,"" ,65 ,.F. } },"Importar movimentos para o Orçamento do mesmo ano",@aParam)
	
	If Empty(aParam[1]) .Or. Empty(aParam[2])
		Alert(STR0043)  // "Categoria De/Ate deve ser informada."
	Else
		DbSelectArea("SE5")
		cIndex := CriaTrab(Nil, .F.)
		IndRegua("SE5",cIndex,"E5_FILIAL+DTOS(E5_DTCRED)+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_NUMCHEQ")
		SEC->(dbSetOrder(1))
	
		dbSelectArea("SEF")
		dbSetOrder(1)
		dbSeek(xFilial("SEF")+SEB->EB_CODIGO)
		While !Eof() .And. SEB->EB_CODIGO == SEF->EF_CODIGO ;
					 .And. SEF->EF_CODCAT >= aParam[1] ;
					 .And. SEF->EF_CODCAT <= aParam[2] .And. SEF->EF_FILIAL == xFilial("SEF")// apaga apenas os orçamentos das categorias selecionadas
			reclock("SEF",.F.,.T.)
			dbDelete()
			MsUnlock()
			dbSkip()
		End
		
	
		dbSelectArea("SED")
		dbSeek(xFilial("SED"))
		While !Eof()  .And. SED->ED_FILIAL == xFilial("SED")
			dbSelectArea("SEC")
			dbSetOrder(1)
			dbSeek(xFilial("SEC")+SEB->EB_CODIGO)
			While !Eof() .And. SEB->EB_CODIGO==SEC->EC_CODIGO .And. SEC->EC_FILIAL == xFilial("SEC")
				If SED->ED_CODCAT >= aParam[1] .And. SED->ED_CODCAT <= aParam[2]
					nValor := 0
					dbSelectArea("SE5")
					dbSetOrder(1)
					ApplyFilter("E5_FILIAL == '" + xFilial('SE5') + "' .And. E5_CODCAT >= '" + aParam[1] +;
									 "' .And. E5_CODCAT <= '" + aParam[2] + "'")
					dbSeek(xFilial("SE5")+DTOS(SEC->EC_INICIO),.T.)
					While !Eof() .And. SE5->E5_DTCRED <= SEC->EC_FINAL .And. SE5->E5_DTCRED >= SEC->EC_INICIO .And. SE5->E5_FILIAL == xFilial("SE5")
						If SE5->E5_CODCAT == SED->ED_CODCAT
							nValor += SE5->E5_VALPAG
						EndIf
						dbSelectArea("SE5")
						dbSkip()
					End
					dbSelectArea("SEF")
					dbSetOrder(1)
					If dbSeek(xFilial("SEF")+SEB->EB_CODIGO+SEC->EC_ITEM+"1"+SED->ED_CODCAT)
						RecLock("SEF",.F.)
						SEF->EF_VALOR := nValor
						MsUnlock()
					Else 
						RecLock("SEF",.T.)
						SEF->EF_FILIAL := xFilial("SEF")
						SEF->EF_CODIGO := SEB->EB_CODIGO
						SEF->EF_ITEM	:= SEC->EC_ITEM
						SEF->EF_MOEDA := "1"
						SEF->EF_CODCAT := SED->ED_CODCAT
						SEF->EF_VALOR := nValor
					EndIf
				EndIf
				dbSelectArea("SEC")
				dbSkip()			
			End
			dbSelectArea("SED")
			dbSkip()
		End
		
		If File(cIndex)
			fErase(cIndex)
		EndIf
			
	EndIf  	
		
EndIf


dbSelectArea("SEB")

mv_par01:=Val(cMoeda)

Return   



//-------------------------------------------------------------------
/*/{Protheus.doc} GetTitle
Verifica qual é o título correto para a janela de OrçamentoxExercicio
@author Felipe Leno
@since 24/09/2012
/*/
//-------------------------------------------------------------------
Static Function GetTitle(nOpc)
Local cTitle := STR0007 + " - " //"Cadastro de Orcamentos x Exercicios"

If nOpc==2	 //Visualizar
	cTitle += Upper(STR0002) //Visualizar
ElseIf nOpc==4 //Alterar
	cTitle += Upper(STR0004) //Alterar
ElseIf nOpc==5 //Excluir
	cTitle += Upper(STR0005) //Excluir
EndIf

Return cTitle

//-------------------------------------------------------------------
/*/{Protheus.doc} VldCatSint
Verifica se o campo pode ser editado
@author Guilherme Spadaccia
@since 29/01/2014
/*/
//-------------------------------------------------------------------
Function VldCatSint(oGetDados)
Local cCat       := oGetDados:aCols[oGetDados:nAt][1]
Local nPos       := At("   ",cCat)
Local cValid     := Alltrim(SubStr(cCat,1,nPos))
Local lRet       := .F.

If SED->(DbSeek(xFIlial("SED")+cValid))
	If SED->ED_CLASSE == "2" .And. !Empty(SED->ED_CATSUP)
		lRet := .T.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SomaCatSup
Faz a soma do valor nas categorias superiores
@author Guilherme Spadaccia
@since 29/01/2014
/*/
//-------------------------------------------------------------------
Function SomaCatSup(oGetDados)
Local cCat       := oGetDados:aCols[oGetDados:nAt][1]
Local nPos       := At("   ",cCat)
Local cValid     := Alltrim(SubStr(cCat,1,nPos))
Local cCatSup    := ""
Local nPosSup    := 0
Local nColPos    := oGetDados:oBrowse:nColPos

If SED->(DbSeek(xFIlial("SED")+cValid))
	If SED->ED_CLASSE == "2" .And. !Empty(SED->ED_CATSUP)
		cCatSup := SED->ED_CATSUP
		While !Empty(cCatSup)
			If SED->(DbSeek(xFilial("SED")+cCatSup))
				nPosSup := aScan(oGetDados:aCols,{|x| Alltrim(SubStr(x[1],1,At("   ",x[1]))) == Alltrim(cCatSup)})
				If nPosSup > 0
					oGetDados:aCols[nPosSup][nColPos] -= oGetDados:aCols[oGetDados:nAt][nColPos]
					oGetDados:aCols[nPosSup][nColPos] += &(aHeader[nColPos][2])
				EndIf
				cCatSup := SED->ED_CATSUP
			Else
				cCatSup := ""
			EndIf
		End
	EndIf
EndIf

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} ProcSomCat
Reprocessa a tabela de Orçamento x Exercício fazendo a soma do valor 
nas categorias superiores

@author Guilherme Spadaccia
@since 29/01/2014
/*/
//-------------------------------------------------------------------
Function ProcSomCat()
Local cAno       := ""
Local cItem      := ""
Local cCodCat    := ""
Local cMoeda     := ""
Local cCatSup    := ""
Local nRecNo     := 0
Local nValor     := 0

DbSelectArea("SED")
DbSetorder(1)

DbSelectArea("SEF")
DbSetOrder(1)
DbGoTop()

cAno    := SEF->EF_CODIGO
cItem   := SEF->EF_ITEM
cMoeda  := SEF->EF_MOEDA
cCodCat := SEF->EF_CODCAT

While SEF->(!EOF())
	IncProc()
	//Caso mude a chave atualiza as variaveis
	If cAno != SEF->EF_CODIGO .Or. cItem != SEF->EF_ITEM .Or. cMoeda != SEF->EF_MOEDA
		cAno    := SEF->EF_CODIGO
		cItem   := SEF->EF_ITEM
		cMoeda  := SEF->EF_MOEDA
	EndIf
	cCodCat := SEF->EF_CODCAT
	If SED->(DbSeek(xFilial("SED")+cCodCat))
		If SED->ED_CLASSE == "1"
			RecLock("SEF",.F.)
			SEF->EF_VALOR := 0
			MsUnlock()
		ElseIf SED->ED_CLASSE == "2" .And. !Empty(SED->ED_CATSUP)
			If SEF->EF_VALOR > 0
				nRecNo  := SEF->(RecNo())
				nValor  := SEF->EF_VALOR
				cCatSup := SED->ED_CATSUP
				While !Empty(cCatSup)
					If SED->(DbSeek(xFilial("SED")+cCatSup))
						If SEF->(DbSeek(xFilial("SEF")+cAno+cItem+cMoeda+cCatSup))//EF_FILIAL+EF_CODIGO+EF_ITEM+EF_MOEDA+EF_CODCAT
							RecLock("SEF",.F.)
							SEF->EF_VALOR += nValor
							MsUnlock()
							cCatSup := SED->ED_CATSUP
						Else
							RecLock("SEF",.T.)
							SEF->EF_FILIAL := xFilial("SEF")
							SEF->EF_CODIGO := cAno
							SEF->EF_ITEM   := cItem
							SEF->EF_CODCAT := cCatSup
							SEF->EF_MOEDA  := cMoeda
							SEF->EF_VALOR  := nValor
							MsUnlock()
							cCatSup := SED->ED_CATSUP
						EndIf
					Else
						cCatSup := ""
					EndIf
				End
				SEF->(DbGoTo(nRecNo))
			EndIf
		EndIf
	EndIf
	SEF->(DbSkip())
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmVerOE
Verifica tabelas desatualizadas no Orçamento x Exercício

@author Helena Ayumi Amano
@since 15/06/2015
/*/
//-------------------------------------------------------------------
Function SmVerOE()
Local lRet := .F.
dbSelectArea("SEB")
dbSetOrder(1)
If dbSeek(LEFT(xFilial("SEB"), 2))
	While !Eof() .And. LEFT(SEB->EB_FILIAL, 2) == LEFT(xFilial("SEB"), 2)
		If Len(AllTrim(SEB->EB_FILIAL)) <= 2
			lRet := .T.
			Exit
		EndIf
		dbSkip()
	End
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FoundOE
Procura tabelas desatualizadas no Orçamento x Exercício e as reprocessa

@author Helena Ayumi Amano
@since 15/06/2015
/*/
//-------------------------------------------------------------------

Static Function FoundOE()
Local lRet := .F.
Local aFiliais  := ListFil(LEFT(cFilAnt, 2))

lRet := SmVerOE()
//Se existe algum Orçamento x Exercício não associado a uma filial exibe um diálogo de seleção de filiais

If lRet .And. Len(Alltrim(xFilial("SE1"))) == 4 
	//Se existe tabela a ser processada e se o financeiro for descentralizado	
	If Len(aFiliais) > 1
		MsgInfo("Há Orçamentos x Exercício não associados a uma filial")
		ReprocOE(aFiliais)
	Else
		ReprocFil(aFiliais)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ReprocOE
Cria um diálogo para que o usuário decida de qual filial pertence o
Orçamento x Exercício

@author Helena Ayumi Amano
@since 15/06/2015
/*/
//-------------------------------------------------------------------

Static Function ReprocOE(aFiliais) 
Local oListBox
Local lQual,oQual,cVarQ
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Seleção de Filial") STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
oDlg:lEscClose := .F.
@ 05,15 TO 125,300 LABEL OemToAnsi("Marque a Filial a ser considerada no processamento") OF oDlg  PIXEL
@ 15,20 LISTBOX oQual VAR cVarQ Fields HEADER "",OemToAnsi("Filial"),OemToAnsi("Descrição"),OemToAnsi("CNPJ") SIZE 273,090 ON DBLCLICK SelecFil(oQual, aFiliais) NoScroll OF oDlg PIXEL
oQual:SetArray(aFiliais)
oQual:bLine := { || {If(aFiliais[oQual:nAt,1],oOk,oNo), aFiliais[oQual:nAt,2], aFiliais[oQual:nAt,3], aFiliais[oQual:nAt,4]}}
DEFINE SBUTTON FROM 134,240 TYPE 1 ACTION If(ReprocFil(aFiliais),oDlg:End(),MsgAlert("Você deve selecionar uma filial")) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SelecFil
Seleciona apenas 1 opção no checkbox
Exemplo: empresa 01

@author Helena Ayumi Amano
@since 15/06/2015
/*/
//-------------------------------------------------------------------

Static Function SelecFil(oQual, aFiliais)
Local nX

For nX := 1 To Len(aFiliais)
	aFiliais[nX,1] := .F.
Next 

aFiliais[oQual:nAt,1] := .T.

oQual:Refresh()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ListFil
Seleciona somente Filiais existentes para determinada empresa,
Exemplo: empresa 01

@author Helena Ayumi Amano
@since 15/06/2015
/*/
//-------------------------------------------------------------------
Static Function ListFil(cEmp)
Local aFiliais := {}
Local aAreaXX2	:= XX2->(GetArea())

dbSelectArea("XX2")
dbSetOrder(1)   
ApplyFilter("XX2_GRUPO == '" + cEmp + "'")
dbGoTop()
While !Eof()
	Aadd(aFiliais,{.F.,(cEmp + XX2_CODFIL),XX2_DSCFIL,XX2_CNPJ})
	XX2->(dbSkip())
EndDo

RestArea(aAreaXX2)
Return aFiliais

//-------------------------------------------------------------------
/*/{Protheus.doc} ReprocFil
Executa o reprocessamento das tabelas de Orçamento x Exercício

@author Helena Ayumi Amano
@since 16/06/2015
/*/
//-------------------------------------------------------------------
Static Function ReprocFil(aArray)
Local nX
Local nFilSel
Local cEmp := LEFT(cFilAnt, 2)
Local aTabelas := {"SEB", "SEC", "SEF"}
Local lRet := .F.	

For nX := 1 To Len(aArray)
	If aArray[nX,1]
		nFilSel := nX
		Exit
	EndIf
Next

If !Empty(nFilSel)
	For nX := 1 To Len(aTabelas)
		//Reprocessar SEB, SEC, SEF
		dbSelectArea(aTabelas[nX])
		dbSetOrder(1)
		dbGoTop()
		
		If dbSeek(cEmp)
			While !Eof() .And.;
			 LEFT((aTabelas[nX])->(&(FPrefix(aTabelas[nX]) + "_FILIAL")), 2) == cEmp .And. ;
			 Len(AllTrim((aTabelas[nX])->(&(FPrefix(aTabelas[nX]) + "_FILIAL")))) <= 2 
				//
				RecLock(aTabelas[nX], .F.)
				(aTabelas[nX])->(&(FPrefix(aTabelas[nX]) + "_FILIAL")) := aArray[nFilSel][2]
				dbSeek(cEmp)
				//(aTabelas[nX])->(dbGoTop())
				MsUnlock()
			EndDo
		EndIf
	Next
	lRet := .T.
EndIf

CriaOE()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaOE
Cria Orçamento x Exercício se não houver para a filial corrente

@author Helena Ayumi Amano
@since 16/06/2015
/*/
//-------------------------------------------------------------------
Static Function CriaOE()
dbSelectArea("SEB")
dbSetOrder(1)
dbGoTop()

If !dbSeek(cFilAnt)
	M1A090Pop_Exerc()
EndIf

Return