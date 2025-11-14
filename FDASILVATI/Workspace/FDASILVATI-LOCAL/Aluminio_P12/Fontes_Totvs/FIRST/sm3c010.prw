#INCLUDE "sm3c010.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM3C010  ³ Autor ³ Edson Maricate        ³ Data ³ 18-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de consulta ao produto.                             ³±±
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
Function SM3C010()

Local aPerg := {	{"M3C010","01","Considera da Data  ?","¨Consid.desde Fch. ?","Consider From Date ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'01/01/02'","","","","","","","","","","","","","","","","","","","","",""},;
					{"M3C010","02","Ate a Data         ?","¨Hasta la Fecha    ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/10'","","","","","","","","","","","","","","","","","","","","",""} }


Private aRotina 	:={	{ STR0001,		"AxPesqui"	,1},; //"Pesquisar"
	   					{ STR0002,		"M3010Con"	,2},; //"Consultar"
    					{ STR0053,"M3010Grd"	,2},; //"Consultar Grade"
    					{ STR0066, { || pergunte("M3C010",.T.) }, 2} } //"Parâmetros"

Private cFilSC1 := xFilial("SC1")
Private cFilSC2 := xFilial("SC2")
Private cFilSC5 := xFilial("SC5")
Private cFilSC6 := xFilial("SC6")
Private cFilSC8 := xFilial("SC8")
Private cFilSB2 := xFilial("SB2")
Private cFilSD4 := xFilial("SD4")
Private cFilSB1 := xFilial("SB1")
Private cFilSA5 := xFilial("SA5")

Private lGrade := .F.
Private nTotSldGrd := 0  
//Private aColsCon	:= {}
Private oGetDados

CreateSX1(aPerg)

Pergunte("M3C010",.T.)

SetKey( VK_F12, { || pergunte("M3C010",.T.) } )

mBrowse("SB1",STR0003,aRotina) //"Consulta Produto"

Set Key VK_F12 to 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3010Con³ Autor ³ Edson Maricate          ³ Data ³ 18/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a dialog da consulta                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATC050                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3010Con()
LOCAL oTree
LOCAL oDlg
LOCAL oFont
LOCAL oPanel
LOCAL oMainWnd	:= GetMainWnd()
LOCAL nSaldoIni:=0
LOCAL nTop    := oMainWnd:nTop+23
LOCAL nLeft   := oMainWnd:nLeft+5
LOCAL nBottom := oMainWnd:nBottom-60
LOCAL nRight  := oMainWnd:nRight-10
LOCAL nOldEnch:= 1
LOCAL bChange := {|| Nil }
LOCAL lFoundSB2:=.F.
LOCAL lFoundSB5:=.F.
LOCAL aEnch[18]//17 - Alterado por Rafael Almeida - Consulta por grade de produto.
LOCAL aMrp:={}
LOCAL aTotais:={}
LOCAL aSVAlias:= {}
LOCAL aButtons:= { {'PGNEXT',{|| If(Val(SubStr(oTree:GetCargo(),6,12))=0,M3C010Tree(@oTree,aTotais,SubStr(oTree:GetCargo(),3,3),.F.,aMrp,@nSaldoIni),),Eval(oTree:bChange) },STR0007 ,STR0044},; //"Expande consulta posicionada" ## "Expande" 
					{'AUTOM',{|| M3C010Tree(@oTree,aTotais,"",.T.,aMrp,@nSaldoIni),Eval(oTree:bChange) },STR0008,STR0045 },; //"Expande todas consultas" ## "Tudo"
					{'RELATORIO',{|| M3C010Imp(oTree:cArqTree,aTotais,aMrp,nSaldoIni)},STR0009 ,STR0046 }} //"Imprime Consulta" ## "Imprime"
					
lGrade := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as variaveis de memoria do SB1               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSVAlias,"SB1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona para carregar variaveis de memoria do SB2  ³
//³ Executa esse processo para agilizar na visualizacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB2")
dbSetOrder(1)
lFoundSB2:=dbSeek(xFilial("SB2")+SB1->B1_CODPROD)

DEFINE FONT oFont NAME "Arial" SIZE 0, -10
DEFINE MSDIALOG oDlg TITLE STR0003 OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight  //"Consulta Produto"
oFolder := TFolder():New(12,0,{STR0010},{},oDlg,,,, .T., .F.,nRight-nLeft,nBottom-nTop-12,)  //"Dados"
oFolder:aDialogs[1]:oFont := oDlg:oFont
oTree := dbTree():New(2, 2,((nBottom-nTop)/2)-24,159,oFolder:aDialogs[1],,,.T.)

oTree:SetFont(oFont)
oTree:lShowHint:= .F. 
oPanel := TPanel():New(2,160,'',oFolder:aDialogs[1], oDlg:oFont, .T., .T.,, ,(nRight-nLeft)/2-160,((nBottom-nTop)/2)-25,.T.,.T. )
M3C010Tree(@oTree,aTotais,"",.F.,aMrp,@nSaldoIni)
lOneColumn := If((nRight-nLeft)/2-178>312,.F.,.T.)


If lFoundSB2
	AADD(aSVAlias,"SB2")
	aEnch[2] := Msmget():New(0,0,((nBottom-nTop)/2)-25,(nRight-nLeft)/2-160,"SB2",2,,,lOneColumn,oPanel)
	aEnch[2]:Hide()
EndIf

aEnch[1]:= MsMGet():New(0,0,((nBottom-nTop)/2)-25,(nRight-nLeft)/2-160,"SB1",2,,,lOneColumn,oPanel)

//atencao --> colocado abaixo no bChange o RegToMemory(cTreeAlias somente para criar 
//as variaveis M-> (por isso o If != "MRP" somente para arquivos siga)
oTree:bChange := {|| cTreeAlias := SubStr(oTree:GetCargo(),3,3),;
					nTreeRec := Val(SubStr(oTree:GetCargo(),6,12)),If(cTreeAlias!="MRP",RegToMemory(cTreeAlias,.F.),.T.),;
					M3M010DlgV(cTreeAlias,nTreeRec,@oTree,aSValias,@aEnch,{0,0,((nBottom-nTop)/2)-24,(nRight-nLeft)/2-160},@nOldEnch,@oPanel,aTotais,aMrp,nSaldoIni),Eval(bChange)}

//oTree:bLDblClick := {|| Alert("Teste Duplo Click")}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
Release Object oTree
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M010DlgV³ Autor ³Edson Maricate         ³ Data ³ 07-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que mostra as informacoes detalhadas da consulta       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M3M010DlgV(cAlias,nRecView,oTree,aSVAlias,aEnch,aPos,nOldEnch,oPanel,aTotais,aMrp,nSaldoIni)
Local aDados    := {}
Local aArea		:= GetArea()
Local nPosAlias	:= aScan(aSVAlias,cAlias)
Local nPostotais:= 0// Ascan(aTotais,{|x| x[1]== SubStr(oTree:GetCargo(),3,3)})
Local lOneColumn:= If(aPos[4]-aPos[2]>312,.F.,.T.)
Local oScroll
Local k			:= 0 

If lGrade
	nPostotais:= Ascan(aTotais,{|x| x[1]== SubStr(oTree:GetCargo(),1,5)})
Else
	nPostotais:= Ascan(aTotais,{|x| x[1]== SubStr(oTree:GetCargo(),3,3)})
EndIF

