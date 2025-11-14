#include "rwmake.ch"
#include "fivewin.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA087  ³ Rev.  ³ Edson Maricate        ³ Data ³13.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualiza‡ao do cadastro de Compradores         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MATA087()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function MT087()

Local aUser		:= {}
Local aCodUser	:= {}
Local aAllUser	:= {}
Local cCodUser	:= ''
Local cUser		:= ''
Local nUser		:= 1
Local aArea		:= GetArea()
Local aAreaSY1	:= SY1->(GetArea())
Local oUser,oGroup,oDlg,oButton1,oButton2,oButton3,oButton4,oButton5

PRIVATE aRotina := { {"Localizar","AxPesqui", 0 , 1},;
{ "Visualizar","AxVisual", 0 , 2},;
{ "Incluir","AxInclui", 0 , 3},;
{ "Alterar","AxAltera", 0 , 4},;
{ "Excluir","A087Deleta", 0 , 5,3} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := "Cadastro de Usuario de Vendas / Compradores"
PRIVATE bListRefresh:= {|| A087LRefresh(@oUser,@aUser,aAllUser,@aCodUser) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Monta os Arrays estaticos contendo todos os usuarios do sistema.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||A087AllUser(@aAllUser)},,"Carregando Usuarios...")
Eval(bListRefresh)
cUser	:= 0

@0,0 TO 217,417 DIALOG oDlg TITLE cCadastro

@01,05 SAY 'Usuario' PIXEL of oDlg    
@10,05 LISTBOX oUser VAR cUser ITEMS aUser PIXEL SIZE 150,85
oUser:bChange := {|| nUser:=oUser:nAT}

@10,160 BUTTON oButton1 PROMPT 'Localizar' SIZE 44, 11 ACTION ((UserPesqui(,@oUser:nAT,@aUser,@oUser,'Usuario',oDlg)),(Eval(bListRefresh)))  

@25,160 BUTTON oButton1 PROMPT '&Incluir' SIZE 44, 11 ACTION (If(A087GetUser(aAllUser,@cCodUser,aCodUser),A087Processa(cCodUser,3),Nil),(Eval(bListRefresh)))

@40,160 BUTTON oButton2 PROMPT '&Visualizar' SIZE 44, 11 ACTION ((If(nUser>0,A087Processa(aCodUser[nUser],2),Nil)),(Eval(bListRefresh)))

@55,160 BUTTON oButton3 PROMPT '&Alterar' SIZE 44, 11 ACTION ((If(nUser>0,A087Processa(aCodUser[nUser],4),Nil)),(Eval(bListRefresh)))

@70,160 BUTTON oButton4 PROMPT '&Excluir' SIZE 44, 11 ACTION ((If(nUser>0,A087Processa(aCodUser[nUser],5),Nil)),(Eval(bListRefresh)))

@85,160 BUTTON oButton5 PROMPT 'Sai&r' SIZE 44, 11; 

ACTIVATE DIALOG oDlg CENTERED

RestArea(aAreaSY1)
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A087LRefresh³ Autor ³ Edson Maricate      ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o refresh na lista de compradores.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA087                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A087LRefresh(oUser,aUser,aAllUser,aCodUser)
Local aArea		:= GetArea()
Local aAreaSY1	:= SY1->(GetArea())

aUser		:= {}
aCodUser	:= {}

For nx	:= 1 to Len(aAllUser)
	dbSelectArea('SY1')
	dbSetOrder(3)
	If dbSeek(xFilial()+aAllUser[nx][1][1])
		aAdd(aUser,aAllUser[nx][1][2])
		aAdd(aCodUser,aAllUser[nx][1][1])
	EndIf
Next

If oUser != Nil
	oUser:SetItems(aUser)
EndIf

RestArea(aAreaSY1)
RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A087AllUser³ Autor ³ Edson Maricate       ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o array contendo tosod usuarios do sistema            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA087                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A087AllUser(aAllUser)

