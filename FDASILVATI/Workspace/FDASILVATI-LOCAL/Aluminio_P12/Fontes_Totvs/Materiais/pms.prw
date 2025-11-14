#include "protheus.ch"
#include "pms.ch"

// data da última atualização realizada
#define PMS_LAST_UPDATED 	"02/08/2016"
#define PMS_DATA_P11 		"07/10/2014"
#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"     
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°"   
#DEFINE X3_USADONAOOBRIG 		"‚À"   
#DEFINE X3_NAOOBRIGAT 			"Á€" 
#DEFINE X3_RESER 				"þÀ"  
#DEFINE X3_RESEROBRIG 			"ƒ€"  
#DEFINE X3_RESER_NUMERICO 		"øÇ" 
#DEFINE X3_RES					"€€"
#DEFINE X3_RES_NUM_TAMANHO		"š€"

Static lFWCodFil := FindFunction("FWCodFil")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS       ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPMS         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PMS()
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
Local aSM0		 := AdmAbreSM0()
Local cArqSx2    := "SX2" + aSM0[1][1] + "0"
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
If Aviso(STR0005 + " " + PMS_LAST_UPDATED, cMens, {STR0006, STR0007}, 3) == 1 .And. ;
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
Local cTexto	:= ''
Local cFile		:= ""
Local cMask		:= STR0013 + " (*.txt)|*.txt|"
Local cCodigo	:= "DM"
Local nRecno	:= 0
Local nX		:= 0
Local nRecAtu	:= 0
Local aAreaSM0	:= {}
Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()
Local aFil			:= {}
Local cFileLogo 	:= ""

ProcRegua(1)
IncProc(STR0014)

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + aSM0[nInc][1] + " " + STR0016 + ": " + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF

	// atualiza as perguntes de relatorios
	ProcRegua(10)
	IncProc(STR0017)
	cTexto += PMSAtuSX1()
	
	// atualiza o dicionario de arquivos
	IncProc(STR0018)
	cTexto += PMSAtuSX2()

	// atualiza Grupo de Campos
	IncProc(STR0055)
	PMSAtuSXG() 	
	
	// atualiza o dicionario de dados
	IncProc(STR0019)
	cTexto += PMSAtuSX3()
	
	// atualiza os parametros
	IncProc(STR0020)
	PMSAtuSX5()
	
	// atualiza os parametros
	IncProc(STR0021)
	cTexto += PMSAtuSX6()
	
	// atualiza os gatilhos
	IncProc(STR0022)
	cTexto += PMSAtuSX7()
	
	// atualiza os folder's de cadastro
	IncProc(STR0023)
	PMSAtuSXA()
	
	// atualiza as consultas padroes
	IncProc(STR0024)
	PMSAtuSXB()                     

	// atualiza as configuracoes de schedule
	IncProc( STR0056 )
	PMSAtuSXD()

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
	cTexto += PMSAtuSIX()

	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" } )

cTexto := STR0032 + " - " + PMS_LAST_UPDATED + CRLF + cTexto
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
±±³Fun‡…o    ³PMSAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSIX()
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

aAdd( aSIX ,{"AF9" ,"6" ,"AF9_FILIAL+AF9_ACAO+AF9_REVACA+AF9_TPACAO"                                       ,"Plano de Acao + Revisao + Tipo Acao"                       ,"Plano de Acao + Revisao + Tipo Acao"                         ,"Plano de Acao + Revisao + Tipo Acao"                       ,"S" ,"S"})
U_UPDPROJECT(@aSIX, 1)
aAdd( aSIX ,{"AN1" ,"1" ,"AN1_FILIAL+AN1_CODIGO+AN1_INTQNC"                                                ,"Funcao+Integra QNC"                                        ,"Funciones+Integra QNC"                                       ,"Roles+Intrg. QNC"                                          ,"" ,""})
aAdd( aSIX ,{"AN1" ,"2" ,"AN1_FILIAL+AN1_NIVSUP"                                                           ,"Nivel Superior"                                            ,"Nivel Superior"                                              ,"Nivel Superior"                                           ,"" ,""})

aAdd( aSIX ,{"AN4" ,"1" ,"AN4_FILIAL+AN4_TIPO+AN4_INTQNC"	                                               ,"Tipo de Tarefa+Integra QNC"                                 ,"Tipo de Tarefa+Integra QNC"                                  ,"Tipo de Tarefa+Integra QNC"                                 ,"" ,""})
aAdd( aSIX ,{"AN4" ,"2" ,"AN4_FILIAL+AN4_DESCRI"	                                                       ,"Descrição"                                                  ,"Descrição"                                                   ,"Descrição"                                                  ,"" ,""})

////2010.05.03
aAdd( aSIX ,{"AJM" ,"1" ,"AJM_FILIAL+AJM_CODIGO"															,"Codigo"													,"Codigo"														,"Code"															,"S" ,"S"})
aAdd( aSIX ,{"AJN" ,"1" ,"AJN_FILIAL+AJN_CODIGO+AJN_ITEM"													,"Codigo + Item"											,"Codigo + Item"												,"Code + Item"													,"S" ,"S"})
aAdd( aSIX ,{"AJN" ,"2" ,"AJN_FILIAL+AJN_ITEM"																,"Item"														,"Item"															,"Item"															,"S" ,"S"})
aAdd( aSIX ,{"AJN" ,"3" ,"AJN_FILIAL+AJN_CODIGO+AJN_ORDEM+AJN_ITEM"											,"Codigo + Ordem + Item"									,"Codigo + Ordem + Item"										,"Code + Order + Item"											,"S" ,"S"})
aAdd( aSIX ,{"AJO" ,"1" ,"AJO_FILIAL+AJO_PROJET+AJO_REVISA+AJO_TAREFA+AJO_ITEM+AJO_ORDEM"					,"Projeto + Versao + Tarefa + Item + Ordem"					,"Proyecto + Version + Tarea + Item + Ordem"					,"Project + Version + Task + Item + Order"						,"S" ,"S"})
aAdd( aSIX ,{"AJO" ,"2" ,"AJO_FILIAL+AJO_PROJET+AJO_REVISA+AJO_TAREFA+AJO_ORDEM+AJO_ITEM"					,"Projeto + Versao + Tarefa + Ordem + Item"					,"Proyecto + Version + Tarea + Ordem + Item"					,"Project + Version + Task + Order + Item"						,"S" ,"S"})
aAdd( aSIX ,{"AJO" ,"3" ,"AJO_FILIAL+AJO_WFID"																,"ID Processo"												,"ID Proceso"													,"Process ID"													,"S" ,"","","S"})
aAdd( aSIX ,{"AJQ" ,"1" ,"AJQ_FILIAL+AJQ_CODIGO"															,"Codigo"													,"Codigo"														,"Code"															,"S" ,"S"})
aAdd( aSIX ,{"AJQ" ,"2" ,"AJQ_FILIAL+AJQ_TIPTAR"															,"Tipo de Tarefa"											,"Tipo de Tarefa"												,"Tipo de Tarefa"												,"S" ,"S"})

aAdd( aSIX ,{"AFW" ,"1" ,"AFW_FILIAL+AFW_RECURS"                                                           ,"Recurso"                                                   ,"Recurso"                                                     ,"Recurso"                                                 ,"S" ,"S"})

////2010.06.15
aAdd( aSIX ,{"AN7" ,"1" ,"AN7_FILIAL+AN7_USER+AN7_FUNCAO+AN7_ALIAS+AN7_FILTR"								,"Usuario + Rotina + Alias + Filtro"						,"Usuario + Rotina + Alias + Filtro"							,"User + Routine + Alias + Filter"								,"S" ,"S"})

////2010.07.14
aAdd( aSIX ,{"AN3" ,"1" ,"AN3_FILIAL+AN3_ORDEM"																,"Ordem"													,"Ordem"														,"Order"														,"S" ,"S"})

////2010.07.16
aAdd( aSIX ,{"AN2" ,"1" ,"AN2_FILIAL+AN2_CTRRVS+AN2_PROJET+AN2_REVISA+AN2_TAREFA+AN2_RECURS+DTOS(AN2_DATA)"	,"Ctrl.Versao + Projeto + Versao + Tarefa + Recurso + Data" ,"Ctrl.Version + Proyecto + Version + Tarea + Recurso + Fecha"	,"Vers.Control + Project + Version + Task + Resource + Date"	,"S" ,"S"})
aAdd( aSIX ,{"AN2" ,"2" ,"AN2_FILIAL+AN2_CTRRVS+AN2_PROJET+AN2_REVISA+AN2_TAREFA+DTOS(AN2_DATA)+AN2_RECURS"	,"Ctrl.Versao + Projeto + Versao + Tarefa + Data + Recurso" ,"Ctrl.Version + Proyecto + Version + Tarea + Fecha + Recurso"	,"Vers.Control + Project + Version + Task + Date + Resource"	,"S" ,"S"})

// Notificacoes por e-mail
aAdd( aSIX ,{"AN5" ,"1" ,"AN5_FILIAL+AN5_EVENT"																,"Evento"													,"Evento"														,"Evento"														,"S" ,"S"})
aAdd( aSIX ,{"AN6" ,"1" ,"AN6_FILIAL+AN6_PROJET+AN6_EVENT"													,"Projeto + Evento"											,"Projeto + Evento"												,"Projeto + Evento"									,"S" ,"S"})
//

////2010.08.20
aAdd( aSIX ,{"AN8" ,"1" ,"AN8_FILIAL+AN8_PROJET+AN8_REVISA+AN8_TAREFA+DTOS(AN8_DATA)+AN8_HORA+AN8_TRFORI"	,"Projeto + Revisao + Tarefa + Data + Hora + Tarefa Ori"    ,"Proyecto + Version + Tarea + Fecha + Hora + Tarea Ori"		,"Project + Version + Task + Date + Time + Ori.Task" 			,"S" ,"S"})
aAdd( aSIX ,{"AN8" ,"2" ,"AN8_FILIAL+AN8_PROJET+AN8_REVISA+AN8_TRFORI+DTOS(AN8_DATA)+AN8_HORA+AN8_TAREFA"	,"Projeto + Revisao + Tarefa Ori + Data + Hora + Tarefa"    ,"Proyecto + Version + Tarea Ori + Fecha + Hora Tarea"			,"Project + Version + Ori.Task + Date + Time + Task"			,"S" ,"S"})
//2010.07.27 - Tributos das Tarefas
aAdd( aSIX, {'AN9','1' ,'AN9_FILIAL+AN9_PROJET+AN9_REVISA+AN9_TAREFA+AN9_ITEM+AN9_PRODUT+AN9_RECURS+AN9_CODIMP+STR(AN9_PERC)','Projeto+Versao+Tarefa+Item+Cod. Produto+Cod. Recurso+Cod. Imposto+Perc','Proyecto+Version+Tarea+Item+Cod. Produto+Cod. Recurso+Cod. Imposto+Per', 'Project+Version+Tarea+Item+Cod. Produto+Cod. Recurso+Cod. Imposto+Perc',"",""})

// Cadastro de Tipo de Erro
aAdd( aSIX, {'ANA','1' ,'ANA_FILIAL+ANA_CODIGO','Cod.Tp.Erro','Cod.Tp.Erro','Cod.Tp.Erro',"",""})

// Motivos das Rejeicoes
aAdd( aSIX, {'ANB','1' ,'ANB_FILIAL+ANB_FILREJ+ANB_PROJET+ANB_REVISA+ANB_TAREFA+DtoS(ANB_DATA)+ANB_HORA+ANB_TRFORI+ANB_ITEM','Filial Rej+Projeto+Revisao+Tarefa+Data+Hora+Tarefa Ori+Item','Filial Rej+Projeto+Revisao+Tarefa+Data+Hora+Tarefa Ori+Item','Filial Rej+Projeto+Revisao+Tarefa+Data+Hora+Tarefa Ori+Item',"",""})

// Motivos das Rejeicoes
aAdd( aSIX, {'ANC','1' ,'ANC_FILIAL+ANC_PROJET+ANC_REVISA+ANC_TAREFA+DtoS(ANC_DATA)+ANC_HORA+ANC_ITEM','Projeto+Revisao+Tarefa+Data+Hora+Item','Projeto+Revisao+Tarefa+Data+Hora+Item','Projeto+Revisao+Tarefa+Data+Hora+Item',"",""})

//2012.08.09 - Cadastro de Projetos
aAdd( aSIX, {'AF8','1' ,'AF8_FILIAL+AF8_PROJET','Projeto','Proyecto', 'Project',"",""})

