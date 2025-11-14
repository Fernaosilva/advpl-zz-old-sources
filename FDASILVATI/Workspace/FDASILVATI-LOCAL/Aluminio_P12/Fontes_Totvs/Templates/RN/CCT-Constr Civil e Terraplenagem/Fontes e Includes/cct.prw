#include "protheus.ch"
#include "cct.ch"

// data da última atualização realizada
#define CCT_LAST_UPDATED "15/10/2013"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCT       ³ Autor ³ Totvs                 ³ Data ³19/05/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPMS         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template CCT                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CCT()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local cArqSx2    := "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2    := cArqSx2

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := STR0001 + CRLF + STR0002 + CRLF + ;
STR0003 + CRLF + STR0004

// continua apenas se conseguir abrir o SX2 como exclusivo
If Aviso(STR0005 + " " + CCT_LAST_UPDATED, cMens, {STR0006, STR0007}, 3) == 1 .And. ;
	OpenSX2Excl(cArqSx2,cIndSx2)
	
	cMens := STR0008 + CRLF + STR0009 + CRLF + STR0010
	
	//  continua apenas se usuario autorizar criacao no SX3
	Processa({|lEnd| PMSProc(@lEnd)}, STR0011, STR0012, .F.)
EndIf


RestArea(aAreaSIX)
RestArea(aAreaSX1)
RestArea(aAreaSX2)
RestArea(aAreaSX3)
RestArea(aAreaSX5)
RestArea(aAreaSX6)
RestArea(aAreaSX7)
RestArea(aAreaSXA)
RestArea(aAreaSXB)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSProc   ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSProc(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := STR0013 + " (*.txt)|*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0

Local nRecAtu := 0
Local aAreaSM0 := {}

ProcRegua(1)
IncProc(STR0014)

While SM0->(!Eof())
	
	nRecAtu := SM0->(Recno())
	aAreaSM0 := SM0->(GetArea())
	
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	RestArea(aAreaSM0)
	
	SM0->(dbGoto(nRecAtu))
	RpcClearEnv()
	PMSOpenSm0(.F.)
	
	SM0->(dbGoto(nRecAtu))
	SM0->(dbSkip())
	
	If SM0->(! Eof())
		nRecno := SM0->(Recno())
		SM0->(DbGoTo(nRecno))
	EndIf
	
EndDo

dbSelectArea("SM0")
dbGotop()

While SM0->(!Eof())
	
	nRecAtu := SM0->(Recno())
	aAreaSM0 := SM0->(GetArea())
	
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	
	RestArea(aAreaSM0)
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	
	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + SM0->M0_CODIGO + " " + STR0016 + ": " + SM0->M0_CODFIL + "-" + SM0->M0_NOME + CRLF
	
	// verifica e limpa atualizacao da versao anterior (conceito antigo) feita no dicionario
	ProcRegua(9)
	IncProc(STR0055)
	cTexto += CCTCleaner()

	// atualiza as perguntes de relatorios
	IncProc(STR0017)
	cTexto += CCTAtuSX1()
	
	// atualiza o dicionario de arquivos
	IncProc(STR0018)
	cTexto += CCTAtuSX2()
	
	// atualiza o dicionario de dados
	IncProc(STR0019)
	cTexto += CCTAtuSX3()
	
	// atualiza os parametros
	IncProc(STR0020)
	CCTAtuSX5()
	
	// atualiza os parametros
	IncProc(STR0021)
	cTexto += CCTAtuSX6()
	
	// atualiza os gatilhos
	IncProc(STR0022)
	cTexto += CCTAtuSX7()
	
	// atualiza os folder's de cadastro
	IncProc(STR0023)
	CCTAtuSXA()
	
	// atualiza as consultas padroes
	IncProc(STR0024)
	CCTAtuSXB()
	
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0026 + CRLF + aArqUpd[nx])
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001, STR0027 + ": " + aArqUpd[nx] + ". " + STR0028, {STR0029},2)
			cTexto += STR0030 + ": " + aArqUpd[nx] + CRLF
		EndIf
	Next nX
	
	// atualiza os indices
	ProcRegua(2)
	IncProc(STR0025)
	cTexto += CCTAtuSIX()
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	
	aAreaSM0 := SM0->(GetArea())
	
	RpcClearEnv()
	
	RestArea(aAreaSM0)
	
	PMSOpenSm0(.F.)
	
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	SM0->(dbSkip())
	
	If SM0->(! Eof())
		nRecno := SM0->(Recno())
		SM0->(DbGoTo(nRecno))
	EndIf
	
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

dbSelectArea("SM0")
dbGotop()
While SM0->(!Eof())
	
	nRecAtu := SM0->(Recno())
	aAreaSM0 := SM0->(GetArea())
	
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })
	RestArea(aAreaSM0)
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	SM0->(dbSkip())
	
	If SM0->(! Eof())
		nRecno := SM0->(Recno())
		SM0->(dbGoTo(nRecno))
	EndIf
EndDo

cTexto := STR0032 + " - " + CCT_LAST_UPDATED + CRLF + cTexto
__cFileLog := MemoWrite(Criatrab(, .F.) + ".log", cTexto)
DEFINE FONT oFont NAME "Courier New" SIZE 8, 15
DEFINE MSDIALOG oDlg TITLE STR0033 From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL READONLY
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

If (cPaisLoc == "BRA")
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
////2007.12.04
aAdd( aSIX ,{"AJK" ,"1" ,"AJK_FILIAL+AJK_CTRRVS+AJK_PROJET+AJK_REVISA+AJK_TAREFA+AJK_RECURS+DTOS(AJK_DATA)" ,"Ctrl.Versao + Projeto + Versao + Tarefa + Recurso + Data" ,"Ctrl.Version + Proyecto + Version + Tarea + Recurso + Fecha" ,"Vers.Control + Project + Version + Task + Resource + Date"	,"S" ,"S"})
aAdd( aSIX ,{"AJK" ,"2" ,"AJK_FILIAL+AJK_CTRRVS+AJK_RECURS+DTOS(AJK_DATA)+AJK_PROJET+AJK_REVISA+AJK_TAREFA" ,"Ctrl.Versao + Recurso + Data + Projeto + Versao + Tarefa" ,"Ctrl.Version + Recurso + Fecha + Proyecto + Version + Tarea" ,"Vers.Control + Resource + Date + Project + Version + Task"	,"S" ,"S"})
aAdd( aSIX ,{"AJK" ,"3" ,"AJK_FILIAL+AJK_CTRRVS+AJK_PROJET+AJK_REVISA+AJK_RECURS+DTOS(AJK_DATA)"            ,"Ctrl.Versao + Projeto + Versao + Recurso + Data"          ,"Ctrl.Version + Proyecto + Version + Recurso + Fecha"	       ,"Vers.Control + Project + Version + Resource + Date"        ,"S" ,"S"})
aAdd( aSIX ,{"AJK" ,"4" ,"AJK_FILIAL+AJK_CTRRVS+AJK_PROJET+AJK_REVISA+AJK_TAREFA+DTOS(AJK_DATA)+AJK_RECURS" ,"Ctrl.Versao + Projeto + Versao + Tarefa + Data + Recurso" ,"Ctrl.Version + Proyecto + Version + Tarea + Fecha + Recurso" ,"Vers.Control + Project + Version + Task + Date + Resource"	,"S" ,"S"})
aAdd( aSIX ,{"AJK" ,"5" ,"AJK_FILIAL+AJK_CTRRVS+AJK_PROJET+AJK_REVISA+DTOS(AJK_DATA)+AJK_RECURS"            ,"Ctrl.Versao + Projeto + Versao + Data + Recurso"          ,"Ctrl.Version + Proyecto + Version + Fecha + Recurso"	       ,"Vers.Control + Project + Version + Date + Resource"        ,"S" ,"S"})
aAdd( aSIX ,{"AJK" ,"6" ,"AJK_FILIAL+AJK_CTRRVS+AJK_DOCUME+AJK_ITEM"                                       ,"Ctrl.Versao + Documento + Item"                            ,"Ctrl.Version + Documento + Item"	                           ,"Vers.Control + Document + Item"                            ,"S" ,"S"})

////2008.11.25
//AJT
aAdd( aSIX ,{"AJT" ,"1" ,"AJT_FILIAL+AJT_COMPUN+AJT_PROJET+AJT_REVISA","Composicao Auxiliar + Projeto + Versão","Composicion Auxiliar + Proyecto + Version","Single Cmposition + Project + Version","S" ,"S"})
aAdd( aSIX ,{"AJT" ,"2" ,"AJT_FILIAL+AJT_PROJET+AJT_REVISA+AJT_COMPUN","Projeto + Versão + Composicao Auxiliar","Proyecto + Version + Composicion Auxiliar","Project + Version + Single Cmposition","S" ," "})
//AJU
aAdd( aSIX ,{"AJU" ,"1" ,"AJU_FILIAL+AJU_COMPUN+AJU_ITEM+AJU_PROJET+AJU_REVISA","Composicao Auxiliar + Item + Projeto + Versão","Composicion Auxiliar + Item + Proyecto + Version","Single Cmposition + Item + Project + Version","S" ,"S"})
aAdd( aSIX ,{"AJU" ,"2" ,"AJU_FILIAL+AJU_PROJET+AJU_REVISA+AJU_COMPUN+AJU_ITEM","Projeto + Versão + Composicao Auxiliar + Item","Proyecto + Version + Composicion Auxiliar + Item","Project + Version + Single Cmposition + Item","S" ,"S"})
aAdd( aSIX ,{"AJU" ,"3" ,"AJU_FILIAL+AJU_PROJET+AJU_REVISA+AJU_COMPUN+AJU_INSUMO","Projeto + Versão + Composicao Auxiliar + Insumo","Proyecto + Version + Composicion Auxiliar + Insumo","Project + Version + Single Cmposition + Input","S" ,"S"})
//AJV
aAdd( aSIX ,{"AJV" ,"1" ,"AJV_FILIAL+AJV_COMPUN+AJV_ITEM+AJV_PROJET+AJV_REVISA","Composicao Auxiliar + Item + Projeto + Versao","Composicion Auxiliar + Item + Proyecto + Version","Single Cmposition + Item + Project + Version","S" ,"S"})
aAdd( aSIX ,{"AJV" ,"2" ,"AJV_FILIAL+AJV_PROJET+AJV_REVISA+AJV_COMPUN+AJV_ITEM","Projeto + Versao + Composicao Auxiliar + Item","Proyecto + Version + Composicion Auxiliar + Item","Project + Version + Single Cmposition + Item","S" ,"S"})
//AJX
aAdd( aSIX ,{"AJX" ,"1" ,"AJX_FILIAL+AJX_COMPUN+AJX_ITEM+AJX_PROJET+AJX_REVISA","Composicao Auxiliar + Item + Projeto + Versao","Composicion Auxiliar + Item + Proyecto + Version","Single Cmposition + Item + Project + Version","S" ,"S"})
aAdd( aSIX ,{"AJX" ,"2" ,"AJX_FILIAL+AJX_PROJET+AJX_REVISA+AJX_COMPUN+AJX_ITEM","Projeto + Versao + Composicao Auxiliar + Item","Proyecto + Version + Composicion Auxiliar + Item","Project + Version + Single Cmposition + Item","S" ,"S"})
aAdd( aSIX ,{"AJX" ,"3" ,"AJX_FILIAL+AJX_SUBCOM","Subcomposicao Auxiliar","Sub-Composicion Auxiliar","Sub Composition","S" ,"S"})
aAdd( aSIX ,{"AJX" ,"4" ,"AJX_FILIAL+AJX_PROJET+AJX_REVISA+AJX_COMPUN+AJX_SUBCOM","Projeto + Versao + Composicao Auxiliar + subcomposicao","Proyecto + Version + Composicion Auxiliar + subcomposicion","Project + Version + Single Composition + Sub composition","S" ,"S"})
aAdd( aSIX ,{"AJX" ,"5" ,"AJX_FILIAL+AJX_PROJET+AJX_REVISA+AJX_SUBCOM","Projeto + Versao + Subcomposicao Auxiliar","Proyecto + Version + Sub-Composicion Auxiliar","Project + Version + Sub Single Cmposition","S" ,"S"})
//AJY
aAdd( aSIX ,{"AJY" ,"1" ,"AJY_FILIAL+AJY_PROJET+AJY_REVISA+AJY_INSUMO","Projeto + Revisao + Codigo","Proyecto + Revision + Codigo","Project + Revision + Code","S" ,"S"})
aAdd( aSIX ,{"AJY" ,"2" ,"AJY_FILIAL+AJY_RECURS","Recurso","Recurso","Recurso","S" ,"S"})
aAdd( aSIX ,{"AJY" ,"3" ,"AJY_FILIAL+AJY_PRODUT","Produto","Produto","Produto","S" ,"S"})
//AJZ
aAdd( aSIX ,{"AJZ" ,"1" ,"AJZ_FILIAL+AJZ_INSUMO","Codigo","Codigo","Code","S" ,"S"})
aAdd( aSIX ,{"AJZ" ,"2" ,"AJZ_FILIAL+AJZ_BCOMPO","Banco Composicoes","Banco Composiciones","Compositions Bank","S" ,"S"})
//AEK
aAdd( aSIX ,{"AEK" ,"1" ,"AEK_FILIAL+AEK_INSUMO+AEK_ITEM","Codigo+Item","Codigo+Item","Code+Item","S" ,"S"})
aAdd( aSIX ,{"AEK" ,"2" ,"AEK_FILIAL+AEK_SUBCOD+AEK_INSUMO+AEK_ITEM","Insumo+Codigo+Item","Insumo+Codigo+Item","Product+Code+Item","S" ,"S"})
//AEH
aAdd( aSIX ,{"AEH" ,"1" ,"AEH_FILIAL+AEH_COMPUN+AEH_ITEM","Codigo+Item","Codigo+Item","Code+Item","S" ,"S"})
aAdd( aSIX ,{"AEH" ,"2" ,"AEH_FILIAL+AEH_INSUMO","Insumo","Insumo","Insumo","S" ,"S"})
//AEG
aAdd( aSIX ,{"AEG" ,"1" ,"AEG_FILIAL+AEG_COMPUN","Codigo","Codigo","Code","S" ,"S"})
//AEI
aAdd( aSIX ,{"AEI" ,"1" ,"AEI_FILIAL+AEI_COMPUN+AEI_ITEM","Codigo+Item","Codigo+Item","Code+Item","S" ,"S"})
//AEJ
aAdd( aSIX ,{"AEJ" ,"1" ,"AEJ_FILIAL+AEJ_COMPOS+AEJ_ITEM","Codigo+Item","Codigo+Item","Code+Item","S" ,"S"})
aAdd( aSIX ,{"AEJ" ,"2" ,"AEJ_FILIAL+AEJ_SUBCOM","Subcodigo","Sub Codigo","Sub Code","S" ,"S"})
//AEL
aAdd( aSIX ,{"AEL" ,"1" ,"AEL_FILIAL+AEL_PROJET+AEL_REVISA+AEL_TAREFA+AEL_ITEM","Projeto + Versao + Tarefa + Item","Proyecto + Version + Tarea + Item","Project + Version + Task + Item","S" ,"S"})
aAdd( aSIX ,{"AEL" ,"2" ,"AEL_FILIAL+AEL_PROJET+AEL_REVISA+AEL_INSUMO","Projeto + Versao + Insumo","Proyecto + Version + Insumo","Project + Version + Insumo","S" ,"S"})
aAdd( aSIX ,{"AEL" ,"3" ,"AEL_FILIAL+AEL_PLANEJ","Cod. Planej.","Cod. Planej.","Cod. Planej.","S" ,"S"})
//AEN
aAdd( aSIX ,{"AEN" ,"1" ,"AEN_FILIAL+AEN_PROJET+AEN_REVISA+AEN_TAREFA+AEN_ITEM","Projeto + Versao + Tarefa + Item","Proyecto + Version + Tarea + Item","Project + Version + Task + Item","S" ,"S"})
aAdd( aSIX ,{"AEN" ,"2" ,"AEN_FILIAL+AEN_PLANEJ","Cod. Planej.","Cod. Planej.","Cod. Planej.","S" ,"S"})
//AEM
aAdd( aSIX ,{"AEM" ,"1" ,"AEM_FILIAL+AEM_PROJET+AEM_REVISA+AEM_INSUMO+AEM_ITEM","Projeto + Versao + Insumo + Item","Proyecto + Version + Insumo + Item","Project + Version + Task + Item","S" ,"S"})
aAdd( aSIX ,{"AEM" ,"2" ,"AEM_FILIAL+AEM_PROJET+AEM_REVISA+AEM_INSUMO+AEM_SUBINS","Projeto + Versao + Insumo + Sub Insumo","Proyecto + Version + Insumo + Sub Insumo","Project + Version + Task + Task","S" ,"S"})
aAdd( aSIX ,{"AEM" ,"3" ,"AEM_FILIAL+AEM_PROJET+AEM_REVISA+AEM_SUBINS","Projeto + Versao + Sub Insumo","Proyecto + Version + Sub Insumo","Project + Version + Task","S" ,"S"})

