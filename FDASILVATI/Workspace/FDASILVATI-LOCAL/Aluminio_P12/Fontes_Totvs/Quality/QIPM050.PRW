#INCLUDE "qipm050.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIPM050  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpeza das movimentacoes nos Arquivos do Insp.de Processos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIPM050(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAQIP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIPM050()
Local nOpca := 0
Local oDlg
Local cMens			:= ''
Private dDataFim	:= Ctod("  /  /  ")
Private nOrdProd	:= 0
Private aDbf		:= {}
Private cDir		:= Space(30)

cMens	:=STR0001 //"Esta rotina exige que seja executada em MODO EXCLUSIVO,"
cMens	+=STR0002 //" portando os arquivos associados a ela não poderão estar "
cMens	+=STR0003 //"em uso em outras estações."

DEFINE MSDIALOG oDlg FROM 063,114 TO 215,680 TITLE OemToAnsi(STR0005) Of oMainWnd PIXEL //"Limpeza das Movimentações"
@ 006,004 BITMAP oBmp RESOURCE "LAUDO"	OF oDlg	PIXEL SIZE 053,065
@ 005,060 TO 054,281 LABEL "" OF oDlg	PIXEL
@ 011,063 SAY OemToAnsi(cMens) OF oDlg PIXEL SIZE 220,040              

DEFINE SBUTTON FROM 059,213 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
DEFINE SBUTTON FROM 059,253 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	aDbf := QPM050Arq({"SC2","QPR","QPS","QPL","QPU","QPT","QPQ","QPM","QA2","QPK"})
    If Len(aDbf) > 0
		QPM050Tela()
	EndIf
EndIf
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIPM050  ³ Autor ³Marcelo Pimentel       ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montagem da tela de Limpeza dos arquivos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIPM050(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAQIP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPM050Tela()
Local oDlg
Local oDir
Local oAdd
Local oLimpa
Local nOpca		:= 0

DEFINE MSDIALOG oDlg FROM  71,50 TO 368,495 TITLE STR0005 PIXEL //"Limpeza das Movimentações"
@ 03,007 TO 43,215 PIXEL OF oDlg
@ 43.6,007 TO 83.5,215 PIXEL OF oDlg
@ 11,010	SAY STR0006	SIZE 200,7	OF oDlg PIXEL  //"Esta rotina tem o objetivo de efetuar a limpeza das movimentações do módulo."
@ 21,010	SAY STR0007	SIZE 200,7	OF oDlg PIXEL //"Deverá ser informada a data limite para limpeza.  Os registros excluídos serão"
@ 31,010	SAY STR0008	SIZE 200,7	OF oDlg PIXEL //"armazenados em um jogo de arquivos a serem gerados pela rotina."
@ 47.2,010 SAY STR0009	SIZE 55,7	OF oDlg PIXEL //"Data Limite:"
@ 57.2,010 SAY STR0010	SIZE 98,7	OF oDlg PIXEL //"Mínimo de O.P. a permanecer:"
@ 67.2,010 SAY STR0011	SIZE 55,7	OF oDlg PIXEL //"Diretório:"
@ 47.2,090 MSGET dDataFim Picture "99/99/9999" SIZE 40, 10 OF oDlg PIXEL Valid NaoVazio(dDataFim)
@ 57.2,090 MSGET nOrdProd Picture "999"			SIZE 10, 10 OF oDlg PIXEL
@ 67.2,090 MSGET oDir     VAR cDir 				SIZE 90, 10 OF oDlg PIXEL Valid QPM050DIR(cDir) Picture "@!"
@ 67.2,181 BUTTON oAdd PROMPT ">>" SIZE 12,11 PIXEL ACTION (cDir := cGetFile(,,,,.T.,128),oDir:Refresh())

@ 85,007 LISTBOX oLimpa VAR cVar Fields HEADER OemToAnsi(STR0012)  SIZE 208,42 OF oDlg PIXEL ON DBLCLICK (QPM050File(oLimpa:nAt),oLimpa:Refresh()) NOSCROLL //"Arquivos"

oLimpa:SetArray(aDbf)
oLimpa:bLine := { || { aDbf[oLimpa:nAt] } }

DEFINE SBUTTON FROM 132,146 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,If(QPM050Veri(dDataFim,cDir),oDlg:End(),nOpca:=0))
DEFINE SBUTTON FROM 132,174 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()
ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	If ":" $ cDir
		cDir := Subs(cDir,3,len(cDir)-2)
	EndIF
	Processa( {|lEnd| QPM050EXEC() } )
