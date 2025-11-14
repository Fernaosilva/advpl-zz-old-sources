#INCLUDE "SM1A220.CH"
#INCLUDE "PROTHEUS.CH"      
  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1A220  ³ Autor ³ Daniel A.M. Moreira   ³ Data ³ 05/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Plano Contábilo 			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1A220()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SM1A220()

Local aPerg := {;
{"M1A220","01",STR0014,STR0014,STR0014,"mv_ch1","N",01,0,1,"C","","mv_par01","Automatica","Automatica","Automatica","","","Digitada","Digitada","Digitada","","","","","","","","","","","","","","","","",""},; //"Gera CC Superior   ?"
{"M1A220","02","Cadastro em Arvore ?","Cadastro em Arvore ?","Cadastro em Arvore ?","mv_ch2","N",01,0,1,"C","","mv_par02","Sim","Sim","Sim","","","Nao","Nao","Nao","","","Perguntar","Perguntar","Perguntar","","","","","","","","","","","",""}}

Local cMascara := GetMv("MV_MASCCUS")
Local nxI, nCont := 0

PRIVATE cCadastro := OemToAnsi(STR0006)  					//"Cadastro Centro Conta Contábil"
PRIVATE aRotina := menudef()

CreateSX1(aPerg)

SetKey(VK_F12,{|a,b|AcessaPerg("M1A220",.T.)})

Pergunte("M1A220",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						³
//³ mv_par01		// Gera CC  Sup? Autom/Formula/Digit	  	³
//³ mv_par02		// Cadastro em arvore (Nao/Sim/Perguntar)	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nxI := 1 To Len(AllTrim(cMascara))
	nCont += Val(Substr(cMascara,nxI,1))
Next

If nCont > Len(CT1->CT1_CONTA)
	Help(2,"MASCARA",STR0024,STR0025+AllTrim(Str(Len(CT1->CT1_CONTA)))+".")	//"Mascara muito grande"###"Tamanho da mascara no parâmetro MV_MASCCUS é maior que o campo de Codigo do Centro de Custo. Tamanho nao pode ser maior que "
	Return
EndIf

If mv_par02 == 3
	If MsgYesNo(STR0012)
		SMTree("CT1")
		SET KEY VK_F12 to
		Return
	EndIf
ElseIf mv_par02 == 1
	SMTree("CT1")
	SET KEY VK_F12 to
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

MBrowse("CT1",cCadastro,aRotina) 

SET KEY VK_F12 to

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0001, "AxPesqui",1})  					 	//"Pesquisar"
Aadd(aRotina,{STR0002, "M1A220Vis('CT1',Recno(),2)",2})  	//"Visualizar"
Aadd(aRotina,{STR0003, "M1A220Inc('CT1',Recno(),3)",3})  	//"Incluir"
Aadd(aRotina,{STR0004, "M1A220Alt('CT1',Recno(),4)",4}) 	//"Alterar"
Aadd(aRotina,{STR0005, "M1A220Del('CT1',Recno(),5)",5})  	//"Excluir"
Aadd(aRotina,{STR0013, "AxPrint",6})    					//"Imprimir"
Aadd(aRotina,{STR0026, {|a,b|AcessaPerg("M1A220",.T.)},7}) //"Parâmetros"

return aRotina

Function M1A220Inc(cAlias,nReg,nOpc)

Local nOpcA		:= 0

RegToMemory(cAlias,.T.,.T.)
nOpca := AxInclui(cAlias,"Inclusão",nOpc,,,"M1A220TudOk(3)")

dbSelectArea("CT1")

Return

Function M1A220Vis(cAlias,nReg,nOpc)
Return AxVisual(cAlias,"Visualização")




Function M1A220Alt(cAlias,nReg,nOpc)

Local aSaveArea:= GetArea()
Local nOpcA		:= 0

dbSelectArea(cAlias)
dbSetOrder(1)
dbGoTo(nReg)

RegToMemory(cAlias, .F., .F. )

nOpca := AxAltera(cAlias,"Alteração",nOpc,,,"M1A220TudOk(4)")

RestArea(aSaveArea)

Return




Function M1A220Del(cAlias,nReg,nOpc)

Local aSaveArea := GetArea()
Local nReg := CT1->(Recno())
Local lRet := .T.

If SmCanDel(.T.,{	{"CT2",2,.T.},;
					{"CT2",3,.T.},;
					{"CT5",2,.T.},;
					{"CT5",3,.T.},;
					{"SA1",9,.T.},;
					{"SA1",10,.T.}},CT1->CT1_CONTA,"CT1")
					
	dbSelectARea("CT1")
	dbSetOrder(1)
	IF CT1->CT1_CLASSE == "1"			// Sintetica
		M->CT1_CONTA := CT1->CT1_CONTA
		dbSkip()
		If !Eof() .And. CT1->CT1_FILIAL == xFilial("CT1") .and. Alltrim(M->CT1_CONTA) == Alltrim(CT1->CT1_CTASUP)
		   Help(2,"CCSINT",STR0016,STR0017) //"Existem contas abaixo deste nível sintético"###"Exclua primeiramente todas as contas abaixo desde nível"
			lRet:=.F.
		EndIf
	EndIf
	dbSetOrder(1)
	
	MsGoTo(nReg)
	RestArea(aSaveArea)
	
	If lRet
		Return(AxDeleta(cAlias,"Exclusão",,,,,)) //"Plano de Contas"
	Else
		Return(lRet)
	EndIf
	
EndIf


Function M1A220TudOk(nOpc)

DEFAULT nOpc := 3

If nOpc == 3
	If  ! ExistChav("CT1",M->CT1_CONTA)
		Return .F.
	EndIf
EndIf

Return .T.	



Function M1A220Sup(cCodigo)

Local nEndereco
Local nEnd1,nEnd2
Local cMemMvs := Sv020Mem()		// Funcao que salva os mv_par??

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada a funcao que gera o cta superior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("M1A220",.F.)

If mv_par01 != 3					// Automatico / Formula
	If mv_par01 == 1				// Automatico -> Formula Siga
		M->CT1_CTASUP := CtbCtaSup(cCodigo)
	EndIf
EndIf

Sv020Mem(cMemMvs)

Return .T.



Function CtbCtaSup(cCodigo)

Local aAmbSave 	:= { Alias(), Indexord(), Recno() }
Local nTamCC	:= Len(CriaVar("CT1","CT1_CTASUP"))
Local aAmbCTT  := { CT1->(IndexOrd()) , CT1->(Recno()) }
Local cCod , nCont

cCodigo := Alltrim(cCodigo)

dbSelectArea("CT1") 
dbSetOrder(1)

For nCont := 1 to Len(cCodigo)
	cCod  := padr(Substr(cCodigo,1,Len(cCodigo)-nCont),nTamCC)
	If MsSeek(xFilial("CT1")+cCod,.f.)
		If CT1->CT1_CLASSE == "1"  //  Somente se for uma conta sintética
			cCod := CT1->CT1_CONTA
			Exit
		EndIf
	EndIf
Next



CT1->(DbSetOrder(aAmbCTT[1]))
CT1->(DbGoto(aAmbCTT[2]))
DbSelectArea(aAmbSave[1]) 
DbSetOrder(aAmbSave[2]) 
DbGoto(aAmbSave[3])

Return cCod