aAdd( aSIX, {'AEG','1' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+AEG_PROJET'				,'Código+Tipo+Projeto'			,'Codigo+Tipo+Projecto'	, 'Code+Type+Project',"",""})
aAdd( aSIX, {'AEG','2' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+AEG_RECURS+AEG_PROJET'	,'Código+Tipo+Recurso+Projeto'	,'Codigo+Tipo+Recurso+Projecto' , 'Code+Type+Resource+Project',"",""})
aAdd( aSIX, {'AEG','3' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+STR(AEG_SEMANA)+AEG_RECURS+AEG_PROJET' 	,'Código+Tipo+Semana+Recurso+Projeto'	,'Codigo+Tipo+Semana+Recurso+Projecto' 	, 'Code+Type+Week+Resource+Project',"",""})
aAdd( aSIX, {'AEG','4' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+DTOS(AEG_DATAI)+AEG_RECURS+AEG_PROJET' 	,'Código+Tipo+Data+Recurso+Projeto'		,'Codigo+Tipo+Data+Recurso+Projecto' 	, 'Code+Type+Date+Resource+Project',"",""})
aAdd( aSIX, {'AEG','5' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+DTOS(AEG_DATAI)+AEG_PROJET' 			,'Código+Tipo+Data+Projeto'				,'Codigo+Tipo+Data+Projecto' 			, 'Code+Type+Date+Project',"",""})
//aAdd( aSIX, {'AEG','6' ,'AEG_FILIAL+AEG_CODIGO+AEG_TIPO+AEG_ITEM+AEG_RECURS+AEG_PROJET' 		,'Código+Tipo+Item+Recurso+Projeto'	,'Codigo+Tipo+Item+Recurso+Projecto' , 'Code+Type+Item+Resource+Project',"",""})
aAdd( aSIX, {'AFV','2' ,'AFV_FILIAL+AFV_PROJET+AFV_REVISA+AFV_TAREFA+AFV_GRPUSR+AFV_FASE','Projeto + Versao + Tarefa + Cod.Grp.Usuario + Fase','Proyecto + Version + Tarea + Cod.Grp.Usuario + Fase','Project + Version + Task + Group User Code + Phase',"",""})
aAdd( aSIX, {'AFX','2' ,'AFX_FILIAL+AFX_PROJET+AFX_REVISA+AFX_EDT+AFX_GRPUSR+AFX_FASE','Projeto + Versao + EDT + Cod.Grp.Usuario + Fase','Proyecto + Version + EDT + Cod.Grp.Usuario + Fase','Project + Version + EDT + Group User Code + Phase',"",""})
//2013.06.17 - Tipos de Tarefas
aAdd( aSIX, {'ADS','2' ,'ADS_FILIAL+ADS_DESCRI','Descrição','Descripción','Description',"",""})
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
±±³Fun‡…o    ³PMSAtuSX1 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX1()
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

Local cPerg  := padr("PMA710" ,len(SX1->X1_GRUPO))
Local nTamPrj	:= TamSX3("AF8_PROJET")[1]
Local nTamRec	:= TamSX3("AF8_PROJET")[1]
Local aHelpPor	:= {}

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

aAdd( aSX1 ,{cPerg   ,"01" ,"Projeto De"  ,"Projeto De"  ,"Projeto De"  ,"mv_ch1" ,"C" ,nTamPrj ,0 ,0 ,"C" ,"" ,"mv_par01" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"AF8" ,"" ,"" })
aAdd( aSX1 ,{cPerg   ,"02" ,"Projeto Ate" ,"Projeto Ate" ,"Projeto Ate" ,"mv_ch2" ,"C" ,nTamPrj ,0 ,0 ,"C" ,"" ,"mv_par02" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"AF8" ,"" ,"" })
aAdd( aSX1 ,{cPerg   ,"03" ,"Recurso De"  ,"Recurso De"  ,"Recurso De"  ,"mv_ch3" ,"C" ,nTamRec ,0 ,0 ,"C" ,"" ,"mv_par03" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"AE8" ,"" ,"" })
aAdd( aSX1 ,{cPerg   ,"04" ,"Recurso Ate" ,"Recurso Ate" ,"Recurso Ate" ,"mv_ch4" ,"C" ,nTamRec ,0 ,0 ,"C" ,"" ,"mv_par04" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"AE8" ,"" ,"" })
aAdd( aSX1 ,{cPerg   ,"05" ,"Data De"     ,"Data De"     ,"Data De"     ,"mv_ch5" ,"D" ,8       ,0 ,0 ,"C" ,"" ,"mv_par05" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,""    ,"" ,"" })
aAdd( aSX1 ,{cPerg   ,"06" ,"Data Ate"    ,"Data Ate"    ,"Data Ate"    ,"mv_ch6" ,"D" ,8       ,0 ,0 ,"C" ,"" ,"mv_par06" ,"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,""    ,"" ,"" })

aAdd( aSX1 ,{"PMA200SCHE","01" ,"Considerar datas?","Considerar datas?","Considerar datas?","mv_ch1" ,"N" , 1,0 ,1,"C" ,"" ,"mv_par01" ,"Previstas", "", "", "", "", "Realizadas", "", "", "", "", "Ambas", "", "", "", "", "", "", "", "", "", "", "" ,"" ,"" ,"" ,"" ,"" })

// >> Relatorio de Extrado de Recurso por Tipo de Tarefa
aHelpPor := { "Codigo do recurso inicial do intervalo ", "a serem considerados na seleção dos ", "dados para o relatório" }
PutSx1( "PMR106", "01", "Recurso de?", "Recurso de?", "Recurso de?", "mv_ch1", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do recurso final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR106", "02", "Recurso ate?", "Recurso ate?", "Recurso ate?", "mv_ch2", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto inicial do intervalo ", "a serem consideradas na seleção dos ", "dados para o relatório" }
PutSx1( "PMR106", "03", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch3", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par03","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR106", "04", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch4", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par04","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Se deseja selecionar os códigos do Tipo ", "de Tarefa a serem considerados na ", "seleção dos dados para o relatório." }
PutSx1( "PMR106", "05", "Tipo de Tarefa?", "Tipo de Tarefa?", "Tipo de Tarefa?", "mv_ch5", "C", 99, 0, 0, "G", "", "AN4SL", "", "",;
		"mv_par05","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data inicial do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR106", "06", "Data de?", "Data de?", "Data de?", "mv_ch6", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par06","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data final do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR106", "07", "Data ate?", "Data ate?", "Data ate?", "mv_ch7", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par07","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Analítico deve mostrar as tarefas que ", "foram selecionadas para o relatório. ", "No sintético deve ocultar as tarefas." }
PutSx1( "PMR106", "08", "Formato?", "Formato?", "Formato?", "mv_ch8", "N", 1, 0, 1, "C", "", "", "", "",;
		"mv_par08","Analitico","Analitico","Analitico","1","Sintetico","Sintetico","Sintetico","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)
// << Relatorio de Extrado de Recurso por Tipo de Tarefa

// >> Relatorio de Pre-Apontamento de Recurso
aHelpPor := { "Codigo do recurso inicial do intervalo ", "a serem considerados na seleção dos ", "dados para o relatório" }
PutSx1( "PMR240", "01", "Recurso de?", "Recurso de?", "Recurso de?", "mv_ch1", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do recurso final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR240", "02", "Recurso ate?", "Recurso ate?", "Recurso ate?", "mv_ch2", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto inicial do intervalo ", "a serem consideradas na seleção dos ", "dados para o relatório" }
PutSx1( "PMR240", "03", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch3", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par03","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR240", "04", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch4", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par04","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data inicial do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR240", "05", "Data de?", "Data de?", "Data de?", "mv_ch5", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par05","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data final do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR240", "06", "Data ate?", "Data ate?", "Data ate?", "mv_ch6", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par06","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Analítico deve mostrar as tarefas que ", "foram selecionadas para o relatório. ", "No sintético deve ocultar as tarefas." }
PutSx1( "PMR240", "07", "Seleciona Status?", "Seleciona Status?", "Seleciona Status?", "mv_ch7", "N", 1, 0, 1, "C", "", "", "", "",;
		"mv_par07","Pendente","Pendente","Pendente","","Aprovados","Aprovados","Aprovados","Rejeitado","Rejeitado","Rejeitado","Todos","Todos","Todos","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)
// << Relatorio de Pre-Apontamento de Recurso


// >> Phoenix: Notificacao de Rejeicao aos Envolvidos na Tarefa
aHelpPor := { "Código do recurso inicial do intervalo ", "a serem consideradas na seleção dos ", "dados para o relatório " }
PutSx1( "PMR017", "01", "Recurso de?", "Recurso de?", "Recurso de?", "mv_ch1", "C", 15, 0, 2, "G", "", "AE8", "", "",;
	"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Código do Recurso Final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR017", "02", "Recurso ate?", "Recurso ate?", "Recurso ate?", "mv_ch2", "C", 15, 0, 2, "G", "", "AE8", "", "",;
	"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Código da equipe inicial do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR017", "03", "Equipe de?", "Equipe de?", "Equipe de?", "mv_ch3", "C", 10, 0, 2, "G", "", "AED", "", "",;
	"mv_par03","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Código da equipe final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR017", "04", "Equipe ate?", "Equipe ate?", "Equipe ate?", "mv_ch4", "C", 10, 0, 2, "G", "", "AED", "", "",;
	"mv_par04","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Código do projeto inicial do intervalo a", " serem consideradas na seleção dos dados", " para o relatório" }
PutSx1( "PMR017", "05", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch5", "C", 10, 0, 2, "G", "", "AF8", "", "",;
	"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Código do projeto final do intervalo a", " serem consideradas na seleção dos dados", " para o relatório" }
PutSx1( "PMR017", "06", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch6", "C", 10, 0, 2, "G", "", "AF8", "", "",;
	"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Se deseja selecionar os códigos do Tipo ", "de Tarefa a serem considerados na ", "seleção dos dados para o relatório. " }
PutSx1( "PMR017", "07", "Tp Tarefa?", "Tp Tarefa?", "Tp Tarefa?", "mv_ch7", "C", 99, 0, 2, "G", "", "AN4SL", "", "",;
	"mv_par07","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Data inicial do intervalo das tarefas ", "previstas e os apontamentos de horas dos ", "recursos a serem consideradas na ", "seleção dos dados para o relatorio" }
PutSx1( "PMR017", "08", "Data de?", "Data de?", "Data de?", "mv_ch8", "D", 08, 0, 2, "G", "", "", "", "",;
	"mv_par08","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)

aHelpPor := { "Data final do intervalo das tarefas ", "previstas e os apontamentos de horas dos ", "recursos a serem consideradas na ", "seleção dos dados para o relatorio" }
PutSx1( "PMR017", "09", "Data ate?", "Data ate?", "Data ate?", "mv_ch9", "D", 08, 0, 2, "G", "", "", "", "",;
	"mv_par09","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,/*help ingles*/,/*help espanhol*/)
// << Phoenix: Notificacao de Rejeicao aos Envolvidos na Tarefa

//
// Perguntas PMSC110
//
PutSx1( 'PMSC110'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Recurso'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'AE81'																	, ; //X1_VALID
	''																		, ; //X1_VALID
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'',,,																	) //X1_IDFIL

PutSx1( 'PMSC110'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Filial De'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'SM0'																	, ; //X1_VALID
	''																		, ; //X1_VALID
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'',,,																	) //X1_IDFIL

PutSx1( 'PMSC110'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Filial Ate'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'SM0'																	, ; //X1_VALID
	''																		, ; //X1_VALID
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'',,,																	) //X1_IDFIL


//
// Perguntas PMSC120
//
PutSx1('PMSC120'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial de'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'SM0'																	, ; //X1_VALID
	''																		, ; //X1_VALID
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'',,,																	) //X1_IDFIL

PutSx1( 'PMSC120'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Filial ate'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'SM0'																	, ; //X1_VALID
	''																		, ; //X1_VALID
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'',,,																	) //X1_IDFIL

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
±±³Fun‡…o    ³PMSAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX2()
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
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_MODULO","X2_DISPLAY","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
EndIf

/*****************************************************
Inclusao de registros na tabela
*****************************************************/
////2007.12.04
aAdd( aSX2 ,{"AJK","\DATA\","AJK" + cEmpAnt + "0","Pre Apontamento","Pre Apunte","Pre Annotation",0 ,"E","","",44,"","","E","E"})
aAdd( aSX2 ,{"AFW","\DATA\","AFW" + cEmpAnt + "0","Tarefas em Andamento","Tarefas em Andamento", "Tarefas em Andamento",0 ,"E","","",44,"","","E","E"})

////2010.05.03
aAdd( aSX2 ,{"AJM","\DATA\","AJM" + cEmpAnt + "0","Itens de check list"			,"Itens de check list"		,"Check list items"			,0 ,"E","","",44,"","AJM_FILIAL+AJM_CODIGO","E","E"})
aAdd( aSX2 ,{"AJN","\DATA\","AJN" + cEmpAnt + "0","Itens do Check list"	  		,"Itens del Check list"		,"Check list items"			,0 ,"E","","",44,"","AJN_FILIAL+AJN_CODIGO+AJN_ORDEM","E","E"})
aAdd( aSX2 ,{"AJO","\DATA\","AJO" + cEmpAnt + "0","Tarefa X Itens check list"	,"Tarea X Itens check list"	,"Task X Check list items"	,0 ,"E","","",44,"","AJO_FILIAL+AJO_PROJET+AJO_REVISA+AJO_TAREFA+AJO_ITEM+AJO_ORDEM","E","E"})
aAdd( aSX2 ,{"AJQ","\DATA\","AJQ" + cEmpAnt + "0","Check list"	  				,"Check list"				,"Check list"				,0 ,"E","","",44,"","AJQ_FILIAL+AJQ_CODIGO","E","E"})

////2010.06.15
aAdd( aSX2 ,{"AN7","\DATA\","AN7" + cEmpAnt + "0","Filtro de usuario por rotina"	,"Filtro de usuario por rotina"	,"Filtro de usuario por rotina"	,0 ,"E","","",44,"","AN7_FILIAL+AN7_USER+AN7_FUNCAO+AN7_ALIAS+AN7_FILTR","E","E"})

////2010.07.14
aAdd( aSX2 ,{"AN3","\DATA\","AN3" + cEmpAnt + "0","Regras de Apontamento"			,"Reglas de Apunte"				,"Annotation Rules"				,0 ,"E","","",44,"","AN3_FILIAL+AN3_ORDEM","E","E"})

////2010.07.16
aAdd( aSX2 ,{"AN2","\DATA\","AN2" + cEmpAnt + "0","Apontamentos Improdutivos"		,"Apuntes Improductivos"		,"Improductive Annotations"		,0 ,"E","","",44,"","","E","E"})

// Cadastro de Tipo de Tarefa
aAdd( aSX2 ,{"AN4","\DATA\","AN4" + cEmpAnt + "0","Tipo de Tarefa","Tipo de Tarea","Task Type",0 ,"E","","",44,"","","E","E"})
//

// Notificacao por e-mail
aAdd( aSX2 ,{"AN5","\DATA\","AN5" + cEmpAnt + "0","Eventos de Projetos","Eventos de Projetos","Eventos de Projetos",0 ,"E","","",44,"","AN5_FILIAL+AN5_EVENT","E","E"})
aAdd( aSX2 ,{"AN6","\DATA\","AN6" + cEmpAnt + "0","Notificação do Evento do Prj.","Notificação do Evento do Prj.","Notificação do Evento do Prj.",0 ,"E","","",44,"","AN6_FILIAL+AN6_PROJET+AN6_EVENT","E","E"})
//

////2010.08.20
aAdd( aSX2 ,{"AN8","\DATA\","AN8" + cEmpAnt + "0","Historico de Rejeicoes"			,"Historia de Rechazos"			,"Rejections History"			,0 ,"E","","",44,"","","E","E"})

//Tributos das Tarefas
aAdd( aSX2, {'AN9',"\DATA\",'AN9' + cEmpAnt + "0",'Impostos dos Prod. das Tarefas','Impostos dos Prod. das Tarefas','Impostos dos Prod. das Tarefas',0 ,'E','','',44,"",'AN9_FILIAL+AN9_PROJET+AN9_REVISA+AN9_TAREFA+AN9_ITEM+AN9_PRODUT+AN9_RECURS+AN9_CODIMP+STR(AN9_PERC)',"E","E"})

// Cadsatro de Tipo de Erro
aAdd( aSX2, {'ANA',"\DATA\",'ANA' + cEmpAnt + "0",'Tipo de Erro','Tipo de Erro','Tipo de Erro',0 ,'E','','',44,"",'ANA_FILIAL+ANA_CODIGO',"E","E"})

// Motivos das Rejeicoes
aAdd( aSX2, {'ANB',"\DATA\",'ANB' + cEmpAnt + "0",'Motivos das Rejeicoes','Motivos das Rejeicoes','Motivos das Rejeicoes', 0 ,'E','','',44,"",'ANB_FILIAL+ANB_FILREJ+ANB_PROJET+ANB_REVISA+ANB_TAREFA+DTOS(ANB_DATA)+ANB_HORA+ANB_TRFORI+ANB_ITEM',"E","E" })

// Motivos das Rejeicoes de Plano de Acao
aAdd( aSX2, {'ANC',"\DATA\",'ANC' + cEmpAnt + "0",'Motivos Rejeicoes de Planos','Motivos Rejeicoes de Planos','Motivos Rejeicoes de Planos',0 ,'E','','',44,"",'ANC_FILIAL+ANC_PROJET+ANC_REVISA+ANC_TAREFA+DTOS(ANC_DATA)+ANC_HORA+ANC_ITEM',"E","E" })

aAdd( aSX2, {'AEG',""	   ,'AEG' + cEmpAnt + "0",'Calendários de Projetos','Calendarios de Projectos','Project Calendar',0 ,"E",'','',44,"",'AEG_FILIAL+AEG_CODIGO+AEG_SEMANA+AEG_ITEM',"E","E" })
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("AFM")
	RecLock("SX2", .F.)
		SX2->X2_UNICO := "AFM_FILIAL+AFM_PROJET+AFM_REVISA+AFM_TAREFA+AFM_NUMOP+AFM_ITEMOP+AFM_SEQOP+AFM_TRT"
	MsUnlock()
Else
	aAdd( aSX2 ,{"AFM","\DATA\","AFM" + cEmpAnt + "0","Projeto x Ordens de Producao","Proyecto vs. Ordenes de Produc","Project vs. Production Orders ",0 ,"E","","",44,"","AFM_FILIAL+AFM_PROJET+AFM_REVISA+AFM_TAREFA+AFM_NUMOP+AFM_ITEMOP+AFM_SEQOP+AFM_TRT","E","E"})
EndIf	                  
                
If dbSeek("AFG")
	RecLock("SX2", .F.)
		SX2->X2_UNICO := "AFG_FILIAL+AFG_PROJET+AFG_REVISA+AFG_TAREFA+AFG_NUMSC+AFG_ITEMSC+AFG_AFAITE+AFG_TRT"
	MsUnlock()
Else
	aAdd( aSX2 ,{"AFG","\DATA\","AFG" + cEmpAnt + "0","Projeto x Solicitacao Compras","Proyecto vs. Solicitud Compras","Project vs. Purchase Request  ",0 ,"E","","",44,"","AFG_FILIAL+AFG_PROJET+AFG_REVISA+AFG_TAREFA+AFG_NUMSC+AFG_ITEMSC+AFG_AFAITE+AFG_TRT","E","E"})
EndIf	        

If dbSeek("AN1")
	RecLock("SX2", .F.)
		SX2->X2_UNICO := "AN1_FILIAL+AN1_CODIGO+AN1_INTQNC"
	MsUnlock()
Else
	aAdd( aSX2 ,{"AN1","\DATA\","AN1" + cEmpAnt + "0","Funções","Funciones","Roles",0 ,"E","","",44,"","AN1_FILIAL+AN1_CODIGO+AN1_INTQNC","E","E"})
EndIf	        

If dbSeek("AJO")
	RecLock("SX2", .F.)
		SX2->X2_UNICO := "AJO_FILIAL+AJO_PROJET+AJO_REVISA+AJO_TAREFA+AJO_ITEM+AJO_ORDEM"
	MsUnlock()
EndIf	        

// posiciona na tabela AF1 para complementar o nome da tabela e o caminho
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("AF1")
	cPath := SX2->X2_PATH
	cNome := Substr(SX2->X2_ARQUIVO,4,5)
	cModo := SX2->X2_MODO
EndIf

If dbSeek("AJK")
	If SX2->X2_MODULO <> 44
		RecLock("SX2",.F.)
		dbDelete()
		MsUnLock()
	EndIf
EndIf

// 20.09.2013 - Inicio
If dbSeek("AFV")
	If alltrim(SX2->X2_UNICO) == "AFV_FILIAL+AFV_PROJET+AFV_REVISA+AFV_TAREFA+AFV_USER+AFV_FASE"
		RecLock("SX2", .F.)
			SX2->X2_UNICO := "AFV_FILIAL+AFV_PROJET+AFV_REVISA+AFV_TAREFA+AFV_USER+AFV_GRPUSR+AFV_FASE"
			aAdd(aArqUpd, "AFV")
		MsUnlock()
	EndIf
EndIf	      
  
If dbSeek("AFX")
	If alltrim(SX2->X2_UNICO) == "AFX_FILIAL+AFX_PROJET+AFX_REVISA+AFX_EDT+AFX_USER+AFX_FASE"
		RecLock("SX2", .F.)
			SX2->X2_UNICO := "AFX_FILIAL+AFX_PROJET+AFX_REVISA+AFX_EDT+AFX_USER+AFX_GRPUSR+AFX_FASE"
		MsUnlock()
		aAdd(aArqUpd, "AFX")
	EndIf
EndIf	        
// 20.09.2013 - Fim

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
±±³Fun‡…o    ³PMSAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX3()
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
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )
Local nTamTrf	:= getTamSXG( "014", 12 )[1]
Local nTamDoc	:= getTamSXG( "018", 09 )[1]
Local nTamFil	:= getTamSXG( "033", nTamFilial )[1]
Local nTamFco	:= getTamSXG( "051", 09 )[1]
local aAltersx3 := {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

////2007.12.04
aAdd( aSX3 ,{"AJK" ,"01" ,"AJK_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"02" ,"AJK_PROJET" ,"C" ,10		,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,'ExistCpo("AF8",,1) .And. PmsVldFase("AF8", M->AJK_PROJET, "88")'           ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF8" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"03" ,"AJK_REVISA" ,"C" ,04		,0 ,"Versao"       ,"Version"      ,"Version"      ,"Versao do Projeto"         ,"Version del Proyecto"      ,"Project version"           ,"9999"              ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,"V" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"04" ,"AJK_TAREFA" ,"C" ,nTamTrf,0 ,"Tarefa"       ,"Tarea"        ,"Task"         ,"Tarefa do Projeto"         ,"Tarea del Proyecto"        ,"Project task"              ,""                  ,"Pms700Trf()"                                                               ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF9" ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,'PmsSetF3("AF9",10)' ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"05" ,"AJK_RECURS" ,"C" ,15		,0 ,"Recurso"      ,"Recurso"      ,"Resource"     ,"Codigo do Recurso"         ,"Codigo del Recurso"        ,"Resource Code"             ,"@!"                ,'ExistCpo("AE8")'                                                           ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AE8" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"06" ,"AJK_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data do Apontamento"       ,"Fecha de la Anotacion"     ,"Annotation date"           ,"@D"                ,"PMS700Data()"                                                              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"07" ,"AJK_SLDHR"  ,"N" ,12		,2 ,"Saldo Horas"  ,"Saldo Horas"  ,"Saldo Horas"  ,"Saldo de Horas"            ,"Saldo de Horas"            ,"Saldo de Horas"            ,"@E 999,999,999.99" ,""                                                                          ,"€€€€€€€€€€€€€€ " ,"A700HrSld(AJK->AJK_PROJET,AJK->AJK_REVISA,AJK->AJK_TAREFA,AJK->AJK_RECURS)" ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,"A700HrSld(AJK->AJK_PROJET,AJK->AJK_REVISA,AJK->AJK_TAREFA,AJK->AJK_RECURS)" ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"08" ,"AJK_HORAI"  ,"C" ,05		,0 ,"Hora Inicial" ,"Hora Inicio"  ,"Initial Hour" ,"Hora Inicial Realizado"    ,"Hora Inicio Realizado"     ,"Executed Initial Hour"     ,"99:99"             ,"Vazio() .Or. (AtVldHora(M->AJK_HORAI) .And. PMS700HRI(M->AJK_HORAI))"      ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"09" ,"AJK_HORAF"  ,"C" ,05		,0 ,"Hora Final"   ,"Hora Final"   ,"Final Hour"   ,"Hora Final Realizado"      ,"Hora Final Realizado"      ,"Final Hour Executed"       ,"99:99"             ,"Pms700Hrf()"                                                               ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"10" ,"AJK_HQUANT" ,"N" ,12		,2 ,"Qt. Horas"    ,"Ctd. Horas"   ,"Hour No."     ,"Quantidade de Horas"       ,"Cantidad de Horas"         ,"Number of Hours"           ,"@E 999,999,999.99" ,"Positivo() .And. PMS700HQT(M->AJK_HQUANT)"                                 ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"11" ,"AJK_NUMSEQ" ,"C" ,06		,0 ,"Num. Sequen." ,"Nro. Secuen." ,"Seq. No."     ,"Numero Sequencial"         ,"Numero Secuencial"         ,"Sequential Number"         ,"@E 999999"         ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚À" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"12" ,"AJK_CTRRVS" ,"C" ,01		,0 ,"Ctrl.Versao"  ,"Ctrl.Version" ,"Vers.Control" ,"Controle de Revisao"       ,"Control de Revision"       ,"Revision Control"          ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"13" ,"AJK_CODMEM" ,"C" ,06		,0 ,"Cod. Memo"    ,"Cod. Memo"    ,"Memo Code"    ,"Codigo do Memo"            ,"Codigo del Memo"           ,"Memo Code"                 ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"14" ,"AJK_OBS"    ,"M" ,80		,0 ,"Observacoes"  ,"Observacion." ,"Notes"        ,"Observacoes"               ,"Observaciones"             ,"Notes"                     ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,"P701MSMM(AJK->AJK_CODMEM)"                                                  ,""    ,1 ,"‚À" ,"" ,""  ,"" ,"N" ,"A" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"15" ,"AJK_DOCUME" ,"C" ,nTamDoc,0 ,"Documento"    ,"Documento"    ,"Document"     ,"Codigo do Documento"       ,"Codigo del Documento"      ,"Document Code"             ,"@!"                ,""                                                                 	        ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"018" ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"16" ,"AJK_ITEM"   ,"C" ,02		,0 ,"Item"         ,"Item"         ,"Item"         ,"Item do Documento"         ,"Item del Documento"        ,"Document Item"             ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"17" ,"AJK_USRAPR" ,"C" ,06		,0 ,"Cod.Aprov."   ,"Cod.Aprov."   ,"Cod.Aprov."   ,"Codigo do Aprovador"       ,"Codigo do Aprovador"       ,"Codigo do Aprovador"       ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"18" ,"AJK_NOMAPR" ,"C" ,25		,0 ,"Nome Aprov."  ,"Nome Aprov."  ,"Nome Aprov."  ,"Nome do Aprovador"         ,"Nome do Aprovador"         ,"Nome do Aprovador"         ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,"UsrRetName(AJK->AJK_USRAPR)"                                                ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,"UsrRetName(AJK->AJK_USRAPR)"                                                ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"19" ,"AJK_SITUAC" ,"C" ,01		,0 ,"Cod.Situação" ,"Cod.Situação" ,"Cod.Situação" ,"Código da Situação"        ,"Código da Situação"        ,"Código da Situação"        ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"20" ,"AJK_CODME1" ,"C" ,06		,0 ,"Cod. Memo2"   ,"Cod. Memo2"   ,"Memo Code2"   ,"Codigo do Memo"            ,"Codigo del Memo"           ,"Memo Code"                 ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚€" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJK" ,"21" ,"AJK_MOTIVO" ,"M" ,80		,0 ,"Motivo"       ,"Motivo"       ,"Motivo"       ,"Motivo Rejeicao"           ,"Motivo Rejeicao"           ,"Motivo Rejeicao"           ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,"E_MSMM(AJK->AJK_CODME1)"                                                    ,""    ,1 ,"‚À" ,"" ,""  ,"" ,"N" ,"A" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o código do documento"}
PutHelp("PAJK_DOCUME",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AEA" ,"55" ,"AEA_EVEN88" ,"C" ,01		,0 ,"Pre Apont."   ,"Pre Apont."   ,"Pre Apont."   ,"Incluir Pre Apontamentos?" ,"Incluir Pre Apontamentos?" ,"Incluir Pre Apontamentos?" ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,"" ,""    ,"6" ,"S"})
aAdd( aSX3 ,{"AFV" ,"23" ,"AFV_PREREC" ,"C" ,01		,0 ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apontamento Recursos"  ,"Pre Apontamento Recursos"  ,"Pre Apontamento Recursos"  ,"@!"                ,'Pertence("1234")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"" ,""                   ,"" ,""    ,"1" ,"S"})
aAdd( aSX3 ,{"AFX" ,"23" ,"AFX_PREREC" ,"C" ,01		,0 ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apontamento Recursos"  ,"Pre Apontamento Recursos"  ,"Pre Apontamento Recursos"  ,"@!"                ,'Pertence("1234")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"" ,""                   ,"" ,""    ,"1" ,"S"})
aAdd( aSX3 ,{"AEA" ,"56" ,"AEA_EVEN89" ,"C" ,01		,0 ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,"" ,""    ,"6" ,"S"})
aAdd( aSX3 ,{"AFV" ,"24" ,"AFV_APRPRE" ,"C" ,01		,0 ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"" ,""                   ,"" ,""    ,"1" ,"S"})
aAdd( aSX3 ,{"AFX" ,"24" ,"AFX_APRPRE" ,"C" ,01		,0 ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"" ,""                   ,"" ,""    ,"1" ,"S"})

// 01.09.08
Aadd( aSx3 ,{"AFS", "11", "AFS_EDT",	"C",12  ,0 ,"EDT","EDT" ,"EDT" ,"Codigo da EDT" ,"Codigo de EDT" ,"EDT Code" ," " ," " ,"€€€€€€€€€€€€€€" ," " ,"AFC", 1, "‚€"," ", " ", " ","S","A","R"," ", " ", " ", " ", " ", " ", "PmsSetF3('AFC',1)"," ", "014" ," ", "S"})
//fim 01.09.08

//////////////////////////////////////////////////////////////////
// 2008.04.15
//
aAdd( aSX3 ,{"AFA" ,"33" ,"AFA_RESP  " ,"C" ,1  ,0 ,"Responsavel?" ,"Responsavel?" ,"Responsavel?" ,"Responsavel Principal?   " ,"Responsavel Principal?   " ,"Responsavel Principal?   " ,"@!                                           " ,"Pertence('12')                                                                                                                  " ,"€€€€€€€€€€€€€€ " ,'"2"                                                                                                                             ' ,"      " ,0 ,"þÀ" ," " ," " ,"U" ,"N" ,"A" ,"R" ," " ,"                                                                                                                                " ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,"1=Sim;2=Nao" ,space(20) ,space(60) ,space(80) ,"   " ," " ,"S"})
aAdd( aSX3 ,{"AF9" ,"72" ,"AF9_FNC   " ,"C" ,15 ,0 ,"FNC         " ,"FNC         " ,"FNC         " ,"Codigo da FNC            " ,"Codigo da FNC            " ,"Codigo da FNC            " ,"@R 99999999999/9999"                           ,"                                                                                                                                " ,"€€€€€€€€€€€€€€ " ,"                                                                                                                                " ,"QI2   " ,0 ,"þÀ" ," " ," " ,"U" ,"N" ,"V" ,"R" ," " ,"                                                                                                                                " ,space(128) ,space(128) ,space(128) ,space(20) ,space(60) ,space(80) ,"   " ,"7" ,"S"})
aAdd( aSX3 ,{"AF9" ,"73" ,"AF9_REVFNC" ,"C" ,02 ,0 ,"Rev. FNC    " ,"Rev. FNC    " ,"Rev. FNC    " ,"Revisao da FNC           " ,"Revisao da FNC           " ,"Revisao da FNC           " ,"@!                                           " ,"                                                                                                                                " ,"€€€€€€€€€€€€€€ " ,"                                                                                                                                " ,"QI2   " ,0 ,"þÀ" ," " ," " ,"U" ,"N" ,"V" ,"R" ," " ,"                                                                                                                                " ,space(128) ,space(128) ,space(128) ,space(20) ,space(60) ,space(80) ,"   " ,"7" ,"S"})
aAdd( aSX3 ,{"AF9" ,"74" ,"AF9_ACAO  " ,"C" ,15 ,0 ,"Acao/Plano  " ,"Acao/Plano  " ,"Acao/Plano  " ,"Codigo da Acao/Plano     " ,"Codigo da Acao/Plano     " ,"Codigo da Acao/Plano     " ,"@R 99999999999/9999"                           ,"                                                                                                                                " ,"€€€€€€€€€€€€€€ " ,"                                                                                                                                " ,"QI3   " ,0 ,"þÀ" ," " ," " ,"U" ,"N" ,"V" ,"R" ," " ,"                                                                                                                                " ,space(128) ,space(128) ,space(128) ,space(20) ,space(60) ,space(80) ,"   " ,"7" ,"S"})
aAdd( aSX3 ,{"AF9" ,"75" ,"AF9_REVACA" ,"C" ,02 ,0 ,"Rev.Aca/Etap" ,"Rev.Aca/Etap" ,"Rev.Aca/Etap" ,"Revisao da Acao/Etapa    " ,"Revisao da Acao/Etapa    " ,"Revisao da Acao/Etapa    " ,"@!                                           " ,"                                                                                                                                " ,"€€€€€€€€€€€€€€ " ,"                                                                                                                                " ,"QI3   " ,0 ,"þÀ" ," " ," " ,"U" ,"N" ,"V" ,"R" ," " ,"                                                                                                                                " ,space(128) ,space(128) ,space(128) ,space(20) ,space(60) ,space(80) ,"   " ,"7" ,"S"})
aAdd( aSX3 ,{"AF9" ,"76" ,"AF9_TPACAO" ,"C" ,02 ,0 ,"Tipo Ac/Etap" ,"Tipo Ac/Etap" ,"Tipo Ac/Etap" ,"Tipo da Acao/Etapa       " ,"Tipo da Acao/Etapa       " ,"Tipo da Acao/Etapa       " ,"@!                                           " ,"                                                                                                                                " ,"€€€€€€€€€€€€€€ " ,"                                                                                                                                " ,"      " ,0 ,"þÀ" ," " ," " ," " ,"N" ,"V" ,"R" ," " ,"                                                                                                                                " ,space(128) ,space(128) ,space(128) ,space(20) ,space(60) ,space(80) ,"   " ,"7" ,"S"})
U_UPDPROJECT(@aSX3, 3)
aAdd( aSX3 ,{"AE8" ,"40" ,"AE8_CODRD0" ,"C" ,06 ,0 ,"Participante" ,"Participante" ,"Participante" ,"Codigo do Participante   " ,"Codigo do Participante   " ,"Codigo do Participante   " ,"@!"                                            ,'Vazio().OR.ExistCpo("RD0")'                                                                                                       ,"€€€€€€€€€€€€€€ " ,""                                                                                                                                 ,"RD0"    ,1 ,"–€" ,""  ,""  ,""  ,"S" ,""  ,""  ,""  ,""                                                                                                                                 ,""                                                                                                                                 ,"" ,"" ,"" ,"" ,"PMRD0WHEN()" ,"" ,"1" ,"S"})

//////////////////////////////////////////////////////////////////
// 2007.05.14

aAdd( aSX3 ,{"AFY" ,"08" ,"AFY_DATAF"  ,"D" ,08 ,0 ,"DT Final"     ,"Fch. Final"   ,"Final Date"   ,"Data Final"                ,"Fecha Final"               ,"Final Date"                ,"99/99/9999"                                    ,""                                                                                                                                 ,"€€€€€€€€€€€€€€ " ,""                                                                                                                                 ,""       ,1 ,"ƒ€" ,""  ,""  ,""  ,"S" ,""  ,""  ,""  ,""                                                                                                                                 ,"" ,""  ,"" ,""  ,"" ,"" ,"" ,""  ,"S"})

// Controle de Execucao da Tarefa
aAdd( aSX3 ,{"AFW" ,"01" ,"AFW_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AFW" ,"02" ,"AFW_RECURS" ,"C" ,15		,0 ,"Recurso"      ,"Recurso"      ,"Resource"     ,"Codigo do Recurso"         ,"Codigo del Recurso"        ,"Resource Code"             ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AE8" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFW" ,"03" ,"AFW_PROJET" ,"C" ,10		,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF8" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFW" ,"04" ,"AFW_TAREFA" ,"C" ,nTamTrf,0 ,"Tarefa"       ,"Tarea"        ,"Task"         ,"Tarefa do Projeto"         ,"Tarea del Proyecto"        ,"Project task"              ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF9" ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AFW" ,"05" ,"AFW_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data de Execucao"          ,"Fecha de la Ejecucion"     ,"Execute date"              ,"@D"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFW" ,"06" ,"AFW_HORA"   ,"C" ,05		,0 ,"Hora"         ,"Hora Ejec."   ,"Exec. Hour"   ,"Hora de Execucao"          ,"Hora de la Ejec."          ,"Exec. Hour"                ,"99:99"             ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PAFW_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código do recurso que esta", " executando a tarefa"}
PutHelp("PAFW_RECURS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código do projeto que esta em", " andamento pelo recurso."}
PutHelp("PAFW_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código da tarefa em  andamento", " pelo recurso."}
PutHelp("PAFW_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a data que o recurso iniciou a", " tarefa."}
PutHelp("PAFW_DATA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a hora que o recurso iniciou a ", "tarefa"}
PutHelp("PAFW_HORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// Cadastro de Funcoes
aAdd( aSX3 ,{"AN1" ,"01" ,"AN1_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AN1" ,"02" ,"AN1_CODIGO" ,"C" ,nTamFco,0 ,"Função"       ,"Funcione"     ,"Role"         ,"Codigo da Funcao"          ,"Codigo de la funcion"      ,"Role Code"                 ,"@!"                ,"ExistChav( 'AN1', M->AN1_CODIGO+M->AN1_INTQNC, 1 )"                        ,"€€€€€€€€€€€€€€°" ,""                                                                           ,"AN1" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,"051" ,""  ,"S"})
aAdd( aSX3 ,{"AN1" ,"03" ,"AN1_DESCRI" ,"C" ,70		,0 ,"Descrição"    ,"Descripcion"  ,"Description"  ,"Descrição"                 ,"Descripcion"               ,"Description"               ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"þÀ" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN1" ,"04" ,"AN1_NIVSUP" ,"C" ,nTamFco,0 ,"Nivel Sup."   ,"Nivel Sup."   ,"Super. Level" ,"Nivel Superior"            ,"Nivel Superior"            ,"Super. Level"              ,"@!"                ,"( Vazio() .OR. ExistCpo('AN1') )"                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AN1" ,1 ,"þÀ" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"051" ,""  ,"S"})
aAdd( aSX3 ,{"AN1" ,"05" ,"AN1_INTQNC" ,"C" ,01		,0 ,"Integra QNC"  ,"Integra QNC"  ,"Integra QNC"  ,"Integrado com Etapas"      ,"Integrado com Etapas"      ,"Integrado com Etapas"      ,"@!"                ,"Pertence('12')"                                                            ,"€€€€€€€€€€€€€€ " ,"'2'"                                                                        ,""    ,1 ,"þÀ" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Sim;2=Nao"                                         ,"1=Sim;2=Nao"                                         ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AE8" ,"41" ,"AE8_FUNCAO" ,"C" ,nTamFco,0 ,"Cod.Função"   ,"Cod.Funcione" ,"Cod.Role"     ,"Codigo da Funcao"          ,"Codigo de la funcion"      ,"Role Code"                 ,"@!"                ,"Vazio() .OR. ExistCpo('AN1')"                                              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AN1" ,1 ,"þÀ" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"051" ,""  ,"S"})

If PMSX3Field("AN1_CODIGO", "X3_VALID","ExistChav( 'AN1', M->AN1_CODIGO+M->AN1_INTQNC, 1 )")
	lSX3 := .T.
	cAlias += "/AN1"
	aAdd(aArqUpd, "AN1")
EndIf

If PMSX3Field("AN1_NIVSUP", "X3_VALID","( Vazio() .OR. ExistCpo('AN1') )")
	lSX3 := .T.
	cAlias += "/AN1"
	aAdd(aArqUpd, "AN1")
EndIf

aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PAN1_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código da função"}
PutHelp("PAN1_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a descrição da função"}
PutHelp("PAN1_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código da função superior"}
PutHelp("PAN1_NIVSUP",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Identifica se o registro está integrado ", "com o registro do cadastro de Cargos"}
PutHelp("PAN1_INTQNC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código da função"}
PutHelp("PAE8_FUNCAO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// Tipo de Tarefa
aAdd( aSX3 ,{ "AN4" ,"01" ,"AN4_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"           ,"Sucursal del Sistema"        ,"System's branch"             ,"99"                ,""                                                  ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""       ,""                                                                     ,"033" ,""  ,"S"})
aAdd( aSX3 ,{ "AN4" ,"02" ,"AN4_TIPO"   ,"C" ,02     ,0 ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Código do Tipo de Tarefa"    ,"Código do Tipo de Tarefa"    ,"Código do Tipo de Tarefa"    ,"@!"                ,'ExistChav( "AN4", M->AN4_TIPO+M->AN4_INTQNC )'     ,"€€€€€€€€€€€€€€°" ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI" ,""                                                                     ,""    ,""  ,"S"})
aAdd( aSX3 ,{ "AN4" ,"03" ,"AN4_DESCRI" ,"C" ,30     ,0 ,"Descrição"    ,"Descripcion"  ,"Description"  ,"Descrição do Tipo de Tarefa" ,"Descrição do Tipo de Tarefa" ,"Descrição do Tipo de Tarefa" ,"@!"                ,""                                                  ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"þÀ" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""       ,""                                                                     ,""    ,""  ,"S"})
aAdd( aSX3 ,{ "AN4" ,"04" ,"AN4_INTQNC" ,"C" ,01     ,0 ,"Integra QNC"  ,"Integra QNC"  ,"Integra QNC"  ,"Integrado com Etapas"        ,"Integrado com Etapas"        ,"Integrado com Etapas"        ,"@!"                ,"Pertence('12')"                                    ,"€€€€€€€€€€€€€€ " ,"'2'"                                                                        ,""    ,1 ,"þÀ" ,"" ,""  ,"" ,"S" ,"V" ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Sim;2=Nao"                                         ,"1=Sim;2=Nao"                                         ,"" ,""       ,""                                                                     ,""    ,""  ,"S"})
aAdd( aSX3 ,{ "AF9" ,"90" ,"AF9_TIPPAR" ,"C" ,02     ,0 ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Código do Tipo de Tarefa"    ,"Código do Tipo de Tarefa"    ,"Código do Tipo de Tarefa"    ,"@!"                ,"Vazio() .OR. ExistCpo( 'AN4' )"                    ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AN4" ,1 ,"þÀ" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""       ,""                                                                     ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFV" ,"06" ,"AFV_GRPUSR" ,"C" ,06 ,0 ,"Grp Usuários" ,"Grp Usuários" ,"Grp Usuários" ,"Codigo do Grupo de Usuários" ,"Codigo do Grupo de Usuários" ,"Codigo do Grupo de Usuários" ,"@!",''                                                                                                 ,"€€€€€€€€€€€€€€ " ,""                                                                                                                                 ,"GRP"    ,1 ,"‚À" ,""  ,""  ,""  ,"S" ,""  ,""  ,""  ,""                                                                                                                                 ,""                                                                                                                                 ,""                                                                                                                                 ,""                                                                                                                                 ,""                     ,""                                                             ,""                                                                      ,""    ,"1" ,"S"})
aAdd( aSX3 ,{"AFX" ,"06" ,"AFX_GRPUSR" ,"C" ,06 ,0 ,"Grp Usuários" ,"Grp Usuários" ,"Grp Usuários" ,"Codigo do Grupo de Usuários" ,"Codigo do Grupo de Usuários" ,"Codigo do Grupo de Usuários" ,"@!",''                                                                                                 ,"€€€€€€€€€€€€€€ " ,""                                                                                                                                 ,"GRP"    ,1 ,"‚À" ,""  ,""  ,""  ,"S" ,""  ,""  ,""  ,""                                                                                                                                 ,""                                                                                                                                 ,""                                                                                                                                 ,""                                                                                                                                 ,""                     ,""                                                             ,""                                                                      ,""    ,"1" ,"S"})
If PMSX3Field("AFV_USER", "X3_RESERV", "‚À" )
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFV_USER", "X3_USADO", "€€€€€€€€€€€€€€ " )
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFX_USER", "X3_RESERV", "‚À" )
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf

If PMSX3Field("AFX_USER", "X3_USADO", "€€€€€€€€€€€€€€ " )
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf

If PMSX3Field("AN4_TIPO", "X3_VALID",'ExistChav( "AN4", M->AN4_TIPO+M->AN4_INTQNC )')
	lSX3 := .T.
	cAlias += "/AN4"
	aAdd(aArqUpd, "AN4")
EndIf

If PMSX3Field("AN4_INTQNC", "X3_VISUAL","V")
	lSX3 := .T.
	cAlias += "/AN4"
	aAdd(aArqUpd, "AN4")
EndIf

aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PAN4_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Código identificador do Tipo de ", "Tarefa para ser relacionado a uma", "tarefa do projeto." }
PutHelp("PAN4_TIPO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a descrição referente ao ", "tipo de tarefa."}
PutHelp("PAN4_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Identifica se o registro está integrado ", "com o registro do cadastro de Etapas"}
PutHelp("PAN4_INTQNC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Código identificador do Tipo de ", "Tarefa para ser relacionado a uma", "tarefa do projeto." }
PutHelp("PAF9_TIPPAR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// >> Permissao de Visualizacao da Tarefa no Monitor de Tarefas
aAdd( aSX3 ,{"AEA" ,"65" ,"AEA_EVEN36" ,"C" ,01 ,0 ,"Trf. Monitor"   ,"Trf. Monitor"   ,"Trf. Monitor"   ,"Visual.Tarefas Monitor?" ,"Visual.Tarefas Monitor?" ,"Visual.Tarefas Monitor?" ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,"" ,""    ,"2" ,"S"})

aPHelpPor := {"Fase do projeto 36. Indica se as tarefas ", "do projeto podem ser visualizadas no ", "monitor de tarefas."}
PutHelp("PAEA_EVEN36",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
// <<

//////////////////////////////////////////////////////////////////
// 2010.05.03
aAdd( aSX3 ,{"AJM" ,"01" ,"AJM_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"02" ,"AJM_CODIGO" ,"C" ,06     ,0 ,"Cod.It.Verif" ,"Cod.It.Verif" ,"It.Verif.Cod" ,"Cod. Item de Verificacao"  ,"Cod. Item de Verificacion" ,"Check list item code"      ,""                  ,'ExistChav("AJM")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"03" ,"AJM_DESCRI" ,"C" ,70     ,0 ,"Descricao"    ,"Descripcion"  ,"Description"  ,"Descricao Verificacao"     ,"Descripcion Verificacion"  ,"Check list description"    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"04" ,"AJM_CODBLK" ,"C" ,255    ,0 ,"CodeBlk Acao" ,"CdBlk Accion" ,"Action CdBlk" ,"Acao (bloco codigo)"       ,"Accion (bloco codigo)"     ,"Action (code block)"       ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"05" ,"AJM_CODBLT" ,"C" ,01     ,0 ,"Acao do Item" ,"Accion Item"  ,"Item Action"  ,"Tratamento CodeBlock Acao" ,"Tratam. CodeBlock Accion"  ,"Action CodeBlock treat."   ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Nao Executar;2=Opcional;3=Obrigatorio"             ,"1=No Ejecutar;2=Opcional;3=Obligatorio"              ,"1=Don't Execute;2=Optional;3=Mandatory"              ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"06" ,"AJM_CNDEXB" ,"C" ,100    ,0 ,"Cond.Exibir"  ,"Cond.Exibir"  ,"Show Condit." ,"Condicao para exibir item" ,"Condicion p/ exibir item"  ,"Condition to show item"    ,""                  ,"Vazio() .Or. PMS090Chk(M->AJM_CNDEXB)"                                     ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"07" ,"AJM_CNDEXE" ,"C" ,100    ,0 ,"Cond.p/Exec." ,"Cond.p/Exec." ,"Exec.Condit." ,"Condicao p/ executar item" ,"Condicion p/ejecutar item" ,"Condition to execute item" ,""                  ,"Vazio() .Or. PMS090Chk(M->AJM_CNDEXE)"                                     ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"08" ,"AJM_CNDCMP" ,"C" ,100    ,0 ,"Cnd.Cumpr.It" ,"Cnd.Cumpl.It" ,"Accomp.Cond." ,"Cond. p/ item cumprido"    ,"Cond. p/ item cumplido"    ,"Cond.to accomplished item" ,""                  ,"Vazio() .Or. PMS090Chk(M->AJM_CNDCMP)"                                     ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"09" ,"AJM_OBRIGA" ,"C" ,01     ,0 ,"Obrigatorio?" ,"¿Obligator.?" ,"Mandatory?"   ,"Obrigatorio / Opcional"    ,"Obligatorio / Opcional"    ,"Mandatory / Optional"      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Obrigatorio;2=Opcional"                            ,"1=Obligatorio;2=Opcional"                            ,"1=Mandatory;2=Optional"                              ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"10" ,"AJM_REPEXE" ,"C" ,01     ,0 ,"Pode repetir" ,"Puede repet." ,"Can repeat"   ,"Permite repeticao?"        ,"¿Permite la repeticion?"   ,"Allows repetition?"        ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJM" ,"11" ,"AJM_SOLAPR" ,"C" ,01     ,0 ,"Solic Aprov?" ,"¿Solic Aprb?" ,"Prom. Appr.?" ,"Solicita aprovacao?"       ,"¿Solicita aprobacion?"     ,"Prompts approval?"         ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,'"2"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,"R"  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})


aPHelpPor := {"Filial"}
PutHelp("PAJM_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código do item de check list"}
PutHelp("PAJM_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a descrição do", "item de check list"}
PutHelp("PAJM_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a ação (codeblock)", "do item de check list"}
PutHelp("PAJM_CODBLK",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o tratamento do codeblock", "do item de check list"}
PutHelp("PAJM_CODBLT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a condição para exibir", "o item de check list"}
PutHelp("PAJM_CNDEXB",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a condição para executar", "o item de check list"}
PutHelp("PAJM_CNDEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a condição para cumprir", "o item de check list"}
PutHelp("PAJM_CNDCMP",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Item obrigatório?"}
PutHelp("PAJM_OBRIGA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Permite a repetição?"}
PutHelp("PAJM_REPEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Solicita Aprovacao?"}
aHelpEng:={"Requests Approval?"}
aHelpSpa:={"¿Solicita Aprobacion?"}
PutHelp("PAJM_SOLAPR",aPHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd( aSX3 ,{"AJN" ,"01" ,"AJN_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"02" ,"AJN_CODIGO" ,"C" ,06     ,0 ,"Cod.ChkLst"   ,"Cod.ChkLst"   ,"ChkList Code" ,"Codigo do check list"      ,"Codigo del check list"     ,"Check list code"           ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"03" ,"AJN_ORDEM"  ,"C" ,06     ,0 ,"Ordem Item"   ,"Ordem Item"   ,"Item Order"   ,"Ordem do item"             ,"Ordem del item"            ,"Item order"                ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"04" ,"AJN_ITEM"   ,"C" ,06     ,0 ,"Item ChkList" ,"Item ChkList" ,"ChkList Item" ,"Item ChkList relacionado"  ,"Item ChkList relacionado"  ,"Check list item related"   ,""                  ,'ExistCpo("AJM")'                                                           ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AJM" ,1 ,"“€" ,"" ,"S" ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"05" ,"AJN_DESCRI" ,"C" ,70     ,0 ,"Descricao"    ,"Descripcion"  ,"Description"  ,"Descricao Verificacao"     ,"Descripcion Verificacion"  ,"Check list description"    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"V" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"06" ,"AJN_OBRIGA" ,"C" ,01     ,0 ,"Obrigatorio?" ,"¿Obligator.?" ,"Mandatory?"   ,"Obrigatorio / Opcional"    ,"Obligatorio / Opcional"    ,"Mandatory / Optional"      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Obrigatorio;2=Opcional"                            ,"1=Obligatorio;2=Opcional"                            ,"1=Mandatory;2=Optional"                              ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJN" ,"07" ,"AJN_REPEXE" ,"C" ,01     ,0 ,"Pode repetir" ,"Puede repet." ,"Can repeat"   ,"Permite repeticao?"        ,"¿Permite la repeticion?"   ,"Allows repetition?"        ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Filial"}
PutHelp("PAJN_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o código do Check List"}
PutHelp("PAJN_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a ordem do", "item de check list"}
PutHelp("PAJN_ORDEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o item de check list"}
PutHelp("PAJN_ITEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Descrição"}
PutHelp("PAJN_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Item obrigatório?"}
PutHelp("PAJN_OBRIGA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Permite a repetição?"}
PutHelp("PAJN_REPEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AJO" ,"01" ,"AJO_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"02" ,"AJO_PROJET" ,"C" ,10		,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,'ExistCpo("AF8",,1)'                                                        ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF8" ,1 ,"“€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"03" ,"AJO_REVISA" ,"C" ,04		,0 ,"Versao"       ,"Version"      ,"Version"      ,"Versao do Projeto"         ,"Version del Proyecto"      ,"Project version"           ,"9999"              ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"04" ,"AJO_TAREFA" ,"C" ,nTamTrf,0 ,"Tarefa"       ,"Tarea"        ,"Task"         ,"Tarefa do Projeto"         ,"Tarea del Proyecto"        ,"Project task"              ,""                  ,'ExistCpo("AF9", M->AJO_PROJET+M->AJO_REVISA+M->AJO_TAREFA,1)'              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF9" ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,'PmsSetF3("AF9",10)' ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"05" ,"AJO_ORDEM"  ,"C" ,06		,0 ,"Ordem Check"  ,"Ordem Check"  ,"Check Order"  ,"Ordem de verificacao"      ,"Ordem de verificacion"     ,"Check order"               ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"06" ,"AJO_ITEM"   ,"C" ,06		,0 ,"Item ChkList" ,"Item ChkList" ,"ChkList Item" ,"Item ChkList relacionado"  ,"Item ChkList relacionado"  ,"Check list item related"   ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,"S" ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"07" ,"AJO_DESCRI" ,"C" ,70		,0 ,"Descricao"    ,"Descripcion"  ,"Description"  ,"Descricao Verificacao"     ,"Descripcion Verificacion"  ,"Check list description"    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"V" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"08" ,"AJO_OBRIGA" ,"C" ,01		,0 ,"Obrigatorio?" ,"¿Obligator.?" ,"Mandatory?"   ,"Obrigatorio / Opcional"    ,"Obligatorio / Opcional"    ,"Mandatory / Optional"      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Obrigatorio;2=Opcional"                            ,"1=Obligatorio;2=Opcional"                            ,"1=Mandatory;2=Optional"                              ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"09" ,"AJO_REPEXE" ,"C" ,01		,0 ,"Pode repetir" ,"Puede repet." ,"Can repeat"   ,"Permite repeticao?"        ,"¿Permite la repeticion?"   ,"Allows repetition?"        ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Nao"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"10" ,"AJO_INI"    ,"C" ,33		,0 ,"Chk iniciada" ,"Chk iniciada" ,"Chk Started"  ,"Verificacao iniciada"      ,"Verificacion iniciada"     ,"Verification started"      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"11" ,"AJO_FIM"    ,"C" ,33		,0 ,"Chk Concluid" ,"Chk efectuad" ,"Chk Finished" ,"Verificacao concluída"     ,"Verificacion efectuada"    ,"Verification finished"     ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"12" ,"AJO_MARK"   ,"C" ,02		,0 ,"Marcacao/Chk" ,"Marcac./Chk"  ,"Mark/Check"   ,"Marcacao/Chk"              ,"Marcacion/Check"           ,"Mark/Check"                ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"13" ,"AJO_STATUS" ,"C" ,02		,0 ,"Status"       ,"Estatus"       ,"Status"       ,"Status"                    ,"Estatus"                    ,"Status"                    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,"R" ,"" ,"" ,"00=Não se Aplica;01=Não Enviado;02=Env. Aprovacao;03=Reprovado;04=Aprovado","00=No se Aplica;01=No Enviado;02=Env. Aprobacion;03=Reprobado;04=Aprobado","00=Innaplicable;01=Not Sent;02=Approval Sent;03=Rejected;04=Approved","" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJO" ,"14" ,"AJO_WFID"   ,"C" ,240	,0 ,"ID Processo"  ,"ID Proceso"   ,"Process ID"   ,"ID do processo"            ,"ID del proceso"            ,"ID of process"                ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"V" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Filial"}
PutHelp("PAJO_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o código do projeto"}
PutHelp("PAJO_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a revisão do projeto"}
PutHelp("PAJO_REVISA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o código da tarefa"}
PutHelp("PAJO_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a ordem de verificação"}
PutHelp("PAJO_ORDEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o item do check", "list relacionado"}
PutHelp("PAJO_ITEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Descrição"}
PutHelp("PAJO_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Item obrigatório?"}
PutHelp("PAJO_OBRIGA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Permite a repetição?"}
PutHelp("PAJO_REPEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Indica se a verificação", "já foi iniciada"}
PutHelp("PAJO_INI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Indica se a verificação", "já foi concluída"}
PutHelp("PAJO_FIM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Checkmark"}
PutHelp("PAJO_MARK",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor:={}
aHelpSpa:={}
aHelpEng:={}
aAdd(aPHelpPor,'Status de Aprovacao do Processo de')
aAdd(aPHelpPor,'Check-List enviado para o ECM.')
aAdd(aHelpSpa,'Estatus de Aprobacion del Proceso de ')
aAdd(aHelpSpa,'Check-List Enviado para el ECM.')
aAdd(aHelpEng,'Status of Check-List Process Approval ')
aAdd(aHelpEng,'Sent to the ECM.')



PutHelp("PAJO_STATUS",aPHelpPor,aHelpEng,aHelpSpa,.T.)

aPHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
aAdd(aPHelpPor,'Id do Processo Gerado pelo ECM.')
aAdd(aPHelpPor,'Utilizado para o Rastro entre ')
aAdd(aPHelpPor,'o Check-List e o Processo.')
aAdd(aHelpSpa,'Id del Proceso Generado por el ECM.')
aAdd(aHelpSpa,'Utilizado para el Rastro entre')
aAdd(aHelpSpa,'el Check-List y el proceso.')
aAdd(aHelpEng,'Id of the Process Generated by ECM.')
aAdd(aHelpEng,'Used for the Trace between')
aAdd(aHelpEng,' Check-List and the process.')

PutHelp("PAJO_WFID",aPHelpPor,aHelpEng,aHelpSpa,.T.)

aAdd( aSX3 ,{"AJQ" ,"01" ,"AJQ_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"             ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AJQ" ,"02" ,"AJQ_CODIGO" ,"C" ,06     ,0 ,"Cod.ChkLst"   ,"Cod.ChkLst"   ,"ChkList Code" ,"Codigo do check list"      ,"Codigo del check list"     ,"Check list code"             ,""                  ,'ExistChav("AJQ")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJQ" ,"03" ,"AJQ_DESCRI" ,"C" ,70     ,0 ,"Descricao"    ,"Descripcion"  ,"Description"  ,"Descricao Verificacao"     ,"Descripcion Verificacion"  ,"Check list description"      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJQ" ,"04" ,"AJQ_TIPTAR" ,"C" ,02     ,0 ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Codigo do Tipo Tarefa"     ,"Codigo del Tipo Tarea"     ,"Type Task Code"              ,"@!"                ,"ExistCpo('AN4') .AND. PA091VldTrf()"                                       ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AN4" ,1 ,"þÀ" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Filial"}
PutHelp("PAJQ_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Entre com o código do check list"}
PutHelp("PAJQ_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Descrição Verificação"}
PutHelp("PAJQ_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Código identificador do Tipo de Tarefa ", "para ser relacionado ao checklist."}
PutHelp("PAJQ_TIPTAR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)



aAdd( aSX3 ,{"AF9" ,"90" ,"AF9_CHKLST" ,"C" ,06 ,0 ,"Cod.ChkLst"   ,"Cod.ChkLst"   ,"ChkList Code" ,"Codigo do check list"      ,"Codigo del check list"     ,"Check list code"           ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,"AJQ" ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Código do Check List"}
PutHelp("PAF9_CHKLST",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AFE" ,"19" ,"AFE_CODMEM" ,"C" ,06 ,0 ,"Cod. Memo"    ,"Cod. Memo"    ,"Memo Code"    ,"Codigo do Memo"            ,"Codigo del Memo"           ,"Memo Code"                 ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFE" ,"20" ,"AFE_COMENT" ,"M" ,80 ,0 ,"Coment.Compl" ,"Coment.Compl" ,"Full Remark"  ,"Comentario completo"       ,"Comentario completo"       ,"Full Remark"               ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,"E_MSMM(AFE->AFE_CODMEM)"                                                    ,""    ,1 ,"‚À" ,"" ,""  ,"" ,"N" ,"A" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Entre com o código do memo"}
PutHelp("PAFE_CODMEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Entre com o comentario","completo"}
PutHelp("PAFE_COMENT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

If PMSX3Field("AFE_MEMO", "X3_TITULO","Coment.Resum")
	lSX3 := .T.
	cAlias += "/AFE"
	aAdd(aArqUpd, "AFE")
EndIf

If PMSX3Field("AFE_MEMO", "X3_DESCRIC","Comentario resumido")
	lSX3 := .T.
	cAlias += "/AFE"
	aAdd(aArqUpd, "AFE")
EndIf

//////////////////////////////////////////////////////////////////
// 2010.06.15
aAdd( aSX3 ,{"AN7" ,"01" ,"AN7_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AN7" ,"02" ,"AN7_USER"   ,"C" ,06     ,0 ,"Usuario"      ,"Usuario"      ,"User"         ,"Codigo do Usuario"         ,"Codigo del Usuario"        ,"User Code"                 ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN7" ,"04" ,"AN7_FUNCAO" ,"C" ,10     ,0 ,"Rotina"       ,"Rotina"       ,"Routine"      ,"Nome da Rotina"            ,"Nombre de la Rotina"       ,"Routine Name"              ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN7" ,"05" ,"AN7_ALIAS"  ,"C" ,03     ,0 ,"Alias"        ,"Alias"        ,"Alias"        ,"Alias do Filtro"           ,"Alias del Filtro"          ,"Filter Alias"              ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN7" ,"06" ,"AN7_FILTR"  ,"C" ,15     ,0 ,"Nome"         ,"Nombre"       ,"Name"         ,"Nome do Filtro"            ,"Nombre del Filtro"         ,"Filter Name"               ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN7" ,"07" ,"AN7_EXPR"   ,"C" ,254    ,0 ,"Expressao"    ,"Expresion"    ,"Expression"   ,"Expressao de Filtro"       ,"Expresion de Filtro"       ,"Filter Expresion"          ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"             ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Informe a filial do sistema"}
PutHelp("PAN7_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Código do usuário do sistema", "que o filtro pertence"}
PutHelp("PAN7_USER",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Nome da rotina que chamou", "a função parambox"}
PutHelp("PAN7_FUNCAO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Alias do filtro a ser utilizado", "na lista de opções da caixa de", "combinação do Tipo de parâmetro", "Filtro de usuario da função", "parambox"}
PutHelp("PAN7_ALIAS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Nome do filtro a ser utilizado", "na lista de opções da caixa de", "combinação do Tipo de parâmetro", "Filtro de usuario da função", "parambox"}
PutHelp("PAN7_FILTR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Expressão de filtro", "configurada pelo usuario"}
PutHelp("PAN7_EXPR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


//////////////////////////////////////////////////////////////////
// 2010.07.14
aAdd( aSX3 ,{"AN3" ,"01" ,"AN3_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AN3" ,"02" ,"AN3_ORDEM"  ,"C" ,     03,0 ,"Ordem"        ,"Ordem"        ,"Order"        ,"Ordem"                     ,"Ordem"                     ,"Order"                     ,"@!"                ,'ExistChav("AN3")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN3" ,"03" ,"AN3_REGRA"  ,"C" ,    200,0 ,"Regra"        ,"Regla"        ,"Rule"         ,"Regra"                     ,"Regla"                     ,"Rule"                      ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN3" ,"04" ,"AN3_HORAS"  ,"C" ,     50,0 ,"Horas"        ,"Horas"        ,"Hours"        ,"Expr. do numero de horas"  ,"Expr. del numero de horas" ,"Hours ammont expression"   ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN3" ,"05" ,"AN3_TIPO"   ,"C" ,      1,0 ,"Tipo"         ,"Tipo"         ,"Type"         ,"Tipo do Apontamento"       ,"Tipo del Apunte"           ,"Annotation Type"           ,"@!"                ,'Pertence("123")'                                                           ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"“€" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"1=Produtivo;2=Improdutivo;3=Retrabalho de Terceiros" ,"1=Produtivo;2=Improdutivo;3=Retrabalho de Terceiros" ,"1=Produtivo;2=Improdutivo;3=Retrabalho de Terceiros" ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

If PMSX3Field("AN3_ORDEM", "X3_VALID",'ExistChav("AN3")')
	lSX3 := .T.
	cAlias += "/AN3"
	aAdd(aArqUpd, "AN3")
EndIf

aPHelpPor := {"Insira a filial"}
PutHelp("PAN3_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a ordem"}
PutHelp("PAN3_ORDEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a condição de", "execução da regra"}
PutHelp("PAN3_REGRA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a expressão que irá", "retornar o número de horas"}
PutHelp("PAN3_HORAS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o tipo", "do apontamento"}
PutHelp("PAN3_TIPO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


aAdd( aSX3 ,{"AF8" ,"51" ,"AF8_PAR002" ,"C" ,  1,0 ,"Tp.Ctr.Rej."  ,"Tp.Ctr.Rec."  ,"Rej.Ctr.Tp."  ,"Tipo Controle Rejeicao"    ,"Tipo Control de Rechazo"   ,"Rejection Control Type"    ,""                  ,'Pertence("123")'                                                           ,"€€€€€€€€€€€€€€ " ,'"3"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Por FNC;2=Por Tarefa;3=Não Utiliza"                ,"1=Por FNC;2=Por Tarea;3=No Usa"                      ,"1=By FNC;2=By Task;3=Don't Use"                      ,"" ,""                   ,""                                                                           ,""    ,"1" ,"S"})

aPHelpPor := {"Insira o tipo de", "controle de rejeição"}
PutHelp("PAF8_PAR002",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


aAdd( aSX3 ,{"AF9" ,"91" ,"AF9_TPHORA" ,"C" ,  1,0 ,"Tipo Horas"   ,"Tipo Horas"   ,"Hours type"   ,"Tipo de horas"             ,"Tipo de horas"             ,"Hours Type"                ,""                  ,'Pertence("123")'                                                           ,"€€€€€€€€€€€€€€ " ,'"3"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Produtiva;2=Improdutiva;3=Não Utiliza"             ,"1=Productiva;2=Inproductiva;3=No Usa"                ,"1=Productive;2=Unproductive;3=Don't Use"             ,"" ,""                   ,""                                                                           ,""    ,"1" ,"S"})

aPHelpPor := {"Insira o tipo de", "horas da tarefa"}
PutHelp("PAF9_TPHORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


aAdd( aSX3 ,{"AFU" ,"25" ,"AFU_TPHORA" ,"C" ,  1,0 ,"Tipo Horas"   ,"Tipo Horas"   ,"Hours type"   ,"Tipo de horas"             ,"Tipo de horas"             ,"Hours Type"                ,""                  ,'Vazio() .Or. Pertence( "123" )'                                            ,"€€€€€€€€€€€€€€ " ,'"3"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Produtiva;2=Improdutiva;3=Não Utiliza"             ,"1=Productiva;2=Inproductiva;3=No Usa"                ,"1=Productive;2=Unproductive;3=Don't Use"             ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := {"Insira o tipo de", "horas da tarefa"}
PutHelp("PAFU_TPHORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


//////////////////////////////////////////////////////////////////
// 2010.07.16
//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM	,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AN2" ,"01" ,"AN2_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"02" ,"AN2_CTRRVS" ,"C" ,01		,0 ,"Ctrl.Versao"  ,"Ctrl.Version" ,"Vers.Control" ,"Controle de Revisao"       ,"Control de Revision"       ,"Revision Control"          ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"03" ,"AN2_PROJET" ,"C" ,10		,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"04" ,"AN2_REVISA" ,"C" ,04		,0 ,"Revisao"      ,"Version"      ,"Version"      ,"Revisao do Projeto"        ,"Version del Proyecto"      ,"Project version"           ,"9999"              ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"05" ,"AN2_TAREFA" ,"C" ,nTamTrf,0 ,"Tarefa"       ,"Tarea"        ,"Task"         ,"Tarefa do Projeto"         ,"Tarea del Proyecto"        ,"Project task"              ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"06" ,"AN2_RECURS" ,"C" ,15		,0 ,"Recurso"      ,"Recurso"      ,"Resource"     ,"Codigo do Recurso"         ,"Codigo del Recurso"        ,"Resource Code"             ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"07" ,"AN2_DOCUME" ,"C" ,09		,0 ,"Documento"    ,"Documento"    ,"Document"     ,"Codigo do Documento"       ,"Codigo del Documento"      ,"Document Code"             ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"08" ,"AN2_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data do Apontamento"       ,"Fecha de la Anotacion"     ,"Annotation date"           ,"99/99/9999"        ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"09" ,"AN2_HORAI"  ,"C" ,05		,0 ,"Hora Inicial" ,"Hora Inicio"  ,"Initial Hour" ,"Hora Inicial Realizado"    ,"Hora Inicio Realizado"     ,"Executed Initial Hour"     ,"99:99"             ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"10" ,"AN2_HORAF"  ,"C" ,05		,0 ,"Hora Final"   ,"Hora Final"   ,"Final Hour"   ,"Hora Final Realizado"      ,"Hora Final Realizado"      ,"Final Hour Executed"       ,"99:99"             ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"11" ,"AN2_HQUANT" ,"N" ,12		,2 ,"Qt. Horas"    ,"Ctd. Horas"   ,"Hour No."     ,"Quantidade de Horas"       ,"Cantidad de Horas"         ,"Number of Hours"           ,"@E 999,999,999.99" ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN2" ,"12" ,"AN2_RECORI" ,"C" ,15		,0 ,"Rec. Ori."    ,"Rec. Ori."    ,"Orig.Resour." ,"Recurso Original"          ,"Recurso Original"          ,"Original Resource"         ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})


aPHelpPor := {"Insira a filial"}
PutHelp("PAN2_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o controle de revisao"}
PutHelp("PAN2_CTRRVS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o código do projeto"}
PutHelp("PAN2_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a revisao do projeto"}
PutHelp("PAN2_REVISA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a tarefa do projeto"}
PutHelp("PAN2_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o recurso"}
PutHelp("PAN2_RECURS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o codigo do documento"}
PutHelp("PAN2_DOCUME",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a data do apontamento"}
PutHelp("PAN2_DATA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a hora inicial", "realizado"}
PutHelp("PAN2_HORAI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a hora final", "realizado"}
PutHelp("PAN2_HORAF",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a quantidade", "de horas"}
PutHelp("PAN2_HQUANT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o recurso da", "tarefa anterior"}
PutHelp("PAN2_RECORI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

If PMSX3Field("AFU_TPHORA", "X3_CBOX","1=Produtiva;2=Improdutiva;3=Retrabalho de Terceiros")
	lSX3 := .T.
	cAlias += "/AFU"
	aAdd(aArqUpd, "AFU")
EndIf

// Bloqueio de Apontamento de Tarefas com Horas Excedidas
aAdd( aSX3 ,{"AF8" ,"50" ,"AF8_PAR001" ,"C" ,01 ,0 ,"Bloq.Apt.rec.","Bloq.Apt.rec.","Bloq.Apt.rec.","Bloqueio Apont. Recursos","Bloqueio Apont. Recursos","Bloqueio Apont. Recursos","@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Habilita;2=Desabilita"                        ,"1=Habilita;2=Desabilita"                        ,"1=Habilita;2=Desabilita"                        ,"" ,""                   ,"" ,""    ,"7" ,"S"})

aPHelpPor := { "Permite o bloqueio de apontamento de", " horas de recursos quando a quantidade", " informada for superior a quantidade", " prevista na tarefa." }
PutHelp("PAF8_PAR001",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

//2010.08.11
//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AFD" ,"10" ,"AFD_TPVREL" ,"C" ,  1,0 ,"Tp.Vl.Rel"    ,"Tp.Vl.Rel"    ,"Rep.Vl.Tp"    ,"Tp Validac Relacionamento" ,"Tp Valid Relacionamiento"  ,"Relations.Validation Type" ,"@!"                ,'Pertence("01")'                                                            ,"€€€€€€€€€€€€€€ " ,'"0"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"0=Nao Valida;1=Valida o relacionamento"              ,"0=No Valida;1=Valida el relacionamiento"             ,"0=Don't valid;1=Valid relationship"                  ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AJ4" ,"10" ,"AJ4_TPVREL" ,"C" ,  1,0 ,"Tp.Vl.Rel"    ,"Tp.Vl.Rel"    ,"Rep.Vl.Tp"    ,"Tp Validac Relacionamento" ,"Tp Valid Relacionamiento"  ,"Relations.Validation Type" ,"@!"                ,'Pertence("01")'                                                            ,"€€€€€€€€€€€€€€ " ,'"0"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,"0=Nao Valida;1=Valida o relacionamento"              ,"0=No Valida;1=Valida el relacionamiento"             ,"0=Don't valid;1=Valid relationship"                  ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := { "Informar o tipo de validação", "do relacionamento. ","0 = Não valida (default), ", "1 = Valida o relacionamento." }
PutHelp("PAFD_TPVREL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
PutHelp("PAJ4_TPVREL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

//2010.08.20
//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AF9" ,"92" ,"AF9_RASTRO" ,"N" ,  2,0 ,"Limit.Rst."   ,"Limit.Rst."   ,"TrackLimit"   ,"Limitacao do Rastreio"     ,"Limitacion del rastreo"    ,"Tracking limit"            ,"@E 99"             ,'Positivo()'                                                                ,"€€€€€€€€€€€€€€ " ,'1'                                                                          ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AE8" ,"42" ,"AE8_RASTRO" ,"N" ,  2,0 ,"Limit.Rst."   ,"Limit.Rst."   ,"TrackLimit"   ,"Limitacao do Rastreio"     ,"Limitacion del rastreo"    ,"Tracking limit"            ,"@E 99"             ,'Positivo()'                                                                ,"€€€€€€€€€€€€€€ " ,'1'                                                                          ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AFA" ,"34" ,"AFA_RSPANT" ,"C" ,  2,0 ,"Resp.Ant."    ,"Resp.Ant."    ,"Prev.Resp."   ,"Responsavel Anterior"      ,"Responsable Anterior"      ,"Previous Responsible"      ,"@!"                ,''                                                                          ,"€€€€€€€€€€€€€€ " ,''                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := { "Informe o nível de rastreamento", "de predecessoras." }
PutHelp("PAF9_RASTRO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
PutHelp("PAE8_RASTRO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira o item do responsável", "do passo anterior." }
PutHelp("PAFA_RSPANT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AN8" ,"01" ,"AN8_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033" ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"02" ,"AN8_PROJET" ,"C" ,10		,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,'ExistCpo("AF8",,1)'                                                        ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF8" ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"03" ,"AN8_REVISA" ,"C" ,04		,0 ,"Revisao"      ,"Version"      ,"Version"      ,"Revisao do Projeto"        ,"Version del Proyecto"      ,"Project version"           ,"9999"              ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"04" ,"AN8_TAREFA" ,"C" ,nTamTrf,0 ,"Tarefa"       ,"Tarea"        ,"Task"         ,"Tarefa do Projeto"         ,"Tarea del Proyecto"        ,"Project task"              ,""                  ,'ExistCpo("AF9", M->AN8_PROJET+M->AN8_REVISA+M->AN8_TAREFA,1)'              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF9" ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"05" ,"AN8_TRFORI" ,"C" ,nTamTrf,0 ,"Tarefa Ori"   ,"Tarea Ori"    ,"Ori.Task"     ,"Tarefa origem da rejeicao" ,"Tarea origem del rechazo"  ,"Rejection original task"   ,""                  ,'ExistCpo("AF9", M->AN8_PROJET+M->AN8_REVISA+M->AN8_TRFORI,1)'              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF9" ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"014" ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"06" ,"AN8_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data"                      ,"Fecha"                     ,"Date"                      ,"99/99/9999"        ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"07" ,"AN8_HORA"   ,"C" ,05		,0 ,"Hora"         ,"Hora"         ,"Time"         ,"Hora"                      ,"Hora"                      ,"Time"                      ,"99:99"             ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"S" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"08" ,"AN8_CODMEM" ,"C" ,06		,0 ,"Cod. Memo"    ,"Cod. Memo"    ,"Memo Code"    ,"Codigo do Memo"            ,"Codigo del Memo"           ,"Memo Code"                 ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,"‚€" ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"09" ,"AN8_MOTIVO" ,"M" ,80		,0 ,"Motivo"       ,"Razon"        ,"Reason"       ,"Motivo"                    ,"Razon"                     ,"Reason"                    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€€" ,"E_MSMM(AN8->AN8_CODMEM)"                                                    ,""    ,1 ,"‚À" ,"" ,""  ,"" ,"N" ,"A" ,"V" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"10" ,"AN8_STATUS" ,"C" ,01		,0 ,"Status"       ,"Status"       ,"Status"       ,"Status"                    ,"Status"                    ,"Status"                    ,"@!"                ,'Vazio() .Or. Pertence("123")'                                              ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Aprovado;2=Rejeitado;3=Encerrado"                  ,"1=Aprobado;2=Rechazado;3=Cerrado"                    ,"1=Approved;2=Rejected;3=Finished"                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aAdd( aSX3 ,{"AN8" ,"11" ,"AN8_HORAS"  ,"N" ,07		,2 ,"Horas"        ,"Horas"        ,"Hour"         ,"Horas"                     ,"Horas"                     ,"Hours"                     ,"@E 9,999.99"       ,"Positivo()"                                                                ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})

aPHelpPor := { "Insira a filial." }
PutHelp("PAN8_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira o projeto." }
PutHelp("PAN8_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira a revisão." }
PutHelp("PAN8_REVISA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira a tarefa." }
PutHelp("PAN8_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira a tarefa que", "originou a rejeição." }
PutHelp("PAN8_TRFORI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira a data." }
PutHelp("PAN8_DATA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := { "Insira a hora." }
PutHelp("PAN8_HORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Entre com o código do memo."}
PutHelp("PAN8_CODMEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o motivo da rejeição."}
PutHelp("PAN8_MOTIVO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira o status."}
PutHelp("PAN8_STATUS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Insira a quantidade de horas."}
PutHelp("PAN8_HORAS",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AF8" ,"52" ,"AF8_PAR003" ,"C" ,  1,0 ,"Devol.Hrs."   ,"Devol.Hrs."   ,"Hrs.Devol."   ,"Devolv. Horas"             ,"Devuelve Horas"           ,"Returns hours"              ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,'"2"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Não"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,"1" ,"S"})

aPHelpPor := {"Informe se a rejeição por tarefa", "irá devolver as horas utilizadas", "para analisar a rejeição ou não."}
PutHelp("PAF8_PAR003",aPHelpPor,aPHelpPor,aPHelpPor,.T.)


//aEstrut:= {ARQUIV,ORDEM,"X3_CAMPO"   ,TIPO,TAM,DC,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"        ,"X3_VALID"                                                                  ,"X3_USADO"        ,"X3_RELACAO"                                                                 ,X3_F3 ,NV,RESRV,CHK,TRGR,PRP,BRWS,VISL,CNTX,OBR,VLD,"X3_CBOX"                                             ,"X3_CBOXSPA"                                          ,"X3_CBOXENG"                                          ,PIC,"X3_WHEN"            ,"X3_INIBRW"                                                                  ,GRPSXG,FLDR,"X3_PYME"}
aAdd( aSX3 ,{"AF8" ,"53" ,"AF8_PAR004" ,"C" ,  1,0 ,"Ctr.Apon."   ,"Ctr.Apun."   ,"Ctrl.Annot."   ,"Controle de Apontamentos?"             ,"Controle de Apunte?"           ,"Control of Annotation"              ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,'"2"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Não"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,"1" ,"S"})

aPHelpPor := {"Informe se havera controle de ", "apontamentos."}
PutHelp("PAF8_PAR004",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// Determina se realiza o calculo de esforco das tarefas e suas EDTs
aAdd( aSX3 ,{"AF8" ,"54" ,"AF8_PAR005" ,"C" ,  1,0 ,"Calc.Esforc."   ,"Calc.Esforc."   ,"Eff.Calc."   ,"Calcula Esforco da Trf/EDT?"             ,"Calcula Esfuerzo de Trf/EDT?"             ,"Trf/EDT Effort Calc."             ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,'"1"'                                                                        ,""    ,1 ,"†À" ,"" ,""  ,"" ,"N" ,"A" ,""  ,"" ,"" ,"1=Sim;2=Não"                                         ,"1=Si;2=No"                                           ,"1=Yes;2=No"                                          ,"" ,""                   ,""                                                                           ,""    ,"1" ,"S"})

aPHelpPor := {"Determine se o calculo do esforco das ", "tarefas e suas EDTs"}
PutHelp("PAF8_PAR005",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// 23/08/12 
// Determina se realiza o calculo de impostos de produtos ou recursos associados a tarefa
aAdd( aSX3 ,{"AF8" ,"55" ,"AF8_PAR006" ,"C" ,  1,0 ,"Calc.Tribut." ,"Calc.Tribut." ,"Calc.Tribut." ,"Calc. Impostos da Trf/EDT" ,"Calc. Impostos da Trf/EDT" ,"Calc. Impostos da Trf/EDT" ,"@!" ,"Pertence('12')" ,"€€€€€€€€€€€€€€ " ,"'2'" ,"" ,1 ,"†À" ,"" ,"" ,"" ,"N" ,"A" ,"" ,"" ,"" ,"1=Sim;2=Não" ,"1=Si;2=No" ,"1=Yes;2=No" ,"" ,"" ,"" ,"" ,"1" ,"S"})

aPHelpPor := {"Informe se deverá ser efetuado o cálculo ", "do custo dos impostos para os produtos ou ", "recursos associados a uma tarefa."}
PutHelp("PAF8_PAR006",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

If PMSX3Field("AE8_ACUMUL", "X3_USADO",'€€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CUSFIX", "X3_WHEN",'M->AE8_TPREAL $ "1235"')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_TMPAD", "X3_WHEN",'M->AE8_TPREAL $ "1"')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CODFUN", "X3_WHEN",'M->AE8_TPREAL $ "3"')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_PRODREA", "X3_WHEN",'')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CUSMEN", "X3_WHEN",'M->AE8_TPREAL $ "5"')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CUSFIX", "X3_VALID",'Positivo()')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_TMPAD", "X3_VALID",'(Vazio() .AND. !(M->AE8_TPREAL == "1")) .OR. (M->AE8_TMPAD>"500".And.ExistCpo("SF5"))')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CODFUN", "X3_VALID",'(Vazio() .AND. !(M->AE8_TPREAL == "3")) .OR. PMSPesqSRA()')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_PRDREA", "X3_VALID",'(Vazio() .AND. !(M->AE8_TPREAL=="1")) .OR. ExistCPO("SB1")')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AE8_CUSMEN", "X3_VALID",'Positivo()')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf

If PMSX3Field("AFU_RECURS", "X3_VALID", 'ExistCpo("AE8")')
	lSX3 := .T.
	cAlias += "/AFU"
	aAdd(aArqUpd, "AFU")
EndIf

If PMSX3Field("AFU_CUSTO1", "X3_TRIGGER", "S" )
	lSX3 := .T.
	cAlias += "/AFU"
	aAdd(aArqUpd, "AFU")
EndIf

If PMSX3Field("AF2_COMPOS", "X3_VISUAL", "V" )
	lSX3 := .T.
	cAlias += "/AF2"
	aAdd(aArqUpd, "AF2")
EndIf

If PMSX3Field("AF9_COMPOS", "X3_VISUAL", "V" )
	lSX3 := .T.
	cAlias += "/AF9"
	aAdd(aArqUpd, "AF9")
EndIf

// 2007.05.14 - FIM

//01.09.08 = INICIO
If SX3->(dbSeek("AFS_NUMSEQ"))
	RecLock("SX3",.F.)
		SX3->X3_ORDEM := "05"    
	MsUnlock()
	aAdd(aArqUpd, "AFS")
	cAlias += "/AFS"
EndIf

If SX3->(dbSeek("AFS_QUANT"))
	RecLock("SX3",.F.)
		SX3->X3_ORDEM := "13"
		SX3->X3_VISUAL := "A"
	MsUnlock()
	aAdd(aArqUpd, "AFS")
	cAlias += "/AFS"
EndIf

If SX3->(dbSeek("AFS_PROJET"))
	RecLock("SX3",.F.)
		SX3->X3_TRIGGER := "S"
	MsUnlock()                
	aAdd(aArqUpd, "AFS")
	cAlias += "/AFS"
EndIf
 
// 27-07-09 --- IMPLAMENTACAO DO PARAMATRO MV_PMSOPSC            
If PMSX3Field("AFM_TAREFA", "X3_TRIGGER",'S')
	lSX3 := .T.
	cAlias += "/AFM"
	aAdd(aArqUpd, "AFM")
EndIf
If PMSX3Field("AFM_PLANEJ", "X3_USADO",'€€€€€€€€€€€€€€ ')
	lSX3 := .T.
	cAlias += "/AFM"
	aAdd(aArqUpd, "AFM")
EndIf
If PMSX3Field("AFM_TRT", "X3_USADO",'€€€€€€€€€€€€€€ ')
	lSX3 := .T.
	cAlias += "/AFM"
	aAdd(aArqUpd, "AFM")
EndIf                                                

If PMSX3Field("AFG_TAREFA", "X3_TRIGGER",'S')
	lSX3 := .T.
	cAlias += "/AFG"
	aAdd(aArqUpd, "AFG")
EndIf
If PMSX3Field("AFG_PLANEJ", "X3_USADO",'€€€€€€€€€€€€€€ ')
	lSX3 := .T.
	cAlias += "/AFG"
	aAdd(aArqUpd, "AFG")
EndIf
If PMSX3Field("AFG_TRT", "X3_USADO",'€€€€€€€€€€€€€€ ')
	lSX3 := .T.
	cAlias += "/AFG"
	aAdd(aArqUpd, "AFG")
EndIf              

// FIM IMPLEMENTAÇAO MV_PMSOPSC

//01.09.08 = FIM

// 29/05/2006 - INICIO
// atualização para o campo AF?_BDI/AF?_VALBDI, permitindo a alteração
// de tamanho e decimais
PMSX3Field("AFF_PERC"    ,"X3_RESERV" ,Chr(254) + Chr(128))
PMSX3Field("AF9_BDI"    ,"X3_RESERV" ,Chr(254) + Chr(128))
PMSX3Field("AF2_BDI"    ,"X3_RESERV" ,Chr(254) + Chr(128))
PMSX3Field("AF9_VALBDI" ,"X3_RESERV" ,Chr(254) + Chr(128))
PMSX3Field("AF2_VALBDI" ,"X3_RESERV" ,Chr(254) + Chr(128))
// 29/05/2006 - FIM

// 14/04/2011 - INICIO
PMSX3Field("AE8_CODRD0"    ,"X3_RESERV" , Chr(146) + Chr(192))
PMSX3Field("AE8_CODRD0"    ,"X3_USADO" , '€€€€€€€€€€€€€€ ')
// 14/04/2011 - FIM

// 06/01/2009 - INICIO
// atualização para o campo AF9_ORDEM, permitindo a alteração de tamanho
lSX3 := PMSX3Field("AF9_ORDEM", "X3_RESERV", Chr(146) + Chr(192))
lSX3 := PMSX3Field("AFC_ORDEM", "X3_RESERV", Chr(146) + Chr(192))
// 6/01/2009 - FIM                                          


// Inicio - 01.09.08
// FORA DE USO
If PMSX3Field("AFS_MOVPRJ", "X3_USADO",'€€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

If PMSX3Field("D2_TRT", "X3_USADO",'€€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/SD2"
	aAdd(aArqUpd, "SD2")
EndIf

If PMSX3Field("AFS_REVISA ", "X3_USADO",'€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

If PMSX3Field("AFS_TRT ", "X3_USADO",'€€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

//USADOS
If PMSX3Field("AFS_EDT", "X3_USADO",'€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

If PMSX3Field("AFS_TAREFA", "X3_USADO",'€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

If PMSX3Field("AFS_PROJET", "X3_USADO",'€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf

If PMSX3Field("AFS_QUANT", "X3_USADO",'€€€€€€€€€€€€€€')
	lSX3 := .T.
	cAlias += "/AFS"
	aAdd(aArqUpd, "AFS")
EndIf
// 01.09.08 FIM

// atualização para o campo AFE_MEMO, permitindo a alteração de tamanho
PMSX3Field("AFE_MEMO"   ,"X3_RESERV" ,Chr(146) + Chr(192))

// 10/09/2007 - INICIO
If PMSX3Field("F4_MOVPRJ", "X3_VALID", 'Pertence("12345")' )
	lSX3 := .T.
	cAlias += "/SF4"
	aAdd(aArqUpd, "AF9")
EndIf

If PMSX3Field("F4_MOVPRJ", "X3_CBOX", "1=Receita;2=Despesa;3=Nao movimenta;4=Dev.Despesa;5=Receita/Despesa" )
	lSX3 := .T.
EndIf

If PMSX3Field("F4_MOVPRJ", "X3_CBOXSPA", "1=Ingreso;2=Gasto;3=No mueve;4=Dev. Gasto;5=Ingreso/Gasto" )
	lSX3 := .T.
EndIf

If PMSX3Field("F4_MOVPRJ", "X3_CBOXENG", "1=Receipt;2=Expanse;3=Do No Move;4=Expense Return;5=Receipt/Expanse" )
	lSX3 := .T.
EndIf
// 10/09/2007 - FIM

//03.01.2008 - INICIO
If PMSX3Field("AF3_TIPO"   ,"X3_RELACAO", "" )
	lSX3 := .T.
EndIf

If PMSX3Field("AF3_UM"     ,"X3_RELACAO", "" )
	lSX3 := .T.
EndIf

If PMSX3Field("AF3_DESCRI" ,"X3_RELACAO", "" )
	lSX3 := .T.
EndIf

If PMSX3Field("AF3_SEGUM"  ,"X3_RELACAO", "" )
	lSX3 := .T.
EndIf
//03.01.2008 - FIM

//28/03/2011
If PMSX3Field("AFL_TAREFA", "X3_VALID", "PmsVldTar('AFL')" )
	lSX3 := .T.
	cAlias += "/AFL"  
	aAdd(aArqUpd, "AFL")
EndIf
//23/09/13 - Alteração do Valid
If PMSX3Field("AFH_PROJET", "X3_VALID", "PMSVldTrPr()" )
	lSX3 := .T.
	cAlias += "/AFH"
	aAdd(aArqUpd, "AFH")
EndIf
If PMSX3Field("AFH_TAREFA", "X3_VALID", "PmsVldTar('AFH') .And. PMSVldTrPr()" )
	lSX3 := .T.
	cAlias += "/AFH"
	aAdd(aArqUpd, "AFH")
EndIf
If PMSX3Field("AFR_TAREFA", "X3_VALID", "PmsVldTar('AFR')")
	lSX3 := .T.
	cAlias += "/AFR"
	aAdd(aArqUpd, "AFR")
EndIf
If PMSX3Field("AFT_TAREFA", "X3_VALID", "PmsVldTar('AFT')" )
	lSX3 := .T.
	cAlias += "/AFT"
	aAdd(aArqUpd, "AFT")
EndIf
If PMSX3Field("AFN_TAREFA", "X3_VALID", "PmsVldTar('AFN')" )
	lSX3 := .T.
	cAlias += "/AFN"
	aAdd(aArqUpd, "AFN")
EndIf

If PMSX3Field("AFM_TAREFA", "X3_VALID", "PmsVldTar('AFM')" )
	lSX3 := .T.
	cAlias += "/AFM"
	aAdd(aArqUpd, "AFM")
EndIf
//23/09/13 - Alteração do Valid
If PMSX3Field("D3_TASKPMS", "X3_VALID", "PmsVldTar('SD3') .And. PMSVldTrPr() .AND. (Vazio().Or.A240VldPrj())" )
	lSX3 := .T.
	cAlias += "/SD3"
	aAdd(aArqUpd, "SD3")
EndIf
//28/03/2010

//04/04/11
If PMSX3Field("AJ7_TAREFA", "X3_VALID", "PmsVldTar('AJ7')" )
	lSX3 := .T.
	cAlias += "/AJ7"
	aAdd(aArqUpd, "AJ7")
EndIf
//04/04/11

// 12.08.2008
aAdd( aSX3 ,{"AE8" ,"38" ,"AE8_PREREC" ,"C" ,01 ,0 ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apt.Rec." ,"Pre Apontamento Recursos" ,"Pre Apontamento Recursos"  ,"Pre Apontamento Recursos"  ,"@!"                ,'Pertence("1234")'                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"1=Bloqueado;2=Visualizar;3=Alterar;4=Controle Total" ,"" ,""                   ,"" ,"" ,"4" ,"S"})
aAdd( aSX3 ,{"AE8" ,"39" ,"AE8_APRPRE" ,"C" ,01 ,0 ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Apr.Pre Apon" ,"Aprova Pre Apontamento?"  ,"Aprova Pre Apontamento?"   ,"Aprova Pre Apontamento?"   ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"1=Bloqueado;2=Controle Total"                        ,"" ,""                   ,"" ,"" ,"4" ,"S"})
aAdd( aSX3 ,{"AFU" ,"24" ,"AFU_PREREC" ,"C" ,01 ,0 ,"Pre Apont?"   ,"Pre Apont?"   ,"Pre Apont?"   ,"Gerado por Pre-Apont?"    ,"Gerado por Pre-Apont?"     ,"Gerado por Pre-Apont?"     ,"@!"                ,'Pertence("12")'                                                            ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,"V" ,"R" ,"" ,"" ,"1=Sim;Não"                                           ,"1=Sim;Não"                                           ,"1=Sim;2=Não"                                         ,"" ,""                   ,"" ,"" ,"1" ,"S"})
// 12.08.2008

// 09.12.2008
AADD(aSX3,{"AFJ","16","AFJ_EMPEST","N",12,2,"Saldo.Emp","Saldo.Res","All.Bal",;
           "Saldo de Empenho","Saldo del Reserva","Allocated Balance","@E 999,999,999.99","Positivo()","€€€€€€€€€€€€€€ "," ","AFJ",1,;
           "‚À"," "," "," ","S","A","R"," "," ",;
           " "," "," "," "," "," "," "," ","S"}) 
AADD(aSX3,{"AFJ","17","AFJ_EMPES2","N",12,2,"Sal.Emp.2","Sal.Res.2","Al.Bal.2",;
           "Saldo de Empenho 2 Un.","Saldo del Reserva 2 Un.","Allocated Balance 2 Un.","@E 999,999,999.99","Positivo()","€€€€€€€€€€€€€€ "," ","AFJ",1,;
           "‚À"," "," "," ","S","A","R"," ", " ",;
           " "," "," "," "," "," "," "," ","S"}) 
// 09.12.2008

// > Notificacao por eMail
//
// AN5 - Eventos de Projeto
//
aAdd( aSX3 ,{"AN5" ,"01" ,"AN5_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033"    ,""  ,"S"})
aPHelpPor := {"Codigo que identifica a filial da", " empresa usuária do sistema."}
PutHelp("PAN5_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN5" ,"02" ,"AN5_EVENT" ,"C" , 15,0, "Evento"       ,"Evento"     ,"Evento"       ,"Codigo do Evento"         ,"Codigo do Evento"      ,"Codigo do Evento"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€°" ,""                                                                           ,""    ,1 ,"ƒ€"   ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do evento do projeto."}
PutHelp("PAN5_EVENT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN5" ,"03" ,"AN5_DESCRI" ,"C" , 30,0, "Descrição"       ,"Descrição", "Descrição", "Descrição do Evento"         ,"Descrição do Evento"      ,"Descrição do Evento"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a descrição do evento do projeto"}
PutHelp("PAN5_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN5" ,"04" ,"AN5_ROTINA" ,"C" , 12,0, "Rotina"       ,"Rotina", "Rotina", "Nome da Rotina"         ,"Nome da Rotina"      ,"Nome da Rotina"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o nome da rotina em que ocorre o", "evento do projeto."}
PutHelp("PAN5_ROTINA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

//
// AN6 - Notificacao dos Eventos de Projeto
//
aAdd( aSX3 ,{"AN6" ,"01" ,"AN6_FILIAL" ,"C" ,nTamFil,0 ,"Filial"       ,"Sucursal"     ,"Branch"       ,"Filial do Sistema"         ,"Sucursal del Sistema"      ,"System's branch"           ,"99"                ,""                                                                          ,"€€€€€€€€€€€€€€€" ,""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,"033"    ,""  ,"S"})
aPHelpPor := {"Codigo que identifica a filial da", " empresa usuária do sistema."}
PutHelp("PAN6_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"02" ,"AN6_PROJET" ,"C" ,10 ,0 ,"Projeto"      ,"Proyecto"     ,"Project"      ,"Codigo do Projeto"         ,"Codigo del Proyecto"       ,"Project Code"              ,"@!"                ,'ExistCpo("AF8",,1)'           ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AF8" ,1 ,"ƒ€" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do projeto que ", "o evento faz parte."}
PutHelp("PAN6_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"04" ,"AN6_EVENT" ,"C" , 15,0, "Evento"       ,"Evento"     ,"Evento"       ,"Codigo do Evento"         ,"Codigo do Evento"      ,"Codigo do Evento"           ,"@!"                ,"ExistCpo('AN5',,1) .AND. ExistChav('AN6',M->AN6_PROJET+M->AN6_EVENT,,'EXISTEVT')"        ,"€€€€€€€€€€€€€€°" ,""                                                ,"AN5" ,1 ,"ƒ€"   ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,"INCLUI"                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do evento do projeto."}
PutHelp("PAN6_EVENT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"05" ,"AN6_DESCRI" ,"C" , 30,0, "Descrição"       ,"Descrição", "Descrição", "Descrição do Evento"         ,"Descrição do Evento"      ,"Descrição do Evento"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                            ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"S" ,"A"  ,"R"  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a descrição do evento do projeto"}
PutHelp("PAN6_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"06" ,"AN6_ROTINA" ,"C" , 12,0, "Rotina"       ,"Rotina", "Rotina", "Nome da Rotina"         ,"Nome da Rotina"      ,"Nome da Rotina"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€€",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o nome da rotina em que ocorre o", "evento do projeto."}
PutHelp("PAN6_ROTINA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"07" ,"AN6_USRFUN" ,"M" , 80,0, "Função"       ,"Função", "Função", "Função de Usuário"         ,"Função de Usuário"      ,"Função de Usuário"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a função de usuário que deve ser", "executada."}
PutHelp("PAN6_USRFUN",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"08" ,"AN6_PARA" ,"C" , 01,0, "Para"       ,"Para", "Para", "Enviar para"         ,"Enviar para"      ,"Enviar para"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Recurso;2=Superior Imediato;3=Equipe","1=Recurso;2=Superior Imediato;3=Equipe","1=Recurso;2=Superior Imediato;3=Equipe" ,"", ""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Selecione para quem deve ser enviado a  ", "notificação."}
PutHelp("PAN6_PARA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"09" ,"AN6_COPIA" ,"C" , 01,0, "Copia"       ,"Copia", "Copia", "Enviar copia"         ,"Enviar copia"      ,"Enviar copia"           ,"@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"1=Superior Imediato;2=Todos Superiores;3=Equipe","1=Superior Imediato;2=Todos Superiores;3=Equipe","1=Superior Imediato;2=Todos Superiores;3=Equipe","", ""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Selecione para quem deve ser enviado a  ", "copia da notificação."}
PutHelp("PAN6_COPIA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"10" ,"AN6_ASSUNT" ,"C" , 120,0, "Assunto"       ,"Assunto", "Assunto", "Assunto"       ,"Assunto", "Assunto", "@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"","","","", ""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o assunto do e-mail. Caso deseja", "r uma função de usuario este deve", "ser precedido de igual (=)."}
PutHelp("PAN6_ASSUNT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"AN6" ,"11" ,"AN6_MSG" ,"M" , 80,0, "Mensagem","Mensagem","Mensagem","Mensagem","Mensagem","Mensagem","@!"                ,""                                                                          ,"€€€€€€€€€€€€€€ ",""                                                                           ,""    ,1 ,"þÀ"   ,"" ,""  ,"" ,"N" ,""  ,""  ,"" ,"" ,"","","","", ""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a mensagem do e-mail. Caso desej", "ar uma função de usuario este deve", "ser precedido de igual (=)."}
PutHelp("PAN6_MSG",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
// <

If PMSX3Field("AJK_PROJET" ,"X3_VALID" ,'ExistCpo("AF8",,1) .And. PmsVldFase("AF8", M->AJK_PROJET, "88")')
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJK_DATA" ,"X3_VALID" ,"PMS700Data()")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJK_HORAI" ,"X3_VALID" ,"Vazio() .Or. (AtVldHora(M->AJK_HORAI) .And. PMS700HRI(M->AJK_HORAI))")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJK_HQUANT" ,"X3_VALID" ,"Positivo() .And. PMS700HQT(M->AJK_HQUANT)")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf
// 24.03.2008

If PMSX3Field("AF8_MASCAR", "X3_TAMANHO",25)
	lSX3 := .T.
	cAlias += "/AF8"
	aAdd(aArqUpd, "AF8")
EndIf

//////////////////////////////////////////////////////////////////
//2010.07.28 - Tributos das Tarefas
aAdd( aSX3, {'AN9' ,'01' ,'AN9_FILIAL' ,'C' ,nTamFil,0 ,'Filial'	  ,'Sucursal'	  ,'Branch'		  ,'Filial'				   ,'Sucursal'				,'Branch'					,'' 				 ,'' ,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,''  ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033'   ,'' ,'S'}) 
aAdd( aSX3, {'AN9' ,'02' ,'AN9_PROJET' ,'C' ,10     ,0 ,'Projeto'	  ,'Proyecto'	  ,'Project'	  ,'Codigo do Projeto'     ,'Codigo del Proyecto'	,'Project Code'				,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'03' ,'AN9_REVISA' ,'C' ,4      ,0 ,'Versao'	  ,'Version'	  ,'Version'	  ,'Versao do Projeto'     ,'Version del Proyecto'	,'Project Version'		    ,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'04' ,'AN9_TAREFA' ,'C' ,12     ,0 ,'Tarefa'	  ,'Tarea'		  ,'Task'		  ,'Codigo da Tarefa'	   ,'Codigo de la Tarea'	,'Task Code'				,'@!'  				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'05' ,'AN9_ITEM'   ,'C' ,2      ,0 ,'Item'		  ,'Item'		  ,'Iten'		  ,'Item'				   ,'Item'					,'Iten'						,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'06' ,'AN9_PRODUT' ,'C' ,15     ,0 ,'Cod. Produto','Cod. Produto' ,'Cod. Produto' ,'Codigo do Produto'     ,'Codigo do Produto'		,'Codigo do Produto'		,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'030','' ,'S'})
aAdd( aSX3, {'AN9' ,'07' ,'AN9_RECURS' ,'C' ,15     ,0 ,'Cod. Recurso','Cod. Recurso' ,'Cod. Recurso' ,'Codigo do Recurso'     ,'Codigo do Recurso'		,'Codigo do Recurso'		,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'08' ,'AN9_CODIMP' ,'C' ,3      ,0 ,'Cod. Imposto','Cod. Imposto' ,'Cod. Imposto' ,'Codigo Imposto'        ,'Codigo Imposto'		,'Codigo Imposto'			,'@!'				 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'}) 
aAdd( aSX3, {'AN9' ,'09' ,'AN9_PERC'   ,'N' ,5      ,2 ,'Percentual'  ,'Percentual'   ,'Percentual'   ,'Percentual do Imposto' ,'Percentual do Imposto' ,'Percentual do Imposto'	,'@E 99.99'			 ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aAdd( aSX3, {'AN9' ,'10' ,'AN9_VALIMP' ,'N' ,12     ,2 ,'Val. Imposto','Val. Imposto' ,'Val. Imposto' ,'Valor do Imposto'	   ,'Valor do Imposto'      ,'Valor do Imposto'			,'@E 999,999,999.99' ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'}) 	
aAdd( aSX3, {'AF9' ,'77' ,'AF9_TOTIMP' ,'N' ,12     ,2 ,'Tot.Impostos','Tot.Impostos' ,'Tot.Impostos' ,'Total dos Impostos'    ,'Total dos Impostos'    ,'Total dos Impostos'       ,'@E 999,999,999.99' ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'V','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'4','S'})
aAdd( aSX3, {'AFC' ,'33' ,'AFC_TOTIMP' ,'N' ,12     ,2 ,'Tot.Impostos','Tot.Impostos' ,'Tot.Impostos' ,'Total dos Impostos'    ,'Total dos Impostos'    ,'Total dos Impostos'       ,'@E 999,999,999.99' ,'' ,'€€€€€€€€€€€€€€°' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,'N' ,'V','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'1','S'})
///

// Cadsatro de Tipo de Erro
aAdd( aSX3, {'ANA' ,'01' ,'ANA_FILIAL' ,'C' ,nTamFil,0 ,'Filial'	  ,'Sucursal'	,'Branch'		  ,'Filial'				   ,'Sucursal'				,'Branch'					,'' 				 ,'' 																		,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,'þA' ,'' ,'' ,'' ,''  ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033'   ,'' ,'S'}) 
aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PANA_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANA' ,'02' ,'ANA_CODIGO' ,'C' ,6										,0 ,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'@!' 				 ,'ExistChav("ANA",M->ANA_CODIGO)' 			,"€€€€€€€€€€€€€€ " ,'' ,'ANA' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'INCLUI' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira o codigo do tipo de erro."}
PutHelp("PANA_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANA' ,'03' ,'ANA_DESCRI' ,'C' ,40										,0 ,'Descricao'				,'Descricao'			,'Descricao'			,'Descricao'					,'Descricao'					,'Descricao'					,'@!' 				 ,'' 										,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a descricao do tipo de erro."}
PutHelp("PANA_DESCRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANA' ,'04' ,'ANA_SEVCOD' ,'C' ,1										,0 ,'Criticidade'			,'Criticidade'			,'Criticidade'			,'Criticidade Tipo de Erro'	,'Criticidade Tipo de Erro'	,'Criticidade Tipo de Erro'	,'@!' 				 ,'Pertence("12345")' 						,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'1=Alt.Especif.;2=Baixa;3=Media;4=Alta;5=Critica','1=Alt.Especif.;2=Baixa;3=Media;4=Alta;5=Critica','1=Alt.Especif.;2=Baixa;3=Media;4=Alta;5=Critica','' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a criticidade."}
PutHelp("PANA_SEVCOD",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// Motivo das Rejeicoes
aAdd( aSX3, {'ANB' ,'01' ,'ANB_FILIAL' ,'C' ,nTamFil,0 ,'Filial'	  ,'Sucursal'	,'Branch'		  ,'Filial'				   ,'Sucursal'				,'Branch'					,'' 				 ,'' 																		,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,''  ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033'   ,'' ,'S'}) 
aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PANB_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'02' ,'ANB_FILREJ' ,'C' ,nTamFil,0 ,'Filial Rej.'	  ,'Sucursal Rej'	,'Branch Rej'		  ,'Filial de Rejeicao'				   ,'Filial de Rejeicao'				   ,'Filial de Rejeicao'				   ,'@!' 				 ,'' 																		,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,''  ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033'   ,'' ,'S'}) 
aPHelpPor := {"Código que identifica a filial da", "empresa da rejeicao."}
PutHelp("PANB_FILREJ",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'03' ,'ANB_PROJET' ,'C' ,10 ,0 ,'Projeto'	  ,'Proyecto'	  ,'Project'	  ,'Codigo do Projeto'     ,'Codigo del Proyecto'	,'Project Code'				,''					 ,'ExistCpo("AF8",,1)' 												,"€€€€€€€€€€€€€€ " ,'' ,'AF8' ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira o codigo do projeto"}
PutHelp("PANB_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'04' ,'ANB_REVISA' ,'C' ,4  ,0 ,'Versao'	  ,'Version'	  ,'Version'	  ,'Versao do Projeto'     ,'Version del Proyecto'	,'Project Version'		    ,''					 ,'' 																,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a revisao do projeto"}
PutHelp("PANB_REVISA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'05' ,'ANB_TAREFA' ,'C' ,12 ,0 ,'Tarefa'	  ,'Tarea'		  ,'Task'		  ,'Codigo da Tarefa'	   ,'Codigo de la Tarea'	,'Task Code'				,''  				 ,'ExistCpo("AF9",M->ANB_PROJET+M->ANB_REVISA+M->ANB_TAREFA,1)' 	,"€€€€€€€€€€€€€€ " ,'' ,'AF9'    ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'014','' ,'S'})
aPHelpPor := {"Insira o codigo da tarefa"}
PutHelp("PANB_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'06' ,'ANB_TRFORI' ,'C' ,12 ,0 ,'Trf Ori Reje'	  ,'Trf Ori Reje'		  ,'Trf Ori Reje'		  ,'Tarefa Orig. a Rejeicao  '	   ,'Tarefa Orig. a Rejeicao  '	,'Tarefa Orig. a Rejeicao  '				,''  				 ,'ExistCpo("AF9",M->ANB_PROJET+M->ANB_REVISA+M->ANB_TRFORI,1)' 	,"€€€€€€€€€€€€€€ " ,'' ,'AF9'    ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'014','' ,'S'})
aPHelpPor := {"Insira o codigo da tarefa"}
PutHelp("PANB_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"07" ,"ANB_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data"       ,"Fecha"     ,"date"           ,"@D"                ,""                                                              								,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira a data"}
PutHelp("PANB_DATA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"08" ,"ANB_HORA"   ,"C" ,05		,0 ,"Hora"         ,"Hora"        ,"Hour"         ,"Hora"       ,"Hora"     ,"Hour"           ,"99:99"                ,""                                                              								,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira a hora"}
PutHelp("PANB_HORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'09' ,'ANB_TIPERR' ,'C' ,6		,0 ,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'@!' 				 ,'ExistCpo("ANA")' 			,"€€€€€€€€€€€€€€ " ,'' ,'ANA' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira o codigo do tipo de erro."}
PutHelp("PANB_CODIGO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANB' ,'10' ,'ANB_DSCERR' ,'C' ,40		,0 ,'Descricao'				,'Descricao'			,'Descricao'			,'Descricao'					,'Descricao'					,'Descricao'					,'@!' 				 ,'' 										,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'V','V','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a descricao do tipo de erro."}
PutHelp("PANB_DSCERR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"11" ,"ANB_MOTIVO" ,"M" ,80		,0 ,"Motivo"       ,"Razon"        ,"Reason"       ,"Motivo"                    ,"Razon"                     ,"Reason"                    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira o motivo da rejeicao."}
PutHelp("PANB_MOTIVO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"12" ,"ANB_QUANT" ,"N" ,8		,0 ,"Qt. Rejeic."       ,"Qt. Rejeic."       ,"Qt. Rejeic."       ,"Qtde. de Rejeicoes"		,"Qtde. de Rejeicoes"		,"Qtde. de Rejeicoes"		,"@E 99999999"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a quantidade de rejeicoes"}
PutHelp("PANB_QUANT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"13" ,"ANB_REJEIT" ,"C" ,15		,0 ,"Rej. Por"		,"Rej. Por"		,"Rej. Por"		,"Rejeitado por"		,"Rejeitado por"		,"Rejeitado por"		,"@!"                  ,"ExistCpo('AE8')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AE8"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do recurso que ", "rejeitou a tarefa"}
PutHelp("PANB_REJEIT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"14" ,"ANB_EXEC" ,"C" ,15		,0 ,"Exec. Por"		,"Exec. Por"		,"Exec. Por"		,"Executado por"		,"Executado por"		,"Executado por"		,"@!"                  ,"ExistCpo('AE8')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AE8"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do recurso que", " executou a tarefa"}
PutHelp("PANB_EXEC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"15" ,"ANB_CICLO" ,"N" ,6		,0 ,"Ciclo"		,"Ciclo"		,"Ciclo"		,"Ciclo Rejeicao"		,"Ciclo Rejeicao"		,"Ciclo Rejeicao"		,"@E 999999"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o ciclo da rejeicao"}
PutHelp("PANB_CICLO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"16" ,"ANB_ETPREJ" ,"C" ,2		,0 ,"Etp Rej"		,"Etp Rej"		,"Etp Rej"		,"Etapa Rejeitada"		,"Etapa Rejeitada"		,"Etapa Rejeitada"		,"@!"                  ,"ExistCpo('AN4')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AN4"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo da etapa que rejeitou", " a tarefa"}
PutHelp("PANB_ETPREJ",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"17" ,"ANB_ETPEXE" ,"C" ,2		,0 ,"Etp Exec"		,"Etp Exec"		,"Etp Exec"		,"Etapa Executada"		,"Etapa Executada"		,"Etapa Executada"		,"@!"                  ,"ExistCpo('AN4')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AN4"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo da etapa que executou", " a tarefa rejeitada"}
PutHelp("PANB_ETPEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANB" ,"18" ,"ANB_ITEM" ,"C" ,2		,0 ,"Item"		,"Item"		,"Item"		,"Item"		,"Item"		,"Item"		,"@!"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a sequencia do registro"}
PutHelp("PANB_ITEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

// Motivo das Rejeicoes de Planos de Acao
aAdd( aSX3, {'ANC' ,'01' ,'ANC_FILIAL' ,'C' ,nTamFil,0 ,'Filial'	  ,'Sucursal'	,'Branch'		  ,'Filial'				   ,'Sucursal'				,'Branch'					,'' 				 ,'' 																		,'€€€€€€€€€€€€€€€' ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,''  ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'033'   ,'' ,'S'}) 
aPHelpPor := {"Código que identifica a filial da", "empresa usuária do sistema."}
PutHelp("PANC_FILIAL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANC' ,'02' ,'ANC_PROJET' ,'C' ,10 ,0 ,'Projeto'	  ,'Proyecto'	  ,'Project'	  ,'Codigo do Projeto'     ,'Codigo del Proyecto'	,'Project Code'				,''					 ,'ExistCpo("AF8",,1)' 												,"€€€€€€€€€€€€€€ " ,'' ,'AF8' ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira o codigo do projeto"}
PutHelp("PANC_PROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANC' ,'03' ,'ANC_REVISA' ,'C' ,4  ,0 ,'Versao'	  ,'Version'	  ,'Version'	  ,'Versao do Projeto'     ,'Version del Proyecto'	,'Project Version'		    ,''					 ,'' 																,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a revisao do projeto"}
PutHelp("PANC_REVISA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANC' ,'04' ,'ANC_TAREFA' ,'C' ,12 ,0 ,'Tarefa'	  ,'Tarea'		  ,'Task'		  ,'Codigo da Tarefa'	   ,'Codigo de la Tarea'	,'Task Code'				,''  				 ,'ExistCpo("AF9",M->ANC_PROJET+M->ANC_REVISA+M->ANC_TAREFA,1)' 	,"€€€€€€€€€€€€€€ " ,'' ,'AF9'    ,1 ,"ƒ€" ,'' ,'' ,'' ,'N' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,'014','' ,'S'})
aPHelpPor := {"Insira o codigo da tarefa"}
PutHelp("PANC_TAREFA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"05" ,"ANC_DATA"   ,"D" ,08		,0 ,"Data"         ,"Fecha"        ,"Date"         ,"Data"       ,"Fecha"     ,"date"           ,"@D"                ,""                                                              								,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira a data"}
PutHelp("PANC_DATA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"06" ,"ANC_HORA"   ,"C" ,05		,0 ,"Hora"         ,"Hora"        ,"Hour"         ,"Hora"       ,"Hora"     ,"Hour"           ,"99:99"                ,""                                                              								,"€€€€€€€€€€€€€€ " ,""                                                                           ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira a hora"}
PutHelp("PANC_HORA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANC' ,'07' ,'ANC_TIPERR' ,'C' ,6		,0 ,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Cod.Tp.Erro'			,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'Codigo do Tipo de Erro'		,'@!' 				 ,'ExistCpo("ANA")' 			,"€€€€€€€€€€€€€€ " ,'' ,'ANA' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'A','R','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira o codigo do tipo de erro."}
PutHelp("PANC_TIPERR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3, {'ANC' ,'08' ,'ANC_DSCERR' ,'C' ,40		,0 ,'Descricao'				,'Descricao'			,'Descricao'			,'Descricao'					,'Descricao'					,'Descricao'					,'@!' 				 ,'' 										,"€€€€€€€€€€€€€€ " ,'' ,'' ,1 ,"ƒ€" ,'' ,'' ,'' ,'S' ,'V','V','' ,'' ,'' ,'' ,'' ,'' ,'' ,'' ,''   ,'' ,'S'})
aPHelpPor := {"Insira a descricao do tipo de erro."}
PutHelp("PANC_DSCERR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"09" ,"ANC_MOTIVO" ,"M" ,80		,0 ,"Motivo"       ,"Razon"        ,"Reason"       ,"Motivo"                    ,"Razon"                     ,"Reason"                    ,""                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Insira o motivo da rejeicao."}
PutHelp("PANC_MOTIVO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"10" ,"ANC_QUANT" ,"N" ,8		,0 ,"Qt. Rejeic."       ,"Qt. Rejeic."       ,"Qt. Rejeic."       ,"Qtde. de Rejeicoes"		,"Qtde. de Rejeicoes"		,"Qtde. de Rejeicoes"		,"@E 99999999"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a quantidade de rejeicoes"}
PutHelp("PANC_QUANT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"11" ,"ANC_REJEIT" ,"C" ,15		,0 ,"Rej. Por"		,"Rej. Por"		,"Rej. Por"		,"Rejeitado por"		,"Rejeitado por"		,"Rejeitado por"		,"@!"                  ,"ExistCpo('AE8')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AE8"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do recurso que ", "rejeitou a tarefa"}
PutHelp("PANC_REJEIT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"12" ,"ANC_EXEC" ,"C" ,15		,0 ,"Exec. Por"		,"Exec. Por"		,"Exec. Por"		,"Executado por"		,"Executado por"		,"Executado por"		,"@!"                  ,"ExistCpo('AE8')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AE8"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo do recurso que", " executou a tarefa"}
PutHelp("PANC_EXEC",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"13" ,"ANC_CICLO" ,"N" ,6		,0 ,"Ciclo"		,"Ciclo"		,"Ciclo"		,"Ciclo Rejeicao"		,"Ciclo Rejeicao"		,"Ciclo Rejeicao"		,"@E 999999"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o ciclo da rejeicao"}
PutHelp("PANC_CICLO",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"14" ,"ANC_ETPREJ" ,"C" ,2		,0 ,"Etp Rej"		,"Etp Rej"		,"Etp Rej"		,"Etapa Rejeitada"		,"Etapa Rejeitada"		,"Etapa Rejeitada"		,"@!"                  ,"ExistCpo('AN4')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AN4"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo da etapa que rejeitou", " a tarefa"}
PutHelp("PANC_ETPREJ",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"15" ,"ANC_ETPEXE" ,"C" ,2		,0 ,"Etp Exec"		,"Etp Exec"		,"Etp Exec"		,"Etapa Executada"		,"Etapa Executada"		,"Etapa Executada"		,"@!"                  ,"ExistCpo('AN4')"                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,"AN4"    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe o codigo da etapa que executou", " a tarefa rejeitada"}
PutHelp("PANC_ETPEXE",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aAdd( aSX3 ,{"ANC" ,"16" ,"ANC_ITEM" ,"C" ,2		,0 ,"Item"		,"Item"		,"Item"		,"Item"		,"Item"		,"Item"		,"@!"                  ,""                                                                          ,"€€€€€€€€€€€€€€ " ,""                                                    ,""    ,1 ,"ƒ€" ,"" ,""  ,"" ,"N" ,"A" ,"R" ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""                   ,""                                                                           ,""    ,""  ,"S"})
aPHelpPor := {"Informe a sequencia do registro"}
PutHelp("PANC_ITEM",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

///
If GetNewPar("MV_RMCOLIG",0) > 0 

	aAdd( aSX3 ,{"AFJ" ,ProxSX3('AFJ','AFJ_IDSOLU') ,"AFJ_IDSOLU" ,"C" ,10 ,0 ,;
	"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
	""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
	""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
	"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
	"" ,""    ,"" ,""})
	
	aAdd(aAlterSX3,{"AFJ" ,ProxSX3('AFJ','AFJ_IDSOLU') ,"AFJ_IDSOLU" ,"C" ,10 ,0 ,;
	"ID Protheus" ,"ID Protheus" ,"Protheus ID" ,"ID Protheus"   ,"ID Protheus"   ,"Protheus ID"   ,;
	""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
	""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
	"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
	"" ,""    ,"" ,"S"})
	//////////////////////////////////////////////////////////////////
	// 2009.02.04 
	
	aAdd( aSX3 ,{"AJC" ,ProxSX3('AJC','AJC_ID') ,"AJC_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
    
	aAdd(aAlterSX3,{"AJC" ,ProxSX3('AJC','AJC_ID') ,"AJC_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
				
	aAdd( aSX3 ,{"AFS" ,ProxSX3('AFS','AFS_ID') ,"AFS_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
				
	aAdd(aAlterSX3,{"AFS" ,ProxSX3('AFS','AFS_ID') ,"AFS_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
				
	aAdd( aSX3 ,{"AFN" ,ProxSX3('AFN','AFN_ID') ,"AFN_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
                                      
	aAdd(aAlterSX3,{"AFN" ,ProxSX3('AFN','AFN_ID') ,"AFN_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})   
				
	aAdd( aSX3 ,{"AFR" ,ProxSX3('AFR','AFR_ID') ,"AFR_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
				
	aAdd(aAlterSX3,{"AFR" ,ProxSX3('AFR','AFR_ID') ,"AFR_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
				
	aAdd( aSX3 ,{"AFI" ,ProxSX3('AFI','AFI_ID') ,"AFI_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
	            
	aAdd(aAlterSX3,{"AFI" ,ProxSX3('AFI','AFI_ID') ,"AFI_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"TOP ID" ,"ID TOP"   ,"ID TOP"   ,"TOP ID"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
				
	aAdd( aSX3 ,{"AFU" ,ProxSX3('AFU','AFU_ID') ,"AFU_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
                
	aAdd(aAlterSX3,{"AFU" ,ProxSX3('AFU','AFU_ID') ,"AFU_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
				
	aAdd( aSX3 ,{"AFH" ,ProxSX3('AFH','AFH_ID') ,"AFH_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
		        
	aAdd(aAlterSX3,{"AFH" ,ProxSX3('AFH','AFH_ID') ,"AFH_ID" ,"C" ,10 ,0 ,;
				"ID TOP" ,"ID TOP" ,"ID TOP" ,"ID TOP"   ,"ID TOP"   ,"ID TOP"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
//	aAdd( aSX3 ,{"AF8" ,"49" ,"AF8_FILSOL" ,"N" ,10 ,0 ,;
//				"Filial TOP" ,"Filial TOP" ,"Filial TOP" ,"Filial TOP"   ,"Filial TOP"   ,"Filial TOP"   ,;
//				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
//				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
//				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
//				"" ,""    ,"" ,""})


	//////////////////////////////////////////////////////////////////
	// 2009.10.09
	
	aAdd( aSX3 ,{"AFG" ,ProxSX3('AFG','AFG_IDPROT') ,"AFG_IDPROT" ,"C" ,10 ,0 ,;
				"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""})
                                    
	aAdd(aAlterSX3,{"AFG" ,ProxSX3('AFG','AFG_IDPROT') ,"AFG_IDPROT" ,"C" ,10 ,0 ,;
				"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,"S"}) 
				
	aAdd( aSX3 ,{"AFM" ,ProxSX3('AFM','AFM_IDPROT') ,"AFM_IDPROT" ,"C" ,10 ,0 ,;
 			"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
 			""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
 			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
 			"" ,""    ,"" ,""})                                                                    //
//////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////
// 2010.01.14   

	aAdd(aAlterSX3,{"AFM" ,ProxSX3('AFM','AFM_IDPROT') ,"AFM_IDPROT" ,"C" ,10 ,0 ,;
 			"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
 			""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
 			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
 			"" ,""    ,"" ,"S"})   
 			
	aAdd( aSX3 ,{"AJ7" ,ProxSX3('AJ7','AJ7_IDPROT') ,"AJ7_IDPROT" ,"C" ,10 ,0 ,;
			"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
			""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
			"" ,""    ,"" ,"S"})
			
	aAdd(aAlterSX3,{"AJ7" ,ProxSX3('AJ7','AJ7_IDPROT') ,"AJ7_IDPROT" ,"C" ,10 ,0 ,;
			"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
			""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
			"" ,""    ,"" ,"S"})
			
	aAdd( aSX3 ,{"SC6" ,"A1" ,"C6_PMSID" ,"C" ,10 ,0 ,;
				"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""})  
				
	aAdd(aAlterSX3,{"SC6" ,"A1" ,"C6_PMSID" ,"C" ,10 ,0 ,;
				"ID Protheus" ,"ID Protheus" ,"ID Protheus" ,"ID Protheus"   ,"ID Protheus"   ,"ID Protheus"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""})
//////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////
	// 2011.06.02                                
  
			    
	aAdd( aSX3 ,{"SE2" ,ProxSX3('SE2','E2_MSIDENT') ,"E2_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Reg.Id." ,"Ident.Reg."   ,"Ident.Reg."   ,"Reg.Id."   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"S" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
	  			"" ,""    ,"" ,"S"}) 
	  		 	
	aAdd(aAlterSX3,{"SE2" ,ProxSX3('SE2','E2_MSIDENT') ,"E2_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Reg.Id." ,"Ident.Reg."   ,"Ident.Reg."   ,"Reg.Id."   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"S" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,"S"})  
	  			                      

	aAdd( aSX3 ,{"SF1" ,ProxSX3('SF1','F1_MSIDENT') ,"F1_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Reg.Id." ,"Ident.Reg."   ,"Ident.Reg."   ,"Reg.Id."   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"S" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,"S"}) 
				
	aAdd( aAlterSX3 ,{"SF1" ,ProxSX3('SF1','F1_MSIDENT') ,"F1_MSIDENT" ,"C" ,10 ,0 ,;
			"Ident.Reg." ,"Ident.Reg." ,"Reg.Id." ,"Ident.Reg."   ,"Ident.Reg."   ,"Reg.Id."   ,;
			""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"S" ,"N" ,;
			"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
			"" ,""    ,"" ,"S"})  
			
				
	aAdd( aSX3 ,{"SCP" ,ProxSX3('SCP','CP_MSIDENT') ,"CP_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Ident.Reg." ,"Ident. Registros"   ,"Ident. Registros"   ,"Ident. Registros"   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,9 ,""   ,"" ,""  ,"L" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""}) 
	aAdd(aAlterSX3,{"SCP" ,ProxSX3('SCP','CP_MSIDENT') ,"CP_MSIDENT" ,"C" ,10 ,0 ,;
				"Ident.Reg." ,"Ident.Reg." ,"Ident.Reg." ,"Ident. Registros"   ,"Ident. Registros"   ,"Ident. Registros"   ,;
				""                ,""                                                            ,"€€€€€€€€€€€€€€€" ,;
				""                                                                           ,""    ,9 ,""   ,"" ,""  ,"L" ,"N" ,;
				"V"  ,"R"  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
				"" ,""    ,"" ,""}) 
	// 2011.06.07 - PROJETO x Pedido de Compra   
	aAdd( aSX3 ,{"AJ7" ,ProxSX3('AJ7','AJ7_VIAINT') ,"AJ7_VIAINT" ,"C" ,1 ,0 ,;
			"Via Integr." ,"Via Integr." ,"Via Integr." ,"Via Integr."   ,"Via Integr."   ,"Via Integr."   ,;
			""                ,""                                                          ,"€€€€€€€€€€€€€€€" ,;
			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
			"" ,""    ,"" ,""})

	aAdd(aAlterSX3,{"AJ7" ,ProxSX3('AJ7','AJ7_VIAINT') ,"AJ7_VIAINT" ,"C" ,1 ,0 ,;
			"Via Integr." ,"Via Integr." ,"Via Integr." ,"Via Integr."   ,"Via Integr."   ,"Via Integr."   ,;
			""                ,""                                                          ,"€€€€€€€€€€€€€€€" ,;
			""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
			""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""                   ,;
			"" ,""    ,"" ,""})
	// PROJETO X Solicitação de Armazém
	aAdd( aSX3 ,{"AFH" ,ProxSX3('AFH','AFH_VIAINT') ,"AFH_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Via Integr." ,"Via Integr."   ,"Via Integr."   ,"Via Integr."   ,;
				"@!"                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,""})
	aAdd(aAlterSX3,{"AFH" ,ProxSX3('AFH','AFH_VIAINT') ,"AFH_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Via Integr." ,"Via Integr."   ,"Via Integr."   ,"Via Integr."   ,;
				"@!"                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,""   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})		
	// PROJETO X Financeiro Contas a Pagar
	aAdd( aSX3 ,{"AFR" ,ProxSX3('AFR','AFR_VIAINT') ,"AFR_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})				
	aAdd(aAlterSX3,{"AFR" ,ProxSX3('AFR','AFR_VIAINT') ,"AFR_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
  	// PROJETO X Financeiro Contas a Receber
	aAdd( aSX3 ,{"AFT" ,ProxSX3('AFT','AFT_VIAINT') ,"AFT_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr. Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})	
	aAdd(aAlterSX3,{"AFT" ,ProxSX3('AFT','AFT_VIAINT') ,"AFT_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})
  	// PROJETO X Solicitação de Compras
	aAdd( aSX3 ,{"AFG" ,ProxSX3('AFG','AFG_VIAINT') ,"AFG_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				"V"  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})							
	aAdd(aAlterSX3,{"AFG" ,ProxSX3('AFG','AFG_VIAINT') ,"AFG_VIAINT" ,"C" ,1 ,0 ,;
				"Via Integr." ,"Via Integr." ,"Integr Means" ,"Via Integr."   ,"Via Integr."   ,"Integr. Means"   ,;
				""                ,''                                                            ,"€€€€€€€€€€€€€€ " ,;
				""                                                                           ,""    ,1 ,"†À"   ,"" ,""  ,"" ,"N" ,;
				""  ,""  ,"" ,"" ,""                        ,""                        ,""                        ,"" ,""      ,;
				"" ,""    ,"" ,"S"})

	//////////////////////////////////////////////////////////////////
	If PMSX3Field("AE8_RECURS" ,"X3_RELACAO" ,'GetSXENum("AE8","AE8_RECURS")')
		lSX3 := .T.
		cAlias += "/AE8"
		aAdd(aArqUpd, "AE8")
	EndIf
	
	If PMSX3Field("AE8_RECURS" ,"X3_VISUAL" ,"V")
		lSX3 := .T.
		cAlias += "/AE8"
		aAdd(aArqUpd, "AE8")
 	EndIf
 */	
EndIf
//
     
If PMSX3Field("AE8_USER" ,"X3_VALID" ,'Vazio().OR.UsrExist(M->AE8_USER).and.UsrPesName()')
	lSX3 := .T.
	cAlias += "/AE8"
	aAdd(aArqUpd, "AE8")
EndIf


// 29/07/09 Inicio                 
If PMSX3Field("AJK_HORAF" , "X3_VALID", "(AtVldHora(M->AJK_HORAF) .And. Pms700HrF(M->AJK_HORAF))")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJK_HQUANT" , "X3_WHEN", ".F.")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf
// 29/07/09 Fim

//20.10.2008

If PMSX3Field("AJK_OBS", "X3_RELACAO", "E_MSMM(AJK->AJK_CODMEM)")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AF9_FNC" ,"X3_PICTURE" ,"@R 99999999999/9999" )
	lSX3 := .T.
	cAlias += "/AF9"
	aAdd(aArqUpd, "AF9")
EndIf

If PMSX3Field("AF9_ACAO" ,"X3_PICTURE" ,"@R 99999999999/9999" )
	lSX3 := .T.
	cAlias += "/AF9"
	aAdd(aArqUpd, "AF9")
EndIf

/* 2008.10.07 - inicio*/
If PMSX3Field("AFA_RECURS" ,"X3_VALID" ,'Vazio() .OR. (ExistCPO("AE8",,1) .And. PMS203Aloc()) .and. PmsVldRDZ()')
	lSX3 := .T.
	cAlias += "/AFA"
	aAdd(aArqUpd, "AFA")
EndIf
/* 2008.10.07 - fim*/

//2008.12.04 - Tratamento p/ custeio de projetos na entrada da NF (tabela AFN)
cUltiOrde := ""
dbSelectArea("SX3")
dbSetOrder(1)
SX3->( DbSeek("AFN01") )
While ! SX3->(EOF()) .And. SX3->X3_ARQUIVO == "AFN"
	cUltiOrde := SX3->X3_ORDEM
	SX3->( DbSkip() )
EndDo

AAdd(aSX3,{"AFN",cUltiOrde,"AFN_ESTOQU","C",;
			1,0,"Estoq./Custo","Estoq./Custo",;
			"Estoq./Custo","Tipo Mov. Estoque e Custo","Tipo Mov. Estoque e Custo","Tipo Mov. Estoque e Custo",;
			"@!",'Pertence("12")',"€€€€€€€€€€€€€€ ","'1'",;
			"",0,"þA","",;
			"","U","S","",;
			"R","","","1=Sim;2=Nao",;
			"1=Sim;2=Nao","1=Sim;2=Nao","","",;
			"","","","" })            
			
aPHelpPor := {"1=Movimenta estoque e custeia o projeto e ","2=Nao movimenta estoque e nao custeia o projeto"}
PutHelp("PAFN_ESTOQU",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

cAlias += "/AFN/"
                       

PMSX3Field("AF9_FNC   ", "X3_TAMANHO",15)
PMSX3Field("AF9_ACAO  ", "X3_TAMANHO",15)

If PMSX3Field("AFB_DMT", "X3_VISUAL", "V" )
	lSX3 := .T.
	cAlias += "/AFB"
	aAdd(aArqUpd, "AFB")
EndIf

// Acerto de tamanho de grupos de campos
If PMSX3Field("AFW_TAREFA", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AFW"
	aAdd(aArqUpd, "AFW")
EndIf

If PMSX3Field("AJK_TAREFA", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJK_DOCUME", "X3_TAMANHO", nTamDoc)
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJO_TAREFA", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AJO"
	aAdd(aArqUpd, "AJO")
EndIf

If PMSX3Field("AN2_TAREFA", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AN2"
	aAdd(aArqUpd, "AN2")
EndIf

If PMSX3Field("AN8_TAREFA", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AN8"
	aAdd(aArqUpd, "AN8")
EndIf

If PMSX3Field("AN8_TRFORI", "X3_TAMANHO", nTamTrf)
	lSX3 := .T.
	cAlias += "/AN8"
	aAdd(aArqUpd, "AN8")
EndIf

If PMSX3Field("AN1_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AN1"
	aAdd(aArqUpd, "AN1")
EndIf

If PMSX3Field("AN4_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AN4"
	aAdd(aArqUpd, "AN4")
EndIf

If PMSX3Field("AN5_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AN5"
	aAdd(aArqUpd, "AN5")
EndIf

If PMSX3Field("AN6_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AN6"
	aAdd(aArqUpd, "AN6")
EndIf

If PMSX3Field("AN7_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AN7"
	aAdd(aArqUpd, "AN7")
EndIf

If PMSX3Field("AJK_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AJK"
	aAdd(aArqUpd, "AJK")
EndIf

If PMSX3Field("AJM_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AJM"
	aAdd(aArqUpd, "AJM")
EndIf

If PMSX3Field("AJN_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AJN"
	aAdd(aArqUpd, "AJN")
EndIf

If PMSX3Field("AJO_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AJO"
	aAdd(aArqUpd, "AJO")
EndIf

If PMSX3Field("AJQ_FILIAL", "X3_GRPSXG", "033")
	lSX3 := .T.
	cAlias += "/AJQ"
	aAdd(aArqUpd, "AJQ")
EndIf
// Fim Acerto de tamanho de grupos de campos

PMSX3Field("AF8_USAAJT", "X3_USADO","€€€€€€€€€€€€€€€")
PMSX3Field("AF9_COMPUN", "X3_USADO","€€€€€€€€€€€€€€€")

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
PMSX3Field("AF9_FERRAM", "X3_VALID" ,"Positivo() .AND. ExecTemplate('CCTAF9Calc',.F.,.F.,{ 1 })") // CCTAF9Calc()
PMSX3Field("AF9_FERRAM", "X3_FOLDER","1")
PMSX3Field("AF9_VALFER", "X3_FOLDER","1")

// Sincronismo QDO x PMS
PMSX3Field("AN1_CODIGO" ,"X3_TAMANHO", nTamFco )
PMSX3Field("AN1_NIVSUP" ,"X3_TAMANHO", nTamFco )
PMSX3Field("AE8_FUNCAO" ,"X3_TAMANHO", nTamFco )
PMSX3Field("AN4_DESCRI" ,"X3_TAMANHO", 30 )
PMSX3Field("AN4_TIPO  " ,"X3_TAMANHO", 2 )
PMSX3Field("AF9_TIPPAR" ,"X3_TAMANHO", 2 )
PMSX3Field("AJQ_TIPTAR" ,"X3_TAMANHO", 2 )


PMSX3Field("AEE_FILIAL" ,"X3_USADO", X3_USADO_NAOUSADO )
PMSX3Field("AEE_PROJET" ,"X3_USADO", X3_USADO_NAOUSADO )
PMSX3Field("AEE_REVISA" ,"X3_USADO", X3_USADO_NAOUSADO )

PMSX3Field("AEC_FILIAL" ,"X3_USADO", X3_USADO_NAOUSADO )
PMSX3Field("AEC_DATREF" ,"X3_USADO", X3_USADO_EMUSO )
PMSX3Field("AEC_PROJET" ,"X3_USADO", X3_USADO_NAOUSADO )
PMSX3Field("AEC_REVISA" ,"X3_USADO", X3_USADO_NAOUSADO )

X31UpdTable("AN4")
X31UpdTable("AN1")
X31UpdTable("AE8")
X31UpdTable("AJQ")

// 24.05.2011
If PMSX3Field("AF9_TXMO2","X3_TRIGGER",'S')
	lSX3 := .T.
	If cAlias # "AF9"
		cAlias += "/AF9"
		aAdd(aArqUpd, "AF9")
	EndIf
EndIf

If PMSX3Field("AF9_TXMO3","X3_TRIGGER",'S')
	lSX3 := .T.
	If cAlias # "AF9"
		cAlias += "/AF9"
		aAdd(aArqUpd, "AF9")
	EndIf
EndIf
     
If PMSX3Field("AF9_TXMO4","X3_TRIGGER",'S')
	lSX3 := .T.
	If cAlias # "AF9"
		cAlias += "/AF9"
		aAdd(aArqUpd, "AF9")
	EndIf
EndIf

If PMSX3Field("AF9_TXMO5","X3_TRIGGER",'S')
	lSX3 := .T.
	If cAlias # "AF9"
		cAlias += "/AF9"
		aAdd(aArqUpd, "AF9")
	EndIf
EndIf
// 24.05.2011

aAdd( aSX3, {'AEG','01','AEG_FILIAL','C', nTamFil						, 0		,'Filial'		,	"Sucursal"		,	"Branch"	,	"Filial do Sistema" ,"Sucursal del Sistema" , "System's branch"	,''					,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,'' ,'','','','','','','','','','033',''} )
aAdd( aSX3, {'AEG','02','AEG_CODIGO','C', TAMSX3("AF8_CALEND")[1]		, 0 	,'Calendario'	,		"Calendario",	"Calendar"	,	"Cód. Calendário"	,"Cod. Calendario"      , "Calendar Code"   ,'@!'				,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,'' ,'','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','03','AEG_ITEM'  ,'C', 09							, 0 	,'Item'			,	"Item"			,	"Item"		,	"Item Calend."		,"Item Calend."		    , "Item Calend."	,'@!'				,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,'' ,'','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','04','AEG_SEMANA','N', 1								, 0 	,'Dia Semana'	,	"Él Semana"		,  "Day of Week",	'Dia da Semana'		,"Él da Semana"			, "Day of Week"		,'9'				,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','N','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','05','AEG_HORAI'	,'C', 05							, 0 	,'Hora Inicial' ,	"Hora Inicio "	, "Initial Hour",	'Hora Inicial '		,"Hora Inicio"			, "Initial Hour"	,'99:99'			,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','06','AEG_HORAF'	,'C', 05							, 0 	,'Hora Final  ' ,	"Hora Final  "	, "Final Hour  ",	'Hora Final  ' 		,"Hora Final  "			, "Final Hour  "	,'99:99'			,''			 ,"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','07','AEG_HUTEIS','N', 12							, 2 	,'Horas Úteis ' ,	"Horas Uteis  "	, "Useful Hours",	'Horas Úteis ' 		,"Horas Uteis  "		, "Useful Hours"	,'@E 999,999,999.99','Positivo()',"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','08','AEG_PRECIS','N', 12							, 2 	,'Precisão '	,	"Precisión"		, "Precision"	,	'Precisão '			,"Precisión"			, "Precision"		,'@E 999,999,999.99','Positivo()',"€€€€€€€€€€€€€€€"		,''	,''   ,1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','09','AEG_TIPO'	,'C', 01							, 0 	,'Tipo '		,	"Tipo"			, "Type"		,	'Tipo de Calendario','Tipo de Calendario'	, "Type of Calendar",'@!'				,'!Empty()'	 ,"€€€€€€€€€€€€€€€"		,''	,''	  ,1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','10','AEG_PROJET','C', TAMSX3("AF8_PROJET")[1]		, 0 	,"Projeto"      ,	"Proyecto"     	,"Project"      ,	"Codigo do Projeto" ,"Codigo del Proyecto"  ,"Project Code"		,'@!'				,'ExistCpo("AF8")',"€€€€€€€€€€€€€€€",''	,'AF8',1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','11','AEG_RECURS','C', TAMSX3("AE8_RECURS")[1]		, 0 	,'Cod. Recurso'	,'Cod. Recurso' 	,'Resource Cod.',	'Codigo do Recurso' ,'Codigo do Recurso'	,'Resource Code'	,'@!'				,'ExistCpo("AE8")',"€€€€€€€€€€€€€€€",''	,'AE8',1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','12','AEG_DATAI' ,'D', 08							, 0 	,'Data Ini.'	,'Data Ini.' 		,'Start Day'	,	'Data Início'		,'Data Inicio' 			,'Start Day'		,'' 				,''			 ,"€€€€€€€€€€€€€€€"		,''	,'AE8',1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )
aAdd( aSX3, {'AEG','13','AEG_DATAF' ,'D', 08							, 0 	,'Data Fim'		,'Data Fim' 		,'End Date'		,'Data Fim'				,'Data Fim' 			,'End Date'			,''	    			,''			 ,"€€€€€€€€€€€€€€€"		,''	,'AE8',1,Chr(254) + Chr(192),'','','','S','' ,' ','','','','','','','','','','',''} )

If cPaisLoc == "BOL"
	aAdd(aSX3,{"AF2","37",PadR("AF2_IT",Len(X3_CAMPO)),"N",06,2,"% IT"    ,"% IT"    ,"% IT"    ,"Porc. Imp. Transacoes"     ,"Perc. Imp. Transacciones"  ,"Perc. Imp. Transacciones"  ,"@E 999.99"           ,"",X3_USADO_EMUSO,"","",1,"†€","","S","","N","A","","","","","","","","","","","3","S"})
	aPHelpPor := {"Porcentaje de impuesto a las"," transacciones por aplicarse en"," la tarea del presupuesto."}  
	PutHelp("PAF2_IT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	
	aAdd(aSX3,{"AF2","38","AF2_VALIT"                 ,"N",14,2,"Valor IT","Valor IT","Valor IT","Vl. Impuesto Transacciones","Vl. Impuesto Transacciones","Vl. Impuesto Transacciones","@E 99,999,999,999.99","",X3_USADO_EMUSO,"","",1,"†€","","S","","N","V","","","","","","","","","","","3","S"})
	aPHelpPor := {"Valor de impuesto a las transacciones"," por aplicarse en la tarea"," del presupuesto."}        
	PutHelp("PAF2_VALIT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	
	aAdd(aSX3,{"AF5","22","AF5_VALIT"                 ,"N",14,2,"Valor IT","Valor IT","Valor IT","Vl. Impuesto Transacciones","Vl. Impuesto Transacciones","Vl. Impuesto Transacciones","@E 99,999,999,999.99","",X3_USADO_EMUSO,"","",1,"†€","","S","","N","V","","","","","","","","","","","1","S"})	
	aPHelpPor := {"Valor de impuesto a las transacciones"," por aplicarse en la EDT"," del presupuesto."}
	PutHelp("PAF5_VALIT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	  	
	aAdd(aSX3,{"AF2","39",PadR("AF2_UTIL",Len(X3_CAMPO)),"N",06,2,"% Util"    ,"% Util"    ,"% Util"    ,"Porc. Utilidades"     ,"Perc. Utilidades"  ,"Perc. Utilidades"  ,"@E 999.99"           ,"",X3_USADO_EMUSO,"","",1,"†€","","S","","N","A","","","","","","","","","","","3","S"})
	aPHelpPor := {"Porcentaje de utilidades por"," aplicarse en la tarea","  del presupuesto."}  
	PutHelp("PAF2_UTIL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	
	aAdd(aSX3,{"AF2","40","AF2_VALUTI"                 ,"N",14,2,"Valor Util","Valor Util","Valor Util","Vl. Utilidades","Vl. Utilidades","Vl. Utilidades","@E 99,999,999,999.99","",X3_USADO_EMUSO,"","",1,"†€","","S","","N","V","","","","","","","","","","","3","S"})
	aPHelpPor := {"Valor de utilidades por"," aplicarse en la tarea","  del presupuesto."}       
	PutHelp("PAF2_VALUTI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	
	aAdd(aSX3,{"AF5","23","AF5_VALUTI"                 ,"N",14,2,"Valor Util","Valor Util","Valor Util","Vl. Utilidades","Vl. Utilidades","Vl. Utilidades","@E 99,999,999,999.99","",X3_USADO_EMUSO,"","",1,"†€","","S","","N","V","","","","","","","","","","","1","S"})	
	aPHelpPor := {"Valor de utilidades por"," aplicarse en la EDT"," del presupuesto."}
	PutHelp("PAF5_VALUTI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)		
EndIf


//Adiciona o campo AEF_TAREFA no grupo de campos 014   
dbSelectArea("SX3")
dbSetOrder(2)
If SX3->(DbSeek("AEF_TAREFA"))		
			
	aAdd(aAlterSX3, { "AEF",SX3->X3_ORDEM  ,"AEF_TAREFA"  ,"C"   ,nTamTrf,0,SX3->X3_TITULO ,SX3->X3_TITSPA ,SX3->X3_TITENG ,;
		SX3->X3_DESCRIC,SX3->X3_DESCSPA,SX3->X3_DESCENG,SX3->X3_PICTURE,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_RELACAO,SX3->X3_F3     ,SX3->X3_NIVEL  ,;
		SX3->X3_RESERV ,SX3->X3_CHECK  ,SX3->X3_TRIGGER,SX3->X3_PROPRI ,SX3->X3_BROWSE ,SX3->X3_VISUAL ,SX3->X3_CONTEXT,SX3->X3_OBRIGAT,SX3->X3_VLDUSER,;
		SX3->X3_CBOX   ,SX3->X3_CBOXSPA,SX3->X3_CBOXENG,SX3->X3_PICTVAR,SX3->X3_WHEN   ,SX3->X3_INIBRW ,"014" ,SX3->X3_FOLDER,SX3->X3_PYME})
EndIf

//23.09.2013 - INICIO
If PMSX3Field("AFV_GRPUSR", "X3_VALID", "PMSVLDGRUSR(M->AFV_GRPUSR).AND.ExistChav( 'AFV',M->(AFV_PROJET+AFV_REVISA+AFV_TAREFA+AFV_GRPUSR+AFV_FASE), 2 )")
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFX_GRPUSR", "X3_VALID", "PMSVLDGRUSR(M->AFX_GRPUSR).AND.ExistChav( 'AFX',M->(AFX_PROJET+AFX_REVISA+AFX_EDT+AFX_GRPUSR+AFX_FASE), 2 )")
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf
//23.09.2013 - FIM

//22.11.2013 - INICIO
If PMSX3Field("AFV_GRPUSR", "X3_TRIGGER", "S")
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFX_GRPUSR", "X3_TRIGGER", "S")
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf

If PMSX3Field("AFV_NOME", "X3_RELACAO", "IIF(Empty(M->AFV_USER),GrpRetName(M->AFV_GRPUSR),UsrRetName(M->AFV_USER))")
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFX_NOME", "X3_RELACAO", "IIF(Empty(M->AFX_USER),GrpRetName(M->AFX_GRPUSR),UsrRetName(M->AFX_USER))")
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf

If PMSX3Field("AFV_NOME", "X3_INIBRW", "IIF(Empty(M->AFV_USER),GrpRetName(M->AFV_GRPUSR),UsrRetName(M->AFV_USER))")
	lSX3 := .T.
	cAlias += "/AFV"
	aAdd(aArqUpd, "AFV")
EndIf

If PMSX3Field("AFX_NOME", "X3_INIBRW", "IIF(Empty(M->AFX_USER),GrpRetName(M->AFX_GRPUSR),UsrRetName(M->AFX_USER))")
	lSX3 := .T.
	cAlias += "/AFX"
	aAdd(aArqUpd, "AFX")
EndIf
//22.11.2013 - FIM

If PMSX3Field( "AFC_TOTAL", "X3_RESERV" , "šA" )
	lSX3 := .T.
	cAlias += "/AFC"
	aAdd( aArqUpd , "AFC" )
EndIf

If PMSX3Field( "AF9_TOTAL", "X3_RESERV" , "šA" )
	lSX3 := .T.
	cAlias += "/AF9"
	aAdd( aArqUpd , "AF9" )
EndIf

//07.10.2014 - INICIO
aAdd( aSX3 ,{ "AE1" ,"10" ,"AE1_TIPPAR" ,"C" ,02     ,0 ,"Tipo Comp."  ,"Tipo Comp."  ,"Tipo Comp."  ,"Código do Tipo Composição"    ,"Código do Tipo Composição"    ,"Código do Tipo Composição"    ,"@!"                ,"Vazio() .OR. ExistCpo( 'AN4' )"                    ,"€€€€€€€€€€€€€€ " ,""                                                                           ,"AN4" ,1 ,"þÀ" ,"" ,"S" ,"" ,"S" ,""  ,""  ,"" ,"" ,""                                                    ,""                                                    ,""                                                    ,"" ,""       ,""                                                                     ,""    ,""  ,"S"})
aPHelpPor := { "Código identificador do Tipo de Composicao"}
PutHelp("PAE1_TIPPAR",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
//07.10.2014 - FIM

aAdd( aSX3 ,{"AFA" ,ProxSX3("AFA","AFA_MOPC") ,"AFA_MOPC" ,"M" ,10 ,0 ,;
	"M. Opcional" ,"M. Optional" ,"M. opcional" ,"Mesmo Opcional" ,"Mismo Opcional" ,"Same Optional" ,;
	"@!" ,"" ,"€€€€€€€€€€€€€€ " ,"" ,"" ,1 ,"’A" ,"" ,"" ,"" ,"N" ,;
	"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"S"})
	
aAdd( aSX3 ,{"AF3" ,ProxSX3("AF3","AF3_MOPC") ,"AF3_MOPC" ,"M" ,10 ,0 ,;
	"M. Opcional" ,"M. Optional" ,"M. opcional" ,"Mesmo Opcional" ,"Mismo Opcional" ,"Same Optional" ,;
	"@!" ,"" ,"€€€€€€€€€€€€€€ " ,"" ,"" ,1 ,"’A" ,"" ,"" ,"" ,"N" ,;
	"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"S"})


ProcRegua(Len(aSX3))
For i:= 1 To Len(aAlterSX3)
	If !Empty(aAlterSX3[i][1])
		If dbSeek(aAlterSX3[i,3])
			lSX3	:= .T.
			If !(aAlterSX3[i,1]$cAlias)
				cAlias += aAlterSX3[i,1]+"/"
				aAdd(aArqUpd,aAlterSX3[i,1])
			EndIf
			RecLock("SX3",.F.)
			For j:=1 To Len(aAlterSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aAlterSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0040)
		Endif
	EndIf
Next i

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
		Endif
	EndIf
Next i

// ALTERCAO DO X3_VISUAL DO CAMPO AFN_LIQCQ
// AMARRACAO LIBERACAO CQ X PROJETOS ( PMS )
// 06.10.08

dbSelectArea("SX3")
dbSetOrder(2)

If DbSeek("AFN_LIBCQ", .T.)
	Reclock("SX3", .F.)
	X3_VISUAL := ""
	MsUnlock("SX3")
EndIf    

If DbSeek("AJK_SLDHR", .T.)
	Reclock("SX3", .F.)
	X3_INIBRW  := ""
	MsUnlock("SX3")
EndIF

//// 30-04-09 ///////////
dbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("AF8_CUSOP", .T.)
	Reclock("SX3", .F.)
	X3_CBOX := "1=Movimentos de Requisicao;2=Movimento de Producao"
	MsUnlock("SX3")
EndIf      
/////// 25/05/09 //////////
If DbSeek("AE8_CODRD0", .T.)
	Reclock("SX3", .F.)
	X3_WHEN := "PMRD0WHEN()"
	MsUnlock("SX3")
EndIf    

// CAMPO NÃO MAIS UTILIZADO NA INTEGRAÇÃO
/*
If DbSeek("AF8_FILSOL", .T.)
	Reclock("SX3", .F.)
		SX3->(dbDelete())
	MsUnlock()
	cAlias += "/AF8"
	aAdd(aArqUpd, "AF8")
EndIf
*/

// ALTERACA DO X3_OBRIGAT DO CAMPO AE8_PRODUT - Tabela Recursos do Projeto
// MELHORIA: TRIBUTOS DO PROJETO
// 08-02-11
If SX3->(DbSeek("AE8_PRODUT"))
	RecLock("SX3",.F.)
		SX3->X3_OBRIGAT := "€"
	MsUnlock("SX3")
EndIf     

If SX3->(DbSeek("AJE_TAREFA"))
	RecLock("SX3",.F.)
		SX3->X3_VALID := "PmsVldTar('AJE')"
	MsUnlock("SX3")
EndIf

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
±±³Fun‡…o    ³PMSAtuSX5 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX5()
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
±±³Fun‡…o    ³PMSAtuSX6 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI X6_PYME

Local aSX6   		:= {}
Local aEstrut		:= {}
Local i      		:= 0
Local j      		:= 0
Local lSX6	 		:= .F.
Local cTexto 		:= ''
Local cAlias 		:= ''
Local nTamFilial	:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )

If (cPaisLoc == "BRA")
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Else
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
EndIf


dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek(xFilial("SX6")+"MV_PMSRMLG")
	If X6_TIPO <> "C"
		RecLock("SX6",.F.)
		dbDelete()  
		MsUnlock()
	EndIf
EndIf

If dbSeek(xFilial("SX6")+"MV_PMSPREQ")
	If X6_DESCRIC <> "Apontamento de produção deve acumular saldo do "
		RecLock("SX6",.F.)
		X6_DESCRIC	:= "Apontamento de produção deve acumular saldo do "
		X6_DESC1	:= "produto no estoque. 0-gera Saldo no Estoque. "
		X6_DESC2	:= "1-gera entrada e saída/não gera saldo no Estoque."
		MsUnlock()
	EndIf
EndIf				

/*****************************************************
Inclusao de registros na tabela
*****************************************************/

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSOPSC","C","Verifica se apaga ou nao os empenhos da OP ou SC  ","Alli se borra o no los esfuerzos de la OP/SC","There is erased or not the efforts of the OP/SC","sendo essa OP gerada via planejamento do PMS.","excluidos, que se genera por la planificacion de","excluded, which is generated by OP planning PMS.",;
	"1 - Apaga; 2 - Nao apaga","OP PMS. 1 - Si; 2 - No","1 - Yes; 2 - No","1","1","1","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_RMCOLIG","N" ,"Codigo da Coligada do TOP" ,"Codigo de la coligada del TOP" ,"Associated Company of TOP Code" ,"" ,"" ,"","" ,"" ,"" ,"0","0","0","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMNATP","C" ,"Define a natureza de um titulo a pagar gerado pelo " ,"Define modalidad de titulo por pagar generado por" ,"It defines bills payable class generated by" ,"adiantamento de contrato pelo TOTVS Obras e " ,"anticipo de contrato por el TOTVS Obras y" ,"contract advance by TOTVS Obras and" ;
,"Projetos" ,"Proyectos" ,"Project." ,"","","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMNATR","C" ,"Define a natureza de um titulo a receber gerado" ,"Define modalidad de titulo por cobrar generado por" ,"It defines bills receivable clss generated by" ,"pelo adiantamento de contrato pelo TOTVS Obras e " ,"anticipo de contrato por el TOTVS Obras y" ,"contract advance by TOTVS Obras and" ;
,"Projetos" ,"Proyectos" ,"Project." ,"","","","S","S"})

aAdd( aSX6 ,{ Space(nTamFilial),"MV_SLMPREP","C","Define o prefixo dos titulos a pagar gerados","Define el prefijo de titulos por pagar generados","It defines the bills payable generated";
             ," na integração com TOTVS obras e Projetos.","en la integracion con TOTVS Obras y Proyectos","during integration with TOTVS obras and projects.","","","","PPA","PPA","PPA","S","S"})

aAdd( aSX6 ,{ Space(nTamFilial),"MV_SLMPRER","C","Define o prefixo dos titulos a receber gerados","Define el prefijo de titulos por cobrar generados","It defines prefix of bills receivable generated";
             ," na integração com TOTVS obras e Projetos.","en la integracion con TOTVS Obras y Projetos.","during integration with TOTVS obras and projects.","","","","PRA","PRA","PRA","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMCOND","C","Define a condicao de pagamento padrao para um","Define condicion de pago estandar para un pedi","It defines the standard payment condition a","pedido de venda ou de compra que esta sendo gerado-" ,"do de venta o de compra que se esta generando","sales or purchase order to be generated by",;
	"pelos movimentos do TOP.","por los movimientos del TOP.","TOP movements.","","","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMTS  ","C","Define o Tipo de Saida padrao para o produto de um","Define Tipo de Salida estandar para producto de un","Defines default Exit Type for product of a","pedido de venda que esta sendo gerado pelo" ,"pedido de venta que el movimiento TOP esta generan","sales order generated by",;
	"movimento do TOP." ,"movimiento del TOP." ,"TOP transaction.","","","","S","S"})
	
aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSRMLG","C","Configura a saída de mensagens de erro ","Configura la salida de mensaje de error","It configures the error messages sendings","na integração entre Protheus x TOP","en la integracion entre Protheus vs.TOP","during integration between Protheus x TOP",;
	"0 - Alerta no Servidor; 1 - Arquivo LOG; 2 - Trace","0 - Modif.en el Servidor; 1- Archivo LOG; 2 - Trac","0 - Warn.in Server; 1 - LOG File; 2 - Trace","0","0","0","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMPROP","C","Define o codigo do produto padrao ","Define el codigo del producto estandar","Defines standard product code",;
	"usado na integração entre Protheus x TOP","utilizado en la integracion entre Protheus vs. TOP","used in Protheus X TOP integration","","","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMCOMP","C","Define nome do usuario comprador para alcada/WS","Define nombre usuario comprador p/ pertinencia/WS","It defines the buyer user name for permission/WS",;
	"na integração entre Protheus x TOP","en la integracion entre Protheus vs.TOP","during integration between Protheus x TOP.","","","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_SLMNTPV","C","Define a natureza no pedido de venda/WS","Define la modalidad en el  pedido de venta/WS","It defnes the sales order/WS class","na integração entre Protheus x TOP","en la integracion entre Protheus vs. TOP","during integration between Protheus x TOP.",;
	"","","","","","","S","S"})
 //integração TOP X Protheus Argentina - Mexico - Parametro de envio de centro de custo padrão da integração
aAdd( aSX6 ,{Space(nTamFilial),"MV_RMCCUST","C" ,"Centro de Custo Padrão RM" ,"Centro de Costo estandar RM" ,"RM Standard Cost Center" ,"" ,"" ,"","" ,"" ,"" ,"","","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSCHKA","C","Habilita a criação automática de check-list de","Habilita a criação automática de check-list de","Habilita a criação automática de check-list de","tarefas em função da amarração do tipo da tarefa","tarefas em função da amarração do tipo da tarefa","tarefas em função da amarração do tipo da tarefa",;
	"com um modelo de check-list (1=Sim, 2=Nao)","com um modelo de check-list (1=Sim, 2=Nao)","com um modelo de check-list (1=Sim, 2=Nao)","2","2","2","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_NTRJEML","C","Configura se a notificacao da rejeicao por ","Configura se a notificacao da rejeicao por ","Configura se a notificacao da rejeicao por ","e-mail é obrigatória. 1-Obrigatorio; 2-Nao obrigatorio","e-mail é obrigatória. 1-Obrigatorio; 2-Nao obrigatorio","e-mail é obrigatória. 1-Obrigatorio; 2-Nao obrigatorio",;
	"","","","2","2","2","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSTDFL","C","Define se o monitor de tarefas ira considerar as t","Define se o monitor de tarefas ira considerar as t","Define se o monitor de tarefas ira considerar as t","arefas de todas as filiais (1=Sim, 2=Nao)","arefas de todas as filiais (1=Sim, 2=Nao)","arefas de todas as filiais (1=Sim, 2=Nao)",;
	"","","","2","2","2","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSGPE","C","Define se utiliza o Módulo ","Define si utiliza el módulo ","It defines whether uses ","Gestão de Pessoas (1=Sim, 2=Nao).","Gestión de Personas (1=Si y 2=No).","Personnel Management module (1=Yes; 2=No).",;
	"","","","2","2","2","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSTX30","L","Define se sera utilizada coluna TEXTO30 do Project","Establece si la columna TEXT30 de MSProject se","Sets whether to use column TEXTO30 Project","na integração com SIGAPMS.                        ","utilizará en la integración con SIGAPMS. ","integration with",;
	"","","",".F.",".F.",".F.","S","S"})
aAdd( aSX6, {Space(nTamFilial),'MV_PMSECML','L','Habilita ou nao a gravacao do Log de retorno do','Habilita o no la grabacion del Log de retorno','Enables or disables saving from ECM return log','ECM para o Protheus. (.T.) = Habilita a geracao do','del ECM para Protheus (.T.) = Habilita generacion','to Protheus. (.T.) = Enables log generation,','log, (.F.) = Desabilita a geracao do log.','del log, (.F.) = Inhabilita la generacion del log.','(.F.) = Disables log generation.','.F.','.F.','.F.','S','S'} )//Integracao ECM X Protheus
aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSPECM","C","Caminho que indica onde o","Camino que indica donde el","Path that indicates where the","arquivo Xml vai ser criado","archivo Xml se creara","Xml file will be created"," "," "," ","\SYSTEM\","\SYSTEM\","\SYSTEM\","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSFECM","C","Nome do arquivo Xml a ser criado","Nombre del archivo Xml a ser creado","Name of Xml file to be created","","","",;
	"","","","ECM.XML","ECM.XML","ECM.XML","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_USRECM","C","Código do usuário padrão para integração","Codigo del usuario estandar para integracion","Default user code for integration","","","",;
	"","","","Admin","Admin","Admin","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PWDECM","C","Senha do usuário padrão para integração","Contraseña de usuario estandar para integrac.","Default user password for integration","","","",;
	"","","","Admin","Admin","Admin","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSNPEC","C","Nome do processo cadastrado no ECM para receber os","Nombre del proceso registrado en el ECM para recibir","Name of process registered in ECM to receive the","parametros do Protheus para montagem de interface","parametros de Protheus para montaje de interfaz","Protheus parameters for interface assembly",;
	"","","","","","","S","S"})
aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSWORK","L","Indica se exportara apontamentos de recursos na   ","","","coluna DURACAO 1 do MSProject.","","",;
	"","","",".F.",".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSXMSP","C","Indica se usa modelo antigo de integração (0)","",""," ou o novo modelo (1)","","",;
	"","","","0","0","0","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSREV","L","Indica se usa controle de versões do projeto ","",""," antes de realizar importação MSProject.","","",;
	"","","",".F.",".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSCBLQ","L","Indica se será bloqueada a alteração","","","de SC quando gerada via planejamento do PMS.","","",;
	"Também será validada amarração na exclusão da SC.","","",".F.",".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSBQCF","L","Indica se validara predecessoras da tarefa na","","","alteracao de uma confirmacao de execucao.         ","","",;
	"A validacao sera feita no campo % percentual.","","",".F.",".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_ITVALIQ","L","Determina o valor do item da nota, integracao prot","","","heusxTOP, .T. passara o valor liquido, como anteri","","",;
	"ormente, e .F. o valor bruto                      ","","",".T.",".T.",".T.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_RMCOLNV","N","Define o nivel de integracao entre RM e Protheus –","Define el nivel de integracion entre RM y Protheus","Defines RM and Protheus integration Level - ",;
	"0 – Grupo de Empresa 1 – Empresa 2 - Unidade de Ne","0 - Grupo de empresa 1 - Empresa 2 - Unidad de ne","0 - Company Group 1 - Company 2 - Busin Unit",;
	"gocio 3 - Filais                                  ","gocio 3 - Sucursales","3 - Branches",;
	"0","0","0","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSCALE","L","Indica se usara o novo calendario (tabela ","","","AEG) do módulo SIGAPMS.","","",;
	"","","",".F.",".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSQTMT","N","Numero minimo de linhas do arquivo do MS Project  ","","","para realizar importacao via rotina Multi-thread. ","","",;
	"","","","300" , "300" , "300" , "S" , "S" })

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSTHRD","N","Indica quantas threads serão utilizadas na rotina ","","","de importação MS Project com o SIGAPMS.           ","","",;
	"","","","4" , "4" , "4" , "S" , "S" })
	
aAdd( aSX6 ,{Space(nTamFilial),"MV_ITAPALL","L","Habiltar para realizar apropriacao do projeto     ","","","independente do TES e do campo                    ","","",;
	"Apropria estoque\custo                          ","","",".F." ,".F.",".F.","S","S"})
	
aAdd( aSX6 ,{Space(nTamFilial),"MV_RMEMPNO","L","Indica se muda a ordem de envio do nome das     ","","","empresas ao RM                    ","","",;
	"","","",".F." ,".F.",".F.","S","S"})
	
aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSPLUS","L","Indica se deve considerar as propriedades de    ","","","usuário na geração do planejamento.","","",;
	"","","",".F." ,".F.",".F.","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_PMSTSV","C","Indica as TES que devem ser consideradas no ","","","calculo de saldo a faturar.","","",;
	" Ex:511;512;513 ou 51_;52_.","","","" ,"","","S","S"})

aAdd( aSX6 ,{Space(nTamFilial),"MV_GEREMP","C","Deve gerar empenhos no planejamento caso haja ","Debe generar compromisos en el caso de la planificación ","","estoque? 1-Gera; 2-Pergunta; 3-Não gera.","valores? 1-Generar; 2-Pregunta; 3-No generar.","",;
	"","","","1","1","1","S","S"})
	
aAdd( aSX6 ,{Space(nTamFilial),"MV_DIFAFN","L","Permite que a quantidade informada no item da SD1 ","","","seja diferente da quantidade informada no ","","",;
	"vinculo com projeto PMS (AFN).                  ","","",".T.",".T.",".T.","S","S"})

aPHelpPor := {"Não é permitido que as quantidades ", "do item SD1 e do vinculo com projeto ", "AFN sejam diferentes. Favor verificar."}	
PutHelp("PMV_DIFAFN",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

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
		Else
			RecLock("SX6",.F.)
         SX6->X6_DESCRIC := aSX6[i,4] 
         SX6->X6_DSCSPA  := aSX6[i,5]
         SX6->X6_DSCENG  := aSX6[i,6]
         SX6->X6_DESC1   := aSX6[i,7]
         SX6->X6_DSCSPA1 := aSX6[i,8]
         SX6->X6_DSCENG1 := aSX6[i,9]
         SX6->X6_DESC2   := aSX6[i,10]
         SX6->X6_DSCSPA2 := aSX6[i,11]
         SX6->X6_DSCENG2 := aSX6[i,12]
			dbCommit()
			MsUnLock()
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
±±³Fun‡…o    ³PMSAtuSX7 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ""
Local cTexto  := ""
Local nTamSX7 := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
EndIf

////2007.12.04
aAdd( aSX7 ,{"AJK_PROJET" ,"001" ,"AF8->AF8_REVISA"                                                    ,"AJK_REVISA" ,"P" ,"S" ,"AF8" ,1 ,'xFilial("AF8")+M->AJK_PROJET' ,"" ,"S"})
aAdd( aSX7 ,{"AJK_PROJET" ,"002" ,"SPACE(LEN(AJK->AJK_TAREFA))"                                        ,"AJK_TAREFA" ,"P" ,"N" ,""    ,0 ,""                             ,"" ,"S"})
aAdd( aSX7 ,{"AJK_RECURS" ,"001" ,"A700HrSld(M->AJK_PROJET,M->AJK_REVISA,M->AJK_TAREFA,M->AJK_RECURS)" ,"AJK_SLDHR"  ,"P" ,"N" ,""    ,0 ,""                             ,"" ,"S"})

////2007.05.14
Aadd(aSX7,{"AFU_CUSTO1"		,"001",'xMoeda(M->AFU_CUSTO1 ,1,2,M->AFU_DATA)'										,"AFU_CUSTO2"	,"P","N","",0,"","","S"})
Aadd(aSX7,{"AFU_CUSTO1"		,"002",'xMoeda(M->AFU_CUSTO1 ,1,3,M->AFU_DATA)'										,"AFU_CUSTO3"	,"P","N","",0,"","","S"})
Aadd(aSX7,{"AFU_CUSTO1"		,"003",'xMoeda(M->AFU_CUSTO1 ,1,4,M->AFU_DATA)'										,"AFU_CUSTO4"	,"P","N","",0,"","","S"})
Aadd(aSX7,{"AFU_CUSTO1"		,"004",'xMoeda(M->AFU_CUSTO1 ,1,5,M->AFU_DATA)'										,"AFU_CUSTO5"	,"P","N","",0,"","","S"})

Aadd(aSX7,{"AFA_PRODUT"		,"007",'GetMv("MV_SIMB"+AllTrim(Str(M->AFA_MOEDA,2,0)))'							,"AFA_SIMBMO"	,"P","N","",0,"","","S"})
// Inicio - 01.09.08
Aadd(aSx7,{"AFS_PROJET","001","AF8->AF8_REVISA","AFS_REVISA","P","S","AF8",1,'xFilial("AF8")+M->AFS_PROJET',"","S"})
Aadd(aSx7,{"AFS_PROJET","002","SPACE(LEN(AFS->AFS_TAREFA))","AFS_TAREFA","P","N","",0,"","","S"})
// Fim - 01.09.08

////2008.10.17
Aadd(aSX7,{"AF9_QUANT"		,"002",'A203GDCalcCust(1)'															,"AF9_CUSTO"	,"P","N","",0,"","","S"})

//2009.10.12

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("AFB_CONSUM")
	If dbSeek("AFB_VALOR")
		Aadd(aSX7,{"AFB_CONSUM", "002","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
	EndIf
	If dbSeek("AF9_CUSTO")
		Aadd(aSX7,{"AFB_CONSUM", "003","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
	EndIf
Else
	dbSelectArea("SX7")
	dbSetOrder(1)
	SX7->(dbSeek("AFB_CONSUM"))
	While !eof() .and. AllTrim(SX7->X7_CAMPO) == "AFB_CONSUM"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()
		dbskip()
	ENDDO
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("AFB_CUSTO")
	If dbSeek("AFB_VALOR")
		Aadd(aSX7,{"AFB_CUSTO" , "002","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM" ,"AFB_VALOR","P","N","",0,"","","T"})
	EndIf
	If dbSeek("AF9_CUSTO")
		Aadd(aSX7,{"AFB_CUSTO" , "003","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
	EndIf
Else
	dbSelectArea("SX7")
	dbSetOrder(1)
	SX7->(dbSeek("AFB_CUSTO"))
	While !eof() .and. AllTrim(SX7->X7_CAMPO) == "AFB_CUSTO"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()
		dbskip()
	ENDDO
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("AFB_DMTP")
	If dbSeek("AFB_VALOR")
		Aadd(aSX7,{"AFB_DMTP", "003","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
	EndIf
	If dbSeek("AF9_CUSTO")
		Aadd(aSX7,{"AFB_DMTP", "004","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
	EndIf
Else
	dbSelectArea("SX7")
	dbSetOrder(1)
	SX7->(dbSeek("AFB_DMTP"))
	While !eof() .and. AllTrim(SX7->X7_CAMPO) == "AFB_DMTP"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()
		dbskip()
	ENDDO
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("AFB_DMTT")
	If dbSeek("AFB_VALOR")
		Aadd(aSX7,{"AFB_DMTT", "003","M->AFB_DMT * M->AFB_CUSTO * M->AFB_CONSUM","AFB_VALOR","P","N","",0,"","","T"})
	EndIf
	If dbSeek("AF9_CUSTO")
		Aadd(aSX7,{"AFB_DMTT", "004","A203GDCalcCust()","AF9_CUSTO","P","N","",0,"","","T"})
	EndIf
Else
	dbSelectArea("SX7")
	dbSetOrder(1)
	SX7->(dbSeek("AFB_DMTT"))
	While !eof() .and. AllTrim(SX7->X7_CAMPO) == "AFB_DMTT"
		RecLock("SX7",.F.)
		dbDelete()
		MsUnLock()
		dbskip()
	ENDDO
EndIf

//2010.05.05
Aadd(aSX7,{"AJN_ITEM"  , "001", "AJM->AJM_DESCRI", "AJN_DESCRI", "P", "S", "AJM", 1 , 'xFilial("AJM")+AJN_ITEM'      , "", "S"})
Aadd(aSX7,{"AJO_ITEM"  , "001", "AJM->AJM_DESCRI", "AJO_DESCRI", "P", "S", "AJM", 1 , 'xFilial("AJM")+AJO_ITEM'      , "", "S"})
aAdd(aSX7,{"AJO_PROJET", "001", "AF8->AF8_REVISA", "AJO_REVISA" ,"P" ,"S" ,"AF8" ,1 , 'xFilial("AF8")+M->AJO_PROJET' , "", "S"})

//2011.01.10
Aadd(aSX7,{"AF9_TIPPAR", "001", "AJQ->AJQ_CODIGO", "AF9_CHKLST", "P", "S", "AJQ", 2 , 'xFilial("AJQ")+AF9_TIPPAR'      , 'GetNewPar("MV_PMSCHKA","2")=="1"', "S"})

Aadd(aSX7,{"AFV_GRPUSR", "001", "GrpRetName(M->AFV_GRPUSR)", "AFV_NOME", "P", "N", "", 0 , ""   , "", "S"})
Aadd(aSX7,{"AFX_GRPUSR", "001", "GrpRetName(M->AFX_GRPUSR)", "AFX_NOME", "P", "N", "", 0 , ""   , "", "S"})

If SX7->(dbSeek("AFB_DMTP  002"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTP  003"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTT  002"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf
If SX7->(dbSeek("AFB_DMTT  003"))
	RecLock("SX7",.F.)
	dbDelete()
	MsUnLock()
EndIf

//21.03.2011 - conversao de moedas na amarração com PMS.
If SX7->(dbSeek("AFR_VALOR1001"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFR_VALOR1,2,1,M->AFR_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFR_VALOR1002"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFR_VALOR1,3,1,M->AFR_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFR_VALOR1003"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFR_VALOR1,4,1,M->AFR_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFR_VALOR1004"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFR_VALOR1,5,1,M->AFR_DATA)'
	MsUnLock()
EndIf

//15.04.2011 - conversao de moedas na amarração com PMS.
If SX7->(dbSeek("AFT_VALOR1001"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFT_VALOR1,2,1,M->AFT_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFT_VALOR1002"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFT_VALOR1,3,1,M->AFT_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFT_VALOR1003"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFT_VALOR1,4,1,M->AFT_DATA)'
	MsUnLock()
EndIf
If SX7->(dbSeek("AFT_VALOR1004"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsConvert(M->AFT_VALOR1,5,1,M->AFT_DATA)'
	MsUnLock()
EndIf

// 02.08.2016
If SX7->(dbSeek("D3_OP     001"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsGatSD3()'
	MsUnLock()
EndIf  

If SX7->(dbSeek("D3_OP     002"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsGatSD3()'
	MsUnLock()
EndIf  

If SX7->(dbSeek("D3_PROJPMS002"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA:='PmsGatSD3()'
	MsUnLock()
EndIf           

// 24.05.2011
aAdd(aSX7,{"AF9_TXMO2","001","IIf(FindFunction('PMSAtuVal'),PMSAtuVal(M->AF9_TXMO2),M->AF9_TXMO2)","AF9_TXMO2","P","N","",0,"","","S"})
aAdd(aSX7,{"AF9_TXMO3","001","IIf(FindFunction('PMSAtuVal'),PMSAtuVal(M->AF9_TXMO3),M->AF9_TXMO3)","AF9_TXMO3","P","N","",0,"","","S"})
aAdd(aSX7,{"AF9_TXMO4","001","IIf(FindFunction('PMSAtuVal'),PMSAtuVal(M->AF9_TXMO4),M->AF9_TXMO4)","AF9_TXMO4","P","N","",0,"","","S"})
aAdd(aSX7,{"AF9_TXMO5","001","IIf(FindFunction('PMSAtuVal'),PMSAtuVal(M->AF9_TXMO5),M->AF9_TXMO5)","AF9_TXMO5","P","N","",0,"","","S"})
// 24.05.2011

If cPaisLoc == "BOL"   
	If SX7->(dbSeek("AF2_IT    001"))
		RecLock("SX7",.F.)
		SX7->X7_REGRA:='(M->AF2_IT*(M->AF2_VALUTI+M->AF2_VALBDI+M->AF2_CUSTO))/100'
		MsUnLock()     
	Else
		aAdd(aSX7,{"AF2_IT","001","(M->AF2_IT*(M->AF2_VALUTI+M->AF2_VALBDI+M->AF2_CUSTO))/100","AF2_VALIT","P","N","",0,"","","S"})	
	EndIf 
	
	If SX7->(dbSeek("AF2_IT    002"))
		RecLock("SX7",.F.)
		SX7->X7_REGRA:='(M->AF2_VALIT+M->AF2_VALUTI+M->AF2_VALBDI+M->AF2_CUSTO)'
		MsUnLock()     
	Else
		aAdd(aSX7,{"AF2_IT","002","(M->AF2_VALIT+M->AF2_VALUTI+M->AF2_VALBDI+M->AF2_CUSTO)"   ,"AF2_TOTAL","P","N","",0,"","","S"})	
	EndIf            
	
	aAdd(aSX7,{"AF2_UTIL","001","(M->AF2_UTIL*(M->AF2_VALIT+M->AF2_VALBDI+M->AF2_CUSTO))/100","AF2_VALUTI","P","N","",0,"","","S"})
	aAdd(aSX7,{"AF2_UTIL","002","(M->AF2_VALUTI+M->AF2_VALIT+M->AF2_VALBDI+M->AF2_CUSTO)"    ,"AF2_TOTAL" ,"P","N","",0,"","","S"})
EndIf

// 14.11.2013
aAdd(aSX7,{"AF3_PRODUT","007",'GetMv("MV_SIMB"+RetFldProd(SB1->B1_COD,"B1_MCUSTD"))',"AF3_SIMBMO","P","S","SB1",1,'xFilial("SB1")+M->AF3_PRODUT',"","S"})
// 14.11.2013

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
		EndIf
	EndIf
Next i

/*****************************************************
alteracaoes nos campos dos registros na tabela
*****************************************************/

// 2007.04.18 - INICIO
nTamSX7 := Len(SX7->X7_CAMPO)
If PMSUpdField("SX7" ,01 ,PadR("AF2_BDI   ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF2_CUSTO ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF2_CUSTO ",nTamSX7)+"003" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF2_BDI   ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF2_CUSTO ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF2_CUSTO ",nTamSX7)+"003" ,"X7_CONDIC" ,"M->AF2_BDI <> 0")
	cAlias +="/AF2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_BDI   ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_CUSTO ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_CUSTO ",nTamSX7)+"003" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_BDI   ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_CUSTO ",nTamSX7)+"001" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF9_CUSTO ",nTamSX7)+"003" ,"X7_CONDIC" ,"M->AF9_BDI <> 0")
	cAlias +="/AF9"
EndIf

// 2007.04.18 - FIM

If PMSUpdField("SX7" ,01 ,PadR("AF9_QUANT ",nTamSX7)+"002" ,"X7_REGRA" ,"A203GDCalcCust()")
	cAlias +="/AF9"
EndIf

// 14.11.2013

If PMSUpdField("SX7" ,01 ,PadR("AE2_PRODUT",nTamSX7)+"003" ,"X7_REGRA" ,'RetFldProd(SB1->B1_COD,"B1_CUSTD")')
	cAlias +="/AE2"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AE2_PRODUT",nTamSX7)+"005" ,"X7_REGRA" ,'GetMv("MV_SIMB"+RetFldProd(SB1->B1_COD,"B1_MCUSTD"))')
	cAlias +="/AE2"
EndIf

If PMSUpdField("SX7" ,01 ,PadR("AF3_PRODUT",nTamSX7)+"003" ,"X7_REGRA" ,'RetFldProd(SB1->B1_COD,"B1_CUSTD")')
	cAlias +="/AF3"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AF3_PRODUT",nTamSX7)+"005" ,"X7_REGRA" ,'Val(RetFldProd(SB1->B1_COD,"B1_MCUSTD"))')
	cAlias +="/AF3"
EndIf

If PMSUpdField("SX7" ,01 ,PadR("AFA_PRODUT",nTamSX7)+"003" ,"X7_REGRA" ,'RetFldProd(SB1->B1_COD,"B1_CUSTD")')
	cAlias +="/AFA"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AFA_PRODUT",nTamSX7)+"005" ,"X7_REGRA" ,'Val(RetFldProd(SB1->B1_COD,"B1_MCUSTD"))')
	cAlias +="/AFA"
EndIf

If PMSUpdField("SX7" ,01 ,PadR("AJZ_PRODUT",nTamSX7)+"002" ,"X7_REGRA" ,'RetFldProd(SB1->B1_COD,"B1_CUSTD")')
	cAlias +="/AJZ"
EndIf
If PMSUpdField("SX7" ,01 ,PadR("AJZ_PRODUT",nTamSX7)+"003" ,"X7_REGRA" ,'RetFldProd(SB1->B1_COD,"B1_MCUSTD")')
	cAlias +="/AJZ"
EndIf

// 14.11.2013
If !Empty(cAlias)
	cTexto := STR0046 + "  " + cAlias + CRLF
EndIf

Return( cTexto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXA ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXA()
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
aAdd(aSXA ,{"AF9","7","QNC","QNC","QNC","S"})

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
±±³Fun‡…o    ³PMSAtuSXB ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXB()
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

aAdd(aSXB,{"AN1   ","1","01","DB" ,"Funções"              ,"Funciones"            ,"Roles"                ,"AN1"                                   } )
aAdd(aSXB,{"AN1   ","2","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,""                                      } )
aAdd(aSXB,{"AN1   ","4","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,"AN1_CODIGO"                            } )
aAdd(aSXB,{"AN1   ","4","01","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"AN1_DESCRI"                            } )
aAdd(aSXB,{"AN1   ","5","01",""   ,""                     ,""                     ,""                     ,"AN1->AN1_CODIGO"                       } )

aAdd(aSXB,{"AJM   ","1","01","DB","Itens de Check List"	,"Itens de Check List"	,"Check List Items"		,"AJM" 			})
aAdd(aSXB,{"AJM   ","2","01","01","Codigo"					,"Codigo"				,"Code"					,"" 			})
aAdd(aSXB,{"AJM   ","4","01","01","Codigo"					,"Codigo"				,"Code"					,"AJM_CODIGO" 	})
aAdd(aSXB,{"AJM   ","4","01","02","Descricao"				,"Descripcion"			,"Description"			,"AJM_DESCRI" 	})
aAdd(aSXB,{"AJM   ","5","01",""  ,""						,""						,""						,"AJM->AJM_CODIGO" })

aAdd(aSXB,{"AJQ   ","1","01","DB","Check List"				,"Check List"			,"Check List"			,"AJQ" 			})
aAdd(aSXB,{"AJQ   ","2","01","01","Codigo"					,"Codigo"				,"Code"					,"" 			})
aAdd(aSXB,{"AJQ   ","4","01","01","Codigo"					,"Codigo"				,"Code"					,"AJQ_CODIGO" 	})
aAdd(aSXB,{"AJQ   ","4","01","02","Descricao"				,"Descripcion"			,"Description"			,"AJQ_DESCRI" 	})
aAdd(aSXB,{"AJQ   ","5","01",""  ,""						,""						,""						,"AJQ->AJQ_CODIGO" })

aAdd(aSXB,{"AN4   ","1","01","DB" ,"Tipo de Tarefa"       ,"Tipo de Tarefa"       ,"Tipo de Tarefa"       ,"AN4"                                   } )
aAdd(aSXB,{"AN4   ","2","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,""                                      } )
aAdd(aSXB,{"AN4   ","4","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,"AN4_TIPO"                              } )
aAdd(aSXB,{"AN4   ","4","01","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"AN4_DESCRI"                            } )
aAdd(aSXB,{"AN4   ","5","01",""   ,""                     ,""                     ,""                     ,"AN4->AN4_TIPO"                         } )

aAdd(aSXB,{"AN4SL ","1","01","RE" ,"Selecao Tp Tarefa"    ,"Selecao Tp Tarefa"    ,"Selecao Tp Tarefa"    ,"AN4"                                   } )
aAdd(aSXB,{"AN4SL ","2","01","01" ,""                     ,""                     ,""                     ,"PMSXTpTrf()"                           } )
aAdd(aSXB,{"AN4SL ","5","01",""   ,""                     ,""                     ,""                     ,"cRetSX1"                               } )

aAdd(aSXB,{"AN5   ","1","01","DB" ,"Eventos de Projetos"  ,"Eventos de Projetos"  ,"Eventos de Projetos"  ,"AN5"                                   } )
aAdd(aSXB,{"AN5   ","2","01","01" ,"Evento"               ,"Evento"               ,"Event"                ,""                                      } )
aAdd(aSXB,{"AN5   ","4","01","01" ,"Evento"               ,"Evento"               ,"Event"                ,"AN5_EVENT"                             } )
aAdd(aSXB,{"AN5   ","4","01","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"AN5_DESCRI"                            } )
aAdd(aSXB,{"AN5   ","4","01","03" ,"Rotina"               ,"Rotina"               ,"Rotina"               ,"AN5_ROTINA"                            } )
aAdd(aSXB,{"AN5   ","5","01",""   ,""                     ,""                     ,""                     ,"AN5->AN5_EVENT"                        } )
aAdd(aSXB,{"AN5   ","5","02",""   ,""                     ,""                     ,""                     ,"AN5->AN5_DESCRI"                       } )

aAdd(aSXB,{"AE81  ","1","01","DB" ,"Recursos c/ filtro"   ,"Recursos c/ filtro"   ,"Recursos c/ filtro"   ,"AE8"                                   } )
aAdd(aSXB,{"AE81  ","2","01","01" ,"Cod.recurso + descri" ,"Cod.recurso + descri" ,"Resource Cd. + descr" ,""                                      } )
aAdd(aSXB,{"AE81  ","2","02","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,""                                      } )
aAdd(aSXB,{"AE81  ","4","01","01" ,"Filial"               ,"Sucursal"             ,"Branch"               ,"AE8_FILIAL"                            } )
aAdd(aSXB,{"AE81  ","4","01","02" ,"Cod.Recurso"          ,"Cod.Recurso"          ,"Resource Cd."         ,"AE8_RECURS"                            } )
aAdd(aSXB,{"AE81  ","4","01","03" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"AE8_DESCRI"                            } )
aAdd(aSXB,{"AE81  ","4","01","04" ,"Matricula"            ,"Matricula"            ,"Registration"         ,"AE8_CODFUN"                            } )
aAdd(aSXB,{"AE81  ","4","02","01" ,"Filial"               ,"Filial"               ,"Filial"               ,"AE8_FILIAL"                            } )
aAdd(aSXB,{"AE81  ","4","02","02" ,"Cod.Recurso"          ,"Cod.Recurso"          ,"Resource Cd."         ,"AE8_RECURS"                            } )
aAdd(aSXB,{"AE81  ","4","02","03" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"AE8_DESCRI"                            } )
aAdd(aSXB,{"AE81  ","4","02","04" ,"Matricula"            ,"Matricula"            ,"Registration"         ,"AE8_CODFUN"                            } )
aAdd(aSXB,{"AE81  ","5","01",""   ,""                     ,""                     ,""                     ,"AE8->AE8_RECURS"                       } )
aAdd(aSXB,{"AE81  ","6","01",""   ,""                     ,""                     ,""                     ,"PMSC120F3()"                           } )

// 2011.02.05
// Utilizado o caracter _ no nome para nao ocorrer alteracao para o tipo Consulta Especifica
aAdd(aSXB,{"_AFC  ","1","01","DB" ,"EDT do Projeto"		,"EDT del Proyecto"		,"Project EDT"				,"AFC"					}	)
aAdd(aSXB,{"_AFC  ","2","01","04" ,"Projeto + EDT"			,"Proyecto + EDT"			,"Project + WBS"			,""						}	)
aAdd(aSXB,{"_AFC  ","4","01","01" ,"Projeto"					,"Proyecto"					,"Project"					,"AFC_PROJET"			}	)
aAdd(aSXB,{"_AFC  ","4","01","02" ,"Versao"					,"Version"					,"Version"					,"AFC_REVISA"			}	)
aAdd(aSXB,{"_AFC  ","4","01","03" ,"EDT"						,"EDT"						,"WBS"						,"AFC_EDT"				}	)
aAdd(aSXB,{"_AFC  ","5","01",""	 ,""							,""							,""							,"AFC->AFC_EDT" 		}	)
aAdd(aSXB,{"_AFC  ","6","01",""	 ,""							,""							,""							, ;
		"AFC->(AFC_FILIAL + AFC_PROJET + AFC_REVISA) == xFilial('AFC') + M->(AF8_PROJET + AF8_REVISA) .And. AFC->AFC_NIVEL > '001'"}) //XB_CONTEM

aAdd(aSXB,{"_AF9  ","1","01","DB" ,"Tarefas do Projeto"	,"Tareas del proyecto"	,"Project Tasks"			,"AF9"					}	)
aAdd(aSXB,{"_AF9  ","2","01","01" ,"Proj + Vers + Taref"	,"Proj + Vers + Taref"	,"Proj + Vers + Tasks"	,""						}	)
aAdd(aSXB,{"_AF9  ","4","01","01" ,"Projeto"					,"Proyecto"					,"Project"					,"AF9_PROJET"			}	)
aAdd(aSXB,{"_AF9  ","4","01","02" ,"Versao"					,"Version"					,"Version"					,"AF9_REVISA"			}	)
aAdd(aSXB,{"_AF9  ","4","01","03" ,"Tarefa"					,"Tarea"						,"Task"						,"AF9_TAREFA"			}	)
aAdd(aSXB,{"_AF9  ","5","01",""	 ,""							,""							,""							,"AF9->AF9_TAREFA"	}	)
aAdd(aSXB,{"_AF9  ","6","01",""	 ,""							,""							,""							, ;
		"AF9->(AF9_FILIAL + AF9_PROJET + AF9_REVISA) == xFilial('AF9') + M->(AF8_PROJET + AF8_REVISA)"}) //XB_CONTEM
		

// Cadastro de Tipo de Erro
aAdd(aSXB,{"ANA   ","1","01","DB" ,"Tipos de Erros"       ,"Tipos de Erros"       ,"Tipos de Erros"       ,"ANA"                                   } )
aAdd(aSXB,{"ANA   ","2","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,""                                      } )
aAdd(aSXB,{"ANA   ","4","01","01" ,"Codigo"               ,"Codigo"               ,"Code"                 ,"ANA_CODIGO"                            } )
aAdd(aSXB,{"ANA   ","4","01","02" ,"Descricao"            ,"Descripcion"          ,"Description"          ,"ANA_DESCRI"                            } )
aAdd(aSXB,{"ANA   ","5","01",""   ,""                     ,""                     ,""                     ,"ANA->ANA_CODIGO"                       } )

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
Function UpdSIGAPMS()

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

lHistorico 	:= MsgYesNo(STR0049 + "v. " + PMS_LAST_UPDATED + "? " + STR0050, STR0001)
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
Function PMSX3Field(cField, cSX3Field, uNewValue, uTestValue, bBlockValue)
Return PMSUpdField("SX3", 2, cField, cSX3Field, uNewValue, uTestValue, bBlockValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSXFIELD ³ Autor ³ Adriano Ueda          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±           ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±           ³ cField      - campo a ser atualizado                       ³±±
±±           ³ uNewValue   - novo valor a ser gravado                     ³±±
±±           ³ uTestValue  - valor de teste                               ³±±
±±           ³ bBlockValue - bloco de teste (opcional - nao implementado) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPms                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
Return PMSUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)

Function PMSUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue, bBlockValue)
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

User Function UPDPMS()
UPDSIGAPMS()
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdAFUAFI ºAutor  ³Reynaldo Miyashita  º Data ³  14.05.2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdAFUAFI()
Local aArea     := GetArea()
Local aAreaSM0  := {}
Local aCampos   := { "$SD3_RECNO" ,"$AFU_RECNO" ,"$AFI_RECNO" ,"D3_PROJPMS" ,"D3_TASKPMS" ,"D3_LOCAL" ,"D3_COD" ,"D3_EMISSAO" ,"D3_NUMSEQ" }
Local aCab      := {}
Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()

PRIVATE __cFileLog := ""
PRIVATE nOutfile   := 0

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
Private __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

PmsOpenSM0(.T.)
DbGoTop()

lHistorico 	:= MsgYesNo("Esta rotina tem a finalidade de excluir a amarracao de movimentacao financeira com o projeto quanto este foi gerado através de um apontamento de recursos." , "BOPS: 00000125337/P10")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT oMainWnd:End()

// continua apenas se conseguir abrir o SX2 como exclusivo
If lHistorico
	__cFileLog	:= Criatrab( , .f. ) + ".LOG"
	nOutfile	:= FCreate( __cFileLog, 0 )

	For nInc := 1 To Len( aSM0 )
		RpcSetType(3)
		RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

		aCab := LoadCab( aCampos )
		Processa( { || AFUxAFI( aSM0[nInc][1], aSM0[nInc][2], aCab ) }, "Processando..." )
	Next

	//
	fClose(nOutfile)
EndIf

Alert("Atualização efetuada!" +CRLF+ "Gerado o arquivo de log:" + __cFileLog )

RestArea(aArea)

Return .T.

Static Function AFUxAFI(cCodigo ,cFilial1 ,aCab)
Local aArea  := GetArea()
Local aItens := {}

Processa( {||aItens := LoadTable()} ,"Analisando registro das tabelas SD3 x AFU x AFI")

If !Empty(aItens)
	cMensagem := "Foram encontrados: " + str(Len(aItens) ,12 ,0)
Else
	cMensagem := "Não foi encontrado registros nas tabelas SD3, AFI e AFU"
EndIf

Processa( {||GravaTexto( cCodigo ,cFilial1, aCab ,aItens ,cMensagem )} ,"Gravando em arquivo texto")
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadTable()
Local aArea := GetArea()
Local aAreaAFU := AFU->(GetArea())
Local aAreaAFI := AFI->(GetArea())
Local aItens := {}
Local nCntRegua := 0
Local aItem := {}
Local cRevisa := ""

ProcRegua(100)
dbSelectArea("SD3")
dbSetOrder(1) // D3_FILIAL+D3_OP+D3_COD+D3_LOCAL
dbSeek(xFilial())
While SD3->(!Eof()) .AND. SD3->D3_FILIAL == xFilial("SD3")
	aItem := {}
	IncProc("Processando: " + SD3->D3_COD + " " + Dtoc(SD3->D3_EMISSAO) + " " + SD3->D3_NUMSEQ )
	If ++nCntRegua > 100
		nCntRegua := 0
		ProcRegua(100)
	EndIf
	
	aAdd(aItem ,SD3->(Recno()))
	dbSelectArea("AFU")
	dbSetOrder(2) // AFU_FILIAL+AFU_CTRRVS+AFU_COD+AFU_LOCAL+DTOS(AFU_DATA)+AFU_NUMSEQ
	If dbSeek(xFilial()+"1"+SD3->(D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ))
		aAdd(aItem ,AFU->(Recno()))
	Else
		aAdd(aItem ," ")
	EndIf
	
	cRevisa := Posicione("AF8",1,xFilial("AF8")+SD3->D3_PROJPMS,"AF8_REVISA") // revisao atual
	dbSelectArea("AFI")
	dbSetOrder(2) // AFI_FILIAL+AFI_COD+AFI_LOCAL+DTOS(AFI_EMISSA)+AFI_NUMSEQ+AFI_PROJET+AFI_REVISA+AFI_TAREFA
	If dbSeek(xFilial()+SD3->(D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_NUMSEQ+D3_PROJPMS+cRevisa+D3_TASKPMS))
		aAdd(aItem ,AFI->(Recno()))
	Else
		aAdd(aItem ," ")
	EndIf
	
	aAdd(aItem ,SD3->D3_PROJPMS)
	aAdd(aItem ,SD3->D3_TASKPMS)
	aAdd(aItem ,SD3->D3_COD)
	aAdd(aItem ,SD3->D3_EMISSAO)
	aAdd(aItem ,SD3->D3_NUMSEQ)
	aAdd(aItem ,SD3->D3_TM)
	aAdd(aItem ,SD3->D3_UM)
	aAdd(aItem ,SD3->D3_QUANT)
	aAdd(aItem ,SD3->D3_CUSTO1)
	
	aAdd(aItens ,aItem)
	
	dbSelectArea("SD3")
	dbSkip()
EndDo
restArea(aAreaAFI)
restArea(aAreaAFU)
restArea(aArea)
aSort(aItens ,,,{|x,y| x[4]+x[5]+x[6]+Dtos(x[7])<y[4]+y[5]+y[6]+dtos(Y[7])})
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadCab( aCampos )
Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aTitulos := {}
Local nCount := 0

For nCount := 1 to Len(aCampos)
	If Left(aCampos[nCount],1) == "$"
		aAdd( aTitulos ,SubStr(aCampos[nCount],2,len(aCampos[nCount])-1))
	Else
		dbSelectArea("SX3")
		dbSetOrder(2)
		If dbSeek(aCampos[nCount])
			aAdd( aTitulos ,X3Titulo())
		Else
			aAdd( aTitulos ,aCampos[nCount] )
		EndIf
	EndIf
Next nCount

RestArea(aAreaSX3)
RestArea(aArea)
Return aTitulos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     ºAutor  ³Microsiga           º Data ³  04/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaTexto( cCodigo ,cFilial1 ,aCabec ,aItens ,cMensagem )
Local aArea := GetArea()
Local cTexto   := ""
Local nCount := 0
Local nField := 0

cTexto := "Empresa: " + cCodigo + " Filial: " + cFilial1 + CRLF
nBytesRead := len(cTexto)
If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
	conout("Write fault: " + FERROR())
EndIf

If !Empty( cMensagem )
	cTexto := cMensagem  + CRLF
	nBytesRead := len(cTexto)
	If fWrite(nOutfile, cTexto, nBytesRead) < nBytesRead
		conout("Write fault: " + FERROR())
	EndIf
EndIf

If len(aCabec)>0 .and. Len(aItens) >0
	cTexto := ""
	For nField := 1 to len(aCabec)
		cTexto += aCabec[nField] +";"
	Next nField
	cTexto := Left(cTexto ,len(cTexto)-1) + CRLF
	nBytesRead := len(cTexto)
	If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
		conout("Write fault: " + FERROR())
	EndIf
	
	ProcRegua(Len(aItens))
	
	For nCount := 1 to len(aItens)
		IncProc()
		dbGoto( Val(aItens[nCount ,09]))
		cTexto := ""
		For nField := 1 to len(aItens[nCount])
			If ValType(aItens[nCount ,nField])=="D"
				cTexto += dtoc(aItens[nCount ,nField]) +";"
			ElseIf ValType(aItens[nCount ,nField])=="N"
				If aItens[nCount ,nField] == int(aItens[nCount ,nField])
					cTexto += str(aItens[nCount ,nField]) +";"
				Else
					cTexto += str(aItens[nCount ,nField],18,6) +";"
				EndIf
			Else
				cTexto += aItens[nCount ,nField] +";"
			EndIF
			
		Next nField
		cTexto := Left(cTexto ,len(cTexto)-1) + CRLF
		nBytesRead := len(cTexto)
		
		If FWRITE(nOutfile, cTexto, nBytesRead) < nBytesRead
			conout("Write fault: "+ FERROR())
		EndIf
	Next nCount
EndIf

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXG ³ Autor ³Clovis Magenta Cunha   ³ Data ³20/05/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXG                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXG()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM
Local aSX3Field	:= {}
Local nCnt   	:= 0
Local nSize  	:= 0

Local lNew   := .F.
Local aSXG   := {}
Local aSX1	 := {}
Local aSX3	 := {}
Local aEstrut:= {}
Local i,j,nX := 0


/*****************************************************
Inclusao de Campos no grupo de campo EDT/Tarefa
*****************************************************/

dbSelectArea("SXG")
dbSetOrder(1)
If dbSeek("014") // Grupo do documento de entrada/saida

	// alterado o tamanho maximo para 60 para compatibilizar com os codigos das tarefas do modulo TOP.
	RecLock("SXG",.f.)
		SXG->XG_SIZEMAX := 60
	MsUnLock()
	// tamanho do campo para o grupo 018
	nSize := SXG->XG_SIZE
	
	aSX3Field := {}
	aAdd( aSX3Field ,{"AFK" ,"AFK_TRFDE" })
	aAdd( aSX3Field ,{"AFK" ,"AFK_TRFATE" })
	
	ProcRegua(Len(aSX3Field))
			
	For nCnt := 1 To Len(aSX3Field)
	
		IncProc("Atualizando o dicionario de campos...")
	
		dbSelectArea("SX3")
		dbSetOrder(2) // X2_CHAVE	
		If dbSeek(aSX3Field[nCnt ,02])
			If SX3->X3_ARQUIVO == aSX3Field[nCnt ,01]
			
				RecLock("SX3",.F.)
					SX3->X3_TAMANHO := nSize
					SX3->X3_GRPSXG  := "014"
				MsUnLock()
				dbCommit()

			EndIf
		EndIf
	Next nCnt
EndIf	

aEstrut := {"XG_GRUPO","XG_DESCRI","XG_DESSPA","XG_DESENG","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"}

// Grupo de Campos
Aadd(aSXG,{"051","Funcoes","Funcoes","Funcoes",20,9,9,"@!"})
Aadd(aSXG,{"097","Código do Projeto","Código del proyecto","Project Code",30,10,10,"@!"})

//Exemplo aSX1:
//Aadd(aSX1,{"","",""}) // GRUPOSX1,ORDEM,GRUPOSXG
Aadd(aSX1,{"PMA710","01","097"})
Aadd(aSX1,{"PMA710","02","097"})
Aadd(aSX1,{"PMR017","05","097"})
Aadd(aSX1,{"PMR017","06","097"})
Aadd(aSX1,{"PMR060","01","097"})
Aadd(aSX1,{"PMR060","02","097"})
Aadd(aSX1,{"PMR070","01","097"})
Aadd(aSX1,{"PMR070","02","097"})
Aadd(aSX1,{"PMR080","01","097"})
Aadd(aSX1,{"PMR080","02","097"})
Aadd(aSX1,{"PMR100","01","097"})
Aadd(aSX1,{"PMR100","02","097"})
Aadd(aSX1,{"PMR105","01","097"})
Aadd(aSX1,{"PMR105","02","097"})
Aadd(aSX1,{"PMR106","03","097"})
Aadd(aSX1,{"PMR106","04","097"})
Aadd(aSX1,{"PMR110","01","097"})
Aadd(aSX1,{"PMR110","02","097"})
Aadd(aSX1,{"PMR120","01","097"})
Aadd(aSX1,{"PMR120","02","097"})
Aadd(aSX1,{"PMR130","01","097"})
Aadd(aSX1,{"PMR130","02","097"})
Aadd(aSX1,{"PMR140","01","097"})
Aadd(aSX1,{"PMR140","02","097"})
Aadd(aSX1,{"PMR150","01","097"})
Aadd(aSX1,{"PMR150","02","097"})
Aadd(aSX1,{"PMR160","01","097"})
Aadd(aSX1,{"PMR160","02","097"})
Aadd(aSX1,{"PMR170","01","097"})
Aadd(aSX1,{"PMR170","02","097"})
Aadd(aSX1,{"PMR180","01","097"})
Aadd(aSX1,{"PMR180","02","097"})
Aadd(aSX1,{"PMR210","01","097"})
Aadd(aSX1,{"PMR210","02","097"})
Aadd(aSX1,{"PMR211","01","097"})
Aadd(aSX1,{"PMR21B","01","097"})
Aadd(aSX1,{"PMR21B","02","097"})
Aadd(aSX1,{"PMR220","01","097"})
Aadd(aSX1,{"PMR220","02","097"})
Aadd(aSX1,{"PMR230","01","097"})
Aadd(aSX1,{"PMR230","02","097"})
Aadd(aSX1,{"PMR240","03","097"})
Aadd(aSX1,{"PMR240","04","097"})
Aadd(aSX1,{"PMR250","01","097"})
Aadd(aSX1,{"PMR250","02","097"})
Aadd(aSX1,{"PMR270","01","097"})
Aadd(aSX1,{"PMR270","02","097"})
Aadd(aSX1,{"PMR280","01","097"})
Aadd(aSX1,{"PMR280","02","097"})
Aadd(aSX1,{"PMR340","01","097"})
Aadd(aSX1,{"PMR340","02","097"})
Aadd(aSX1,{"PMR380","01","097"})
Aadd(aSX1,{"PMR380","02","097"})
Aadd(aSX1,{"PMR90A","01","097"})
Aadd(aSX1,{"PMR90A","02","097"})
Aadd(aSX1,{"PS100B","01","097"})


//Exemplo aSX3:
//Aadd(aSX3,{"",""}) // CAMPO,GRUPOSXG
Aadd(aSX3,{"AE8_FUNCAO","051"})
Aadd(aSX3,{"AN1_CODIGO","051"})
Aadd(aSX3,{"AN1_NIVSUP","051"})
Aadd(aSX3,{"QAC_FUNCAO","051"})
Aadd(aSX3,{"QAC_NIVSUP","051"})
Aadd(aSX3,{"AEB_PROJET","097"})
Aadd(aSX3,{"AEC_PROJET","097"})
Aadd(aSX3,{"AEE_PROJET","097"})
Aadd(aSX3,{"AEF_PROJET","097"})
Aadd(aSX3,{"AF8_PROJET","097"})
Aadd(aSX3,{"AF9_PROJET","097"})
Aadd(aSX3,{"AFA_PROJET","097"})
Aadd(aSX3,{"AFB_PROJET","097"})
Aadd(aSX3,{"AFC_PROJET","097"})
Aadd(aSX3,{"AFD_PROJET","097"})
Aadd(aSX3,{"AFE_PROJET","097"})
Aadd(aSX3,{"AFF_PROJET","097"})
Aadd(aSX3,{"AFG_PROJET","097"})
Aadd(aSX3,{"AFH_PROJET","097"})
Aadd(aSX3,{"AFI_PROJET","097"})
Aadd(aSX3,{"AFJ_PROJET","097"})
Aadd(aSX3,{"AFK_PROJET","097"})
Aadd(aSX3,{"AFL_PROJET","097"})
Aadd(aSX3,{"AFM_PROJET","097"})
Aadd(aSX3,{"AFN_PROJET","097"})
Aadd(aSX3,{"AFO_PROJET","097"})
Aadd(aSX3,{"AFP_PROJET","097"})
Aadd(aSX3,{"AFQ_PROJET","097"})
Aadd(aSX3,{"AFR_PROJET","097"})
Aadd(aSX3,{"AFS_PROJET","097"})
Aadd(aSX3,{"AFT_PROJET","097"})
Aadd(aSX3,{"AFU_PROJET","097"})
Aadd(aSX3,{"AFV_PROJET","097"})
Aadd(aSX3,{"AFW_PROJET","097"})
Aadd(aSX3,{"AFX_PROJET","097"})
Aadd(aSX3,{"AFY_PROJET","097"})
Aadd(aSX3,{"AFZ_PROJET","097"})
Aadd(aSX3,{"AJ4_PROJET","097"})
Aadd(aSX3,{"AJ5_PROJET","097"})
Aadd(aSX3,{"AJ6_PROJET","097"})
Aadd(aSX3,{"AJ7_PROJET","097"})
Aadd(aSX3,{"AJ8_PROJPM","097"})
Aadd(aSX3,{"AJ9_PROJET","097"})
Aadd(aSX3,{"AJA_PROJET","097"})
Aadd(aSX3,{"AJB_PROJET","097"})
Aadd(aSX3,{"AJC_PROJET","097"})
Aadd(aSX3,{"AJD_PROJET","097"})
Aadd(aSX3,{"AJE_PROJET","097"})
Aadd(aSX3,{"AJH_PROJET","097"})
Aadd(aSX3,{"AJI_PROJET","097"})
Aadd(aSX3,{"AJK_PROJET","097"})
Aadd(aSX3,{"AJO_PROJET","097"})
Aadd(aSX3,{"AJT_PROJET","097"})
Aadd(aSX3,{"AJU_PROJET","097"})
Aadd(aSX3,{"AJV_PROJET","097"})
Aadd(aSX3,{"AJX_PROJET","097"})
Aadd(aSX3,{"AJY_PROJET","097"})
Aadd(aSX3,{"AN2_PROJET","097"})
Aadd(aSX3,{"AN6_PROJET","097"})
Aadd(aSX3,{"AN8_PROJET","097"})
Aadd(aSX3,{"AN9_PROJET","097"})
Aadd(aSX3,{"ANB_PROJET","097"})
Aadd(aSX3,{"ANC_PROJET","097"})
Aadd(aSX3,{"ANE_PROJET","097"})
Aadd(aSX3,{"CF7_PROJET","097"})
Aadd(aSX3,{"CF8_PROJ","097"})
Aadd(aSX3,{"DG0_CDPJ","097"})
Aadd(aSX3,{"FNB_CODPMS","097"})
Aadd(aSX3,{"FNC_CODPMS","097"})
Aadd(aSX3,{"FND_CODPMS","097"})
Aadd(aSX3,{"QI5_PROJET","097"})
Aadd(aSX3,{"QUP_PROJET","097"})
Aadd(aSX3,{"C1_PROJET","097"})
Aadd(aSX3,{"C6_PROJPMS","097"})
Aadd(aSX3,{"C9_PROJPMS","097"})
Aadd(aSX3,{"CK_PROJPMS","097"})
Aadd(aSX3,{"D2_PROJPMS","097"})
Aadd(aSX3,{"D3_PROJPMS","097"})
Aadd(aSX3,{"E5_PROJPMS","097"})

ProcRegua(Len(aSXG))
dbSelectArea("SXG")
dbSetOrder(1)

For i:= 1 To Len(aSXG)
	If !Empty(aSXG[i,1])
		If !dbSeek(aSXG[i,1])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		If lNew 
			RecLock("SXG",lNew)
			For j:=1 To Len(aSXG[i])				
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSXG[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf		
		IncProc(STR0053)  //"Atualizando grupos de campos..."
	EndIf
Next i

dbSelectArea("SX1")
dbSetOrder(1)
For nx := 1 to Len(aSX1)
	If dbSeek(PadR(aSX1[nx][1],10)+aSX1[nx][2])
		RecLock("SX1",.F.)
		SX1->X1_GRPSXG := aSX1[nx][3]
		MsUnlock()
	EndIf
Next

dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_GRPSXG := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  UPDPMS001  ºAutor  ³Clovis Magenta      º Data ³  20/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Abaixo, funcoes para compatibilizar o dicionario para re-  º±±
±±º          ³ ceber a nova funcionalidade do PMS na Versão 11 - ESFORÇO  º±±
±±º          ³ e RESTRIÇOES                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ U_UPDP11PMS                                  	           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPMS001()

UPDP11VERSION()

Return

/*
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Função de questionamento sobre execução do compatibilizador           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
Static Function UPDP11VERSION()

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

lHistorico 	:= MsgYesNo(STR0049 + "v. " + PMS_DATA_P11 + "? " + STR0050, STR0001)
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0051

ACTIVATE 	WINDOW oMainWnd ICONIZED ;
ON INIT If(lHistorico,(Processa({|lEnd| PMSP11(@lEnd)}, STR0052, STR0053, .F.), oMainWnd:End()), oMainWnd:End())

Return           

/*
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Função de Aplicação das alterações nos dicionários                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
Static Function PMSP11(lEnd)
Local cTexto	:= ''
Local cFile		:= ""
Local cMask		:= STR0013 + " (*.txt)|*.txt|"
Local cCodigo	:= "DM"
Local nRecno	:= 0
Local nX		:= 0

Local nRecAtu	:= 0
Local aAreaSM0	:= {}

Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()

PRIVATE aArqUpd:= {}
ProcRegua(1)
IncProc(STR0014)

For nInc := 1 To Len( aSM0 )
	RpcSetType( 3 )
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType( 3 )
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	cTexto += Replicate("-", 128) + CRLF
	cTexto += STR0015 + ": " + aSM0[nInc][1] + " " + STR0016 + ": " + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF
	
	// atualiza o dicionario de dados
	IncProc(STR0019)
	cTexto += P11AtuSX3()

	// atualiza os gatilhos
	IncProc(STR0022)	
	cTexto += P11AtuSX7()
	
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

	RpcClearEnv()
	PMSOpenSm0(.F.)
Next

RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" })

cTexto := STR0032 + " - " + PMS_DATA_P11 + CRLF + cTexto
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³P11AtuSX3ºAutor  ³Clovis Magenta      º Data ³  20/08/09    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o SX3 baseada nas alterações a respeito do calculoº±±
±±º          ³ de esforço e tratamento de restriçoes.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function P11AtuSX3()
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

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}

aAdd( aSX3 ,{"AF9" ,"87" ,"AF9_HESF"  ,"N" ,12 ,2 ,"Esforço Hrs." ,"Esforço Hrs." ,"Esforço Hrs."  ,"Esforço da Tarefa em Hrs." ,"Esforço da Tarefa em Hrs.","Esforço da Tarefa em Hrs." , "@E 999999999.99"  	 ,""  					,"€€€€€€€€€€€€€€ " ,""  	,""    ,1 ,""   ,"" ,"S"  ,"" ,"S" ,""  ,""  ,"" ,"" ,"" 															,""															,""															,"" ,"" 					 ,"" ,""  ,"2"  ,"S"})
aAdd( aSX3 ,{"AF9" ,"88" ,"AF9_TPTRF" ,"C" ,1 ,0  ,"Tipo Tarefa"  ,"Tipo Tarefa"  ,"Tipo Tarefa"   ,"Tipo de Tarefa" 			  ,"Tipo de Tarefa" 			   ,"Tipo de Tarefa" 			  , "@!"  					 ,"Pertence('123')"  ,"€€€€€€€€€€€€€€ " ,"'1'"  ,""    ,1 ,""   ,"" ,"S"   ,"" ,"S" ,""  ,""  ,"" ,"" ,"1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa"  ,"1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa" ,"1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa" ,"" ,"" 					 ,"" ,""  ,"2"  ,"S"})
aAdd( aSX3 ,{"AF9" ,"89" ,"AF9_AGCRTL","C" ,1 ,0  ,"Agendamento"  ,"Agendamento"  ,"Agendamento"   ,"Agendamento de Controle"   ,"Agendamento de Controle"  ,"Agendamento de Controle"   , "@!"  					 ,"Pertence('12')"   ,"€€€€€€€€€€€€€€ " ,"'2'"  ,""    ,1 ,""   ,"" ,""   ,"" ,"S" ,""  ,""  ,"" ,"" ,"1=Sim;2=Não"							    			   ,"1=Sim;2=Não"							    			   ,"1=Sim;2=Não"							    			   ,"" ,"PMSAltAgend()"  ,"" ,""  ,"2"  ,"S"})
                                                                                                                                                                                                                                                                                                                                                 
aAdd( aSX3 ,{"AFC" ,"33" ,"AFC_HESF"  ,"N" ,12 ,2 ,"Esforço Hrs." ,"Esforço Hrs." ,"Esforço Hrs."  ,"Horas de esforço"  		  ,"Horas de esforço"  		   ,"Horas de esforço" 		     , "@E 999999999.99"  	 ,""  					,"€€€€€€€€€€€€€€ " ,""  	,""    ,1 ,""   ,"" ,""   ,"" ,"S" ,"V" ,""  ,"" ,"" ,"" 															,""															,""															,"" ,"" ,"" ,""  ,"2"  ,"S"})

/* Melhoria de Restrição de tarefas e edt´s*/
aAdd( aSX3 ,{"AFC" ,"34" ,"AFC_RESTRI","C" ,1  ,0 ,"Tp.Restrição" ,"Tp.Restricao" ,"Tp.Restricao"  ,"Tipo de Restrição" 		  ,"Tipo de Restrição"		   ,"Tipo de Restrição"		     , ""  						  ,"Pertence('123')"				,"€€€€€€€€€€€€€€ 	" ,"'3'"  				,""    ,1 ,""   ,"" ,"S"   ,"" ,"" ,""  ,""  ,"" ,"" ,"1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível" 	,"1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível"	,"1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível"	,"" ,"" 							,"" ,""  ,"2"  ,"S"})
aAdd( aSX3 ,{"AFC" ,"35" ,"AFC_DTREST","D" ,8  ,0 ,"Dt.Restrição" ,"Dt.Restricao" ,"Dt.Restricao"  ,"Data Restrição"		  		  ,"Data Restrição"  		   ,"Data Restrição" 		     , ""  						  ,"NaoVazio()"					,"€€€€€€€€€€€€€€ " ,"CTOD('  /  /  ')" ,""    ,1 ,""   ,"" ,"S"   ,"" ,"" ,""  ,""  ,"" ,"" ,"" 																						,""																						,""																						,"" ,"M->AFC_RESTRI$'12'" 	,"" ,""  ,"2"  ,"S"})
aAdd( aSX3 ,{"AFC" ,"36" ,"AFC_HRREST","C" ,5  ,0 ,"Hr.Restrição" ,"Hr.Restricao" ,"Hr.Restricao"  ,"Hora Restrição"		  		  ,"Hora Restrição"  		   ,"Hora Restrição" 		     , "99:99" 				  ,"ATVldHora(M->AFC_DTREST)" ,"€€€€€€€€€€€€€€ " ,"'  :  '"  			,""    ,1 ,""   ,"" ,"S"   ,"" ,"" ,""  ,""  ,"" ,"" ,"" 																						,""																						,""																					  	,"" ,"M->AFC_RESTRI$'12'"	,"" ,""  ,"2"  ,"S"})
																																																																																															
cAlias := "AF9/AFC"
aAdd(aArqUpd,"AF9")
aAdd(aArqUpd,"AFC")

aPHelpPor := {"Horas de esforço são a soma de horas de esforço dos recursos atribuídos ou informado."}
PutHelp("AF9_HESF",aPHelpPor,aPHelpPor,aPHelpPor,.T.)                                                        

aPHelpPor := {"Define em qual aspecto da tarefa é fixo e quais são variáveis."}
PutHelp("AF9_TPTRF",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Define se vai aumentar ou diminuir a duração da tarefa conforme recursos são adicionados ou retirados."}
PutHelp("AF9_AGCRTL",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Horas de esforço são a soma de horas de esforço dos recursos atribuídos ou informado."}
PutHelp("AFC_HESF",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe o tipo de restrição que será utilizada para esta EDT."}
PutHelp("AFC_RESTRI",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a Data de Restrição."}
PutHelp("AFC_DTREST",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

aPHelpPor := {"Informe a Hora de Restrição."}
PutHelp("AFC_HRREST",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
                                    
/* atualiza campos padroes do sistema */
PMSX3Field("AF9_RESTRI", "X3_VALID"	 ," Pertence('12345678') .AND. Iif(M->AF9_RESTRI=='8',PA203Tarde(M->AF9_PROJET, M->AF9_REVISA, M->AF9_TAREFA), .T.)")
/* fim */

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
		EndIf
	EndIf
Next i
If lSX3
	cTexto := STR0041 + " " + cAlias + CRLF
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³P11AtuSX7 ³ Autor ³Clovis Magenta         ³ Data ³20/08/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function P11AtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cAlias  := ""
Local cTexto  := ""
Local nTamSX7 := 0
aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}

// 2009.08.20 - Esforço de um recurso
aAdd( aSX7 ,{"AF9_TPTRF"  ,"001" ,"PMSSelecAge()"                                                      ,"AF9_AGCRTL" ,"P" ,"N" ,"" 	  ,1 ,""	 ,"" ,"S"})
aAdd( aSX7 ,{"AF9_HESF"   ,"001" ,"PMSEsfTrf()" 					                                        ,"AF9_TPTRF"  ,"P" ,"N" ,""    ,1 ,""  ,"" ,"S"})

// 2009.08.20 - Restricao de tarefa e EDT
aAdd( aSX7 ,{"AF9_DTREST" ,"001" ,"PA203AtuDts('1')" 				                                        ,"AF9_DTREST" ,"P" ,"N" ,""    ,1 ,""  ,"" 							,"S"})
aAdd( aSX7 ,{"AF9_HRREST" ,"001" ,"PA203AtuDts('2')"				                                        ,"AF9_HRREST" ,"P" ,"N" ,""    ,1 ,""  ,"" 							,"S"})
aAdd( aSX7 ,{"AF9_RESTRI" ,"003" ,"M->AF9_START"					                                        ,"AF9_DTREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AF9_RESTRI$'134'" ,"S"})
aAdd( aSX7 ,{"AF9_RESTRI" ,"004" ,"M->AF9_HORAI"					                                        ,"AF9_HRREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AF9_RESTRI$'134'" ,"S"})
aAdd( aSX7 ,{"AF9_RESTRI" ,"005" ,"M->AF9_FINISH"					                                        ,"AF9_DTREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AF9_RESTRI$'256'" ,"S"})
aAdd( aSX7 ,{"AF9_RESTRI" ,"006" ,"M->AF9_HORAF"					                                        ,"AF9_HRREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AF9_RESTRI$'256'" ,"S"})

aAdd( aSX7 ,{"AFC_RESTRI" ,"001" ,"M->AFC_START"					                                        ,"AFC_DTREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AFC_RESTRI=='1'" 	,"S"})
aAdd( aSX7 ,{"AFC_RESTRI" ,"002" ,"M->AFC_HORAI"					                                        ,"AFC_HRREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AFC_RESTRI=='1'" 	,"S"})
aAdd( aSX7 ,{"AFC_RESTRI" ,"003" ,"M->AFC_FINISH"					                                        ,"AFC_DTREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AFC_RESTRI=='2'" 	,"S"})
aAdd( aSX7 ,{"AFC_RESTRI" ,"004" ,"M->AFC_HORAF"					                                        ,"AFC_HRREST" ,"P" ,"N" ,""    ,1 ,""  ,"M->AFC_RESTRI=='2'" 	,"S"})

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)     
nTamSX7 := Len(SX7->X7_CAMPO)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(PadR(aSX7[i,1],Len(SX7->X7_CAMPO))+PadR(aSX7[i,2],Len(SX7->X7_SEQUENC)))
			RecLock("SX7",.T.)
			If !(Alltrim(aSX7[i][1]) $ cAlias)
				cAlias += Alltrim(aSX7[i][1]) + " / "
			Endif
			
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Gatilhos...")
		EndIf
	EndIf
Next i

PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"001", "X7_REGRA", "PA203DtCedo()")
PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"001", "X7_CDOMIN", "AF9_DTREST")
PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"001", "X7_CONDIC", "M->AF9_RESTRI$'7'")

PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"002", "X7_REGRA", "PA203HrCedo()")
PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"002", "X7_CDOMIN", "AF9_HRREST")
PMSXField("SX7", PadR("AF9_RESTRI",nTamSX7)+"002", "X7_CONDIC", "M->AF9_RESTRI$'7'")

If !Empty(cAlias)
	cTexto := STR0046 + "  " + cAlias + CRLF
EndIf

Return( cTexto )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0









////////////////////////////////////////////////////////////////////////////////////////
// Funcao UPDPMS Comentada pelo fato da inutilização da mesma no momento.
//
// M a n t e r   f u n c o e s   p a r a   d e s e n v o l v i m e n t o   f u t u r o.
// ------------------------------------------------------------------------------------
//    

/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDPMS    ³Autor³ Clovis Magenta          ³Data  ³ 12.11.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao de dicionario de dados                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Function UpdPMS()      
Local aRet := {{},{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := {'SX2', 1, AtuSX2()}
aRet[3] := {'SX3', 2, AtuSX3()}
aRet[5] := {'SX7', 1, AtuSX7()}
aRet[9] := {'SX6', 1, AtuSX6()}
aRet[10] := {'', 0,{}}
Return(aRet)


STATIC FUNCTION AtuSX2()
Local aRetX2 := {}
Local aAreaSX2 := SX2->(GetArea())

AAdd(aRetX2, {	{'X2_CHAVE'		, "AFM" },	{'X2_UNICO'	, 'AFM_FILIAL+AFM_PROJET+AFM_REVISA+AFM_TAREFA+AFM_NUMOP+AFM_ITEMOP+AFM_SEQOP+AFM_TRT'  } })
AAdd(aRetX2, {	{'X2_CHAVE'		, "AFG" },	{'X2_UNICO'	, 'AFG_FILIAL+AFG_PROJET+AFG_REVISA+AFG_TAREFA+AFG_NUMSC+AFG_ITEMSC+AFG_AFAITE+AFG_TRT' } })

RestArea(aAreaSX2)

Return aRetX2
                  

STATIC FUNCTION AtuSx3()
Local asx3 := {}
Local aAreaSX3 := SX3->(GetArea())

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_ORDEM','14'},{ 'X3_CAMPO','AJK_OBS'};
,{ 'X3_TIPO','M'},{ 'X3_TAMANHO',80},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Observações'},{ 'X3_TITSPA','Observac.'},{ 'X3_TITENG','Notes'};
,{ 'X3_DESCRIC','Observações'},{ 'X3_DESCSPA','Observaciones'},{ 'X3_DESCENG','Notes'};
,{ 'X3_PICTURE',''},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€ '};
,{ 'X3_RELACAO','P701MSMM(AJK_CODMEM)'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV','†À'},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','N'},{ 'X3_VISUAL','A'};
,{ 'X3_CONTEXT','V'},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER',''},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV','N'};
,{ 'X3_ORTOGRA','N'},{ 'X3_IDXFLD','N'},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AE8'},{ 'X3_ORDEM','40'},{ 'X3_CAMPO','AE8_CODRD0'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',6},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Participante'},{ 'X3_TITSPA','Participante'},{ 'X3_TITENG','Participante'};
,{ 'X3_DESCRIC','Codigo do Participante'},{ 'X3_DESCSPA','Codigo do Participante'},{ 'X3_DESCENG','Codigo do Participante'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Vazio().OR.ExistCpo("RD0")'},{ 'X3_USADO','€€€€€€€€€€€€€€ '};
,{ 'X3_RELACAO',''},{ 'X3_F3','RD0'},{ 'X3_NIVEL',1};
,{ 'X3_RESERV','–€'},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','PMRD0WHEN()'},{ 'X3_INIBRW','PMRD0WHEN()'};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','1'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','87'},{ 'X3_CAMPO','AF9_HESF'};
,{ 'X3_TIPO','N'},{ 'X3_TAMANHO',12},{ 'X3_DECIMAL',2};
,{ 'X3_TITULO','Esforço Hrs.'},{ 'X3_TITSPA','Esforço Hrs.'},{ 'X3_TITENG','Esforço Hrs.'};
,{ 'X3_DESCRIC','Esforço da Tarefa em Hrs.'},{ 'X3_DESCSPA','Esforço da Tarefa em Hrs.'},{ 'X3_DESCENG','Esforço da Tarefa em Hrs.'};
,{ 'X3_PICTURE','@E 999999999.99'},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO',''},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','88'},{ 'X3_CAMPO','AF9_TPTRF'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Tipo Tarefa'},{ 'X3_TITSPA','Tipo Tarefa'},{ 'X3_TITENG','Tipo Tarefa'};
,{ 'X3_DESCRIC','Tipo de Tarefa'},{ 'X3_DESCSPA','Tipo de Tarefa'},{ 'X3_DESCENG','Tipo de Tarefa'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Pertence("123")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"1"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'},{ 'X3_CBOXSPA','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'},{ 'X3_CBOXENG','1=Duração Fixa;2=Esforço Fixo;3=Unidade Fixa'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_ORDEM','89'},{ 'X3_CAMPO','AF9_AGCRTL'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Agendamento'},{ 'X3_TITSPA','Agendamento'},{ 'X3_TITENG','Agendamento'};
,{ 'X3_DESCRIC','Agendamento de Controle'},{ 'X3_DESCSPA','Agendamento de Controle'},{ 'X3_DESCENG','Agendamento de Controle'};
,{ 'X3_PICTURE','@!'},{ 'X3_VALID','Pertence("12")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"2"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Sim;2=Não'},{ 'X3_CBOXSPA','1=Sim;2=Não'},{ 'X3_CBOXENG','1=Sim;2=Não'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','PMSAltAgend()'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )                               
           
AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','33'},{ 'X3_CAMPO','AFC_HESF'};
,{ 'X3_TIPO','N'},{ 'X3_TAMANHO',12},{ 'X3_DECIMAL',2};
,{ 'X3_TITULO','Esforço Hrs.'},{ 'X3_TITSPA','Esforço Hrs.'},{ 'X3_TITENG','Esforço Hrs.'};
,{ 'X3_DESCRIC','Horas de esforço'},{ 'X3_DESCSPA','Horas de esforço'},{ 'X3_DESCENG','Horas de esforço'};
,{ 'X3_PICTURE','@E 999999999.99'},{ 'X3_VALID',''},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO',''},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER',''};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE','S'},{ 'X3_VISUAL','V'};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','34'},{ 'X3_CAMPO','AFC_RESTRI'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',1},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Tp.Restrição'},{ 'X3_TITSPA','Tp.Restricao'},{ 'X3_TITENG','Tp.Restricao'};
,{ 'X3_DESCRIC','Tipo de Restrição'},{ 'X3_DESCSPA','Tipo de Restrição'},{ 'X3_DESCENG','Tipo de Restrição'};
,{ 'X3_PICTURE',''},{ 'X3_VALID','Pertence("123")'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"3"'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'},{ 'X3_CBOXSPA','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'},{ 'X3_CBOXENG','1=Não iniciar antes;2=Não terminar depois;3=O mais breve possível'};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN',''},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','35'},{ 'X3_CAMPO','AFC_DTREST'};
,{ 'X3_TIPO','D'},{ 'X3_TAMANHO',8},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Dt.Restrição'},{ 'X3_TITSPA','Dt.Restricao'},{ 'X3_TITENG','Dt.Restricao'};
,{ 'X3_DESCRIC','Data Restrição'},{ 'X3_DESCSPA','Data Restrição'},{ 'X3_DESCENG','Data Restrição'};
,{ 'X3_PICTURE',''},{ 'X3_VALID','NaoVazio()'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','CTOD("  /  /  ")'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','M->AFC_RESTRI$"12"'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_ORDEM','36'},{ 'X3_CAMPO','AFC_HRREST'};
,{ 'X3_TIPO','C'},{ 'X3_TAMANHO',5},{ 'X3_DECIMAL',0};
,{ 'X3_TITULO','Hr.Restrição'},{ 'X3_TITSPA','Hr.Restricao'},{ 'X3_TITENG','Hr.Restricao'};
,{ 'X3_DESCRIC','Hora Restrição'},{ 'X3_DESCSPA','Hora Restrição'},{ 'X3_DESCENG','Hora Restrição'};
,{ 'X3_PICTURE','99:99'},{ 'X3_VALID','ATVldHora(M->AFC_DTREST)'},{ 'X3_USADO','€€€€€€€€€€€€€€'};
,{ 'X3_RELACAO','"  :  "'},{ 'X3_F3',''},{ 'X3_NIVEL',1};
,{ 'X3_RESERV',''},{ 'X3_CHECK',''},{ 'X3_TRIGGER','S'};
,{ 'X3_PROPRI',''},{ 'X3_BROWSE',''},{ 'X3_VISUAL',''};
,{ 'X3_CONTEXT',''},{ 'X3_OBRIGAT',''},{ 'X3_VLDUSER',''};
,{ 'X3_CBOX',''},{ 'X3_CBOXSPA',''},{ 'X3_CBOXENG',''};
,{ 'X3_PICTVAR',''},{ 'X3_WHEN','M->AFC_RESTRI$"12"'},{ 'X3_INIBRW',''};
,{ 'X3_GRPSXG',''},{ 'X3_FOLDER','2'},{ 'X3_PYME','S'};
,{ 'X3_CONDSQL',''},{ 'X3_CHKSQL',''},{ 'X3_IDXSRV',''};
,{ 'X3_ORTOGRA',''},{ 'X3_IDXFLD',''},{ 'X3_TELA',''};
} )

AAdd( asx3 , {{ 'X3_ARQUIVO','AFC'},{ 'X3_CAMPO','AFC_ORDEM'}	,{ 'X3_RESERV',Chr(146) + Chr(192)} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFK'},{ 'X3_CAMPO','AFK_TRFDE'}	,{ 'X3_GRPSXG','014'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFK'},{ 'X3_CAMPO','AFK_TRFATE'}	,{ 'X3_GRPSXG','014'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_TAREFA'}	,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_PLANEJ'}	,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFM'},{ 'X3_CAMPO','AFM_TRT'}		,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TAREFA'}	,{ 'X3_TRIGGER','S'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_PLANEJ'}	,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_ORDEM'}	,{ 'X3_RESERV'	, Chr(146) + Chr(192)} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_HORAF'}	,{ "X3_VALID"	, "(AtVldHora(M->AJK_HORAF) .And. Pms700HrF(M->AJK_HORAF))"} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_HQUANT'}	,{ "X3_WHEN" 	, '.F.'} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AFG'},{ 'X3_CAMPO','AFG_TRT'}		,{ 'X3_USADO'	,'€€€€€€€€€€€€€€ '} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AFA'},{ 'X3_CAMPO','AFA_RECURS'}	,{ 'X3_VALID'	,'Vazio() .OR. (ExistCPO("AE8",,1) .And. PMS203Aloc()) .and. PmsVldRDZ()'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_FNC'}		,{ 'X3_TAMANHO'	,15} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_ACAO'}	,{ 'X3_TAMANHO'	,15} })
AAdd( asx3 , {{ 'X3_ARQUIVO','AF9'},{ 'X3_CAMPO','AF9_RESTRI'}	,{ 'X3_VALID'	, 'Pertence("12345678") .AND. Iif(M->AF9_RESTRI=="8",PA203Tarde(M->AF9_PROJET, M->AF9_REVISA, M->AF9_TAREFA), .T.)'} })

AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_OBS'}		,{ 'X3_RELACAO', 'P701MSMM(AJK_CODMEM)' } })
AAdd( asx3 , {{ 'X3_ARQUIVO','AJK'},{ 'X3_CAMPO','AJK_SLDHR'}	,{ 'X3_INIBRW'	, '' } })

AAdd( asx3 , {{ 'X3_ARQUIVO','AF8'},{ 'X3_CAMPO','AF8_CUSOP'}	,{ 'X3_CBOX'  	, '1=Movimentos de Requisicao;2=Movimento de Producao' } })
           

RestArea(aAreaSX3)
Return asx3


STATIC FUNCTION AtuSX6()
Local asx6 := {}
Local aAreaSX6 := SX6->(GetArea())
                 
aAdd( asx6 , {{ 'X6_FIL',''},{ 'X6_VAR','MV_PMSOPSC'},{ 'X6_TIPO','C'};
,{ 'X6_DESCRIC','Verifica se apaga ou nao os empenhos da OP ou SC'},{ 'X6_DSCSPA','Alli se borra o no los esfuerzos de la OP/SC'},{ 'X6_DSCENG','There is erased or not the efforts of the OP/SC'};
,{ 'X6_DESC1','sendo essa OP gerada via planejamento do PMS.'},{ 'X6_DSCSPA1','excluidos, que se genera por la planificacion de'},{ 'X6_DSCENG1','excluded, which is generated by OP planning PMS.'};
,{ 'X6_DESC2','1 - Apaga; 2 - Nao apaga'},{ 'X6_DSCSPA2','OP PMS. 1 - Si; 2 - No'},{ 'X6_DSCENG2','1 - Yes; 2 - No'};
,{ 'X6_CONTEUD','1'},{ 'X6_CONTSPA','1'},{ 'X6_CONTENG','1'};
,{ 'X6_PROPRI','S'},{ 'X6_PYME','S'},{ 'X6_VALID',''};
,{ 'X6_INIT',''},{ 'X6_DEFPOR',''},{ 'X6_DEFSPA',''};
,{ 'X6_DEFENG',''}} )

RestArea(aAreaSX6)
Return asx6


STATIC FUNCTION AtuSX7()
Local asx7 := {}
Local aAreaSX7 := SX7->(GetArea())

AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_REGRA'	, 'PA203DtCedo()' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_CDOMIN'	, 'AF9_DTREST' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','001'}	,{ 'X7_CONDIC'	, 'M->AF9_RESTRI$"7"' } }) 

AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_REGRA'	, 'PA203HrCedo()' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_CDOMIN'	, 'AF9_HRREST' } }) 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','002'}	,{ 'X7_CONDIC'	, 'M->AF9_RESTRI$"7"' } }) 
                 
AAdd( asx7 , {{ 'X7_CAMPO','AF9_TPTRF'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSSelecAge()'};
,{ 'X7_CDOMIN','AF9_AGCRTL'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

AAdd( asx7 , {{ 'X7_CAMPO','AF9_HESF'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSEsfTrf()'};
,{ 'X7_CDOMIN','AF9_TPTRF'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_DTREST'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PA203AtuDts("1")'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_HRREST'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PA203AtuDts("2")'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','003'},{ 'X7_REGRA','M->AF9_START'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"134"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','004'},{ 'X7_REGRA','M->AF9_HORAI'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"134"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','005'},{ 'X7_REGRA','M->AF9_FINISH'};
,{ 'X7_CDOMIN','AF9_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"256"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AF9_RESTRI'},{ 'X7_SEQUENC','006'},{ 'X7_REGRA','M->AF9_HORAF'};
,{ 'X7_CDOMIN','AF9_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK',''};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AF9_RESTRI$"256"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','M->AFC_START'};
,{ 'X7_CDOMIN','AFC_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="1"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','002'},{ 'X7_REGRA','M->AFC_HORAI'};
,{ 'X7_CDOMIN','AFC_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="1"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','003'},{ 'X7_REGRA','M->AFC_FINISH'};
,{ 'X7_CDOMIN','AFC_DTREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="2"'},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFC_RESTRI'},{ 'X7_SEQUENC','004'},{ 'X7_REGRA','M->AFC_HORAF'};
,{ 'X7_CDOMIN','AFC_HRREST'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',1},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC','M->AFC_RESTRI=="2"'},{ 'X7_PROPRI','S'}} )
                                                          
aAdd( asx7 , {{ 'X7_CAMPO','AFM_TAREFA'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSAvalEmp("AFM")'};
,{ 'X7_CDOMIN','AFM_TRT'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

aAdd( asx7 , {{ 'X7_CAMPO','AFG_TAREFA'},{ 'X7_SEQUENC','001'},{ 'X7_REGRA','PMSAvalEmp("AFG")'};
,{ 'X7_CDOMIN','AFG_TRT'},{ 'X7_TIPO','P'},{ 'X7_SEEK','N'};
,{ 'X7_ALIAS',''},{ 'X7_ORDEM',0},{ 'X7_CHAVE',''};
,{ 'X7_CONDIC',''},{ 'X7_PROPRI','S'}} )

RestArea(aAreaSX7)
Return asx7

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³getTamSXG ³ Autor ³ Totvs                 ³ Data ³ 28/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o tamanho do grupo de campo 033 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function getTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
SXG->( DbSetOrder( 1 ) )
If SXG->( DbSeek( cGrupo ) )
	nTamPad	:= SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSXD ³ Autor ³ --------------------- ³ Data ³ 18/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXD                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAPMS                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSXD()
Local aSXD   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXD   := .F.

aEstrut:= { "XD_TIPO","XD_FUNCAO","XD_PERGUNT","XD_ORDBRZ","XD_ORDSPA","XD_ORDENG",;
			"XD_PROPRI","XD_TITBRZ","XD_TITSPA","XD_TITENG","XD_DESCBRZ","XD_DESCSPA",;
			"XD_DESCSPE"}

AADD(aSXD,{"P","PMSA400","PMA400","","","",;
		   "S",;
		   "Recalculo Custo de Recursos",;
		   "Recalculo del costo de los Recursos",;
		   "Recalculation of resources cost",;
		   "",;
		   "",;
		   ""})

AADD(aSXD,{"P","PA200SCHED","PMA200SCHE","","","",;
		   "S",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "Atualizacao de Acumulados de datas e progressos",;
		   "",;
		   "",;
		   ""})

ProcRegua(Len(aSXD))

dbSelectArea("SXD")
dbSetOrder(1) // FUNCAO
For i:= 1 To Len(aSXD)
	If !Empty(aSXD[i][1])
		If !MsSeek(Padr(aSXD[i,2], Len(SXD->XD_FUNCAO)))
			lSXD := .T.
			If !(aSXD[i,2]$cAlias)
				cAlias += aSXD[i,2]+"/"
			EndIf
			
			RecLock("SXD",.T.)
			
			For j:=1 To Len(aSXD[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXD[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc( "Atualizando Configuração de Schedule..." ) //"Atualizando configuracao do Scheduler."
		EndIf
	EndIf
Next i

If lSXD
	cTexto := "Configuracoes do Schedule atualizadas: " + cAlias + CRLF //"Configuracoes do Schedule atualizadas: "
EndIf

Return cTexto   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0  
Local cEmpresa	:= SM0->M0_CODIGO
Local cFilAtu	:= SM0->M0_CODFIL

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha|	aLinha[1] == cAlias		.And.;
												aLinha[3] == cEmpresa	.And.;
												aLinha[4] == cFilAtu })) == 0
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem,cEmpresa,cFilAtu})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

USER FUNCTION UPDPROJECT(aArray, nOpx)
Local aPHelpPor	:= {}

DEFAULT aArray 	:= {}
DEFAULT nOpx	:= 0

Do Case

	Case nOpx == 1

		aAdd( aArray ,{"AF9" ,"7" ,"AF9_FILIAL+AF9_IDPROJ+AF9_PROJET+AF9_REVISA+AF9_TAREFA"                          ,"IDPROJECT + PROJETO + REVISAO + TAREFA"                     ,"Plano de Acao + Revisao + Tipo Acao"                         ,"Plano de Acao + Revisao + Tipo Acao"                       ,"S" ,"S"})
		aAdd( aArray ,{"AFC" ,"5" ,"AFC_FILIAL+AFC_IDPROJ+AFC_PROJET+AFC_REVISA+AFC_EDT"                          ,"IDPROJECT + PROJETO + REVISAO + TAREFA"                    ,"Plano de Acao + Revisao + Tipo Acao"                         ,"Plano de Acao + Revisao + Tipo Acao"                       ,"S" ,"S"})

	Case nOpx == 3

		aAdd( aArray ,{"AF8" ,"55" ,"AF8_IDPROJET"  ,"C" ,20 ,0 ,"ID Project" ,"ID Project" ,"ID Project"  ,"ID Project" ,"ID Project","ID Project" , "@!"  	 ,""  					,"€€€€€€€€€€€€€€ " ,""  	,""    ,1 ,""   ,"" ,""  ,"" ,"S" ,"V"  ,"R"  ,"" ,"" ,"" 															,""															,""															,"" ,"" 					 ,"" ,""  ,"5"  ,"S"})
		aAdd( aArray ,{"AFC" ,"34" ,"AFC_IDPROJET"  ,"C" ,20 ,0 ,"ID Project" ,"ID Project" ,"ID Project"  ,"ID Project" ,"ID Project","ID Project" , "@!"  	 ,""  					,"€€€€€€€€€€€€€€ " ,""  	,""    ,1 ,""   ,"" ,""  ,"" ,"S" ,"V"  ,"R"  ,"" ,"" ,"" 															,""															,""															,"" ,"" 					 ,"" ,""  ,"6"  ,"S"})	
		aAdd( aArray ,{"AF9" ,"93" ,"AF9_IDPROJET"  ,"C" ,20 ,0 ,"ID Project" ,"ID Project" ,"ID Project"  ,"ID Project" ,"ID Project","ID Project" , "@!"  	 ,""  					,"€€€€€€€€€€€€€€ " ,""  	,""    ,1 ,""   ,"" ,""  ,"" ,"S" ,"V"  ,"R"  ,"" ,"" ,"" 															,""															,""															,"" ,"" 					 ,"" ,""  ,"6"  ,"S"})

		aPHelpPor := {"ID relacionado a integração PMS x MSProject."}
		PutHelp("AF8_IDPROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
		PutHelp("AFC_IDPROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
		PutHelp("AF9_IDPROJET",aPHelpPor,aPHelpPor,aPHelpPor,.T.)

EndCase

Return