EndIf
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QPM050EXEC   ³ Autor ³ Marcelo Pimentel  ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a Limpeza dos arquivos do mod. Insp. de Processos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QPM050EXEC()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function QPM050EXEC()
Local nCount := 0

If	Ma280fLock("SC2") .And.Ma280fLock("QPR").And.Ma280fLock("QPS").And.Ma280fLock("QPL").And.;
	Ma280fLock("QPU") .And.Ma280fLock("QPT").And.Ma280fLock("QPQ").And.Ma280fLock("QPM").And.;
	Ma280fLock("QA2") .And.Ma280fLock("QPK")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo morto e deleta os registros SC2       			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QP050GSC2(dDataFim,Alltrim(cDir),aDbf)
	
	ProcRegua(8)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga os registros deletados	    	   			     	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCount := 1 To Len(aDBF)
		IncProc(OemToAnsi(STR0013)+" "+Substr(aDBF[nCount],1,3)) //"Recuperando espa‡o físico no arquivo"
		dbSelectArea(Substr(aDBF[nCount],1,3))
		Pack
	Next nCount
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre novamente os arquivos do Sistema					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))
	dbSelectArea("SX2")
EndIf
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QP050GSC2 ³ Autor ³ Marcelo Pimentel      ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo morto e deleta os registros do SC2.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QP050GSC2(dDataFim,cDir,cDbf)                   		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QP050GSC2(dDataFim,cDir,aDbf)
Local nCont		:= 0
Local cCampo	:= ''
Local cVal		:= ''
Local nPos		:= ''
Local nCountC2	:= 0
Local aTam		:= {}
Local aCampos	:= {}
Local cChave	:= ''