ProcRegua(3)
IncProc()
IncProc()
aAllUser := AllUsers()
IncProc()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A087GetUser³ Autor ³ Edson Maricate       ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma tela com os Usuarios disponiveis.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA087                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A087GetUser(aAllUser,cUser,aCodUser)

Local oDlg
Local cTitle	:= "Usuarios do Sistema"
Local cPesq		:= SPACE(50)
Local aList		:= {}
Local cList		:= 0
Local oBold
Local oList
Local aGroup	:= {}
Local aCodigo	:= {}
Local cRetorno	:= ''
Local nOpc		:= 0
Local lRet		:= .F.
Local nTodos,cSeek
Local nx

aEval(aAllUser,{|x| If(aScan(aCodUser,x[1][1])==0,(aAdd(aList,x[1][2]),aAdd(aCodigo,{x[1][2],x[1][1]})),Nil)})

aSort(aList)
/*
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE MSDIALOG oDlg FROM 114,180 TO 335,600 TITLE cTitle Of oMainWnd PIXEL

@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 90,255 NOBORDER WHEN .F. PIXEL
@ 12,60 TO 14,400 Label '' Of oDlg PIXEL
@ 4  ,66   SAY STR0023 Of oDlg PIXEL SIZE 120,9 FONT oBold   //'Selecione o Usuario:'
@ 77, 70 SAY STR0024 of oDlg PIXEL SIZE 30,9   //'Pesquisar'
@ 18,70 LISTBOX oList VAR cList ITEMS aList PIXEL SIZE 127,56 OF oDlg ON DBLCLICK (If(!Empty(cList),(nOpc:=1,oDlg:End()),))
oList:bChange := {||nList := oList:nAT}

@ 76, 96 MSGET cPesq VALID If(aScan(aList,{|x| x=Alltrim(cPesq)})>0,;
((oList:nAT :=aScan(aList,{|x| x=Alltrim(cPesq)})),(oList:Refresh())),Nil)  of oDlg PIXEL SIZE 100,9

@ 95,155 BUTTON STR0025  SIZE 40 ,10  FONT oDlg:oFont ACTION If(!Empty(cList),(nOpc:=1,oDlg:End()),)  OF oDlg PIXEL   //'&Confirma >> '
@ 95,110 BUTTON STR0026 SIZE 40,10  FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL   //'<< Ca&ncelar'

ACTIVATE MSDIALOG oDlg CENTERED
*/
If nOpc == 1
	cUser := aCodigo[aScan(aCodigo,{|x|x[1]==aList[nList]})][2]
	lRet  := .T.
EndIf

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A087Processa³ Rev.  ³ Edson Maricate      ³ Data ³13.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de cadastro de Compradores.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A087Processa(cUser,aCodUser,nOpcx)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cUser  : Codigo do Usuario                                 ³±±
±±³          ³ nOpcx  : 2 - Visualizar                                    ³±±
±±³          ³          3 - Incluir                                       ³±±
±±³          ³          4 - Alterar                                       ³±±
±±³          ³          5 - Excluir                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA087                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION a087Processa(cUser,nOpcx)

Local dDataAlt
Local aArea			:= GetArea()
Local nRecSY1		:= SY1->(RecNo())
Local bCampo		:= { |nCPO| Field(nCPO) }
Local lGravaOk		:= .F.
Local l087Inclui	:= .F.
Local l087Exclui	:= .F.
Local l087Visual	:= .F.
Local l087Altera	:= .F.
Local lContinua		:= .T.
Local lAltTipo		:= .F.
Local aCpos			:= {}
Local aCpo1			:= {}
Local nDifAlt		:= 0

Private aTELA[0][0],aGETS[0]
Private lRefresh := .T.
Private Inclui 	 := .T.