//AJW
aAdd( aSIX ,{"AJW" ,"1" ,"AJW_FILIAL+AJW_CODIGO","Codigo","Codigo","Code","S" ,"S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.!(UPPER(Alltrim(aSIX[i,3]))==UPPER(AllTrim(SIX->CHAVE)))
			aAdd(aArqUpd,aSIX[i,1])
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc(STR0034)
	EndIf
Next i
IncProc(STR0035)
cTabOk	:= ""
For i := 1 To Len(aArqUpd)
	
	If !(aArqUpd[i] $ cTabOk ) .And. SX2->( DbSeek( aArqUpd[i] ) )
		cTabOk	+=	aArqUpd[i]+"/"
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		// Abrindo as tabelas em modo Exclusivo
		If Select( aArqUpd[i]) > 0
			(aArqUpd[i])->( DbCloseArea() )
		EndIf
		ChkFile( aArqUpd[i],.T.,aArqUpd[i] )
		dbSelectArea(aArqUpd[i])
		X31IndErase(aArqUpd[i], cArquivo, __cRdd)
		DbCloseArea()
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSIX
	cTexto += STR0036 + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX1 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''

If (cPaisLoc == "BRA")
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
aAdd( aSX1 ,{"PMR170","15" ,"Insumo de?"  ,"Insumo de?"  ,"Insumo de?"  ,"mv_chF" ,"C" ,15 ,0 ,2 ,"G" ,"" ,"mv_par15" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"", "", "" })
aAdd( aSX1 ,{"PMR170","16" ,"Insumo ate?" ,"Insumo ate?" ,"Insumo ate?" ,"mv_chG" ,"C" ,15 ,0 ,2 ,"G" ,"" ,"mv_par16" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"", "", "" })

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0037)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX1
	cTexto += STR0038 + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local cModo

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
//AJT
aAdd( aSX2 ,{"AJT","\DATA\","AJT" + cEmpAnt + "0","Composicoes Auxiliar","Composiciones Auxiliar","Single Compositions",0,"E","","",44,"AJT_COMPUN+AJT_DESCRI","AJT_FILIAL+AJT_COMPUN+AJT_PROJET+AJT_REVISA"})
//AJU
aAdd( aSX2 ,{"AJU","\DATA\","AJU" + cEmpAnt + "0","Recursos da Composicao Auxiliar","Recursos de la Composicion","Single Composition Resources",0,"E","","",44,"AJU_DESCRI","AJU_FILIAL+AJU_COMPUN+AJU_ITEM+AJU_PROJET+AJU_REVISA"})
//AJV
aAdd( aSX2 ,{"AJV","\DATA\","AJV" + cEmpAnt + "0","Despesas da Composicao Auxiliar","Gastos de la Composicion Auxiliar","Single Composition Expenses",0,"E","","",44,"AJV_DESCRI","AJV_FILIAL+AJV_COMPUN+AJV_ITEM+AJV_PROJET+AJV_REVISA"})
//AJX
aAdd( aSX2 ,{"AJX","\DATA\","AJX" + cEmpAnt + "0","Sub-Composicoes da Comp Auxiliar","Subcomposiciones Compos Auxilia","Single Composic Sub-compositio",0,"E","","",44,"AJX_DESCRI","AJX_FILIAL+AJX_COMPUN+AJX_ITEM+AJX_PROJET+AJX_REVISA"})
//AJZ
aAdd( aSX2 ,{"AJZ","\DATA\","AJZ" + cEmpAnt + "0","Insumos","Insumos","Inputs",0,"E","","",44,"AJZ_INSUMO+AJZ_DESC","AJZ_FILIAL+AJZ_INSUMO"})
//AJY
aAdd( aSX2 ,{"AJY","\DATA\","AJY" + cEmpAnt + "0","Insumos do Projeto","Insumos Proyecto","Inputs of Project",0,"E","","",44,"","AJY_FILIAL+AJY_PROJET+AJY_REVISA+AJY_INSUMO"})
//AEK
aAdd( aSX2 ,{"AEK","\DATA\","AEK" + cEmpAnt + "0","Estrutura do Insumo","Estrutura de Insumos","Structure of Project",0,"E","","",44,"","AEK_FILIAL+AEK_INSUMO+AEK_ITEM"})
//AEH
aAdd( aSX2 ,{"AEH","\DATA\","AEH" + cEmpAnt + "0","Insumos da Composicao","Insumos da Composicao","Structure of Project",0,"E","","",44,"","AEH_FILIAL+AEH_COMPUN+AEH_ITEM"})
//AEG
aAdd( aSX2 ,{"AEG","\DATA\","AEG" + cEmpAnt + "0","Composicao Auxiliar","Composicao Auxiliar","Composicao Auxiliar",0,"E","","",44,"","AEG_FILIAL+AEG_COMPUN"})
//AEI
aAdd( aSX2 ,{"AEI","\DATA\","AEI" + cEmpAnt + "0","Despesas da Composicao Auxiliar","Gastos  de la Composicion Auxiliar","Single Composition Expenses",0,"E","","",44,"","AEI_FILIAL+AEI_COMPUN+AEI_ITEM"})
//AEJ
aAdd( aSX2 ,{"AEJ","\DATA\","AEJ" + cEmpAnt + "0","Sub Composicao da Composicao Auxiliar","Sub Composicion de la Composicion Auxiliar","Sub Composition of Single Composition",0,"E","","",44,"","AEJ_FILIAL+AEJ_COMPOS+AEJ_ITEM"})
//AEM
aAdd( aSX2 ,{"AEM","\DATA\","AEM" + cEmpAnt + "0","Estrutura do Insumo","Estrutura de Insumos","Structure of Project",0,"E","","",44,"","AEM_FILIAL+AEM_PROJET+AEM_REVISA+AEM_INSUMO+AEM_ITEM"})
//AEL
aAdd( aSX2 ,{"AEL","\DATA\","AEL" + cEmpAnt + "0","Insumos da tarefa"       ,"Insumos de la tarea"         ,"Task inputs"         ,0,"E","","",44,"AEL_DESCRI","AEL_FILIAL+AEL_PROJET+AEL_REVISA+AEL_TAREFA+AEL_ITEM"})
//AEN
aAdd( aSX2 ,{"AEN","\DATA\","AEN" + cEmpAnt + "0","Subcomposicoes da tarefa","Subcomposiciones de la tarea","Task subcompositions",0,"E","","",44,"AEN_DESCRI","AEN_FILIAL+AEN_PROJET+AEN_REVISA+AEN_TAREFA+AEN_ITEM"})

//AJW
aAdd( aSX2 ,{"AJW","\DATA\","AJW" + cEmpAnt + "0","Banco de Composicoes","Banco de Composiciones","Compositions Bank",0,"E","","",44,"","AJW_FILIAL+AJW_CODIGO"})

ProcRegua(Len(aSX2))

// posiciona na tabela AF1 para complementar o nome da tabela e o caminho
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AF1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

If dbSeek("AJK")
	If SX2->X2_MODULO <> 44
		RecLock("SX2",.F.)
		dbDelete()
		MsUnLock()
	EndIf
EndIf

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0039)
		Else
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.F.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0039)
		EndIf
	EndIf
Next i

/*****************************************************
alteracoes nos campos dos registros na tabela
*****************************************************/
If lSX2
	cTexto += STR0042 + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3     := {}
Local aEstrut  := {}
Local i        := 0
Local j        := 0
Local lSX3     := .F.
Local cTexto   := ''
Local cAlias   := ''
Local cUltiOrde:= ""
Local aCposUso := {"AJT_TAREFA","AJU_TAREFA","AJV_TAREFA","AJX_TAREFA","AJZ_PRODUC","AJZ_RECSEC","AJT_MODELO","AJT_CTRRVS","AJU_PRIORI","AJU_RECURS","AJU_RECPAI","AJU_PRODUT","AJY_COD","AJZ_COD","AEL_AQUISI","AEL_COEFMA","AEL_COMBUS","AEL_DEPREC","AEL_HORANO","AEL_JUROS","AEL_MANUT","AEL_MATERI","AEL_MDO","AEL_POTENC","AEL_RESIDU","AEL_VALCOM","AEL_VIDAUT","AEL_GRPREC","AJU_RECURS","AJU_PRIORI","AJU_RECPAI","AJT_MODELO","AJT_CTRRVS","AJY_INSUMO","AJZ_INSUMO"}
Local nX       := 0

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

// 2008.11.25 - Composição Auxiliar
aAdd( aSX3 ,{"AJT","01","AJT_FILIAL","C", 2,0,"Filial"          ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"      ,"@!"                 ,""                                                                 ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"‚À","",""  ,""   ,"N","" ,"" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","02","AJT_COMPUN","C",10,0,"Referencia"      ,"Referencia"  ,"Reference"   ,"Codigo de Referencia"     ,"Codigo de Referencia"     ,"Reference Code"     ,"@!"                 ,""                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"“€","",""  ,""   ,"S","A","R","","","","","","","INCLUI","","","","S"})
aAdd( aSX3 ,{"AJT","03","AJT_DESCRI","C",90,0,"Descricao"       ,"Descripcion" ,"Description" ,"Descricao"                ,"Descripcion"              ,"Description"        ,"@!"                 ,""                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"“€","",""  ,""   ,"S","" ,"" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","05","AJT_PROJET","C",10,0,"Projeto"         ,"Proyecto"    ,"Project"     ,"Codigo do Projeto"        ,"Codigo del Proyecto"      ,"Project Code"       ,"@!"                 ,""                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,"AF8"   ,1    ,"“€","","S" ,""   ,"S","A","R","","","","","","","INCLUI","","","","N"})
aAdd( aSX3 ,{"AJT","06","AJT_REVISA","C", 4,0,"Versao"          ,"Version"     ,"Version"     ,"Versao do Projeto"        ,"Version del Proyecto"     ,"Project Version"    ,"@!"                 ,"ExistChav('AJT', M->(AJT_PROJET+AJT_REVISA+AJT_COMPUN), 2)"       ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"“€","",""  ,""   ,"S","A","R","","","","","","","INCLUI","","","","N"})
aAdd( aSX3 ,{"AJT","08","AJT_GRPCOM","C", 5,0,"Grupo"           ,"Grupo"       ,"Group"       ,"Grupo de Tarefas"         ,"Grupo de Tareas"          ,"Task Group"         ,"@!"                 ,"ExistCpo('AE5')"                                                  ,"€€€€€€€€€€€€€€ ",""                             ,"AE5"   ,1    ,"’À","",""  ,""   ,"S","" ,"" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","09","AJT_UM"    ,"C", 2,0,"Unidade Med."    ,"Unidad Medid","Unit of Meas","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measurement","@!"                 ,"ExistCpo('SAH')"                                                  ,"€€€€€€€€€€€€€€ ",""                             ,"SAH"   ,1    ,"“€","",""  ,""   ,"S","" ,"" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","10","AJT_USO"   ,"C", 1,0,"Utilizacao"      ,"Utilizacion" ,"Use"         ,"Utilizacao"               ,"Utilizacion"              ,"Use"                ,""                   ,"Pertence('123')"                                                  ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1    ,"ƒ€","",""  ,""   ,"N","" ,"" ,"","","1=Orcamento/Projeto;2=Orcamento;3=Inativo","1=Presupuesto/Proyecto;2=Presupuesto;3=Inactivo","1=Budget/Project;2=Budget;3=Inactive","","","","","","S"})
aAdd( aSX3 ,{"AJT","11","AJT_ULTATU","D", 8,0,"Ult.Atualiz."    ,"Ult.Actual." ,"Last Update" ,"Ultima Atualizacao"       ,"Ultima Actualizacion"     ,"Last Updating"      ,""                   ,""                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‚À","",""  ,""   ,"S","V","" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","12","AJT_PRIORI","N", 5,0,"Prioridade"      ,"Prioridad"   ,"Priority"    ,"Prioridade da Composicao" ,"Prioridad de Composicion" ,"Comp.Priority"      ,"@E 99999"           ,"Vazio() .Or. Positivo()"                                          ,"€€€€€€€€€€€€€€ ","500"                          ,""      ,1    ,"žÀ","",""  ,""   ,"" ,"" ,"" ,"","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJT","13","AJT_PRODUC","N",12,4,"Prod.Equipes"    ,"Produc.Times","Produc.Equip","Producao das Equipes"     ,"Produccion de los times"  ,"Production Teams"   ,"@! 99,999,999.9999" ,"(Vazio() .Or. Positivo())"                                        ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","","S" ,"T"  ,"N","" ,"" ,"","","","","","","M->AJT_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AJT","14","AJT_QTDEQP","N", 2,0,"Qtd.Equipes"     ,"Cantid.Times","Quant.Teams" ,"Quantidade de Equipes"    ,"Cantidad de Times"        ,"Number of Teams"    ,"@E 99"              ,"(Vazio() .Or. Positivo())"                                        ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","","S" ,"T"  ,"N","" ,"" ,"","","","","","","M->AJT_TIPO == '2'","","","1","N"})
aAdd( aSX3 ,{"AJT","15","AJT_PRODUN","N",12,4,"Por Equipe"      ,"Por Time"    ,"For Team"    ,"Producao por Equipe"      ,"Produccion por Time"      ,"Production for Team","@! 99,999,999.9999" ,"(Vazio() .Or. Positivo())"                                        ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","","S" ,""   ,"N","" ,"" ,"","","","","","","M->AJT_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AJT","16","AJT_TIPO"  ,"C", 1,0,"Tipo"            ,"Tipo"        ,"Type"        ,"Tipo da Composicao"       ,"Tipo de Composicion"      ,"Type of Composition","@!"                 ,"Pertence('12')"                                                   ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1    ,"š€","","S" ,"T"  ,"S","" ,"" ,"","","1=Unitaria;2=Producao Equipe","","","","","","","","N"})
aAdd( aSX3 ,{"AJT","17","AJT_BCOMPO","C", 6,0,"Banco Compos"    ,"Banco Compos","Bank of Comp","Banco de Composicoes"     ,"Banco Composicion"        ,"Bank of Composition","@!"                 ,"Vazio().Or.ExistCpo('AJW')"                                       ,"€€€€€€€€€€€€€€ ",""                             ,"AJW"   ,1    ,"’€","",""  ,""   ,"N","" ,"" ,"","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJT","18","AJT_CUSTO" ,"N",14,2,"Unit. Trunc."    ,"Costo Unitar","Unit Cost"   ,"Custo Unitario Truncado"  ,"Costo Unitario Truncado"  ,"Unit Cost Truncated","@E 9,999,999,999.99","Vazio() .Or. Positivo()"                                          ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJT","19","AJT_CODIGO","C", 6,0,"Equipe"          ,"Time"        ,"Staff"       ,"Codigo da Equipe"         ,"Codigo Time"              ,"Staff Code"         ,"@!"                 ,"ExistCpo('LA8')"                                                  ,"€€€€€€€€€€€€€€ ",""                             ,"LA8"   ,1    ,"’€","","S" ,"T"  ,"N","" ,"" ,"","","","","","","M->AJT_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AJT","20","AJT_CUSTO1","N",14,2,"Unit. Arred."    ,"Unit.Redond.","Unit.Rounded","Custo Unitario Arredonda" ,"Costo unitario redondeado","Unit Cost Rounded"  ,"@E 9,999,999,999.99","Vazio() .Or. Positivo()"                                          ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJT","21","AJT_TPPRDE","C", 1,0,"Cons.Produc."    ,"Cons.Produc.","Cons.Produc.","Considerar na Prod.Equipe","Considerar Produccion"    ,"Consider Production","@!"                 ,"Pertence('12 ')"                                                  ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1    ,"š€","","S" ,""   ,"S","" ,"" ,"","","1=AB (Mao de Obra/Equipamento);2=ABE ( Mao de Obra/Equipamento/Material)","","","","M->AJT_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AJT","22","AJT_FERRAM","N", 6,2,"% Ferramenta"    ,"% Herramient","% Tool"      ,"% Ferramenta"             ,"% Herramienta"            ,"% Tool"             ,"@E 999.99"          ,"Positivo() .and. ExecTemplate('CCTAJTCUST',.F.,.F.,{ 1,, 'AJT' })","€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AJT","23","AJT_VALFER","N",14,2,"Valor Ferramenta","% Herramient","% Tool"      ,"Valor Ferramenta"         ,"% Herramienta"            ,"% Tool"             ,"@E 9,999,999,999.99",""                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })

aAdd( aSX3 ,{"AJU","01","AJU_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","System Branch","","","€€€€€€€€€€€€€€€","","",1,"‚€","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","02","AJU_COMPUN","C",10,0,"Referencia","Referencia","Reference","Codigo de Referencia","Codigo de Referencia","Reference Code","@!","","€€€€€€€€€€€€€€€","","",1,"–À","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","03","AJU_ITEM"  ,"C",2,0,"Item","Item","Item","Item da Composicao","Item de la Composicion","Arrangement Item","","","€€€€€€€€€€€€€€ ","","",1,"‚€","","","","S","V","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","04","AJU_INSUMO","C",15,0,"Insumo","Insumo","Input","Insumo","Insumo","Input","@!","Pma204CpyComp( M->AJT_PROJET, M->AJT_REVISA, M->AJU_INSUMO )","€€€€€€€€€€€€€€ ","","AJZ001",1,"‚€","","S","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","05","AJU_TIPO"  ,"C",2,0,"Tipo","Tipo","Type","Tipo de Produto","Tipo de Producto","Product Type","@!","","€€€€€€€€€€€€€€ ","","",1,"‚À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","06","AJU_DESCRI","C",30,0,"Descricao","Descripcion","Description","Descricao","Descripcion","Description","@!","","€€€€€€€€€€€€€€ ","","",1,"’À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","07","AJU_UM"    ,"C",2,0,"Unidade","Unidad","M.U.","Unidade de Medida","Unidad de Medida","Measurement Unit","@!","","€€€€€€€€€€€€€€ ","","",1,"‚À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","08","AJU_PRIORI","C",1,0,"Prioridade","Prioridade","Prioridade","Prioridade de alocacao","Prioridade de alocacao","Prioridade de alocacao","@!","","€€€€€€€€€€€€€€ ","","",1,"þÀ","","","","N","A","R","","","P=Principal;S=Secundario;I=Independente","P=Principal;S=Secundaria;I=Independiente","P=Primary;S=Secondary;I=Independent","","","","","","S"})
aAdd( aSX3 ,{"AJU","09","AJU_QUANT" ,"N",14,6,"Quantidade","Cantidad","Quantity","Quantidade","Cantidad","Quantity","@E 9,999,999.999999","(Vazio().Or.Positivo()) .And. A205SegUm()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","10","AJU_SIMBCS","C",10,0,"Moeda C.Std.","Moned.C.Est.","St.Cost Curr","Simbolo da Moeda C.Std.","Simbolo de Moneda C.Estd.","St.Cost Currency Symbol","@!","","€€€€€€€€€€€€€€ ","","",1,"’À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","11","AJU_CUSTD" ,"N",12,2,"Custo Stand.","Costo Estand","Stand.Cost","Custo Estandar","Costo Estandar","Standard Cost","@E 999,999,999.99","","€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","12","AJU_SEGUM" ,"C",2,0,"Seg.Uni.Med.","Seg.Uni.Med.","2nd M.U.","Segunda Unidade de Medida","Segunda Unidad de Medida","2nd M.U.","@!","","€€€€€€€€€€€€€€ ","","SAH",1,"‚À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","13","AJU_QTSEGU","N",12,4,"Qt.Seg.UM","Ctd.Seg.UM","2nd MU.Qtt.","Quantidade na Seg. UM","Cantidad en la Seg. UM","2nd MU Quantity","@E 9,999,999.9999","Vazio().Or.Positivo()","€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJU","14","AJU_RECURS","C",15,0,"Cod.Recurso","Cod. Recurso","Code Recours","Codigo do Recurso","Codigo del Recurso","Codigo of Recourse","@!","Vazio() .or. ExistCpo('AE8')","€€€€€€€€€€€€€€€","","AE8",1,"ƒ€","","S","","","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","15","AJU_CSTITM","N",12,2,"Custo Item","Costo Item","Item cost","Cst. Tot. Item Composicao","Cst. Tot. Item composic.","Composition Item tot.cost","@E 999,999,999.99","","€€€€€€€€€€€€€€ ","","",1,"ž€","","","","S","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","16","AJU_HRIMPR","N",12,8,"Improdutivas","Improductivo","Unproductive","Horas Improdutivas","Horas improductivas","Unproductive hours","@E 999.99999999","(Vazio() .Or. Positivo()) .and. PmaVldFldHr( 'AJU_INSUMO', M->AJU_HRIMPR )","€€€€€€€€€€€€€€ ","","",1,"š€","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","17","AJU_HRPROD","N",12,8,"Produtivas","Productivo","Productive","Horas Produtivas","Horas productivs","Productive hours","@E 999.99999999","(Vazio() .Or. Positivo()) .and. PmaVldFldHr( 'AJU_INSUMO', M->AJU_HRPROD )","€€€€€€€€€€€€€€ ","1","",1,"š€","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","18","AJU_CUSIMP","N",12,2,"Custo Improd","Costo Improd","Cost Unprodu","Valor Custo Improdutivo","Valor Costo Improductivo","Value Unproductive Cost","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJY',1,xFilial('AJY')+AJU->(AJU_PROJET+AJU_REVISA+AJU_INSUMO),'AJY_CUSTIM'),0)","",1,"‚À","","","","N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","19","AJU_CUSPRD","N",12,2,"Custo Produt","Costo Produc","Product Cost","Valor Custo Produtivo","Valor Costo productivo","Value Productive Cost","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJY',1,xFilial('AJY')+AJU->(AJU_PROJET+AJU_REVISA+AJU_INSUMO),'AJY_CUSTD'),0)","",1,"‚À","","","","N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","20","AJU_CODIGO","C",6,0,"Equipe","Time","Team","Codigo da Equipe","Codigo del Time","Team Code","@!","ExistCpo('LA8')","€€€€€€€€€€€€€€ ","","LA8",1,"’€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","21","AJU_GRORGA","C",1,0,"Grupo Orgao","Grupo Organ","Group Part","Grupo Orgao Licitador","Grupo Organ Licitador","Group Part Tenderer","@!","","€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AJU->AJU_INSUMO,'AJZ_GRORGA'),'')","",1,"‚À","","","","N","V","R","","","","","","","INCLUI","","","","N"})
aAdd( aSX3 ,{"AJU","22","AJU_PRODUC","N",15,2,"Prod.Nominal","Prod.Nominal","Nominal Prod","Producao Nominal do Equip","Prod.Nominal del Equipo","Prod.Nominal Equipment","@E 999,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","23","AJU_DMT"   ,"N",12,2,"D.M.T.","D.M.T.","A.D.T","Distancia Media Transport","Distancia Media Transp.","Average Distance Transp.","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","24","AJU_DMTX"  ,"N",12,2,"DMT Caminhao","MDT Camion","ADS Truck","DMT do caminhao","Media Distancia Camion","Mean distance Truck","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","25","AJU_CAPM3" ,"N",12,2,"Cap. M3","M3 Capacidad","M3 Camion","Capacidade M3 do caminhao","Capacid M3 Camion","Cubic Meter Capacity","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","26","AJU_VELO"  ,"N",12,2,"Velocidade","Velocidad","Speed","Velocidade do caminhao","Velocidad del Camion","Speed of the truck","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","27","AJU_TCDM"  ,"N",12,2,"TCDM","TCDM","TLDM","Transp/Carga/Desc/Manobra","Transp/Carga/Desc/Maniobr","Transp/Load/Downlod/Maneu","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","28","AJU_TPERC" ,"N",9,2,"Tp. Percurso","Tipo percurs","Type Journey","Tempo de Percurso","Tipo de Percurso","Type of Journey","@E 999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","29","AJU_TPTOT" ,"N",12,2,"Tp. Total","Tempo Total","Total Time","Tempo Total","Tempo Total","Total Time","@E 999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","30","AJU_PHM3"  ,"N",12,2,"PH M3/KM","PH M3/KM","PT M3/KM","Prod. Hora por M3/Km","Prod. Hora por M3/K,","Production Time for M3/Km","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"šÀ","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","31","AJU_MT"    ,"N",12,2,"Momento Tran","Momento Tran","Time Transp.","Momento do Transporte","Tiempo de Transporte","Tempo de Transporte","@E 999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","32","AJU_EMPOLA","N",9,2,"Empolamento","Stilted","Rate Stilted","Taxa de Empolamento","Taxa de Stilted","Rate of Stilted","@E 999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","GetMV('MV_TXEMPOL')","",1,"šÀ","","","","","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","33","AJU_RECPAI","C",17,0,"Recurso Pai","Recurso padr","Applel fathe","Recurso Pai","Recurso padre","Recourse Father","@!","","€€€€€€€€€€€€€€ ","","",1,"’À","","","","","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","34","AJU_PROJET","C",10,0,"Projeto","Proyecto","Project","Codigo do Projeto","Codigo del Proyecto","Project Code","@!","","€€€€€€€€€€€€€€ ","","AF8",1,"þÀ","","S","","N","A","R","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJU","35","AJU_REVISA","C",4,0,"Versao","Version","Version","Versao do Projeto","Version del Proyecto","Project Version","@!","","€€€€€€€€€€€€€€ ","","",1,"þÀ","","","","N","A","R","","","","","","","","","","","N"})

aAdd( aSX3 ,{"AJV","01","AJV_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","System Branch","","","€€€€€€€€€€€€€€€","","",1," À","","","","N","V","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","02","AJV_ITEM"  ,"C",2,0,"Item","Item","Item","Item de Despesa","Item de Gasto","Expense Item","@!","","€€€€€€€€€€€€€€ ","","",1," À","","","","N","V","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","03","AJV_TIPOD" ,"C",6,0,"Tipo Despesa","Tipo Gasto","Expense Type","Tipo Despesa","Tipo Gasto","Expenses Type","@!","ExistCpo('SX5','FD'+M->AJV_TIPOD)","€€€€€€€€€€€€€€ ","","FD",1,"ƒ€","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","04","AJV_DESCRI","C",40,0,"Descricao","Descripcion","Description","Descricao","Descripcion","Description","@!","","€€€€€€€€€€€€€€ ","","",1," À","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","05","AJV_MOEDA" ,"N",2,0,"Moeda","Moneda","Currency","Moeda","Moneda","Currency","99","M->AJV_MOEDA>0.And.M->AJV_MOEDA <= MoedFin()","€€€€€€€€€€€€€€ ","1","",1," À","","S","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","06","AJV_SIMBMO","C",10,0,"Simb. Moeda","Simb. Moneda","Curr.Symbol","Simbolo da Moeda","Simbolo de la Moneda","Currency Symbol","@!","","€€€€€€€€€€€€€€ ","GetMv('MV_SIMB1')","",1," À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","07","AJV_VALOR" ,"N",12,2,"Valor","Valor","Amount","Valor da Despesa","Valor del Gasto","Expense Amount","@E 999,999,999.99","Vazio().Or.Positivo()","       €€€€€€€ ","","",1," À","","S","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","08","AJV_COMPUN","C",10,0,"Referencia","Referencia","Reference","Refercnia da Composicao","Referencia de Composicion","Arrengement Reference","@!","","€€€€€€€€€€€€€€€","","",1,"–À","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AJV","09","AJV_DMTT"  ,"N",12,2,"D.M.T. (T)","D.M.T. (T)","A.D.T. (T)","Distancia em Terra","Distancia Media em Terra","Distance from Land","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","10","AJV_DMT"   ,"N",12,2,"D.M.T.","D.M.T.","A.D.T","Distancia Media Transport","Distancia Media Transp.","Average Distance Transp.","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","11","AJV_DMTP"  ,"N",12,2,"D.M.T. (P)","D.M.T. (P)","A.D.T. (P)","Distancia Pavimentada","Distancia Pavimentada","Paved Distance","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","12","AJV_CUSTO" ,"N",12,2,"Custo","Costo","Cost","Custo Base do Transporte","Costo Base del Transporte","Base Cost of Transport","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","13","AJV_CONSUM","N",12,4,"Consumo","Consumo","Consumption","Consumo Transportado","Consumo Transportado","Consumption Transported","@E 9,999,999.9999","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","14","AJV_PROJET","C",10,0,"Projeto","Proyecto","Project","Codigo do Projeto","Codigo del Proyecto","Project Code","@!","","€€€€€€€€€€€€€€ ","","AF8",1,"þÀ","","S","","N","A","R","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AJV","15","AJV_REVISA","C",4,0,"Versao","Version","Version","Versao do Projeto","Version del Proyecto","Project Version","@!","","€€€€€€€€€€€€€€ ","","",1,"þÀ","","","","N","A","R","","","","","","","","","","","N"})

aAdd( aSX3 ,{"AJX","01","AJX_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€€",""                             ,""      ,1,"‚À","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","02","AJX_COMPUN","C",10,0,"Referencia"  ,"Referencia"  ,"Reference"   ,"Referencia da Composicao" ,"Referencia de Composicion","Arrangement Reference"    ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€€",""                             ,""      ,1,"–À","","" ,"" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","03","AJX_ITEM"  ,"C", 2,0,"Item"        ,"Item"        ,"Item"        ,"Item de Composicao"       ,"Item de Composicion"      ,"Arrangement Item"         ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"ƒ€","","" ,"" ,"N","V","" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","04","AJX_SUBCOM","C",10,0,"Referencia"  ,"Referencia"  ,"Reference"   ,"Referencia da Sub-Compos.","Referencia de Subcompos." ,"Subcomposit. Reference"   ,"@!"                  ,"AJXChkLoop(M->AJT_PROJET,M->AJT_REVISA,M->AJX_SUBCOM,M->AJX_COMPUN).And.Pma205CpyComp(M->AJT_PROJET,M->AJT_REVISA,M->AJT_SUBCOM)","€€€€€€€€€€€€€€ ",""                             ,"AEG001",1,"ƒ€","","S","" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","05","AJX_DESCRI","C",90,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao"                ,"Descripcion"              ,"Description"              ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","" ,"" ,"N","V","V","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","06","AJX_QUANT" ,"N",14,6,"Quantidade"  ,"Cantidad"    ,"Quantity"    ,"Quantidade Utilizada"     ,"Cantidad Utilizada"       ,"Used Quantity"            ,"@E 9,999,999.999999" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"›€","","S","" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","07","AJX_UM"    ,"C", 2,0,"Unidade Med.","Unidad Med." ,"Unit of Meas","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measurement"      ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"’À","","" ,"" ,"N","V","V","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJX","08","AJX_CUSTO" ,"N",12,2,"Custo"       ,"Costo"       ,"Cost"        ,"Custo Subcomposicao"      ,"Costo subcomposicion"     ,"Cost Subcomposition"      ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","" ,"" ,"N","V","V","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJX","09","AJX_CUSIT" ,"N",12,2,"Custo Item"  ,"Costo Item"  ,"Item Cost"   ,"Custo do Item"            ,"Costo del Item"           ,"Item Cost"                ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","S","" ,"N","V","V","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJX","10","AJX_PROJET","C",10,0,"Projeto"     ,"Proyecto"    ,"Project"     ,"Codigo do Projeto"        ,"Codigo del Proyecto"      ,"Project Code"             ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,"AF8"   ,1,"þÀ","","S","" ,"N","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJX","11","AJX_REVISA","C", 4,0,"Versao"      ,"Version"     ,"Version"     ,"Versao do Projeto"        ,"Version del Proyecto"     ,"Project Version"          ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"þÀ","","" ,"" ,"N","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})

aAdd( aSX3 ,{"AJY","01","AJY_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€€",""                             ,""      ,1,"€€","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","02","AJY_PROJET","C",10,0,"Projeto"     ,"Projeto"     ,"Projeto"     ,"Projeto"                  ,"Projeto"                  ,"Projeto"                  ,"@!"                  ,"NaoVazio()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,"AF8"   ,1,"þÀ","","S","" ,"N","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","N"})
aAdd( aSX3 ,{"AJY","03","AJY_REVISA","C", 4,0,"Versao"      ,"Version"     ,"Version"     ,"Versao do Projeto"        ,"Version de Proyecto"      ,"Project Version"          ,"@!"                  ,"NaoVazio()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,"AF8"   ,1,"þÀ","","S","" ,"N","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","N"})
aAdd( aSX3 ,{"AJY","04","AJY_INSUMO","C",15,0,"Codigo"      ,"Codigo"      ,"Product"     ,"Codigo do Insumo"         ,"Codigo del Insumo"        ,"Product Code"             ,"@!"                  ,"ExistChav('AJY')"                                                                                                                ,"€€€€€€€€€€€€€€°",""                             ,""      ,1,"‡€","","S","" ,"S","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","S"})
aAdd( aSX3 ,{"AJY","05","AJY_DESC"  ,"C",30,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Insumo"      ,"Descripcion del Insumo"   ,"Description of Product"   ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"—€","","S","" ,"S","A","R","" ,"texto()"   ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","06","AJY_TIPO"  ,"C", 2,0,"Tipo"        ,"Tipo"        ,"Type"        ,"Tipo de Produto (MP,PA,.)","Tipo de Producto (MP,PA,.","Type of Product"          ,"@!"                  ,"A010Tipo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,"02"    ,1,"‡€","","" ,"" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","07","AJY_UM"    ,"C", 2,0,"Unidade"     ,"Unidad"      ,"Measure Unit","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measure"          ,"@!"                  ,"ExistCpo('SAH')"                                                                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,"SAH"   ,1,"‡€","","" ,"" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","08","AJY_SEGUM" ,"C", 2,0,"Seg.Un.Medi.","2a. Unid.Med","2nd.U.Meas." ,"Segunda Unidade de Medida","Segunda Unidad de Medida" ,"2nd. Unit of Measure"     ,""                    ,"( Vazio() .Or. ExistCpo('SAH') ) .AND. PA204Cpy()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"SAH"   ,1,"”À","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","09","AJY_PRODUT","C",15,0,"Produto"     ,"Produto"     ,"Produto"     ,"Codigo Produto"           ,"Codigo Produto"           ,"Codigo Produto"           ,"@!"                  ,"( Vazio() .Or. ExistCpo('SB1') ) .AND. PA204Gatilho() .AND. PA204Cpy()"                                                          ,"€€€€€€€€€€€€€€ ",""                             ,"SB1"   ,0,"þÀ","","S","" ,"" ,"" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","Empty(M->AJY_RECURS)"                         ,"","","","N"})
aAdd( aSX3 ,{"AJY","10","AJY_RECURS","C",15,0,"Recurso"     ,"Recurso"     ,"Recurso"     ,"Codigo do Recurso"        ,"Codigo do Recurso"        ,"Codigo do Recurso"        ,"@!"                  ,"(Vazio() .Or. ExistCpo('AE8')) .AND. PA204Gatilho()"                                                                             ,"€€€€€€€€€€€€€€ ",""                             ,"AE8"   ,0,"þÀ","","S","" ,"" ,"" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","Empty(M->AJY_PRODUT)"                         ,"","","","N"})
aAdd( aSX3 ,{"AJY","11","AJY_PRIORI","C", 1,0,"Prioridade"  ,"Prioridade"  ,"Prioridade"  ,"Prioridade de alocacao"   ,"Prioridade de alocacao"   ,"Prioridade de alocacao"   ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"þÀ","","" ,"" ,"N","A","R","" ,""          ,"P=Principal;S=Secundario;I=Independente"                       ,"P=Principal;S=Secundaria;I=Independiente"                      ,"P=Primary;S=Secondary;I=Independent"                           ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJY","12","AJY_CONV"  ,"N", 5,2,"Fator Conv." ,"Factor Conv.","Conv. Factor","Fator de Conversao de UM" ,"Factor Conversion de UM"  ,"Convers.Factor Un.Measure","@E 99.99"            ,"Positivo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"žÀ","","" ,"" ,"N","" ,"" ,"" ,"Positivo()",""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","13","AJY_TIPCON","C", 1,0,"Tipo de Conv","Tipo de Conv","Type"        ,"Tipo de Conversao da UM"  ,"Tipo de Conversion UM"    ,"Type of UOM Conversion"   ,"@!"                  ,"Pertence('MD')"                                                                                                                  ,"€€€€€€€€€€€€€€ ","'M'"                          ,""      ,1,"–À","","" ,"S","N","" ,"" ,"" ,""          ,"M=Multiplicador;D=Divisor"                                     ,"M=Multiplicador;D=Divisor"                                     ,"M=Multiplier;D=Divisor"                                        ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","14","AJY_GRUPO" ,"C", 4,0,"Grupo"       ,"Grupo"       ,"Inven.Group" ,"Grupo de Estoque"         ,"Grupo de Stock"           ,"Inventory Group"          ,"@!"                  ,"Vazio() .Or. A010Grupo()"                                                                                                        ,"€€€€€€€€€€€€€€ ",""                             ,"SBM"   ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJY","15","AJY_BCOMPO","C", 6,0,"Banco Compos","Banco Compos","Compos.Bank" ,"Banco de Composicoes"     ,"Banco de Composiciones"   ,"Compositions Bank"        ,"@!"                  ,"Vazio() .Or. ExistCpo('AJW')"                                                                                                    ,"€€€€€€€€€€€€€€ ",""                             ,"AJW"   ,1,"“€","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJY","16","AJY_DATREF","D", 8,0,"DT Referenc.","Fch Referen.","Reference Dt","Data Referencia do Custo" ,"Fecha Referencia de Costo","Cost Reference Date"      ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ","ddatabase"                    ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJY","17","AJY_CUSTD" ,"N",12,2,"Custo Stand.","Costo Estand","Std.Cost"    ,"Custo Standard"           ,"Costo Estandar"           ,"Standard Cost"            ,"@E 999,999,999.99"   ,"Positivo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"žÀ","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_CUSTD' )"                      ,"","","","S"})
aAdd( aSX3 ,{"AJY","18","AJY_MCUSTD","C", 1,0,"Moeda C.Std" ,"Moneda C.Est","Std.Cost Cur","Moeda do Custo Standard"  ,"Moneda del Costo Estandar","Standard Cost Currency"   ,"@!"                  ,"Pertence('12345') .AND. !Empty( M->AJY_MCUSTD )"                                                                                 ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"‡€","","" ,"" ,"N","" ,"R","" ,""          ,"1=Moeda1;2=Moeda2;3=Moeda3;4=Moeda4;5=Moeda5"                  ,"1=Moneda1;2=Moneda2;3=Moneda3;4=Moneda4;5=Moneda5"             ,"1=Currency1;2=Currency2;3=Currency3;4=Currency4;5=Currency5"   ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJY","19","AJY_POTENC","N", 6,0,"Potencia(HP)","Potencia"    ,"Power"       ,"Potencia do Equipamento"  ,"Potencia de Equipos"      ,"Power of Equipment"       ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_POTENC' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","20","AJY_VIDAUT","N", 3,0,"Vida Util"   ,"Vida Util"   ,"UseFul Life" ,"Vida Util do Equipamento" ,"Vida Util de Equipos"     ,"Useful Life of Equipment" ,"@E 999"              ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_VIDAUT' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","21","AJY_HORANO","N", 6,0,"Horas/Ano"   ,"Horas /Ano"  ,"Hours /Year" ,"Hora/Ano de Trabalho"     ,"Horas/Ano de Trabajo"     ,"Hours/Year Working"       ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_HORANO' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","22","AJY_CALCTR","C", 1,0,"Calc.Transp.","Calc.Transp.","Calc.Transp.","Tipo de Calculo de Transp","Tipo de Calculo Transport","Type of Calculation Trans","@!"                  ,"Pertence('123')"                                                                                                                 ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"","M->AJY_GRORGA$'F*A'.AND.M->AJY_TPPARC$'12'"   ,"","","","N"})
aAdd( aSX3 ,{"AJY","23","AJY_AQUISI","N",12,2,"Vl.Aquisicao","Vl.Adquisic.","Vl.Acquisic.","Valor da Aquisicao Equip.","Valor Adquisicion Equipo" ,"Value Adquisicion Equipme","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_AQUISI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","24","AJY_RESIDU","N",12,2,"Vl.Residual" ,"Vl.Residual" ,"Vl.Residual" ,"Valor Residual Equipament","Valor Residual Equipo"    ,"Vl.Residual Equipo"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_RESIDU' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","25","AJY_DEPREC","N",12,2,"Depreciacao" ,"Depreciacion","Depreciation","Depreciacao e Juros Equip","Depreciacion e Interes Eq","Depreciation and interest","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_DEPREC' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","26","AJY_TXDEPR","N",12,5,"Tx. Deprec." ,"Tx. Deprec." ,"Tx. Deprec." ,"Taxa de Depreciacao"      ,"Taxa de Depreciacao"      ,"Taxa de Depreciacao"      ,"@E 999,999,999.99999","Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ","1"                            ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_TXDEPR' )"                     ,"","","","S"})
aAdd( aSX3 ,{"AJY","27","AJY_TPJUR" ,"C", 1,0,"Tipo de Juro","Tipo Interes","InterestType","Tipo de Juros"            ,"Tipo de Interes"          ,"Interest Type"            ,"@!"                  ,"Pertence('12')"                                                                                                                  ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"“€","","S","" ,"N","" ,"R","" ,""          ,"1=Composto;2=Simples"                                          ,"1=Compuesto;2=Simple"                                          ,"1=Compound;2=Simple"                                           ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJY","28","AJY_JUROS" ,"N",12,5,"Taxa de Juro","Tasa Interes","Rate Interes","Taxa de Juros do Equipam.","Taxa de Interes Equipo"   ,"Rata Interest Equipment"  ,"@E 999,999,999.99999","Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_JUROS' )"                      ,"","","","N"})
aAdd( aSX3 ,{"AJY","29","AJY_VLJURO","N",12,2,"Val. Juros"  ,"Val. Juros"  ,"Val. Juros"  ,"Valor dos Juros"          ,"Valor dos Juros"          ,"Valor dos Juros"          ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_VLJURO' )"                     ,"","","","S"})
aAdd( aSX3 ,{"AJY","30","AJY_MANUT" ,"N",12,2,"Manutencao"  ,"Mantenimient","Maintenance" ,"Manutencao do Equipamento","Mantenimiento Equipo"     ,"Maintenance Equipment"    ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_MANUT' )"                      ,"","","","N"})
aAdd( aSX3 ,{"AJY","31","AJY_COEFMA","N",12,2,"Coef.Manuten","Coef.Manten" ,"Coef.Mainten","Coeficiente Manutencao"   ,"Coeficiente Mantenimiento","Coefficient Maintenance"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ","IIf(INCLUI,1,AJY->AJY_COEFMA)",""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_COEFMA' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","32","AJY_VALCOM","N",12,2,"Vl.Combustiv","Vl.Combustib","Value Fuel"  ,"Valor do Combustivel"     ,"Valor del Combustible"    ,"Value of Fuel"            ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_VALCOM' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","33","AJY_COMBUS","N",12,2,"Coef.Combust","Coef.Combust","Coef.Fuel"   ,"Coeficiente Combustivel"  ,"Coeficiente Combustible"  ,"Coefficient Fuel"         ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_COMBUS' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","34","AJY_MATERI","N",12,2,"Material"    ,"Material"    ,"Material"    ,"Material do Equipamento"  ,"Material Equipo"          ,"Material Equipment"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_MATERI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","35","AJY_MDO"   ,"N",12,2,"Mao de Obra" ,"Mano de Obra","Labor"       ,"Mao de Obra Equipamento"  ,"Mano de Obra Equipo"      ,"Labor of Equipment"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_MDO' )"                        ,"","","","N"})
aAdd( aSX3 ,{"AJY","36","AJY_GRORGA","C", 1,0,"Grupo Orgao" ,"Grupo Organ" ,"Group Part"  ,"Grupo Orgao Licitador"    ,"Grupo Organ Licitador"    ,"Group Part Tenderer"      ,"@!"                  ,"Vazio() .OR. ExistCpo('SX5','I1' + M->AJY_GRORGA)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I1"    ,1,"“€","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","N"})
aAdd( aSX3 ,{"AJY","37","AJY_CUSTIM","N",12,2,"Custo Improd","Costo Improd","Cost Unprodu","Valor Custo Improdutivo"  ,"Valor Costo Improductivo" ,"Value Unproductive Cost"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_CUSTIM' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","38","AJY_TPCUSD","C", 6,0,"Tp Custo Dir","Tp Costo Dir","Tp Cost Dir" ,"Tipo do Custo Direto"     ,"Tipo de Costo Directo"    ,"Type of Direct Cost"      ,"@!"                  ,"Vazio() .Or. ExistCpo('SX5','I4' + M->AJY_TPCUSD)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I4"    ,1,"š€","","" ,"" ,"N","" ,"R","S",""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_TPCUSD' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","39","AJY_TPCUSI","C", 6,0,"Tp Custo Ind","Tp Costo Ind","Tp Cost Indi","Tipo do Custo Indireto"   ,"Tipo de Costo Indirecto"  ,"Type of Indirect Cost"    ,"@!"                  ,"Vazio() .Or. ExistCpo('SX5','I3' + M->AJY_TPCUSI)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I3"    ,1,"š€","","" ,"" ,"N","" ,"R","S",""          ,""                                                              ,""                                                              ,""                                                              ,"","PA204Vld( 'AJY_TPCUSI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJY","40","AJY_TPPARC","C", 1,0,"Tipo Custo"  ,"Tipo Custo"  ,"Tipo Custo"  ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","" ,"" ,"N","" ,"" ,"" ,""          ,"1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","","M->AJY_GRORGA=='A'"                           ,"","","","N"})


aAdd( aSX3 ,{"AJZ","01","AJZ_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€€",""                             ,""      ,1,"€€","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","02","AJZ_INSUMO","C",15,0,"Codigo"      ,"Codigo"      ,"Product"     ,"Codigo do Insumo"         ,"Codigo del Insumo"        ,"Product Code"             ,"@!"                  ,"ExistChav('AJZ')"                                                                                                                ,"€€€€€€€€€€€€€€°",""                             ,""      ,1,"‡€","","S","" ,"S","A","R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","S"})
aAdd( aSX3 ,{"AJZ","03","AJZ_DESC"  ,"C",30,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Insumo"      ,"Descripcion del Insumo"   ,"Description of Product"   ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"—€","","S","" ,"S","A","R","" ,"texto()"   ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","04","AJZ_TIPO"  ,"C", 2,0,"Tipo"        ,"Tipo"        ,"Type"        ,"Tipo de Produto (MP,PA,.)","Tipo de Producto (MP,PA,.","Type of Product"          ,"@!"                  ,"A010Tipo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,"02"    ,1,"‡€","","" ,"" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","05","AJZ_UM"    ,"C", 2,0,"Unidade"     ,"Unidad"      ,"Measure Unit","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measure"          ,"@!"                  ,"ExistCpo('SAH')"                                                                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,"SAH"   ,1,"‡€","","" ,"" ,"S","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","06","AJZ_SEGUM" ,"C", 2,0,"Seg.Un.Medi.","2a. Unid.Med","2nd.U.Meas." ,"Segunda Unidade de Medida","Segunda Unidad de Medida" ,"2nd. Unit of Measure"     ,""                    ,"Vazio() .Or. ExistCpo('SAH')"                                                                                                    ,"€€€€€€€€€€€€€€ ",""                             ,"SAH"   ,1,"”À","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","07","AJZ_PRODUT","C",15,0,"Produto"     ,"Produto"     ,"Produto"     ,"Codigo Produto"           ,"Codigo Produto"           ,"Codigo Produto"           ,"@!"                  ,"(Vazio() .Or. ExistCpo('SB1')) .AND. PA016Gatilho()"                                                                             ,"€€€€€€€€€€€€€€ ",""                             ,"SB1"   ,0,"þÀ","","S","" ,"" ,"" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","Empty(M->AJZ_RECURS) .And. M->AJZ_GRORGA=='A'","","","","N"})
aAdd( aSX3 ,{"AJZ","08","AJZ_RECURS","C",15,0,"Recurso"     ,"Recurso"     ,"Recurso"     ,"Codigo do Recurso"        ,"Codigo do Recurso"        ,"Codigo do Recurso"        ,"@!"                  ,"(Vazio() .Or. ExistCpo('AE8')) .AND. PA016Gatilho()"                                                                             ,"€€€€€€€€€€€€€€ ",""                             ,"AE8"   ,0,"þÀ","","S","" ,"" ,"" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","Empty(M->AJZ_PRODUT) .And. M->AJZ_GRORGA=='A'","","","","N"})
aAdd( aSX3 ,{"AJZ","09","AJZ_PRIORI","C", 1,0,"Prioridade"  ,"Prioridade"  ,"Prioridade"  ,"Prioridade de alocacao"   ,"Prioridade de alocacao"   ,"Prioridade de alocacao"   ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"þÀ","","" ,"" ,"N","A","R","" ,""          ,"P=Principal;S=Secundario;I=Independente"                       ,"P=Principal;S=Secundaria;I=Independiente"                      ,"P=Primary;S=Secondary;I=Independent"                           ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJZ","10","AJZ_CONV"  ,"N", 5,2,"Fator Conv." ,"Factor Conv.","Conv. Factor","Fator de Conversao de UM" ,"Factor Conversion de UM"  ,"Convers.Factor Un.Measure","@E 99.99"            ,"Positivo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"žÀ","","" ,"" ,"N","" ,"" ,"" ,"Positivo()",""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","11","AJZ_TIPCON","C", 1,0,"Tipo de Conv","Tipo de Conv","Type"        ,"Tipo de Conversao da UM"  ,"Tipo de Conversion UM"    ,"Type of UOM Conversion"   ,"@!"                  ,"Pertence('MD')"                                                                                                                  ,"€€€€€€€€€€€€€€ ","'M'"                          ,""      ,1,"–À","","" ,"S","N","" ,"" ,"" ,""          ,"M=Multiplicador;D=Divisor"                                     ,"M=Multiplicador;D=Divisor"                                     ,"M=Multiplier;D=Divisor"                                        ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","12","AJZ_GRUPO" ,"C", 4,0,"Grupo"       ,"Grupo"       ,"Inven.Group" ,"Grupo de Estoque"         ,"Grupo de Stock"           ,"Inventory Group"          ,"@!"                  ,"Vazio() .Or. A010Grupo()"                                                                                                        ,"€€€€€€€€€€€€€€ ",""                             ,"SBM"   ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJZ","13","AJZ_BCOMPO","C", 6,0,"Banco Compos","Banco Compos","Compos.Bank" ,"Banco de Composicoes"     ,"Banco de Composiciones"   ,"Compositions Bank"        ,"@!"                  ,"ExistCpo('AJW')"                                                                                                                 ,"€€€€€€€€€€€€€€ ",""                             ,"AJW"   ,1,"“€","","" ,"" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJZ","14","AJZ_DATREF","D", 8,0,"DT Referenc.","Fch Referen.","Reference Dt","Data Referencia do Custo" ,"Fecha Referencia de Costo","Cost Reference Date"      ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ","ddatabase"                    ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJZ","15","AJZ_CUSTD" ,"N",12,2,"Custo Stand.","Costo Estand","Std.Cost"    ,"Custo Standard"           ,"Costo Estandar"           ,"Standard Cost"            ,"@E 999,999,999.99"   ,"Positivo()"                                                                                                                      ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"žÀ","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_CUSTD' )"                      ,"","","","S"})
aAdd( aSX3 ,{"AJZ","16","AJZ_MCUSTD","C", 1,0,"Moeda C.Std" ,"Moneda C.Est","Std.Cost Cur","Moeda do Custo Standard"  ,"Moneda del Costo Estandar","Standard Cost Currency"   ,"@!"                  ,"Pertence('12345')"                                                                                                               ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"†À","","" ,"" ,"N","" ,"R","" ,""          ,"1=Moeda1;2=Moeda2;3=Moeda3;4=Moeda4;5=Moeda5"                  ,"1=Moneda1;2=Moneda2;3=Moneda3;4=Moneda4;5=Moneda5"             ,"1=Currency1;2=Currency2;3=Currency3;4=Currency4;5=Currency5"   ,"",""                                             ,"","","","S"})
aAdd( aSX3 ,{"AJZ","17","AJZ_POTENC","N", 6,0,"Potencia(HP)","Potencia"    ,"Power"       ,"Potencia do Equipamento"  ,"Potencia de Equipos"      ,"Power of Equipment"       ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_POTENC' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","18","AJZ_VIDAUT","N", 3,0,"Vida Util"   ,"Vida Util"   ,"UseFul Life" ,"Vida Util do Equipamento" ,"Vida Util de Equipos"     ,"Useful Life of Equipment" ,"@E 999"              ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_VIDAUT' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","19","AJZ_HORANO","N", 6,0,"Horas/Ano"   ,"Horas /Ano"  ,"Hours /Year" ,"Hora/Ano de Trabalho"     ,"Horas/Ano de Trabajo"     ,"Hours/Year Working"       ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_HORANO' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","20","AJZ_CALCTR","C", 1,0,"Calc.Transp.","Calc.Transp.","Calc.Transp.","Tipo de Calculo de Transp","Tipo de Calculo Transport","Type of Calculation Trans","@!"                  ,"Pertence('123')"                                                                                                                 ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"1=Unitario;2=Por Producao(Proprio/HR);3=Terceiros/M3"          ,"","M->AJZ_GRORGA$'F*A'.AND.M->AJZ_TPPARC$'12'"   ,"","","","N"})
aAdd( aSX3 ,{"AJZ","21","AJZ_AQUISI","N",12,2,"Vl.Aquisicao","Vl.Adquisic.","Vl.Acquisic.","Valor da Aquisicao Equip.","Valor Adquisicion Equipo" ,"Value Adquisicion Equipme","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_AQUISI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","22","AJZ_RESIDU","N",12,2,"Vl.Residual" ,"Vl.Residual" ,"Vl.Residual" ,"Valor Residual Equipament","Valor Residual Equipo"    ,"Vl.Residual Equipo"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_RESIDU' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","23","AJZ_DEPREC","N",12,2,"Depreciacao" ,"Depreciacion","Depreciation","Depreciacao e Juros Equip","Depreciacion e Interes Eq","Depreciation and interest","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_DEPREC' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","24","AJZ_TXDEPR","N",12,5,"Tx. Deprec." ,"Tx. Deprec." ,"Tx. Deprec." ,"Taxa de Depreciacao"      ,"Taxa de Depreciacao"      ,"Taxa de Depreciacao"      ,"@E 999,999,999.99999","Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ","1"                            ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_TXDEPR' )"                     ,"","","","S"})
aAdd( aSX3 ,{"AJZ","25","AJZ_TPJUR" ,"C", 1,0,"Tipo de Juro","Tipo Interes","InterestType","Tipo de Juros"            ,"Tipo de Interes"          ,"Interest Type"            ,"@!"                  ,"Pertence('12')"                                                                                                                  ,"€€€€€€€€€€€€€€ ","'1'"                          ,""      ,1,"“€","","S","" ,"N","" ,"R","" ,""          ,"1=Composto;2=Simples"                                          ,"1=Compuesto;2=Simple"                                          ,"1=Compound;2=Simple"                                           ,"",""                                             ,"","","","N"})
aAdd( aSX3 ,{"AJZ","26","AJZ_JUROS" ,"N",12,5,"Taxa de Juro","Tasa Interes","Rate Interes","Taxa de Juros do Equipam.","Taxa de Interes Equipo"   ,"Rata Interest Equipment"  ,"@E 999,999,999.99999","Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_JUROS' )"                      ,"","","","N"})
aAdd( aSX3 ,{"AJZ","27","AJZ_VLJURO","N",12,2,"Val. Juros"  ,"Val. Juros"  ,"Val. Juros"  ,"Valor dos Juros"          ,"Valor dos Juros"          ,"Valor dos Juros"          ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_VLJURO' )"                     ,"","","","S"})
aAdd( aSX3 ,{"AJZ","28","AJZ_MANUT" ,"N",12,2,"Manutencao"  ,"Mantenimient","Maintenance" ,"Manutencao do Equipamento","Mantenimiento Equipo"     ,"Maintenance Equipment"    ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_MANUT' )"                      ,"","","","N"})
aAdd( aSX3 ,{"AJZ","29","AJZ_COEFMA","N",12,2,"Coef.Manuten","Coef.Manten" ,"Coef.Mainten","Coeficiente Manutencao"   ,"Coeficiente Mantenimiento","Coefficient Maintenance"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ","IIf(INCLUI,1,AJZ->AJZ_COEFMA)",""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_COEFMA' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","30","AJZ_VALCOM","N",12,2,"Vl.Combustiv","Vl.Combustib","Value Fuel"  ,"Valor do Combustivel"     ,"Valor del Combustible"    ,"Value of Fuel"            ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_VALCOM' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","31","AJZ_COMBUS","N",12,2,"Coef.Combust","Coef.Combust","Coef.Fuel"   ,"Coeficiente Combustivel"  ,"Coeficiente Combustible"  ,"Coefficient Fuel"         ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"" ,"" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_COMBUS' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","32","AJZ_MATERI","N",12,2,"Material"    ,"Material"    ,"Material"    ,"Material do Equipamento"  ,"Material Equipo"          ,"Material Equipment"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_MATERI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","33","AJZ_MDO"   ,"N",12,2,"Mao de Obra" ,"Mano de Obra","Labor"       ,"Mao de Obra Equipamento"  ,"Mano de Obra Equipo"      ,"Labor of Equipment"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"š€","","S","" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_MDO' )"                        ,"","","","N"})
aAdd( aSX3 ,{"AJZ","34","AJZ_GRORGA","C", 1,0,"Grupo Orgao" ,"Grupo Organ" ,"Group Part"  ,"Grupo Orgao Licitador"    ,"Grupo Organ Licitador"    ,"Group Part Tenderer"      ,"@!"                  ,"Vazio() .OR. ExistCpo('SX5','I1' + M->AJZ_GRORGA)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I1"    ,1,"“€","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","INCLUI"                                       ,"","","","N"})
aAdd( aSX3 ,{"AJZ","35","AJZ_CUSTIM","N",12,2,"Custo Improd","Costo Improd","Cost Unprodu","Valor Custo Improdutivo"  ,"Valor Costo Improductivo" ,"Value Unproductive Cost"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","" ,"" ,"N","" ,"R","" ,""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_CUSTIM' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","36","AJZ_TPCUSD","C", 6,0,"Tp Custo Dir","Tp Costo Dir","Tp Cost Dir" ,"Tipo do Custo Direto"     ,"Tipo de Costo Directo"    ,"Type of Direct Cost"      ,"@!"                  ,"Vazio() .Or. ExistCpo('SX5','I4' + M->AJZ_TPCUSD)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I4"    ,1,"š€","","" ,"" ,"N","" ,"R","S",""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_TPCUSD' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","37","AJZ_TPCUSI","C", 6,0,"Tp Custo Ind","Tp Costo Ind","Tp Cost Indi","Tipo do Custo Indireto"   ,"Tipo de Costo Indirecto"  ,"Type of Indirect Cost"    ,"@!"                  ,"Vazio() .Or. ExistCpo('SX5','I3' + M->AJZ_TPCUSI)"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,"I3"    ,1,"š€","","" ,"" ,"N","" ,"R","S",""          ,""                                                              ,""                                                              ,""                                                              ,"","PA016Vld( 'AJZ_TPCUSI' )"                     ,"","","","N"})
aAdd( aSX3 ,{"AJZ","38","AJZ_TPPARC","C", 1,0,"Tipo Custo"  ,"Tipo Custo"  ,"Tipo Custo"  ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"@!"                  ,""                                                                                                                                ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1,"‚À","","" ,"" ,"N","" ,"" ,"" ,""          ,"1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","1=Parcelas Calculadas;2=Parcelas não Calculadas;3=Não Calcular","","M->AJZ_GRORGA=='A'"                           ,"","","","N"})


// AEK - Estrutura de Insumo
aAdd( aSX3 ,{"AEK","01","AEK_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                   ,"€€€€€€€€€€€€€€€","",""      ,1,"€€","","" ,"","N","" ,"" ,"",""       ,""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})
aAdd( aSX3 ,{"AEK","02","AEK_INSUMO","C",15,0,"Codigo"      ,"Codigo"      ,"Product"     ,"Codigo do Insumo"         ,"Codigo del Insumo"        ,"Product Code"             ,"@!"                  ,"ExistChav('AJZ')"                   ,"€€€€€€€€€€€€€€°","",""      ,1,"‡€","","S","","S","A","R","",""       ,""                                     ,""                                     ,""                                     ,"","INCLUI"               ,"","","","S"})
aAdd( aSX3 ,{"AEK","03","AEK_ITEM"  ,"C", 2,0,"Item"        ,"Item"        ,"Item"        ,"Item do Insumo"           ,"Item do Insumo"           ,"Item do Insumo"           ,"@!"                  ,""                                   ,"€€€€€€€€€€€€€€°","",""      ,1,"‡€","","S","","S","A","R","",""       ,""                                     ,""                                     ,""                                     ,"","INCLUI"               ,"","","","S"})
aAdd( aSX3 ,{"AEK","04","AEK_TPPARC","C",01,0,"Parcela"     ,"Parcela"     ,"Parcela"     ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"Tipo de Custo Parcela"    ,"@!"                  ,""                                   ,"€€€€€€€€€€€€€€ ","",""      ,1,"‚À","","" ,"","N","" ,"" ,"",""       ,"H=Mão de Obra;M=Material;N=Manutenção","H=Mão de Obra;M=Material;N=Manutenção","H=Mão de Obra;M=Material;N=Manutenção","",""                     ,"","","","N"})
aAdd( aSX3 ,{"AEK","05","AEK_SUBCOD","C",15,0,"Insumo"      ,"Insumo"      ,"Product"     ,"Codigo do Insumo"         ,"Codigo del Insumo"        ,"Product Code"             ,"@!"                  ,"ExistCpo('AJZ') .AND. PA016VldCod()","€€€€€€€€€€€€€€°","","AJZ001",1,"‡€","","S","","S","A","R","",""       ,""                                     ,""                                     ,""                                     ,"","!empty(M->AEK_TPPARC)","","","","S"})
aAdd( aSX3 ,{"AEK","06","AEK_DESCRI","C",30,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Insumo"      ,"Descripcion del Insumo"   ,"Description of Product"   ,"@!"                  ,""                                   ,"€€€€€€€€€€€€€€ ","",""      ,1,"—€","","S","","S","A","R","","texto()",""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})
aAdd( aSX3 ,{"AEK","07","AEK_UM"    ,"C", 2,0,"Unidade"     ,"Unidad"      ,"Measure Unit","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measure"          ,"@!"                  ,""                                   ,"€€€€€€€€€€€€€€ ","","SAH"   ,1,"‡€","","" ,"","S","" ,"" ,"",""       ,""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})
aAdd( aSX3 ,{"AEK","08","AEK_QUANT" ,"N",14,6,"Quantidade"  ,"Quantidad"   ,"Quantity"    ,"Quantidade a ser utilizad","Quantidade a ser utilizad","Quantidade a ser utilizad","@E 9,999,999.999999" ,"Positivo() .AND. PMS016Col()"       ,"€€€€€€€€€€€€€€ ","",""      ,1,"žÀ","","S","","N","" ,"" ,"",""       ,""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})
aAdd( aSX3 ,{"AEK","09","AEK_UNITAR","N",12,2,"Custo Unitar","Costo Unitar","Unt.Item"    ,"Custo Unitario"           ,"Costo Unitario"           ,"Unit Cost"                ,"@E 9,999,999,999.99" ,"Positivo()"                         ,"€€€€€€€€€€€€€€ ","",""      ,1,"žÀ","","" ,"","N","" ,"" ,"",""       ,""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})
aAdd( aSX3 ,{"AEK","10","AEK_CSTITE","N",12,2,"Custo Item"  ,"Costo Item"  ,"Std.Item"    ,"Custo Item"               ,"Costo Item"               ,"Item Cost"                ,"@E 9,999,999,999.99" ,"Positivo()"                         ,"€€€€€€€€€€€€€€ ","",""      ,1,"žÀ","","" ,"","N","" ,"" ,"",""       ,""                                     ,""                                     ,""                                     ,"",""                     ,"","","","S"})

// AEH - Insumos da Composicao
aAdd( aSX3 ,{"AEH","01","AEH_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,""                     ,""                                                                          ,"€€€€€€€€€€€€€€€",""                                                                                                     ,""      ,1,"‚€","","" ,"","N","" ,"" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","02","AEH_COMPUN","C",10,0,"Referencia"  ,"Referencia"  ,"Reference"   ,"Codigo de Referencia"     ,"Codigo de Referencia"     ,"Reference Code"           ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€€",""                                                                                                     ,""      ,1,"–À","","" ,"","N","" ,"" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","03","AEH_ITEM"  ,"C", 2,0,"Item"        ,"Item"        ,"Item"        ,"Item da Composicao"       ,"Item de la Composicion"   ,"Arrangement Item"         ,""                     ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"‚€","","" ,"","S","V","" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","04","AEH_INSUMO","C",15,0,"Insumo"      ,"Insumo"      ,"Input"       ,"Insumo"                   ,"Insumo"                   ,"Input"                    ,"@!"                   ,"ExistCpo('AJZ')"                                                           ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,"AJZ001",1,"‚€","","S","","S","" ,"" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","05","AEH_TIPO"  ,"C", 2,0,"Tipo"        ,"Tipo"        ,"Type"        ,"Tipo de Produto"          ,"Tipo de Producto"         ,"Product Type"             ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"‚À","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","06","AEH_DESCRI","C",30,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao"                ,"Descripcion"              ,"Description"              ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"’À","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","07","AEH_UM"    ,"C", 2,0,"Unidade"     ,"Unidad"      ,"M.U."        ,"Unidade de Medida"        ,"Unidad de Medida"         ,"Measurement Unit"         ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"‚À","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","08","AEH_QUANT" ,"N",14,6,"Quantidade"  ,"Cantidad"    ,"Quantity"    ,"Quantidade"               ,"Cantidad"                 ,"Quantity"                 ,"@E 9,999,999.999999"  ,"(Vazio().Or.Positivo()) .And. A015SegUm()"                                 ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","S","","N","" ,"" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","09","AEH_SIMBCS","C",10,0,"Moeda C.Std.","Moned.C.Est.","St.Cost Curr","Simbolo da Moeda C.Std."  ,"Simbolo de Moneda C.Estd.","St.Cost Currency Symbol"  ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"’À","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","10","AEH_CUSTD" ,"N",12,2,"Custo Stand.","Costo Estand","Stand.Cost"  ,"Custo Estandar"           ,"Costo Estandar"           ,"Standard Cost"            ,"@E 999,999,999.99"    ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"šÀ","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","11","AEH_SEGUM" ,"C", 2,0,"Seg.Uni.Med.","Seg.Uni.Med.","2nd M.U."    ,"Segunda Unidade de Medida","Segunda Unidad de Medida" ,"2nd M.U."                 ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,"SAH"   ,1,"‚À","","" ,"","N","V","V","","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","12","AEH_QTSEGU","N",12,4,"Qt.Seg.UM"   ,"Ctd.Seg.UM"  ,"2nd MU.Qtt." ,"Quantidade na Seg. UM"    ,"Cantidad en la Seg. UM"   ,"2nd MU Quantity"          ,"@E 9,999,999.9999"    ,"Vazio().Or.Positivo()"                                                     ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"šÀ","","" ,"","S","" ,"" ,"","","","","","",""      ,"","","","S"})
aAdd( aSX3 ,{"AEH","13","AEH_CSTITM","N",12,2,"Custo Item"  ,"Costo Item"  ,"Item cost"   ,"Cst. Tot. Item Composicao","Cst. Tot. Item composic." ,"Composition Item tot.cost","@E 999,999,999.99"    ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"ž€","","" ,"","S","V","V","","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","14","AEH_HRIMPR","N",12,8,"Improdutivas","Improductivo","Unproductive","Horas Improdutivas"       ,"Horas improductivas"      ,"Unproductive hours"       ,"@E 999.99999999"      ,"(Vazio() .Or. Positivo()) .and. PmaVldFldHr( 'AEH_INSUMO', M->AEH_HRIMPR )","€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","S","","N","" ,"" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","15","AEH_HRPROD","N",12,8,"Produtivas"  ,"Productivo"  ,"Productive"  ,"Horas Produtivas"         ,"Horas productivas"        ,"Productive hours"         ,"@E 999.99999999"      ,"(Vazio() .Or. Positivo()) .and. PmaVldFldHr( 'AEH_INSUMO', M->AEH_HRPROD )","€€€€€€€€€€€€€€ ","1"                                                                                                    ,""      ,1,"š€","","S","","N","" ,"" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","16","AEH_CUSIMP","N",12,2,"Custo Improd","Costo Improd","Cost Unprodu","Valor Custo Improdutivo"  ,"Valor Costo Improductivo" ,"Value Unproductive Cost"  ,"@E 9,999,999,999.99"  ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AEH->AEH_INSUMO,'AJZ_CUSTIM'),0)"                        ,""      ,1,"‚À","","" ,"","N","V","V","","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","17","AEH_CUSPRD","N",12,2,"Custo Produt","Costo Produc","Product Cost","Valor Custo Produtivo"    ,"Valor Costo productivo"   ,"Value Productive Cost"    ,"@E 9,999,999,999.99"  ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AEH->AEH_INSUMO,'AJZ_CUSTD' ),0)"                        ,""      ,1,"‚À","","" ,"","N","V","V","","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","18","AEH_CODIGO","C", 6,0,"Equipe"      ,"Time"        ,"Team"        ,"Codigo da Equipe"         ,"Codigo del Time"          ,"Team Code"                ,"@!"                   ,"ExistCpo('LA8')"                                                           ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,"LA8"   ,1,"’€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","19","AEH_GRORGA","C", 1,0,"Grupo Orgao" ,"Grupo Organ" ,"Group Part"  ,"Grupo Orgao Licitador"    ,"Grupo Organ Licitador"    ,"Group Part Tenderer"      ,"@!"                   ,""                                                                          ,"€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AEH->AEH_INSUMO,'AJZ_GRORGA'),'')"                       ,""      ,1,"‚À","","" ,"","N","V","R","","","","","","","INCLUI","","","","N"})
aAdd( aSX3 ,{"AEH","20","AEH_PRODUC","N",15,2,"Prod.Nominal","Prod.Nominal","Nominal Prod","Producao Nominal do Equip","Prod.Nominal del Equipo"  ,"Prod.Nominal Equipment"   ,"@E 999,999,999,999.99","Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","S","","N","" ,"" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","21","AEH_DMT"   ,"N",12,2,"D.M.T."      ,"D.M.T."      ,"A.D.T"       ,"Distancia Media Transport","Distancia Media Transp."  ,"Average Distance Transp." ,"@E 9,999,999,999.99"  ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"‚À","","S","","N","" ,"" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","22","AEH_DMTX"  ,"N",12,2,"DMT Caminhao","MDT Camion"  ,"ADS Truck"   ,"DMT do caminhao"          ,"Media Distancia Camion"   ,"Mean distance Truck"      ,"@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"šÀ","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","23","AEH_CAPM3" ,"N",12,2,"Cap. M3"     ,"M3 Capacidad","M3 Camion"   ,"Capacidade M3 do caminhao","Capacid M3 Camion"        ,"Cubic Meter Capacity"     ,"@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"šÀ","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","24","AEH_VELO"  ,"N",12,2,"Velocidade"  ,"Velocidad"   ,"Speed"       ,"Velocidade do caminhao"   ,"Velocidad del Camion"     ,"Speed of the truck"       ,"@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","25","AEH_TCDM"  ,"N",12,2,"TCDM"        ,"TCDM"        ,"TLDM"        ,"Transp/Carga/Desc/Manobra","Transp/Carga/Desc/Maniobr","Transp/Load/Downlod/Maneu","@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","26","AEH_TPERC" ,"N", 9,2,"Tp. Percurso","Tipo percurs","Type Journey","Tempo de Percurso"        ,"Tipo de Percurso"         ,"Type of Journey"          ,"@E 999,999.99"        ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","27","AEH_TPTOT" ,"N",12,2,"Tp. Total"   ,"Tempo Total" ,"Total Time"  ,"Tempo Total"              ,"Tempo Total"              ,"Total Time"               ,"@E 999,999.99"        ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","28","AEH_PHM3"  ,"N",12,2,"PH M3/KM"    ,"PH M3/KM"    ,"PT M3/KM"    ,"Prod. Hora por M3/Km"     ,"Prod. Hora por M3/Km"     ,"Production Time for M3/Km","@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"šÀ","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","29","AEH_MT"    ,"N",12,2,"Momento Tran","Momento Tran","Time Transp.","Momento do Transporte"    ,"Tiempo de Transporte"     ,"Tempo de Transporte"      ,"@E 999,999,999.99"    ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ",""                                                                                                     ,""      ,1,"š€","","" ,"","N","V","" ,"","","","","","",""      ,"","","","N"})
aAdd( aSX3 ,{"AEH","30","AEH_EMPOLA","N", 9,2,"Empolamento" ,"Stilted"     ,"Rate Stilted","Taxa de Empolamento"      ,"Taxa de Stilted"          ,"Rate of Stilted"          ,"@E 999,999.99"        ,"Vazio() .Or. Positivo()"                                                   ,"€€€€€€€€€€€€€€ ","GetMV('MV_TXEMPOL')"                                                                                  ,""      ,1,"šÀ","","" ,"","" ,"" ,"" ,"","","","","","",""      ,"","","","N"})

// AEG - Composicao Auxiliar
aAdd( aSX3 ,{"AEG","01","AEG_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","System Branch","@!","","€€€€€€€€€€€€€€€","","",1,"‚À","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","02","AEG_COMPUN","C",10,0,"Referencia","Referencia","Reference","Codigo de Referencia","Codigo de Referencia","Reference Code","@!","ExistChav('AEG')","€€€€€€€€€€€€€€ ","","",1,"“€","","","","S","A","R","","","","","","","INCLUI","","","","S"})
aAdd( aSX3 ,{"AEG","03","AEG_DESCRI","C",90,0,"Descricao","Descripcion","Description","Descricao","Descripcion","Description","@!","","€€€€€€€€€€€€€€ ","","",1,"“€","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","04","AEG_GRPCOM","C",5,0,"Grupo","Grupo","Group","Grupo de Tarefas","Grupo de Tareas","Task Group","@!","ExistCpo('AE5')","€€€€€€€€€€€€€€ ","","AE5",1,"’À","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","05","AEG_UM"    ,"C",2,0,"Unidade Med.","Unidad Medid","Unit of Meas","Unidade de Medida","Unidad de Medida","Unit of Measurement","@!","ExistCpo('SAH')","€€€€€€€€€€€€€€ ","","SAH",1,"“€","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","06","AEG_USO"   ,"C",1,0,"Utilizacao","Utilizacion","Use","Utilizacao","Utilizacion","Use","","Pertence('123')","€€€€€€€€€€€€€€ ","'1'","",1,"ƒ€","","","","N","","","","","1=Orcamento/Projeto;2=Orcamento;3=Inativo","1=Presupuesto/Proyecto;2=Presupuesto;3=Inactivo","1=Budget/Project;2=Budget;3=Inactive","","","","","","S"})
aAdd( aSX3 ,{"AEG","07","AEG_ULTATU","D",8,0,"Ult.Atualiz.","Ult.Actual.","Last Update","Ultima Atualizacao","Ultima Actualizacion","Last Updating","","","€€€€€€€€€€€€€€ ","","",1,"‚À","","","","S","V","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","08","AEG_PRIORI","N",5,0,"Prioridade","Prioridad","Priority","Prioridade da Composicao","Prioridad de Composicion","Comp.Priority","@E 99999","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","500","",1,"žÀ","","","","","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEG","09","AEG_PRODUC","N",12,4,"Prod.Equipes","Produc.Times","Produc.Equip","Producao das Equipes","Produccion de los times","Production Teams","@! 99,999,999.9999","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","T","N","","","","","","","","","M->AEG_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AEG","10","AEG_QTDEQP","N",2,0,"Qtd.Equipes","Cantid.Times","Quant.Teams","Quantidade de Equipes","Cantidad de Times","Number of Teams","@E 99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","T","N","","","","","","","","","M->AEG_TIPO == '2'","","","1","N"})
aAdd( aSX3 ,{"AEG","11","AEG_PRODUN","N",12,4,"Por Equipe","Por Time","For Team","Producao por Equipe","Produccion por Time","Production for Team","@! 99,999,999.9999","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","","N","","","","","","","","","M->AEG_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AEG","12","AEG_TIPO"  ,"C",1,0,"Tipo","Tipo","Type","Tipo da Composicao","Tipo de Composicion","Type of Composition","@!","Pertence('12')","€€€€€€€€€€€€€€ ","'1'","",1,"š€","","S","T","S","","","","","1=Unitaria;2=Producao Equipe","","","","","","","","N"})
aAdd( aSX3 ,{"AEG","13","AEG_BCOMPO","C",6,0,"Banco Compos","Banco Compos","Bank of Comp","Banco de Composicoes","Banco Composicion","Bank of Composition","@!","Vazio().Or.ExistCpo('AJW')","€€€€€€€€€€€€€€ ","","AJW",1,"’€","","","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEG","14","AEG_CUSTO" ,"N",14,2,"Unit. Trunc.","Costo Unitar","Unit Cost","Custo Unitario Truncado","Costo Unitario Truncado","Unit Cost Truncated","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEG","15","AEG_CODIGO","C",6,0,"Equipe","Time","Staff","Codigo da Equipe","Codigo Time","Staff Code","@!","ExistCpo('LA8')","€€€€€€€€€€€€€€ ","","LA8",1,"’€","","S","T","N","","","","","","","","","M->AEG_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AEG","16","AEG_CUSTO1","N",14,2,"Unit. Arred.","Unit.Redond.","Unit.Rounded","Custo Unitario Arredonda","Costo unitario redondeado","Unit Cost Rounded","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEG","17","AEG_TPPRDE","C",1,0,"Cons.Produc.","Cons.Produc.","Cons.Produc.","Considerar na Prod.Equipe","Considerar Produccion","Consider Production","@!","Pertence('12 ')","€€€€€€€€€€€€€€ ","'1'","",1,"š€","","S","","S","","","","","1=AB (Mao de Obra/Equipamento);2=ABE ( Mao de Obra/Equipamento/Material)","","","","M->AEG_TIPO == '2'","","","","N"})
aAdd( aSX3 ,{"AEG","18","AEG_OK"    ,"C",1,0,"Flag Marca","Flag Marc","Flag","Flag","Flag","Flag","@!","","€€€€€€€€€€€€€€€","","",1,"€€","","N","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEG","19","AEG_FERRAM","N", 6,2,"% Ferramenta","% Herramient","% Tool"      ,"% Ferramenta"             ,"% Herramienta"            ,"% Tool"                   ,"@E 999.99"                                    ,"Positivo() .and. ExecTemplate('CCTAEGCUST',.F.,.F.,{ 1,, 'AEG' })"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AEG","20","AEG_VALFER","N", 14,2,"Valor Ferramenta","% Herramient","% Tool"      ,"Valor Ferramenta"             ,"% Herramienta"            ,"% Tool"                   ,"@E 9,999,999,999.99"                                    ,""                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })

// AEI - Despesas da Composicao Auxiliar
aAdd( aSX3 ,{"AEI","01","AEI_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","System Branch","@!","","€€€€€€€€€€€€€€€","","",1,"€€","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","02","AEI_COMPUN","C",10,0,"Codigo","Codigo","Codigo","Codigo da Composicao","Codigo da Composicao","Codigo da Composicao","@!","","€€€€€€€€€€€€€€€","","",1,"–À","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","03","AEI_ITEM","C",2,0,"Item","Item","Item","Item do Insumo","Item do Insumo","Item do Insumo","@!","","€€€€€€€€€€€€€€°","","",1,"‡€","","S","","S","A","R","","","","","","","INCLUI","","","","S"})
aAdd( aSX3 ,{"AEI","04","AEI_TIPOD","C",6,0,"Tipo Despesa","Tipo Gasto","Expense Type","Tipo Despesa","Tipo Gasto","Expenses Type","@!","ExistCpo('SX5','FD'+M->AEI_TIPOD)","€€€€€€€€€€€€€€ ","","FD",1,"ƒ€","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","05","AEI_DESCRI","C",90,0,"Descricao","Descripcion","Description","Descricao do Insumo","Descripcion del Insumo","Description of Product","@!","","€€€€€€€€€€€€€€ ","","",1,"—€","","S","","S","A","R","","texto()","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","06","AEI_MOEDA","N",2,0,"Moeda","Moneda","Currency","Moeda","Moneda","Currency","99","M->AEI_MOEDA>0.And.M->AEI_MOEDA <= MoedFin()","€€€€€€€€€€€€€€ ","1","",1," À","","S","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","07","AEI_SIMBMO","C",10,0,"Simb. Moeda","Simb. Moneda","Curr.Symbol","Simbolo da Moeda","Simbolo de la Moneda","Currency Symbol","@!","","€€€€€€€€€€€€€€ ","GetMv('MV_SIMB1')","",1," À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","08","AEI_VALOR","N",12,2,"Valor","Valor","Amount","Valor da Despesa","Valor del Gasto","Expense Amount","@E 999,999,999.99","Vazio().Or.Positivo()","       €€€€€€€ ","","",1," À","","S","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEI","09","AEI_DMTT","N",12,2,"D.M.T. (T)","D.M.T. (T)","A.D.T. (T)","Distancia em Terra","Distancia Media em Terra","Distance from Land","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEI","10","AEI_DMT","N",12,2,"D.M.T.","D.M.T.","A.D.T","Distancia Media Transport","Distancia Media Transp.","Average Distance Transp.","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","V","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEI","11","AEI_DMTP","N",12,2,"D.M.T. (P)","D.M.T. (P)","A.D.T. (P)","Distancia Pavimentada","Distancia Pavimentada","Paved Distance","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEI","12","AEI_CUSTO","N",12,2,"Custo","Costo","Cost","Custo Base do Transporte","Costo Base del Transporte","Base Cost of Transport","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEI","13","AEI_CONSUM","N",12,4,"Consumo","Consumo","Consumption","Consumo Transportado","Consumo Transportado","Consumption Transported","@E 9,999,999.9999","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})

// AEJ - SubComposicao da Composicao Auxiliar
aAdd( aSX3 ,{"AEJ","01","AEJ_FILIAL","C", 2,0,"Filial"      ,"Sucursal"   ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"         ,"@!"                 ,""                                        ,"€€€€€€€€€€€€€€€","","",1,"‚À","","","","N","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","02","AEJ_COMPOS","C",10,0,"Referencia"  ,"Referencia" ,"Reference"   ,"Refercnia da Composicao"  ,"Referencia de Composicion","Arrangement Reference" ,"@!"                 ,""                                        ,"€€€€€€€€€€€€€€€","","",1,"–À","","","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","03","AEJ_ITEM"  ,"C", 2,0,"Item"        ,"Item"       ,"Item"        ,"Item de Composicao"       ,"Item de Composicion"      ,"Arrangement Item"      ,"@!"                 ,""                                        ,"€€€€€€€€€€€€€€ ","","",1,"ƒ€","","","","N","V","","","","","","","","","","","","S"})
//aAdd( aSX3 ,{"AEJ","04","AEJ_SUBCOM","C",10,0,"Referencia"  ,"Referencia" ,"Reference"   ,"Referencia da Sub-Compos.","Referencia de Subcompos." ,"Subcomposit. Reference","@!"                 ,"M->AEG_COMPUN <> M->AEJ_SUBCOM"          ,"€€€€€€€€€€€€€€ ","","AEG001",1,"ƒ€","","S","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","04","AEJ_SUBCOM","C",10,0,"Referencia"  ,"Referencia" ,"Reference"   ,"Referencia da Sub-Compos.","Referencia de Subcompos." ,"Subcomposit. Reference","@!"                 ,"AEJChkLoop(M->AEJ_SUBCOM, M->AEG_COMPUN)","€€€€€€€€€€€€€€ ","","AEG001",1,"ƒ€","","S","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","05","AEJ_DESCRI","C",90,0,"Descricao"   ,"Descripcion","Description" ,"Descricao"                ,"Descripcion"              ,"Description"           ,"@!"                 ,""                                        ,"€€€€€€€€€€€€€€ ","","",1,"‚À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","06","AEJ_QUANT" ,"N",14,6,"Quantidade"  ,"Cantidad"   ,"Quantity"    ,"Quantidade Utilizada"     ,"Cantidad Utilizada"       ,"Used Quantity"         ,"@E 9,999,999.999999","Vazio() .Or. Positivo()"                 ,"€€€€€€€€€€€€€€ ","","",1,"›€","","S","","S","","","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","07","AEJ_UM"    ,"C", 2,0,"Unidade Med.","Unidad Med.","Unit of Meas","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measurement"   ,"@!"                 ,""                                        ,"€€€€€€€€€€€€€€ ","","",1,"’À","","","","N","V","V","","","","","","","","","","","S"})
aAdd( aSX3 ,{"AEJ","08","AEJ_CUSTO" ,"N",12,2,"Custo"       ,"Costo"      ,"Cost"        ,"Custo Subcomposicao"      ,"Costo subcomposicion"     ,"Cost Subcomposition"   ,"@E 9,999,999,999.99","Vazio() .Or. Positivo()"                 ,"€€€€€€€€€€€€€€ ","","",1,"š€","","","","N","V","V","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEJ","09","AEJ_CUSIT" ,"N",12,2,"Custo Item"  ,"Costo Item" ,"Item Cost"   ,"Custo do Item"            ,"Costo del Item"           ,"Item Cost"             ,"@E 9,999,999,999.99","Vazio() .Or. Positivo()"                 ,"€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","V","V","","","","","","","","","","","N"})

// AEM - Estrutura de Insumo
//aAdd( aSX3 ,{"AEM","01","AEM_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema "    ,"System Branch"            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"€€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","02","AEM_PROJET","C",10,0,"Projeto"     ,"Proyecto    ","Project"     ,"Codigo do Projeto"        ,"Codigo del Proyecto"      ,"Project Code "            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,"AF8   ",1    ,"þÀ","","S" ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","03","AEM_REVISA","C", 4,0,"Versao"      ,"Version     ","Version "    ,"Versao do Projeto"        ,"Version del Proyecto "    ,"Project Version"          ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"þÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","04","AEM_INSUMO","C",15,0,"Insumo"      ,"Insumo      ","Input "      ,"Codigo do Insumo"         ,"Codigo del insumo"        ,"Input code "              ,"@!"                                           ,"ExistCpo('AJZ')"                                                                          ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"þÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"INCLUI"                       ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","05","AEM_ITEM"  ,"C", 2,0,"Item"        ,"Item        ","Item"        ,"Item do Insumo"           ,"Item del insumo"          ,"Input item"               ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€°",""                             ,""      ,1    ,"‡€","","S" ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"INCLUI"                       ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","06","AEM_TPPARC","C", 1,0,"Tipo Parcela","Tipo Costo  ","Cost type "  ,"Tipo de Parcela"          ,"Tipo de Parcela"          ,"Parcel type"              ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‚À","",""  ,""   ,"N","A","R",""   ,""          ,"H=Mão de Obra;M=Material;N=Manutenção"										,"H=Mão de Obra;M=Material;N=Manutenção"										,"H=Mão de Obra;M=Material;N=Manutenção"                                      ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","07","AEM_SUBINS","C",15,0,"Insumo"      ,"Insumo      ","Input "      ,"Codigo do Insumo"         ,"Codigo del Insumo"        ,"Input code "              ,"@!"                                           ,"ExistCpo('AJZ')"                                                                          ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‡€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","08","AEM_DESCRI","C",30,0,"Descricao"   ,"Descripcion ","Description ","Descricao do Insumo"      ,"Descripcion del Insumo "  ,"Input description"        ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"—€","","S" ,""   ,"N","V","R",""   ,"texto()"   ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","09","AEM_UM"    ,"C", 2,0,"Unidade"     ,"Unidad      ","Measure Unit","Unidade de Medida"        ,"Unidad de Medida "        ,"Measure unit "            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,"SAH   ",1    ,"‡€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","10","AEM_QUANT" ,"N",12,5,"Quantidade"  ,"Costo Item  ","Std.Item"    ,"Quantidade a ser utilizad","Cantidad que se utilizara","Amount to be used"        ,"@E 9,999,999.9999"                            ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","11","AEM_UNITAR","N",12,2,"Unitario"    ,"Costo Unitar","Unt.Item"    ,"Custo Unitario"           ,"Costo Unitario"           ,"Unit Cost"                ,"@E 9,999,999,999.99"                          ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })
//aAdd( aSX3 ,{"AEM","12","AEM_CSTITE","N",12,2,"Custo Item"  ,"Costo Item  ","Std.Item"    ,"Custo do Item"            ,"Costo Item"               ,"Item Cost"                ,"@E 9,999,999,999.99"                          ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N"  })

aAdd( aSX3 ,{"AEM","01","AEM_FILIAL","C", 2,0,"Filial"        ,"Sucursal"      ,"Branch"      ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System Branch"             ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                                            ,""      ,1,"€€",""  ,"" ,""  ,"N"  ,"" ,"" ,"" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","02","AEM_PROJET","C",10,0,"Projeto"       ,"Proyecto"      ,"Project"     ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code "             ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                                            ,"AF8   ",1,"þÀ",""  ,"S",""  ,"N"  ,"V","R","" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AEM","03","AEM_REVISA","C", 4,0,"Versao"        ,"Version"       ,"Version "    ,"Versao do Projeto"         ,"Version del Proyecto "     ,"Project Version"           ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                                            ,""      ,1,"þÀ",""  ,"" ,""  ,"N"  ,"V","R","" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AEM","04","AEM_INSUMO","C",15,0,"Codigo"        ,"Codigo"        ,"Product"     ,"Codigo do Insumo"          ,"Codigo del Insumo"         ,"Product Code"              ,"@!"                                           ,"ExistChav('AJY')"                                                                         ,"€€€€€€€€€€€€€€°",""                                                                                            ,""      ,1,"‡€",""  ,"S",""  ,"S"  ,"A","R","" ,""       ,""                                     ,""                                     ,""                                     ,"","INCLUI"               ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","05","AEM_ITEM"  ,"C", 2,0,"Item"          ,"Item"          ,"Item"        ,"Item do Insumo"            ,"Item do Insumo"            ,"Item do Insumo"            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€°",""                                                                                            ,""      ,1,"‡€",""  ,"S",""  ,"S"  ,"A","R","" ,""       ,""                                     ,""                                     ,""                                     ,"","INCLUI"               ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","06","AEM_TPPARC","C",01,0,"Parcela"       ,"Parcela"       ,"Parcela"     ,"Tipo de Custo Parcela"     ,"Tipo de Custo Parcela"     ,"Tipo de Custo Parcela"     ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                                            ,""      ,1,"‚À",""  ,"" ,""  ,"N"  ,"" ,"" ,"" ,""       ,"H=Mão de Obra;M=Material;N=Manutenção","H=Mão de Obra;M=Material;N=Manutenção","H=Mão de Obra;M=Material;N=Manutenção","",""                     ,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AEM","07","AEM_SUBINS","C",15,0,"Insumo"        ,"Insumo"        ,"Product"     ,"Codigo do Insumo"          ,"Codigo del Insumo"         ,"Product Code"              ,"@!"                                           ,"Pma204CpyComp( M->AJY_PROJET, M->AJY_REVISA, M->AEM_SUBINS ) .and. PA204VldCod()"         ,"€€€€€€€€€€€€€€°",""                                                                                            ,"AJZ001",1,"‡€",""  ,"S",""  ,"S"  ,"A","R","" ,""       ,""                                     ,""                                     ,""                                     ,"","!empty(M->AEM_TPPARC)",""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","08","AEM_DESCRI","C",30,0,"Descricao"     ,"Descripcion"   ,"Description" ,"Descricao do Insumo"       ,"Descripcion del Insumo"    ,"Description of Product"    ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                                            ,""      ,1,"—€",""  ,"S",""  ,"S"  ,"A","R","" ,"texto()",""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","09","AEM_UM"    ,"C", 2,0,"Unidade"       ,"Unidad"        ,"Measure Unit","Unidade de Medida"         ,"Unidad de Medida"          ,"Unit of Measure"           ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                                            ,"SAH"   ,1,"‡€",""  ,"" ,""  ,"S"  ,"" ,"" ,"" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","10","AEM_QUANT" ,"N",14,6,"Quantidade"    ,"Quantidad"     ,"Quantity"    ,"Quantidade a ser utilizada","Quantidade a ser utilizada","Quantidade a ser utilizada","@E 9,999,999.999999"                          ,"Positivo() .AND. PMS204Col()"                                                             ,"€€€€€€€€€€€€€€ ",""                                                                                            ,""      ,1,"žÀ",""  ,"S",""  ,"N"  ,"" ,"" ,"" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","11","AEM_UNITAR","N",12,2,"Custo Unitario","Costo Unitario","Unt.Item"    ,"Custo Unitario"            ,"Costo Unitario"            ,"Unit Cost"                 ,"@E 9,999,999,999.99"                          ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                                            ,""      ,1,"žÀ",""  ,"" ,""  ,"N"  ,"" ,"" ,"" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })
aAdd( aSX3 ,{"AEM","12","AEM_CSTITE","N",12,2,"Custo Item"    ,"Costo Item"    ,"Std.Item"    ,"Custo Item"                ,"Costo Item"                ,"Item Cost"                 ,"@E 9,999,999,999.99"                          ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                                            ,""      ,1,"žÀ",""  ,"" ,""  ,"N"  ,"" ,"" ,"" ,""       ,""                                     ,""                                     ,""                                     ,"",""                     ,""    ,""    ,""    ,"S"  })

//AF8
aAdd( aSX3 ,{"AF8","60","AF8_DEPREC","C", 1,0,"Depreciacao" ,"Depreciacion","Depreciation" ,"Depreciacao"                ,"Depreciacion"             ,"Depreciation"             ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ," "   ,"N" })
aAdd( aSX3 ,{"AF8","61","AF8_JUROS" ,"C", 1,0,"Juros"       ,"Interes"     ,"Interest"     ,"Juros"                      ,"Interes"                  ,"Interest"                 ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ," "   ,"N" })
aAdd( aSX3 ,{"AF8","62","AF8_MANUT" ,"C", 1,0,"Manutencao"  ,"Mantenimient","Maintenance"  ,"Manutencao"                 ,"Mantenimiento"            ,"Maintenance"              ,""                                             ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",'"2"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Nenhum"                                                  ,"1=Costo Productivo;2=Ninguno"                                                ,"1=Productive Cost;2=None"                                                    ,""     ,""                             ,""    ,""    ," "   ,"N" })
aAdd( aSX3 ,{"AF8","63","AF8_MDO"   ,"C", 1,0,"Mao de obra" ,"Mano de obra","Labor force"  ,"Mao de obra"                ,"Mano de obra"             ,"Labor force"              ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ," "   ,"N" })
aAdd( aSX3 ,{"AF8","64","AF8_MATERI","C", 1,0,"Material"    ,"Material"    ,"Material"     ,"Material"                   ,"Material"                 ,"Material"                 ,""                                             ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",'"2"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Nenhum"                                                  ,"1=Costo Productivo;2=Ninguno"                                                ,"1=Productive Cost;2=None"                                                    ,""     ,""                             ,""    ,""    ," "   ,"N" })
aAdd( aSX3 ,{"AF8","52","AF8_USAAJT","C", 1,0,"Usa Comp.Aux","Usa Comp.Aux","Use Sing.Comp","Usa Composicoes Auxiliares?","Usa Composiciones Auxiliares? ","Use Single Compositions ? ","@!","","€€€€€€€€€€€€€€ ","'2'","",1,"þA","","","","N","","","","","1=Sim;2=Nao","1=Si;2=No","1=Yes;2=No","","INCLUI","","","","S"})

//AF9
aAdd( aSX3 ,{"AF9","90","AF9_FERRAM","N", 6,2,"% Ferramenta"    ,"% Herramient","% Tool"       ,"% Ferramenta"                 ,"% Herramienta"            ,"% Tool"                   ,"@E 999.99"                                              ,"Positivo() .AND. ExecTemplate('CCTAF9Calc',.F.,.F.,{})"                            ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,"1"   ,"N"  })
aAdd( aSX3 ,{"AF9","91","AF9_VALFER","N",14,2,"Valor Ferramenta","% Herramient","% Tool"       ,"Valor Ferramenta"             ,"% Herramienta"            ,"% Tool"                   ,"@E 9,999,999,999.99"                                    ,""                                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,"1"   ,"N"  })
aAdd( aSX3 ,{"AF9","77","AF9_COMPUN","C",10,0,"Compos.Aux"      ,"Compos.Aux"  ,"Single Compos","Composicao Auxiliar?"         ,"Composicion Auxiliar? "   ,"Single Composition ? "    ,"@!"                                                     ,"PMA203CU(M->AF9_COMPUN,M->AF9_PROJET)"                                             ,"€€€€€€€€€€€€€€ ",""                             ,"AJT001",1    ,"þA","",""  ,""   ,"N","A","" ,""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"S"  })

//AFK
aAdd( aSX3 ,{"AFK","19","AFK_INSDE"	,"C",15,2,"Insumo de"		,"Insumo de",		"Input",	"Codigo do Insumo",		"Codigo do Insumo",		"Input Code"					,"@!"                       					,""                                                                  						,"€€€€€€€€€€€€€€ ",""                             					,"AJZ"   ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"AF8ComAJT( M->AFK_PROJET )"	,""    ,""    ,""    ,"N"  })
aAdd( aSX3 ,{"AFK","20","AFK_INSATE","C",15,2,"Insumo ate"		,"Insumo ate",		"Input",	"Codigo do Insumo",		"Codigo do Insumo",		"Input Code"					,"@!"                       					,""                                                                  						,"€€€€€€€€€€€€€€ ","Replicate( 'Z', Len( AFK->AFK_INSATE ) )"       ,"AJZ"   ,1    ,"žÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"AF8ComAJT( M->AFK_PROJET )"	,""    ,""    ,""    ,"N"  })

aAdd( aSX3 ,{"AEL","01","AEL_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                              ,""      ,1    ,"€€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","02","AEL_PROJET","C",10,0,"Projeto"     ,"Proyecto"    ,"Project"     ,"Codigo do Projeto"        ,"Codigo del Proyecto"      ,"Project Code"             ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                              ,"AF8"   ,1    ,"þÀ","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","03","AEL_REVISA","C", 4,0,"Versao"      ,"Version"     ,"Version"     ,"Versao do Projeto"        ,"Version del Proyecto"     ,"Project version"          ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                              ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","04","AEL_TAREFA","C",12,0,"Tarefa"      ,"Tarea"       ,"Task"        ,"Tarefa do Projeto"        ,"Tarea del Proyecto"       ,"Project task"             ,""                    ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                                                                              ,"AF9"   ,1    ,"ƒ€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,'PmsSetF3("AF9",10)',""    ,"014" ,""    ,"N" })
aAdd( aSX3 ,{"AEL","05","AEL_ITEM"  ,"C", 2,0,"Item"        ,"Item"        ,"Item"        ,"Item de Composicao"       ,"Item de Composicion"      ,"Composition item"         ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"ƒ€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","06","AEL_INSUMO","C",15,0,"Insumo"      ,"Insumo"      ,"Input"       ,"Insumo"                   ,"Insumo"                   ,"Input"                    ,"@!"                  ,"ExistChav('AEL')"                                                                         ,"€€€€€€€€€€€€€€°",""                                                                              ,"AJZ001",1    ,"‡€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","07","AEL_TIPO"  ,"C", 2,0,"Tipo"        ,"Tipo"        ,"Type"        ,"Tipo de Produto (MP,PA,.)","Tipo de Producto (MP,PA,.","Product type"             ,"@!"                  ,"A010Tipo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                              ,"02"    ,1    ,"‡€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","08","AEL_DESCRI","C",30,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Insumo"      ,"Descripcion del Insumo"   ,"Product description"      ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"—€","","S" ,""   ,"N","V","V",""   ,"texto()"   ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","09","AEL_UM"    ,"C", 2,0,"Unidade"     ,"Unidad"      ,"Measure Unit","Unidade de Medida"        ,"Unidad de Medida"         ,"Measure unit"             ,"@!"                  ,"ExistCpo('SAH')"                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                              ,"SAH"   ,1    ,"‡€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","10","AEL_QUANT" ,"N",14,6,"Quantidade"  ,"Cantidad"    ,"Quantity"    ,"Quantidade Utilizada"     ,"Cantidad Utilizada"       ,"Used Quantity"            ,"@E 9,999,999.999999" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"›€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","11","AEL_MOEDA" ,"N", 2,0,"Moeda"       ,"Moneda"      ,"Currency"    ,"Moeda"                    ,"Moneda"                   ,"Currency"                 ,"99"                  ,"M->AEL_MOEDA>0.And.M->AEL_MOEDA <= MoedFin()"                                             ,"€€€€€€€€€€€€€€ ","1"                                                                             ,""      ,1    ," À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","12","AEL_SIMBMO","C",10,0,"Simb. Moeda" ,"Simb. Moneda","Curr.Symbol" ,"Simbolo da Moeda"         ,"Simbolo de la Moneda"     ,"Currency Symbol"          ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ","GetMv('MV_SIMB1')"                                                             ,""      ,1    ," À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","13","AEL_CUSTD" ,"N",12,2,"Custo Stand.","Costo Estand","Std.Cost"    ,"Custo Standard"           ,"Costo Estandar"           ,"Standard Cost"            ,"@E 999,999,999.99"   ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"žÀ","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","14","AEL_SEGUM" ,"C", 2,0,"Seg.Un.Medi.","2a. Unid.Med","2nd.U.Meas." ,"Segunda Unidade de Medida","Segunda Unidad de Medida" ,"2nd. measure unit"        ,""                    ,"Vazio() .Or. ExistCpo('SAH')"                                                             ,"€€€€€€€€€€€€€€ ",""                                                                              ,"SAH"   ,1    ,"”À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","15","AEL_QTSEGU","N",12,4,"Qt.Seg.UM"   ,"Ctd.Seg.UM"  ,"2nd MU.Qtt." ,"Quantidade na Seg. UM"    ,"Cantidad en la Seg. UM"   ,"2nd MU Quantity"          ,"@E 9,999,999.9999"   ,"Vazio().Or.Positivo()"                                                                    ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"šÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","16","AEL_DATPRF","D", 8,0,"Dt. Necess." ,"Fecha Neces.","Necess.Date" ,"Data de Necessidade"      ,"Fecha de Necesidad"       ,"Need-by date"             ,"@D"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"ƒ€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","17","AEL_DTAPRO","D", 8,0,"Dt. Apropr." ,"Fch. Atribuc","Approp. Dt." ,"Data da Apropriacao"      ,"Fecha de la Atribucion"   ,"Received date"            ,"@D"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"ƒ€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","18","AEL_ACUMUL","C", 1,0,"Calc. Custo" ,"Calc.Costo"  ,"Cost.Calc."  ,"Metodo de Calc. Custo"    ,"Metodo de Calc. Costo"    ,"Cost Calculation Method"  ,""                    ,'Pertence("123456")'                                                                       ,"€€€€€€€€€€€€€€ ",'"3"'                                                                           ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=50%/50%;2=0%/100%;3=Rateado;4=Necessidade;5=Apropriacao;6=Rateio Aprop."   ,"1=50%/50%;2=0%/100%;3=Prorrateado;4=Necesidad;5=Apropriacíon;6=Prorrat.Aprop","1=50%/50%;2=0%/100%;3=Prorated;4=Necessity;5=Allocation;6=Alloc. proration"  ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","19","AEL_PLANEJ","C", 6,0,"Cod. Planej.","Cod.Planeam.","Planning Cod","Cod. Planej."             ,"Cod.Planeam."             ,"Planning Cod"             ,"@!"                  ,''                                                                                         ,"€€€€€€€€€€€€€€ ",''                                                                              ,""      ,1    ,"þÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","20","AEL_RECALC","C", 1,0,"Recalc.Custo","Recalc.Costo","Cost recalc.","Codigo do planejamento"   ,"Codigo de planeamiento"   ,"Planning code"            ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","21","AEL_PRODFA","C",15,0,"Produto Fatu","Product Fact","Billed Prod.","Codigo do produto faturad","Codigo del product factur","Billed product code"      ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                                                                              ,"SB1"   ,0    ,"þÀ","","S" ,"U"  ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","22","AEL_PLNPOR","C", 1,0,"Planeja por" ,"Planif. por" ,"Plan by"     ,"Planeja por"              ,"Planifica por"            ,"Plan by"                  ,""                    ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",'"1"'                                                                           ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Data de necessidade;2=Cronograma por periodo"                              ,"1=Fecha de necessidad;2=Cronograma por periodo"                              ,"1=Need-by date;2=Schedule by period"                                         ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","23","AEL_GERPLA","C", 1,0,"Gera Planej.","Gen. Planif.","Generate Pl.","Gera planejamento"        ,"Genera planificacion"     ,"Generates planning"       ,""                    ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Sim;2=Nao"                                                                 ,"1=Si;2=No"                                                                   ,"1=Yes;2=No"                                                                  ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","24","AEL_HRPROD","N",12,8,"Produtivas"  ,"Productivo"  ,"Productive"  ,"Horas Produtivas"         ,"Horas productivas"        ,"Productive hours"         ,"@E 999.99999999"     ,"(Vazio() .Or. Positivo()) .AND. PmaVldFldHr( 'AEL_INSUMO', M->AEL_HRPROD )"               ,"€€€€€€€€€€€€€€ ","1"                                                                             ,""      ,1    ,"š€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","25","AEL_HRIMPR","N",12,8,"Improdutivas","Improductivo","Unproductive","Horas Improdutivas"       ,"Horas improductivas"      ,"Unproductive hours"       ,"@E 999.99999999"     ,"(Vazio() .Or. Positivo()) .AND. PmaVldFldHr( 'AEL_INSUMO', M->AEL_HRIMPR )"               ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","26","AEL_CUSPRD","N",12,2,"Custo Produt","Costo Produc","Product Cost","Valor Custo Produtivo"    ,"Valor Costo productivo"   ,"Productive Cost Value"    ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"‚À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","27","AEL_CUSIMP","N",12,2,"Custo Improd","Costo Improd","Unprodu Cost","Valor Custo Improdutivo"  ,"Valor Costo Improductivo" ,"Unproductive Cost Value"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"‚À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","28","AEL_GRORGA","C", 1,0,"Grupo Orgao" ,"Grupo Organ" ,"Group Part"  ,"Grupo Orgao Licitador"    ,"Grupo Organ Licitador"    ,"Group Part Tenderer"      ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ","IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AEL->AEL_INSUMO,'AJZ_GRORGA'),'')","I1"    ,1    ,"‚À","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"INCLUI"            ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","29","AEL_PRODUC","N",12,2,"Prod Nominal","Prod.Nominal","Nominal Prod","Producao Nominal do Equip","Prod.Nominal del Equipo"  ,"Nominal Equipment Produc.","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"‚À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","30","AEL_QTOT"  ,"N",12,2,"Quant. Total","Cantidad Tot","Total Quant.","Quantidade Total"         ,"Cantidad Total"           ,"Total Quantity"           ,"@E 9,999,999,999.99" ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"”À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","31","AEL_CUSIT" ,"N",12,2,"Custo Item"  ,"Costo Item"  ,"Item Cost"   ,"Custo total do item"      ,"Costo total del Item"     ,"Total item cost"          ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"‚À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","32","AEL_NUMEQ" ,"N",12,2,"Qtd.Equipes" ,"Cant.Equipos","Teams quant.","Quantidade de Equipes"    ,"Cantidad de equipos"      ,"Number of teams"          ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,"T"  ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_TIPO == '2'",""    ,""    ,"1"   ,"N" })
aAdd( aSX3 ,{"AEL","33","AEL_VALENC","N",12,2,"Encargos"    ,"Cargas"      ,"Payroll Tax" ,"Valor de encargos sociais","Valor cargas sociales"    ,"Payroll taxes"            ,"@E 9,999,999,999.99" ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"”À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","34","AEL_PADSAL","N",12,4,"Pad.Salarial","Salarial Est","Stand. wage" ,"Indice de padrao salarial","Tasa salarial estandar"   ,"Standard wage rate"       ,"@E 999,999,999.9999" ,"Positivo()"                                                                               ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"”À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","35","AEL_AQUISI","N",12,2,"Vl.Aquisicao","Vl.Adquisic.","Vl.Acquisic.","Valor da Aquisicao Equip.","Valor Adquisicion Equipo" ,"Value Adquisicion Equipme","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","36","AEL_COEFMA","N",12,2,"Coef.Manuten","Coef.Manten" ,"Coef.Mainten","Coeficiente Manutencao"   ,"Coeficiente Mantenimiento","Coefficient Maintenance"  ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""							                                                    ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","37","AEL_COMBUS","N",12,2,"Coef.Combust","Coef.Combust","Coef.Fuel"   ,"Coeficiente Combustivel"  ,"Coeficiente Combustible"  ,"Coefficient Fuel"         ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,"T"  ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","38","AEL_DEPREC","N",12,2,"Depreciacao" ,"Depreciacion","Depreciation","Depreciacao e Juros Equip","Depreciacion e Interes Eq","Depreciation and interest","@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","39","AEL_HORANO","N", 6,0,"Horas/Ano"   ,"Horas /Ano"  ,"Hours /Year" ,"Horas/Ano de Trabalho"    ,"Horas/Ano de Trabajo"     ,"Working hours per year"   ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","40","AEL_JUROS" ,"N",12,5,"Taxa de Juro","Tasa Interes","Rate Interes","Taxa de Juros do Equipam.","Tasa interes equipamiento","Equipment interest rate"  ,"@E 999,999,999.99999","Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","41","AEL_MANUT" ,"N",12,2,"Manutencao"  ,"Mantenimient","Maintenance" ,"Manutencao do Equipamento","Mantenimiento equipamient","Maintenance Equipment"    ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","42","AEL_MATERI","N",12,2,"Material"    ,"Material"    ,"Material"    ,"Material do Equipamento"  ,"Material equipamiento"    ,"Material Equipment"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","43","AEL_MDO"   ,"N",12,2,"Mao de Obra" ,"Mano de Obra","Labor"       ,"Mao de Obra Equipamento"  ,"Mano de obra equipamiento","Equipment labor"          ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","44","AEL_POTENC","N", 6,0,"Potencia(HP)","Potencia"    ,"Power"       ,"Potencia do Equipamento"  ,"Potencia del equipamiento","Power of Equipment"       ,"@E 999999"           ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","45","AEL_RESIDU","N",12,2,"Vl.Residual" ,"Vl.Residual" ,"Vl.Residual" ,"Valor Residual Equipament","Valor residual equipamien","Vl.Residual Equipo"       ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,"T"  ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","46","AEL_VALCOM","N",12,2,"Vl.Combustiv","Vl.Combustib","Value Fuel"  ,"Valor do Combustivel"     ,"Valor del Combustible"    ,"Value of Fuel"            ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","47","AEL_VIDAUT","N", 3,0,"Vida Util"   ,"Vida Util"   ,"Shelf Life"  ,"Vida Util do Equipamento" ,"Vida util del equipamient","Equipment shelf life"     ,"@E 999"              ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                                                                              ,""      ,1    ,"š€","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"M->AEL_GRORGA$'AB'",""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","48","AEL_DMT","N",12,2,"D.M.T.","D.M.T.","A.D.T","Distancia Media Transport","Distancia Media Transp.","Average Distance Transp.","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"‚À","","S","","N","","","","","","","","","","","","","N"})
aAdd( aSX3 ,{"AEL","49","AEL_DMTX"  ,"N",12,2,"DMT Caminhao","MDT Camion"  ,"MDT Truck"   ,"DMT do caminhao"          ,"Media Distancia Camion"   ,"Mean distance traveled"   ,"@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"šÀ","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","50","AEL_CAPM3" ,"N",12,2,"Cap. M3"     ,"Capacidad M3","Capacity M3" ,"Capacidade M3 do caminhao","Capacidad M3 del Camion"  ,"Cubic Meters Capacity"    ,"@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"šÀ","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","51","AEL_VELO"  ,"N",12,2,"Velocidade"  ,"Velocidad"   ,"Speed"       ,"Velocidade do caminhao"   ,"Velocidad del Camion"     ,"Truck speed"              ,"@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","52","AEL_TCDM"  ,"N",12,2,"TCDM"        ,"TCDM"        ,"TLDM"        ,"Transp/Carga/Desc/Manobra","Transp/Carga/Desc/Maniobr","Transp/Load/Downlod/Maneu","@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","53","AEL_TPERC" ,"N", 9,2,"Tp. Percurso","Tipo percurs","Type Journey","Tempo de Percurso"        ,"Tipo de Percurso"         ,"Journey type"             ,"@E 999,999.99"       ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","54","AEL_TPTOT" ,"N",12,2,"Tp. Total"   ,"Tempo Total" ,"Total Time"  ,"Tempo Total"              ,"Tempo Total"              ,"Total Time"               ,"@E 999,999.99"       ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","55","AEL_PHM3"  ,"N",12,2,"PH M3/KM"    ,"PH M3/KM"    ,"PT M3/KM"    ,"Prod. Hora por M3/Km"     ,"Prod. Hora por M3/Km"     ,"Production Time for M3/Km","@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"šÀ","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","56","AEL_CSTUNI","N",12,2,"Custo Unit." ,"Costo Unit." ,"Unit Cost"   ,"Custo unitario (caminhao)","Costo unitario (camion)"  ,"Unit cost (truck)"        ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‚À","","S" ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","57","AEL_MT"    ,"N",12,2,"Momento Tran","Momento Tran","Time Transp.","Momento do Transporte"    ,"Tiempo de Transporte"     ,"Transport time"           ,"@E 999,999,999.99"   ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","58","AEL_EMPOLA","N", 9,2,"Empolamento" ,"Stilted"     ,"Stilted Rate","Taxa de Empolamento"      ,"Taxa de afectado"         ,"Stilted rate"             ,"@E 999,999.99"       ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"šÀ","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","59","AEL_RECPAI","C",17,0,"Recurso Pai" ,"Recurso padr","Resourc fath","Recurso Pai"              ,"Recurso padre"            ,"Resource Father"          ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"’À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","60","AEL_GRPREC","C", 6,0,"Grupo Recur.","Grupo Recur.","Resour.Group","Grupo de Recursos"        ,"Grupo de Recursos"        ,"Resources Group"          ,"@!"                  ,'Vazio() .Or. ExistCpo("SG6")'                                                             ,"€€€€€€€€€€€€€€ ",""                             ,"SG6"   ,1    ,"’€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","61","AEL_FRENTE","C",10,0,"Frente"      ,"Equip.Trabaj","Front"       ,"Codigo da frente"         ,"Codigo equipo de trabajo" ,"Front code"               ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ," À","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEL","62","AEL_VLJURO","N",12,2,"Val. Juros","Val. Juros","Val. Juros","Valor dos Juros","Valor dos Juros","Valor dos Juros","@E 9,999,999,999.99","Vazio() .Or. Positivo()","€€€€€€€€€€€€€€ ","","",1,"š€","","S","","N","","R","","","","","","","","","","","S"})

//AEN
aAdd( aSX3 ,{"AEN","01","AEN_FILIAL","C", 2,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"‚À","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","02","AEN_PROJET","C",10,0,"Projeto"     ,"Proyecto"    ,"Project"     ,"Codigo do Projeto"        ,"Codigo del Proyecto"      ,"Project Code"             ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,"AF8"   ,1    ,"þÀ","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","03","AEN_REVISA","C", 4,0,"Versao"      ,"Version"     ,"Version"     ,"Versao do Projeto"        ,"Version del Proyecto"     ,"Project Version"          ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","04","AEN_TAREFA","C",12,0,"Tarefa"      ,"Tarea"       ,"Task"        ,"Tarefa do Projeto"        ,"Tarea del Proyecto"       ,"Project task"             ,""                    ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,"AF9"   ,1    ,"ƒ€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,'PmsSetF3("AF9",10)',""    ,"014" ,""    ,"N" })
aAdd( aSX3 ,{"AEN","05","AEN_ITEM"  ,"C", 2,0,"Item"        ,"Item"        ,"Item"        ,"Item de Composicao"       ,"Item de Composicion"      ,"Composition Item"         ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"ƒ€","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","06","AEN_SUBCOM","C",10,0,"Subcomposic.","Subcomposic.","Subcomposit.","Referencia da Subcompos." ,"Referencia de Subcompos." ,"Subcomposit. Reference"   ,"@!"                  ,"IIF( !Empty(M->AEN_SUBCOM), Pma205CpyComp( M->AF9_PROJET, M->AF9_REVISA, M->AEN_SUBCOM ), .F. )"                              ,"€€€€€€€€€€€€€€ ",""                             ,"AEN"	  ,1    ,"ƒ€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","07","AEN_DESCRI","C",90,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao"                ,"Descripcion"              ,"Description"              ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‚À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","08","AEN_QUANT" ,"N",14,6,"Quantidade"  ,"Cantidad"    ,"Quantity"    ,"Quantidade Utilizada"     ,"Cantidad Utilizada"       ,"Used quantity"            ,"@E 9,999,999.999999" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"›€","","S" ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","09","AEN_UM"    ,"C", 2,0,"Unidade Med.","Unidad Med." ,"Unit of Meas","Unidade de Medida"        ,"Unidad de Medida"         ,"Unit of Measurement"      ,"@!"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"’À","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","10","AEN_CUSTO" ,"N",12,2,"Custo"       ,"Costo"       ,"Cost"        ,"Custo da subcomposicao"   ,"Costo de la subcomposic." ,"Subcomposition cost"      ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","11","AEN_CUSIT" ,"N",12,2,"Custo Item"  ,"Costo Item"  ,"Item Cost"   ,"Custo do item"            ,"Costo del item"           ,"Item cost"                ,"@E 9,999,999,999.99" ,"Vazio() .Or. Positivo()"                                                                  ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"š€","",""  ,""   ,"N","V","V",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","12","AEN_DATPRF","D", 8,0,"Dt. Necess." ,"Fecha Neces.","Necess.Date" ,"Data de Necessidade"      ,"Fecha de Necesidad"       ,"Need-by date"             ,"@D"                  ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"ƒ€","",""  ,""   ,"N","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AEN","13","AEN_PLANEJ","C", 6,0,"Cod. Planej.","Cod.Planeam.","Planning Cod","Cod. Planej."             ,"Cod.Planeam."             ,"Planning Cod"             ,"@!"                  ,''                                                                                         ,"€€€€€€€€€€€€€€ ",''                             ,""      ,1    ,"þÀ","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                  ,""    ,""    ,""    ,"N" })

// ATENCAO
// =-=-=-=
// Os campos abaixo foram retirados do AEN por serem do tipo COMBO e 
// necessitarem estar na mesma posicao do AEL já que as elas compartilham
// a mesma tela.
//aAdd( aSX3 ,{"AEN","14","AEN_PLNPOR","C",01,0,"Planeja por" ,"Planif. por" ,"Plan by"     ,"Planeja por"              ,"Planifica por"            ,"Plan by"					,"@!","","€€€€€€€€€€€€€€ ","","",1,"þÀ","","","","N","","","","","1=Data de necessidade;2=Cronograma por periodo"                              ,"1=Fecha de necessidad;2=Cronograma por periodo"                              ,"1=Need-by date;2=Schedule by period","","","","","","N"})
//aAdd( aSX3 ,{"AEN","15","AEN_GERPLA","C",01,0,"Gera Planej.","Gen. Planif.","Generate Pl.","Gera planejamento"        ,"Genera planificacion"     ,"Generates planning"		,"@!","","€€€€€€€€€€€€€€ ","","",1,"þÀ","","","","N","","","","","1=Sim;2=Nao"                                                                 ,"1=Si;2=No"                                                                   ,"1=Yes;2=No","","","","","","N"})


//AJW - Banco de composicoes
aAdd( aSX3 ,{"AJW","01","AJW_FILIAL","C", 2,0,"Filial"          ,"Sucursal"    ,"Branch"       ,"Filial do Sistema"          ,"Sucursal del Sistema"     ,"System Branch"            ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€€",""                             ,""      ,1    ,"‚À","",""  ,""   ,"N","V","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","02","AJW_CODIGO","C", 6,0,"Codigo"          ,"Codigo"      ,"Code"         ,"Codigo de Referencia"       ,"Codigo de Referencia"     ,"Reference Code"           ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"þÀ","",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,"INCLUI"                       ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","03","AJW_DESCRI","C",30,0,"Descricao"       ,"Descripcion" ,"Description"  ,"Descricao"                  ,"Descripcion"              ,"Description"              ,"@!"                                           ,""                                                                                         ,"€€€€€€€€€€€€€€ ",""                             ,""      ,1    ,"‚À","",""  ,""   ,"S","A","R",""   ,""          ,""                                                                            ,""                                                                            ,""                                                                            ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","04","AJW_DEPREC","C", 1,0,"Depreciacao"     ,"Depreciacion","Depreciation" ,"Depreciacao"                ,"Depreciacion"             ,"Depreciation"             ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","05","AJW_JUROS" ,"C", 1,0,"Juros"           ,"Interes"     ,"Interest"     ,"Juros"                      ,"Interes"                  ,"Interest"                 ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","06","AJW_MANUT" ,"C", 1,0,"Manutencao"      ,"Mantenimient","Maintenance"  ,"Manutencao"                 ,"Mantenimiento"            ,"Maintenance"              ,""                                             ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",'"2"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Nenhum"                                                  ,"1=Costo Productivo;2=Ninguno"                                                ,"1=Productive Cost;2=None"                                                    ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","07","AJW_MDO"   ,"C", 1,0,"Mao de obra"     ,"Mano de obra","Labor force"  ,"Mao de obra"                ,"Mano de obra"             ,"Labor force"              ,""                                             ,'Pertence("1234")'                                                                         ,"€€€€€€€€€€€€€€ ",'"4"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Custo Improdutivo;3=Ambos;4=Nenhum"                      ,"1=Costo Productivo;2=Costo Improductivo;3=Ambos;4=Ninguno"                   ,"1=Productive Cost;2=Unproductive Cost;3=Both;4=None"                         ,""     ,""                             ,""    ,""    ,""    ,"N" })
aAdd( aSX3 ,{"AJW","08","AJW_MATERI","C", 1,0,"Material"        ,"Material"    ,"Material"     ,"Material"                   ,"Material"                 ,"Material"                 ,""                                             ,'Pertence("12")'                                                                           ,"€€€€€€€€€€€€€€ ",'"2"'                          ,""      ,1    ,"þÀ","",""  ,""   ,"N","A","R",""   ,""          ,"1=Custo Produtivo;2=Nenhum"                                                  ,"1=Costo Productivo;2=Ninguno"                                                ,"1=Productive Cost;2=None"                                                    ,""     ,""                             ,""    ,""    ,""    ,"N" })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³**************TRATAMENTO PARA COMPOSICAO AUXILIAR******************³
//³Caso alguma versao anterior deste compatibilizador tenha gerado os ³
//³campos abaixo                                                      ³
//³                                                                   ³
//³    AJT_TAREFA,AJU_TAREFA,AJV_TAREFA,AJX_TAREFA,AJY_COD,AJZ_COD    ³
//³                                                                   ³
//³os mesmos serão colocados como USADO = NAO e BROWSE = NAO          ³
//³pois nao sao necessarios dentro do escopo CORRETO da funcionalidade³
//³                                                                   ³
//³************ 15/04/09 inclusao de campos na lista *****************³
//³                                                                   ³
//³          AJZ_PRODUC, AJZ_RECSEC, AJT_MODELO, AJT_CTRRVS           ³
//³                AJU_PRIORI, AJU_RECURS e AJU_RECPAI                ³
//³                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
For nX := 1 To Len(aCposUso)
	If SX3->(dbSeek(aCposUso[nX]))
		PMSX3Field(aCposUso[nX], "X3_USADO",'€€€€€€€€€€€€€€€')
		PMSX3Field(aCposUso[nX], "X3_BROWSE",'N')				
	EndIf
Next nX

//////////////////////////////////////////////////////////////////
If PMSX3Field("AF9_COMPOS", "X3_VISUAL", "V" )
	lSX3 := .T.
	cAlias += "/AF9"
	aAdd(aArqUpd, "AF9")
EndIf

PMSX3Field("AF8_MDO"   , "X3_RELACAO", "4" )

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0040)
	  /*	Else
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf

			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0040) */
		EndIf
	EndIf
Next i

PMSX3Field("AF9_COMPOS", "X3_VISUAL","A")
PMSX3Field("AF9_PRODFA", "X3_FOLDER","5")
PMSX3Field("AF9_COMPUN", "X3_ORDEM","77")
PMSX3Field("AF9_COMPUN", "X3_FOLDER","1")
PMSX3Field("AF9_COMPUN", "X3_WHEN","AF8ComAJT(AF8->AF8_PROJET)")
PMSX3Field("AF9_COMPOS", "X3_WHEN","!AF8ComAJT(AF8->AF8_PROJET)")
PMSX3Field("AF9_PRODUC", "X3_ORDEM","78")
PMSX3Field("AF9_QTDEQP", "X3_ORDEM","79")
PMSX3Field("AF9_PRODUN", "X3_ORDEM","80")
PMSX3Field("AF9_TIPO  ", "X3_ORDEM","81")
PMSX3Field("AF9_ESPECI", "X3_ORDEM","82")
PMSX3Field("AF9_UNIT  ", "X3_ORDEM","83")
PMSX3Field("AF9_FIX   ", "X3_ORDEM","84")
PMSX3Field("AF9_TRTSEC", "X3_ORDEM","85")
PMSX3Field("AF9_BCOMPO", "X3_ORDEM","86")
PMSX3Field("AF9_TPPRDE", "X3_ORDEM","87")
PMSX3Field("AF9_UNIBDI", "X3_ORDEM","88")
PMSX3Field("AF9_TPQUAN", "X3_ORDEM","89")
PMSX3Field("AF9_TPQUAN", "X3_WHEN","AF8ComAJT(AF8->AF8_PROJET)")
PMSX3Field("AF9_TPQUAN", "X3_RELACAO",'"2"')
PMSX3Field("AF9_UM",     "X3_WHEN","Empty( M->AF9_COMPUN )")
PMSX3Field("AF9_UM",     "X3_RESERV","“€")
PMSX3Field("AF9_FERRAM", "X3_VALID" ,"Positivo() .AND. ExecTemplate('CCTAF9Calc',.F.,.F.,{ 1 })") // CCTAF9Calc()
PMSX3Field("AF9_FERRAM", "X3_FOLDER","1")
PMSX3Field("AF9_VALFER", "X3_FOLDER","1")

PMSX3Field("AF8_USAAJT", "X3_WHEN","INCLUI")

PMSX3Field("AF8_USAAJT", "X3_USADO","€€€€€€€€€€€€€€ ")
PMSX3Field("AF9_COMPUN", "X3_USADO","€€€€€€€€€€€€€€ ")

PMSX3Field("AF9_COMPUN","X3_F3","AEG001")// Substitui "AJT001" por "AEG"
PMSX3Field("AF9_COMPUN","X3_FOLDER","1") // Apresenta o campo na pasta dados da tarefa
PMSX3Field("AF8_USAAJT","X3_FOLDER","1") // Apresenta o campo na pasta dados do projeto

PMSX3Field( "AJZ_CUSTD",  "X3_WHEN", "PA016Vld( 'AJZ_CUSTD' )"  )
PMSX3Field( "AJZ_POTENC", "X3_WHEN", "PA016Vld( 'AJZ_POTENC' )" )
PMSX3Field( "AJZ_VIDAUT", "X3_WHEN", "PA016Vld( 'AJZ_VIDAUT' )" )
PMSX3Field( "AJZ_HORANO", "X3_WHEN", "PA016Vld( 'AJZ_HORANO' )" )
PMSX3Field( "AJZ_AQUISI", "X3_WHEN", "PA016Vld( 'AJZ_AQUISI' )" )
PMSX3Field( "AJZ_JUROS",  "X3_WHEN", "PA016Vld( 'AJZ_JUROS' )"  )
PMSX3Field( "AJZ_DEPREC", "X3_WHEN", "PA016Vld( 'AJZ_DEPREC' )" )
PMSX3Field( "AJZ_VALCOM", "X3_WHEN", "PA016Vld( 'AJZ_VALCOM' )" )
PMSX3Field( "AJZ_MANUT",  "X3_WHEN", "PA016Vld( 'AJZ_MANUT' )"  )
PMSX3Field( "AJZ_MATERI", "X3_WHEN", "PA016Vld( 'AJZ_MATERI' )" )
PMSX3Field( "AJZ_MDO",    "X3_WHEN", "PA016Vld( 'AJZ_MDO' )"    )
PMSX3Field( "AJZ_TPCUSD", "X3_WHEN", "PA016Vld( 'AJZ_TPCUSD' )" )
PMSX3Field( "AJZ_TPCUSI", "X3_WHEN", "PA016Vld( 'AJZ_TPCUSI' )" )
PMSX3Field( "AJZ_RESIDU", "X3_WHEN", "PA016Vld( 'AJZ_RESIDU' )" )
PMSX3Field( "AJZ_COEFMA", "X3_WHEN", "PA016Vld( 'AJZ_COEFMA' )" )
PMSX3Field( "AJZ_COMBUS", "X3_WHEN", "PA016Vld( 'AJZ_COMBUS' )" )
PMSX3Field( "AJZ_CUSTIM", "X3_WHEN", "PA016Vld( 'AJZ_CUSTIM' )" )
PMSX3Field( "AJZ_CALCTR", "X3_WHEN", "M->AJZ_GRORGA$'F*A'.AND.M->AJZ_TPPARC$'12'" )
PMSX3Field( "AJZ_PRODUT", "X3_WHEN", "Empty(M->AJZ_RECURS)" )
PMSX3Field( "AJZ_RECURS", "X3_WHEN", "Empty(M->AJZ_PRODUT)" )
PMSX3Field( "AJZ_TPPARC", "X3_WHEN", "M->AJZ_GRORGA=='A'" )

//PMSX3Field( "AEN_SUBCOM", "X3_F3", "AEN001" )
PMSX3Field( "AEN_SUBCOM", "X3_F3", "AEG001" )

PMSX3Field( "AEL_PLANEJ", "X3_VALID",	"" )
PMSX3Field( "AEL_PLANEJ", "X3_RELACAO",	"" )
PMSX3Field( "AEL_PLANEJ", "X3_CBOX",	"" )
PMSX3Field( "AEL_PLANEJ", "X3_CBOXSPA",	"" )
PMSX3Field( "AEL_PLANEJ", "X3_CBOXENG",	"" )

PMSX3Field( "AEL_HRPROD", "X3_VALID",	"(Vazio() .Or. Positivo()) .AND. PmaVldFldHr( 'AEL_INSUMO', M->AEL_HRPROD )" )
PMSX3Field( "AEL_HRIMPR", "X3_VALID",	"(Vazio() .Or. Positivo()) .AND. PmaVldFldHr( 'AEL_INSUMO', M->AEL_HRIMPR )" )

PMSX3Field( "AJX_SUBCOM", "X3_VALID",	"Pma205CpyComp( M->AJT_PROJET, M->AJT_REVISA, M->AJX_SUBCOM )" )

PMSX3Field( "AJZ_MCUSTD", "X3_RESERV",	"‡€" )
PMSX3Field( "AJY_MCUSTD", "X3_RESERV",	"‡€" )
PMSX3Field( "AJY_PRODUT", "X3_WHEN", "Empty(M->AJY_RECURS)" )
PMSX3Field( "AJY_RECURS", "X3_WHEN", "Empty(M->AJY_PRODUT)" )
PMSX3Field( "AJY_TPPARC", "X3_WHEN", "M->AJY_GRORGA=='A'" )

PMSX3Field( "AEH_INSUMO", "X3_F3",	"AJZ001" )

PMSX3Field( "AEJ_SUBCOM", "X3_F3",	"AEG001" )

PMSX3Field("AEG_UM",     "X3_RESERV","“€")

PMSX3Field("AJT_UM",     "X3_RESERV","“€")

// 2009.09.23 - Quantidade
PMSX3Field( "AEH_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEH_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AEJ_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEJ_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AEK_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEK_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AEL_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEL_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AEM_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEM_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AEN_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AEN_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AJU_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AJU_QUANT" , "X3_DECIMAL",  6 )
PMSX3Field( "AJX_QUANT" , "X3_TAMANHO", 14 )
PMSX3Field( "AJX_QUANT" , "X3_DECIMAL",  6 )

PMSX3Field( "AJY_GRORGA", "X3_WHEN", "INCLUI" )
PMSX3Field( "AJZ_GRORGA", "X3_WHEN", "INCLUI" )
PMSX3Field( "AEH_GRORGA", "X3_WHEN", "INCLUI" )
PMSX3Field( "AEL_GRORGA", "X3_WHEN", "INCLUI" )
PMSX3Field( "AJU_GRORGA", "X3_WHEN", "INCLUI" )
PMSX3Field( "AEH_GRORGA", "X3_CONTEXT", "R" )
PMSX3Field( "AEL_GRORGA", "X3_CONTEXT", "R" )
PMSX3Field( "AJU_GRORGA", "X3_CONTEXT", "R" )

PMSX3Field( "AEL_GRORGA", "X3_RELACAO", "IIf(!INCLUI,Posicione('AJZ',1,xFilial('AJZ')+AEL->AEL_INSUMO,'AJZ_GRORGA'),'')" )

PMSX3Field( "AJY_GRORGA", "X3_RESERV" , "“€")
PMSX3Field( "AJZ_GRORGA", "X3_RESERV" , "“€")

PMSX3Field( "AEJ_SUBCOM", "X3_VALID"  , "AEJChkLoop(M->AEJ_SUBCOM, M->AEG_COMPUN).And.ExistCpo('AEG')")
PMSX3Field( "AJX_SUBCOM", "X3_VALID"  , "AJXChkLoop(M->AJT_PROJET,M->AJT_REVISA,M->AJX_SUBCOM,M->AJT_COMPUN).And.Pma205CpyComp(M->AJT_PROJET,M->AJT_REVISA,M->AJX_SUBCOM)")

PMSX3Field( "AJU_CUSPRD", "X3_RELACAO", "IIf(!INCLUI,Posicione('AJY',1,xFilial('AJY')+AJU->(AJU_PROJET+AJU_REVISA+AJU_INSUMO),'AJY_CUSTD'),0)")
PMSX3Field( "AJU_CUSIMP", "X3_RELACAO", "IIf(!INCLUI,Posicione('AJY',1,xFilial('AJY')+AJU->(AJU_PROJET+AJU_REVISA+AJU_INSUMO),'AJY_CUSTIM'),0)")

PMSX3Field( "AEM_DESCRI", "X3_RELACAO", "")
PMSX3Field( "AEM_UM"    , "X3_RELACAO", "")


PMSX3Field("AF9_PRODUC" , "X3_ORDEM","78")

PMSX3Field("AJY_GRUPO"  , "X3_ORDEM","14")
PMSX3Field("AJY_BCOMPO" , "X3_ORDEM","15")
PMSX3Field("AJY_DATREF" , "X3_ORDEM","16")
PMSX3Field("AJY_CUSTD"  , "X3_ORDEM","17")
PMSX3Field("AJY_MCUSTD" , "X3_ORDEM","18")
PMSX3Field("AJY_POTENC" , "X3_ORDEM","19")
PMSX3Field("AJY_VIDAUT" , "X3_ORDEM","20")
PMSX3Field("AJY_HORANO" , "X3_ORDEM","21")
PMSX3Field("AJY_CALCTR" , "X3_ORDEM","22")
PMSX3Field("AJY_AQUISI" , "X3_ORDEM","23")
PMSX3Field("AJY_RESIDU" , "X3_ORDEM","24")
PMSX3Field("AJY_DEPREC" , "X3_ORDEM","25")
PMSX3Field("AJY_TXDEPR" , "X3_ORDEM","26")
PMSX3Field("AJY_TPJUR"  , "X3_ORDEM","27")
PMSX3Field("AJY_JUROS"  , "X3_ORDEM","28")
PMSX3Field("AJY_VLJURO" , "X3_ORDEM","29")
PMSX3Field("AJY_MANUT"  , "X3_ORDEM","30")
PMSX3Field("AJY_COEFMA" , "X3_ORDEM","31")
PMSX3Field("AJY_VALCOM" , "X3_ORDEM","32")
PMSX3Field("AJY_COMBUS" , "X3_ORDEM","33")
PMSX3Field("AJY_MATERI" , "X3_ORDEM","34")
PMSX3Field("AJY_MDO"    , "X3_ORDEM","35")
PMSX3Field("AJY_GRORGA" , "X3_ORDEM","36")
PMSX3Field("AJY_CUSTIM" , "X3_ORDEM","37")
PMSX3Field("AJY_TPCUSD" , "X3_ORDEM","38")
PMSX3Field("AJY_TPCUSI" , "X3_ORDEM","39")
PMSX3Field("AJY_TPPARC" , "X3_ORDEM","40")


PMSX3Field("AJZ_GRUPO"  , "X3_ORDEM","12")
PMSX3Field("AJZ_BCOMPO" , "X3_ORDEM","13")
PMSX3Field("AJZ_DATREF" , "X3_ORDEM","14")
PMSX3Field("AJZ_CUSTD"  , "X3_ORDEM","15")
PMSX3Field("AJZ_MCUSTD" , "X3_ORDEM","16")
PMSX3Field("AJZ_POTENC" , "X3_ORDEM","17")
PMSX3Field("AJZ_VIDAUT" , "X3_ORDEM","18")
PMSX3Field("AJZ_HORANO" , "X3_ORDEM","19")
PMSX3Field("AJZ_CALCTR" , "X3_ORDEM","20")
PMSX3Field("AJZ_AQUISI" , "X3_ORDEM","21")
PMSX3Field("AJZ_RESIDU" , "X3_ORDEM","22")
PMSX3Field("AJZ_DEPREC" , "X3_ORDEM","23")
PMSX3Field("AJZ_TXDEPR" , "X3_ORDEM","24")
PMSX3Field("AJZ_TPJUR"  , "X3_ORDEM","25")
PMSX3Field("AJZ_JUROS"  , "X3_ORDEM","26")
PMSX3Field("AJZ_VLJURO" , "X3_ORDEM","27")
PMSX3Field("AJZ_MANUT"  , "X3_ORDEM","28")
PMSX3Field("AJZ_COEFMA" , "X3_ORDEM","29")
PMSX3Field("AJZ_VALCOM" , "X3_ORDEM","30")
PMSX3Field("AJZ_COMBUS" , "X3_ORDEM","31")
PMSX3Field("AJZ_MATERI" , "X3_ORDEM","32")
PMSX3Field("AJZ_MDO"    , "X3_ORDEM","33")
PMSX3Field("AJZ_GRORGA" , "X3_ORDEM","34")
PMSX3Field("AJZ_CUSTIM" , "X3_ORDEM","35")
PMSX3Field("AJZ_TPCUSD" , "X3_ORDEM","36")
PMSX3Field("AJZ_TPCUSI" , "X3_ORDEM","37")
PMSX3Field("AJZ_TPPARC" , "X3_ORDEM","38")

PMSX3Field("AEL_PLANEJ" , "X3_VISUAL", "V" )
PMSX3Field("AEN_PLANEJ" , "X3_VISUAL", "V" )

PMSX3Field("AJZ_BCOMPO" , "X3_RESERV","“€")
PMSX3Field("AJY_BCOMPO" , "X3_RESERV","“€")

PMSX3Field( "AEJ_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AEL_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AEH_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AEN_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AJX_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AJU_QUANT" , "X3_VALID" , "Vazio() .Or. Positivo()")
PMSX3Field( "AJX_QUANT" , "X3_RESERV","šÀ")
PMSX3Field( "AEJ_QUANT" , "X3_RESERV","šÀ")
PMSX3Field( "AJZ_BCOMPO", "X3_VALID" , "ExistCpo('AJW')")
PMSX3Field( "AJZ_BCOMPO", "X3_F3"    , "AJW")
PMSX3Field( "AJY_BCOMPO", "X3_VALID" , "ExistCpo('AJW')")
PMSX3Field( "AJY_BCOMPO", "X3_F3"    , "AJW")
PMSX3Field( "AEG_BCOMPO", "X3_VALID" , "ExistCpo('AJW')")
PMSX3Field( "AEG_BCOMPO", "X3_F3"    , "AJW")
PMSX3Field( "AJT_BCOMPO", "X3_VALID" , "ExistCpo('AJW')")
PMSX3Field( "AJT_BCOMPO", "X3_F3"    , "AJW")
PMSX3Field( "AF9_BCOMPO", "X3_VALID" , 'Vazio().Or.IIf(AF8ComAJT(AF8->AF8_PROJET),ExistCpo("AJW"),ExistCpo("SX5","I6"+M->AF9_BCOMPO))')
PMSX3Field( "AF9_BCOMPO", "X3_F3"    , "AJW_I6")

PMSX3Field( "AEN_QUANT" , "X3_RELACAO","")

PMSX3Field( "AEK_SUBCOD", "X3_WHEN"   , "!empty(GdFieldGet('AEK_TPPARC'))" )
PMSX3Field( "AEM_SUBINS", "X3_WHEN"   , "!empty(GdFieldGet('AEM_TPPARC'))" )
PMSX3Field( "AJU_INSUMO", "X3_VALID"  , "Pma204CpyComp(M->AJT_PROJET,M->AJT_REVISA,M->AJU_INSUMO).And.ExistCpo('AJZ')")
PMSX3Field( "AEL_INSUMO", "X3_VALID"  , "ExistChav('AEL').And.ExistCpo('AJZ')")

PMSX3Field( "AJW_CODIGO", "X3_RESERV","“€")
PMSX3Field( "AEN_SUBCOM", "X3_RESERV","“€")

PMSX3Field( "AEL_QTOT"  , "X3_RESERV","”À")
PMSX3Field( "AEL_VALENC", "X3_RESERV","”À")
PMSX3Field( "AEL_PADSAL", "X3_RESERV","”À")
PMSX3Field( "AEL_QUANT" , "X3_RESERV","”À")
PMSX3Field( "AEN_QUANT" , "X3_RESERV","”À")

PMSX3Field( "AJY_TXDEPR", "X3_RELACAO", "0")
PMSX3Field( "AJY_COEFMA", "X3_RELACAO", "IIf(INCLUI,0,AJY->AJY_COEFMA)")
PMSX3Field( "AJZ_TXDEPR", "X3_RELACAO", "0")
PMSX3Field( "AJZ_COEFMA", "X3_RELACAO", "IIf(INCLUI,0,AJZ->AJZ_COEFMA)")
PMSX3Field( "AF9_PRODUC", "X3_RELACAO", "1")
PMSX3Field( "AEG_PRODUC", "X3_RELACAO", "1")
PMSX3Field( "AJT_PRODUC", "X3_RELACAO", "1")

PMSX3Field( "AF9_PRODUC", "X3_VALID"  , "Positivo().And.NaoVazio()")
PMSX3Field( "AEG_PRODUC", "X3_VALID"  , "Positivo().And.NaoVazio()")
PMSX3Field( "AJT_PRODUC", "X3_VALID"  , "Positivo().And.NaoVazio()")

PMSX3Field( "AEM_SUBINS", "X3_VALID"  , "PA204VldCod() .And. ExistCpo('AJZ') .And. Pma204CpyComp( M->AJY_PROJET, M->AJY_REVISA, M->AEM_SUBINS )")

dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(DbSeek("AEM_DESCRI"))
	RecLock("SX3",.F.)
	X3_RELACAO := ''
	dbCommit()
	MsUnLock()
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(DbSeek("AEM_UM"))
	RecLock("SX3",.F.)
	X3_RELACAO := ''
	dbCommit()
	MsUnLock()
EndIf

// 2008.11.25 - Composição Auxiliar - Início
dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(DbSeek("AF8_USAAJT"))
	i:=SX3->X3_ORDEM
	j:=0

	dbSetOrder(1)
	SX3->( DbSeek("AF801") )
	While ! SX3->(EOF()) .And. SX3->X3_ARQUIVO == "AF8"
		If SX3->X3_CAMPO != "AF8_USAAJT"
			cUltiOrde := SX3->X3_ORDEM
			If SX3->X3_ORDEM == i
				j:=-1
			EndIf
		EndIf
		SX3->( DbSkip() )
	EndDo

	If j == -1
		cUltiOrde := Soma1(cUltiOrde)

		If PMSX3Field("AF8_USAAJT", "X3_ORDEM",cUltiOrde)
			lSX3 := .T.
			cAlias += "/AF8"
			aAdd(aArqUpd,"AF8")
		EndIf
	EndIf
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(DbSeek("AF9_COMPUN"))
	i:=SX3->X3_ORDEM
	j:=0

	dbSetOrder(1)
	SX3->( DbSeek("AF901") )
	While ! SX3->(EOF()) .And. SX3->X3_ARQUIVO == "AF9"
		If SX3->X3_CAMPO != "AF9_COMPUN"
			cUltiOrde := SX3->X3_ORDEM
			If SX3->X3_ORDEM == i
				j:=-1
			EndIf
		EndIf
		SX3->( DbSkip() )
	EndDo

	If j == -1
		cUltiOrde := Soma1(cUltiOrde)
		If PMSX3Field("AF9_COMPUN","X3_ORDEM",cUltiOrde)
			lSX3 := .T.
			cAlias += "/AF9"
			aAdd(aArqUpd, "AF9")
		EndIf
	EndIf
EndIf

aAuxAtu := { "AFK_PRDDE", "AFK_PRDATE" }
DbSelectArea("SX3")
SX3->( DbSetOrder( 2 ) )
For nx := 1 To Len( aAuxAtu )
	If SX3->( DbSeek( aAuxAtu[nx] ) )
		If !( "AF8COMAJT" $ Upper( SX3->X3_WHEN ) )
			RecLock( "SX3" )
			SX3->X3_WHEN := "!AF8ComAJT( M->AFK_PROJET )"
		EndIf
	EndIf
Next

// 2008.11.25 - Composição Auxiliar - Fim

PMSX3Field( "AF8_DEPREC", "X3_FOLDER" , " ")
PMSX3Field( "AF8_JUROS" , "X3_FOLDER" , " ")
PMSX3Field( "AF8_MANUT" , "X3_FOLDER" , " ")
PMSX3Field( "AF8_MDO"   , "X3_FOLDER" , " ")
PMSX3Field( "AF8_MATERI", "X3_FOLDER" , " ")
PMSX3Field( "AF8_USAAJT", "X3_FOLDER" , " ")


/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX3
	cTexto := STR0041 + " " + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX5 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)
			
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0042)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX6 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI X6_PYME

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

If (cPaisLoc == "BRA")
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Else
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0043)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

If lSX6
	cTexto := STR0044 + " " + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSX7 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ""
Local cTexto  := ""

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
EndIf

////Atualizado em 02/02/2009
Aadd(aSX7,{"AJU_INSUMO","001","AJY->AJY_DESC"														,"AJU_DESCRI"  	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","002","AJY->AJY_UM"															,"AJU_UM"		,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","003","AJY->AJY_CUSTD"														,"AJU_CUSTD"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","004","AJY->AJY_SEGUM"														,"AJU_SEGUM"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","005","GetMv('MV_SIMB'+AJY->AJY_MCUSTD)"									,"AJU_SIMBCS"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","!AJY->(Eof())","S"})
Aadd(aSX7,{"AJU_INSUMO","006","AJY->AJY_TIPO"														,"AJU_TIPO"		,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","007","AJY->AJY_PRIORI"														,"AJU_PRIORI"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","008","AJY->AJY_CUSTIM"														,"AJU_CUSIMP"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","","S"})
Aadd(aSX7,{"AJU_INSUMO","009","AJY->AJY_GRORGA"														,"AJU_GRORGA"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","",""})
Aadd(aSX7,{"AJU_INSUMO","010","AJY->AJY_CUSTIM"														,"AJU_CUSIMP"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_INSUMO","011","AJY->AJY_CUSTD"														,"AJU_CUSPRD"	,"P","S","AJY",1,"xFilial('AJY') + M->(AJT_PROJET + AJT_REVISA) + M->AJU_INSUMO","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_INSUMO","012","0"																	,"AJU_CUSPRD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')!='A'",""})
Aadd(aSX7,{"AJU_INSUMO","013","0"																	,"AJU_HRPROD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')!='A'",""})
Aadd(aSX7,{"AJU_INSUMO","014","0"																	,"AJU_CUSIMP"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')!='A'",""})
Aadd(aSX7,{"AJU_INSUMO","015","0"																	,"AJU_HRIMPR"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')!='A'",""})
Aadd(aSX7,{"AJU_INSUMO","016","1"                                                                   ,"AJU_HRPROD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_INSUMO","017","PmsCalcCCTHr()"														,"AJU_CUSTD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_HRPROD","001","PmsVldHr( M->AJU_INSUMO, M->AJT_TIPO, M->AJU_HRPROD, M->AJU_HRIMPR )","AJU_HRIMPR"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_HRPROD","002","PmsCalcCCTHr()"														,"AJU_CUSTD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_HRIMPR","001","PmsVldHr( M->AJU_INSUMO, M->AJT_TIPO, M->AJU_HRIMPR, M->AJU_HRPROD )","AJU_HRPROD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})
Aadd(aSX7,{"AJU_HRIMPR","002","PmsCalcCCTHr()"														,"AJU_CUSTD"	,"P","N","",0,"","GdFieldGet('AJU_GRORGA')=='A'",""})


Aadd(aSX7,{"AJT_PROJET","001","AF8->AF8_REVISA","AJT_REVISA","P","S","AF8",1,"xFilial('AF8')+M->AJT_PROJET","","S"})

Aadd(aSX7,{"AJY_PROJET","001","PmsRevAtu(M->AJY_PROJET)","AJY_REVISA","P","N","",0,"","","S"})

Aadd(aSX7,{"AJX_SUBCOM","001","AJT->AJT_DESCRI"                                                ,"AJX_DESCRI","P","S","AJT",2,"xFilial('AJT')+M->AJT_PROJET+M->AJT_REVISA+M->AJX_SUBCOM","",""})
Aadd(aSX7,{"AJX_SUBCOM","002","PmsCusAJT(AJT->AJT_PROJET, AJT->AJT_REVISA, AJT->AJT_COMPUN, 1)","AJX_CUSTO" ,"P","S","AJT",2,"xFilial('AJT')+M->AJT_PROJET+M->AJT_REVISA+M->AJX_SUBCOM","",""})
Aadd(aSX7,{"AJX_SUBCOM","003","AJT->AJT_UM"                                                    ,"AJX_UM"    ,"P","S","AJT",2,"xFilial('AJT')+M->AJT_PROJET+M->AJT_REVISA+M->AJX_SUBCOM","",""})
Aadd(aSX7,{"AJX_QUANT" ,"001","M->AJX_QUANT * M->AJX_CUSTO"                                    ,"AJX_CUSIT" ,"P","N","",0,"","",""})

////Atualizado em 10/02/2009
////Gatilhos disparados pelo campo "PRODUTO", preenchido
////21/09/09 Removidos gatilho do AJZ_RECURS

// inicio orizio
Aadd(aSX7,{"AJZ_AQUISI","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_AQUISI','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_AQUISI","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJZ_AQUISI','AJZ_MANUT'})","AJZ_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_AQUISI","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_AQUISI','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_AQUISI","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_AQUISI','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_AQUISI","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_AQUISI','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_COEFMA","001","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJZ_COEFMA','AJZ_MANUT'})","AJZ_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_COEFMA","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_COEFMA','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})                          
//Aadd(aSX7,{"AJZ_COEFMA","003","M->AJZ_MANUT + CCTCustoParc( aHeaderCM, aColsCM, 'AEK' )[3]","AJZ_MANUT","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_COMBUS","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_COMBUS','AJZ_MATERI'})","AJZ_MATERI","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_COMBUS","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_COMBUS','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_DEPREC","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_DEPREC','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_DEPREC","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_DEPREC','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_DEPREC","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_DEPREC','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})                             

Aadd(aSX7,{"AJZ_HORANO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_HORANO','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_HORANO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJZ_HORANO','AJZ_MANUT'})","AJZ_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_HORANO","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_HORANO','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_HORANO","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_HORANO','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_HORANO","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_HORANO','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_JUROS","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_JUROS','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_JUROS","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_JUROS','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_JUROS","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_JUROS','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_JUROS","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_JUROS','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_MANUT","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_MANUT','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_MATERI","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_MATERI','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_MDO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_MDO','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_MDO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_MDO','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_POTENC","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_POTENC','AJZ_MATERI'})","AJZ_MATERI","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_POTENC","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_POTENC','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_RESIDU","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_RESIDU','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_RESIDU","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJZ_RESIDU','AJZ_MANUT'})","AJZ_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_RESIDU","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_RESIDU','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_RESIDU","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_RESIDU','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_RESIDU","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_RESIDU','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_VALCOM","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_VALCOM','AJZ_MATERI'})","AJZ_MATERI","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_VIDAUT","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_VIDAUT','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_VIDAUT","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJZ_VIDAUT','AJZ_MANUT'})","AJZ_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_VIDAUT","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_VIDAUT','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_VIDAUT","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_VIDAUT','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_VIDAUT","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_VIDAUT','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})              

Aadd(aSX7,{"AJZ_VLJURO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_VLJURO','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_VLJURO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_VLJURO','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJZ_TXDEPR","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_TXDEPR','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
// fim orizio
Aadd(aSX7,{"AJZ_TXDEPR","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_TXDEPR','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_TXDEPR","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_TXDEPR','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_TXDEPR","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJZ_TXDEPR','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})                             

Aadd(aSX7,{"AJZ_TPJUR" ,"001","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJZ_JUROS','AJZ_VLJURO'})","AJZ_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_TPJUR" ,"002","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJZ_TPJUR','AJZ_DEPREC'})","AJZ_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_TPJUR" ,"003","ExecTemplate('CCTTrigg',.F.,.F.,{'' ,'AJZ_TPJUR','AJZ_CUSTD'})" ,"AJZ_CUSTD" ,"P","N","",0,"","","T"})
Aadd(aSX7,{"AJZ_TPJUR" ,"004","ExecTemplate('CCTTrigg',.F.,.F.,{'' ,'AJZ_TPJUR','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

//Gatilhos para calculo do insumo do projeto -- 17/07/2009
////Gatilhos preenchidos pelo campo "RECURSO", quando preenchido
// Removidos gatilhos dos campos PRODUTO e RECURSO -- 22/09/09

// inicio orizio
Aadd(aSX7,{"AJY_AQUISI","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_AQUISI','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_AQUISI","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJY_AQUISI','AJY_MANUT'})","AJY_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_AQUISI","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_AQUISI','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_AQUISI","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_AQUISI','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_AQUISI","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_AQUISI','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_COEFMA","001","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJY_COEFMA','AJY_MANUT'})","AJY_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_COEFMA","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_COEFMA','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})                          

Aadd(aSX7,{"AJY_COMBUS","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_COMBUS','AJY_MATERI'})","AJY_MATERI","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_COMBUS","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_COMBUS','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_DEPREC","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_DEPREC','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_DEPREC","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_DEPREC','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_DEPREC","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_DEPREC','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})                             

Aadd(aSX7,{"AJY_HORANO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_HORANO','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_HORANO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJY_HORANO','AJY_MANUT'})","AJY_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_HORANO","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_HORANO','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_HORANO","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_HORANO','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_HORANO","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_HORANO','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_JUROS","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_JUROS','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_JUROS","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_JUROS','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_JUROS","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_JUROS','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_JUROS","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_JUROS','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_MANUT","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_MANUT','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_MATERI","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_MATERI','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_MDO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_MDO','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_MDO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_MDO','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_POTENC","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_POTENC','AJY_MATERI'})","AJY_MATERI","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_POTENC","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_POTENC','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_RESIDU","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_RESIDU','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_RESIDU","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJY_RESIDU','AJY_MANUT'})","AJY_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_RESIDU","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_RESIDU','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_RESIDU","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_RESIDU','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_RESIDU","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_RESIDU','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_VALCOM","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_VALCOM','AJY_MATERI'})","AJY_MATERI","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_VIDAUT","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_VIDAUT','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_VIDAUT","002","ExecTemplate('CCTTrigg',.F.,.F.,{'M','AJY_VIDAUT','AJY_MANUT'})","AJY_MANUT ","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_VIDAUT","003","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_VIDAUT','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_VIDAUT","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_VIDAUT','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_VIDAUT","005","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_VIDAUT','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})              

Aadd(aSX7,{"AJY_VLJURO","001","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_VLJURO','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_VLJURO","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_VLJURO','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AJY_TXDEPR","001","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_TXDEPR','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
// fim orizio
Aadd(aSX7,{"AJY_TXDEPR","002","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_TXDEPR','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_TXDEPR","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_TXDEPR','AJY_CUSTD'})","AJY_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_TXDEPR","004","ExecTemplate('CCTTrigg',.F.,.F.,{'','AJY_TXDEPR','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})                             

Aadd(aSX7,{"AJY_TPJUR" ,"001","ExecTemplate('CCTTrigg',.F.,.F.,{'J','AJY_TPJUR','AJY_VLJURO'})","AJY_VLJURO","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_TPJUR" ,"002","ExecTemplate('CCTTrigg',.F.,.F.,{'D','AJY_TPJUR','AJY_DEPREC'})","AJY_DEPREC","P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_TPJUR" ,"003","ExecTemplate('CCTTrigg',.F.,.F.,{'' ,'AJY_TPJUR','AJY_CUSTD'})" ,"AJY_CUSTD" ,"P","N","",0,"","","T"})
Aadd(aSX7,{"AJY_TPJUR" ,"004","ExecTemplate('CCTTrigg',.F.,.F.,{'' ,'AJY_TPJUR','AJY_CUSTIM'})","AJY_CUSTIM","P","N","",0,"","","T"})

//Atualizado em 14/05/2009
//Atualizado em 23/09/2009
Aadd(aSX7,{"AEH_INSUMO","001","AJZ->AJZ_DESC"                                                       ,"AEH_DESCRI","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","002","AJZ->AJZ_UM"                                                         ,"AEH_UM"    ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","003","AJZ->AJZ_CUSTD"                                                      ,"AEH_CUSTD" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","004","AJZ->AJZ_SEGUM"                                                      ,"AEH_SEGUM" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","005","GetMv('MV_SIMB'+AJZ->AJZ_MCUSTD)"                                    ,"AEH_SIMBCS","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","! AJZ->(Eof())","S"})
Aadd(aSX7,{"AEH_INSUMO","006","AJZ->AJZ_TIPO"                                                       ,"AEH_TIPO"  ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","007","AJZ->AJZ_PRIORI"                                                     ,"AEH_PRIORI","P","S","AJZ",1,"XFILIAL('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","008","AJZ->AJZ_DESC"                                                       ,"AEH_DESCRI","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","Empty(GdFieldGet('AEH_DESC'))","S"})
Aadd(aSX7,{"AEH_INSUMO","009","AJZ->AJZ_CUSTD"                                                      ,"AEH_CUSTD" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","GdFieldGet('AEH_CUSTD') == 0","S"})
Aadd(aSX7,{"AEH_INSUMO","010","GetMv('MV_SIMB'+AJZ->AJZ_MCUSTD)"                                    ,"AEH_SIMBCS","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","! AJZ->(Eof())","S"})
Aadd(aSX7,{"AEH_INSUMO","011","AJZ->AJZ_GRORGA"                                                     ,"AEH_GRORGA","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","",""})
Aadd(aSX7,{"AEH_INSUMO","012","AJZ->AJZ_CUSTIM"                                                     ,"AEH_CUSIMP","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","","S"})
Aadd(aSX7,{"AEH_INSUMO","013","AJZ->AJZ_CUSTD"                                                      ,"AEH_CUSPRD","P","S","AJZ",1,"xFilial('AJZ')+M->AEH_INSUMO","GdFieldGet('AEH_GRORGA')=='A'","S"})
Aadd(aSX7,{"AEH_INSUMO","014","0"                                                                   ,"AEH_CUSPRD","P","N",""   ,0,""                            ,"GdFieldGet('AEH_GRORGA')!='A'","S"})
Aadd(aSX7,{"AEH_INSUMO","015","0"                                                                   ,"AEH_HRPROD","P","N",""   ,0,""                            ,"GdFieldGet('AEH_GRORGA')!='A'","S"})
Aadd(aSX7,{"AEH_INSUMO","016","1"                                                                   ,"AEH_HRPROD","P","N",""   ,0,""                            ,"GdFieldGet('AEH_GRORGA')=='A'","S"})
Aadd(aSX7,{"AEH_HRPROD","001","PmsVldHr( M->AEH_INSUMO, M->AEG_TIPO, M->AEH_HRPROD, M->AEH_HRIMPR )","AEH_HRIMPR","P","N",""   ,0,""                            ,"","S"})
Aadd(aSX7,{"AEH_HRPROD","002","PmsCalcCCTHr()"                                                      ,"AEH_CUSTD" ,"P","N",""   ,0,""                            ,"","S"})
Aadd(aSX7,{"AEH_HRIMPR","001","PmsVldHr( M->AEH_INSUMO, M->AEG_TIPO, M->AEH_HRIMPR, M->AEH_HRPROD )","AEH_HRPROD","P","N",""   ,0,""                            ,"GdFieldGet('AEH_GRORGA')=='A'","S"})
Aadd(aSX7,{"AEH_HRIMPR","002","PmsCalcCCTHr()"                                                      ,"AEH_CUSTD" ,"P","N",""   ,0,""                            ,"","S"})
//Aadd(aSX7,{"AEH_QUANT" ,"001","34567"                                                               ,"AEH_CSTITM","P","N",""   ,0,""                            ,"","S"})
//Aadd(aSX7,{"AEH_DMT"   ,"001","56789"                                                               ,"AEH_CSTITM","P","N",""   ,0,""                            ,"","S"})

Aadd(aSX7,{"AEJ_SUBCOM"	,"001","AEG->AEG_DESCRI","AEJ_DESCRI","P","S","AEG",1,"xFilial('AEG')+M->AEJ_SUBCOM","",""})
Aadd(aSX7,{"AEJ_SUBCOM"	,"002","ExecTemplate('CCTAEGCALC',.F.,.F.,{AEG->AEG_COMPUN, '2'})","AEJ_CUSTO","P","S","AEG",1,"xFilial('AEG')+M->AEJ_SUBCOM","",""})
Aadd(aSX7,{"AEJ_SUBCOM"	,"003","AEG->AEG_UM","AEJ_UM","P","S","AEG",1,"xFilial('AEG')+M->AEJ_SUBCOM","",""})

Aadd(aSX7,{"AEL_INSUMO","001","AJY->AJY_TIPO"                                                                                       ,"AEL_TIPO"  ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","002","AJZ->AJZ_TIPO"                                                                                       ,"AEL_TIPO"  ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","003","AJY->AJY_DESC"                                                                                       ,"AEL_DESCRI","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","004","AJZ->AJZ_DESC"                                                                                       ,"AEL_DESCRI","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","005","AJY->AJY_UM"                                                                                         ,"AEL_UM"    ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","006","AJZ->AJZ_UM"                                                                                         ,"AEL_UM"    ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","007","val(AJZ->AJZ_MCUSTD)"                                                                                ,"AEL_MOEDA" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","008",'GetNewPar("MV_SIMB"+AJZ->AJZ_MCUSTD,"")'                                                             ,"AEL_SIMBMO","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","009","A203GDCalcCust()"                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","010",'PMSCpoCoUn("AEL_CUSTD")'                                                                             ,"AEL_CUSTD" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","011","AJY->AJY_SEGUM"                                                                                      ,"AEL_SEGUM" ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","012","AJZ->AJZ_SEGUM"                                                                                      ,"AEL_SEGUM" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","013","AJY->AJY_GRORGA"                                                                                     ,"AEL_GRORGA","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","014","AJZ->AJZ_GRORGA"                                                                                     ,"AEL_GRORGA","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","015","0"                                                                                                   ,"AEL_HRPROD","P","N",""   ,1,""                                                        ,"GdFieldGet('AEL_GRORGA')!='A'"             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","016",'PMSCpoCoUn("AEL_CUSPRD")'                                                                            ,"AEL_CUSPRD","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","017",'PMSCpoCoUn("AEL_CUSIMP")'                                                                            ,"AEL_CUSIMP","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","018","0"                                                                                                   ,"AEL_PRODUC","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","019","0"                                                                                                   ,"AEL_QTOT"  ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","020",'PMSCpoCoUn("AEL_CUSIT")'                                                                             ,"AEL_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","021","0"                                                                                                   ,"AEL_NUMEQ" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","022","0"                                                                                                   ,"AEL_VALENC","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","023","0"                                                                                                   ,"AEL_PADSAL","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","024","AJY->AJY_AQUISI"                                                                                     ,"AEL_AQUISI","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","025","AJZ->AJZ_AQUISI"                                                                                     ,"AEL_AQUISI","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","026","AJY->AJY_COEFMA"                                                                                     ,"AEL_COEFMA","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","027","AJZ->AJZ_COEFMA"                                                                                     ,"AEL_COEFMA","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","028","AJY->AJY_COMBUS"                                                                                     ,"AEL_COMBUS","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","029","AJZ->AJZ_COMBUS"                                                                                     ,"AEL_COMBUS","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","030","AJY->AJY_DEPREC"                                                                                     ,"AEL_DEPREC","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","031","AJZ->AJZ_DEPREC"                                                                                     ,"AEL_DEPREC","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","032","AJY->AJY_HORANO"                                                                                     ,"AEL_HORANO","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","033","AJZ->AJZ_HORANO"                                                                                     ,"AEL_HORANO","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","034","AJY->AJY_JUROS"                                                                                      ,"AEL_JUROS" ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","035","AJZ->AJZ_JUROS"                                                                                      ,"AEL_JUROS" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","036","AJY->AJY_MANUT"                                                                                      ,"AEL_MANUT" ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","037","AJZ->AJZ_MANUT"                                                                                      ,"AEL_MANUT" ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","038","AJY->AJY_MATERI"                                                                                     ,"AEL_MATERI","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","039","AJZ->AJZ_MATERI"                                                                                     ,"AEL_MATERI","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","040","AJY->AJY_MDO"                                                                                        ,"AEL_MDO"   ,"P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","041","AJZ->AJZ_MDO"                                                                                        ,"AEL_MDO"   ,"P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","042","AJY->AJY_POTENC"                                                                                     ,"AEL_POTENC","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","043","AJZ->AJZ_POTENC"                                                                                     ,"AEL_POTENC","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","044","AJY->AJY_RESIDU"                                                                                     ,"AEL_RESIDU","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","045","AJZ->AJZ_RESIDU"                                                                                     ,"AEL_RESIDU","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","046","AJY->AJY_VALCOM"                                                                                     ,"AEL_VALCOM","P","S","AJY",1,"xFilial('AJY')+M->AF9_PROJET+M->AF9_REVISA+M->AEL_INSUMO","!AJY->(EOF())","S"})
Aadd(aSX7,{"AEL_INSUMO","047","AJZ->AJZ_VALCOM"                                                                                     ,"AEL_VALCOM","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","048","AJZ->AJZ_VIDAUT"                                                                                     ,"AEL_VIDAUT","P","S","AJZ",1,"xFilial('AJZ')+M->AEL_INSUMO"                            ,"AJY->(EOF())" ,"S"})
Aadd(aSX7,{"AEL_INSUMO","049","0"                                                                                                   ,"AEL_DMTX"  ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","050","0"                                                                                                   ,"AEL_CAPM3" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","051","0"                                                                                                   ,"AEL_VELO"  ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","052","0"                                                                                                   ,"AEL_TCDM"  ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","053","0"                                                                                                   ,"AEL_TPERC" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","054","0"                                                                                                   ,"AEL_TPTOT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","055","0"                                                                                                   ,"AEL_PHM3"  ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","056","0"                                                                                                   ,"AEL_CSTUNI","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","057","0"                                                                                                   ,"AEL_MT"    ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","058","0"                                                                                                   ,"AEL_EMPOLA","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","059",""                                                                                                    ,"AEL_RECPAI","P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_INSUMO","060",""                                                                                                    ,"AEL_GRPREC","P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEL_QUANT" ,"001","A203GDCalcCust()"                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_QUANT" ,"002",'PMSCpoCoUn("AEL_CUSTD")'                                                                             ,"AEL_CUSTD" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_QUANT" ,"003",'PMSCpoCoUn("AEL_CUSIT")'                                                                             ,"AEL_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEL_HRPROD","001","PmsVldHr( M->AEL_INSUMO, M->AF9_TIPO, M->AEL_HRPROD, M->AEL_HRIMPR )"                                ,"AEL_HRIMPR","P","N",""   ,0,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_HRPROD","002",'A203GDCalcCust()'                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_HRPROD","003",'PMSCpoCoUn("AEL_CUSTD")'                                                                             ,"AEL_CUSTD" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_HRPROD","004",'PMSCpoCoUn("AEL_CUSIT")'                                                                             ,"AEL_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEL_HRIMPR","001","PmsVldHr( M->AEL_INSUMO, M->AF9_TIPO, M->AEL_HRIMPR, M->AEL_HRPROD )"                                ,"AEL_HRPROD","P","N",""   ,0,""                                                        ,"GdFieldGet('AEL_GRORGA')=='A'",""})
Aadd(aSX7,{"AEL_HRIMPR","002","0"                                                                                                   ,"AEL_HRPROD","P","N",""   ,1,""                                                        ,"GdFieldGet('AEL_GRORGA')!='A'"             ,"S"})
Aadd(aSX7,{"AEL_HRIMPR","003",'A203GDCalcCust()'                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_HRIMPR","004",'PMSCpoCoUn("AEL_CUSTD")'                                                                             ,"AEL_CUSTD" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_HRIMPR","005",'PMSCpoCoUn("AEL_CUSIT")'                                                                             ,"AEL_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEL_DMT"   ,"001","A203GDCalcCust()"                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_DMT"   ,"002",'PMSCpoCoUn("AEL_CUSTD")'                                                                             ,"AEL_CUSTD" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEL_DMT"   ,"003",'PMSCpoCoUn("AEL_CUSIT")'                                                                             ,"AEL_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEN_SUBCOM","001","AJT->AJT_DESCRI"                                                                                     ,"AEN_DESCRI","P","S","AJT",2,"xFilial('AJT')+M->AF9_PROJET+M->AF9_REVISA+M->AEN_SUBCOM",""             ,"S"})
Aadd(aSX7,{"AEN_SUBCOM","002","AJT->AJT_UM"                                                                                         ,"AEN_UM"    ,"P","S","AJT",2,"xFilial('AJT')+M->AF9_PROJET+M->AF9_REVISA+M->AEN_SUBCOM",""             ,"S"})
Aadd(aSX7,{"AEN_SUBCOM","003","PmsCusAJT(M->AF9_PROJET, M->AF9_REVISA, M->AEN_SUBCOM, 1)"                                           ,"AEN_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEN_SUBCOM","004",'PmsCpoCoUn("AEN_CUSIT")'                                                                             ,"AEN_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEN_SUBCOM","005","A203GDCalcCust()"                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEN_QUANT" ,"001","PmsCusAJT(M->AF9_PROJET, M->AF9_REVISA, M->AEN_SUBCOM, 1)"                                           ,"AEN_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEN_QUANT" ,"002",'PmsCpoCoUn("AEN_CUSIT")'                                                                             ,"AEN_CUSIT" ,"P","N",""   ,1,""                                                        ,""             ,"S"})
Aadd(aSX7,{"AEN_QUANT" ,"003","A203GDCalcCust()"                                                                                    ,"AF9_CUSTO" ,"P","N",""   ,1,""                                                        ,""             ,"S"})

Aadd(aSX7,{"AEK_SUBCOD","001","AJZ->AJZ_DESC","AEK_DESCRI","P","S","AJZ",1,"xFilial('AJZ')+M->AEK_SUBCOD","","T"})
Aadd(aSX7,{"AEK_SUBCOD","002","AJZ->AJZ_UM","AEK_UM","P","S","AJZ",1,"xFilial('AJZ')+M->AEK_SUBCOD","","T"})
Aadd(aSX7,{"AEK_SUBCOD","003","AJZ->AJZ_CUSTD","AEK_UNITAR","P","S","AJZ",1,"xFilial('AJZ')+M->AEK_SUBCOD","","T"})
Aadd(aSX7,{"AEK_QUANT","001","M->AEK_UNITAR * M->AEK_QUANT","AEK_CSTITE","P","N","",1,"","","T"})
Aadd(aSX7,{"AEK_QUANT","002","ExecTemplate('CCTTrigg',.F.,.F.,{'','','AJZ_CUSTD'})","AJZ_CUSTD","P","N","",0,"","","T"})
Aadd(aSX7,{"AEK_QUANT","003","ExecTemplate('CCTTrigg',.F.,.F.,{'','','AJZ_CUSTIM'})","AJZ_CUSTIM","P","N","",0,"","","T"})

Aadd(aSX7,{"AEM_SUBINS","001","AJY->AJY_DESC"                                        ,"AEM_DESCRI","P","S","AJY",1,"xFilial('AJY')+AF8->AF8_PROJET+AF8->AF8_REVISA+M->AEM_SUBINS","","T"})
Aadd(aSX7,{"AEM_SUBINS","002","AJY->AJY_UM"                                          ,"AEM_UM"    ,"P","S","AJY",1,"xFilial('AJY')+AF8->AF8_PROJET+AF8->AF8_REVISA+M->AEM_SUBINS","","T"})
Aadd(aSX7,{"AEM_SUBINS","003","AJY->AJY_CUSTD"                                       ,"AEM_UNITAR","P","S","AJY",1,"xFilial('AJY')+AF8->AF8_PROJET+AF8->AF8_REVISA+M->AEM_SUBINS","","T"})
Aadd(aSX7,{"AEM_QUANT" ,"001","M->AEM_UNITAR * M->AEM_QUANT"                         ,"AEM_CSTITE","P","N",""   ,1,"","","T"})
Aadd(aSX7,{"AEM_QUANT" ,"002","ExecTemplate('CCTTrigg',.F.,.F.,{'','','AJY_CUSTD'})" ,"AJY_CUSTD" ,"P","N",""   ,0,"","","T"})
Aadd(aSX7,{"AEM_QUANT" ,"003","ExecTemplate('CCTTrigg',.F.,.F.,{'','','AJY_CUSTIM'})","AJY_CUSTIM","P","N",""   ,0,"","","T"})

Aadd(aSX7,{"AJT_QTDEQP","001","M->AJT_PRODUN*M->AJT_QTDEQP","AJT_PRODUC","P","N","",1,"","","T"})
Aadd(aSX7,{"AJT_PRODUN","001","M->AJT_PRODUN*M->AJT_QTDEQP","AJT_PRODUC","P","N","",1,"","","T"})
Aadd(aSX7,{"AJT_PRODUC","001","M->AJT_PRODUC/M->AJT_QTDEQP","AJT_PRODUN","P","N","",1,"","","T"})
Aadd(aSX7,{"AJT_PRODUC","002","ExecTemplate('CCTAJTCUST',.F.,.F.,{ 1,, 'AJT' })","AJT_CUSTO1","P","N","",1,"","","T"})

Aadd(aSX7,{"AEG_QTDEQP","001","M->AEG_PRODUN*M->AEG_QTDEQP"                     ,"AEG_PRODUC","P","N","",1,"","","T"})
Aadd(aSX7,{"AEG_PRODUN","001","M->AEG_PRODUN*M->AEG_QTDEQP"                     ,"AEG_PRODUC","P","N","",1,"","","T"})
Aadd(aSX7,{"AEG_PRODUC","001","M->AEG_PRODUC/M->AEG_QTDEQP"                     ,"AEG_PRODUN","P","N","",1,"","","T"})
Aadd(aSX7,{"AEG_PRODUC","002","ExecTemplate('CCTAEGCUST',.F.,.F.,{ 1,, 'AEG' })","AEG_CUSTO1","P","N","",1,"","","T"})

Aadd(aSX7,{"AF9_PRODUC","003","ExecTemplate('CCTAF9Calc',.F.,.F.,{ 1 })"        ,"AF9_CUSTO" ,"P","N","",1,"","","T"})

dbSelectArea("SX7")
dbSetOrder(1)
If SX7->(dbSeek("AEL_QUANT 001"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AEL_QUANT 003"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AEL_DMT 001"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AEJ_SUBCOM002"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf

If SX7->(dbSeek("AEK_QUANT"))
	While SX7->X7_CAMPO == "AEK_QUANT"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJU_HRPROD"))
	While SX7->X7_CAMPO == "AJU_HRPROD"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJU_HRIMPR"))
	While SX7->X7_CAMPO == "AJU_HRIMPR"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEH_HRPROD"))
	While SX7->X7_CAMPO == "AEH_HRPROD"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEH_HRIMPR"))
	While SX7->X7_CAMPO == "AEH_HRIMPR"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEL_HRPROD"))
	While SX7->X7_CAMPO == "AEL_HRPROD"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEL_HRIMPR"))
	While SX7->X7_CAMPO == "AEL_HRIMPR"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEN_SUBCOM"))
	While SX7->X7_CAMPO == "AEN_SUBCOM"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEN_QUANT"))
	While SX7->X7_CAMPO == "AEN_QUANT"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJZ_RECURS"))
	While SX7->X7_CAMPO == "AJZ_RECURS"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJZ_PRODUT"))
	While SX7->X7_CAMPO == "AJZ_PRODUT"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJY_RECURS"))
	While SX7->X7_CAMPO == "AJY_RECURS"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJY_PRODUT"))
	While SX7->X7_CAMPO == "AJY_PRODUT"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEH_INSUMO011"))
	While SX7->X7_CAMPO == "AEH_INSUMO"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJU_INSUMO010"))
	While SX7->X7_CAMPO == "AJU_INSUMO"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEL_INSUMO009"))
	While SX7->X7_CAMPO == "AEL_INSUMO"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AJX_SUBCOM"))
	While SX7->X7_CAMPO == "AJX_SUBCOM"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

If SX7->(dbSeek("AEM_SUBINS"))
	While SX7->X7_CAMPO == "AEM_SUBINS"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()

		SX7->( DbSkip() )
	End
EndIf

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(PadR(aSX7[i,1],Len(SX7->X7_CAMPO))+PadR(aSX7[i,2],Len(SX7->X7_SEQUENC)))
			RecLock("SX7",.T.)
			
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Gatilhos...") //
		Else
			RecLock("SX7",.F.)
			
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Gatilhos...") //
		EndIf
	EndIf
Next i


If !Empty(cAlias)
	cTexto := STR0046 + "  " + cAlias + CRLF
EndIf

Return( cTexto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSXA ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
//aAdd(aSXA ,{"AF9","7","QNC","QNC","QNC","S"})
//aAdd(aSXA ,{"AF8","8","Custo horario equipamento"     ,"Costo por hora del equipo"     ,"Equipment hourly cost"         ,"S"})

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0047)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAtuSXB ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
//AJZ
aAdd(aSXB ,{"AJZ   ","1","01","DB","Insumos","Insumo","Inputs","AJZ"})
aAdd(aSXB ,{"AJZ   ","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB ,{"AJZ   ","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
aAdd(aSXB ,{"AJZ   ","4","01","01","Codigo","Codigo","Product","AJZ_INSUMO"})
aAdd(aSXB ,{"AJZ   ","4","01","02","Descricao","Descripcion","Description","AJZ_DESC"})
aAdd(aSXB ,{"AJZ   ","5","01","","","","","AJZ->AJZ_INSUMO"})
aAdd(aSXB ,{"AJZ   ","5","02","","","","","AJZ->AJZ_DESC"})
//AJY
aAdd(aSXB ,{"AJY   ","1","01","DB","Insumos x Projeto","Insumos x Proyecto","Inputs x Project","AJY"})
aAdd(aSXB ,{"AJY   ","2","01","01","Codigo + Projeto","Codigo + Proyecto","Code + Project",""})
aAdd(aSXB ,{"AJY   ","4","01","01","Codigo","Codigo","Product","AJY_INSUMO"})
aAdd(aSXB ,{"AJY   ","4","01","02","Descricao","Descripcion","Description","AJY_DESC"})
aAdd(aSXB ,{"AJY   ","4","01","03","Projeto","Projeto","Projeto","AJY_PROJET"})
aAdd(aSXB ,{"AJY   ","5","01","","","","","AJY->AJY_INSUMO"})
aAdd(aSXB ,{"AJY   ","5","02","","","","","AJY->AJY_DESC"})
aAdd(aSXB ,{"AJY   ","6","01","","","","","AJY_PROJET == M->AJT_PROJET"})
aAdd(aSXB ,{"AJY001","1","01","RE","Insumos x Projeto","Insumos x Proyecto","Inputs x Project","AJY"})
aAdd(aSXB ,{"AJY001","2","01","01","","","","PMSInsuPad()"})
aAdd(aSXB ,{"AJY001","5","01","","","","","xRet"})

aAdd(aSXB ,{"AJY002","1","01","DB","Insumos x Projeto","Insumos x Proyecto","Inputs x Project","AJY"})
aAdd(aSXB ,{"AJY002","2","01","01","Codigo + Projeto","Codigo + Proyecto","Code + Project",""})
aAdd(aSXB ,{"AJY002","4","01","01","Codigo","Codigo","Product","AJY_INSUMO"})
aAdd(aSXB ,{"AJY002","4","01","02","Descricao","Descripcion","Description","AJY_DESC"})
aAdd(aSXB ,{"AJY002","4","01","03","Projeto","Projeto","Projeto","AJY_PROJET"})
aAdd(aSXB ,{"AJY002","5","01","","","","","AJY->AJY_INSUMO"})
aAdd(aSXB ,{"AJY002","5","02","","","","","AJY->AJY_DESC"})
aAdd(aSXB ,{"AJY002","6","01","","","","","AJY_PROJET == M->AJY_PROJET"})

//AJT
aAdd(aSXB ,{"AJT001","1","01","RE","Composição Auxiliar","Composicion Auxiliar","Single Composicion","AJT"})
aAdd(aSXB ,{"AJT001","2","01","01","","","","PMSCompPad('Composicao Auxiliar','AJT',1,'AJT_PROJET',AF8->AF8_PROJET,AF8->AF8_REVISA)"})
aAdd(aSXB ,{"AJT001","5","01","","","","","AJT_COMPUN"})
//AJX
aAdd(aSXB ,{"AJX001","1","01","RE","Composição Auxiliar","Composicion Auxiliar","Single Composicion","AJT"})
aAdd(aSXB ,{"AJX001","2","01","01","","","","PMSAJXComp()"})
aAdd(aSXB ,{"AJX001","5","01","","","","","AJT_COMPUN"})
//AEJ
aAdd(aSXB ,{"AEJ001","1","01","RE","Composição Auxiliar","Composicion Auxiliar","Single Composicion","AEG"})
aAdd(aSXB ,{"AEJ001","2","01","01","","","","PMSAEJComp()"})
aAdd(aSXB ,{"AEJ001","5","01","","","","","AEG_COMPUN"})
//AEN
aAdd(aSXB ,{"AEN   ","1","01","DB","Sub-Composicoes do Projeto", "Sub-Composicoes do Projeto", "Sub-Composicoes do Projeto", "AEN" } )
aAdd(aSXB ,{"AEN   ","2","01","01","Codigo + Projeto","Codigo + Proyecto","Code + Project",""})
aAdd(aSXB ,{"AEN   ","4","01","01","Codigo","Codigo","Product","AEN_SUBCOM"})
aAdd(aSXB ,{"AEN   ","4","01","02","Descricao","Descripcion","Description","AEN_DESCRI"})
aAdd(aSXB ,{"AEN   ","4","01","03","Projeto","Projeto","Projeto","AEN_PROJET"})
aAdd(aSXB ,{"AEN   ","5","01","","","","","AEN->AEN_SUBCOM"})
aAdd(aSXB ,{"AEN   ","5","02","","","","","AEN->AEN_DESCRI"})
aAdd(aSXB ,{"AEN   ","6","01","","","","","AEN_PROJET + AEN_REVISA == M->AF9_PROJET + M->AF9_REVISA"})

// XB_TIPO = 1 && XB_COLUNA = DB : Consulta padrao (XB_CONTEM = Tabela)
//		XB_TIPO = 2 : Indice?
//		XB_TIPO = 3 : Incluir novo (XB_CONTEM = 01)
//		XB_TIPO = 4 : Campos (XB_CONTEM = Campo, XB_COLUNA = Seq [01, 02, ...] )
//		XB_TIPO = 5 : Retorno
//		XB_TIPO = 6 : Filtro (XB_COLUNA = Seq [01, 02, ...] )
// XB_TIPO = 1 && XB_COLUNA = RE : Consulta específica (XB_CONTEM = Tabela)
//		XB_TIPO = 2 : Filtro (XB_COLUNA = Seq [01, 02, ...] )
//		XB_TIPO = 5 : Retorno

// AJZ
aAdd(aSXB ,{"AJZ001","1","01","DB","Insumos","Insumos","Inputs","AJZ"})
aAdd(aSXB ,{"AJZ001","2","01","01","Codigo","Codigo","Code",""})
aAdd(aSXB ,{"AJZ001","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
aAdd(aSXB ,{"AJZ001","4","01","01","Codigo","Codigo","Product","AJZ_INSUMO"})
aAdd(aSXB ,{"AJZ001","4","01","02","Descricao","Descripcion","Description","AJZ_DESC"})
aAdd(aSXB ,{"AJZ001","4","01","03","Unidade","Unidad","Measure Unit","AJZ_UM"})
aAdd(aSXB ,{"AJZ001","5","01","","","","","AJZ->AJZ_INSUMO"})

// AEJ
aAdd(aSXB ,{"AEG001","1","01","DB","Insumos","Insumos","Inputs","AEG"})
aAdd(aSXB ,{"AEG001","2","01","01","Codigo","Codigo","Code",""})
//aAdd(aSXB ,{"AEG001","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
aAdd(aSXB ,{"AEG001","4","01","01","Composicao","Composicion","Composition","AEG_COMPUN"})
aAdd(aSXB ,{"AEG001","4","01","02","Descricao","Descripcion","Description","AEG_DESCRI"})
aAdd(aSXB ,{"AEG001","4","01","03","Unidade","Unidad","Measure Unit","AEG_UM"})
aAdd(aSXB ,{"AEG001","5","01","","","","","AEG->AEG_COMPUN"})

//AF8
aAdd(aSXB ,{"AF8001","1","01","DB","Projetos Comp Un Alt","Proyetos Comp Un Alt","Alt Proj Sigle Comp" ,"AF8"            })
aAdd(aSXB ,{"AF8001","2","01","01","Projeto + descricao" ,"Proyecto + descripci","Project + descriptio",""               })
aAdd(aSXB ,{"AF8001","4","01","01","Projeto"             ,"Proyecto"            ,"Project"             ,"AF8_PROJET"     })
aAdd(aSXB ,{"AF8001","4","01","02","Descricao"           ,"Descripcion"         ,"Description"         ,"AF8_DESCRI"     })
aAdd(aSXB ,{"AF8001","4","01","03","Data Projeto"        ,"Fch.Proyecto"        ,"Project Date"        ,"AF8_DATA"       })
aAdd(aSXB ,{"AF8001","5","01",""  ,""                    ,""                    ,""                    ,"AF8->AF8_PROJET"})
aAdd(aSXB ,{"AF8001","6","01",""  ,""                    ,""                    ,""                    ,"CCTVldFase()"   })

//AJW
aAdd(aSXB ,{"AJW   ","1","01","DB","Banco de Composicoes","Banco Composiciones" ,"Compositions Bank"   ,"AJW"            })
aAdd(aSXB ,{"AJW   ","2","01","01","Codigo"              ,"Codigo"              ,"Code"                ,""               })
aAdd(aSXB ,{"AJW   ","4","01","01","Codigo"              ,"Codigo"              ,"Code"                ,"AJW_CODIGO"     })
aAdd(aSXB ,{"AJW   ","4","01","02","Descricao"           ,"Descripcion"         ,"Description"         ,"AJW_DESCRI"     })
aAdd(aSXB ,{"AJW   ","5","01",""  ,""                    ,""                    ,""                    ,"AJW->AJW_CODIGO"})
aAdd(aSXB ,{"AJW   ","5","02",""  ,""                    ,""                    ,""                    ,"AJW->AJW_DESCRI"})

//AJW_I6
aAdd(aSXB ,{"AJW_I6","1","01","RE","Banco de Composicoes","Banco Composiciones" ,"Compositions Bank"   ,"AJW"            })
aAdd(aSXB ,{"AJW_I6","2","01","01",""                    ,""                    ,""                    ,"PMSF3BComp()"   })
aAdd(aSXB ,{"AJW_I6","5","01",""  ,""                    ,""                    ,""                    ,"cRet"           })


dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
If dbSeek("AEG001"+"3"+"01"+"01")
	RecLock("SXB",.F.)
	dbDelete()
	MsUnLock()
EndIf


ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.T.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0048)
		Else
			RecLock("SXB",.F.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0048)
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

Return(.T.)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSIGAPMS³ Autor ³ Wagner Mobile Costa   ³ Data ³ 31.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Refaz a sequencia de lancamentos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdSeqLan - Para execucao a partir do Ap6Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdTemCCT()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
Private __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PmsOpenSM0(.T.)
DbGoTop()

lHistorico 	:= MsgYesNo(STR0049 + "v. " + CCT_LAST_UPDATED + "? " + STR0050, STR0001)
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT If(lHistorico,(Processa({|lEnd| PMSProc(@lEnd)}, STR0052, STR0053, .F.), oMainWnd:End()), oMainWnd:End())

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSX3FIELD³ Autor ³ Adriano Ueda          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo do SX3                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cField      - campo do Protheus a ser atualizado           ³±±
±±           ³ cSX3Field   - campo do SX3 a ser atualizado                ³±±
±±           ³ uNewValue   - novo valor a ser gravado                     ³±±
±±           ³ uTestValue  - valor de teste                               ³±±
±±           ³ bBlockValue - bloco de teste (opcional - nao implementado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPms                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PMSX3Field(cField, cSX3Field, uNewValue, uTestValue, bBlockValue)
Return PMSUpdField("SX3", 2, cField, cSX3Field, uNewValue, uTestValue, bBlockValue)

Static Function PMSUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet
EndIf

// verificar se o campo existe no alias
nFieldPos := (cAlias)->(FieldPos(cField))

If nFieldPos == 0
	RestArea(aArea)
	Return lRet
EndIf

aStruct := (cAlias)->(dbStruct())
nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
uValueField := (cAlias)->(FieldGet(nFieldPos))

If bBlockValue == Nil
	
	// teste por valor
	If uTestValue == Nil
		
		If nPosFIELD >0
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(uValueField)
				uTestValue  := AllTrim(uNewValue)
			EndIf
		EndIf
		
		// Somente atualiza se o valor gravado no campo (uValueField) for diferente do novo valor (uNewValue)
		lRet := !(uValueField == uTestValue)
		
		If lRet
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
		EndIf
		
		RestArea(aArea)
		
	Else
		
		If nPosFIELD >0
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
		
		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
			
			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf
Else
	// teste por bloco - nao implementado
EndIf

RestArea(aArea)
Return lRet

User Function UPDCCT()
UpdTemCCT()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PmsOpenSM0 ³ Autor ³Adriano Ueda          ³ Data ³20/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PmsOpenSM0(lShared)
Local lOpen := .F.
Local i := 0

For i := 1 To 20
	
	dbUseArea(.T. ,,"SIGAMAT.EMP" ,"SM0" ,lShared ,.F.)
	
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next i

Return lOpen

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTCleaner³ Autor ³Totvs                  ³ Data ³09/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da limpeza do dicionario           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS/CCT	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCTCleaner()
	Local aAlias	:= {	"AEK", "AJZ", "AEH", "AEG", "AEI", "AEJ", "AEM", "AJY",;
						 	"AJU", "AJT", "AJV", "AJX", "AEL", "AEN" }
	Local cTexto	:= "Não foi necessário realizar a limpeza do dicionario..."
	Local lLimpa	:= .F.
	Local nInc		:= 0
	
	DbSelectArea( "SX3" )
	SX3->( DbSetOrder( 2 ) )
	lLimpa := SX3->( DbSeek( "AJT_MODELO" ) )
	
	If lLimpa
		cTexto := "Limpeza realizada nas tabelas "
		For nInc := 1 To Len( aAlias )
			DbSelectArea( "SX2" )
			SX2->( DbSetOrder( 1 ) )
			If SX2->( DbSeek( aAlias[nInc] ) )
				RecLock( "SX2" )
				SX2->( DbDelete() )
				MsUnLock()
			EndIf

			DbSelectArea( "SX3" )
			SX3->( DbSetOrder( 1 ) )
			SX3->( DbSeek( aAlias[nInc] ) )
			While SX3->X3_ARQUIVO == aAlias[nInc]
				RecLock( "SX3" )
				SX3->( DbDelete() )
				MsUnLock()
				
				SX3->( DbSkip() )
			End

			DbSelectArea( "SXB" )
			SXB->( DbSetOrder( 1 ) )
			SXB->( DbSeek( aAlias[nInc] ) )
			While Left( SXB->XB_ALIAS, 3 ) == aAlias[nInc]
				RecLock( "SXB" )
				SXB->( DbDelete() )
				MsUnLock()
				
				SXB->( DbSkip() )
			End

			DbSelectArea( "SX7" )
			SX7->( DbSetOrder( 1 ) )
			SX7->( DbSeek( aAlias[nInc] ) )
			While Left( SX7->X7_CAMPO, 3 ) == aAlias[nInc]
				RecLock( "SX7" )
				SX7->( DbDelete() )
				MsUnLock()
				
				SX7->( DbSkip() )
			End

			cTexto += aAlias[nInc] + "/"
		Next
	EndIf

Return cTexto