Private cArqSC2	:= ''
Private cArqTR2	:= ''
Private cArqQPR	:= ''
Private cArqQPS	:= ''
Private cArqQPL	:= ''
Private cArqQPU	:= ''
Private cArqQPT	:= ''
Private cArqQPQ	:= ''
Private cArqQPM	:= ''
Private cArqQA2	:= ''
Private cArqQPK	:= ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ SC2								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
cArqSC2 := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[1]+".AMT"
Copy Structure To &cArqSC2
Use &cArqSC2 Alias cArqSC2 New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPR								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPR")
cArqQPR := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[2]+".AMT"
Copy Structure To &cArqQPR
Use &cArqQPR Alias cArqQPR New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPS								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPS")
cArqQPS := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[3]+".AMT"
Copy Structure To &cArqQPS
Use &cArqQPS Alias cArqQPS New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPL								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPL")
cArqQPL := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[4]+".AMT"
Copy Structure To &cArqQPL
Use &cArqQPL Alias cArqQPL New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPU								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPU")
cArqQPU := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[5]+".AMT"
Copy Structure To &cArqQPU
Use &cArqQPU Alias cArqQPU New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPT								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPT")
cArqQPT := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[6]+".AMT"
Copy Structure To &cArqQPT
Use &cArqQPT Alias cArqQPT New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPQ								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPQ")
cArqQPQ := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[7]+".AMT"
Copy Structure To &cArqQPQ
Use &cArqQPQ Alias cArqQPQ New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPM								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPM")
cArqQPM := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[8]+".AMT"
Copy Structure To &cArqQPM
Use &cArqQPM Alias cArqQPM New Exclusive

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QA2								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QA2")
cArqQA2 := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[9]+".AMT"
Copy Structure To &cArqQA2
Use &cArqQA2 Alias cArqQA2 New Exclusive  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo morto p/ QPK								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPK")
cArqQPK := Alltrim(cDir)+ If(Right(Alltrim(cDir),1) != "\", "\", "") +aDbf[10]+".AMT"
Copy Structure To &cArqQPK
Use &cArqQPK Alias cArqQPK New Exclusive


dbSelectArea("SC2")
ProcRegua(SC2->(RecCount()),21,4)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo de Trabalho            					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("C2_NUM")		;AADD(aCampos,{"NUM",		"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_ITEM")	;AADD(aCampos,{"ITEM",	    "C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_SEQUEN")	;AADD(aCampos,{"SEQUEN",	"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_PRODUTO")	;AADD(aCampos,{"PRODUTO",	"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_LOCAL")	;AADD(aCampos,{"LOCAL",	"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_QUANT")	;AADD(aCampos,{"QUANT",	"N",aTam[1],aTam[2]})
aTam:=TamSX3("C2_UM")		;AADD(aCampos,{"UM",		"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_DATPRI")	;AADD(aCampos,{"DATPRI",	"D",aTam[1],aTam[2]})
aTam:=TamSX3("C2_DATPRF")	;AADD(aCampos,{"DATPRF",	"D",aTam[1],aTam[2]})
aTam:=TamSX3("C2_EMISSAO")	;AADD(aCampos,{"EMISSAO",	"D",aTam[1],aTam[2]})
aTam:=TamSX3("C2_ROTEIRO")	;AADD(aCampos,{"ROTEIRO",	"C",aTam[1],aTam[2]})
aTam:=TamSX3("C2_EMIINV")	;AADD(aCampos,{"EMIINV",	"C",8,0})
aTam:=TamSX3("C2_REVI")		;AADD(aCampos,{"REVI",		"C",aTam[1],aTam[2]})


cArqTR2 := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTR2, "TR2", .F., .F. )
dbSelectArea("SC2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QPM050GTrb()
dbSelectArea("TR2")
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
	dbSelectArea("TR2")
	dbCloseArea()
	Ferase(cArqTR2+GetDBExtension())
	dbSelectArea("SC2")
	Ferase(cArqTR2+OrdBagExt())
	dbSetOrder( 1 )
	Return .T.
Else
	IndRegua("TR2",cArqTR2,"EMIINV",,,STR0014) //"Selecionando Registros..."
Endif

dbGoTop()
While !Eof()
	If nOrdProd > 0
		nCountC2++
		If nCountC2 <= nOrdProd .Or.TR2->EMISSAO >dDataFim
			dbSkip()
			Loop
		EndIf
	Else
		If TR2->EMISSAO >dDataFim
			dbSkip()
			Loop
		EndIf
	EndIf
		
	IncProc(STR0015+" SC2") //"Efetuando a Limpeza das movimentações "
		
	//	Gera Registro no arquivo morto
	RecLock("cArqSC2",.T.)
	For nCont := 1 To Fcount()
		dbSelectArea("TR2")
		cCampo 	:= FieldName(nCont)
		If !Empty(cCampo)
			If cCampo <> "EMIINV" .And. cCampo <> NIL
				cVal		:= FieldGet(FieldPos(cCampo))
				dbSelectArea("cArqSC2")
				nPos		:= FieldPos("C2_"+cCampo)
				FieldPut(nPos,cVal)
			EndIf
		EndIf
	Next nCont
	MsUnlock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura a Ordem de Producao no Cadastro de Resultados.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QPR")
	dbSetOrder(1)
	If dbSeek(xFilial("QPR")+TR2->NUM+TR2->ITEM+TR2->SEQUEN)
		While !Eof() .And. xFilial("QPR") == QPR->QPR_FILIAL .And. ;
			QPR->QPR_OP == TR2->NUM+TR2->ITEM+TR2->SEQUEN+Space(02)
			cChave := QPR->QPR_CHAVE
			
			//	Gera Registro no arquivo morto
			RecLock("cArqQPR",.T.)
			For nCont := 1 To Fcount()
				dbSelectArea("QPR")
				cCampo 	:= FieldName(nCont)
				cVal		:= FieldGet(FieldPos(cCampo))
				dbSelectArea("cArqQPR")
				nPos		:= FieldPos(cCampo)
				FieldPut(nPos,cVal)
			Next nCont
			MsUnlock()
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Laudo da Ordem de Producao - QPL                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPL")
			dbSetOrder(1)
			If dbSeek(xFilial("QPL")+TR2->NUM+TR2->ITEM+TR2->SEQUEN+Space(02)+Space(06))
				//	Gera Registro no arquivo morto
				RecLock("cArqQPL",.T.)
				For nCont := 1 To Fcount()
					dbSelectArea("QPL")
					cCampo 	:= FieldName(nCont)
					cVal		:= FieldGet(FieldPos(cCampo))
					dbSelectArea("cArqQPL")
					nPos		:= FieldPos(cCampo)
					FieldPut(nPos,cVal)
				Next nCont
				MsUnlock()
				
				//	Deleta registro do arquivo de origem
				dbSelectArea("QPL")
				RecLock("QPL")
				dbDelete()
				MsUnlock()
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Laudo da Ordem do Laboratorio - QPL                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPL")
			dbSetOrder(1)
			If dbSeek(xFilial("QPL")+QPR->QPR_OP+QPR->QPR_OPERAC+QPR->QPR_LABOR)
				//	Gera Registro no arquivo morto
				RecLock("cArqQPL",.T.)
				For nCont := 1 To Fcount()
					dbSelectArea("QPL")
					cCampo 	:= FieldName(nCont)
					cVal		:= FieldGet(FieldPos(cCampo))
					dbSelectArea("cArqQPL")
					nPos		:= FieldPos(cCampo)
					FieldPut(nPos,cVal)
				Next nCont
				MsUnlock()
				
				dbSelectArea("QPL")
				RecLock("QPL")
				dbDelete()
				MsUnlock()
			EndIf
	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Laudo da Ordem da Operacao - QPM                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPM")
			dbSetOrder(1)
			If dbSeek(xFilial("QPM")+QPR->QPR_OP+QPR->QPR_OPERAC)
				//	Gera Registro no arquivo morto
				RecLock("cArqQPM",.T.)
				For nCont := 1 To Fcount()
					dbSelectArea("QPM")
					cCampo 	:= FieldName(nCont)
					cVal		:= FieldGet(FieldPos(cCampo))
					dbSelectArea("cArqQPM")
					nPos		:= FieldPos(cCampo)
					FieldPut(nPos,cVal)
				Next nCont
				MsUnlock()
				
				dbSelectArea("QPM")
				RecLock("QPM")
				dbDelete()
				MsUnlock()
				
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Medicoes - Dimensional QPS                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPS")
			dbSetOrder(1)
			If dbSeek(xFilial("QPS")+cChave)
				While !Eof() .And. xFilial("QPS") == QPS->QPS_FILIAL .And. ;
					QPS->QPS_CODMED == cChave
					//	Gera Registro no arquivo morto
					RecLock("cArqQPS",.T.)
					For nCont := 1 To Fcount()
						dbSelectArea("QPS")
						cCampo 	:= FieldName(nCont)
						cVal		:= FieldGet(FieldPos(cCampo))
						dbSelectArea("cArqQPS")
						nPos		:= FieldPos(cCampo)
						FieldPut(nPos,cVal)
					Next nCont
					MsUnlock()
					
					dbSelectArea("QPS")
					RecLock("QPS")
					dbDelete()
					MsUnlock()
	
					QPS->(dbSkip())
				EndDo
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Medicoes - TEXTO QPQ                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPQ")
			dbSetOrder(1)
			If dbSeek(xFilial("QPQ")+cChave)
				While !Eof() .And. xFilial("QPQ") == QPQ->QPQ_FILIAL .And. ;
					QPQ->QPQ_CODMED == cChave
					//	Gera Registro no arquivo morto
					RecLock("cArqQPQ",.T.)
					For nCont := 1 To Fcount()
						dbSelectArea("QPQ")
						cCampo 	:= FieldName(nCont)
						cVal		:= FieldGet(FieldPos(cCampo))
						dbSelectArea("cArqQPQ")
						nPos		:= FieldPos(cCampo)
						FieldPut(nPos,cVal)
					Next nCont
					MsUnlock()
					
					dbSelectArea("QPQ")
					RecLock("QPQ")
					dbDelete()
					MsUnlock()
	
					QPQ->(dbSkip())
				EndDo
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao Conformidade  QPU                                         ³
	 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QPU")
			dbSetOrder(1)
			If dbSeek(xFilial("QPU")+cChave)
				While !Eof() .And. xFilial("QPU") == QPU->QPU_FILIAL .And. ;
					QPU->QPU_CODMED == cChave
					//	Gera Registro no arquivo morto
					RecLock("cArqQPU",.T.)
					For nCont := 1 To Fcount()
						dbSelectArea("QPU")
						cCampo	:= FieldName(nCont)
						cVal	:= FieldGet(FieldPos(cCampo))
						dbSelectArea("cArqQPU")
						nPos	:= FieldPos(cCampo)
						FieldPut(nPos,cVal)
					Next nCont
					MsUnlock()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Cronica QA2                                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("QA2")
					dbSetOrder(1)
					If dbSeek(xFilial("QA2")+"QIPA210C"+QPU->QPU_CHAVE)
						//	Gera Registro no arquivo morto
						RecLock("cArqQA2",.T.)
						For nCont := 1 To Fcount()
							dbSelectArea("QA2")
							cCampo	:= FieldName(nCont)
							cVal	:= FieldGet(FieldPos(cCampo))
							dbSelectArea("cArqQA2")
							nPos	:= FieldPos(cCampo)
							FieldPut(nPos,cVal)
						Next nCont
						MsUnlock()
						
						dbSelectArea("QA2")
						RecLock("QA2")
						dbDelete()
						MsUnlock()
					EndIf
					dbSelectArea("QPU")
					RecLock("QPU")
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
			EndIf
	
			dbSelectArea("QPR")
			RecLock("QPR")
			dbDelete()
			MsUnlock()
			
			QPR->(dbSkip())
		EndDo
	EndIf  
	 
	//Excluir relacionamento Op x Lote
	dbSelectArea("QPK")
	dbSetOrder(1)   
	If dbSeek(xFilial("QPK")+TR2->NUM+TR2->ITEM+TR2->SEQUEN)
		While QPK->(!EOF()) .and. Padr(TR2->NUM+TR2->ITEM+TR2->SEQUEN,13) == Padr(QPK->QPK_OP,13)
	    	RecLock("QPK")
			dbDelete()
			MsUnlock() 
			QPK->(dbSkip())
	    EndDo
	EndIf
	
	//Excluir registro do arquivo de origem
	dbSelectArea("SC2")
	dbSetOrder(1)
	If dbSeek(xFilial("SC2")+TR2->NUM+TR2->ITEM+TR2->SEQUEN)
		RecLock("SC2")
		dbDelete()
		MsUnlock()
	EndIf
	dbSelectArea("TR2")
	dbSkip()
EndDo

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QPM050Arq³ Autor ³Marcelo Pimentel       ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta vetor com nomes dos arquivos						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QPM050Arq(aArq) 			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPM050Arq(aArq)
Local cDia	:= ''
Local cMes	:= ''
Local cDbf	:= ''
Local nCont	:= 0

cDia := StrZero(Day(dDataBase),2)
cMes := StrZero(Month(dDataBase),2)
For nCont := 1 to Len(aArq)
	cDbf := aArq[nCont] + SubStr(cNumEmp,1,2) + cMes + "H"
	Aadd(aDbf,cDbf)
Next nCont
Return aDbf	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QPM050Chec³ Autor ³ Marcelo Pimentel      ³ Data ³25.06.01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o nome dos arquivos estao corretos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QPM050Chec(cDir,cArq)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPM050Chec(cDir,cArq)
Local nHdlArq 
Local cArqTes

//	Cria o diretorio
If !IsFileServer(cDir)
	Return .F.
EndIf
MakeDir(cDir)
cArqTes := SubStr(cArq,1,Len(cArq)-4) + ".EXT"
nHdlArq 	:= MSFCREATE(cArqTes,0)
If nHdlArq < 0
	Return .F.
Else
	Fclose(nHdlArq)
	Ferase(cArqTes)
EndIf
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QPM050File³ Autor ³Marcelo Pimentel       ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta listbox com os nomes dos arquivos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function QPM050File(nItem)
Local nOpca:=0
Local cArq := aDbf[nItem]

DEFINE MSDIALOG oDlg FROM  15,6 TO 90,223 TITLE STR0016 PIXEL //"Arquivo"
@ -2, 2 TO 20, 106 OF oDlg  PIXEL
@ 07,05 SAY		STR0016	SIZE 22, 07 OF oDlg PIXEL //"Arquivo"
@ 06,33 MSGET	cArq	Picture "@X"    SIZE 70, 10 OF oDlg PIXEL
DEFINE SBUTTON FROM 24,51 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
DEFINE SBUTTON FROM 24,79 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca==1
	aDbf[nItem] := cArq
EndIf
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QPM050Veri  ³ Autor ³Marcelo Pimentel     ³ Data ³ 25.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a verificacao antes de executar a rotina                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QPM050Veri(dDataFim,cDir)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function QPM050Veri(dDataFim,cDir)
Local nCont
Local cArq

If (Empty(dDataFim) .Or. Empty(cDir))
	Help(" ",1,"CA280EMPTY")
	Return .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obriga a cria‡„o do diret¢rio no raiz se n„o for  ³
//³ especificado um outro drive.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ":" $ cDir
	cDir := Subs(cDir,3,len(cDir)-2)
EndIF

If SubStr(cDir,1,1) != "\" .AND..NOT. ":"  $  cDir
	cDir  := "\" + Alltrim(cDir)
EndIf

For nCont := 1 To Len(aDbf)
	cArq := Alltrim(cDir) + If(Right(Alltrim(cDir),1) != "\", "\", "")  + aDbf[nCont] + ".AMT"
	If Empty(cArq)
		Help(" ",1,"CA280EMPTY")
		Return .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os nomes dos arquivos estao corretos			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !QPM050Chec(Alltrim(cDir),cArq)
		cDir := Alltrim(cDir) + Space(30 - Len(Alltrim(cDir)))
		Help(" ",1,"FA580ARQ")
		Return .F.
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os arquivos existem							     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File(cArq)
		lConfirma   :=MsgYesNo(OemToAnsi(STR0017+aDbf[nCont]+STR0018),OemToAnsi(STR0005)) //"Arquivo "###" já existe"###"Limpeza das Movimentações"
		If !lConfirma
			Return .F.
		EndIf
	EndIf
Next nCont	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QPM050DIR ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Escolha de arquivos           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QIPM040													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPM050DIR(cDirect)
Local lRetorno 	:= .T.
Local nHandle	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite especificar drive no Protheus. O Dire-³
//³ torio sera SEMPRE a partir do RAIZ do Servidor.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsFileClient(cDirect)
	Help(" ",1,"NOINCLIENT")
	lRetorno:=.F.
Else
	// Obriga PATH a partir do Raiz do Protheus no Servidor.
	IF left(alltrim(cDirect),1)!="\"
		cNomeDir:=padr("\"+alltrim(cDirect),30)
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tenta Criar arquivo teste para ver se diretorio existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHandle := fCreate(cDirect+"TESTE")

If nHandle <> -1  // Consegui criar e vou fechar e apagar novamente...
	fClose(nHandle)
	fErase(cDirect+"TESTE")
Else
  Help( " ", 1, "QPM050NDIR") // "Diretorio para gravacao dos arquivos não existe."
  lRetorno := .F.
EndIf
Return(lRetorno)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QPM050GTrb³ Autor ³ Marcelo Pimentel 	  	³ Data ³ 26.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³QPM050GTrb()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QPM050GTrb()
dbSelectArea("SC2")
dbSetOrder(1)
dbGoTop()
While !Eof()	.And. xFilial("SC2") == SC2->C2_FILIAL
	RecLock("TR2",.T.)
	TR2->NUM		:= SC2->C2_NUM
	TR2->ITEM		:= SC2->C2_ITEM
	TR2->SEQUEN		:= SC2->C2_SEQUEN
	TR2->PRODUTO	:= SC2->C2_PRODUTO
	TR2->LOCAL		:= SC2->C2_LOCAL
	TR2->QUANT		:= SC2->C2_QUANT
	TR2->UM			:= SC2->C2_UM
	TR2->DATPRI		:= SC2->C2_DATPRI
	TR2->DATPRF		:= SC2->C2_DATPRF
	TR2->EMISSAO	:= SC2->C2_EMISSAO
	TR2->ROTEIRO	:=	SC2->C2_ROTEIRO
	TR2->EMIINV		:= Inverte(SC2->C2_EMISSAO)
	TR2->REVI		:=	SC2->C2_REVI
	MsUnlock()
	SC2->(dbSkip())
Enddo
Return .T.