Do Case
	Case nOpcx == 2
		l087Visual := .T.
	Case nOpcx == 3
		l087Inclui := .T.
	Case nOpcx == 4
		l087Altera := .T.
	Case nOpcx == 5
		l087Exclui := .T.
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Usuario                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !l087Inclui
	dbSelectArea("SY1")
	dbSetOrder(3)
	If dbSeek(xFilial()+cUser)
		If l087Altera .Or. l087Exclui
			If !SoftLock('SY1')
				lContinua	:= .F.
			EndIf
		EndIf
		nRecSY1		:= SY1->(RecNo())
	Else
		lContinua := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja foi utilizado nas estruturas de Compras³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If l087Exclui .And. lContinua
	dbSelectArea("SAJ")
	dbSetOrder(2)
	If dbSeek(xFilial()+cUser)
		Aviso("Atencao!","Este comprador ja foi utilizado em um Grupo de Compras e nao podera ser excluido. Para excluir o Comprador, o mesmo nao devera ser utilizado em nenhum Grupo de Compras.",{"Voltar"},2)
		lContinua := .F.
	EndIf
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a Variaveis da Enchoice.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SY1")
	#IFDEF TOP
		TcSrvMap("SY1")
		dbGoto(nRecSY1)
	#ENDIF
	For nCntFor := 1 TO SY1->(FCount())
		dbSelectArea("SX3")
		dbSetOrder(2)
		dbSeek(SY1->(Field(nCntFor)))
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. !(AllTrim(X3_CAMPO)$"Y1_COD/Y1_USER")
			aAdd(aCpos,X3_CAMPO)
		EndIf
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. !(AllTrim(X3_CAMPO)$"Y1_NOME")
			aAdd(aCpo1,X3_CAMPO)
		EndIf
		dbSelectArea("SY1")
		If l087Inclui
			Do Case
				Case AllTrim(SX3->X3_CAMPO) == "Y1_COD"
					M->Y1_COD	:= GetSXENum("SY1","Y1_COD")
				Case AllTrim(SX3->X3_CAMPO) == "Y1_USER"
					M->Y1_USER	:= cUser
				Case AllTrim(SX3->X3_CAMPO) == "Y1_NOME"
					M->Y1_NOME	:= UsrFullName(cUser)
				OtherWise
					M->&(EVAL(bCampo,nCntFor)) :=CriaVar(Field(nCntFor))
			EndCase
		Else
			M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
		EndIf
	Next nCntFor
	
	//	DEFINE MSDIALOG oDlg TITLE cCadastro+" - "+aRotina[nOpcx][1] FROM 9,0 TO 24,79 OF oMainWnd
	//		nOpcA:=EnChoice( "SY1", nRecSY1, nOpcx, , , ,aCpos , ,aCpo1)
	//	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| lGravaOk := .T.,oDlg:End()},{|| oDlg:End()}) CENTERED
EndIf

If !l087Visual .And. lGravaOk
	Begin Transaction
	A087Grava(nRecSY1,l087Exclui,l087Altera)
	EvalTrigger()
	If __lSX8
		ConfirmSX8()
	EndIf
	End Transaction
Else
	If __lSX8
		RollBackSX8()
	EndIf
EndIf

If l087Altera .Or. l087Exclui
	MsUnlockAll()
EndIf

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A087Grava³ Autor ³ Edson Maricate         ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a gravacao do Comprador                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA087                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A087Grava(nRecSY1,lExclui,lAltera)
Local bCampo   := { |nCPO| Field(nCPO) }

If !lExclui
	dbSelectArea("SY1")
	If lAltera
		dbGoto(nRecSY1)
		RecLock("SY1",.F.)
	Else
		dbSelectArea("SY1")
		dbSetOrder(1)
		While dbSeek(xFilial("SY1")+M->Y1_COD) .Or. !MayIUseCode("SY1"+AllTrim(xFilial("SY1"))+M->Y1_COD)
			M->Y1_COD := Soma1(M->Y1_COD,Len(Y1_COD))
		End
		RecLock("SY1",.T.)
	EndIf
	For nCntFor := 1 TO FCount()
		If "FILIAL"$Field(nCntFor)
			FieldPut(nCntFor,xFilial("SY1"))
		Else
			FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
		EndIf
	Next nCntFor
Else
	dbSelectArea("SY1")
	dbGoto(nRecSY1)
	RecLock('SY1',.F.,.T.)
	dbDelete()
	MsUnlock()
EndIf

Return