If (nRecView <> 0).and.(cAlias!=STR0014)
	dbSelectArea(cAlias)
	dbGoto(nRecView)	
	RegToMemory(cAlias,.F.,.F.)
	If VALTYPE(aEnch[nOldEnch]) == "O"
		aEnch[nOldEnch]:Hide()
		If nPosAlias > 0
			If lGrade
				Do Case                 
					Case cAlias == "SB4"
						aEnch[1]:Refresh()
						aEnch[1]:Show()
						nOldEnch:=1     
					Case cAlias == "SB1"
						aEnch[2]:Refresh()
						aEnch[2]:Show()
						nOldEnch:=2     
					Case cAlias == "SB2"
						aEnch[3]:Refresh()
						aEnch[3]:Show()
						nOldEnch:=3
					Case cAlias == "SC1"
						aEnch[4]:Refresh()
						aEnch[4]:Show()                                           
						noldEnch:=4
					Case cAlias == "SC8"
						aEnch[5]:Refresh()
						aEnch[5]:Show()
						noldEnch:=5
					Case cAlias == "SC2"
						aEnch[6]:Refresh()
						aEnch[6]:Show()
						noldEnch:=6
					Case cAlias == "SC6"
						aEnch[7]:Refresh()
						aEnch[7]:Show()
						noldEnch:=7
					Case cAlias == "SD4"
						aEnch[8]:Refresh()
						aEnch[8]:Show()
						noldEnch:=8 
					Case cAlias == "SA5"
						aEnch[9]:Refresh()
						aEnch[9]:Show()
						noldEnch:=9
				EndCase
			Else       
				Do Case
					Case cAlias == "SB1"
						aEnch[1]:Refresh()
						aEnch[1]:Show()				
						nOldEnch:=1     
					Case cAlias == "SB2"
						aEnch[2]:Refresh()
						aEnch[2]:Show()
						nOldEnch:=2
					Case cAlias == "SC1"
						aEnch[3]:= Consulta("SC1",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[3] <> NIL
							aEnch[3]:Refresh()
							aEnch[3]:Show()
						EndIf
						noldEnch:=3
					Case cAlias == "SC8"
						aEnch[4]:= Consulta("SC8",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[4] <> NIL					
							aEnch[4]:Refresh()					
							aEnch[4]:Show()
						EndIf
						noldEnch:=4
					Case cAlias == "SC2"
						aEnch[5]:= Consulta("SC2",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[5] <> NIL
							aEnch[5]:Refresh()
							aEnch[5]:Show()
						EndIf
						noldEnch:=5	  
					Case cAlias == "SC6"
						aEnch[6]:= Consulta("SC6",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)					
						If aEnch[6] <> NIL
							aEnch[6]:Refresh()
							aEnch[6]:Show()
						EndIf
						noldEnch:=6
					Case cAlias == "SD4"
						aEnch[7]:= Consulta("SD4",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[7] <> NIL
							aEnch[7]:Refresh()
							aEnch[7]:Show()
						EndIf					
						noldEnch:=7
					Case cAlias == "SC5"
						aEnch[8]:= Consulta("SC5",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[9] <> NIL
							aEnch[9]:Refresh()
							aEnch[8]:Show()
						EndIf
						noldEnch:=8
					Case cAlias == "SA5"
						aEnch[9]:= Consulta("SA5",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						If aEnch[9] <> NIL
							aEnch[9]:Refresh()
							aEnch[9]:Show()
						EndIf					
						noldEnch:=9
				EndCase        
		
			EndIf
		
		Else
			oPanel:Hide()
			If lGrade
				Do Case
					Case cAlias == "SB4"
						aAdd(aSVAlias,"SB4")					
						aEnch[1]:= Consulta("SB4",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[1],@nOldEnch,1)	
					Case cAlias == "SB1"
						aAdd(aSVAlias,"SB1")
						aEnch[2]:= Consulta("SB1",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[2],@nOldEnch,2)
					Case cAlias == "SB2"
						aAdd(aSVAlias,"SB2")
						aEnch[3]:= Consulta("SB2",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[3],@nOldEnch,3)
					Case cAlias == "SC1"
						aAdd(aSVAlias,"SC1")
						aEnch[4]:= Consulta("SC1",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[4],@nOldEnch,4)
					Case cAlias == "SC8"
						aAdd(aSVAlias,"SC8")
						aEnch[5]:= Consulta("SC8",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[5],@nOldEnch,5)
					Case cAlias == "SC2"
						aAdd(aSVAlias,"SC2")
						aEnch[6]:= Consulta("SC2",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[6],@nOldEnch,6)
					Case cAlias == "SC6"               //EXISTIA SOMENTE ESTE
						dbSelectArea("SC6")
						aAdd(aSVAlias,"SC6")
						aEnch[7]:= Consulta("SC6",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[7],@nOldEnch,7)
					Case cAlias == "SD4"
						aAdd(aSVAlias,"SD4")
						aEnch[18]:= Consulta("SD4",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[8],@nOldEnch,8)
					Case cAlias == "SA5"
						aAdd(aSVAlias,"SA5")
						aEnch[9]:= Consulta("SA5",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[9],@nOldEnch,9)
				EndCase
			Else
				Do Case
					Case cAlias == "SB1"
						aAdd(aSVAlias,"SB1")
						aEnch[1]:= Consulta("SB1",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[1],@nOldEnch,1)
					Case cAlias == "SB2"
						aAdd(aSVAlias,"SB2")
						aEnch[2]:= Consulta("SB2",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[2],@nOldEnch,2)
					Case cAlias == "SC1"
						aAdd(aSVAlias,"SC1")
						aEnch[3]:= Consulta("SC1",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[3],@nOldEnch,3)
					Case cAlias == "SC8"
						aAdd(aSVAlias,"SC8")
						aEnch[4]:= Consulta("SC8",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[4],@nOldEnch,4)
					Case cAlias == "SC2"
						aAdd(aSVAlias,"SC2")
						aEnch[5]:= Consulta("SC2",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[5],@nOldEnch,5)			
					Case cAlias == "SC6"
						aAdd(aSVAlias,"SC6")
						aEnch[6]:= Consulta("SC6",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[6],@nOldEnch,6)
					Case cAlias == "SD4"
						aAdd(aSVAlias,"SD4")
						aEnch[7]:= Consulta("SD4",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[7],@nOldEnch,7)
					Case cAlias == "SA5"
						aAdd(aSVAlias,"SA5")
						aEnch[9]:= Consulta("SA5",aPos[1],aPos[2],aPos[3],aPos[4],@oPanel,oTree:GetCargo(),aPos)
						Atualiza(aEnch[9],@nOldEnch,9)
				EndCase
			EndIf
			oPanel:Show()
		EndIf
    Endif
Else

	aEnch[nOldEnch]:Hide()
	If (nPosTotais > 0).or.(cAlias==STR0014)
		Do Case
			Case cAlias == "SB2"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Transform(aTotais[nPosTotais,3] ,"@E 99,999,999.99999")}) //"Quantidade                             "
				AADD(aDados,{STR0057,Transform(aTotais[nPosTotais,4] ,"@E 99,999,999.99999")}) //"Quantidade Final do Último Fechamento  "
				AADD(aDados,{STR0058,Transform(aTotais[nPosTotais,5] ,"@E 99,999,999.99999")}) //"Quantidade Prevista para Sol. Compra   "
				AADD(aDados,{STR0059,Transform(aTotais[nPosTotais,6] ,"@E 99,999,999.99999")}) //"Quantidade Prevista para Ped. Compra   "
				AADD(aDados,{STR0060,Transform(aTotais[nPosTotais,7] ,"@E 99,999,999.99999")}) //"Quantidade Prevista Or.Producao Entrada"
				AADD(aDados,{STR0061,Transform(aTotais[nPosTotais,8] ,"@E 99,999,999.99999")}) //"Quantidade Prevista Or. Producao Saida "
				AADD(aDados,{STR0062,Transform(aTotais[nPosTotais,9] ,"@E 99,999,999.99999")}) //"Quantidade Empenhada Pedido de Vendas  "
				AADD(aDados,{STR0063,Transform(aTotais[nPosTotais,10],"@E 99,999,999.99999")}) //"Quantidade em Poder 3. sem Movimentaçao"
				AADD(aDados,{STR0064,Transform(aTotais[nPosTotais,11],"@E 99,999,999.99999")}) //"Quantidade de Terceiros em nosso Poder "
				AADD(aDados,{STR0065,Transform(aTotais[nPosTotais,12],"@E 99,999,999.99999")}) //"Quantidade nossa em Poder Terceiros    "
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SC1"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)})  //"Quantidade"
				AADD(aDados,{STR0012,Str(aTotais[nPosTotais,4],20)}) //"Quantidade ja entregue"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SC8"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)})  //"Quantidade"
				AADD(aDados,{STR0012,Str(aTotais[nPosTotais,4],20)})  //"Quantidade ja entregue"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SD4"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)}) //"Quantidade"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SC2"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)})  //"Quantidade"
				AADD(aDados,{STR0012,Str(aTotais[nPosTotais,4],20)})  //"Quantidade ja entregue"
				AADD(aDados,{STR0013,Str(aTotais[nPosTotais,5],20)})  //"Quantidade perdida"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SC6"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)})  //"Quantidade"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
			Case cAlias == "SA5"
				AADD(aDados,{aTotais[nPosTotais,2],""})
				AADD(aDados,{"",""})
				AADD(aDados,{STR0011,Str(aTotais[nPosTotais,3],20)})  //"Quantidade"
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})				
			Case cAlias == STR0014 //"MRP"
				AADD(aDados,{STR0014,"","","",""}) //"MRP"
				AADD(aDados,{"","","","",""})
				AADD(aDados,{STR0015,STR0016,STR0017,STR0018,STR0019}) //"Data"###"Sld.Inicial"###"Qtd.Entrada"###"Qtd.Saida"###"Sld. Final"
				AADD(aDados,{"","","","",""})
				// Montar a linha com saldo inicial
				aMRP := aSort( aMRP,,, { |x,y| x[1] < y[1] } )
				For k:=1 to Len(aMRP)
					AADD(aDados,{DtoC(aMRP[k][1]),Str(nSaldoIni,20),Str(aMRP[k][2],20),Str(aMRP[k][3],20),Str((nSaldoIni+aMRP[k][2])-aMRP[k][3],20)})
					nSaldoIni := (nSaldoIni+aMRP[k][2])-aMRP[k][3]
				Next k
				MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
	
		EndCase		
		aEnch[18]:=oScroll//17
		aEnch[18]:Show()//17
		nOldEnch:=18//17				
	ElseIf SubStr(oTree:GetCargo(),1,5) == "02SB4"
		AADD(aDados,{STR0052,""}) //"Saldo Total da Grade"
		AADD(aDados,{"",""})
		AADD(aDados,{STR0011,Str(nTotSldGrd,20)}) //"Quantidade"
		MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_BLUE}})
	Else				
		AADD(aDados,{STR0020}) //"Nao existem totais para essa consulta."
		AADD(aDados,{""})
		AADD(aDados,{STR0021})  //"Pressione o botao na barra de ferramentas para expandir a consulta."
		MatScrDisp(aDados,@oScroll,@oPanel,aPos,{{1,CLR_RED}})
		aEnch[18]:=oScroll//17
		aEnch[18]:Show()//17
			nOldEnch:=18//17

	EndIf
EndIf
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3C010Tree³ Autor ³Edson Maricate         ³ Data ³ 18-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que monta o Tree da consulta de produto                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3C010Tree(oTree,aTotais,cAlias,lTodos,aMrp,nSaldoIni)
Local aArea	:= GetArea(),aAreaBack:={}
Local cAliasTop:=""
Local cOldCargo:=oTree:GetCargo()
Local lFirst

DEFAULT cAlias := ""
DEFAULT lTodos := .F.

// Monta tree na primeira vez
If Empty(cAlias) .And. !lTodos	
	oTree:BeginUpdate()
	oTree:Reset()
	oTree:EndUpdate()
EndIf

oTree:BeginUpdate()

If Empty(cAlias) .And. !lTodos
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica dados cadastrais do produto                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTree:TreeSeek("")
	oTree:AddItem(STR0022+Space(30),"01SB1"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,1) //"Dados Cadastrais"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica saldos em estoque do produto                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB2")
	aAreaBack:=GetArea()
	dbSetOrder(1)
	If dbSeek(xFilial("SB2")+SB1->B1_CODPROD)  
		oTree:TreeSeek("01SB1"+StrZero(SB2->(Recno()),12)) //SB1->(Recno()
		oTree:AddItem(STR0031,"02SB2","PMSEDT3","PMSEDT3",,,2) //"Saldo Fisico " //0 //SB1->(Recno()   //Cria o item para abrir a pasta
		oTree:TreeSeek("02SB2") //Coloca debaixo da arvore Saldo Físico
		AADD(aTotais,{"SB2",STR0024+STR0031,0,0,0,0,0,0,0,0,0,0})  //"Totais "###"Saldo Fisico "
		While !Eof() .And. B2_CODPROD == SB1->B1_CODPROD .And. cFilSB2 == SB2->B2_Filial
			oTree:AddItem(STR0025+B2_LOCAL,"02SB2"+StrZero(SB2->(Recno()),12),"PMSDOC","PMSDOC",,,2) //"Armazem "
			aTotais[Len(aTotais),3]+=B2_QATU	// Quantidade Atual 
			aTotais[Len(aTotais),4]+=B2_QFIM	// Quantidade Final do Último Fechamento
			aTotais[Len(aTotais),5]+=B2_SALSC	// Quantidade Prevista para Sol. Compra
			aTotais[Len(aTotais),6]+=B2_SALPC	// Quantidade Prevista para Ped. Compra
			aTotais[Len(aTotais),7]+=B2_SALOPE	// Quantidade Prevista Or.Producao Entrada
			aTotais[Len(aTotais),8]+=B2_SALOPS	// Quantidade Prevista Or. Producao Saida
			aTotais[Len(aTotais),9]+=B2_SALPV	// Quantidade Empenhada Pedido de Vendas
			aTotais[Len(aTotais),10]+=B2_QTER	// Quantidade em Poder 3. sem Movimentaçao
			aTotais[Len(aTotais),11]+=B2_QTNP	// Quantidade de Terceiros em nosso Poder
			aTotais[Len(aTotais),12]+=B2_QNPT	// Quantidade nossa em Poder Terceiros
			nSaldoIni += SB2->B2_QATU
			dbSkip()
		End
	EndIf
	RestArea(aAreaBack)
EndIf

// Monta Solicitacoes de Compra
If (cAlias $ "SC1/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC1"}) == 0) 
	dbSelectArea("SC1")
	aAreaBack:=GetArea()
	dbSelectArea("SC1")
	dbSetOrder(2)
	dbSeek(xFilial("SC1")+SB1->B1_CODPROD)
	If !Eof()
		SC0->(dbSetOrder(1))
		oTree:TreeSeek("08SC1"+StrZero(SB1->(Recno()),12))
		lFirst:=.T.
		While !Eof() .And. 	C1_CODPROD == SB1->B1_CODPROD .And. cFilSC1 == SC1->C1_FILIAL
			SC0->(dbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
			IF C1_QUJE >= C1_QUANT .or. SC0->C0_EMISSAO < mv_par01 .or. SC0->C0_EMISSAO > mv_par02
				dbSkip()
				Loop
			Endif
			If lFirst
				AADD(aTotais,{"SC1",STR0024+STR0026,0,0}) //"Totais "###"Solicitacoes de Compra"
				lFirst := .F.
			Endif
			oTree:AddItem(C1_NUMSOL+" / "+C1_ITEM,"08SC1"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
			aTotais[Len(aTotais),3]+=C1_QUANT // Quantidade
			aTotais[Len(aTotais),4]+=C1_QUJE // Quantidade	ja entregue
			M3C050MRP(aMrp,C1_DATPRF,(C1_QUANT - C1_QUJE),"E")
			dbSkip()
		End
	Endif
	RestArea(aAreaBack)
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0026,"08SC1"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Solicitacoes de Compra"//0
EndIf

// Monta Pedidos de Compra
If (cAlias $ "SC8/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC8"}) == 0) 
	dbSelectArea("SC8") 
	aAreaBack:=GetArea()
	dbSelectArea("SC8")
	dbSetOrder(3)
	dbSeek(xFilial("SC8")+SB1->B1_CODPROD)
	If !Eof()
		SC7->(dbSetOrder(1))
		oTree:TreeSeek("09SC8"+StrZero(SB1->(Recno()),12))
		lFirst:=.T.
		While !Eof() .And. C8_CODPROD == SB1->B1_CODPROD .And. cFilSC8 == SC8->C8_FILIAL
			SC7->(dbSeek(xFilial("SC7")+SC8->C8_NUMPED))
			IF C8_QUJE >= C8_QUANT .Or. SC7->C7_EMISSAO < mv_par01 .or. SC7->C7_EMISSAO > mv_par02
				dbSkip()
				Loop
			Endif
			If lFirst
				AADD(aTotais,{"SC8",STR0024+STR0027,0,0}) //"Totais "###"Pedidos de Compra "
				lFirst:=.F.
			Endif
			oTree:AddItem(C8_NUMPED+" / "+C8_ITEM+" - "+C8_PESSOA,"09SC8"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
			aTotais[Len(aTotais),3]+=C8_QUANT // Quantidade
			aTotais[Len(aTotais),4]+=C8_QUJE // Quantidade ja entregue
			M3C050MRP(aMrp,C8_DATPRF,(C8_QUANT-C8_QUJE),"E")
			dbSkip()
		End
	EndIf    
	RestArea(aAreaBack)
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0027,"09SC8"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Pedidos de Compra "//0
EndIf


// Monta Empenhos
If (cAlias $ "SD4/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SD4"}) == 0) 
	dbSelectArea("SD4") 
	aAreaBack:=GetArea()
	dbSelectArea("SD4")
	dbSetOrder(1)
	dbSeek(xFilial("SD4")+SB1->B1_CODPROD)
	If !Eof()
		oTree:TreeSeek("10SD4"+StrZero(SB1->(Recno()),12))
		lFirst:=.T.
		While !Eof() .And. D4_CODPROD == SB1->B1_CODPROD .And. cFilSD4 == SD4->D4_FILIAL
			If D4_QUANT <= 0 
				dbSkip()
				Loop
			Endif
			If lFirst
				AADD(aTotais,{"SD4",STR0024+STR0028,0}) //"Totais "###"Empenhos"
				lFirst:=.F.
			Endif
			oTree:AddItem(D4_OP+" / "+D4_TRT,"10SD4"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
			aTotais[Len(aTotais),3]+=D4_QUANT // Quantidade
			M3C050MRP(aMrp,If(D4_DATA < dDatabase(),dDataBase(),D4_DATA),D4_QUANT,"S")
			dbSkip()
		End
	EndIf
	RestArea(aAreaBack)
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0028,"10SD4"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Empenhos"//0
Endif

// Monta Ordens de Producao
If (cAlias $ "SC2/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC2"}) == 0) 
	dbSelectArea("SC2") 
	aAreaBack:=GetArea()
	dbSelectArea("SC2")
	dbSetOrder(2)
	dbSeek(xFilial("SC2")+SB1->B1_CODPROD)
	If !Eof()
		oTree:TreeSeek("11SC2"+StrZero(SB1->(Recno()),12))
		lFirst:=.T.
		While !Eof() .And. C2_CODPROD == SB1->B1_CODPROD .And. cFilSC2 == SC2->C2_FILIAL
			If (!Empty(C2_DATRF))
				dbSkip()
				Loop
			Endif
			If lFirst
				AADD(aTotais,{"SC2",STR0024+STR0029,0,0,0}) //"Totais "###"Ordens de Producao"
				lFirst:=.F.
			Endif
			oTree:AddItem(C2_NUM+C2_ITEM+C2_SEQUEN,"11SC2"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
			aTotais[Len(aTotais),3]+=C2_QUANT // Quantidade
			aTotais[Len(aTotais),4]+=C2_QUJE  // Quantidade ja entregue
			aTotais[Len(aTotais),5]+=C2_PERDA // Quantidade perdida
			M3C050MRP(aMrp,If(C2_DATPRF < dDatabase(),dDataBase() + CalcPrazo(SB1->B1_CODPROD,SB1->B1_LE),C2_DATPRF),(C2_QUANT - C2_QUJE - C2_PERDA),"E")
			dbSkip()
		End
	Endif
	RestArea(aAreaBack)
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0029,"11SC2"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Ordens de Producao"//0
EndIf	

// Monta Pedidos de Venda
If (cAlias $ "SC6/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC6"}) == 0) 
	dbSelectArea("SC6")
	aAreaBack:=GetArea()
	dbSelectArea("SC6")
	dbSetOrder(2)
	dbSeek(xFilial("SC6")+SB1->B1_CODPROD)
	If !Eof()
		oTree:TreeSeek("13SC6"+StrZero(SB1->(Recno()),12))
		lFirst:=.T.
		While !Eof() .and. C6_CODPROD == SB1->B1_CODPROD .And. cFilSC6 == SC6->C6_FILIAL
			dbSelectArea("SC5")
			dbSetOrder(1)
			dbSeek(xFilial("SC5")+SC6->C6_NUM)
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SC6->C6_TES)
			dbSetOrder(1)
			dbSelectArea("SC6")
			If (SC5->C5_STATUS<>"1" .or. SF4->F4_ESTOQUE # "1") .And. !lTodos
				dbSkip()
				Loop
			Endif                
			dbSelectArea("SC6")
			If lFirst
				AADD(aTotais,{"SC6",STR0024+STR0030,0}) //"Totais "###"Pedidos de Venda"
				lFirst:=.F.
			Endif
			oTree:AddItem(C6_NUM+" / "+C6_ITEM,"13SC6"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
			aTotais[Len(aTotais),3]+=C6_QUANT // Quantidade
			M3C050MRP(aMrp,If(C6_ENTREG < dDatabase(),dDataBase(),C6_ENTREG),C6_QUANT ,"S")
			dbSkip()
		End
	Endif
	RestArea(aAreaBack)
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0030,"13SC6"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Pedidos de Venda"
EndIf	

// Monta Produto x Fornecedor
If (cAlias $ "SA5/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SA5"}) == 0) 

ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem("Produto x Fornecedor"/*STR0030*/,"14SA5"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Produto x Fornecedor"
EndIf	

// MRP
/*If (cAlias == STR0014 .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== STR0014}) == 0)  //"MRP"###"MRP"
	oTree:TreeSeek("16MRP"+StrZero(SB1->(Recno()),12))
	If Len(aMrp) > 0
		AADD(aTotais,{STR0014,STR0024+STR0014}) //"MRP"###"Totais " //"MRP"
	EndIf	
ElseIf Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
	oTree:AddItem(STR0014,"16MRP"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"MRP"//0
EndIf	*/


oTree:EndUpdate()
oTree:Refresh()
If lTodos
	oTree:TreeSeek(cOldCargo)
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3C050MRP³ Autor ³ Edson Maricate         ³ Data ³ 19/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o array contendo uma consulta rapida do MRP.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3C050MRP(aMrp,dData,nQtd,cTipo)
Local nPos:=0
nPos := Ascan(aMRP, { |x|x[1] == dData} )
If nPos == 0
	aADD(aMRP,{dData,0,0})
	nPos := Len(aMRP)
Endif
If cTipo=="E"
	aMRP[nPos][2] += nQtd
Else
	aMRP[nPos][3] += nQtd
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MatScrDisp ³ Autor ³Rodrigo de A. Sartorio³ Data ³ 20-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta scroll box com texto dinamico                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MatScrDisp(aInfo,oScroll,oPanel,aPos,aCoresCols)
Local nX,ny,nAchou
Local cCor,cCorDefault:=CLR_BLACK
Local nCols   :=1,nSomaCols:=0    
Local nLinAtu := 5
Local nColAtu := 30
Local oBmp
DEFAULT aCoresCols:={}
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
If Len(aInfo) > 0
	oScroll:= TScrollBox():New(oPanel,aPos[1],aPos[2],aPos[3],aPos[4])
	@ 0,0 BITMAP oBmp RESNAME "LOGIN" oF oScroll SIZE 45,aPos[3] ADJUST NOBORDER WHEN .F. PIXEL
	nCols:=Len(aInfo[1])
	For nx := 1 to Len(aInfo)
		For ny := 1 to nCols
			If CalcFieldSize("C",Len(aInfo[nx,ny]),0)/1.3 > nSomaCols
				nSomaCols:=CalcFieldSize("C",Len(aInfo[nx,ny]),0)
			EndIf	
		Next ny
	Next
	For nx := 1 to Len(aInfo)
		For ny := 1 to nCols
			nAchou  := Ascan(aCoresCols,{|x| x[1]== ny})
			If nAchou > 0
				cCor:=aCoresCols[nAchou,2]			
			Else
				cCor:=cCorDefault			 	
			EndIf
			cTextSay:= "{||' "+STRTRAN(aInfo[nx][ny],"'",'"')+" '}"
			oSay    := TSay():New(nLinAtu,nColAtu,MontaBlock(cTextSay),oScroll,,oFont,,,,.T.,cCor,,,,,,,,)
			nColAtu += nSomaCols
		Next ny
		nLinAtu += 9
		nColAtu := 30
	Next
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3C010Imp³ Autor ³ Edson Maricate         ³ Data ³ 19/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime a consulta ao produto.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3C010Imp(cArquivo,aTotais,aMrp,nSaldoIni)

Local aArea		:= GetArea()

SetPrint("SM3C010",STR0003,"",132,.F.,.T.)  //"Consulta Produto"

SetDefault()

RptStatus({|lEnd| M3C010Lst(@lEnd,cArquivo,aTotais,aMrp,nSaldoIni)},STR0003)   //"Consulta Produto"

EndPrint()

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3C010Lst³ Autor ³Edson Maricate          ³ Data ³ 19/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Envia para funcao que faz a impressao da consulta.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M3C010Lst(lEnd,cArquivo,aTotais,aMrp,nSaldoini)
Local aArea    :=GetArea()
Local aAreaArq :={}
Local aDemanda:={}
Local cCabec1  := STR0047
Local cCabec2  := ""
Local cAlias   := ""
Local cNomeProg:="SM3C010"
Local cbtxt    := SPACE(10)
Local cbcont   := 0
Local nRecView := 0,nPosTotais:= 0
LOCAL cCampo   := ""
LOCAL nAno     :=0
LOCAL k        :=0
LOCAL nMes     :=0 
LOCAL nCol     :=0
LOCAL nTam     :=18
Local nX		:= 0
Local oSetPrint := GetObjPrinter()

li       := 80
m_pag    := 1

dbSelectArea(cArquivo)
aAreaArq:=GetArea()
dbSetOrder(4) // Seta a ordem pelo cargo do tree
dbGoTop()
SetRegua(RecCount())            // Total de Elementos da Regua

oSetPrint:SendPrtInfo()

// Laco de todo arquivo
While !EOF()
	cAlias:=SubStr(T_CARGO,3,3)
	nPostotais:=Ascan(aTotais,{|x| x[1]== cAlias})
	// Laco por tipo de arquivo
	While !Eof() .And. cAlias == SubStr(T_CARGO,3,3)
		IncRegua() // Incrementa regua
		IF li > 59
			nLi := Cabec(,cCabec1,"","SM3C010") 
			nLi++
		EndIF
		nRecView:= Val(SubStr(T_CARGO,6,12))
		// Imprime totais
		If nRecView	== 0  .And. nPosTotais > 0
			IF li > 58
				nLi := Cabec(,cCabec1,"","SM3C010") 
				nLi++
			EndIF
			If cAlias == "SB2"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Armazem       Qtd. Atual        Qtd. Final      Quant.Prv.SC      Quant.Prv.PC    Quant.Prv.Prod.   Quant.Emp.Prod.   Quant.Prv.Prod.
				//12     99.999.999.999,99 99.999.999.999,99 99.999.999.999,99 99.999.999.999,99 99.999.999.999,99 99.999.999.999,99  99.999.999.999,99
				@ Li,000 PSay STR0031 //"Saldos em Estoque"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0032 //"Armazem       Qtd. Atual        Qtd. Final      Quant.Prv.SC      Quant.Prv.PC    Quant.Prv.Prod.   Quant.Emp.Prod. Quant.Emp.Vendas"
				li++
			ElseIf cAlias == "SC1"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero  Item      Quantidade   Qtd ja entregue             Saldo     Emissao    Solicitante
				//123456   12    9999999999.99     9999999999.99     9999999999.99  1234567890       123456      12      12345678901234
				@ Li,000 PSay STR0033 //"Solicitacoes de Compras"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0034 //"Numero  Item      Quantidade   Qtd ja entregue             Saldo     Emissao    Solicitante"
				li++
			ElseIf cAlias == "SC2"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero OP      Armazem       Quantidade     Qtd.Entregue           Perda   Dt.Emissao Dt.Prev.Ini  Dt Prev.Fim Observacao
				//1234567890123    12       9999999999.99    9999999999.99   9999999999.99   1234567890 1234567890   1234567890  1234567890123456789012
				@ Li,000 PSay STR0029 //"Ordens de Producao"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0035 //"Numero OP      Armazem       Quantidade     Qtd.Entregue           Perda   Dt.Emissao Dt.Prev.Ini  Dt Prev.Fim        Observacao"
				li++
			ElseIf cAlias == "SC6"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero  Item  Pessoa Nome                                  Quantidade           Prc.Venda         Valor Total  Dt.Emissao
				//123456   12   123456 123456789012345678901234567890 	 99999999999.99   99,999,999,999.99   99,999,999,999.99  99/99/9999
				@ Li,000 PSay STR0036 //"Pedidos de Vendas"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0037 //"Numero  Item  Pessoa Nome                                  Quantidade           Prc.Venda         Valor Total  Dt.Emissao"
				li++
			ElseIf cAlias == "SC8"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero Item     Quantidade  Qtd. Entregue         Saldo  Emissao      Vlr Unitario          Vlr Total Pessoa Nome               Cond
				//123456  12  99999999999.99 99999999999.99  999999999.99 1234567890  999.999.999,99  99.999.999.999,99 123456 12345679012345678    123
				@ Li,000 PSay STR0038 //"Pedidos de Compras"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0039 //"Numero Item     Quantidade  Qtd. Entregue         Saldo  Emissao      Vlr Unitario          Vlr Total Pessoa Nome            Condicao"
				li++
			ElseIf cAlias == "SD4"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero OP     Seq Qtd Original       Saldo  Data
				//1234567890123 123 123456789012 123456789012 1234567890
				@ Li,000 PSay STR0028 //"Empenhos"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0040 //"Numero OP     Seq Qtd Original       Saldo  Data"
				li++
			EndIf
		// Imprime registro a registro
		ElseIf nRecView	# 0 
			IF li > 59
				nLi := Cabec(,cCabec1,"","SM3C010") 
				nLi++
			EndIF
			If cAlias == "SB1"
				If SB1->(Recno()) # nRecView
					SB1->(dbGoto(nRecView))
				EndIf
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Codigo          Descricao                      UM  Grupo        Prc. Venda           Ult. Preco            Ult.Compra
				//123456789012345 123456789012345678901234567890 12  1234  99.999.999.999,99    99.999.999.999,99            99/99/0000
				@ Li,000 PSay STR0041 //"Dados do Produto"
				li++
				@ Li,000 PSay Replicate("-",132)
				li++
				@ Li,000 PSay STR0042 //"Codigo          Descricao                      UM  Grupo       Prc. Venda          Ult. Preco            Ult.Compra"
				li++
				@ li,000 PSay SB1->B1_CODPROD Picture PesqPict("SB1","B1_CODPROD")
				@ li,016 PSay Substr(SB1->B1_DESCRI,1,30) Picture PesqPict("SB1","B1_DESCRI")
				@ li,047 PSay SB1->B1_CODUM Picture PesqPict("SB1","B1_CODUM")
				@ li,051 PSay SB1->B1_CODGRP Picture PesqPict("SB1","B1_CODGRP")				
				@ li,059 PSay SB1->B1_PRV1 Picture PesqPict("SB1","B1_PRV1")
				@ li,079 PSay SB1->B1_UPRC Picture PesqPict("SB1","B1_UPRC")
//				@ li,095 PSay SB1->B1_UCOM Picture PesqPict("SB1","B1_UCOM")
				@ li,105 PSay SB1->B1_UCOM Picture PesqPict("SB1","B1_UCOM")
				li++
				li++
			ElseIf cAlias == "SB2"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Armazem       Qtd. Atual        Qtd. Final      Quant.Prv.SC      Quant.Prv.PC    Quant.Prv.Prod.   Quant.Emp.Prod.  Quant.Emp.Vendas
				//12        99999999999.99    99999999999.99    99999999999.99    99999999999.99     99999999999.99    99999999999.99    99999999999.99 
				If SB2->(Recno()) # nRecView
					SB2->(dbGoto(nRecView))
				EndIf
				@ li,000 PSay SB2->B2_LOCAL  Picture PesqPict("SB2","B2_LOCAL")
				@ li,010 PSay SB2->B2_QATU   Picture PesqPict("SB2","B2_QATU")
				@ li,028 PSay SB2->B2_QFIM   Picture PesqPict("SB2","B2_QFIM")
				@ li,046 PSay SB2->B2_SALSC  Picture PesqPict("SB2","B2_SALSC")
				@ li,064 PSay SB2->B2_SALPC  Picture PesqPict("SB2","B2_SALPC")
				@ li,083 PSay SB2->B2_SALOPE Picture PesqPict("SB2","B2_SALOPE")
				@ li,101 PSay SB2->B2_SALOPS Picture PesqPict("SB2","B2_SALOPS")
				@ li,118 PSay SB2->B2_SALPV  Picture PesqPict("SB2","B2_SALPV")	
				li++
			ElseIf cAlias == "SC1" //"SOLICIT.COMPRAS  "
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero  Item      Quantidade   Qtd ja entregue             Saldo     Emissao    Solicitante
				//123456   12    9999999999.99     9999999999.99     9999999999.99  1234567890       123456      12      12345678901234
				If SC1->(Recno()) # nRecView
					SC1->(dbGoto(nRecView))
				EndIf             
				SC0->(dbSetOrder(1))
				SC0->(dbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
				/*
				@ li,000 PSay SC1->C1_NUMSOL Picture PesqPict("SC1","C1_NUM",6)
				@ li,010 PSay SC1->C1_ITEM Picture PesqPict("SC1","C1_ITEM",2)
				@ li,015 PSay SC1->C1_QUANT Picture "@E 99,999,999,999.99999"
				@ li,033 PSay SC1->C1_QUJE Picture "@E 99,999,999,999.99999"
				@ li,051 PSay (SC1->C1_QUANT-SC1->C1_QUJE) Picture "@E 99,999,999,999.99999"
				@ li,069 PSay SC0->C0_EMISSAO Picture PesqPict("SC1","C1_EMISSAO",10)
				@ li,080 PSay SC0->C0_SOLICIT Picture PesqPict("SC1","C1_SOLICIT",14)
				li++
				*/
			ElseIf cAlias == "SC2" //"ORDEM DE PRODUCAO"
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero OP      Armazem       Quantidade     Qtd.Entregue           Perda   Dt.Emissao Dt.Prev.Ini  Dt Prev.Fim Observacao
				//1234567890123    12       9999999999.99    9999999999.99   9999999999.99   1234567890 1234567890   1234567890  1234567890123456789012
				If SC2->(Recno()) # nRecView
					SC2->(dbGoto(nRecView))
				EndIf
				/*
				@ li,000 PSay Substr(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,1,13)
				@ li,015 PSay SC2->C2_LOCAL Picture PesqPict("SC2","C2_LOCAL")
				@ li,026 PSay SC2->C2_QUANT Picture "@E 99,999,999,999.99999"
				@ li,043 PSay SC2->C2_QUJE Picture "@E 99,999,999,999.99999"
				@ li,059 PSay SC2->C2_PERDA Picture "@E 99,999,999,999.99999"
				@ li,075 PSay SC2->C2_EMISSAO Picture PesqPict("SC2","C2_EMISSAO")
				@ li,086 PSay SC2->C2_DATPRI Picture PesqPict("SC2","C2_DATPRI")
				@ li,099 PSay SC2->C2_DATPRF Picture PesqPict("SC2","C2_DATPRF")
				@ li,111 PSay SC2->C2_OBS Picture PesqPict("SC2","C2_OBS")
				li++
				*/
			ElseIf cAlias == "SC6" //"PEDIDO DE VENDA  "
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero  Item  Pessoa Nome                                  Quantidade           Prc.Venda         Valor Total  Dt.Emissao
				//123456   12   123456 123456789012345678901234567890 	 99999999999.99   99,999,999,999.99   99,999,999,999.99  99/99/9999
				If SC6->(Recno()) # nRecView
					SC6->(dbGoto(nRecView))
				EndIf
				SC5->(dbSetOrder(1))
				SC5->(dbSeek(xFilial("SC5")+SC6->C6_NUM))
				SA1->(dbSetOrder(1))
				SA1->(dbSeek(xFilial("SA1")+SC5->C5_PESSOA))
				/*
				@ li,000 PSay SC6->C6_NUM Picture PesqPict("SC6","C6_NUM")
				@ li,009 PSay SC6->C6_ITEM Picture PesqPict("SC6","C6_ITEM")
				@ li,014 PSay SC5->C5_PESSOA Picture PesqPict("SC6","C6_PESSOA")
				@ li,21 PSAY Substr(SA1->A1_NOME,1,30) Picture PesqPict("SA1","A1_NOME")
            	@ li,055 PSay SC6->C6_QUANT Picture "@E 99,999,999,999.99999"
            	@ li,072 PSay SC6->C6_PRCUNI Picture "@E 99,999,999,999.99999"
            	@ li,092 PSay SC6->C6_TOTAL Picture "@E 99,999,999,999.99"
            	@ li,111 PSay SC5->C5_EMISSAO Picture PesqPict("SC5","C5_EMISSAO")
				li++
				*/
			ElseIf cAlias == "SC8" //"PEDIDO DE COMPRA "
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
				//Numero Item     Quantidade  Qtd. Entregue         Saldo  Emissao      Vlr Unitario          Vlr Total Pessoa Nome               Cond
				//123456  12  99999999999.99 99999999999.99  999999999.99 1234567890  999.999.999,99  99.999.999.999,99 123456 12345679012345678    123
				If SC8->(Recno()) # nRecView
					SC8->(dbGoto(nRecView))
				EndIf
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7")+SC8->C8_NUMPED))
				SA1->(dbSetOrder(1))
				SA1->(dbSeek(xFilial("SA1")+SC7->C7_PESSOA))
				/*
				@ li,000 PSay SC8->C8_NUMPED Picture PesqPict("SC8","C8_NUMPED")
				@ li,009 PSay SC8->C8_ITEM Picture PesqPict("SC8","C8_ITEM")
				@ li,012 PSay SC8->C8_QUANT Picture "@E 99,999,999,999.99999"
				@ li,027 PSay SC8->C8_QUJE Picture "@E 99,999,999,999.99999"
				@ li,041 PSay (SC8->C8_QUANT-SC8->C8_QUJE) Picture "@E 99,999,999,999.99999"
				@ li,057 PSay SC7->C7_EMISSAO Picture PesqPict("SC7","C7_EMISSAO")
				@ li,068 PSay SC8->C8_PRCUNI Picture PesqPict("SC8","C8_PRCUNI")
				@ li,084 PSay SC8->C8_TOTAL Picture PesqPict("SC8","C8_TOTAL")
    			@ li,102 PSay SC7->C7_PESSOA Picture PesqPict("SC7","C7_PESSOA")
				@ li,109 PSay Substr(SA1->A1_NOME,1,18) Picture PesqPict("SA1","A1_NOME")
				@ li,129 PSay SC7->C7_COND Picture PesqPict("SC7","C7_COND")
				li++
				*/
			ElseIf cAlias == "SD4" //"REQUI. EMPENHADAS"
				If SD4->(Recno()) # nRecView
					SD4->(dbGoto(nRecView))
				EndIf
				/*
				@ li,000 PSay SD4->D4_OP Picture PesqPict("SD4","D4_OP")
				@ li,014 PSay SD4->D4_TRT Picture PesqPict("SD4","D4_TRT")
				@ li,019 PSay SD4->D4_QTDEORI Picture PesqPictQt("SD4","D4_QTDEORI")
				@ li,031 PSay SD4->D4_QUANT Picture PesqPictQt("SD4","D4_QUANT")
				@ li,044 PSay SD4->D4_DATA Picture PesqPict("SD4","D4_DATA",10)
				li++
				*/
			EndIf
		EndIf
		dbSkip()
	End
	// Imprime totais
	IF li > 59
		nLi := Cabec(,cCabec1,"","SM3C010") 
		nLi++
	EndIF
	If (!Empty(cAlias) .And. cAlias # "MRP") .And. nPosTotais > 0
		@ li,00 PSay aTotais[nPosTotais,2]
		If cAlias == "SB2"
			li++
			@ li,010 PSay aTotais[nPosTotais,3] Picture PesqPict("SB2","B2_QATU")
			@ li,028 PSay aTotais[nPosTotais,4] Picture PesqPict("SB2","B2_QFIM")
			@ li,046 PSay aTotais[nPosTotais,5] Picture PesqPict("SB2","B2_SALSC")
			@ li,064 PSay aTotais[nPosTotais,6] Picture PesqPict("SB2","B2_SALPC")
			@ li,083 PSay aTotais[nPosTotais,7] Picture PesqPict("SB2","B2_SALOPE")
			@ li,101 PSay aTotais[nPosTotais,8] Picture PesqPict("SB2","B2_SALOPS")
			@ li,118 PSay aTotais[nPosTotais,9] Picture PesqPict("SB2","B2_SALPV")
		ElseIf cAlias == "SC1"
			li++
			@ li,015 PSay aTotais[nPosTotais,3] Picture "@E 9999999999.99"
			@ li,033 PSay aTotais[nPosTotais,4] Picture "@E 9999999999.99"
        ElseIf cAlias == "SC8"
			li++
			@ li,012 PSay aTotais[nPosTotais,3] Picture "@E 99999999999.99"
			@ li,027 PSay aTotais[nPosTotais,4] Picture "@E 99999999999.99"
		ElseIf cAlias == "SD4"
			li++
			@ li,031 PSay aTotais[nPosTotais,3] Picture PesqPict("SD4","D4_QUANT")
		ElseIf cAlias == "SC2"		
			li++
			@ li,026 PSay aTotais[nPosTotais,3] Picture "@E 9999999999.99"
			@ li,043 PSay aTotais[nPosTotais,4] Picture "@E 9999999999.99"
			@ li,059 PSay aTotais[nPosTotais,5] Picture "@E 9999999999.99"
		ElseIf cAlias == "SC6"	
			li++
			@ li,055 PSay aTotais[nPosTotais,3] Picture "@E 99999999999.99"
		EndIf
		li++;li++
    EndIf
End		

If !Empty(aMrp)
	//          1         2         3         4         5         6         7         8         9        10        11        12        13
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	//Data            Saldo Inicial       Qtd. Entrada         Qtd. Saida        Saldo Final
	//99/99/9999    999999999999.99    999999999999.99    999999999999.99    999999999999.99
	@ Li,000 PSay "MRP"
	li++
	@ Li,000 PSay Replicate("-",132)
	li++
	@ Li,000 PSay STR0043 //"Data            Saldo Inicial       Qtd. Entrada         Qtd. Saida        Saldo Final"
	li++
	For nx := 1 to Len(aMrp)
		IF li > 59
			nLi := Cabec(,cCabec1,"","SM3C010") 
			nLi++
			@ Li,000 PSay STR0014 //"MRP"
			li++
			@ Li,000 PSay Replicate("-",132)
			li++	
			@ Li,000 PSay STR0043 //"Data            Saldo Inicial       Qtd. Entrada         Qtd. Saida        Saldo Final"
			li++
		EndIF
		@ li,000 PSAY DtoC(aMRP[nx][1])
		@ li,014 PSAY nSaldoIni Picture "@E 999999999999.99"
		@ li,033 PSAY aMrp[nx][2] Picture "@E 999999999999.99"		
		@ li,052 PSAY aMrp[nx][3] Picture "@E 999999999999.99"				
		@ li,071 PSAY nSaldoIni+aMRP[nx][2]-aMRP[nx][3] Picture "@E 999999999999.99"
		nSaldoIni := (nSaldoIni+aMRP[nx][2])-aMRP[nx][3]
		li++
	Next
EndIf                

Roda()

RestArea(aAreaArq)

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3010Grd³ Autor ³ Edson Maricate          ³ Data ³ 07/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a dialog da consulta  grade de produtos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATC050                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3010Grd()
/******************
*
*
***/    

Local aAreaOld := GetArea()
LOCAL oTree
LOCAL oDlg
LOCAL oFont
LOCAL oPanel
LOCAL oMainWnd	:= GetMainWnd()
LOCAL nSaldoIni:=0
LOCAL nTop    := oMainWnd:nTop+23
LOCAL nLeft   := oMainWnd:nLeft+5
LOCAL nBottom := oMainWnd:nBottom-60
LOCAL nRight  := oMainWnd:nRight-10
LOCAL nOldEnch:= 1
LOCAL bChange := {|| Nil }
LOCAL lFoundSB2:=.F.
LOCAL lFoundSB5:=.F.
LOCAL aEnch[18]
LOCAL aMrp:={}
LOCAL aTotais:={}
LOCAL aSVAlias:= {}
LOCAL aButtons:= { {'PGNEXT',{|| If(Val(SubStr(oTree:GetCargo(),6,12))=0,M3CTreeGrd(@oTree,aTotais,SubStr(oTree:GetCargo(),3,3),.F.,aMrp,@nSaldoIni,@nTotSldGrd),),Eval(oTree:bChange) },STR0007 ,STR0044},; //"Expande consulta posicionada" ## "Expande" 
					{'AUTOM',{|| M3CTreeGrd(@oTree,aTotais,"",.T.,aMrp,@nSaldoIni,@nTotSldGrd),Eval(oTree:bChange) },STR0008,STR0045 },; //"Expande todas consultas" ## "Tudo"
					{'RELATORIO',{|| M3C010Imp(oTree:cArqTree,aTotais,aMrp,nSaldoIni)},STR0009 ,STR0046 }} //"Imprime Consulta" ## "Imprime"


Local cMascGrd	:= GetMv('MV_MASCGRD')
Private nTamRad	:= Val(Substr(cMascGrd,1,2))
Private cRadical := SubStr(SB1->B1_CODPROD,1,nTamRad)					
					
lGrade := .T.					
nTotSldGrd := 0
If !(SB1->B1_GRADE == 'S')
	Help(STR0050,1,STR0049,; //"Grade"#"O produto selecionado não pertence a uma grade."
		STR0051,"", 3, 0) 	 //"Escolha outro produto!"	                       

	RestArea(aAreaOld)
	Return Nil
EndIf     

dbSelectArea("SB4")
dbSetOrder(1)       
dbSeek(xFilial("SB4")+cRadical)
If SB4->(Eof())
	Help(STR0050,1,STR0049,; //"Grade"#"O produto selecionado não pertence a uma grade."
		STR0051,"", 3, 0) 	 //"Escolha outro produto!"

	RestArea(aAreaOld)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as variaveis de memoria do SB1               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSVAlias,"SB4")
AADD(aSVAlias,"SB1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona para carregar variaveis de memoria do SB2  ³
//³ Executa esse processo para agilizar na visualizacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB2")
dbSetOrder(1)
lFoundSB2:=dbSeek(xFilial("SB2")+SB1->B1_CODPROD)
Define FONT oFont NAME "Arial" Size 0, -10                             

Define MsDialog oDlg Title STR0054 Of oMainWnd Pixel From nTop,nLeft To nBottom,nRight  //"Consulta Grade"
	oFolder := TFolder():New(12,0,{STR0010},{},oDlg,,,, .T., .F.,nRight-nLeft,nBottom-nTop-12,)  //"Dados"
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	oTree := dbTree():New(2, 2,((nBottom-nTop)/2)-24,159,oFolder:aDialogs[1],,,.T.)
	
	oTree:SetFont(oFont)
	oTree:lShowHint:= .F. 
	oPanel := TPanel():New(2,160,'',oFolder:aDialogs[1], oDlg:oFont, .T., .T.,, ,(nRight-nLeft)/2-160,((nBottom-nTop)/2)-25,.T.,.T. )
	M3CTreeGrd(@oTree,aTotais,"",.F.,aMrp,@nSaldoIni,@nTotSldGrd)
	lOneColumn := If((nRight-nLeft)/2-178>312,.F.,.T.)
	
	aEnch[2]:= MsMGet():New(0,0,((nBottom-nTop)/2)-25,(nRight-nLeft)/2-160,"SB1",2,,,lOneColumn,oPanel)
	If lFoundSB2
		AADD(aSVAlias,"SB2")
		aEnch[3] := Msmget():New(0,0,((nBottom-nTop)/2)-25,(nRight-nLeft)/2-160,"SB2",2,,,lOneColumn,oPanel)
		aEnch[3]:Hide()
	EndIf
	

	aEnch[1]:= MsMGet():New(0,0,((nBottom-nTop)/2)-25,(nRight-nLeft)/2-160,"SB4",2,,,lOneColumn,oPanel)

	
	//atencao --> colocado abaixo no bChange o RegToMemory(cTreeAlias somente para criar 
	//as variaveis M-> (por isso o If != "MRP" somente para arquivos siga)
	oTree:bChange := {|| cTreeAlias := SubStr(oTree:GetCargo(),3,3),;
						nTreeRec := Val(SubStr(oTree:GetCargo(),6,12)),If(cTreeAlias!="MRP",RegToMemory(cTreeAlias,.F.),.T.),;
						M3M010DlgV(cTreeAlias,nTreeRec,@oTree,aSValias,@aEnch,{0,0,((nBottom-nTop)/2)-24,(nRight-nLeft)/2-160},@nOldEnch,@oPanel,aTotais,aMrp,nSaldoIni),Eval(bChange)}						

	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)
Release Object oTree
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3CTreeGrd³ Autor ³Rafael Almeida         ³ Data ³ 07-10-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que monta o Tree da consulta da grade de produto       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3CTreeGrd(oTree,aTotais,cAlias,lTodos,aMrp,nSaldoIni,nTotSldGrd)
/*************************************************************************
*
*
***/ 
Local aAreaOld 	:= GetArea()
Local cOldCargo :=oTree:GetCargo()
Local nCont		:= 1

DEFAULT cAlias := ""
DEFAULT lTodos := .F.

// Monta tree na primeira vez
If Empty(cAlias) .And. !lTodos
	oTree:BeginUpdate()
	oTree:Reset()
	oTree:EndUpdate()
EndIf

dbSelectArea("SB2")
dbSetOrder(1)

dbSelectArea("SC1")
dbSetOrder(2)

dbSelectArea("SC8")
dbSetOrder(3)

dbSelectArea("SD4")
dbSetOrder(1)

dbSelectArea("SC2") 
dbSetOrder(2)

dbSelectArea("SC6")
dbSetOrder(2)

dbSelectArea("SC5")
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)
             
dbSelectArea("SA5")
dbSetOrder(2)

oTree:BeginUpdate()
If Empty(cAlias) .And. !lTodos
	oTree:TreeSeek("")
	oTree:AddItem(STR0055+Space(30),"01SB4"+StrZero(SB4->(Recno()),12),"PMSEDT3","PMSEDT3",,,1) //"Dados Cadastrais"   #"Dados Grade"
	oTree:TreeSeek("01SB4"+StrZero(SB4->(Recno()),12))    
	oTree:AddItem(STR0056,"02SB4"+StrZero(SB1->(Recno()),12),"PMSEDT2","PMSEDT2",,,2)//0 #"Saldo da Grade"
	
	SB1->(dbSeek(xFilial("SB1")+cRadical))
	While !SB1->(Eof()) .And. cRadical == SubStr(SB1->B1_CODPROD,1,nTamRad) .And. cFilSB1 == SB1->B1_FILIAL
		If !(SB1->B1_GRADE == 'S')
			SB1->(dbSkip())
			Loop		
			
		EndIf		
		
		oTree:AddItem(SB1->B1_DESCRI+Space(30),"01SB1"+StrZero(SB1->(Recno()),12),"PMSEDT1","PMSEDT1",,,2) //"Dados Cadastrais"   
		oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
		
		SB2->(dbSeek(xFilial("SB2")+SB1->B1_CODPROD))
		If !SB2->(Eof())  
			oTree:AddItem(STR0023,StrZero(nCont,2)+"SB2"+StrZero(SB2->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Saldo Fisico "	//0
			oTree:TreeSeek(StrZero(nCont,2)+"SB2"+StrZero(SB2->(Recno()),12)) //0
			AADD(aTotais,{StrZero(nCont,2)+"SB2",STR0024+STR0023,0})  //"Totais "###"Saldo Fisico "        
			While !Eof() .And. SB2->B2_CODPROD == SB1->B1_CODPROD .And. cFilSB2 == SB2->B2_Filial
				oTree:AddItem(STR0025+SB2->B2_LOCAL,StrZero(nCont,2)+"SB2"+StrZero(SB2->(Recno()),12),"PMSDOC","PMSDOC",,,2) //"Armazem "
				aTotais[Len(aTotais),3]+=SB2->B2_QATU // Quantidade
				nSaldoIni += SB2->B2_QATU
				nTotSldGrd+= SB2->B2_QATU
				SB2->(dbSkip())
			EndDo
				
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
		EndIf
			
		If (cAlias $ "SC1/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC1"}) == 0) 
			SC1->(dbSeek(xFilial("SC1")+SB1->B1_CODPROD))
			If SC1->(!Eof())
				SC0->(dbSetOrder(1))
				oTree:TreeSeek("08SC1"+StrZero(SB1->(Recno()),12))//0
				lFirst:=.T.
				While SC1->(!Eof()) .And. 	SC1->C1_CODPROD == SB1->B1_CODPROD .And. cFilSC1 == SC1->C1_FILIAL
					SC0->(dbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
					IF SC1->C1_QUJE >= SC1->C1_QUANT .or. SC0->C0_EMISSAO < mv_par01 .or. SC0->C0_EMISSAO > mv_par02
						SC1->(dbSkip())
						Loop
					Endif
					If lFirst
						AADD(aTotais,{"SC1",STR0024+STR0026,0,0}) //"Totais "###"Solicitacoes de Compra"
						lFirst := .F.
					Endif
					oTree:AddItem(SC1->C1_NUMSOL+" / "+SC1->C1_ITEM,"08SC1"+StrZero(Recno(),12),"PMSDOC","PMSDOC",,,2)
					aTotais[Len(aTotais),3]+=SC1->C1_QUANT // Quantidade
					aTotais[Len(aTotais),4]+=SC1->C1_QUJE // Quantidade	ja entregue
					M3C050MRP(aMrp,SC1->C1_DATPRF,(SC1->C1_QUANT - SC1->C1_QUJE),"E")
					SC1->(dbSkip())
				End
			Endif
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0026,"08SC1"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Solicitacoes de Compra"//0
		EndIf
		
		// Monta Pedidos de Compra
		If (cAlias $ "SC8/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC8"}) == 0) 
			SC8->(dbSeek(xFilial("SC8")+SB1->B1_CODPROD))
			If SC8->(!Eof())
				SC7->(dbSetOrder(1))
				oTree:TreeSeek("09SC8"+StrZero(SB1->(Recno()),12))//0
				lFirst:=.T.
				While SC8->(!Eof()) .And. SC8->C8_CODPROD == SB1->B1_CODPROD .And. cFilSC8 == SC8->C8_FILIAL
					SC7->(dbSeek(xFilial("SC7")+SC8->C8_NUMPED))
					IF SC8->C8_QUJE >= C8_QUANT .Or. SC7->C7_EMISSAO < mv_par01 .or. SC7->C7_EMISSAO > mv_par02
						SC8->(dbSkip())
						Loop
					Endif
					If lFirst
						AADD(aTotais,{"SC8",STR0024+STR0027,0,0}) //"Totais "###"Pedidos de Compra "
						lFirst:=.F.
					Endif
					oTree:AddItem(SC8->C8_NUMPED+" / "+SC8->C8_ITEM+" - "+SC8->C8_PESSOA,"09SC8"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)//0
					aTotais[Len(aTotais),3]+=SC8->C8_QUANT // Quantidade
					aTotais[Len(aTotais),4]+=SC8->C8_QUJE // Quantidade ja entregue
					M3C050MRP(aMrp,SC8->C8_DATPRF,(SC8->C8_QUANT-SC8->C8_QUJE),"E")
					SC8->(dbSkip())
				End
			EndIf    

		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0027,"09SC8"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Pedidos de Compra "//0
		EndIf
		
		
		// Monta Empenhos
		If (cAlias $ "SD4/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SD4"}) == 0) 
			SD4->(dbSeek(xFilial("SD4")+SB1->B1_CODPROD))
			If SD4->(!Eof())
				oTree:TreeSeek("10SD4"+StrZero(SB1->(Recno()),12))//0
				lFirst:=.T.
				While SD4->(!Eof()) .And. SD4->D4_CODPROD == SB1->B1_CODPROD .And. cFilSD4 == SD4->D4_FILIAL
					If SD4->D4_QUANT <= 0 
						SD4->(dbSkip())
						Loop
					Endif
					If lFirst
						AADD(aTotais,{"SD4",STR0024+STR0028,0}) //"Totais "###"Empenhos"
						lFirst:=.F.
					Endif
					oTree:AddItem(SD4->D4_OP+" / "+SD4->D4_TRT,"10SD4"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)//0
					aTotais[Len(aTotais),3]+=SD4->D4_QUANT // Quantidade
					M3C050MRP(aMrp,If(SD4->D4_DATA < dDatabase(),dDataBase(),SD4->D4_DATA),SD4->D4_QUANT,"S")
					dbSkip()
				End
			EndIf
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0028,"10SD4"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Empenhos"//0
		Endif
		
		// Monta Ordens de Producao
		If (cAlias $ "SC2/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC2"}) == 0) 
			SC2->(dbSeek(xFilial("SC2")+SB1->B1_CODPROD))
			If SC2->(!Eof())
				oTree:TreeSeek("11SC2"+StrZero(SB1->(Recno()),12))//0
				lFirst:=.T.
				While !Eof() .And. SC2->C2_CODPROD == SB1->B1_CODPROD .And. cFilSC2 == SC2->C2_FILIAL
					If (!Empty(SC2->C2_DATRF))
						SC2->(dbSkip())
						Loop
					Endif
					If lFirst
						AADD(aTotais,{"SC2",STR0024+STR0029,0,0,0}) //"Totais "###"Ordens de Producao"
						lFirst:=.F.
					Endif
					oTree:AddItem(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,"11SC2"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)//0
					aTotais[Len(aTotais),3]+=SC2->C2_QUANT // Quantidade
					aTotais[Len(aTotais),4]+=SC2->C2_QUJE  // Quantidade ja entregue
					aTotais[Len(aTotais),5]+=SC2->C2_PERDA // Quantidade perdida
					M3C050MRP(aMrp,If(SC2->C2_DATPRF < dDatabase(),dDataBase() + CalcPrazo(SB1->B1_CODPROD,SB1->B1_LE),SC2->C2_DATPRF),(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA),"E")
					dbSkip()
				End
			Endif
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0029,"11SC2"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Ordens de Producao"//0
		EndIf	
		
		// Monta Pedidos de Venda
		If (cAlias $ "SC6/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SC6"}) == 0) 
			SC6->(dbSeek(xFilial("SC6")+SB1->B1_CODPROD))
			If SC6->(!Eof())
				oTree:TreeSeek("13SC6"+StrZero(SB1->(Recno()),12))
				lFirst:=.T.
				While SC6->(!Eof()) .and. SC6->C6_CODPROD == SB1->B1_CODPROD .And. cFilSC6 == SC6->C6_FILIAL

					SC5->(dbSeek(xFilial("SC5")+SC6->C6_NUM))
					SF4->(dbSeek(xFilial("SF4")+SC6->C6_TES))
					If SC5->C5_STATUS<>"1" .or. SF4->F4_ESTOQUE # "1"
						SC6->(dbSkip())
						Loop
					Endif                
					dbSelectArea("SC6")
					If lFirst
						AADD(aTotais,{"SC6",STR0024+STR0030,0}) //"Totais "###"Pedidos de Venda"
						lFirst:=.F.
					Endif
					oTree:AddItem(SC6->C6_NUM+" / "+SC6->C6_ITEM,"13SC6"+StrZero(SB1->(Recno()),12),"PMSDOC","PMSDOC",,,2)
					aTotais[Len(aTotais),3]+=SC6->C6_QUANT // Quantidade
					M3C050MRP(aMrp,If(SC6->C6_ENTREG < dDatabase(),dDataBase(),SC6->C6_ENTREG),SC6->C6_QUANT ,"S")
					SC6->(dbSkip())
				End
			Endif
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0030,"13SC6"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Pedidos de Venda"
		EndIf	

		// Monta Produto x Fornecedor
		If (cAlias $ "SA5/MRP" .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== "SA5"}) == 0) 
		
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem("Produto x Fornecedor"/*STR0030*/,"14SA5"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"Produto x Fornecedor"
		EndIf	
	
		// MRP
/*		If (cAlias == STR0014 .Or. lTodos) .And. (Ascan(aTotais,{|x| x[1]== STR0014}) == 0)  //"MRP"###"MRP"
			oTree:TreeSeek("16MRP"+StrZero(SB1->(Recno()),12))//0
			If Len(aMrp) > 0
				AADD(aTotais,{STR0014,STR0024+STR0014}) //"MRP"###"Totais " //"MRP"
			EndIf	
		ElseIf Empty(cAlias) .And. !lTodos
			oTree:TreeSeek("01SB1"+StrZero(SB1->(Recno()),12))
			oTree:AddItem(STR0014,"16MRP"+StrZero(SB1->(Recno()),12),"PMSEDT3","PMSEDT3",,,2) //"MRP"//0
		EndIf	*/
			
		oTree:TreeSeek("01SB4"+StrZero(SB4->(Recno()),12))
		
		nCont++
				
		SB1->(dbSkip())
	
	EndDo     
EndIf


oTree:EndUpdate()
oTree:Refresh()
If lTodos
	oTree:TreeSeek(cOldCargo)
EndIf

RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Consulta³ Autor ³ Rafael Almeida        ³ Data ³ 07/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria aCols para montagem do GetDados de consulta            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATC050                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Ainda nao finalizado. Usada para mostra a Consulta de pedidos de venda, OPs etc...
*/
Function Consulta(cAlias,nLinIni,nColIni,nLinFin,nColFin,oMain,cIdTree,aPos)
/**********************************************************************
*
*
***/  
Local aAreaOld	:= GetArea()
Local aHeadCon	:= {}
Local aDados  	:= {}
Local oScroll

Local cProduto	:= ""

Local nTamAh	:= 0
Local nTamAc 	:= 0

Local acAlias	:={{"SC6","C5","C5_NUM/C5_PESSOA/C5_DESCPES/C5_COND/C5_EMISSAO/C5_VEND1"},; ///C5_NUMNF/C5_SERNF
				   {"SC1","C0","C0_NUMSOL/C0_SOLICIT/C0_EMISSAO/C0_STATUS"},;
				   {"SD4","D4","D4_OP/D4_LOCAL/D4_DATA/D4_QTDEORI/D4_QUANT"},;
   				   {"SC2","C2","C2_NUM/C2_SEQUEN/C2_ITEM/C2_LOCAL/C2_EMISSAO/C2_NIVEL/C2_PEDIDO"},;	
				   {"SC8","C7","C7_NUMPED/C7_PESSOA/C7_NOMPES/C7_COND/C7_EMISSAO/C7_VEND1"},;		   
                   {"SA5","A5","A5_FORNECE/A5_NOMEFOR"}}

Local nPositA   :=ASCAN(acAlias, {|x| x[1] == cAlias } )
Local cUpAlias	:= acAlias[nPositA][2]
Local cCampos	:= acAlias[nPositA][3]

Local nRecCodPrd := Val(SubStr(cIdTree,6,Len(cIdTree))) //Recno do código do produto.

Private aColsCon	:= {}

dbSelectArea("SB1")
SB1->(dbGoTo(nRecCodPrd))
cProduto := SB1->B1_CODPROD

aHeadCon := CriaAhead2("S"+cUpAlias,cCampos,)  

aColsCon := CriaAcCon(cAlias,cUpAlias,aHeadCon,cProduto)

oGetDados := MsGetDados():New(nLinIni,nColIni,nLinFin,nColFin,aHeadCon,2,,,,,,,,,,,,,oMain)
 

If Len(aColsCon) > 0 
	oGetDados:aCols := aClone(aColsCon)
	oGetDados:oBrowse:bLDblClick :=  {|| Iif(acAlias[nPositA][1] <> "SA5", VisualCon(acAlias[nPositA],cProduto),)}
Else
	oGetDados:aCols := AColsVazio("S"+cUpAlias,aHeadCon) //Cria aCols com 1 linha em branco.
   	oGetDados:oBrowse:bLDblClick :=  {||Alert("Não existem lançamentos para esta rotina"),.F.}
EndIf
oGetDados:Refresh()
nTamAh := Len(oGetDados:aHeader)
nTamAc := Len(oGetDados:aCols)


RestArea(aAreaOld)

Return(oGetDados)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaAhead2³ Autor ³ Rafael Almeida        ³ Data ³ 07/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria aCols para montagem do GetDados de consulta            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATC050                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Ainda nao finalizado. Copia da Funcao CriaAhead feita pelo Jorge C. Nesta função passamos por parametro os campos que devem formar o aHeader.
*/
Function CriaAhead2(cAlias,cDentro,cTipo)

Local __aHeadAuxi 	:= {}
Local nxI		 	:= 0
Local aSaveArea  	:= GetArea()
Local aCampAlias 	:= FieldList(cAlias)
Local cCampo		:= ""
Default cAlias 		:= Alias()
Default cDentro		:= ""
Default cTipo		:= "D"

For nxI := 1 To Len(aCampAlias)

	cCampo := aCampAlias[nxI][1]
	
	If (cCampo $cDentro) .And. FieldDic(cCampo,SD_FUSED,cAlias)

		dbSelectArea(cAlias)
		cIndexKey := (cAlias)->(IndexKey())
		aIndex := StrTokArr(cIndexKey,"+")
		cCpoChave := aIndex[2]	

		AADD(__aHeadAuxi,{FieldDic(cCampo,SD_FTITLE,cAlias),;
				FieldDic(cCampo,SD_FFIELD,cAlias),;
				Iif(Left(FieldDic(cCampo,SD_FPICTURE,cAlias),1)<>"F",FieldDic(cCampo,SD_FPICTURE,cAlias),&(FieldDic(cCampo,SD_FPICTURE,cAlias))),;
				FieldDic(cCampo,SD_FSIZE,cAlias),;
				FieldDic(cCampo,SD_FDECIMAL,cAlias),;
				Iif(cTipo=="T".And.cCpoChave==cCampo,FieldDicT(cCampo,2,cAlias),FieldFunction(FieldDic(cCampo,SD_FVALID,cAlias),VM_INSERT)),;
				"",;
				FieldDic(cCampo,SD_FTYPE,cAlias),;
				FieldDic(cCampo,SD_FCONPAD,cAlias),;              
				"",;
				FieldDic(cCampo,SD_FCOMBOBOX,cAlias),;    
				FieldDic(cCampo,SD_FINITPAD,cAlias),;
				.F.,;
				FieldDic(cCampo,SD_FVISUAL,cAlias),;
				FieldFunction(FieldDic(cCampo,SD_FWHEN,cAlias),VM_INSERT),;
				AClone(FieldDic(cCampo,SD_FTRIGGER,cAlias))})
	EndIf			
Next


RestArea(aSaveArea)

Return(__aHeadAuxi)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaAcCon³ Autor ³ Rafael Almeida         ³ Data ³ 07/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria aCols para montagem do GetDados de consulta            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATC050                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Ainda nao finalizado.
*/
Function CriaAcCon(cAlias,cUpAlias,aHeadAux,cProduto)

Local aAreaOld	:= GetArea()  
Local aCols		:= {}
Local cChave  	:= ""                   
Local cFiltro	:= ""                           
Local nXi		:= 0
Local nXj		:= 0
Local cCutAlias	:= Substr(cAlias,2,2)
Local nPosValor:=	MAX(Ascan(aHeadAux,{ |x| Substr(Alltrim(x[2]),3,Len(Alltrim(x[2]))-2)=="_NUMPED"}),;
						Ascan(aHeadAux,{ |x| Substr(Alltrim(x[2]),3,Len(Alltrim(x[2]))-2)=="_NUMSOL"}))
					
Local cFieldLoc := IIF(nPosValor!=0,Substr(Alltrim(aHeadAux[nPosValor][2]),3,Len(Alltrim(aHeadAux[nPosValor][2]))-2),IIF(cAlias=="SD4","_OP","_NUM"))
Local cFieldcUP := IIF(nPosValor!=0,Substr(Alltrim(aHeadAux[nPosValor][2]),3,Len(Alltrim(aHeadAux[nPosValor][2]))-2),IIF(cAlias=="SD4","_OP","_NUM"))
                                                              
Local  cValCodDow:=iif(cAlias=="SD4","Substr("+cCutAlias+cFieldLoc+",1,6)", cCutAlias+cFieldLoc)

Local  cValCodUP:=cUpAlias+cFieldcUP    
Local nTamDscPes   := 0 //Controla tamanho da coluna do campo "C5_DESCPES"

dbSelectArea("S"+cUpAlias)

If (cAlias $ "SC1/SC8/SD4/SC2/SC6")
	dbSetOrder(1)
ElseIf cAlias == "SA5"
	dbSetOrder(2)
EndIf

cFiltIndex := CriaTrab( Nil,.F. )
cChave  := IndexKey()

	If (cAlias $ "SC1/SC8/SD4/SC2/SC6")
		cFiltro := cCutAlias+"_CODPROD == '"+cProduto+"' .And. "
		cFiltro += cCutAlias+"_FILIAL == '"+xFilial(cAlias)+"'"
	ElseIf cAlias == "SA5"
		cFiltro := cCutAlias+"_PRODUTO == '"+cProduto+"' .And. "
		cFiltro += cCutAlias+"_FILIAL == '"+xFilial(cAlias)+"'"	
	EndIf
              
dbSelectArea( cAlias )
Set Filter To &cFiltro
(cAlias)->(dbGoTop())
While (cAlias)->(!Eof())
        
	If cAlias $"SD4"
		Aadd(aCols,Array(Len(aHeadAux)+1))
		For nXi := 1 To (Len(aHeadAux)+1)
			If nXi == Len(aHeadAux)+1
				aCols[Len(aCols)][nXi] := .F.
			Else
				aCols[Len(aCols)][nXi] := &("S"+cUpAlias+"->"+aHeadAux[nXi][2])
			EndIf				
		Next    
	ElseIf (cAlias $ "SC1/SC8/SC2/SC6")
		("S"+cUpAlias)->(dbSeek(xFilial("S"+cUpAlias)+(cAlias)->(&(cValCodDow))))
		nTamDscPes   := 0
		While ("S"+cUpAlias)->(!Eof()) .And. (("S"+cUpAlias)->(&(cUpAlias+"_FILIAL")) == xFilial("S"+cUpAlias)) .And.  ((cAlias)->(&(cValCodDow)) == ("S"+cUpAlias)->(&(cValCodUP)))
			Aadd(aCols,Array(Len(aHeadAux)+1))
			For nXi := 1 To (Len(aHeadAux)+1)
				If nXi == Len(aHeadAux)+1
					aCols[Len(aCols)][nXi] := .F.
				Else
					If !aHeadAux[nXi][2] $ "C5_DESCPES" //Tratamento para campos virtuais
						aCols[Len(aCols)][nXi] := &("S"+cUpAlias+"->"+aHeadAux[nXi][2])
					Else
						If aHeadAux[nXi][2] == "C5_DESCPES"
							aCols[Len(aCols)][nXi] := AllTrim(POSICIONE("SA1",1,&("S"+cUpAlias+"->"+aHeadAux[nXi-1][2]),"A1_NOME"))
							//Tratar tamanho do campo de acordo com o maior nome encontrado 
							//para que a coluna não precise ocupar a tela inteira desnecessáriamente
							nTamDscPes := IIF(nTamDscPes <= Len(aCols[Len(aCols)][nXi]), Len(aCols[Len(aCols)][nXi]), nTamDscPes)
							aHeadAux[nXi][4] := nTamDscPes
						EndIf
					EndIf
				EndIf				
			Next nXi
			("S"+cUpAlias)->(dbSkip())
		EndDo
	ElseIf cAlias == "SA5"
		dbSeek(xFilial("SA5")+SA5->A5_PRODUTO)
		While ("SA5")->(!Eof()) .And. (("S"+cUpAlias)->(&(cUpAlias+"_FILIAL")) == xFilial("S"+cUpAlias)) //.And.  ((cAlias)->(&(cValCodDow)) == ("S"+cUpAlias)->(&(cValCodUP)))
			Aadd(aCols,Array(Len(aHeadAux)+1))
			For nXi := 1 To (Len(aHeadAux)+1)
				If nXi == Len(aHeadAux)+1
					aCols[Len(aCols)][nXi] := .F.
				Else
					aCols[Len(aCols)][nXi] := Iif (aHeadAux[nXi][2]=="A5_NOMEFOR",POSICIONE("SA1",1,&("S"+cUpAlias+"->"+aHeadAux[nXi-1][2]),"A1_NOME"),&("S"+cUpAlias+"->"+aHeadAux[nXi][2]))
				EndIf				
			Next    
			("S"+cUpAlias)->(dbSkip())
		EndDo		
	EndIf
	
	(cAlias)->(dbSkip())
EndDo

RestArea(aAreaOld)

Return(aCols)


Function VisualCon(acAlias,cProduto)

Local cCodPROD1 := ""
Local aHeader    := aClone(oGetDados:aHeader)
Local aCols      := aClone(oGetDados:aCols)
Local nPos       := 0
Local cOP        := ""

If (acAlias[1]!="SC2") .and. (acAlias[1]!="SD4")

	PRIVATE aRelImp		:= MaFisRelImp("MT100",{"S"+acAlias[2],acAlias[1]})
	Private cRotina := ""                         

EndIf

If (acAlias[1]=="SD4")
	If (nPos := aScan(oGetDados:aHeader,{|X| AllTrim(Upper(X[2])) == "D4_OP"})) > 0
		cOP := oGetDados:aCols[oGetDados:nAt][nPos]
	EndIf
	("S"+acAlias[2])->(dbSeek(xFilial("S"+acAlias[2])+cProduto+cOP,.T.))
Else
	cCodPROD1 := ogetdados:acols[ogetdados:nat][1]
	("S"+acAlias[2])->(dbSeek(xFilial("S"+acAlias[2])+cCodPROD1,.T.))               
EndIf          
DO Case
Case acAlias[1]=="SC6"
	oModel := FWLoadModel("SM4M010")
	oModel:SetOperation(MODEL_OPERATION_VIEW)
	oModel:activate()		

	FWExecView("Visualizar", "SM4M010", MODEL_OPERATION_VIEW, , , , , , , , , oModel)	
Case acAlias[1]=="SC1"
	M2010Dlg("S"+acAlias[2],0,2)
Case acAlias[1]=="SD4"
	RegToMemory("S"+acAlias[2],.F.)
	AxVisual("S"+acAlias[2],STR0048,2) //"Ordens de Producao"		("S"+acAlias[2],0,2)
Case acAlias[1]=="SC2"
	RegToMemory("S"+acAlias[2],.F.)
	AxVisual("S"+acAlias[2],STR0048,2) //"Ordens de Producao"	        
Case acAlias[1]=="SC8"
	M2030Dlg("S"+acAlias[2],0,2)
EndCase

oGetDados:aHeader := aHeader
oGetDados:aCols := aCols
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Atualiza   ºAutor  ³David Moraes       º Data ³  10/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se atualiza a GetDados                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Consulta do Produto                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Atualiza(aEnch,nOldEnch,nRot)

If aEnch <> NIL
	aEnch:Refresh()
	nOldEnch:=nRot
EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} AColsVazio
 Retorna um aCols com 1 linha e todas as colunas em branco
 @param cAlias Alias da Tabela
 @param aHead  aHeader do GetDados.
@author Felipe Leno
@since 20/06/2012
/*/
//-------------------------------------------------------------------
Static Function AColsVazio(cAlias,aHead)
Local aCampos	:= {}
Local nX		:= 0
Local aCols	:= {}

If !(cAlias $ "SA5|SC5")
	For nX:=1 To Len(aHead)
		Aadd(aCampos,CriaVar(cAlias,aHead[nX][2],.F.)) //Cria Campo em branco para todas as colunas do header.
	Next 
ElseIf cAlias == "SA5"
	aCampos:={"",""}
ElseIf cAlias == "SC5"
	aCampos:={"","","","",CtoD(""),""}
EndIf
Aadd(aCampos,.F.)
Aadd(aCols,aCampos)
Return aCols